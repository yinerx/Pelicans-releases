# Pelicans-releases

Public installers and update feed for Pelicans. The source is in a private repository.

- Download: [Pelicans.zip from the latest release](https://github.com/yinerx/Pelicans-releases/releases/latest/download/Pelicans.zip)
- Update feed read by the app: [latest.json](https://github.com/yinerx/Pelicans-releases/releases/latest/download/latest.json)

## Homebrew

```sh
brew tap yinerx/pelicans-releases https://github.com/yinerx/Pelicans-releases
brew install --cask yinerx/pelicans-releases/pelicans
```

## How releases get here

The release workflow in the private source repository builds Pelicans and pushes
`builds/Pelicans.zip`, `builds/Pelicans-dSYM.zip`, `builds/version.json`, `builds/notes.md`,
`latest.json` and a tag `v<version>` here with a deploy key. The
[Publish GitHub Release](.github/workflows/release.yml) workflow then creates the GitHub Release
with `Pelicans.zip`, `Pelicans-dSYM.zip`, `latest.json` and `version.json` as assets, and updates
`Casks/pelicans.rb`.
