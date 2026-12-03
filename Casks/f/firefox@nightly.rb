cask "firefox@nightly" do
  version "164.0a1,2026-12-03-15-29-14"

  language "ca" do
    sha256 "302ea6a9be2583150f50fce722c6ea09f823c76ae2ab123e98b56c32ca100f37"
    "ca"
  end
  language "cs" do
    sha256 "587de5a5290de713625da6fd6ce14c36c6bb0b112ff506be8adbff220ccaf4d2"
    "cs"
  end
  language "de" do
    sha256 "12b88bb25f1231d936a12b11df7e5525020292d4aa43869a2b735cef02b9d6a8"
    "de"
  end
  language "en-CA" do
    sha256 "fae1225e67dce6aafa11f7487d9bfba417e152a52680bc01adfa6670068243ae"
    "en-CA"
  end
  language "en-GB" do
    sha256 "4a3fa3a5436115ca808c716c6f16c70068ba2bdae01e0d5b19fbb366aeffa789"
    "en-GB"
  end
  language "en", default: true do
    sha256 "3561fdba6ad69e34fc8505913f6113fec7e0989debe19befd613423a545b4ae0"
    "en-US"
  end
  language "es" do
    sha256 "51ec1424e600488486d8ee7a7fa80b0d6aaff8a735476354c66a61c8becbeb98"
    "es-ES"
  end
  language "fr" do
    sha256 "18b78419692e0038e81c23180795ff07b49ec0cb7da1a673292fefdbe07b5ddd"
    "fr"
  end
  language "it" do
    sha256 "31e28bf4f5cd1db93306374a0a5ea293a65bc4a202af7fd3055ea072e368d9ce"
    "it"
  end
  language "ja" do
    sha256 "6c4ab9fd34c569d8ce8daccc7a0da5d81746c11f5e591c14b1e739853e93b188"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "f3433e1a9287dbe4a7946259f89f46972759497217e96ff719b39170b2b73cea"
    "ko"
  end
  language "nl" do
    sha256 "06cc989f65a31bead59e56a5da179b73bc41d9080d278af44dc9acc7d9afa964"
    "nl"
  end
  language "pt-BR" do
    sha256 "d434d3ff239537938008292e48165c4fc17322e4e896ded8c454ded4029c21d3"
    "pt-BR"
  end
  language "ru" do
    sha256 "07ec3f55dc100c318dd17b6dcfeb6909b905d05d36c3d328f706853c8c1bbbbf"
    "ru"
  end
  language "uk" do
    sha256 "e1824d966cb9bd7cd60ea26ab16dfdbc3d6c72627b0f395f049d9b9d686426de"
    "uk"
  end
  language "zh-TW" do
    sha256 "df678bd67e8d86e5d618be1bd2e42b842d0cf8b59d6c285f91dc7f79f2e7c23d"
    "zh-TW"
  end
  language "zh" do
    sha256 "ed3f639801bac247f2fa17de97685057f57ab9b582ff398e01a68e43ff92af24"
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
