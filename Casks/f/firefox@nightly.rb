cask "firefox@nightly" do
  version "164.0a1,2026-12-14-09-57-40"

  language "ca" do
    sha256 "714c05f0d562d48a30f5be0c0dc5c28617d5902b0ae11957732469bb13ed98f8"
    "ca"
  end
  language "cs" do
    sha256 "4ecdf80ee7a7a53ee6ecb57556db0adec2fdc9666002aabf1bbae4268a233c1e"
    "cs"
  end
  language "de" do
    sha256 "25babbeda153ee8e904799cac72cfa0ea9b6e5f1bdcd54272098249f298dd11e"
    "de"
  end
  language "en-CA" do
    sha256 "e0daa81cfe4f2bdbffe5395450c93f13c2ffad8d3e1e4431cbff0d88a287e2af"
    "en-CA"
  end
  language "en-GB" do
    sha256 "7f52f6e23c6dda8aaffbaa65244e92a3a6d9a73597ddf8af3495513f40c17a80"
    "en-GB"
  end
  language "en", default: true do
    sha256 "b93d630eb263f75569e73c10d627a0b0ebdee9811062ba8d969f7376ec494df7"
    "en-US"
  end
  language "es" do
    sha256 "4f9ccf6dd1bb6f57094a1127d21d610dc9b260ff8653dc5a2089a865a2ef08c9"
    "es-ES"
  end
  language "fr" do
    sha256 "196d1f0e1a4aa98cf333247b8e2c6e45563d8d0007ef3b9b9dc2e09c9e7206be"
    "fr"
  end
  language "it" do
    sha256 "837f5c57eb7d0badd5e5dc0dee08f1c40c0674a9210316ca0dff9bc322770dcd"
    "it"
  end
  language "ja" do
    sha256 "60150338bdc3ddf70581fbfbef845756cfc87f494ea47e298131a589421da391"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "ed6c233b13e4a4cc8d67040bd9b0863006df81679ca082ed268afdd55a8c98b2"
    "ko"
  end
  language "nl" do
    sha256 "2418f86d61c7c96e9dc2079752f02f77e705a1d530a9d07ccbe54b1079001e4e"
    "nl"
  end
  language "pt-BR" do
    sha256 "e07ea63c841356392e1365c47ddb11a30204c5d79f6314d1eebddef0cc7abe92"
    "pt-BR"
  end
  language "ru" do
    sha256 "b84782a981d6a8689d1d1f9e5cb9fac40f4fb9c983970cee6a19e45e3738b3a4"
    "ru"
  end
  language "uk" do
    sha256 "f9041ce3c9bded5ae6368d22798d597c0246f34ae86bee790d9fa7190ea19cdd"
    "uk"
  end
  language "zh-TW" do
    sha256 "d715201e62562768e944f8f69ee1f8437909c054dfe69d1dc57c24d81e666906"
    "zh-TW"
  end
  language "zh" do
    sha256 "4f35722f2eadcbc735b47f8d95fbace09866e91bc3871133b312e58b374fad42"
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
