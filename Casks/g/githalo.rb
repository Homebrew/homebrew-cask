cask "githalo" do
  arch arm: "arm64", intel: "x86_64"

  version "0.10.20"
  sha256 arm:   "4dd0a9996fc7b527c98e5d6719bfece699575ab831caf181d2a279c8ae81b7d5",
         intel: "50cef8bc0a9ffdafc8fff5d30ff3af8ca26ebad8042fdd841997819cad7f4f8a"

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
