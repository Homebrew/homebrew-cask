cask "firefox@nightly" do
  version "164.0a1,2026-12-05-09-46-08"

  language "ca" do
    sha256 "5ef7d82966624f1dd71ed382f76bf9d877ebf22f9eeba4e340b545d3d0ff76e7"
    "ca"
  end
  language "cs" do
    sha256 "0cc805b84482e562057b8eae2cec67385edf3f5dfbba9ab6ed0ba0e7432bc602"
    "cs"
  end
  language "de" do
    sha256 "b01311dac8a8404767bea04341d4ac815c83223289603e52b94f6c2542dcde63"
    "de"
  end
  language "en-CA" do
    sha256 "0bb75f81203f69f252cc1da1c919a684ab4f935f1de38d90a611d1006cc04391"
    "en-CA"
  end
  language "en-GB" do
    sha256 "f0a4bf632e1b839672656cca1e41c73a58d86c2885d9c5d84e158107254859c9"
    "en-GB"
  end
  language "en", default: true do
    sha256 "1ce179f1aa7a71831bb4330f8e1c161fcc7640eb2c15f18b27d5948b002f85a4"
    "en-US"
  end
  language "es" do
    sha256 "eb4a8c7dbc907ec6d3f5e1bc2dad4303ec53a6882b25f437794c90762850a57f"
    "es-ES"
  end
  language "fr" do
    sha256 "00fb78729a5efe32c59018abc61170acd821922e0cd03fbd3f5801f786eeddd5"
    "fr"
  end
  language "it" do
    sha256 "fb6140b3af31d7d3a56966db34a91bceb425a7766fa26f0df121eb993afcf78a"
    "it"
  end
  language "ja" do
    sha256 "892da15a12e5a23a91eab2f0f530707c9f3c1b7f1477c83e570b4553394d9033"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "901f1c3258aa8c9c50128738a480d30f9f449841f11e6146e75ceae3355f4b87"
    "ko"
  end
  language "nl" do
    sha256 "7036e60013ef9c808e66b925c95cca5893516bf0294faa6cfde20b734ad3cac4"
    "nl"
  end
  language "pt-BR" do
    sha256 "6097c620aa4350fca2c0f7a9e2844c57d5a0a9eac2359508eba88304a567e90e"
    "pt-BR"
  end
  language "ru" do
    sha256 "f9f16e602c9a3a1172cbe2501ae867bc76ec51ae69d3b761c3751c33706f75fe"
    "ru"
  end
  language "uk" do
    sha256 "cba4a2d3a0b28fb813f605ec293f5721321ac93f7195dba7e47034202b2c46f9"
    "uk"
  end
  language "zh-TW" do
    sha256 "05f6494ad39aa040f76315825455f815f2733bcc8abeed2c2119b0e249dee540"
    "zh-TW"
  end
  language "zh" do
    sha256 "6fa1375c6ac79ecfdec075c97bb9348f91657ae1343b94abc1b63d435c889239"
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
