cask "colamd" do
  arch arm: "arm64", intel: "x64"

  version "2.8.4"
  sha256 arm:   "f6a5245d20cba5098b3dba7b5d9e55e9204f90de86149d43b68b61bd822aa2b8",
         intel: "5389505e1d84d71fad24bbd887ecf70c861189ed72c18eff3d64c237f461b3ad"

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
