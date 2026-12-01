cask "firefox@nightly" do
  version "163.0a1,2026-11-30-21-17-06"

  language "ca" do
    sha256 "8e3755e181f57eb9832aba87a344730a052b6048d428bc40479247bdd7b22520"
    "ca"
  end
  language "cs" do
    sha256 "29eb93fdb4791c8a3add315de42b5cd21826db0cfa697a55e2eb8352c83f0158"
    "cs"
  end
  language "de" do
    sha256 "1cc97cf71a30907629fd8ec946fcb0603f0c3b749613b735b5e4380b23ed2153"
    "de"
  end
  language "en-CA" do
    sha256 "f96cede3755c627eae7286d949fc2df2115da37f959c6e9bc8117e0ecc926fbb"
    "en-CA"
  end
  language "en-GB" do
    sha256 "fee65706504e03401b3283839f185a27b90b15e4bdd6a05529d4d886febfeb3a"
    "en-GB"
  end
  language "en", default: true do
    sha256 "8bfaf6e85190672f4b60725ac2ce4ae420da6b1d4fe15d5cd68153ce7400de86"
    "en-US"
  end
  language "es" do
    sha256 "05faf36bacf085f0faacfb54ab905896739e2009244836a5a7362eca4bfdb044"
    "es-ES"
  end
  language "fr" do
    sha256 "24834bf5b97ffe2788404b467c0317a8c357d311311d1a25e91e86f896da5205"
    "fr"
  end
  language "it" do
    sha256 "f6e7c9a4b3da31d7fe31d49ed2f830f777425a385cf0052d29cc77279732106d"
    "it"
  end
  language "ja" do
    sha256 "15427290237416b5ec369a70b1779c9d3eab42954285363e5bf051725e9c981b"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "d07ef054bee0ba4a1e58a490d367615dac11be02a41b27f425c84c20b8a16fa8"
    "ko"
  end
  language "nl" do
    sha256 "cf419f774e82527b52fade9f8dda82dd40880e0555bc29eac3f03f7c05773618"
    "nl"
  end
  language "pt-BR" do
    sha256 "be3ac0806b05aa1aafe231ee429835220fcd0f3a9411844864dca4dc99facb06"
    "pt-BR"
  end
  language "ru" do
    sha256 "fd614cb6333770ce873244ef6c364d67ceca219be454f3ceb011466c9851e790"
    "ru"
  end
  language "uk" do
    sha256 "c39da3677b1b14b66591f5895d9b7c9d90e490997f875395984719dbe4414f9a"
    "uk"
  end
  language "zh-TW" do
    sha256 "3146bd7e0088e1c392b26032814d33fb5ce02fb8928892e7fb0ee87d3daf655f"
    "zh-TW"
  end
  language "zh" do
    sha256 "4e39cd6c27ae1ce3fdf70567f4205e7379a6592572dafbae548b628a97693202"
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
