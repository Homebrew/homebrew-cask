cask "firefox@nightly" do
  version "164.0a1,2026-12-24-19-03-53"

  language "ca" do
    sha256 "83eab0605d205005abc255d2432a1fc0db289e5e71d10a9cfa4ac9d6d79b52c8"
    "ca"
  end
  language "cs" do
    sha256 "187466138cefd0d078a8655260e0bc4bc0ef2d1a4217c552e37f3a663fd706b0"
    "cs"
  end
  language "de" do
    sha256 "5205712bca7cb8f9ca10eaf5b88f9d87632dead8928714301b489e794c25d9e7"
    "de"
  end
  language "en-CA" do
    sha256 "9d8db44f0ac8b4fcaee4a2b341d07c13e9f01e1bc61c9edd3749ec8a66901a50"
    "en-CA"
  end
  language "en-GB" do
    sha256 "a30d0392948c8b92db99598149ae895de06508698eca5be9d91f9b51a5103a67"
    "en-GB"
  end
  language "en", default: true do
    sha256 "035381273cc505293f2f58bc78b80126375a16954946dca8d3fbd3f3f153e394"
    "en-US"
  end
  language "es" do
    sha256 "140176dbc2687874fcd96f106e59df2e9c0855a690439610d214ba5f9dba945f"
    "es-ES"
  end
  language "fr" do
    sha256 "856d720777b48ca2c1c60ae1e94fd99ca56f7795c1871b0c2ba3405abae22611"
    "fr"
  end
  language "it" do
    sha256 "bfca6a3766b4b55e13e4403c33d08aa5c0988b82e4de935d2d4cd66736f4e193"
    "it"
  end
  language "ja" do
    sha256 "859444481b29edaf671daedee27a648e9d43356b041f1e1862bfaff905c658e8"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "744063ee67d4e3c654dcb59b51dc8b1a666147028ea76303a869d938ffa928fa"
    "ko"
  end
  language "nl" do
    sha256 "7a2bec40e48ceaa7792009e13ef225adbfb4f669abb6d85d3e176cc837aaf91e"
    "nl"
  end
  language "pt-BR" do
    sha256 "9e88f0a837e77c9320d85a68b7313b5d8d796fe8feb6006ba6236c8a1c1f0eb8"
    "pt-BR"
  end
  language "ru" do
    sha256 "be809db2fc8a2d3b41717cafbc5228d7e73cb30a9e14342b9115e8ca1b7bfd91"
    "ru"
  end
  language "uk" do
    sha256 "733045683141b27b4b2b6547c1327102b984a6abeb05f66475bcfb60cb4bf8d8"
    "uk"
  end
  language "zh-TW" do
    sha256 "fc82ab61cc4b1ae697e85b801712e37c9431b3673924fe9333e45181c9da833f"
    "zh-TW"
  end
  language "zh" do
    sha256 "3b14c2c6c01ae5d8c85e0d07120c4fdb555721437f3936dabbdad793249a9fa5"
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
