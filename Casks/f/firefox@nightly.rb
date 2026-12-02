cask "firefox@nightly" do
  version "163.0a1,2026-12-02-09-56-09"

  language "ca" do
    sha256 "cde3c688b08d10541429e0eda173d863af5bd436b40055da8fbb57dd984c7d99"
    "ca"
  end
  language "cs" do
    sha256 "87f100b58f7403c79ccd016773e3dbec59081a24b39d1089b08e7a5d5c114f65"
    "cs"
  end
  language "de" do
    sha256 "d6389fc8a33386324f87fec4e698ed44332dbf0db3ba978d7d72d49d17f84b3a"
    "de"
  end
  language "en-CA" do
    sha256 "7452e570007cff967a6fcced4799557d8dc65c9c90f62bc87a559bfc3b894c65"
    "en-CA"
  end
  language "en-GB" do
    sha256 "268cfd9116138b41366d9f4c5269d8b7f231f0d75aae81333f624913f629d86c"
    "en-GB"
  end
  language "en", default: true do
    sha256 "bf9066bb4548a03d0c3e9d49108c10321230d9fb35b4625b0af94eb8dfa614d5"
    "en-US"
  end
  language "es" do
    sha256 "b9a81596db8957e50261c49b19abf30d817033406f3957c8ba5e3cbba0c94f22"
    "es-ES"
  end
  language "fr" do
    sha256 "357f06a08da977d2127ca407a83afe05ea57b3e10fcb3c45b7c307dfbf780481"
    "fr"
  end
  language "it" do
    sha256 "0a1aca0a76e3654f39bd688392bc7b70294660f5a088504d72aa2091ba4744ba"
    "it"
  end
  language "ja" do
    sha256 "5a182cea9cf1a642a5328a284f52d1040134cfc358da72319e1f5e8c9ce621d6"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "c15753869cb3de15f2390296ce774702259af1e1311cf061fa6a5384a788bb1a"
    "ko"
  end
  language "nl" do
    sha256 "0b38ddcb40cb3c3ac24d47e435630fe1fc477ed9a9c33d2a6f8f1d04130adc7f"
    "nl"
  end
  language "pt-BR" do
    sha256 "537e185bbab5d6f3a08c4e2de58cb1615c7377a154bba489d1b0f24ea874c2ed"
    "pt-BR"
  end
  language "ru" do
    sha256 "687cb4c78ed2f2217ee7a7c2cfbc9a8dcd130c9052cb24d72f6eda89d753bc98"
    "ru"
  end
  language "uk" do
    sha256 "3d470784c2d49b283753f70675319db5bf27513306502ffc8ffe58dce5e3b284"
    "uk"
  end
  language "zh-TW" do
    sha256 "845cc0c47b9f953d4bdfee530e34eaf1f51279970226968ca75b02fd82b0c825"
    "zh-TW"
  end
  language "zh" do
    sha256 "937c9911ad1652ba39bbf498cf117eb51cac4dc6a43a3d2a6b0528bee2508e7c"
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
