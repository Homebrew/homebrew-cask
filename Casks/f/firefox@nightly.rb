cask "firefox@nightly" do
  version "164.0a1,2026-12-18-09-58-47"

  language "ca" do
    sha256 "c4432020fa386c7fa1f0725d49d328fb193309932dcec40fd800151b5e5c55c8"
    "ca"
  end
  language "cs" do
    sha256 "95ba562f90c8294b3cc30a81b6d800d909b6bade1f97d5b2b437cabe57aca7f1"
    "cs"
  end
  language "de" do
    sha256 "0d721cbbdf0b060320ea5b3f0cf70f41768c1cd60cad7ed86b30f1d3635cbdfc"
    "de"
  end
  language "en-CA" do
    sha256 "2b1ca5473379f60710d4930186fa610672f5d5fa69068f17d3a068d6ecc944ca"
    "en-CA"
  end
  language "en-GB" do
    sha256 "53cff121dbab9bc0a63b2ecd53e5d84d6ffdfc6bc49a10d4ff61255441b6e42b"
    "en-GB"
  end
  language "en", default: true do
    sha256 "940c41da8e4a609df911da02124c869bc231977438054390ba71a09c07644ad6"
    "en-US"
  end
  language "es" do
    sha256 "1d568d64d0cd22469e957943b6ed9ed48e52945659dc46b08aeb7a3c74a52dbc"
    "es-ES"
  end
  language "fr" do
    sha256 "1f760ab6c4eb960d6e48f01cb45ed68fa80a0954ed4215e14ed4f8aecd83a0be"
    "fr"
  end
  language "it" do
    sha256 "7556545078a45c9c4364f39ffd42ce11000c990f78659774c544d6b9e63ce8e4"
    "it"
  end
  language "ja" do
    sha256 "6b48af8be100dcf956ca3af31671e5ff0efdb3c38132e152ef537e13cf52475c"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "f047ceae2b2588f4651b302f394193701896465d3f40fd62c542398fe42c3975"
    "ko"
  end
  language "nl" do
    sha256 "4bc0514e17e8e3aa48127575bf9f0581721830db2bb78f803738ce4ed470d8c9"
    "nl"
  end
  language "pt-BR" do
    sha256 "ed1d72445b474b3c62ded4a6ab654df1c43837f0427a0de1f301ab2359d958e9"
    "pt-BR"
  end
  language "ru" do
    sha256 "f917f9911a2c8a2f7698495d52bef064ddcfe5dedfbdfee6aac4cc8d8f3481cb"
    "ru"
  end
  language "uk" do
    sha256 "f9df9a45a98109e341d81018c990e2afb027f7def681261f1a371d8f98fe95ae"
    "uk"
  end
  language "zh-TW" do
    sha256 "91d4f81c26e7f4a23e190216a0eea80b625ddeed4313e1926279f8fefad72c3d"
    "zh-TW"
  end
  language "zh" do
    sha256 "c41bdf6487e61aca88975644bd63d676495742afc2822aa4866324e0f84fd5f6"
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
