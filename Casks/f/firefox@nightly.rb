cask "firefox@nightly" do
  version "164.0a1,2026-12-15-09-57-18"

  language "ca" do
    sha256 "a306270c69d6b76e41754066356f4154bc6feff79e0f4653ff28c76b6b75fd1c"
    "ca"
  end
  language "cs" do
    sha256 "6f20e327391de601329ee182a7f8ec6678a7263acd3ac87e6b4378b05a61ad65"
    "cs"
  end
  language "de" do
    sha256 "bc08173675e61be3f48463d8900b81303b1ee81713cec79e09f41725a99ad74f"
    "de"
  end
  language "en-CA" do
    sha256 "a16f0c8d0a1240078d86f92e032f4ccc316cfbb543dc3d776c72bd6362633695"
    "en-CA"
  end
  language "en-GB" do
    sha256 "fb6019f0dbae01bd17b81c3784fa07009b2e523e4fcdc4ce6b44032bf9ce67af"
    "en-GB"
  end
  language "en", default: true do
    sha256 "10cdec8d22d8c538ebf90fa8e197f06baf204dc6bb733e5eade22566819699fa"
    "en-US"
  end
  language "es" do
    sha256 "ae16207035567620902d8a974e78ca46b7663f404e4c5770527b776da52330eb"
    "es-ES"
  end
  language "fr" do
    sha256 "cbcd2d908885979c37e87dd91d6a4668c0838d7fefc5b8976e2a57b7a8271090"
    "fr"
  end
  language "it" do
    sha256 "6dcd6ae0263edb532e7271f911ca36553524e09c998cf8ab5792cb91fbbc63d2"
    "it"
  end
  language "ja" do
    sha256 "08500f6384721b24b056c85cd84116b66d6ab7fabe81300abbf5c92399b3765e"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "8958e82eea3b7e4448027d898d01b12338c7904950bb14dcce814699b5f03c27"
    "ko"
  end
  language "nl" do
    sha256 "0507cbc29696fc50e0f7796dd56bf493ab5ce1848bd146234218e078fe9cf03d"
    "nl"
  end
  language "pt-BR" do
    sha256 "85905a0e1b5f5badf99df179e9289c1e258d27ebbf2b65425c7e35eb429565d8"
    "pt-BR"
  end
  language "ru" do
    sha256 "9010c31c5a3f762aa324a5b42866d7a60d7b5fa91c488d0fd66d33a9b95259e6"
    "ru"
  end
  language "uk" do
    sha256 "569c7c249e9a591e505540a7b44ca489151a0b510b89c7034980ca6237629bf5"
    "uk"
  end
  language "zh-TW" do
    sha256 "27d976a611e844a3cc1d15d53e29e0dae2d5b202c25df323355d84ed36bc5c4c"
    "zh-TW"
  end
  language "zh" do
    sha256 "3c9e127cec2a76b045b3f46f98dd40ec6af3c6174e0ff38428215ac7b7e25a8c"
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
