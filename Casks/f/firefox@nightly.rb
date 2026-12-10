cask "firefox@nightly" do
  version "164.0a1,2026-12-09-19-14-49"

  language "ca" do
    sha256 "cf0a7dea611e324597553897b34768a47870d3777b8edcc35680f2224a10c79b"
    "ca"
  end
  language "cs" do
    sha256 "e63dc1e80d96dfccb1a9c4f0d79c63e9783674c4c4d0799571612ed6a5c2f397"
    "cs"
  end
  language "de" do
    sha256 "525fd4a4fb00f1e1eed44467514659b6b0dcb8ef49f62fd535eedc930e5e76df"
    "de"
  end
  language "en-CA" do
    sha256 "01a4315eb7d757f81504a6e67de196873fc26ce81d124eafd085a82d9480c345"
    "en-CA"
  end
  language "en-GB" do
    sha256 "72d72236b5ff81040ab549e99cf815e453555967f6c2c8ef403ded54479f6126"
    "en-GB"
  end
  language "en", default: true do
    sha256 "a5fa2c6bb342ab5ae32d88e5d19c9b422eb9d7adc5dc02b6a56fc95881ddfdc7"
    "en-US"
  end
  language "es" do
    sha256 "5e3e0a5a9ada385dce75f5a63883460f30dac9e92cbd55f79140eaedf418e016"
    "es-ES"
  end
  language "fr" do
    sha256 "71b99a0385bec22f3d131df5b8b20fa145a8c7df21d483c3289388be370fdf60"
    "fr"
  end
  language "it" do
    sha256 "756e38ba2d4d04a717d29f34678f4fe6021a11b69e3a71ddd0a1e8097f3a010e"
    "it"
  end
  language "ja" do
    sha256 "fe00ececfeaffb610211c74032b298878da3d7e0d753417f0c329fc361f99f9c"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "8e961e6eb72f2cdebdbe35aab2fa02c6266598cfa6ff5be5040ca0241d1b74f7"
    "ko"
  end
  language "nl" do
    sha256 "99ed07c57679ddc12e6a19de67cc039c81689dc41b795b23c8f0f53762b13581"
    "nl"
  end
  language "pt-BR" do
    sha256 "b20110f2f36704e0f220ce3a59145c20aa7d9515f60658d3904d48034643dd84"
    "pt-BR"
  end
  language "ru" do
    sha256 "977e0cae26f06a3055cce731c3a95f0f5091dc1b6f15ecd13fa5045e02bf704d"
    "ru"
  end
  language "uk" do
    sha256 "6d22be7b62e9c0a89ea249f40a46887ff7284d43f0da89efa05cbb425bca1e3c"
    "uk"
  end
  language "zh-TW" do
    sha256 "7798a1fb1968cb59946f8871912743eabb6f25be22bb2feb54b4877c63a8e690"
    "zh-TW"
  end
  language "zh" do
    sha256 "148bbfdbe83263f157042b25534d9b1b2de29909538163158dc937b60bae1a23"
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
