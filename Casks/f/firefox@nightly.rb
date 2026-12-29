cask "firefox@nightly" do
  version "164.0a1,2026-12-29-09-43-15"

  language "ca" do
    sha256 "f58e54208b19e55093604703ba7db6d3370f09326ea8cd1377211a67d32a6b1f"
    "ca"
  end
  language "cs" do
    sha256 "802a279243e2cd6060fbc5a3816fd9ec10f045d094f5ffaeb5e08e876b8ce1c0"
    "cs"
  end
  language "de" do
    sha256 "966df48f4da7de2969f2b2f5c3ebf267e0200390207647c731bc161629db9487"
    "de"
  end
  language "en-CA" do
    sha256 "0c324a9d9e3cec805646b41bbe978b6b4c66f228b31a22e9d17c7ea7d6d54891"
    "en-CA"
  end
  language "en-GB" do
    sha256 "4ff68eccf55bf7b3202cc0925de090cb063800903fa368e1f10287d61ae11740"
    "en-GB"
  end
  language "en", default: true do
    sha256 "1bd4e83bee95dad04c853fa1d2bb2b5ea2a58c265549f58dd68a791f19ad627d"
    "en-US"
  end
  language "es" do
    sha256 "3d301f69b61b8d1dfaeac53d1cf49e0cd49e27d7073d11dea8ba95a97c3c18cb"
    "es-ES"
  end
  language "fr" do
    sha256 "acc16f3d9ebf50abeb484240961b8730d36ba5ec0b98d1c8fb3f2a7e7c4933cf"
    "fr"
  end
  language "it" do
    sha256 "977f46b3a96c7f05d800691b76095afc7924d2a2de8a11967a2ba2e87ead11d8"
    "it"
  end
  language "ja" do
    sha256 "513bba2c873230404cda3483142574d3a0e4ecdf3b3390a27c7dd6d34dd1d7bd"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "85d1fc0e7a085d72191f77adb19b35839337cce65e4a7119c4f242014414a35d"
    "ko"
  end
  language "nl" do
    sha256 "27fa6fcd95709ab4dc85566f69d9562bd313a42886c92a2b7117841facc29a1c"
    "nl"
  end
  language "pt-BR" do
    sha256 "6e1c079eef34df7dc466b5e999e82bfaa7f97d0b1f769496f15a3d132b44707c"
    "pt-BR"
  end
  language "ru" do
    sha256 "887978b3053d9f732eae07a5da83fd01e9e34c5805145deb0472b6c8457d1b04"
    "ru"
  end
  language "uk" do
    sha256 "274809251a82434cdb20242fdc71c422d54320a863dff68d9c0d98880eb32ed9"
    "uk"
  end
  language "zh-TW" do
    sha256 "508d9c1ef4f0d68fef8d0e65139a07a9030db5ef019db2ab4ab885bbdbecce0d"
    "zh-TW"
  end
  language "zh" do
    sha256 "95bbd087ed50a4a4f549a96c9bbc84fa5ee8d75e48a5cf7aea0b7391818e63a6"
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
