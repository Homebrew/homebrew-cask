cask "firefox@nightly" do
  version "164.0a1,2026-12-23-21-26-55"

  language "ca" do
    sha256 "ac1a08f7b320276e7b1cec47b64d93b5d25a3ef7f4b8d8014175bbfd7b47e04a"
    "ca"
  end
  language "cs" do
    sha256 "1ac9c7f36000d6bdf8bdbf28281aa6f257dfe5807014d51db2892682ada3b664"
    "cs"
  end
  language "de" do
    sha256 "e5719d38d583c7635a0c6e0ceef8534c8e01b70538588e6c87c20c3d180591a5"
    "de"
  end
  language "en-CA" do
    sha256 "749d8f35dac6de7ee481c4e0ce2d44d2345d950e4ffecfd11b1b958085b88d87"
    "en-CA"
  end
  language "en-GB" do
    sha256 "99875fa86063f184fd011977145c30fb8900285873319a68974c6415a7706342"
    "en-GB"
  end
  language "en", default: true do
    sha256 "3e8390419d4c10efc7ec8b086f83525cc5fff5855d7052d94416bd289fdfafb0"
    "en-US"
  end
  language "es" do
    sha256 "0e3c1ce6c84ccf7592b0216213278c8159785985d0e3ab8dc4132034f22b4f3e"
    "es-ES"
  end
  language "fr" do
    sha256 "2c14154b2d72cb5affaf46750baa24d3068a1c84f4dd2bf1e3a5990ec9fbe257"
    "fr"
  end
  language "it" do
    sha256 "98e28722d9029b36c51b9f97aa057107228464a3be01e06da4b7185551bb8f2b"
    "it"
  end
  language "ja" do
    sha256 "2944dee68ebba2562b97948cc73ca5a61229a5ee84c717ea9707a6719033d883"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "ee9a8faf082ef927adf7d7a4b28c3250baf929466eec5ff85bcbaa1903b36861"
    "ko"
  end
  language "nl" do
    sha256 "7434e0d3619db4628a1db972fe05c749e2693c5fa84cd9ae33f09653c18c0422"
    "nl"
  end
  language "pt-BR" do
    sha256 "a69d95af33959581b7a6f17fd1ef1b624f28b67694f1a0974f1fd39f043eae8f"
    "pt-BR"
  end
  language "ru" do
    sha256 "0eb0421de9c82bbf0bd45b6e9d0ddb4b351c8e1da5e25d8e8b97a63049bcab03"
    "ru"
  end
  language "uk" do
    sha256 "c8a77bf3b6914d0b3a8346420f1792cadd8ceb52fced07387d4d81e3db71a990"
    "uk"
  end
  language "zh-TW" do
    sha256 "f5e1c72d1cc18aa3133571762f963b58303612457c1fd9cf6f23ccc19958bedf"
    "zh-TW"
  end
  language "zh" do
    sha256 "1a874168b2af26a0cb63ea4026d6e612c9edcbbf04f13dfb8f2efdec02e3017c"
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
