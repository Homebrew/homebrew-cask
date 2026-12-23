cask "postman-agent" do
  arch arm: "osx_arm64", intel: "osx_64"

  version "0.8.0"
  sha256 arm:   "b3e4d1b06af3b15e08aae17f678340d0baf145f0ee76ba11d186b5ad4dedc177",
         intel: "b575802f19584765e4b58152d3aee3a5b70dea9ce7dc180d4e7f22989a60cdbb"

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
