cask "firefox@nightly" do
  version "163.0a1,2026-12-01-21-33-52"

  language "ca" do
    sha256 "9f4e5503722c5612146a8e32da4e8493014925be2862afc86c4224aa97135bd1"
    "ca"
  end
  language "cs" do
    sha256 "a2f74ab58a3968293c96eddfe5cf323ea7bcb081c4ff5f6c5961d0ae4cd9d96a"
    "cs"
  end
  language "de" do
    sha256 "64273b8fa3e906810a1a789e6c99807a8d8dc511527141da710949423f7998ef"
    "de"
  end
  language "en-CA" do
    sha256 "27c31a409c6aae57d4e0fe540c734bf74e2f1fe94fabbfdaed7c86d1ffc6c66c"
    "en-CA"
  end
  language "en-GB" do
    sha256 "c4515c2050d9ce0274a07dd643866b57b78c4e38c37f39802b64a06ab789db8f"
    "en-GB"
  end
  language "en", default: true do
    sha256 "d1228053a43be9a0e43aadc4ccad4f8a94fdc1813733b400865ecea443743be4"
    "en-US"
  end
  language "es" do
    sha256 "f2f87c33081f3d5596a8ab03b3c8426e5016db74a72f80b241cca97a6a8d9cdf"
    "es-ES"
  end
  language "fr" do
    sha256 "2a491d511a18f340d8572199a7429c13c61c50e5ee1df183220ecd9e14c4cc48"
    "fr"
  end
  language "it" do
    sha256 "79be0624c305d6fa5d82c48c63d34725c485db25630b971f22c33321fb59f7df"
    "it"
  end
  language "ja" do
    sha256 "b9215062c1d390a53ce4271f66f047d6f948c79dced8e3097ed114e96cc2eb12"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "0eaedaa22aa410b66a2168378bc3117a65881424584350d971e468810622e253"
    "ko"
  end
  language "nl" do
    sha256 "c3b04021bfff82bd4abb9462925d156d2adbfb1bebfa2daac5779863e3ab7f26"
    "nl"
  end
  language "pt-BR" do
    sha256 "4c49a503d7c300a7155a5eb0af38fcbed5eb26441c2e1a9500da842b38f66c90"
    "pt-BR"
  end
  language "ru" do
    sha256 "5070636b562af4071f3c684ceed8d13063e04440e7f5fc8394b2b93f92ec3740"
    "ru"
  end
  language "uk" do
    sha256 "010d2e6e503529b7b9410200b66dca9209f17ddc13b311c19757fe13291e695f"
    "uk"
  end
  language "zh-TW" do
    sha256 "b2bc633b2925bcfcded8822d4cab906b7b911519d9455f28e5b817e9b97cc56a"
    "zh-TW"
  end
  language "zh" do
    sha256 "8bcc3502f42aeb436fb0d91d9b7e02fb9560a3e15bc3c7d3ce33e735e3fec6f8"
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
