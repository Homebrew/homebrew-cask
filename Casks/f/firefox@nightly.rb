cask "firefox@nightly" do
  version "164.0a1,2026-12-19-21-34-07"

  language "ca" do
    sha256 "bfd8bfbfca12fd08d486de122ebd377a5408cdb6e2d829dbf53ccbf039fc8cd3"
    "ca"
  end
  language "cs" do
    sha256 "715d322fefc0435a07e1adac989073ece0216a02c0d4a0515f7b1db878685f95"
    "cs"
  end
  language "de" do
    sha256 "69c03921cd97372e38538365efa555fcb7e1c9375e2fcd101f091d601564c736"
    "de"
  end
  language "en-CA" do
    sha256 "8c93acd2e430029ca7554357a58b55b2ff1d813853b19a80fdeb009643d48883"
    "en-CA"
  end
  language "en-GB" do
    sha256 "1265166d3928d236c6ceeeb1ca14936816c72db9195135ea7db0feb5044aea00"
    "en-GB"
  end
  language "en", default: true do
    sha256 "9e5b71e928e0d13de32d8ad5f20313fcf87fbfce551f0bb5cd6546fa0c524e21"
    "en-US"
  end
  language "es" do
    sha256 "ad03105865aaa059fd4d844ed179087787a221c07524423eda90a902e82225ad"
    "es-ES"
  end
  language "fr" do
    sha256 "86d78dcdf2b46888569cdde35b1b97d9e28603474912ff514c15aa3eb4bc77d2"
    "fr"
  end
  language "it" do
    sha256 "1a13555e58f707bc25e3b5700902117c56e2510faec934422ac08cd6d8dffa5c"
    "it"
  end
  language "ja" do
    sha256 "d5172a9fbab44aaad4cec2adc2c9fdfe10e4448ec1e0e00ddd71f9808f47505b"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "92737476b380f17a8c70890b644917deef266dfdeaf74137a24657b9b87ddc28"
    "ko"
  end
  language "nl" do
    sha256 "44d7054294229b2853ed1da269cc56392b9a8dbb1c92267beb4f21df96013e30"
    "nl"
  end
  language "pt-BR" do
    sha256 "3e40673bf6ca3f1a5741ac56c063c283a059715a1e348fa84cce4a750765bd4c"
    "pt-BR"
  end
  language "ru" do
    sha256 "b2444c1672120cd6a1442a942819018ba64ef58bea235f0ba0255b9698d465aa"
    "ru"
  end
  language "uk" do
    sha256 "df428058809e23d1033061db7084733654da98201b45e5f7c258c5e71f97a5ce"
    "uk"
  end
  language "zh-TW" do
    sha256 "e669797a96b143d6fade1b83872a2be1840931e30cfa0b85b0041fe37a36b404"
    "zh-TW"
  end
  language "zh" do
    sha256 "b8a671efe89272aff2fdfb66caaf32eebc3ce0d054c6e77dc924e114161ca657"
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
