cask "firefox@nightly" do
  version "163.0a1,2026-11-28-21-00-14"

  language "ca" do
    sha256 "10100ef0651adb038f77ce2479df94b19d491a033def82a26f4ffe76f9e2e0e7"
    "ca"
  end
  language "cs" do
    sha256 "177c5d03554309153b2abf9c567cb4bda0130a7f89452d2eca918764bb96c9ef"
    "cs"
  end
  language "de" do
    sha256 "0babe03500938a79bf6ddda00fced784c701a901922bd533d4b9fe1f471d4b5c"
    "de"
  end
  language "en-CA" do
    sha256 "b52333220d6ccf25cdd63fe9bf74f73386288b69425b524eda77e140361bdce5"
    "en-CA"
  end
  language "en-GB" do
    sha256 "979559d3808b80a0058898bb824ac94f142913df339bae34784ca860502cfd03"
    "en-GB"
  end
  language "en", default: true do
    sha256 "fecdb2f0f87d5af9eeed0eefe2c9c9c715ae102e5bfbd7f3ec1f8bc3fcc227e1"
    "en-US"
  end
  language "es" do
    sha256 "736096e76b6102067388c63ca63d1c4e2af1e18f8442b71f2619eb8f99b92983"
    "es-ES"
  end
  language "fr" do
    sha256 "f29e71ea3c7382af91d2a9f40c39be2204cc88a14335a2b559619634518e4f49"
    "fr"
  end
  language "it" do
    sha256 "54f1d923e17742c0841ab977ebe1428bd58ab8fee8526ac67658ef4832b968e5"
    "it"
  end
  language "ja" do
    sha256 "020c4f03ced470949fca2ce41f3c576c8d41ecadba8e828cfc412bde14f8b8c4"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "c80d8e115f65b60686517ade3f60a7405cfcb238d28de6b7bbd917e698bc594f"
    "ko"
  end
  language "nl" do
    sha256 "ae95a7b166281ccf8f2ef350c10986798835d483f862a7f2f689f514f0546296"
    "nl"
  end
  language "pt-BR" do
    sha256 "fcc8ffdfb2c4019f46060c19b0bad555761410bfcda958575d43cc324d0e01d6"
    "pt-BR"
  end
  language "ru" do
    sha256 "953135d35ebc41ec31fece3ea4772e7f44b49d7b9cd4baa7e947a4059cdfc4a0"
    "ru"
  end
  language "uk" do
    sha256 "4a3d92f8ce79d92db319451f5e8bff78f054ea9a0617466edaaed25bc64378e7"
    "uk"
  end
  language "zh-TW" do
    sha256 "58cd7b6b88bf2845bc1d265ebcd994f728aa5523708afe0dbaaf059ce6c9bfe9"
    "zh-TW"
  end
  language "zh" do
    sha256 "5c8b672457fa9d993880fffcbfbb603ecaa6c989644ddaa8de7deea2e18c9e1a"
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
