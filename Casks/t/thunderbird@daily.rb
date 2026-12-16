cask "thunderbird@daily" do
  version "164.0a1,2026-12-16-10-53-32"

  language "cs" do
    sha256 "58d23dac91a7ad5c44cbeb0bdae72004692f9ec705c51bf40079bf3bcfd50311"
    "cs"
  end
  language "de" do
    sha256 "509fca78c75d07df6fc740d85e5356423af14ebe96952eb1e79b2f85c49f43da"
    "de"
  end
  language "en-GB" do
    sha256 "bd44d594949e2ba111ee0191e0c882ada52b5547e00cac745705051f18d46f92"
    "en-GB"
  end
  language "en", default: true do
    sha256 "01e6adbf5e149332719fbcf13aa556d10f1c9c96b11827f9513d9658b5e70396"
    "en-US"
  end
  language "fr" do
    sha256 "49813e08c92ab9df47b880d8e4c64a448c1eb44cd5f055d56976b049dfb22bc1"
    "fr"
  end
  language "gl" do
    sha256 "84caf01b1c8d28773bf19dcce35592bbda23c126947de59eea2092b915ecd1ff"
    "gl"
  end
  language "it" do
    sha256 "358d96f8fa3dc676f5bc779d6ec10a6c7a6f56ecde237290f1265f585a61ede0"
    "it"
  end
  language "ja" do
    sha256 "0ef8ac65040e04df49fc373c86e4bb3b3f0d05496264f2c9f40efe90915930fb"
    "ja-JP-mac"
  end
  language "nl" do
    sha256 "af335ffe418c231473ebb37749fabbfa85c0c803508df0dce31163d7e2cc4ad2"
    "nl"
  end
  language "pl" do
    sha256 "506949cf25e0cb22cd2c066d17c161cb27a28d795151bb6fc7bcb62e33e79f46"
    "pl"
  end
  language "pt" do
    sha256 "badf7881902f2d4ba3a1a0e0a6158de82252fd1d269ed0ef2daa4a9ab9dab335"
    "pt-PT"
  end
  language "pt-BR" do
    sha256 "b75e01f595facd7a15ca3d381d242b4a83f1ef99aa74ed0bd90eb62dd83e28e2"
    "pt-BR"
  end
  language "ru" do
    sha256 "26f61332a67ffddfdacc8fdaea287c17acfb1a6f820dbbd6c3777162ffe8a4e0"
    "ru"
  end
  language "uk" do
    sha256 "fa6990aec3451ec6dcc5d877a68e90be1cce7ecffaa4b23190fb0ca01cc1b66c"
    "uk"
  end
  language "zh-TW" do
    sha256 "beb933f4168496b2dcb6285b278d1c55654e1ab39081bf263a9a1a24030821af"
    "zh-TW"
  end
  language "zh" do
    sha256 "0e9282dc5e8294ae79ef18e34d5eb96612c719301a432a54416d7760ab8a5ada"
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
