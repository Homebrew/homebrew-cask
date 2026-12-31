cask "githalo" do
  arch arm: "arm64", intel: "x86_64"

  version "0.10.26"
  sha256 arm:   "55a150c66b10a3a7673f9dbf540d4709bf7457e78f9418b70380793e721c8c43",
         intel: "c7ea20c10eeb9dcce82262018f636479f9f7bba102bfb0fafd1306c7b77238dd"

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
