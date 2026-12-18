cask "firefox@beta" do
  version "163.0b6"

  language "cs" do
    sha256 "91df284c8786d9342ead49653b5005cf3d5baca8cc3f96ed70775012bc16cdb1"
    "cs"
  end
  language "de" do
    sha256 "e771d3683ef853388914839f94fea364c98edde728aa8230d093c706b065e3bd"
    "de"
  end
  language "en-CA" do
    sha256 "83f291c77f01e1548e636701b3efb90394ee60a2a10b597680f804e718cb37ad"
    "en-CA"
  end
  language "en-GB" do
    sha256 "035ce77d83fe5c06089aab338f48952d83a3bd1e13b08c7037d65f8fec679a2d"
    "en-GB"
  end
  language "en", default: true do
    sha256 "3b7b1fa9e1d67716779ba8f09b6247e696c0208e1400347c3364a868485d2dde"
    "en-US"
  end
  language "es-AR" do
    sha256 "2f2bb084c84814832857e22fdc59f4e18626eb917155c73c173de22bddae8837"
    "es-AR"
  end
  language "es-CL" do
    sha256 "6c1cc8e2e649469c6462b04960bda5b445e1c85f0f448fd21c07bcbb16a80e5b"
    "es-CL"
  end
  language "es-ES" do
    sha256 "9469c7c554469ac786b390d2aebf5e2f62fa376f818e830928c60ba840c9ba2b"
    "es-ES"
  end
  language "fi" do
    sha256 "83c725deadbba774a4554ef711009b0e23fc5c74997bd1c7590c99ed2454340f"
    "fi"
  end
  language "fr" do
    sha256 "fd2eff1b4d22a1b646c9f7ba520461c95c85d45501c94a953f9f24adbcca190e"
    "fr"
  end
  language "gl" do
    sha256 "d2806104616121e009e625e87952fcf50abb21d4394d96ea766e18d25f85479c"
    "gl"
  end
  language "in" do
    sha256 "0552f2c2177d525cfe4bdc44143b215d14a62f0e7329183c941df0ae366db867"
    "hi-IN"
  end
  language "it" do
    sha256 "88bb9c37c5614ac5becdf9a811952636376a482d43221f05d00e3dfbf2613fcc"
    "it"
  end
  language "ja" do
    sha256 "7853d978d75dbc2e90f380d96cce8745920ec844b988f7f7553b2a1ac8be481e"
    "ja-JP-mac"
  end
  language "nl" do
    sha256 "31eb628e920e72a8bb0736f53539ba868472f7d4f296fc0c8b99d29be1f8aacd"
    "nl"
  end
  language "pl" do
    sha256 "1b4adf94d6cdbe2bed19a96fa958b6c0c9ea2970c0c1461b1926de943dbbe1d3"
    "pl"
  end
  language "pt-BR" do
    sha256 "390a5406fd5455d248b00e0dce1b5892059d9dc36f4a7b7bd19cf377f41b09e2"
    "pt-BR"
  end
  language "pt" do
    sha256 "6f9a17ea1bf2570b806043e769824d4ef128f8e9c071034551f92f4979ad2b4a"
    "pt-PT"
  end
  language "ru" do
    sha256 "32eaf09bd712d8114e8b16852933c24bdf03a08c814fe0ff1d0284469b75ae64"
    "ru"
  end
  language "uk" do
    sha256 "6c5e56e187f636adf1c5fe62a31069b42296ca73549c133f77186d61622640f5"
    "uk"
  end
  language "zh-TW" do
    sha256 "d8ff0c06282fdaff8b14372da39104d261ff98f3def493f9963990158c4a41de"
    "zh-TW"
  end
  language "zh" do
    sha256 "56cff4fdf39b7a858561eb08838611ec021907e43cca2aae91c3e608846c313d"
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
