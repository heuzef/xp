# Local development environment for the Hugo site.
#
# Usage (from the repository root):
#   nix-shell                 # fetch the theme if needed, then start `hugo server`
#   nix-shell --run "hugo --source xp"   # one-off build, no server
#
# Theme: Blowfish (git submodule in xp/themes/blowfish).
# https://blowfish.page/fr
# It requires Hugo extended >= 0.170.0 and ships a precompiled Tailwind stylesheet
# (assets/css/compiled/main.css), so Node/Tailwind are not needed to build.
{ pkgs ? import <nixpkgs> { } }:

pkgs.mkShell {
  packages = with pkgs; [
    hugo # extended edition in nixpkgs (SCSS/WebP support)
    git # theme submodule and Hugo's git info
  ];

  shellHook = ''
    repo_root="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"

    # The theme is a git submodule: fetch it on a fresh clone.
    if [ ! -e "$repo_root/xp/themes/blowfish/theme.toml" ]; then
      echo "Fetching the Blowfish theme submodule..."
      git -C "$repo_root" submodule update --init --recursive xp/themes/blowfish
    fi

    echo "Hugo $(hugo version | awk '{print $2}')"

    # Start the dev server only in an interactive shell, so that
    # `nix-shell --run ...` keeps working for one-off commands.
    if [[ $- == *i* ]]; then
      echo "Starting the site at http://localhost:1313 (Ctrl+C to stop, then 'exit' to leave the shell)"
      hugo server --source "$repo_root/xp" --buildDrafts --disableFastRender --navigateToChanged
    fi
  '';
}
