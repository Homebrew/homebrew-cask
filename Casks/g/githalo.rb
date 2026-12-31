cask "githalo" do
  arch arm: "arm64", intel: "x86_64"

  version "0.10.25"
  sha256 arm:   "d277ffe6b8921d1257241daf9ef380a5ccdbb1bc8ce15f2f0a674b13be9b030d",
         intel: "423de37619bb93e2fe7218e827166a1146f07364246cf3462073ed5a031007b0"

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
