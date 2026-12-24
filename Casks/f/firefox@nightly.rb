cask "firefox@nightly" do
  version "164.0a1,2026-12-24-09-37-46"

  language "ca" do
    sha256 "9344563ccf6f89f5611974294ca5187f358e34095623b671d556dc849e7af00d"
    "ca"
  end
  language "cs" do
    sha256 "19220547ec050264658817a62fd3bcd2e6281a93460b0caa1ff3503eba370073"
    "cs"
  end
  language "de" do
    sha256 "712e4ea5674bd4570106f7780be62216c9f11baa6290c51bb98bb7645d9baa15"
    "de"
  end
  language "en-CA" do
    sha256 "6cead9e39323b4bca53982f6ca2358426645df55737830675794868d6e3508d0"
    "en-CA"
  end
  language "en-GB" do
    sha256 "1196713855bcef1ca86116911d11685d29439bd8c358fd3d42cf4b7450168a93"
    "en-GB"
  end
  language "en", default: true do
    sha256 "deafe6292440e60d69426509d65aff3f33b0f0ed5f94fde79dd0d939f277d256"
    "en-US"
  end
  language "es" do
    sha256 "63d6db85510aa9ee645896b401cae320bbfad99b01c193327a0fba2fb0634742"
    "es-ES"
  end
  language "fr" do
    sha256 "241a47cf7841f9cd95933ee9d2751729a02edead40cbb7fdc41793f24c7a2edf"
    "fr"
  end
  language "it" do
    sha256 "954cba110fa44979d12d0a6c573f63747646301797297c23f046f97e9050d7ed"
    "it"
  end
  language "ja" do
    sha256 "da7af4d32dc4228c2f2431695d118cf13144504c53e265cfd672ead21336b5bc"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "15f389e7a4b0b46fdc89c975acb46ae01bf42d0bdd36844d67ef1c04e256f0b5"
    "ko"
  end
  language "nl" do
    sha256 "2f54a8c5e12241388fede2d60da52eb755a6a9638dea3956a5cd8bffd733f35b"
    "nl"
  end
  language "pt-BR" do
    sha256 "3f730a0b93405449013118757aba6f7cba572b0aa621bf8bead8b88f7f3a9aad"
    "pt-BR"
  end
  language "ru" do
    sha256 "ad97494491fdb6b29e68919c5930986bbc1b804cdf5f9c9c202319b93875481d"
    "ru"
  end
  language "uk" do
    sha256 "c163dc5c52228b2d001ab407bd2685fb6cc18bf8e7f0e35fb00440ea58986920"
    "uk"
  end
  language "zh-TW" do
    sha256 "53d4aac44b3d0b30c9435eec8d90a112df804de730616d1a708426d4da6d577c"
    "zh-TW"
  end
  language "zh" do
    sha256 "ab198d45c96a9ec97894d305ef8e98ce779f18fa32c53292cafc2c97c741e72c"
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
