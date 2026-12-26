cask "firefox@nightly" do
  version "164.0a1,2026-12-26-09-43-50"

  language "ca" do
    sha256 "a4972e64c1dfa8618d30ce8c40720989088369898a1281814ea7ac8e1f104ceb"
    "ca"
  end
  language "cs" do
    sha256 "54c942ecceb3cd1a97a166186d458ea78e61790d558e47ea70889900dbc6b0f6"
    "cs"
  end
  language "de" do
    sha256 "c0b014b8eac14691ad4a0cf1f2e2ead9e303d29cc1fcff5dd118959aa71f9fab"
    "de"
  end
  language "en-CA" do
    sha256 "a8666fb2096cb38d84ad510bd34c7c94f1a1e7fffff315d98ee2e63c4f36b40f"
    "en-CA"
  end
  language "en-GB" do
    sha256 "1ca27e6f1f79b75413ea7e67356530a6f1e2039f99823176f85b1a191813f350"
    "en-GB"
  end
  language "en", default: true do
    sha256 "0b3987357c6e10a99a01a2bbab1c50a3ac3959302ef8296fa2917eba508425f3"
    "en-US"
  end
  language "es" do
    sha256 "272bd386457443ea8b7754638ba78002f30b36b1cb55bfd3d93990c81046876b"
    "es-ES"
  end
  language "fr" do
    sha256 "75851278f13853d5d913b256c99a03bd31dd88c8a51e7007d33ecf0f496a7381"
    "fr"
  end
  language "it" do
    sha256 "156515d9cea7f390b530fa389ba31f09b6ecca65091840238a8f841eb421f10b"
    "it"
  end
  language "ja" do
    sha256 "42d8840bdb093870fc728e5a44fdc035cdc603f3ef6840dd45fffa8e875d7d23"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "c2b731e4f28972f65523addcef8ded299f804f21a1ecc58e9504e1fc6d0e6ac0"
    "ko"
  end
  language "nl" do
    sha256 "4f696b4fb7f9bb21e2319c77a3dca3340536b1b21a4099037b2799dec25df943"
    "nl"
  end
  language "pt-BR" do
    sha256 "ff846d18e4a1a3c989b6a5ad75bb1bef74be057e77d50c2ef85170976320aa12"
    "pt-BR"
  end
  language "ru" do
    sha256 "77e9fba7db1b36d906342dd47d4601ec6b89a72556e053b27b3850c316c760b4"
    "ru"
  end
  language "uk" do
    sha256 "1c508607eab191345033bc77b13e05bfdc58b3838ebd63a60f02de3273395059"
    "uk"
  end
  language "zh-TW" do
    sha256 "f7765366cfe3d82ad2fa9076a1e1dc6e0bbac5354b9a74ca74ed3047cf9e4eb7"
    "zh-TW"
  end
  language "zh" do
    sha256 "fddcb0fe8b1da45cbd459f1a94ff7878699809edd82f3f044fa06f73575cb5c5"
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
