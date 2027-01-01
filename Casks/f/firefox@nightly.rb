cask "firefox@nightly" do
  version "164.0a1,2026-12-31-21-37-11"

  language "ca" do
    sha256 "88f81f7af3d8c8fb9edb118236535d0e2226bd68c646a24a045a4926ef060880"
    "ca"
  end
  language "cs" do
    sha256 "ca894fbac34f93d481250c4a47e261d0186f6fb6111c605cbe5175d0a1cf6bf4"
    "cs"
  end
  language "de" do
    sha256 "2040576e2753d8704dc1235ad7b7a65c3889a4f1f6ac58ccce7d16f976aa6922"
    "de"
  end
  language "en-CA" do
    sha256 "e2adb4b3bf87a1098e3cd3b0de22ad7041ab8c5daf67f8e431cb65533efe3816"
    "en-CA"
  end
  language "en-GB" do
    sha256 "016f993a988b67a9c9020a373c99fa556298ed239d0f9956a04cfe0d622230d3"
    "en-GB"
  end
  language "en", default: true do
    sha256 "f1f47369027a3a1171254ebbf82901941aa5e7b4481c8ff0c5ba4f7c016d73ef"
    "en-US"
  end
  language "es" do
    sha256 "b0f9ee3291515022c1e2d5b78e931dbba1645c603d4ee939b50e88c6a37eb057"
    "es-ES"
  end
  language "fr" do
    sha256 "a921d773bfe599a2d7dc5613a9051fbc184b0cfb9b89a7f322ae91af2b97e773"
    "fr"
  end
  language "it" do
    sha256 "223d0e495e332f969aa2cabb8fc512d7e84c7fa9fa8b832f48454f91326b15a2"
    "it"
  end
  language "ja" do
    sha256 "65f6392ed064757aa2651510612c416e04d88571c8d59e85a9b26ecd0816bece"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "8c1e5585eaf2f66530e89d27f9d19a77ae8d47b5cb2d7df1adba717a6abfe227"
    "ko"
  end
  language "nl" do
    sha256 "d3f1ab252f643de344f24c1478e6819fd4b011c496dfe67614abfa2bd91c4850"
    "nl"
  end
  language "pt-BR" do
    sha256 "76c8e38de53b27ed888f9561043d8f83194fa892f79ca2d919db94a49306c287"
    "pt-BR"
  end
  language "ru" do
    sha256 "57de532ac65e39ba191ac197bd0b9bf354400c6552c30fa92ebf518ef7586874"
    "ru"
  end
  language "uk" do
    sha256 "8d18eb3505d1871132a6039e40eecd31e7532ffdcf15e632a7517352b8000557"
    "uk"
  end
  language "zh-TW" do
    sha256 "42708ac3f0c6e40693beabd86d98297d2569192d5b9962463c8110ba301bcd2d"
    "zh-TW"
  end
  language "zh" do
    sha256 "ceb501e7c15fc6d284b44dad1c658eea1b71d3a86851f2a6a8c4e5999a44e71f"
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
