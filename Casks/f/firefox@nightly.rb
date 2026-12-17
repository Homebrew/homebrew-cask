cask "firefox@nightly" do
  version "164.0a1,2026-12-17-09-45-30"

  language "ca" do
    sha256 "115089a017fd8c37249ea21658bd9718f990f366c294e4e54877f9957cb99bb1"
    "ca"
  end
  language "cs" do
    sha256 "f89ed38307da63b105d4f519f264c7dab49cc6a695637ce2b286d4200d74249f"
    "cs"
  end
  language "de" do
    sha256 "67429a521efe393039e06e008a98a716b5c4c882ce357ce0aab3155cf75ba929"
    "de"
  end
  language "en-CA" do
    sha256 "0e91263675f7e3f97350b64796c6361db15be280e60c13b7c9595e0586173ce4"
    "en-CA"
  end
  language "en-GB" do
    sha256 "26a296ffbd456aa4f447a9103848273c61f9e630c3af00626538ec2ea5eea781"
    "en-GB"
  end
  language "en", default: true do
    sha256 "97081debf35e9f79deb9bba53adada7fe0fd4b192923b432af3b13f9f849b881"
    "en-US"
  end
  language "es" do
    sha256 "df70bce74b31f7d7c4c4ec4791ccdd0e95efe9da5c67a0d247ab0b52e8f683e3"
    "es-ES"
  end
  language "fr" do
    sha256 "1c280dbde09db86633f0f2e7f6b40f08edf8e9011466f2f7b11d1c992b2787ee"
    "fr"
  end
  language "it" do
    sha256 "bf9f55aee3f08750c8fad7b365a5decf76312ff9011756ef671ec014a7683f41"
    "it"
  end
  language "ja" do
    sha256 "add688a6f3cb84ac86808b0109fabab9b4953431094ae586e944298cfe6fc46c"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "c62a5665fce8f9b513bf10111417d0ba514903c3fb375fb35b6526f0a98a0bdc"
    "ko"
  end
  language "nl" do
    sha256 "f7f3061496638d85954bba7d4f22c240fbb8288af1ebb4e86a1f3077dd2a2316"
    "nl"
  end
  language "pt-BR" do
    sha256 "391b9f2365d6c400dfbbfd36bae50dc671dfc40c1f6d635925b1dc6b766b8fd7"
    "pt-BR"
  end
  language "ru" do
    sha256 "ea07cc445e0d128311c269b742e0ff2be21e65e22925b1380d8e5eea8666273c"
    "ru"
  end
  language "uk" do
    sha256 "423e19399ebaee2c2d06f8bca6ed5e5a2bd7918f0df4f934adb5a68200923d8b"
    "uk"
  end
  language "zh-TW" do
    sha256 "5e47f5bd813f5d10ded0e62a8be1e9a6367961499f92443a3c80ef200f86eb38"
    "zh-TW"
  end
  language "zh" do
    sha256 "ebcc6ac54e5b586f1aaf0ff1cc0168c5f68b6459233949350ce987efd6e6c858"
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
