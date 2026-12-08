cask "firefox@nightly" do
  version "164.0a1,2026-12-08-08-48-46"

  language "ca" do
    sha256 "067af8594b36d0e0890148bba21531c81531776aac85d24cc44ac32c7ef434f9"
    "ca"
  end
  language "cs" do
    sha256 "d5c728abc10f5bdc7b423b479b1b322850ae2f953b9b70cbae82d666d3aea35b"
    "cs"
  end
  language "de" do
    sha256 "ecced78e659b456ba9e743a4939c521040cf109df1d23a9309fda46c19bdf294"
    "de"
  end
  language "en-CA" do
    sha256 "b33f7e18049937ef0392fabc0fef2f6f09844ac7f1574dd357d8538d1dbd219a"
    "en-CA"
  end
  language "en-GB" do
    sha256 "406d083905a9ac9df4df2c33ab552c9968afd09029b4b913e764640da18cfec1"
    "en-GB"
  end
  language "en", default: true do
    sha256 "1b9f87f053833e684e0107fed34dc7226bdbb8e02f73e723bfe8323a79d5eb4d"
    "en-US"
  end
  language "es" do
    sha256 "0ad660d8b83f3f9448bede851ef7df1a72c21ea35dd40a60e3b4365d7f0cc5e8"
    "es-ES"
  end
  language "fr" do
    sha256 "1369da416a75a9a697cce9ac5d8fdfdca3476fb0fc34b79f714573de493baabf"
    "fr"
  end
  language "it" do
    sha256 "6c15ad1d7e71e973a100b0275e2529835195f6352854f2fc5a198c59942800e7"
    "it"
  end
  language "ja" do
    sha256 "95fbb82f5472a1852260f0b59aac7eff03c0a41fc1a910f1f5d26728c06d72a6"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "caac4b1be9409092554e9293258f3cff63c372be2e7d779657685d09e03d072c"
    "ko"
  end
  language "nl" do
    sha256 "252ff8ec10df405661734218bb025ba189bdfa54515ab3fffd1ccd13471d2624"
    "nl"
  end
  language "pt-BR" do
    sha256 "0878a4dccdb333939ee59efea309bb5bedf69bf8c76b3912f0a622a673b7d624"
    "pt-BR"
  end
  language "ru" do
    sha256 "b78f8bf6ed99a9dc7b23d7db99f2a437d5fe2c92a4979f7e74678bc68d95b38d"
    "ru"
  end
  language "uk" do
    sha256 "d18deba6401c09e294dadea1777c0be7c82517c249165f8a9fba359ecd61b38e"
    "uk"
  end
  language "zh-TW" do
    sha256 "9f3f608a0ff92ca54c0111e37a02e629b36482337f46fb7ce6f2f78ab6e53866"
    "zh-TW"
  end
  language "zh" do
    sha256 "2b78358425d6b6f506a457c32478e82653c058639888636a19d81d1e8ce4b6d8"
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
