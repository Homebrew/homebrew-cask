cask "githalo" do
  arch arm: "arm64", intel: "x86_64"

  version "0.10.21"
  sha256 arm:   "f5610fc36f6a376b9a2c1cb04ec0705c93d898507c496301aa80ba3e322e3ebe",
         intel: "d0f4ee7fcd61ef29dc65f93effd9c652789b5c37fb8acc739a240c77dcacb088"

  url "https://github.com/chobitsX/githalo/releases/download/v#{version}/GitHalo-#{version}-macos-#{arch}.dmg"
  name "GitHalo"
  desc "Git client for multi-repository projects"
  homepage "https://github.com/chobitsX/githalo"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "GitHalo.app"

  zap trash: [
    "~/Library/Application Support/githalo",
    "~/Library/Caches/githalo",
    "~/Library/Preferences/dev.githalo.app.plist",
    "~/Library/Saved Application State/dev.githalo.app.savedState",
  ]
end
