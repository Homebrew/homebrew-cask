cask "firefox@nightly" do
  version "164.0a1,2026-12-27-08-38-49"

  language "ca" do
    sha256 "63e169cf519cd7201304b2ee6bf2c60639547b03f24b64715c88b1e563e1bccb"
    "ca"
  end
  language "cs" do
    sha256 "d3fe114aad51bcfc22479769081d8d2ee21b5542354b054059b9acb561a818f8"
    "cs"
  end
  language "de" do
    sha256 "6ec689768d08758a807c697ae3a61f18b01434818c807734807088efe034d930"
    "de"
  end
  language "en-CA" do
    sha256 "a74ba033c8cd327ab7fb2e00dfd161a02cda5e7c022a78e08672ea0c479340d6"
    "en-CA"
  end
  language "en-GB" do
    sha256 "7fdd56686022b0a336c49ad9792331447477465ee427a52f6427a3ae3cfcc771"
    "en-GB"
  end
  language "en", default: true do
    sha256 "413522e59eb901761e5d88b8f587ca33f608d482c775ad7359444a8096af041c"
    "en-US"
  end
  language "es" do
    sha256 "236fe064c29aaebef35e5e6e6c141431a883966b17ba5b36a27e9f5ed88c1823"
    "es-ES"
  end
  language "fr" do
    sha256 "c4399353bf0b5107bbf3afbdeff555dd843a76ab01240741fe5cda2fa36b2d44"
    "fr"
  end
  language "it" do
    sha256 "f59c3c27676756415bd4a51bb1f94f6e8e1e9cdfd9c608f335c02de5e575c1de"
    "it"
  end
  language "ja" do
    sha256 "6bbfd63e08e072541986c4174f646413a5a589a155b861a318433650b63fbe8b"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "1ff88bb85cd50b07233f89d2b42b87f685eb31d94c61414840a02859ba3ab22c"
    "ko"
  end
  language "nl" do
    sha256 "ce71dc204ddb761439c183a496aff084f13e9b7caab35c0ee89d55c878c8a7c5"
    "nl"
  end
  language "pt-BR" do
    sha256 "f630c968e6da0d2c130a691874ddcf5d2354a4fc2ab2848d7b1fc54061d5ab3a"
    "pt-BR"
  end
  language "ru" do
    sha256 "c8797b9ddd27904eb676e20b26047a1235cca33c56f42af196d218a6d2ed8ef1"
    "ru"
  end
  language "uk" do
    sha256 "0811105666d784b531c63c13226263b0d5bdd62c9f60b09905747d2238e60742"
    "uk"
  end
  language "zh-TW" do
    sha256 "48cf60950a4b7325cc1bf52a90ae987d52234cb11931dd4693e6678d1efd06de"
    "zh-TW"
  end
  language "zh" do
    sha256 "f707350b67edbf0b6dd4d3c1ddb54d552bae9700bc4f0c47e10534ff69b6b88e"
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
