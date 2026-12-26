cask "firefox@nightly" do
  version "164.0a1,2026-12-25-21-38-27"

  language "ca" do
    sha256 "c17db11a630227ffd4f8abfb03f8d06fefd15733043a2b066ab5e7e0c7777a64"
    "ca"
  end
  language "cs" do
    sha256 "5304ec52d32a5956f7935cbe9222710d7152406497d93061028d6325ba789f9e"
    "cs"
  end
  language "de" do
    sha256 "f9a3b3826a8aa1b8d29e913f34ad1197f9f03a7772fe1dc953c122676c87ead6"
    "de"
  end
  language "en-CA" do
    sha256 "fbf909d969b0e1b3574c3f70516bd85b16fd2a6ea3843994a8ae0767f216cf71"
    "en-CA"
  end
  language "en-GB" do
    sha256 "d0674f51e79e615555359868efcb5a5295357dca6293c2990d1ba096b5b840fa"
    "en-GB"
  end
  language "en", default: true do
    sha256 "39ad29595c176b08ffc3827a2df049857051e4814def11cea926a2918a5dfe86"
    "en-US"
  end
  language "es" do
    sha256 "6cf359275e89b189a20e9a8b8baf788f09b6427b90bf1b05692332abe24aa39f"
    "es-ES"
  end
  language "fr" do
    sha256 "445cb12206f6197392410f0f0c6cd0e0d22c4ae7c9c8f5ea6d3f1fc3550bb82a"
    "fr"
  end
  language "it" do
    sha256 "dea1819dde48b1f60e35f2cfa9111a8496c9f7fc32647f7a3c64ad5bf258519d"
    "it"
  end
  language "ja" do
    sha256 "9ad04627fb70731e10481cbb2a903108b50777e959c135fc9577541a662c777e"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "17bb62f1cebff5270851d6d38e71edd3cd758a0dd133e8f86b83dc638fbc20ba"
    "ko"
  end
  language "nl" do
    sha256 "a57e2ec4b12810144c08db6e03418dc6bdf0debe935c00a62a0b5f944c7700a5"
    "nl"
  end
  language "pt-BR" do
    sha256 "eaa45208cf421170ecc2edd6cf5123e3455eb39798e253f92131cb96717436e4"
    "pt-BR"
  end
  language "ru" do
    sha256 "41b01e496e5b4eea1bba7f6bc07d330818f54ae5f3b6ed6e7b3a8c8a2b84976a"
    "ru"
  end
  language "uk" do
    sha256 "e9561b0fc6a05eadc7d2f298b3ead324419a6f16d1daa72639c03ce517275314"
    "uk"
  end
  language "zh-TW" do
    sha256 "052a01a4c3559b826a96c956a9d75f14b73b75515419b5e71550f84c61eb3bff"
    "zh-TW"
  end
  language "zh" do
    sha256 "124c5fa8f5bca4e57c7886f9056488550638aabce47dad3f96b1ad99a4e05893"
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
