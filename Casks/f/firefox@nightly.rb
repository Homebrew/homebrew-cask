cask "firefox@nightly" do
  version "164.0a1,2026-12-16-09-52-57"

  language "ca" do
    sha256 "27ff4a77a292fcd42d403b5e033f9c0ee5176dd53b8faaebe560c1decf1636a9"
    "ca"
  end
  language "cs" do
    sha256 "7b14489312a51e86fe8b60748b829550e16921e20132a2a32ac8f8b0efafdae4"
    "cs"
  end
  language "de" do
    sha256 "f2cd23fad0e398ffa0cdb18c6c320c08ac1df95e0890fbb974efac19a0d4de88"
    "de"
  end
  language "en-CA" do
    sha256 "1b29d2524028db75797577b62cea986e2143cb39a2cb2c82acec299dab35138a"
    "en-CA"
  end
  language "en-GB" do
    sha256 "091f85aaf6acaa9536c91970afe93e096d4b9feb2a77278d888455582119238f"
    "en-GB"
  end
  language "en", default: true do
    sha256 "2ffd24039cda16473a312d03da4381051a0a5ca9b7d083720b538720304ec559"
    "en-US"
  end
  language "es" do
    sha256 "8c7c9cbc3f7250c70026f1256d384b6e8f4f9aca0196aa8725a93e78da25277a"
    "es-ES"
  end
  language "fr" do
    sha256 "9bb93288943129a2d8302ef972b6ec3a081a2f3a4bf536ab7e89d148535de291"
    "fr"
  end
  language "it" do
    sha256 "728c51961a7fcb39d1da3a521cbb471adc4334d3c49b3169ef62958c0a913f91"
    "it"
  end
  language "ja" do
    sha256 "1b9704d5a09fb65cc6d5d03343294e3d08c9bdbf32a2f4cfcb888c3e948f90c1"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "f2e759e33328a1e5e5a14b5aaf16e167875a87bb76a0cdbf6f7ff03d2cff598b"
    "ko"
  end
  language "nl" do
    sha256 "5e96c689f101f4eeb926b065afac90179d4dfaeca1cc0f85a5c424e79ca1c588"
    "nl"
  end
  language "pt-BR" do
    sha256 "40c67ba446e4d814783c2f51f02cc5b219127c086e76ed7afd9a0b5677453bfe"
    "pt-BR"
  end
  language "ru" do
    sha256 "e9a92a0f9f2d8cbf0b045fbf0bc3f5f52a26507f405d5caa7f96222c602512e9"
    "ru"
  end
  language "uk" do
    sha256 "5f401f3305d03b0441b91d015ff6c35c464a351e11bd7ce6153dff7d35950585"
    "uk"
  end
  language "zh-TW" do
    sha256 "3d74d00833dfd1c32b31398d5917b644ccdbb20bc49fb39f732d9310803b4473"
    "zh-TW"
  end
  language "zh" do
    sha256 "919cd7f6c94ceba8245434b2cd9632823fb823c8b433294b306273912dcecc54"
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
