cask "firefox@nightly" do
  version "164.0a1,2026-12-26-21-08-55"

  language "ca" do
    sha256 "647dcd043bdd1f3d20fb0bb04647dbd902f3e64a268c559560bedac5eb623456"
    "ca"
  end
  language "cs" do
    sha256 "a56836ccc005bd0ad113e372ad08b14e0d67581935f0d8fd66269348bb1d56b8"
    "cs"
  end
  language "de" do
    sha256 "7e3d76bea1cb957cc3d321f68d1702eb17f3f8a57e1ec7fbc6380fa5c54ba702"
    "de"
  end
  language "en-CA" do
    sha256 "2085d976d97145cfba3cc7446ee3dbb9f9439e627281fa4f5532e0be961ca98d"
    "en-CA"
  end
  language "en-GB" do
    sha256 "23bf07d662285e615a736fb10e66429cfc93aea9f28eaea58c6d1911c2032263"
    "en-GB"
  end
  language "en", default: true do
    sha256 "d34a628d49772f809fc44b8ddd6de3f01ecd990c243b9f65b33c96947a18656d"
    "en-US"
  end
  language "es" do
    sha256 "0f41acca9bd6ba05ddf2d8cc173d791e5927bf3da1ffcda4f0f496d0bbe842c4"
    "es-ES"
  end
  language "fr" do
    sha256 "3b164e1fbc6992e3f08663a297a6793e846e6d549f93dd86f3d2d65be66f6cb7"
    "fr"
  end
  language "it" do
    sha256 "e15784b4d068fe660555369b4084ed200ff12e61953cfb068d5553ef4b3dee2d"
    "it"
  end
  language "ja" do
    sha256 "761d8bf359e7488235504e4f2f4cf7da60a3883cbd2899d1d6782b775c4b73af"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "c244a5362dac962543346d0211f987b212c0c9bb3c8b9cf2c2046378bed26eae"
    "ko"
  end
  language "nl" do
    sha256 "fd2b58cdb0b7277eb3ea60fff71d99b88dfb90988606e3f04edf8b6986d3d60e"
    "nl"
  end
  language "pt-BR" do
    sha256 "1a0cdc44e1b72510532b9dfb44542a53a3f417e6e8abb3fcb14f2e1eb02427aa"
    "pt-BR"
  end
  language "ru" do
    sha256 "86189b089356e0352902d25e233b40695790b429b268bf82df5b4fc3a11d60fa"
    "ru"
  end
  language "uk" do
    sha256 "671a1908fddba01870f6140e37f2b6c11ac1329daaaaec8b9f8b70b1f2757031"
    "uk"
  end
  language "zh-TW" do
    sha256 "21b42ca8ac27788d70cae0bd6f7728e0e21775c191dd8ba153e8276fb1bf800a"
    "zh-TW"
  end
  language "zh" do
    sha256 "cbc76d0d240dbf19254aabaaada520f8d6314c88fb7075b91c366bd2a2626435"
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
