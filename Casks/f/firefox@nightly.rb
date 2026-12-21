cask "firefox@nightly" do
  version "164.0a1,2026-12-21-09-50-20"

  language "ca" do
    sha256 "f852c3d0c1732f92a54f9ec380b751ab98bc974d958d595da68b6afd84ab5e3d"
    "ca"
  end
  language "cs" do
    sha256 "1e1f5bdcd144c4aeaa30f2041ec593bde1d4770004c9f861e49d6cc58ca6c4a9"
    "cs"
  end
  language "de" do
    sha256 "ee61512486c038573332fb6998cec84532c790f8d930145cf582e69995f280c6"
    "de"
  end
  language "en-CA" do
    sha256 "8cfeeaab068ac448a34678d57a7a58e30ba452043534fd632ccac0cfe16b694c"
    "en-CA"
  end
  language "en-GB" do
    sha256 "44dd5e0597edc861566733e8fb466b15dea375083129aeca860160dc4d8908d9"
    "en-GB"
  end
  language "en", default: true do
    sha256 "a93cb125557e6a659930c0ab846e757e8bab59c32c5477e509bdb8fc77e54d7e"
    "en-US"
  end
  language "es" do
    sha256 "c1103aa3c9c576fe9f93157b41ecc347aa32c99a0374f1789bf546d9b35edae3"
    "es-ES"
  end
  language "fr" do
    sha256 "0cdcb588ac5d1badbca440648b463b8e3dede9c8d55a92e419138baf6aae8bd1"
    "fr"
  end
  language "it" do
    sha256 "36ed241f181c2f61eb4036228c350da5fbf59990dd441e1dc656654720e232bd"
    "it"
  end
  language "ja" do
    sha256 "2cfd09c553c60d8a2a82d05f0f0a7bf6ec34cb9d20c9a442fb0327df63672f78"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "d911e6e31f058436edda55393490d39630faff34eef7af4cba8e9b7e2bec71e3"
    "ko"
  end
  language "nl" do
    sha256 "0337946556834719fe8d7c32649dac7cfe528491696a89a618f0ae9100eb65a1"
    "nl"
  end
  language "pt-BR" do
    sha256 "43b807e211904b93cd6a7466ed405f5f915a09fe518094c52705e83be005e0c8"
    "pt-BR"
  end
  language "ru" do
    sha256 "1479229b745e5f7a4973d41f11c8d5da519b8e4ab2fcd86431b7d44b51181959"
    "ru"
  end
  language "uk" do
    sha256 "826a0efda514d9a46c03365190e4df38268e4f143ca9dc8d8f63d42e77bcf9a8"
    "uk"
  end
  language "zh-TW" do
    sha256 "4169d06a9a57aff7cd28e88f69ca9709844a7b6952692f7ce718d8e89fba490d"
    "zh-TW"
  end
  language "zh" do
    sha256 "f9456c40c7f6c60a3b6de70ca4a77c4ffb4976cb25b4a6dbd285842a3f1c5af6"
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
