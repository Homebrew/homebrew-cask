cask "firefox@nightly" do
  version "164.0a1,2026-12-18-21-38-29"

  language "ca" do
    sha256 "8a645600274f63ffb73552fb731ceed7ddbbc060f344a4e9460f867db059acd2"
    "ca"
  end
  language "cs" do
    sha256 "3eb6fc1faee5cff2e6c4a6729845f0f5a8474f79904e39d7e09ffcc9f72e61d4"
    "cs"
  end
  language "de" do
    sha256 "6d83f120f0f9d20cb9dcb7f3cd4aca7011b7ed053e25e5ef4ab9960893006ccd"
    "de"
  end
  language "en-CA" do
    sha256 "e1e9dcb66c3c09d4957f730f72ce010102ac67face6698f92b8dc1a6d2f4de25"
    "en-CA"
  end
  language "en-GB" do
    sha256 "257536fb57304257e639b5b51c771d9de189a263c75980d48525e3be16bf10b9"
    "en-GB"
  end
  language "en", default: true do
    sha256 "89079a1cb1455c81ee8433d84292e4fbf7f05db4d214265a81b24f3b4235d533"
    "en-US"
  end
  language "es" do
    sha256 "50a87e33823153f4e3e4b903ae310fb2fd26ec71dccba5f439f2572398f27170"
    "es-ES"
  end
  language "fr" do
    sha256 "acb2a232f701f3f52411c67e4750ca337235f54b15d452ad272624f631a8352f"
    "fr"
  end
  language "it" do
    sha256 "8a91d104258d799f67f7a8ad66417ddfdb6a0dc3c3319dd3c8b44eb2a95da99d"
    "it"
  end
  language "ja" do
    sha256 "de78db6a085c1dc20a4a59827ba215d679859ab452f8c5f754439ca54e9a7d55"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "abbbf3c9d9e435c972b9581e3274cd30defae8acaeffa2cb5858aa224967ce24"
    "ko"
  end
  language "nl" do
    sha256 "70244a6d4902701814377ccdac349f1144f3e787b7a1ba1f96c8af4679762277"
    "nl"
  end
  language "pt-BR" do
    sha256 "508ae3181b6344497991361d448f9046a83c3ab7fd8bec3145cb60364a377b94"
    "pt-BR"
  end
  language "ru" do
    sha256 "aea7a79a9d17ced88fbbf9a625e59524756ffe657d11190e5086b48df0e6adb9"
    "ru"
  end
  language "uk" do
    sha256 "0a60e0952a4e6c17585b64ae6085a27b7419f437783a6f27d6c5fec46ef55461"
    "uk"
  end
  language "zh-TW" do
    sha256 "64e71b4505337de4084b05cdca84fa746b42233ccb7ea2231165541ace36d9d6"
    "zh-TW"
  end
  language "zh" do
    sha256 "1575757c19a26dfebc8411a6fd4748781ada743a604f49b664064dc69b718eaa"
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
