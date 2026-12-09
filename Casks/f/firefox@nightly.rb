cask "firefox@nightly" do
  version "164.0a1,2026-12-08-21-53-51"

  language "ca" do
    sha256 "8c86f19e3e44eb947713cbcdd56d4815a7835a522e21f0a25ccba62b738f066e"
    "ca"
  end
  language "cs" do
    sha256 "8994e9184886a1c7e1d97734763b9a56409f6509d0c0e646d8521b75944d0ed9"
    "cs"
  end
  language "de" do
    sha256 "ca5fe88bfd43ab03a3c0d95fa6dfaf94bb73c4ab8de644c2e37b9642f102f892"
    "de"
  end
  language "en-CA" do
    sha256 "39ecd61ce9d3c61a9192d4c2bd7e05b9ca94bc56e9da186ae23583b27fdd3cf4"
    "en-CA"
  end
  language "en-GB" do
    sha256 "9aaff6f817955f33c50277ba184a2b491832afa134b25096ce9ba450e471952f"
    "en-GB"
  end
  language "en", default: true do
    sha256 "df8970810540ccab3f3d6f3476a6ddf02c3e8d1611b488a2afb06093d8293060"
    "en-US"
  end
  language "es" do
    sha256 "fadebc1725b022224b95a91ddfa613ee36774f96c7d99584f3d54af8abe5c92b"
    "es-ES"
  end
  language "fr" do
    sha256 "2fd1350b742e3685299305a3984b716e4f34c79dfa5c248dac33adb495499711"
    "fr"
  end
  language "it" do
    sha256 "3e3fde39b6be9e6957d5c01aa5cb9651e71aac588a4641ebc0c68bcf59d8b187"
    "it"
  end
  language "ja" do
    sha256 "9eb0da543ca1ecb5d643357e208aa08bdf20185cdd9f623297141c7ec96b5ffe"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "766100824289533133da785e375fe72bdb1d59c0d5f75f7fa4708edeea8264a0"
    "ko"
  end
  language "nl" do
    sha256 "7d9f4e5cd7ed4fc35806ddd179ac0e8a398525029d9144848f904267f1e0b9ee"
    "nl"
  end
  language "pt-BR" do
    sha256 "2cafd69cf0dbaa0b8a5712f7a20788f6f4c2b866c6c4a59577770620ac623ed2"
    "pt-BR"
  end
  language "ru" do
    sha256 "5731ac852609e759ac9b38ba3bac6edf65a8153ea21a49d1e0bfb1597cd22b3d"
    "ru"
  end
  language "uk" do
    sha256 "aaa74e397726e97502b77ba8f5a46390c76edbe12143a95415a80b5808bfd0a9"
    "uk"
  end
  language "zh-TW" do
    sha256 "edd4d967edef209c660ea9b4aa3e9e95fed597ecb0451db1b543a0deb246cdaf"
    "zh-TW"
  end
  language "zh" do
    sha256 "90a609d8cef7b54cd4c0fa2c819845ac09493f7238261cbef4f56086b637defb"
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
