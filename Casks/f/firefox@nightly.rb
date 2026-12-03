cask "firefox@nightly" do
  version "163.0a1,2026-12-03-09-33-01"

  language "ca" do
    sha256 "cf291e82136529559f8d5a7faa5d63be5963186b5ce9a6d7562ed7076474d513"
    "ca"
  end
  language "cs" do
    sha256 "f36b8369987884d662084df3abc1cb13466bfcdfcc039f79d3b407a0b520d621"
    "cs"
  end
  language "de" do
    sha256 "305e30891168a0762e9a426341692351b4767a16235ff77405e14e66786f6f7b"
    "de"
  end
  language "en-CA" do
    sha256 "e173de0cb95383fb908a7c72d64098ccc420b7aaa7376389a596a1c433c86384"
    "en-CA"
  end
  language "en-GB" do
    sha256 "86e700cb1f62c64f57e6baf10037f4c886c1f28e25ed7f4934816bbaf920357c"
    "en-GB"
  end
  language "en", default: true do
    sha256 "90882c89d01243322cbc9caac858e88c0f77b157e2caddc9838526e7bb28f57f"
    "en-US"
  end
  language "es" do
    sha256 "df12fd99b5e8b2f7915c25515691ddfd72080123d1355197b7118ccd6f3b578b"
    "es-ES"
  end
  language "fr" do
    sha256 "e949e7ad14c88f44495189bd5ee5b75a973943d51fed03719c13be0087371279"
    "fr"
  end
  language "it" do
    sha256 "06611d52ab9d58298fecddaab6badae19add40c13c40315381e59b890253c216"
    "it"
  end
  language "ja" do
    sha256 "03305250a57a12a971dc0a14a02a29e89f65875a009be793f958eb27e528ee1d"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "af9291786a47316e38489f449426ec47be59440ee1b8bf9da16020290f40dc50"
    "ko"
  end
  language "nl" do
    sha256 "57f1a7fbd8ca3fd9cc2a6250a790acf98b9785d98f317b32030c50c067934630"
    "nl"
  end
  language "pt-BR" do
    sha256 "4d45afd433e07a91f8fbe9422c9b217d46e00b5252515f347c56aae2a726f3f6"
    "pt-BR"
  end
  language "ru" do
    sha256 "5f8895dbbb01ffa9f86efd0baca43e0a8df1521a038d70c08000e13c96c54bba"
    "ru"
  end
  language "uk" do
    sha256 "23aba74aa475884787c3bef56a7ad13a83be3c08b5a8b9e6f282d14d2a8961c7"
    "uk"
  end
  language "zh-TW" do
    sha256 "f0be77cefc090fed6649d2ecad24b0fb81ac2591126e3105ecdca13490c6b8f6"
    "zh-TW"
  end
  language "zh" do
    sha256 "68a7c05fec869a61323932bb051b43b385e32ca19e895d229b9f2af17a40a3d0"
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
