cask "githalo" do
  arch arm: "arm64", intel: "x86_64"

  version "0.10.23"
  sha256 arm:   "f1f34f05287fe845fe3a927d1525baccedc41c1e893631340017ccdb989b57de",
         intel: "71b3230de084a2749d2ae338f90c0f8838808263058c8bbc906b14c009c1bd81"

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
