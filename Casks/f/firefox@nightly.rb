cask "firefox@nightly" do
  version "164.0a1,2026-12-09-08-51-51"

  language "ca" do
    sha256 "2aa5442448cc34f1d5265210d9177f7d8095d6eea05bf3047d6b401d2f6ab82f"
    "ca"
  end
  language "cs" do
    sha256 "42d409ef24e3b4ebdddb56b62f59b02bcc141df254c4b4d51d828b65bc54b056"
    "cs"
  end
  language "de" do
    sha256 "bf172e6b6ba58e3795778a19d2e5e8d7b0abb54de3714958c6efd4415adaecb1"
    "de"
  end
  language "en-CA" do
    sha256 "8dd79ffee3a56155559d1994a747db23ee282f063085dcb829fb26d56a28f211"
    "en-CA"
  end
  language "en-GB" do
    sha256 "a381cc18dcbaef3d709eab1dad143fd40496a80a0a59adffc8735762063a0c7e"
    "en-GB"
  end
  language "en", default: true do
    sha256 "9dda3e4af65df2ed3d7f32e681471ae4d7f57caceb83daea1282eb4882118817"
    "en-US"
  end
  language "es" do
    sha256 "c86254bec0376981b9c8990ba214cdd7e01af268be9c42b347e843e58dda3b3a"
    "es-ES"
  end
  language "fr" do
    sha256 "3405a8481776235e95916dbc3b3869661f456ce70416c8700fc0c2c85a9bab87"
    "fr"
  end
  language "it" do
    sha256 "a410f94513e1202301a6c1dffb705f4c8fadaae9efbdc6cb81bc1a7c8ea1317b"
    "it"
  end
  language "ja" do
    sha256 "b3c5d6c2dbc4d06a417446e14038b6ec1c82ee96924b8e711fb995c283b69abe"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "a9b132499f13e7408c4fd51253006136591f94afee9ad27100d8a42032333879"
    "ko"
  end
  language "nl" do
    sha256 "438f1bdaa38a3d801e931197373004209d9fcdbe2d265dd7c6f461e29e138cba"
    "nl"
  end
  language "pt-BR" do
    sha256 "e904aa6305ee6cd5830a16bccdc2bba804283ced1263d05ef32d699d7bf2506c"
    "pt-BR"
  end
  language "ru" do
    sha256 "ae14393288ce7829c9f6762a4053581c8f898531818f25f6b65f72ff9defb4e5"
    "ru"
  end
  language "uk" do
    sha256 "92d2f619856ca652a3b0aab1b8b9c3952650ed67212d12436fe2d8e3f827fbcb"
    "uk"
  end
  language "zh-TW" do
    sha256 "f0347a0a86957f0b2475559f8e4ef1a62459f3a732f9fe9675b8bbecb9472f8a"
    "zh-TW"
  end
  language "zh" do
    sha256 "2780bd90bbbd6f3d787021a4faf8a928a7a5988a2264ac22d1a7f336398da961"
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
