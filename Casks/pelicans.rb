# Homebrew cask. This public releases repository is the tap (the source is private):
#   brew tap yinerx/pelicans-releases https://github.com/yinerx/Pelicans-releases
#   brew install --cask yinerx/pelicans-releases/pelicans
# The release workflow (.github/workflows/release.yml) sets version and sha256 on
# every release; don't edit them by hand.
cask "pelicans" do
  version "0.9.11"
  sha256 "a95fd8cb73848909f1f0a5d544de2fa820b4baa6b2fa3e09b9cb13a13ba73e11"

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
