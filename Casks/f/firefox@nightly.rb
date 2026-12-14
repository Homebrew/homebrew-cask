cask "firefox@nightly" do
  version "164.0a1,2026-12-13-21-44-48"

  language "ca" do
    sha256 "a95fa60d1d761c29434784cd4dc071366ef3f9453c6423fd681a1d5295e01cc4"
    "ca"
  end
  language "cs" do
    sha256 "b07a8be9064f0a10387871268d2bd13d54608bceb49100ea34ed6d9882b63671"
    "cs"
  end
  language "de" do
    sha256 "7aa5a2e0dc0fad21d49cc20381deda740faf18aac205508e23fa3e23f2ac3f0d"
    "de"
  end
  language "en-CA" do
    sha256 "aa4aa6c64efe66a16b85a08da70c6c06d1035b35638a07309a2c9b9d77a372fc"
    "en-CA"
  end
  language "en-GB" do
    sha256 "c2cd49e3c4d21a0034d21bd6a391aeecdd3896ae8e5378ce3b465d36f764887d"
    "en-GB"
  end
  language "en", default: true do
    sha256 "e85d7dc12b0fadbfe85ccf4e03a1517f0c199dd9619e073da369e0bfa71f666c"
    "en-US"
  end
  language "es" do
    sha256 "5f5780bff3e9161d3fd368f1ffaa5c95c74913b389622b442a6368a6cf3bab95"
    "es-ES"
  end
  language "fr" do
    sha256 "843df61f8b8c5472d6475f88396e8455c90cf45921771ce6766c7ba3a9c5b447"
    "fr"
  end
  language "it" do
    sha256 "521ee4569f6c947123cc92d5cf3600923e85a96f0b253231fcf507893236428a"
    "it"
  end
  language "ja" do
    sha256 "111a17a6de9270b41366dc57ad340be67ed42ac9208c115f9f26024c323f98c1"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "c193c56df76ac79a5232cf44d07db61f56c4a25863b09a01a0739166c40fd951"
    "ko"
  end
  language "nl" do
    sha256 "5d1e73664d1002afedb9af3141c8a34cafcbe4bdae5245b4678aad00b6a401cd"
    "nl"
  end
  language "pt-BR" do
    sha256 "7003cd04af462adb5d42cf019f27f469dc0cb74707fe421cf1fe59bc3b2b992c"
    "pt-BR"
  end
  language "ru" do
    sha256 "25c36c774be6a2b83a91cde5fefd93de0a541fa5069e02b0149a3a7650059109"
    "ru"
  end
  language "uk" do
    sha256 "67cfc64cf302b7af55ce95c50a234be606fed31b3de2c633b2739ee6851e822b"
    "uk"
  end
  language "zh-TW" do
    sha256 "df4b26de60bbe5a1e4c4c96bc5afb23ed3992e4eb19d4d94e66188bd71800f5d"
    "zh-TW"
  end
  language "zh" do
    sha256 "23da2b8b99b3f4180ecb01fc09d6367639d6100b21c4b7374dd009fc959b1001"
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
