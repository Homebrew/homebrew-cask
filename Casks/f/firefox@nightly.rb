cask "firefox@nightly" do
  version "164.0a1,2026-12-30-09-46-27"

  language "ca" do
    sha256 "3a7de5831576f7afbcf9d57ff9a3c77bc2baec919d2416590e07289650726930"
    "ca"
  end
  language "cs" do
    sha256 "01378e881f0ac6b2c2484da788f23978989579afb8fffaef96023d5459e48c92"
    "cs"
  end
  language "de" do
    sha256 "a66c1992c04e2e80cf7982ea638f52b190b1275271b7a2cd36aae44c487e1134"
    "de"
  end
  language "en-CA" do
    sha256 "fe7019ae7f7458e247012108fb84f3f245a9d8ccdf083a7d0da533dc41e6394b"
    "en-CA"
  end
  language "en-GB" do
    sha256 "e0fae38ac47539e9c8574a4d61924c3e713861bb39fda0e3d0b85008720fd4e3"
    "en-GB"
  end
  language "en", default: true do
    sha256 "f4a609a58e909df3d4e05814308ac1e2eb0ad95b55d8984407f8ff7588fe3935"
    "en-US"
  end
  language "es" do
    sha256 "05db9937416d4d34f0e6d724b661e910774b3d03535bff49e25759092abc0899"
    "es-ES"
  end
  language "fr" do
    sha256 "ea5e62441e5646d060be2818b37a053137e186a4578d341a913b71b84198b82b"
    "fr"
  end
  language "it" do
    sha256 "8f7bcaff0e790dc66305a20a9106430362155ac5475efd9cb35967a680d480c0"
    "it"
  end
  language "ja" do
    sha256 "c68228b8164c45aea956938f993889599558c9fed79f6d2d4293800fdcd442bc"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "b1571f4f7e5387a39abecd7bc9cf1af3966a8dee547e209e628eb9523f16f18d"
    "ko"
  end
  language "nl" do
    sha256 "4011dd563b7ebf7a54fdb2c9b5ed2a2271f2ab6565e2ff312ac3698e0a3a37be"
    "nl"
  end
  language "pt-BR" do
    sha256 "042bf332503cd328f7b3ecc69496350152b05c60a349b0b0ad02c2a0218a9407"
    "pt-BR"
  end
  language "ru" do
    sha256 "b539ce6695b7ff6b196d820586f9181f85ec7c530e450de12c60d715737e0aa1"
    "ru"
  end
  language "uk" do
    sha256 "d3ac1b29f38e7334c0856d471fc9d9de8d6fe98620601256f8ebaefcd0f8da9c"
    "uk"
  end
  language "zh-TW" do
    sha256 "beca67e2b9d637ccec0a68a1dda9fc09c94d1a32c557521285c65a20f6217cb1"
    "zh-TW"
  end
  language "zh" do
    sha256 "3d342f23377f3b9035404fab8a15dbb06b30f8ec4558182d68e8867157e9040d"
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
