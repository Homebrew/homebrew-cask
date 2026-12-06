cask "firefox@nightly" do
  version "164.0a1,2026-12-05-21-00-31"

  language "ca" do
    sha256 "83951947be68e2bed7ad553076e659500ff9d6fa3a6d9ddbab9a201457dbf076"
    "ca"
  end
  language "cs" do
    sha256 "d46c7460c3b2356d2bf793677ccb5473729e462ba83e99d83d97518d51450da7"
    "cs"
  end
  language "de" do
    sha256 "ac63f65a898e0c5faea005b8c6504c371b20515f99b0819e9f7862ae93bbc7b3"
    "de"
  end
  language "en-CA" do
    sha256 "0d897ee598958cd8ef79e4d959750dbcf9fe96be36d3974907553ce7ce7098fd"
    "en-CA"
  end
  language "en-GB" do
    sha256 "410d314c852a607ed9e8cbaf1aa08b2f22109a018d252deb47e1f28b62e864fd"
    "en-GB"
  end
  language "en", default: true do
    sha256 "443997438a94023737821e5320518b3aa66e41795bc68460fd6e51d8548a370b"
    "en-US"
  end
  language "es" do
    sha256 "c257f5e26dc1c095794547cdd44b6888acddf22e4f31ca82ce155ec3c44b2da1"
    "es-ES"
  end
  language "fr" do
    sha256 "bb03bd91f5c914e5c7cd60d381d774ebbf5245ca43f31623c9443b93fe804660"
    "fr"
  end
  language "it" do
    sha256 "2c68498ab528ad5125d129706fa761f01e3b22a1d124ebeb754d9314e74a9acf"
    "it"
  end
  language "ja" do
    sha256 "65cae030626ca0ac8bf4266fd17067e0a952c844c9c18c50935ebaf00b0b106b"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "0ada737b5b01b915a0c5c94a9d38a86f18362401fb78b0a49f93b100ee1e69e6"
    "ko"
  end
  language "nl" do
    sha256 "18c67d5cd371847b073377aec047aeffcf38f8d1d64394004119aa05b60ddd8a"
    "nl"
  end
  language "pt-BR" do
    sha256 "05c4db624a6c90d6332d78fbde0c34aa81485d2ac7d6446b6bfeb7789d207e40"
    "pt-BR"
  end
  language "ru" do
    sha256 "3e70f7519a8df979a05e52f8d43dad5ae4993ae6a30d7707b8635b34683eb47b"
    "ru"
  end
  language "uk" do
    sha256 "8ea759bc10c22fd7fd216edd53bf98263374949683bb529e1e951091224ad649"
    "uk"
  end
  language "zh-TW" do
    sha256 "f54f2bc394679b77b7ed27d9c15e5302ccaa399beaea24e4b9754c073aaebcf2"
    "zh-TW"
  end
  language "zh" do
    sha256 "61c9db5015d7058e6d8503c1f7c7101b026d6d8215a689ff856a8b61106d32a0"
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
