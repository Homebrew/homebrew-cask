cask "chatterfly" do
  version "1.0.18.13699,2026122500"
  sha256 "67785535ecafce40a04078048f623079b614563acb5113d6e26d70749a0c0c28"

  url "https://chatterfly.gtimg.com/fe/pkg/#{version.csv.second}/Chatterfly_V#{version.csv.first}.zip"
  name "Chatterfly"
  desc "AI voice input assistant"
  homepage "https://chatterfly.tencent.com/"

  livecheck do
    url :homepage
    regex(%r{/fe/pkg/(\d+)/Chatterfly[._-]v?(\d+(?:\.\d+)+)\.zip}i)
    strategy :page_match do |page, regex|
      page.scan(regex).map { |match| "#{match[1]},#{match[0]}" }
    end
  end

  auto_updates true
  depends_on macos: :monterey
  container nested: "Chatterfly_V#{version.csv.first}.app/Contents/Resources/ChatterFly.zip"

  input_method "Chatterfly.app", target: "/Library/Input Methods/Chatterfly.app"

  uninstall launchctl: [
              "com.tencent.ChatterflyServices",
              "com.tencent.ChatterflyTaskManager",
            ],
            delete:    [
              "/Library/LaunchAgents/com.tencent.ChatterflyServices.plist",
              "/Library/LaunchAgents/com.tencent.ChatterflyTaskManager.plist",
              "~/Library/LaunchAgents/com.tencent.ChatterflyTaskManager.plist",
            ]

  zap trash: [
    "~/Library/Application Support/Chatterfly",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.tencent.chatterflypreference.sfl*",
    "~/Library/Application Support/com.tencent.ChatterflyPreference",
    "~/Library/Application Support/com.tencent.ChatterflyTaskManager",
    "~/Library/Application Support/com.tencent.inputmethod.chatterfly",
    "~/Library/Caches/ChatterflyServices",
    "~/Library/Caches/com.tencent.ChatterflyPreference",
    "~/Library/Caches/com.tencent.ChatterflyTaskManager",
    "~/Library/Caches/com.tencent.inputmethod.chatterfly",
    "~/Library/Caches/com.tencent.yuanbao.installType",
    "~/Library/HTTPStorages/ChatterflyServices",
    "~/Library/HTTPStorages/com.tencent.ChatterflyPreference",
    "~/Library/HTTPStorages/com.tencent.ChatterflyTaskManager",
    "~/Library/HTTPStorages/com.tencent.inputmethod.chatterfly",
    "~/Library/Logs/Chatterfly",
    "~/Library/Preferences/ChatterflyServices.plist",
    "~/Library/Preferences/com.tencent.ChatterflyPreference.plist",
    "~/Library/Preferences/com.tencent.ChatterflyTaskManager.plist",
    "~/Library/Preferences/com.tencent.inputmethod.chatterfly.plist",
    "~/Library/Preferences/com.tencent.inputmethod.yuanbao.settings.plist",
    "~/Library/Saved Application State/com.tencent.inputmethod.chatterfly.savedState",
    "~/Library/WebKit/com.tencent.ChatterflyPreference",
  ]

  caveats do
    logout
  end
end
