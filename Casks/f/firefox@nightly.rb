cask "firefox@nightly" do
  version "164.0a1,2026-12-31-09-44-19"

  language "ca" do
    sha256 "52bafe824d23c194c93563a49af04940cd4657bef5ce246337f1da7198e1241c"
    "ca"
  end
  language "cs" do
    sha256 "81f385fc964154ef9e20687b638515fcd016b6540175d038076afcc7f319d559"
    "cs"
  end
  language "de" do
    sha256 "b33de9d365a329ead6c5924498898668567edc6e12973232af8856a78b42e7a1"
    "de"
  end
  language "en-CA" do
    sha256 "3103b722c8e8d47cde379a75d4d771340a8a9692b72b28ab35c989223ecbff52"
    "en-CA"
  end
  language "en-GB" do
    sha256 "18a1891664900e67baa6d0bcc100eea51f805e83698f68f06bb053bc4d70d257"
    "en-GB"
  end
  language "en", default: true do
    sha256 "1540030016ba86f8548d65cffe8ff418d6325360190a81a4eef68c84edeecf03"
    "en-US"
  end
  language "es" do
    sha256 "f25e0bc7b0eb2d34a29e1e5f674e8d16df39d0585928aa24291a5bd0f3aa036c"
    "es-ES"
  end
  language "fr" do
    sha256 "ceb78d5e33a7f4e8d7a6ca110cce4b17c98c192655992ad5cebcba5a0aa1481c"
    "fr"
  end
  language "it" do
    sha256 "76bff0d28bdcfdfd2a05cb8f060672658b29cd2d90cfd197c87beb09075ae3a9"
    "it"
  end
  language "ja" do
    sha256 "b06e10d9b50b3c7ed233b4f6e274ec8b60f086ad15b5cdfa01e5178afd554b24"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "e15b12e778f120a94182860741e64f9326687f2df84b4211bd1dba9545718288"
    "ko"
  end
  language "nl" do
    sha256 "681b3bfd031610eb94e3367100639828cba5eb0d7b8a15b90a7921be239f622e"
    "nl"
  end
  language "pt-BR" do
    sha256 "ab301f39e5541ed899478606616ffe9d5afde06090a726d4fc313c71aa0df7d8"
    "pt-BR"
  end
  language "ru" do
    sha256 "f6f2069e51764808960b0995a9cd5bc46e3407fa297011f54f8244a7cd6b5b29"
    "ru"
  end
  language "uk" do
    sha256 "3fda6423719c3e02196d2359790d069786778c52155621cc8281f4c556c7dc9d"
    "uk"
  end
  language "zh-TW" do
    sha256 "511b92f3b5866e2577c45ff4ddf538a882e20b0f80fdbbfcd7cc57db5eeb5d14"
    "zh-TW"
  end
  language "zh" do
    sha256 "5aebebf20f777cbe37b0e1f80830cb0552c36a465950784a064f019138aa2159"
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
