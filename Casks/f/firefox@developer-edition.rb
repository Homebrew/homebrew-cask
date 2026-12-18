cask "firefox@developer-edition" do
  version "163.0b6"

  language "ca" do
    sha256 "dcdc66a43e4fd2ff7c21fce5bb7aed965b62f703af844c6abdbc4535585acc9c"
    "ca"
  end
  language "cs" do
    sha256 "d578f5ea9571dfd7b9e5f731b1cd40d7c09bb63252d1bc5ffacd7b3abaab03de"
    "cs"
  end
  language "de" do
    sha256 "7163e0a403eb61dcc84b8277760db8655f26282df54fd9b4e03714ba78c4920a"
    "de"
  end
  language "en-CA" do
    sha256 "265988e65e530c54b165a7c33a1438b493e773d9b9758cf43d3cdf4b53b86efe"
    "en-CA"
  end
  language "en-GB" do
    sha256 "079c0925efe388900b7740074f4f72e84de1cdac8b1c4beffe3d9490b3ea2717"
    "en-GB"
  end
  language "en", default: true do
    sha256 "24f3beff3434712a2af9ca2876544b0bed96353fdaa5bffc036fcdce30721b07"
    "en-US"
  end
  language "es" do
    sha256 "ceeec69b9bf514d9623582d1dfa84a32f44a2ec751742316f601affd3e8f62dd"
    "es-ES"
  end
  language "fr" do
    sha256 "be16d6d3300afa98f53b413560979be651d6d898a4c9161c2b2c0051ca11fa98"
    "fr"
  end
  language "it" do
    sha256 "37a2f48443a1972d6e5997ed481ee7bd085f0e4a8e2dc6fd555a93c93476fc7f"
    "it"
  end
  language "ja" do
    sha256 "209e399434d6d5bd969c0d8d411eaeaafb1b89e553d653559d49083a44e33c91"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "985c0e9b4be829b8873741c030b409810ea52ae7069238c22dcb19daa2e6984a"
    "ko"
  end
  language "nl" do
    sha256 "075abf5d37f42cca5920c0894620da5d0036755c6e31eb56dc876015b28d2b35"
    "nl"
  end
  language "pt-BR" do
    sha256 "7a85cbe7748bb250dd1ce59758bc5dc708b28be5930005de141a6481a7ad7c4f"
    "pt-BR"
  end
  language "ru" do
    sha256 "10fa66b73bca558b88ae553ccc7b9795d3f1afd434be5c8719977e24a9dbd4ec"
    "ru"
  end
  language "uk" do
    sha256 "96fcf094e8dcc3e296ebc7c73f21385172c9fc6a9df0585c0adf6ed6b1a92d61"
    "uk"
  end
  language "zh-TW" do
    sha256 "29285e5f73b1bb9ecc966eb71d96780cfc495ffd9e41b82c3d432d461d623c40"
    "zh-TW"
  end
  language "zh" do
    sha256 "9080ca32f756dc14cf33c48bf6c9701e1ee8af29304b74692401f997d8f4bd40"
    "zh-CN"
  end

  url "https://download-installer.cdn.mozilla.net/pub/devedition/releases/#{version}/mac/#{language}/Firefox%20#{version}.dmg"
  name "Mozilla Firefox Developer Edition"
  desc "Web browser"
  homepage "https://www.mozilla.org/firefox/developer/"

  livecheck do
    url "https://product-details.mozilla.org/1.0/firefox_versions.json"
    strategy :json do |json|
      json["FIREFOX_DEVEDITION"]
    end
  end

  auto_updates true
  depends_on :macos

  app "Firefox Developer Edition.app"

  zap trash: [
        "/Library/Logs/DiagnosticReports/firefox_*",
        "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/org.mozilla.firefox.sfl*",
        "~/Library/Application Support/CrashReporter/firefox_*",
        "~/Library/Application Support/Firefox",
        "~/Library/Caches/Firefox",
        "~/Library/Caches/Mozilla/updates/Applications/Firefox",
        "~/Library/Caches/org.mozilla.firefox",
        "~/Library/Preferences/org.mozilla.firefox.plist",
        "~/Library/Preferences/org.mozilla.firefoxdeveloperedition.plist",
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
