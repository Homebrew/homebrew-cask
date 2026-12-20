cask "firefox@nightly" do
  version "164.0a1,2026-12-20-09-44-23"

  language "ca" do
    sha256 "e0cf4f04d1c00ca0f54c368ef32099bee36ae283a3abcdfaf2b00b44d2a3bdb4"
    "ca"
  end
  language "cs" do
    sha256 "12fc2dcd3dcd11c06823da293939583e505cea2bb31c38165d0a7925ee428d35"
    "cs"
  end
  language "de" do
    sha256 "fae66fce166bf6aeb1904a8916becf7661a9b54cba6dea3375bedccc957d5536"
    "de"
  end
  language "en-CA" do
    sha256 "3db2a81d56a2a25d3d714ccc6b4e53a8cf85306589ede6333610832a85683fc6"
    "en-CA"
  end
  language "en-GB" do
    sha256 "a3d93bd5b7f33a8d83d360eeacf1861c932f14e5dc66ced9aa02ea2ae6e5c63a"
    "en-GB"
  end
  language "en", default: true do
    sha256 "ad16b9221307cf6b698e8395fa1a0a9c5314b9df9a8f19f0e4ecbffb3ee3dce1"
    "en-US"
  end
  language "es" do
    sha256 "0c4a92c7419d6fa7900e91b0b88d19e0d82c7f96dd57cfc7b1327507e6eccbf3"
    "es-ES"
  end
  language "fr" do
    sha256 "34e054b65159d894978b96beb503c2688dc8837627026cbabc41779b34e61e1e"
    "fr"
  end
  language "it" do
    sha256 "73bc45234505fd6400fe279d9afce422b90de7c3962627a2d4f334960b2fc17c"
    "it"
  end
  language "ja" do
    sha256 "2c402c219f18e9474da0830ebb9dff0750e77d70863958fa11a0b8b4a960119b"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "7a59ed93dedbb8193946ffd08aa791f391eebb3ef77afac14d11136ec06ed9ff"
    "ko"
  end
  language "nl" do
    sha256 "bf92ec61f8ac23f0486e1c1e3a435293f7d197b2f8310b411ab5e74543f6ac6b"
    "nl"
  end
  language "pt-BR" do
    sha256 "dee36c5c3c44353ad7e6cd48b9a7915be4c3c20653544588d72c0ffead130117"
    "pt-BR"
  end
  language "ru" do
    sha256 "1c296e0414c2d584336bbd6fb5c6367cbefbd4009404a4ae162829cf60db09a4"
    "ru"
  end
  language "uk" do
    sha256 "add1dbeaf69c381e21f7508d76e1fd6092b071ab4dad71491b6d62f181c22f31"
    "uk"
  end
  language "zh-TW" do
    sha256 "0db0d5af1fa1274d0572718544e7ef6f21b63411341b1d249df36a5ad15648c2"
    "zh-TW"
  end
  language "zh" do
    sha256 "8d15f982edaf126a3e2d139293ced2cb9e47d7cef39983b42bb0584de8004b2f"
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
