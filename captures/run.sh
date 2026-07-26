#!/usr/bin/env bash
# Recreate the committed documentation media from the published v0.3.4 source.
set -euo pipefail

if [[ $# -ne 4 ]]; then
  echo "usage: $0 <humans-md-source> <viset-checkout> <vhs-checkout> <scratch-dir>" >&2
  exit 2
fi
source_root=$(realpath "$1")
viset_root=$(realpath "$2")
vhs_root=$(realpath "$3")
scratch=$(realpath -m "$4")
wiki_root=$(cd -- "$(dirname -- "$0")/.." && pwd)

[[ "$scratch" != /tmp && "$scratch" != /tmp/* ]] || { echo "scratch must not be under /tmp" >&2; exit 2; }
[[ $(git -C "$source_root" rev-parse 'v0.3.4^{}') == 7cd49f04aacc34f3f7b27d60aa0c2ee3f771c5e7 ]] || { echo "v0.3.4 tag is not the published source commit" >&2; exit 2; }
[[ $(git -C "$source_root" rev-parse 'v0.3.4^{tree}') == 619e71f0cb34839d3d2e8898fc193e25e53ef18a ]] || { echo "v0.3.4 tree does not match the published release" >&2; exit 2; }
[[ $(git -C "$source_root" rev-parse HEAD) == 7cd49f04aacc34f3f7b27d60aa0c2ee3f771c5e7 ]] || { echo "source checkout is not the published v0.3.4 commit" >&2; exit 2; }
[[ $(git -C "$viset_root" rev-parse HEAD) == 370ef7b656378487486a498589cac6419cfcd861 ]] || { echo "Viset revision mismatch" >&2; exit 2; }
[[ $(git -C "$vhs_root" rev-parse HEAD) == bb4e27a982f4f126b3c71bbab8cbb08bad02002a ]] || { echo "VHS revision mismatch" >&2; exit 2; }
for checkout in "$source_root" "$viset_root" "$vhs_root"; do
  git -C "$checkout" diff --quiet && git -C "$checkout" diff --cached --quiet || { echo "checkout has uncommitted changes: $checkout" >&2; exit 2; }
done

mkdir -p "$scratch" "$wiki_root/assets/casefile"
# Build the CLI from the checked release source. The only local build reference is task scratch.
nix build "$source_root#casefile" --out-link "$scratch/casefile-release"
casefile_bin="$scratch/casefile-release/bin/casefile"
GOCACHE="$scratch/go-cache" GOPATH="$scratch/go" \
  nix shell nixpkgs#go --command bash -c "cd \"$vhs_root\" && go build -o \"$scratch/vhs\" ."
store="$scratch/demo-store"
"$wiki_root/captures/prepare-demo-store.sh" "$source_root" "$casefile_bin" "$scratch" "$store"

mkdir -p "$scratch/browser" "$scratch/tui"
rm -f "$wiki_root/captures/browser-workbench.png"
CASEFILE_BIN="$casefile_bin" CASEFILE_ROOT="$store" CASEFILE_INDEX="$scratch/browser/casefile.sqlite" \
  nix run "$viset_root" -- capture "$wiki_root/captures/browser-board.lua"
mv "$wiki_root/captures/browser-workbench.png" "$scratch/browser/browser-workbench.png"

cat > "$scratch/tui/launch-casefile.sh" <<EOF
#!/usr/bin/env bash
exec "$casefile_bin" --root "$store" tui
EOF
chmod 700 "$scratch/tui/launch-casefile.sh"
(
  cd "$scratch/tui"
  nix shell nixpkgs#ttyd nixpkgs#chromium --command "$scratch/vhs" --capture-mode=record "$wiki_root/captures/terminal-workbench.tape"
)

install -m 0644 "$scratch/browser/browser-workbench.png" "$wiki_root/assets/casefile/browser-workbench.png"
install -m 0644 "$scratch/tui/terminal-workbench.png" "$wiki_root/assets/casefile/terminal-workbench.png"
install -m 0644 "$scratch/tui/terminal-workbench.webp" "$wiki_root/assets/casefile/terminal-workbench.webp"
printf 'Created media from v0.3.4 (%s).\n' "$(git -C "$source_root" rev-parse HEAD)"
