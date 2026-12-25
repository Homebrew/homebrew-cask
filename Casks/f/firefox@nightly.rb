cask "firefox@nightly" do
  version "164.0a1,2026-12-25-09-36-54"

  language "ca" do
    sha256 "5c6a8371db3fa6ec9a70ab151d2a3faf75fa8e4532750cddd59cf43192cccdad"
    "ca"
  end
  language "cs" do
    sha256 "e27b5d5b485b6a8030a0a489668cd615303240b8f30baf9d1090035490cb45d1"
    "cs"
  end
  language "de" do
    sha256 "a1fce82ab20be64959e09739b1929997619081f1d7682d0b044d4b7eca39d92a"
    "de"
  end
  language "en-CA" do
    sha256 "dfd49472c6355bbe8efb1a8ab4dc17289e40893b822e7f5f2d91dccf84e400b6"
    "en-CA"
  end
  language "en-GB" do
    sha256 "30bb73a7bec0f9c36de3de8b2871a64f853a0cf4b2c3b9fb6b5ec5f04788cd6f"
    "en-GB"
  end
  language "en", default: true do
    sha256 "d4763f7fdf7825564d3ff81a735ea9b8d26f75a5c650b3980a81b269c8524181"
    "en-US"
  end
  language "es" do
    sha256 "3128470d62a151613143cfcbdce1f40a9404c96bba862298a62966bff651dfee"
    "es-ES"
  end
  language "fr" do
    sha256 "ab588d16c3db5b640b362ef29d5923e76039367be66b09b847b6149099292682"
    "fr"
  end
  language "it" do
    sha256 "db051a027af03d242720c590b100c1bbdb21a2811a9617ab14584a020534010c"
    "it"
  end
  language "ja" do
    sha256 "dfb144833e26de928b5da34b4978551b613ba457fed5e304c6577bfcbaf5dd9a"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "134967afe48ec991e489589f475309d5f27b2d8710697ae06dab2915ded2f9b1"
    "ko"
  end
  language "nl" do
    sha256 "e5a0e765f6060b5c9860bf77d56b8e165fa5c510b3318c1c008f2b3e1034a276"
    "nl"
  end
  language "pt-BR" do
    sha256 "3318ca6da1d5d6cbcbef1bf65893c44bc5f7a5e0785c1d5945f120cd3069f6a5"
    "pt-BR"
  end
  language "ru" do
    sha256 "012c1ef46badf9801f315d2b6fa878d4ab35754bf9aec2625315c9db5c291dd3"
    "ru"
  end
  language "uk" do
    sha256 "c2dd90eaa644b95f09ff544b59e303cbf6b76113561db1180a9db0be8237d3d7"
    "uk"
  end
  language "zh-TW" do
    sha256 "345a32299f1f556c2e69343c5b76206a8872a852878f2065a0f6fe30aee68d8c"
    "zh-TW"
  end
  language "zh" do
    sha256 "45ac76b08f06bb93cb0526a658a837ada54012c12db056ca325b0a7ad215bb92"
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
