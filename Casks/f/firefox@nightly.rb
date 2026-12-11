cask "firefox@nightly" do
  version "164.0a1,2026-12-10-21-33-31"

  language "ca" do
    sha256 "4bfe1584ea0cbb42b997df6056841029153e50ef10ef4a7f34cb4830a460e967"
    "ca"
  end
  language "cs" do
    sha256 "eb68d52994ba8fa9f18ef57b3d0c621eeef84147922329c707acd48fa07888ab"
    "cs"
  end
  language "de" do
    sha256 "86c793c94219009f78b48326b877c3f1c71a92c38471f2f02b2e3db68fd3a340"
    "de"
  end
  language "en-CA" do
    sha256 "283ccb9d0a052faf474ad818a317ba553700563eea38c9327775423bb0f519b6"
    "en-CA"
  end
  language "en-GB" do
    sha256 "f41fb88bdcb2a092358fad231072df32c262878a79c021b99a50362c82cf9fdc"
    "en-GB"
  end
  language "en", default: true do
    sha256 "dfaf488d19169c19d3c33f10d91bcd5db313e144f178b46ba9b913b5dbae34d5"
    "en-US"
  end
  language "es" do
    sha256 "60a059b4b45de49a03129a6e3f264cb8df713bd8ef658442dc53da1e68b06ca5"
    "es-ES"
  end
  language "fr" do
    sha256 "ef04442ec18b717574a2da2e71846419fa59c987009d704acb1476a72d4d9978"
    "fr"
  end
  language "it" do
    sha256 "36a81a0adc37ce59d41870e3f8c1201d4790198a37e4637ed6067f721c51ccf6"
    "it"
  end
  language "ja" do
    sha256 "29e85a8155a20f968757660ebd76ad4a7b46da6c67be5feac2caa2cc9872c1a8"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "42fc4143106f11aba0e120dce0c3c8831104556467f973d1081e2c52aa7dc152"
    "ko"
  end
  language "nl" do
    sha256 "48dee62826f57cdd6d6bbfd93552e62e2edbd24d791c91abeda7d8cfaf5f0301"
    "nl"
  end
  language "pt-BR" do
    sha256 "4cf8865435be867ce00cfccb1a42687ab08fb24328c0bbbf04ca75385efd2e87"
    "pt-BR"
  end
  language "ru" do
    sha256 "894ddacf8ff454b0f3ccb520d23002cfc67c25efa80fba82b6f771cffd38ee42"
    "ru"
  end
  language "uk" do
    sha256 "806cd6f5c9a07d4371e293d54d1a6e094a539b9c0cf00e23520417a9ca89cba2"
    "uk"
  end
  language "zh-TW" do
    sha256 "74ac3b36ae950e2821a8b5c2400263239dc67a696e901f0c9f64fa700972e76e"
    "zh-TW"
  end
  language "zh" do
    sha256 "1fad3c0cdf91540c6f851402c8d6ce280099fa199a41820fa5479f156eae2b8e"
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
