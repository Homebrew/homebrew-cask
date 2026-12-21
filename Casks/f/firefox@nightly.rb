cask "firefox@nightly" do
  version "164.0a1,2026-12-20-20-52-13"

  language "ca" do
    sha256 "63fe1c3d827b9bc53f247523aebf31ad799bb9d899566a1bbad5326db6ddc422"
    "ca"
  end
  language "cs" do
    sha256 "402b5f8fa0a7849dc9e6d5577f78e79f6cace6a81efadaa73ed76e668e51c450"
    "cs"
  end
  language "de" do
    sha256 "674563635f779a419427dfd674f97961c124242ba7dd1c2645f326ad7c1209c9"
    "de"
  end
  language "en-CA" do
    sha256 "ebfcb9eebb6f24355329d18a2479cf688cdad3d00099d46e0658cedeb2fdaab3"
    "en-CA"
  end
  language "en-GB" do
    sha256 "e23bb8d1db396de58c9b2c51bbeaaa7a197e842c739050aea82f0bfc9afd3103"
    "en-GB"
  end
  language "en", default: true do
    sha256 "8aa2d00ccfccb9f9ac81631672a296d11984cae255e79e4d745a1c8d755c8110"
    "en-US"
  end
  language "es" do
    sha256 "d1cd92a982fa55b1477e0a72dfc9fb908d14bd7c9fffb99037fbcca26ea40bd1"
    "es-ES"
  end
  language "fr" do
    sha256 "9637b522f30bde4f7bf24d559ff2dad2cb808e52d337b390abdc21df606557f9"
    "fr"
  end
  language "it" do
    sha256 "12ec1bc5faa9355c2f31a6d3a625759753a1e759eb7c41c531c81a108b8269a8"
    "it"
  end
  language "ja" do
    sha256 "c298bfdc36b0cc7f826334d2ac52b3b77a4c9be199c462eafc378b4a1e0ac140"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "8cdd3e8851322034cba2d11ae77aac00641c57206eb549f6f32081c5330a26d5"
    "ko"
  end
  language "nl" do
    sha256 "fa1fc905c01625144c584631727443bf873b85b612d28795ba76fd79adc2dd0d"
    "nl"
  end
  language "pt-BR" do
    sha256 "ff0291e1c8d64d23ae443251ccd2b9bb3bfb2b204350f9e98373ad963ed7848e"
    "pt-BR"
  end
  language "ru" do
    sha256 "3be9122421a71b79201147fd0852a585eab44ae796c7c6e8a88f5fd851537531"
    "ru"
  end
  language "uk" do
    sha256 "2abc79e7e7e711c20fa2ab8a882c1080c5ebf0c17453b9a8b926b0c04da782ed"
    "uk"
  end
  language "zh-TW" do
    sha256 "045eba1920148d6b03470021c29479e9b6674bb7ceeecc8c1b8c519baa78f3fb"
    "zh-TW"
  end
  language "zh" do
    sha256 "e091596534e708ee519af97b03b148ecb5ab906b8eefc4967fe1379bad4ab829"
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
