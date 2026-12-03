cask "firefox@nightly" do
  version "163.0a1,2026-12-02-21-51-39"

  language "ca" do
    sha256 "f6e6ce310e78b8ee8232c76e755a7b4e88bebcc572d8d0affcec8a7972a8dcc2"
    "ca"
  end
  language "cs" do
    sha256 "e4eb489169ca27cc4050461cc95b6113e3e1f7b545922fcbfdfc216abc73e818"
    "cs"
  end
  language "de" do
    sha256 "e8f300d3040c47b47c597c316849bcde25ae83b943ceecda44cb3ca7885899d2"
    "de"
  end
  language "en-CA" do
    sha256 "4af17f362567d314df878db712e82bb4b5a944ddd8e155a2c578c23f09f281a2"
    "en-CA"
  end
  language "en-GB" do
    sha256 "e3b5ec6ff304ad3ea1c779ad11481bece5e16ad5b3c6c7cac7f43a0825958cab"
    "en-GB"
  end
  language "en", default: true do
    sha256 "06475ea38dd30a4e1588ee0310f40079b70a3d2057fdfd10134f1afd8f204afc"
    "en-US"
  end
  language "es" do
    sha256 "79e0eef2bdfe9df78ccb37ad5eeff244eab7e7082446f370484689266e577ff8"
    "es-ES"
  end
  language "fr" do
    sha256 "386a008fcb6bfe38e4b33d35653797c01072e67e6f0072f19277d84daf7d3657"
    "fr"
  end
  language "it" do
    sha256 "7bdf3fead4885acb01f626edca62f6797ed2f3af915faf57747ed53d82b7edf1"
    "it"
  end
  language "ja" do
    sha256 "c128a5045282154f28dc28af03044765aae54181fc480d2884968b70d0c77120"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "960584cab9dec2456c5fa5bce4a072281828b190500c12fac8dcf58eaa008e0c"
    "ko"
  end
  language "nl" do
    sha256 "9e4d4475f91e71bfd52084c26995e46c6060a0f75eae370b5eb3a6b501d5bdf4"
    "nl"
  end
  language "pt-BR" do
    sha256 "aab0bd1aaead39d7b65e85e26ca1b8d636c8103b8196b23cd1468ad63dfeaee7"
    "pt-BR"
  end
  language "ru" do
    sha256 "c47a8574ecd5e3af73e17a36b7b3cf7f069e28ac02f76902db49025c95b10802"
    "ru"
  end
  language "uk" do
    sha256 "4b0d02c330efb93cd7279a4cf5e9a6828530c721137f9c9954f6b362416f235a"
    "uk"
  end
  language "zh-TW" do
    sha256 "ecf0b0ca28a57cebe6fc7e373e7ece568a212e2775a9b2783f3acc8e9b733579"
    "zh-TW"
  end
  language "zh" do
    sha256 "011d6c44db868ca6850eaccce2cd80879e9ccd1a2955c1a2c67cc2657d65c204"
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
