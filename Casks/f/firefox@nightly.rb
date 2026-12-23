cask "firefox@nightly" do
  version "164.0a1,2026-12-22-21-42-46"

  language "ca" do
    sha256 "c6677dfeb5dd6b484642c196ea83afd3560b06d55f36c14384e09549b4cb70d3"
    "ca"
  end
  language "cs" do
    sha256 "1eaf71e398744d487336f89d451834697a1406b01cfcfd9f98cc55b46419f14d"
    "cs"
  end
  language "de" do
    sha256 "289c522ecd51ffd6fadf96db1de31c3ee0d395c89003ce6bd6207eb96a00cfba"
    "de"
  end
  language "en-CA" do
    sha256 "cc467d97b16fbec055f330a534e1b75e7dc0cfc5fc8bf9efcceee785bd942af9"
    "en-CA"
  end
  language "en-GB" do
    sha256 "1d50549d295e2bdddfac090ec02763b78afe2aa24e53ef108944a899098651c8"
    "en-GB"
  end
  language "en", default: true do
    sha256 "fc76ba68820524d463726260b59ad79d0f9e5ed412e545952a13bbe32bad24d4"
    "en-US"
  end
  language "es" do
    sha256 "9e2effbbb92fcfd8b9cc8c6d25f68560d45ea5ae6e76f82c8dd7fc95c4f68086"
    "es-ES"
  end
  language "fr" do
    sha256 "708ba6958dd97b9a47853a999e5df08833698c86dc69e5b63801dd07770f5960"
    "fr"
  end
  language "it" do
    sha256 "8f0f482bbe7ccdc803d9a0d0eab1ad7de3096e7a7b021eb015c226e24f95353f"
    "it"
  end
  language "ja" do
    sha256 "b81b4d3fb30284a03a079824f26be59170fa833986691e3f76453d219e96fc68"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "86df4881ec5989bfc8fc453426b492c15ae3f4f589b56764dd97b8817d6442e3"
    "ko"
  end
  language "nl" do
    sha256 "0eef344c9bf1312001ee9c9f652dc5a00a2a37d7b91fa67e64829d40449e7e1b"
    "nl"
  end
  language "pt-BR" do
    sha256 "2538277a17b0b79f57e908c34b1aaf339bf7306f2aacbf75911cc9e2c161f62f"
    "pt-BR"
  end
  language "ru" do
    sha256 "0ae8ae0819a47270e48f317e137f2397fcc5884804dc8bbe848e7c35c7035864"
    "ru"
  end
  language "uk" do
    sha256 "8c0010757d811ff8c907b25234b317e8d238ac1bc6bff165108a986cf03951c1"
    "uk"
  end
  language "zh-TW" do
    sha256 "419746eea370bbfc4a4a73049652ca8f163c036dd2917c05286df87965e7d1e2"
    "zh-TW"
  end
  language "zh" do
    sha256 "5c1a872e9484f7324849d11d530b5323d0b1305f06b415d1c3e3cb7167d1d2df"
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
