cask "thunderbird@daily" do
  version "164.0a1,2026-12-21-10-50-36"

  language "cs" do
    sha256 "87b8f7575f3f00f9502aabcb65e0d5ee650b74ff70cfc5fc8b9cc593836f984f"
    "cs"
  end
  language "de" do
    sha256 "e0ea27ef24591537f3168794fcd97e795529e823d172f69a625dc62a40ae62de"
    "de"
  end
  language "en-GB" do
    sha256 "36540b963650c115e73fc1298f03f4dbadc69c2e6574449e3c1d4162409dce30"
    "en-GB"
  end
  language "en", default: true do
    sha256 "3e8bda2a7b8d685def2afa398e409bfd3eb64ff492b2010ee2fa9b4a10d85768"
    "en-US"
  end
  language "fr" do
    sha256 "1a44abe19569e791457bc46c3eb2374fb90fe99db485295b7209a02740337feb"
    "fr"
  end
  language "gl" do
    sha256 "dcc37a19c44bcae0b67e78f7d8872d33d897251a6ec3daf9f14103d8ac344c1f"
    "gl"
  end
  language "it" do
    sha256 "cb0d8be2fdaa8040f0693b8deb9c7ef4c0fd8a488a37c3f25fafefd8211a4367"
    "it"
  end
  language "ja" do
    sha256 "f43382afb1f4a2c77451efcacf7734bd01e12a2eee87def772098330096345ae"
    "ja-JP-mac"
  end
  language "nl" do
    sha256 "91c3e22bfc7cae7abb5bd541cb0bd818d9cd30cfa3a98c9823c7cd906c3672c4"
    "nl"
  end
  language "pl" do
    sha256 "c3c0e43c3ea851a8b20aac0d08b3c01d9554f79da99874954ea122d2323d32ec"
    "pl"
  end
  language "pt" do
    sha256 "9309dd26d607f9e13650ac35ce3326af3eb7ba3ef08da0b7af01301ef185c8c3"
    "pt-PT"
  end
  language "pt-BR" do
    sha256 "782e0e07c92beee74dcf431f50d9e2b794612bb85f8fb7ed7d7562b4447c8faf"
    "pt-BR"
  end
  language "ru" do
    sha256 "fcb0c1be6dacca598a46ac48c97238bc88887edec2b7e496a63a37dc05ec08d9"
    "ru"
  end
  language "uk" do
    sha256 "721c3f047ca57fbeb0ddf43346b39172a583bf3b63d3daee7e303f1601576b71"
    "uk"
  end
  language "zh-TW" do
    sha256 "18a4385b250bbc335eb33aa7f2d548e30a796e8b1ee85b748a9288166bee1dcc"
    "zh-TW"
  end
  language "zh" do
    sha256 "25a1e230749620660807ae26d2d02f4c3281d01ed3103b30305ec07980db2072"
    "zh-CN"
  end

  year = version.csv.second.split("-").first
  month = version.csv.second.split("-").second
  locale_suffix = "-l10n" if language != "en-US"
  url "https://ftp.mozilla.org/pub/thunderbird/nightly/#{year}/#{month}/#{version.csv.second}-comm-central#{locale_suffix}/thunderbird-#{version.csv.first}.#{language}.mac.dmg"
  name "Mozilla Thunderbird Daily"
  desc "Customizable email client"
  homepage "https://www.thunderbird.net/#{language}/download/daily/"

  livecheck do
    url "https://product-details.mozilla.org/1.0/thunderbird_versions.json"
    regex(%r{/(\d+(?:[._-]\d+)+)[^/]*/thunderbird}i)
    strategy :json do |json, regex|
      version = json["LATEST_THUNDERBIRD_NIGHTLY_VERSION"]
      next if version.blank?

      content = Homebrew::Livecheck::Strategy.page_content("https://ftp.mozilla.org/pub/thunderbird/nightly/latest-comm-central/thunderbird-#{version}.en-US.mac.buildhub.json")
      next if content[:content].blank?

      build_json = Homebrew::Livecheck::Strategy::Json.parse_json(content[:content])
      build = build_json.dig("download", "url")&.[](regex, 1)
      next if build.blank?

      "#{version},#{build}"
    end
  end

  auto_updates true
  depends_on :macos

  app "Thunderbird Daily.app"

  uninstall quit: "org.mozilla.thunderbird-daily"

  zap trash: [
        "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/org.mozilla.thunderbird*.sfl*",
        "~/Library/Caches/Mozilla/updates/Applications/Thunderbird*",
        "~/Library/Caches/Thunderbird",
        "~/Library/Preferences/org.mozilla.thunderbird*.plist",
        "~/Library/Saved Application State/org.mozilla.thunderbird*.savedState",
        "~/Library/Thunderbird",
      ],
      rmdir: "~/Library/Caches/Mozilla"
end
