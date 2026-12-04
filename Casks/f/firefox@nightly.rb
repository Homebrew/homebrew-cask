cask "firefox@nightly" do
  version "164.0a1,2026-12-04-07-13-55"

  language "ca" do
    sha256 "e7d047b3e52a3dfeadf0324f554d8ddb7ff5972a8543c9207bbaa6a6b1233bbf"
    "ca"
  end
  language "cs" do
    sha256 "f20104c6f124288dc144df6a67e312e6198775cc916db892915fc72a1f2247e0"
    "cs"
  end
  language "de" do
    sha256 "635bbc38ab77f59891e9b815e284b9dbe36ef27ca576f863f9955392fb06d396"
    "de"
  end
  language "en-CA" do
    sha256 "4fdc594f0d41e91496964a7f14d96123f76bd7a1cead5750e5ca1c5eb5a00499"
    "en-CA"
  end
  language "en-GB" do
    sha256 "42eb0dc10d82909f26d7e96aa3b5ac8cded00ba921784fd71846b1c916bad1bc"
    "en-GB"
  end
  language "en", default: true do
    sha256 "294fb420568103af120a735935f3a0c9c7b1a345f679f3fdebdc143f4ac53691"
    "en-US"
  end
  language "es" do
    sha256 "a1f6ce49db577496655c55f0d79d3604f6235d734d87f7930e198456703a01dd"
    "es-ES"
  end
  language "fr" do
    sha256 "150068bcc3cd64e21b39b780dd95adb1582bb4c62dd1dbd06cb119462fd9a7d6"
    "fr"
  end
  language "it" do
    sha256 "0e01b59a5d8ac9ad1ea24720f341bb6709494ded142338096b9025f486a5472a"
    "it"
  end
  language "ja" do
    sha256 "f420da8b119ab656da9f70d4a76691cc298eb471e32d4e976d435f8263f0a366"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "2392d1d31447887d80ad690b459ddd0aecb900f19b84d9cae498f1818050000c"
    "ko"
  end
  language "nl" do
    sha256 "7fa5e370e6e9eb235a189712cf6d80f3f953ac93d71a48659d446818ef16b504"
    "nl"
  end
  language "pt-BR" do
    sha256 "87686ca17ca08a0534ef2985d93ce29898cc383951ed760f73307fedfc2f0f5c"
    "pt-BR"
  end
  language "ru" do
    sha256 "183b416bcbdf4fac800c8562a08e513a0a324a905e4cf6d0a2b4c987d30e9a9f"
    "ru"
  end
  language "uk" do
    sha256 "844d96213994d04c762dd06e06b08501178dfaf38f7c54bb31746dbcc89438e5"
    "uk"
  end
  language "zh-TW" do
    sha256 "0806036bf2591c436ef9c4f12a2a0b5de9d361292ab9993a20372d1a04012884"
    "zh-TW"
  end
  language "zh" do
    sha256 "28fe01241ffaad8d523e6fd4e945f02744bb8fba4c8443b6e4fe48ccd5744a5e"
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
