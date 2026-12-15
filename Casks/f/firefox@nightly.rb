cask "firefox@nightly" do
  version "164.0a1,2026-12-14-21-56-36"

  language "ca" do
    sha256 "798459c61e3ff174abcfecc928df0db733d7b3670c31cdb279b8d07bd2c5ec00"
    "ca"
  end
  language "cs" do
    sha256 "e82c6b3882328acb7afd6c49915ad90a09e29c2b25a067d5709228b4b03294a6"
    "cs"
  end
  language "de" do
    sha256 "5606bc56cce08b35a4b8a94183cf14eab9ce659169bfca0e736d418b03a06f53"
    "de"
  end
  language "en-CA" do
    sha256 "d51316822fab5d6ea9a4eb9b5e2ff4a88867a98151fe92785641c2e33c00565f"
    "en-CA"
  end
  language "en-GB" do
    sha256 "8a1ca7e75bb6e964ca3b4f30fe235762b2649485601d2015f947d9101aee516b"
    "en-GB"
  end
  language "en", default: true do
    sha256 "9ed5eae32936fa24dddc4145e383d452e04af648ba4c84ec513d7ec110e1d249"
    "en-US"
  end
  language "es" do
    sha256 "9d8eb24ba653b98cb62e4cbf410c7dc74335d6e0c1eda9b7dba50e234933fe71"
    "es-ES"
  end
  language "fr" do
    sha256 "ace909b00cc2890ef6c166b49022449c89d4273656855a7a3dec90a87f649bbd"
    "fr"
  end
  language "it" do
    sha256 "3df3ca9db9b0b2ccc6544f20e2e94074983d58684c0075dd18609b6f10551d05"
    "it"
  end
  language "ja" do
    sha256 "d413b1ee9daf5e4020cc2d7ff7c03a5e8d8f05b6514d77b005401dfaea0fa007"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "474a9b108c60606f31de430d62f355784530646b88a9fabf8d8a9537e087d667"
    "ko"
  end
  language "nl" do
    sha256 "95c6b68c5eb737bb084173424f67c551841e1b67fb7b7b805f05b446822a8881"
    "nl"
  end
  language "pt-BR" do
    sha256 "c8555af1bbd32123bb6180532b036d04d80af6e6316a16b7e1ae54119b9f272d"
    "pt-BR"
  end
  language "ru" do
    sha256 "c306a6b044fcbc5cd3cb6ec7c763b4093c9a30d6539da3eae5edefdc91e30850"
    "ru"
  end
  language "uk" do
    sha256 "a7f5e9f1812190be05d8123654271633205219103b455f1167ac796a2009ea7c"
    "uk"
  end
  language "zh-TW" do
    sha256 "10db6842560dbdb7f8d771ec563c01e511485604bf35448559c0ae873254b99c"
    "zh-TW"
  end
  language "zh" do
    sha256 "2510570d7d55f6ae872b1c05b00fb810858f6428d8e977b2013bf916c542b16e"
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
