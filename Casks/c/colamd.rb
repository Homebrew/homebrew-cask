cask "colamd" do
  arch arm: "arm64", intel: "x64"

  version "2.8.3"
  sha256 arm:   "3337917c11fe85d91d7569215a5d3dac07ca3ff60fe0c896e38e638bca2fbf85",
         intel: "17fd35a55ba62a9f5277e58414724ba520638a2d918960175419f34b5e35b045"

  url "https://github.com/marswaveai/ColaMD/releases/download/v#{version}/ColaMD-#{version}-#{arch}.dmg"
  name "ColaMD"
  desc "Markdown editor"
  homepage "https://colamd.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "ColaMD.app"

  zap trash: [
    "~/.colamd",
    "~/Library/Application Support/colamd",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/ai.marswave.colamd.sfl*",
    "~/Library/Preferences/ai.marswave.colamd.plist",
  ]
end
