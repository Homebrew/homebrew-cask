cask "firefox@nightly" do
  version "164.0a1,2026-12-30-20-41-14"

  language "ca" do
    sha256 "41e2acc4c306ba7a16f3e88a7c46e8fff7efcc2257fbe7246e71a5f05260c8c3"
    "ca"
  end
  language "cs" do
    sha256 "136f0a20b8b227d15b6b604c29c34d1c2f738856a4a2236ec88723d3a2d9dd4f"
    "cs"
  end
  language "de" do
    sha256 "f4c0568166d4eb82358fb1d6d487c7eec390abe062dcdde1e669ff248e13a902"
    "de"
  end
  language "en-CA" do
    sha256 "fdd9318208169358fb318cb709a17628f0b0befa8e6d90c379f081020d60d820"
    "en-CA"
  end
  language "en-GB" do
    sha256 "5e45b93b88b02fdd83760dbb977641ba30b7010862e01da243f9a2e71f9621b4"
    "en-GB"
  end
  language "en", default: true do
    sha256 "29736e1dafb7074fa294986e1307797635e646369dd8a02503feda55842a76f7"
    "en-US"
  end
  language "es" do
    sha256 "22d5c73c47508d4cedd0612a4ddd896eecc1ab6ccd4d192fd30c401ba4ace1a2"
    "es-ES"
  end
  language "fr" do
    sha256 "22853eab2f4a7f359d0f4ea8a7a9a430253e7f11ddf698799f62ebe3d93ed26c"
    "fr"
  end
  language "it" do
    sha256 "52c5d9b2fdf2e8cefa3ef5e5819f7da9c9618ee06dd84747077958c9c1eb7ecd"
    "it"
  end
  language "ja" do
    sha256 "54b8a85ae0e1718a18f8e011bb912465e009ff000b2022c6d946f670aea98613"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "eff5b3d7831844cdbc953d5ed20325e66698e7812402e9301d429b5f1cca4a9f"
    "ko"
  end
  language "nl" do
    sha256 "d7faeaf4f297279fbb856ea4a65b9b4dcb92fe998e708c561eaee1e741175f54"
    "nl"
  end
  language "pt-BR" do
    sha256 "b1a9b40561d00d4bbcdeaca77702ba3f69b6bc77d3c674e40f132825c4fc7324"
    "pt-BR"
  end
  language "ru" do
    sha256 "7fe00aae03bb8930db543380bcd164dc3ab97b9e3e4e5e6b292a717fb0337b25"
    "ru"
  end
  language "uk" do
    sha256 "548046c898e622b08e2a4a6f70f019e7ea6f1663691bc81adb6e90dcc01bb43e"
    "uk"
  end
  language "zh-TW" do
    sha256 "482cd1699ac17b96f8041f846b7a63d2ea7129cd85dba1fc9fab91741b155f3c"
    "zh-TW"
  end
  language "zh" do
    sha256 "9fdaf779b0fd9882e27a834801551d2f6ad04bd413cfb7e22ee5ccaecf026895"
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
