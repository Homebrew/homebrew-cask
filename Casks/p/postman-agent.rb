cask "postman-agent" do
  arch arm: "osx_arm64", intel: "osx_64"

  version "0.7.0"
  sha256 arm:   "3f352847ad212a7aca60fd923be67468ae3ff11651a7fd52e35eb750ac018489",
         intel: "2afcc40682f585f4a89d1d9014d7b8d161efc497b5ad4c45969e7ba4a6d64b56"

  url "https://dl-agent.pstmn.io/download/version/#{version}/#{arch}"
  name "Postman Agent"
  desc "Desktop agent for Postman on the Web"
  homepage "https://www.postman.com/downloads/postman-agent/"

  livecheck do
    url "https://dl-agent.pstmn.io/download/latest/#{arch}"
    strategy :header_match
  end

  auto_updates true
  depends_on macos: :monterey

  app "Postman Agent.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.postmanlabs.agent.mac.sfl*",
    "~/Library/Application Support/PostmanAgent",
    "~/Library/Preferences/com.postmanlabs.agent.mac.plist",
  ]
end
