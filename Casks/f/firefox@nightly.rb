cask "firefox@nightly" do
  version "164.0a1,2026-12-11-21-46-55"

  language "ca" do
    sha256 "5209fd54b41ca761f81f81f1a7d7364f79ec0890d1f29b04c1d9c74a8a6eebfc"
    "ca"
  end
  language "cs" do
    sha256 "1d65c5c5c16b96afe41eb72cfe93330a32d3612d25dc5caeb1ebedfb1f5fb936"
    "cs"
  end
  language "de" do
    sha256 "fbbbdf7943e3c0ce346d9f7a53c510f5e2b4d0f75b1f7a548d4c57149a2881a5"
    "de"
  end
  language "en-CA" do
    sha256 "9ff69331d7e532801e5a036240b93209960a2d8a3c9028e64f54ce704fb54bbf"
    "en-CA"
  end
  language "en-GB" do
    sha256 "0f3bea1347aaf767b8c097ea6578e15a59268819ff07a1a08c4110a70783b4bb"
    "en-GB"
  end
  language "en", default: true do
    sha256 "14b9b9382f383dcb57aea082b2944a6791b7e7533723927ab34a46dfc86917da"
    "en-US"
  end
  language "es" do
    sha256 "c601e6fe44aedb4544a6c89dcb84c74db8ecd54e4c14abbc52cad9cc8e493114"
    "es-ES"
  end
  language "fr" do
    sha256 "f4ecd6fb0effd7d607c547e560720c9886e9638c5013cab76300fe8577404a18"
    "fr"
  end
  language "it" do
    sha256 "a9092715e0cc539f5da8ca59da81b5f94ee3fee4ca1b2cd3e02a4dbd5dde1201"
    "it"
  end
  language "ja" do
    sha256 "c93f63a2795658d1aa61b3be5496f90bc7b556da30296f252614596b93aca2eb"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "d55b7b3488a1c7075e29136e22c4114c68ff7dc536a9b1abe5a941cf923036bd"
    "ko"
  end
  language "nl" do
    sha256 "970929a04f83a535f1cddbb00ff2f65d3c2463c4d3a78fec157296551239556c"
    "nl"
  end
  language "pt-BR" do
    sha256 "040ba70d28d39ffdf420ee50aa2dac9349e64f9ba53cb85db09a1cca73a307dd"
    "pt-BR"
  end
  language "ru" do
    sha256 "f3f6431e268becb0d1ca2ab039285af12e4be68a7bfc936695b872b488d99e4a"
    "ru"
  end
  language "uk" do
    sha256 "7fd4f4df7ad5ee64ba9f684893dbbeb0459267af9313c63218402779bed6544e"
    "uk"
  end
  language "zh-TW" do
    sha256 "416ed1a4fe7a4cf7040b5ad56520221d6933a11f4fd7b39bf8948515b1f337ef"
    "zh-TW"
  end
  language "zh" do
    sha256 "dd466dbe8489880917bbe9e0dd3827e6f9f3a5273c9a2bf763134ec722a02359"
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
