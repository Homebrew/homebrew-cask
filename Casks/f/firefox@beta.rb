cask "firefox@beta" do
  version "163.0b3"

  language "cs" do
    sha256 "e98a074a6b385b7fe239a69f91eb303138e435dba5ac86c39e0740eaa43c9afb"
    "cs"
  end
  language "de" do
    sha256 "144fd5282886889fc2e0937ecac68dd0d5ab0eff78434733e0667636eb5e3f4d"
    "de"
  end
  language "en-CA" do
    sha256 "0ce49fbca838408ba15d8a665ba433dd0f113bebdbf777d8c1b90f7b120eeac4"
    "en-CA"
  end
  language "en-GB" do
    sha256 "c470c9f406f5374b01b946a901677cc1ebc93ceb3f7c6d2354de6bb9653080ff"
    "en-GB"
  end
  language "en", default: true do
    sha256 "a7f51f7d59bb2ecf1f439620f0ec17e6e9fd268b52e8bd1a568747b5b34a4a06"
    "en-US"
  end
  language "es-AR" do
    sha256 "0570002dce0b72215fa08923b9eb40d118ececda3b9ebd23a0278e6430e67aa3"
    "es-AR"
  end
  language "es-CL" do
    sha256 "837cf72fdcac88646a9996c1eb5c7e92e8464c59ce8fb1cbc55bf6e2b453013f"
    "es-CL"
  end
  language "es-ES" do
    sha256 "417f5852f0c820865bdb966323cb86017c84846f81ead769da8b6be5471b5cf4"
    "es-ES"
  end
  language "fi" do
    sha256 "51aeb5075b866e173fca8725cacbae96c3bb242a900e909c7b56ae46ef3de186"
    "fi"
  end
  language "fr" do
    sha256 "f5126be7799f6bb0393c1c755ce763d81a9e45e60c113594426549881876a624"
    "fr"
  end
  language "gl" do
    sha256 "60af5974bd9bb63ee7cd7eae1b2c6c35d5cc6ef177f893b05fb61dbf80b046fd"
    "gl"
  end
  language "in" do
    sha256 "c2f34d2bc6444df254cde6643ffb00038caf02819aebeec39e480cecdd0d45c5"
    "hi-IN"
  end
  language "it" do
    sha256 "657f5c13e4907297445d12fbc3f918af3f3d389263b0bfdbc0c599bd350d918f"
    "it"
  end
  language "ja" do
    sha256 "d408b501e3ccca032fa200b35711c4ff3ea0feb7751466a5661e734713614489"
    "ja-JP-mac"
  end
  language "nl" do
    sha256 "61f4b8a4f15e9e9a2db9e556e9d3ba57ea098b8f3f17f363d0b855d151c74d3c"
    "nl"
  end
  language "pl" do
    sha256 "3e744336dbcdc5b6a42975eafcc0faabe12140ccce1da5850f6db83a699046a8"
    "pl"
  end
  language "pt-BR" do
    sha256 "3cbc3c45e0a204e59dc7181f9c1dbbdcdf6065c738a7a1196f092b6e8cbfa094"
    "pt-BR"
  end
  language "pt" do
    sha256 "c154f2b87650335a954b9ba9ac4a90ce547be239d20d5f01b201806ba2cf8140"
    "pt-PT"
  end
  language "ru" do
    sha256 "1476a99b608ec7262f5f854fea912c4d50b456c5615707a3c80f7ed6651692d1"
    "ru"
  end
  language "uk" do
    sha256 "d5f84532ca0d898a92a00d17c7fc1933735084348739932d7dacac7704d0f6ba"
    "uk"
  end
  language "zh-TW" do
    sha256 "de284cf1fb72b986dd6119dc9ba15beb14530ed7e932a702078112ea4d86e07c"
    "zh-TW"
  end
  language "zh" do
    sha256 "20aca363e13d54ffe899da34f288b66e105e401434dfb7254c9282b47c5d0586"
    "zh-CN"
  end

  url "https://download-installer.cdn.mozilla.net/pub/firefox/releases/#{version}/mac/#{language}/Firefox%20#{version}.dmg"
  name "Mozilla Firefox Beta"
  desc "Web browser"
  homepage "https://www.mozilla.org/firefox/channel/desktop/#beta"

  livecheck do
    url "https://product-details.mozilla.org/1.0/firefox_versions.json"
    strategy :json do |json|
      json["LATEST_FIREFOX_RELEASED_DEVEL_VERSION"]
    end
  end

  auto_updates true
  conflicts_with cask: [
    "firefox",
    "firefox@esr",
  ]
  depends_on :macos

  app "Firefox.app"

  zap trash: [
        "/Library/Logs/DiagnosticReports/firefox_*",
        "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/org.mozilla.firefox.sfl*",
        "~/Library/Application Support/CrashReporter/firefox_*",
        "~/Library/Application Support/Firefox",
        "~/Library/Caches/Firefox",
        "~/Library/Caches/Mozilla/updates/Applications/Firefox",
        "~/Library/Caches/org.mozilla.crashreporter",
        "~/Library/Caches/org.mozilla.firefox",
        "~/Library/Preferences/org.mozilla.crashreporter.plist",
        "~/Library/Preferences/org.mozilla.firefox.plist",
        "~/Library/Saved Application State/org.mozilla.firefox.savedState",
        "~/Library/WebKit/org.mozilla.firefox",
      ],
      rmdir: [
        "~/Library/Application Support/Mozilla", #  May also contain non-Firefox data
        "~/Library/Caches/Mozilla",
        "~/Library/Caches/Mozilla/updates",
        "~/Library/Caches/Mozilla/updates/Applications",
      ]
end
