cask "firefox@nightly" do
  version "164.0a1,2026-12-19-08-52-30"

  language "ca" do
    sha256 "d7144fff7599c3aba8e97fb833c6d7a2255aea1cabe45e13273f8a4e72768542"
    "ca"
  end
  language "cs" do
    sha256 "9ea66fe2deb8e4e92e43d6f4518897f53189d7684d50f01b2caab6edfcc3d43a"
    "cs"
  end
  language "de" do
    sha256 "c4d24eaf247b28c75ff92d25ec7c9dbe705268d187b2638116a4c9a3822dd488"
    "de"
  end
  language "en-CA" do
    sha256 "24ae68c23ee527488268e9080e3d1e1939116b61774a770fccb4552869f96aea"
    "en-CA"
  end
  language "en-GB" do
    sha256 "c072734d2d1f0df5184caf57dc3bbfe17891986b13819844a35f9c9e83ca008f"
    "en-GB"
  end
  language "en", default: true do
    sha256 "7ef04ecb88fc1d11355b6caa94d35909dea6f224eb3473f88e5241fdd6c207cb"
    "en-US"
  end
  language "es" do
    sha256 "0f407959ca8ed07beb20d7ff0150b9eb739a581129d3dde7bae2c74465d83370"
    "es-ES"
  end
  language "fr" do
    sha256 "fb341b82a9042b7761ddf6069560fddaecd819879a8da695752d3d5ce9052934"
    "fr"
  end
  language "it" do
    sha256 "d4bdad6ac98dc3b35bf045b2ef1c8222f3a96e8b829e8d56c85d0ce796496ee8"
    "it"
  end
  language "ja" do
    sha256 "8ec7c345d26900cff1782869acea4a6e46519f318df895b5a45f5f3ab426d3b7"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "11358d311b1bdfa729e9790131daa9205763819dadb1d0645631d00f993aa562"
    "ko"
  end
  language "nl" do
    sha256 "45f4b832d696ec4612a48efef8da2dce49fa2590406f73dad04480c497015838"
    "nl"
  end
  language "pt-BR" do
    sha256 "8886caf7982befe84250512bb679d58ebd51f818ce96481df1cd59d8ad3bb5a0"
    "pt-BR"
  end
  language "ru" do
    sha256 "8af6b8ea3507609ef990755dff01668eade1a0e69f55dc5bd425baf32a12ac9f"
    "ru"
  end
  language "uk" do
    sha256 "626895b581c31fe531bdbc04acf043dc09e61bc215b35d2d89b779ec3a8d449b"
    "uk"
  end
  language "zh-TW" do
    sha256 "4b6facd93ca9ca78705a41f68161c311a5dcd1929ec90808e177cf60474ad067"
    "zh-TW"
  end
  language "zh" do
    sha256 "1a685ba0d1e9b96d6c6b2e63d72b67e9e831018b6939c909d0a9a02b7314a7e3"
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
