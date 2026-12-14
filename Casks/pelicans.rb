# Homebrew cask. This public releases repository is the tap (the source is private):
#   brew tap yinerx/pelicans-releases https://github.com/yinerx/Pelicans-releases
#   brew install --cask yinerx/pelicans-releases/pelicans
# The release workflow (.github/workflows/release.yml) sets version and sha256 on
# every release; don't edit them by hand.
cask "pelicans" do
  version "0.9.10"
  sha256 "1b97a54b944b14bd473dc9a7f319861f83cf38da66f4ebc9ea923238b6c1a581"

  url "https://github.com/yinerx/Pelicans-releases/releases/download/v#{version}/Pelicans.zip"
  name "Pelicans"
  desc "Lightweight menu bar manager that tucks hidden icons into the pelican's pouch"
  homepage "https://github.com/yinerx/Pelicans"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :golden_gate

  app "Pelicans.app"

  uninstall quit: "app.pelicans.Pelicans"

  zap trash: [
    "~/Library/Caches/app.pelicans.Pelicans",
    "~/Library/HTTPStorages/app.pelicans.Pelicans",
    "~/Library/Preferences/app.pelicans.Pelicans.plist",
  ]

  caveats <<~EOS
    Pelicans hides icons only when it runs from /Applications, so don't install it
    with a custom --appdir. Grant Accessibility when it asks.
  EOS
end
