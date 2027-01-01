cask "firefox@nightly" do
  version "164.0a1,2027-01-01-09-50-48"

  language "ca" do
    sha256 "a1713ea990a6f0878af6c6e2e92fa9ff3e746347e63c4189cd4469f3d0c2fa8b"
    "ca"
  end
  language "cs" do
    sha256 "4fdd3e2c963942538612794f1806e13618406218527397bf5433ac1ccc6fd4ec"
    "cs"
  end
  language "de" do
    sha256 "2ce4b758dbf38eb066c5e62751d5248a9d6e415a61440eb31ba0ab6d4f4d1fc9"
    "de"
  end
  language "en-CA" do
    sha256 "b9d6c9c089284b00954a345dacf4d256cb5ab4dd6d204dc9cd2e3ef31112e310"
    "en-CA"
  end
  language "en-GB" do
    sha256 "c15c8b3596884e50570bb75378d775020e1421a98452fbe98c4ef7aefb002df5"
    "en-GB"
  end
  language "en", default: true do
    sha256 "bc8b35cc567ef40340f21d55adec89b53082fd69d6e4cd8bbf3f504854694f2e"
    "en-US"
  end
  language "es" do
    sha256 "9d03978e32b046124451b832d5938c0087a422e4f24e8b99be597e43d446d181"
    "es-ES"
  end
  language "fr" do
    sha256 "7fc7e87d9c8e1d29d601d54237bab23653211f6d8e8cd22b387cedeb80bde2a7"
    "fr"
  end
  language "it" do
    sha256 "95b38866fea075593fecb11031ec691096e0ae1e7a56620d1162a6c35bd41084"
    "it"
  end
  language "ja" do
    sha256 "e2a7b0bdae96ed7525905ccfa299e307f3a1b477a30b14ad6de79d369b481503"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "6c20342ddfbcdaf6ff8b2234abbe2cea9e3e77f9de7cf813d3af03d6e00b7e9f"
    "ko"
  end
  language "nl" do
    sha256 "a820cfddae2a4604b850bd13d233549da44ad36cfabf8fdb00297856132fa03c"
    "nl"
  end
  language "pt-BR" do
    sha256 "9b6e9b46d0c88b13f1ab4a154b9af577f8d56113f9164bd75835877a114bf16d"
    "pt-BR"
  end
  language "ru" do
    sha256 "f24c50f4deea62a49c587dcd7f8ac5c49a8fc429ceb48d92887a91c5ff31e950"
    "ru"
  end
  language "uk" do
    sha256 "cbbdecd3e4515be92b8f40adab2b35d663b10569bb9cc3f12682975f81e9e8cd"
    "uk"
  end
  language "zh-TW" do
    sha256 "45d98a2fb2ddf333b1661eec4fdc03dad1604f1d511292b360fc17261915b360"
    "zh-TW"
  end
  language "zh" do
    sha256 "756881780a39a8b844081b10f01b0936ffa4532b28b60b7840be9e398b09411f"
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
