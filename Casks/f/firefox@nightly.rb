cask "firefox@nightly" do
  version "164.0a1,2026-12-11-09-58-20"

  language "ca" do
    sha256 "025445dfd5188d8c15839907d5720bc8bc0dcb29efd707a9f0e7e14ae18cce2c"
    "ca"
  end
  language "cs" do
    sha256 "158150ba59888533fc6121f6498c79a50670e343d82b948ad3f20e6c284b5caa"
    "cs"
  end
  language "de" do
    sha256 "f44c011b81ad4fbde12bd7de265b8fbdd1cba187f88fc7a29c7b7b5e6a0c389d"
    "de"
  end
  language "en-CA" do
    sha256 "c582d1c531df31101c4b8d0a5db3e16f1153c171236472f92f3f81bfaed19e0c"
    "en-CA"
  end
  language "en-GB" do
    sha256 "92a91889afce53ad139e99e72242ff1b57734b95fc9c660fc8a644c35d942f15"
    "en-GB"
  end
  language "en", default: true do
    sha256 "8a389c46183dc78ce15f7d723d3b4045bb2355d328759b3fa2ef4bf5a4d32976"
    "en-US"
  end
  language "es" do
    sha256 "38ef48c7e1ccbbb087af21b802b69a3d318fa78b128ee20f52522aa97c788e3e"
    "es-ES"
  end
  language "fr" do
    sha256 "08d4e4fa759f03985b709b5ef204330e794dfcbf53232c5d6c0124d54251c53c"
    "fr"
  end
  language "it" do
    sha256 "cbcccdbe66683db1e1a6dff327a6de7644f7a3f3c0df4db0a4b63bb86aae1399"
    "it"
  end
  language "ja" do
    sha256 "3d96862561b320f5444a89287e60c31ed63e1cc71448cc4b15b5a092a3839ac1"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "900c3b92f2b7c111d2b3c865f57bff9a7ce069053be7d21c6b86ed3ed560da94"
    "ko"
  end
  language "nl" do
    sha256 "d08d4d275d4bc5db57a3c15bc931723b32e0b7ba24613ada0245a4668f1bb387"
    "nl"
  end
  language "pt-BR" do
    sha256 "835b4e2b380f3a40770749bb36abad02f1b549d484eb71f631f58056c2e25dc4"
    "pt-BR"
  end
  language "ru" do
    sha256 "33fe37bec1b9b515a3008bc9f53f9cd42d6916776a1647de3aa54e44277b44f5"
    "ru"
  end
  language "uk" do
    sha256 "947be30b61e6c566f8c060ee274257180cacad264f7e2ac5249c174a7c48eea1"
    "uk"
  end
  language "zh-TW" do
    sha256 "24b9a01df01f07f7c21dc4ca0f9ad6485062af46c48fab23bf9f7f225ef8ff20"
    "zh-TW"
  end
  language "zh" do
    sha256 "aa62d218c364680f1ed69fa676414c95a962c8287faa5b5554f3fc01f5d40b91"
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
