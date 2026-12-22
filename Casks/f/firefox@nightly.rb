cask "firefox@nightly" do
  version "164.0a1,2026-12-21-21-51-06"

  language "ca" do
    sha256 "fbe559b97a9a6ccd5b424c0b6b85aa3f17f98815ebbe810e6c5253070c15226e"
    "ca"
  end
  language "cs" do
    sha256 "9a8485de52a5f9ca0bbed62744cdccd21c1b1d4a33ecb7faf3da9819550a794d"
    "cs"
  end
  language "de" do
    sha256 "d821052d00644428a472b1833eff4c1de4753bbb8dc86e6fd512811666fc74f3"
    "de"
  end
  language "en-CA" do
    sha256 "16e1117ed6c9819d8be84e8d6673863d8bc488862e6992366ada10a478fa059e"
    "en-CA"
  end
  language "en-GB" do
    sha256 "02f5d33cae45c728a427cc0d734022287ef83c6f75526641cede3845d5746ead"
    "en-GB"
  end
  language "en", default: true do
    sha256 "7a30cc77b505d0c31a2cc7877f2ab782cce7e8d870d9691549bd88a314230e1e"
    "en-US"
  end
  language "es" do
    sha256 "bbdcca29fa5c997822c760c6985001bb8c88f3516c9a44eb5adda899ba55acc7"
    "es-ES"
  end
  language "fr" do
    sha256 "07ed8b9b7ac858c290faa36d9cc5fbe08c52768904a345aba3d8137a3b2992d1"
    "fr"
  end
  language "it" do
    sha256 "5ed1f7ac44d0cae566b128bd90e5b026ff920778ee84befec513ce3d24d831a1"
    "it"
  end
  language "ja" do
    sha256 "8f515044d9413058b2d7bf01019af2a0a60e9690e033fb1514d1d06c2123a837"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "64567081aff563b3bc4ded93435a7526a3e0b8714d0a77499aa52aab94933863"
    "ko"
  end
  language "nl" do
    sha256 "4116219c3506ddc4b053aec4c9ab03c4a29677798fa50351a42fa808658a43c6"
    "nl"
  end
  language "pt-BR" do
    sha256 "35b11fd45f5a9b1f056ce5c06e5597c1c72523f7e6f95eba15167fb50eac8054"
    "pt-BR"
  end
  language "ru" do
    sha256 "495e24a0f26978875d4b8024eade102317ad53d42ebd12d890f050059f4f73ab"
    "ru"
  end
  language "uk" do
    sha256 "e1f4b501d04570f25a945e9b7cc94d97fff244c9982768b3bc5cf19b2635ee2a"
    "uk"
  end
  language "zh-TW" do
    sha256 "9a40b4c92620325ce93e766b5e47b9789fc93dd0373ed7be349eb09ea9a3163e"
    "zh-TW"
  end
  language "zh" do
    sha256 "4d6b7feeb17b9fb123be1f8425c25d1d92de807d7447d2dfaf764fa739215ba7"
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
