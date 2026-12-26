# My projects portfolio

This is a simple gallery of my projects.

> https://xp.heuzef.com

## Install Blowfish theme

The theme is a git submodule. On a fresh clone:

```sh
git submodule update --init --recursive xp/themes/blowfish
```

It was added with:

```sh
git submodule add -b main https://github.com/nunocoracao/blowfish.git xp/themes/blowfish
```

## Preview locally (NixOS)

```sh
nix-shell   # fetches the theme if needed, then runs `hugo server` on http://localhost:1313
```

## Create a new project

```sh
hugo new content projects/my-super-project.md --source xp
git add --all ; git commit -m "Create new project" ; git push
```

## Update Blowfish theme

The theme is included as a git submodule. Updating it through automation can break the site (breaking changes, untested rendering, etc.), so it's preferable to update it manually and check the result locally before publishing:

```sh
# Fetch the latest version of the theme (branch main)
git submodule update --remote --merge xp/themes/blowfish

# Build the site locally and check that nothing is broken
# (the site overrides xp/layouts/partials/recent-articles/main.html: compare it with the theme's)
nix-shell

# If everything looks good, commit the new theme version
git add xp/themes/blowfish
git commit -m "Update Blowfish theme"
git push

# If not, go back to the theme version recorded in the repository
git submodule update --init xp/themes/blowfish
```
