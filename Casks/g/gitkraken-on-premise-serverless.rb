cask "gitkraken-on-premise-serverless" do
  arch arm: "arm64", intel: "x64"

  sha256 arm:   "ec91768dc54c4893e83d69bb94da02ce0801613510ca3559f45b5d7dd53f67be",
         intel: "e91253f60df8c424880f887b74ea3e9b0178bca6b8aedadef393c643f48106c3"

  on_arm do
    version "12.8.0,3NVeAtNT45ioPtuVGH7AzZHJLmA"
  end
  on_intel do
    version "12.8.0,3NVgICZ9W7ItROHxfzrLVvEBbMW"
  end

  url "https://release.gitkraken.dev/gkd/production/standalone/darwin/#{arch}/#{version.csv.first}/#{version.csv.second}/installGitKraken.dmg"
  name "GitKraken Serverless"
  desc "Git client focusing on productivity"
  homepage "https://www.gitkraken.com/git-client/on-premise"

  livecheck do
    url "https://api.gitkraken.dev/releases/standalone/production/darwin/#{arch}/active/installGitKraken.dmg"
    regex(%r{https://release\.gitkraken\.dev/gkd/production/standalone/darwin/#{arch}/(\d+(?:\.\d+)+)/([\d\w]+)/installGitKraken\.dmg}i)
    strategy :header_match do |headers, regex|
      match = headers["location"]&.match(regex)
      next if match.blank?

      "#{match[1]},#{match[2]}"
    end
  end

  auto_updates true
  conflicts_with cask: "gitkraken"
  depends_on macos: :ventura

  app "GitKraken.app"

  uninstall quit: "com.axosoft.gitkraken"

  zap trash: [
    "~/.gitkraken",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.axosoft.gitkraken.sfl*",
    "~/Library/Application Support/com.axosoft.gitkraken.ShipIt",
    "~/Library/Application Support/GitKraken",
    "~/Library/Caches/com.axosoft.gitkraken",
    "~/Library/Caches/com.axosoft.gitkraken.ShipIt",
    "~/Library/Caches/GitKraken",
    "~/Library/Cookies/com.axosoft.gitkraken.binarycookies",
    "~/Library/HTTPStorages/com.axosoft.gitkraken",
    "~/Library/Preferences/com.axosoft.gitkraken.helper.plist",
    "~/Library/Preferences/com.axosoft.gitkraken.plist",
    "~/Library/Saved Application State/com.axosoft.gitkraken.savedState",
  ]
end
