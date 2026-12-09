cask "postman-agent" do
  arch arm: "osx_arm64", intel: "osx_64"

  version "0.6.0"
  sha256 arm:   "911f16eb51112088531e392516fded3d17667dbe7d451a4c029c59e301088aae",
         intel: "5692169c5e54557a349738d1dc27741bb8ba27a5034dab0288fb64b75049b951"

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
