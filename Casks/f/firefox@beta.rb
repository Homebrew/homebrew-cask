cask "firefox@beta" do
  version "162.0b4"

  language "cs" do
    sha256 "76116558464690c6141d1ad9c23b7c685f3bfdda24aa3bc74f8a7e4dd76f1416"
    "cs"
  end
  language "de" do
    sha256 "0227a231183e308989ebd52f8a641374a8ac95c7e4449cef98f3be4d362470e7"
    "de"
  end
  language "en-CA" do
    sha256 "87568a72e20ef05dab7a0e56805dccbecea4b2807f3b8219835d8364f3333bae"
    "en-CA"
  end
  language "en-GB" do
    sha256 "4e15dc8b4f49b02210cc756c8402168a0edab90a22e01f83e3f0bfaa4c051061"
    "en-GB"
  end
  language "en", default: true do
    sha256 "5933d6b9548c1a0c5f00673ca3e088770e7120b0348b293f75c695f12e86ce53"
    "en-US"
  end
  language "es-AR" do
    sha256 "53e280579bb46b7ec59dcdb910c05693650fbde0b5526bbea791d0cbe295aa8c"
    "es-AR"
  end
  language "es-CL" do
    sha256 "8eaf0dfe785076549d0125e58b25459cb792dfe88204bd1dede44266ab3a8830"
    "es-CL"
  end
  language "es-ES" do
    sha256 "6ad11c31103f75f4f9db14afc4f7fe843b3663ea392b086025bce28e1d71a7d6"
    "es-ES"
  end
  language "fi" do
    sha256 "96a43059c3ec15f19cd0a4a39b42725cd97771485454b20a0166f81db1968258"
    "fi"
  end
  language "fr" do
    sha256 "b5d2194a829c82debd3860b2f5e92b2d342fe06594ec54a4278c8942086f470b"
    "fr"
  end
  language "gl" do
    sha256 "00aa0d55c351f08aabe034058a1787d619bb5e8909406b5d14e9ba56fb0da55f"
    "gl"
  end
  language "in" do
    sha256 "da167b2447c95b9531693701281ebc4f82da765a3d8b7e5c0700b6e8abaec6f7"
    "hi-IN"
  end
  language "it" do
    sha256 "34d3d1c01d978535d3ad0c1cfde76769fc7ba534d01b487e94809656267bbac1"
    "it"
  end
  language "ja" do
    sha256 "cd75b9fa030f8e8234cb1f45385959fe479ee89a80f4f7bfcf98631e96386265"
    "ja-JP-mac"
  end
  language "nl" do
    sha256 "e1ebace555965424c1fdd8cd4d63baddd6d76d65d93e8dafd4b9b24430d46e1e"
    "nl"
  end
  language "pl" do
    sha256 "0bcd4b6c6cb699e0cb469ac655ff2c7bd0eebae566ea56a190570f4cf69b5fea"
    "pl"
  end
  language "pt-BR" do
    sha256 "8d5680658d1c8e6f21ac946d3640848f9deb2a48644c05f6049dc9671a9e7641"
    "pt-BR"
  end
  language "pt" do
    sha256 "ff8a31e90e1d28bee2bbd0f7d8db72f4a0ca253b7a224a2b53e8a9d77c79e34b"
    "pt-PT"
  end
  language "ru" do
    sha256 "90205abd1f9ee61ec450ebdd02c700f1b9b34b29e571e3524fcc779b4d484c53"
    "ru"
  end
  language "uk" do
    sha256 "f579732b8cf26e0ad33dc2599fd9d74d7c73283c341e36346859b2811f3543cc"
    "uk"
  end
  language "zh-TW" do
    sha256 "d8e4385f332739a8c4dd0c4e5a710d8dfaae9d28c2470cb6c6e7a31658d4f805"
    "zh-TW"
  end
  language "zh" do
    sha256 "8fc7f5d84f724ea7b612ff78b521987c2ce808f078a2a84a65044ac8172d9740"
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
