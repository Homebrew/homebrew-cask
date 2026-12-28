cask "firefox@nightly" do
  version "164.0a1,2026-12-27-21-50-31"

  language "ca" do
    sha256 "6eaabc729a2cbe8b832e9a498bb3ddbda8a6e4805d9e77189907ea354b87682c"
    "ca"
  end
  language "cs" do
    sha256 "f9119256dc8a95e89aff743895d627608c255576e5e25b87f2f3ef0e162d91f3"
    "cs"
  end
  language "de" do
    sha256 "ae0f98fbd45e1893cb97aaa3d589ef0c6af4e14a379884d08880b24103a2f03a"
    "de"
  end
  language "en-CA" do
    sha256 "0f3b4bd04c3c97bd90d0123af22c4d9011af1cc09dcd46b2f6b5ecb0376ae449"
    "en-CA"
  end
  language "en-GB" do
    sha256 "eeca1a326536a796d3f609bc41153d75127a12047ffe1d1e40c91d788d37429d"
    "en-GB"
  end
  language "en", default: true do
    sha256 "8d860eb5caa1cd4305522e7728526cdca94e6f73fefaeeba6e1518a3d7f3b7c3"
    "en-US"
  end
  language "es" do
    sha256 "78d65b294bc585cbbeb8c443e936871124d5a5ac27063f901980f64c24c076e8"
    "es-ES"
  end
  language "fr" do
    sha256 "760970299217b9be66951cfa030ebb171b7bd7842c51fa63fa2cf9c38989d887"
    "fr"
  end
  language "it" do
    sha256 "290ee9de5c749d74484a3f816ac68e40548ecf6c44ad458a038f3614462bdfab"
    "it"
  end
  language "ja" do
    sha256 "1416eb7d64c93abe62dd0036b49c3c25c669a0bcd78736d969d77e6b3821cfbe"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "88c9736ece4d8b19c88f1c32f414db13f76af8b835b85ccabf135f767dee2092"
    "ko"
  end
  language "nl" do
    sha256 "a769f9ed18886e488ff9a523969ced749fbfe836b4c5ac997181a40645e878f8"
    "nl"
  end
  language "pt-BR" do
    sha256 "7e21c8c7a0972e2c8188585ee8b8399301fa413c257088f40c2cd0e885c7e198"
    "pt-BR"
  end
  language "ru" do
    sha256 "ec4cdcba40f92757f272a0c8140945a4c13d6e28bca5dcafb1632ae79d70dc1c"
    "ru"
  end
  language "uk" do
    sha256 "11ccb17def4f170e8dd81ef539c595ec72c2fbe3cc5731f69d74430feda24150"
    "uk"
  end
  language "zh-TW" do
    sha256 "3503121c4d1e9d10176e87b6227e2cd13afc09ea68a05688b040948ddad43e22"
    "zh-TW"
  end
  language "zh" do
    sha256 "92c23cbf7e9b096f4584055874cb8453e47f15cdb3863df324174fc52953d316"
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
