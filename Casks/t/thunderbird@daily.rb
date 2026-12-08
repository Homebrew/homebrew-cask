cask "thunderbird@daily" do
  version "164.0a1,2026-12-08-09-54-14"

  language "cs" do
    sha256 "9ca6fc83bbdd61d4f9c17befdce00ff515dea0cd9c51fd92e8483585f90b6cec"
    "cs"
  end
  language "de" do
    sha256 "4d8027a7c68950064e39568f89f18eb65b57dd80ffa2e48a2409830d731115ce"
    "de"
  end
  language "en-GB" do
    sha256 "849db6225647935a9c5e8c67b88775dbdbde7378ba63333c92115913c4ffc2d0"
    "en-GB"
  end
  language "en", default: true do
    sha256 "8b301a12bca592e3bee9cf58448d5dc42616be275f29b2712a8889ca3d0d3f8f"
    "en-US"
  end
  language "fr" do
    sha256 "78b17a02b8aca1c3d85c69ced36cc138fd4b8316e5cd70e059840be991658dbd"
    "fr"
  end
  language "gl" do
    sha256 "12d00485a92936d6de2632470c19bf19bdf826209d1f6079cd0c62b5ef85e9ce"
    "gl"
  end
  language "it" do
    sha256 "de9c23e0d68a77bb37c240046bcb3a7ec14d5203143b1cd1790ce8b6440fce53"
    "it"
  end
  language "ja" do
    sha256 "f1f1e611178ad0fdf6adb3236a6a8a07718696ed687dc7e9d74fe101ac15e6db"
    "ja-JP-mac"
  end
  language "nl" do
    sha256 "febae4f6adb272da8a255e1db0e553dded6d076a37551e8a1f24fc5cbff68da5"
    "nl"
  end
  language "pl" do
    sha256 "12b43193fc72335e545e624726d1aac4005824a5fc0b1753df7b6de4640fcfc0"
    "pl"
  end
  language "pt" do
    sha256 "564d544c6261798224147e57ff4cac590878872331d3f92e8c14a1768f91df6b"
    "pt-PT"
  end
  language "pt-BR" do
    sha256 "c2d40c102a78402df6e9f52eeb038d2e649c3668d9cc5a13109c3021db456e35"
    "pt-BR"
  end
  language "ru" do
    sha256 "5cad09323fbc5d34a0bf57fbc364a2e27b3faf13cd90311337b4269b54201a91"
    "ru"
  end
  language "uk" do
    sha256 "a2a40e33131cb6d62cf2afbe5f050755daf7edf28439dccfb6b769b771dd23c8"
    "uk"
  end
  language "zh-TW" do
    sha256 "82734c0679f5f1403dd745bc4bd197084276dec954991d47c8885965e5fe053e"
    "zh-TW"
  end
  language "zh" do
    sha256 "c2ab60f7b1624faa16519cc30e23ce998d4b2b97b11534a4f915f0106c26351e"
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
