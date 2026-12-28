cask "firefox@nightly" do
  version "164.0a1,2026-12-28-09-28-13"

  language "ca" do
    sha256 "e9be55484d41e2c6a06543214cb2149697e59df1e148a991ac1e26a42d71049e"
    "ca"
  end
  language "cs" do
    sha256 "f548b42215a78ae78d58f2c3aaceda802b59b993e0d4bdb16929f61f99f98250"
    "cs"
  end
  language "de" do
    sha256 "43daa36312e31251c8ebf55d95774be998230e1d2ad22db10d8419250fe1513b"
    "de"
  end
  language "en-CA" do
    sha256 "9691a1274a8fdb931253f5baaf52e3a2333f0131ab8ce34268562f8556553319"
    "en-CA"
  end
  language "en-GB" do
    sha256 "88f4c9063cc8923259d913f31fa41216cd661503d9ad4e38071e5ce42a048ed2"
    "en-GB"
  end
  language "en", default: true do
    sha256 "5634bf2606797f5bba65fa3242a25d3e1f11c234109a434821899d73d745e02f"
    "en-US"
  end
  language "es" do
    sha256 "e81a275a918505eb47c5aa59c7e83c4a035d4e68a73bb7601b2c27c328b37089"
    "es-ES"
  end
  language "fr" do
    sha256 "0e7c8cbfe725feb44c76a28c0e256ffeab4645459510bced0783c311e75794bd"
    "fr"
  end
  language "it" do
    sha256 "77a81fbc5eccc4661f90253a6cc48277107167cfa6824b787ecdfe67f8dd5747"
    "it"
  end
  language "ja" do
    sha256 "c86e53296151c2d85b645db829a2f073c8d1e0473c9d85c1c9b79edf9f7dc9f0"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "a25941a4a502dcaabed299997c6cebc1f189d5ff6f7484b732736cf527cec205"
    "ko"
  end
  language "nl" do
    sha256 "266c81920c4536f2bcb7cb8f8379c732c24656d91ec916297463dd550962d6bc"
    "nl"
  end
  language "pt-BR" do
    sha256 "aa6ce15f18dc880e04c40958a5be8a31010348c7320d0815ed17e10b5c7b6033"
    "pt-BR"
  end
  language "ru" do
    sha256 "b82ef2ed5cd8dc1068748ef8488440c78a6cd3734338db3d6b23b6fbc5f0dd18"
    "ru"
  end
  language "uk" do
    sha256 "7187eb6dbf8b10cf5f1616d117a36853612012f1fd5a794838e92a1ff3d4e21c"
    "uk"
  end
  language "zh-TW" do
    sha256 "b5db6fa8b1843d89408fb87b876adf271cec737d062acd573b924d1a5ec68c98"
    "zh-TW"
  end
  language "zh" do
    sha256 "1baa1efdbba0cf32abb2ba9f58880d6c7ba41bdfc50edfea9a2b36570f10d788"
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
