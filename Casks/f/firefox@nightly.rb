cask "firefox@nightly" do
  version "164.0a1,2026-12-04-21-59-48"

  language "ca" do
    sha256 "71401f4a5b7f3acb835d9ec42607c4c28c9a2997fdb4d43e45a0a2ca31102542"
    "ca"
  end
  language "cs" do
    sha256 "28e39b15de2d0ded50f288c2db614b5c128fdb68a321dd04bd4aa35bb0221286"
    "cs"
  end
  language "de" do
    sha256 "a9128b94009af83ca7ca245990932d8c8835b20f097af9c14b51aff1ed095a2c"
    "de"
  end
  language "en-CA" do
    sha256 "e11ff4dc76d4ac2af03c74501b5c7841162d8c4c80c80d4e66bba9bb78d284f1"
    "en-CA"
  end
  language "en-GB" do
    sha256 "42c32fa32e8c273cc6c0a2bb73ae1015e2a0dabe70b5c76ef5543aac0de840d0"
    "en-GB"
  end
  language "en", default: true do
    sha256 "a9d4b44a9aa1002278b75b93abd82c31e704cf2cb58527ee1c391463c2179287"
    "en-US"
  end
  language "es" do
    sha256 "f280cf1e822ca10f65a7a0dafb1b0121f012c3cdf23d66d5b6e7879fbaec171b"
    "es-ES"
  end
  language "fr" do
    sha256 "cd723e82445858a62b7d0e0aefb04259f7ac5ee5baa0b5cb6d852c682e474757"
    "fr"
  end
  language "it" do
    sha256 "b65f5fb6b95e1e36ec496a70d60a3629b8f6ecf551b97cf2851a7a23ad13858d"
    "it"
  end
  language "ja" do
    sha256 "742f3af5d715a6e1ca6110976b4c03ac6b2a268090a0f7e2212aaea520797f8f"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "01c85115269fe2df3dadab2cf178e465f969ba81e73ce6b5118df3459aae2d0e"
    "ko"
  end
  language "nl" do
    sha256 "6e6a0f8aad7a82440401a4fca11ceafe1027044ab994cb264217a4fcf7b678a1"
    "nl"
  end
  language "pt-BR" do
    sha256 "7ca89a46933f04788037e8fee7fe823c944aa4ec8ff067c59128a7e5c28ecd6e"
    "pt-BR"
  end
  language "ru" do
    sha256 "60a518d80466ff58758cacb5d11db4c5dc2eab264007c44f9059d65354ddca78"
    "ru"
  end
  language "uk" do
    sha256 "502c7da385f3c340f8beaca62ac332d9e072f7b74b659d8ca1078657069f7ff1"
    "uk"
  end
  language "zh-TW" do
    sha256 "e6b2d5802d9e916ed285fbad396262678da519ccabfdc37297cf76ce1a76621a"
    "zh-TW"
  end
  language "zh" do
    sha256 "c18dc9b0e75e1f935d4a4c6c43f9fcfb9687f69422e5138c8155e4185f180224"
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
