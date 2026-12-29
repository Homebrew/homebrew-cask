cask "githalo" do
  arch arm: "arm64", intel: "x86_64"

  version "0.10.22"
  sha256 arm:   "6c5f33bbb91127d2bbdb19a9fbd63b93871c84347c8d8a980b04cd3ade30cadb",
         intel: "dfeff77478f25d28cc8e766990a1ba2f8765d55cb5a25e522332b35bb06e44e3"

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
