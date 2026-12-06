cask "firefox@nightly" do
  version "164.0a1,2026-12-06-09-04-51"

  language "ca" do
    sha256 "e067616afd84995b6e9e6c8a6b202b0e7f2adf2009783386ff912a978e45f5dc"
    "ca"
  end
  language "cs" do
    sha256 "73456595b171473ca8f2ff9f30ac9cc4514bfb45bee13ffcc08df3f91913ce25"
    "cs"
  end
  language "de" do
    sha256 "60b8dd51342b9042ecf45aec35f60734e6cb34e096e180811fe22104fc214489"
    "de"
  end
  language "en-CA" do
    sha256 "4ef79276d58e4f0a5112e60a3574aab55680bc308978362517965d9837675f5f"
    "en-CA"
  end
  language "en-GB" do
    sha256 "db99cc1514268255dd1b04a39e400e776b89e42f6d7b850ddf1a54a706b9221a"
    "en-GB"
  end
  language "en", default: true do
    sha256 "df102d3a33f4ab52c7d924e04f6b00369d604ed31efee47c61de03597d778f2b"
    "en-US"
  end
  language "es" do
    sha256 "b5207dd08a631d124ee6c2176c4e55ead96b0afb64ad80879a84ed484899fd77"
    "es-ES"
  end
  language "fr" do
    sha256 "b0a56187144536737360da291ec6b97ba71e3fbfac8c9a2e32b191d141b27a7e"
    "fr"
  end
  language "it" do
    sha256 "34f3951a21b8e4c0d5a5321ab792aad9ad9d6dcbc6555f7256c8ef1e903253dd"
    "it"
  end
  language "ja" do
    sha256 "d7762786fd07d6d5e7e80b0e0a40744dd5be1a627f208bb85c27ef29aa827bb3"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "49814e50c5ba505581cd11bf46f85f8f2459129df2cf782b9939954e003c8dca"
    "ko"
  end
  language "nl" do
    sha256 "c63014f0d16ae4c34e7ed5180817693be40fb1bb46834f4ddb33aa0a74f3995e"
    "nl"
  end
  language "pt-BR" do
    sha256 "d1915d10bf42ceef31c9fa61a31aa0d5736680c303c2c65088ace1ba194115dc"
    "pt-BR"
  end
  language "ru" do
    sha256 "a3fd938a790861da665b1e5c63c96b3ac09d88a225897433393aff844f7c0477"
    "ru"
  end
  language "uk" do
    sha256 "07f6ea69774a036f9b0156ecffdae498e5b734a65a1193dfe6bd8160c686c60b"
    "uk"
  end
  language "zh-TW" do
    sha256 "3c910f2b02d0c6a3c1414f072c5906b0e4ef8d392332dac408e60d003ec41520"
    "zh-TW"
  end
  language "zh" do
    sha256 "86a97f69a3e5da32ac97c77f41b1d04a432f52712ea1462f7bb159cb6de6fdd8"
    "zh-CN"
  end

  year = version.csv.second.split("-").first
  month = version.csv.second.split("-").second
  locale_suffix = "-l10n" if language != "en-US"
  url "https://ftp.mozilla.org/pub/firefox/nightly/#{year}/#{month}/#{version.csv.second}-mozilla-central#{locale_suffix}/firefox-#{version.csv.first}.#{language}.mac.dmg"
  name "Mozilla Firefox Nightly"
  desc "Web browser"
  homepage "https://www.mozilla.org/firefox/channel/desktop/#nightly"

  livecheck do
    url "https://product-details.mozilla.org/1.0/firefox_versions.json"
    regex(%r{/(\d+(?:[._-]\d+)+)[^/]*/firefox}i)
    strategy :json do |json, regex|
      version = json["FIREFOX_NIGHTLY"]
      next if version.blank?

      content = Homebrew::Livecheck::Strategy.page_content("https://ftp.mozilla.org/pub/firefox/nightly/latest-mozilla-central/firefox-#{version}.en-US.mac.buildhub.json")
      next if content[:content].blank?

      build_json = Homebrew::Livecheck::Strategy::Json.parse_json(content[:content])
      build = build_json.dig("download", "url")&.[](regex, 1)
      next if build.blank?

      "#{version},#{build}"
    end
  end

  auto_updates true
  depends_on :macos

  app "Firefox Nightly.app"

  zap trash: [
        "/Library/Logs/DiagnosticReports/firefox_*",
        "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/org.mozilla.firefox.sfl*",
        "~/Library/Application Support/CrashReporter/firefox_*",
        "~/Library/Application Support/Firefox",
        "~/Library/Caches/Firefox",
        "~/Library/Caches/Mozilla/updates/Applications/Firefox",
        "~/Library/Caches/org.mozilla.firefox",
        "~/Library/Preferences/org.mozilla.firefox.plist",
        "~/Library/Preferences/org.mozilla.nightly.plist",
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
