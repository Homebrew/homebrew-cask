cask "firefox@nightly" do
  version "164.0a1,2026-12-29-22-28-36"

  language "ca" do
    sha256 "e8804759eb9226b9b34cebcb4b7dc3067cf6909cbf12dc8241da0d2852702eb5"
    "ca"
  end
  language "cs" do
    sha256 "9ae46670e6e6e65251e1c0afd078f76c41d8c47414e7d9540c29fa55e508de80"
    "cs"
  end
  language "de" do
    sha256 "c2d005ddf4d2ddf0b889d0f1b7109e157fb5c34be0a3a8dabcf99dfa889656cb"
    "de"
  end
  language "en-CA" do
    sha256 "00eb1e058a0e1b2d24b40eeb4a27f5ca53c443056b7eb57b08ad2ab71be58bd9"
    "en-CA"
  end
  language "en-GB" do
    sha256 "4aaba6a7f28514eb99146cdca4665ab40e8101ad27ba980dcdd7a2f176f7ca3e"
    "en-GB"
  end
  language "en", default: true do
    sha256 "25ad3f9f8a2edf0fce99846efc8fa77c048dcc8ac98d72e28370e2a8624cf2ba"
    "en-US"
  end
  language "es" do
    sha256 "ef98a473a54e88aed422b39e3f096d9b2fb114c42737e996b5ee38451f7489de"
    "es-ES"
  end
  language "fr" do
    sha256 "8f5aa9e27167357cacade25f12cfad9fea13c967e43fbb8b2418a2f5699b1a59"
    "fr"
  end
  language "it" do
    sha256 "ef7f0e97c292afef9ff6f914cc5a64d18e887a3680476ac6315a1e0a4b5daf67"
    "it"
  end
  language "ja" do
    sha256 "94af589d9927a583a62829d5c98a5adf30c321d704c5ef9ca08c1eb0f33b3bb4"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "b574ca30a2fb883791cdf43eacaf31b371525430ebb9876a272ee43202b5f7ea"
    "ko"
  end
  language "nl" do
    sha256 "49842e619fd57ddd6e8db98e6aad57ac24f555d56cb7e4b6b57935b6ebcadbcc"
    "nl"
  end
  language "pt-BR" do
    sha256 "09613bca50a2a396965a3f65d22c0925f70db86ade9e38f46f0321e138dd0f11"
    "pt-BR"
  end
  language "ru" do
    sha256 "365a17b440d3c564fa11d2834c16cb364a6f20421c0f4bb89dd7e3b81e66ba86"
    "ru"
  end
  language "uk" do
    sha256 "051ebe7d970aeb5edf7586bf0e2cc6a43c6be280496c38cacdad67694284286d"
    "uk"
  end
  language "zh-TW" do
    sha256 "713991b34a5177bc59db55a2ebd87ef84650d1d25665932f536637fb06d108e4"
    "zh-TW"
  end
  language "zh" do
    sha256 "7f5fa8070b04dedb18c14e32ca3befa35000ba5a8ee7efdee911106c214c20a9"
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
