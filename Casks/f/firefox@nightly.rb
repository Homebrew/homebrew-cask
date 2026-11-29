cask "firefox@nightly" do
  version "163.0a1,2026-11-29-09-19-50"

  language "ca" do
    sha256 "a5ba1562195febedcc9989e5c43ac37b29de36ad19605a39dadbed788b571502"
    "ca"
  end
  language "cs" do
    sha256 "d301497aea7cde90cd485e7019b15406a0cdae483b619a1593eee04f17bdf469"
    "cs"
  end
  language "de" do
    sha256 "ab2b6b9e84c7481d8a66ee6833ae78c1f9cb2cf2c0a153b1dc1ebdc927073ae3"
    "de"
  end
  language "en-CA" do
    sha256 "364bdb00c92ebc91706ccc4ff82adc457161e63e07dffd3e1ae765d9912471cd"
    "en-CA"
  end
  language "en-GB" do
    sha256 "baf039acdf69a3a6756aff0afda518fe111fbad6b2ecd24362faa0c0a0030bee"
    "en-GB"
  end
  language "en", default: true do
    sha256 "5cbd1887b34363c1652c373c5c3ef759d6e585084affa103a35fbf3f3eb55861"
    "en-US"
  end
  language "es" do
    sha256 "9afe61c38ec930460038882e75dce9b87279d47328bcd4ef0fd382a9a153b0b7"
    "es-ES"
  end
  language "fr" do
    sha256 "97a6f643e6c99746ed6a1d1071c9f129eb1efd46e8e6354e9c0c330b9000d9db"
    "fr"
  end
  language "it" do
    sha256 "e2844bf964d48c573a32b95dbb89abc9ef541ce719dd52a1a0cc925cd458df1c"
    "it"
  end
  language "ja" do
    sha256 "789fae2ef689d6f544b27191a405294505874d68cc4c2e6957247ea11f284cc8"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "d9200c8b48293b7f05b2349127d0308de72dc4c5d37aa0cb935eb97f78bc8a5b"
    "ko"
  end
  language "nl" do
    sha256 "f761e82746d87989932a316fbceafcdd7bb4c35c2f1c43a51eb003716e752ba8"
    "nl"
  end
  language "pt-BR" do
    sha256 "60e5680a2b1f88eda0eb00fcf469c4e6a55a112e1be66644e92cf31d7b589ff1"
    "pt-BR"
  end
  language "ru" do
    sha256 "e16030845a02077eafbffe4f2ef94dfccb6b972612f6ab7c6ac31f82e9b37d33"
    "ru"
  end
  language "uk" do
    sha256 "2d8916916308a80de8d2f698c799a0ab90e0f24f0a3a4cc489f5315f7aebf098"
    "uk"
  end
  language "zh-TW" do
    sha256 "c8b0f6ed459b50340ad8b9c25d909dd8a410b74b56cadb6bed141abe5ca129d1"
    "zh-TW"
  end
  language "zh" do
    sha256 "a73b5a8a0fd02c6a0517a2cd9d919070b731d41e5c3e0a0fcc28b158b50fe19f"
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
