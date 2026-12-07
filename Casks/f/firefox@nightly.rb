cask "firefox@nightly" do
  version "164.0a1,2026-12-06-21-27-59"

  language "ca" do
    sha256 "eea909b1a4e25540b8505a9977532531b165ed547570cb7df726d8d7a9ba7c81"
    "ca"
  end
  language "cs" do
    sha256 "f669ed15602b029d9e07c0f4c1250e03ed7abd0f8c7872218ffa16db95e7af9d"
    "cs"
  end
  language "de" do
    sha256 "9d4a0e951fa9032ecb43b6e01bd17fa99a8192cb60bd056177dae7a6c3bd170c"
    "de"
  end
  language "en-CA" do
    sha256 "83a63c8c165db4c4521be4b8339669e4fa603ec92aa7625650ef74c028a3115b"
    "en-CA"
  end
  language "en-GB" do
    sha256 "e47a826d89c4bb0c3cfa5487eaa880995a6edbc507970ba5632b18d6d3ba97dc"
    "en-GB"
  end
  language "en", default: true do
    sha256 "c383e9235c230de2d2c4683ec36b16bfe5713d873ddb3753583ef3c0bea421bb"
    "en-US"
  end
  language "es" do
    sha256 "72786656de536d47734d3298a63cfcbfbb84adab1b1ef306ebf8609b16e3aa37"
    "es-ES"
  end
  language "fr" do
    sha256 "d24db057f38107e421fc919fb534238e289bdc37d7549634eb9be780877af2b3"
    "fr"
  end
  language "it" do
    sha256 "37bda2a5d5f58ecdb4ce8a681d9d5932f2ceb6c6c7e0f8a2bc7e2cb69859f632"
    "it"
  end
  language "ja" do
    sha256 "48b2b061394e88b681b3006ad57f6dece352a454a0fe9935c49d4ff64b4f403e"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "d78c7765a584bf6a04268f6075d618aecabff7a23ee7650ce9f9b2d36c2434fb"
    "ko"
  end
  language "nl" do
    sha256 "a7567ec141c241fe9c0bae0f5d361570a14a11602a8c41b4819d0fdcfc42f0fa"
    "nl"
  end
  language "pt-BR" do
    sha256 "53483b462d9b3491d8a432e64c5bb68f8e3d75e81a86b11fe392bf2708599f25"
    "pt-BR"
  end
  language "ru" do
    sha256 "90c88bac374241dc771dd34087948072b38990153a2ad0e4a050d6f4e71b9f99"
    "ru"
  end
  language "uk" do
    sha256 "0f6b38262220beb46c54dea9e96d3db1c378bc2a0d1ae82912a4a4b5f3343046"
    "uk"
  end
  language "zh-TW" do
    sha256 "c001386e4ffa357406762bb18a563280eadbe58ca2495b7ce85f1be4d927d1a3"
    "zh-TW"
  end
  language "zh" do
    sha256 "19b8f3cbbf45e801cecf7d486d5dabb531eed2408ad73c76ecbcd60113a8cd4c"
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
