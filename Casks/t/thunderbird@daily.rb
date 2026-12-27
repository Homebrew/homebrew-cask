cask "thunderbird@daily" do
  version "164.0a1,2026-12-27-10-37-14"

  language "cs" do
    sha256 "df88d9074f02ffd4f55ea0cacec047c71696f03d9d4849e11bb7f2739990a401"
    "cs"
  end
  language "de" do
    sha256 "266e71e21092bd510b6f6b87058007c82cbd0ca499878f71f4d9aadb5f247cd6"
    "de"
  end
  language "en-GB" do
    sha256 "c4aa21f7ba49e903b4778d9a4237b8147840b14fd09f369cf1e9ff7e8c012495"
    "en-GB"
  end
  language "en", default: true do
    sha256 "0afaec5ee105f0fc3482f0dc10650f16c0a0787c1eac553d09790abd43c92d59"
    "en-US"
  end
  language "fr" do
    sha256 "0334144b6ddda9672a6c2815210dbd991697ee833e7ed0292d73bfba2c161d99"
    "fr"
  end
  language "gl" do
    sha256 "cd75d7e84fb29cb981572e4b81fd91487c2206db79205534ddf7ef7765172a0a"
    "gl"
  end
  language "it" do
    sha256 "2a821275d1c0051fdb790d8d9bb96939f3a608339357721dd1fba8eeb55d14f0"
    "it"
  end
  language "ja" do
    sha256 "42867732af605674404673af60f742cca4be50ea44363c616d20a5d92e8c9e5e"
    "ja-JP-mac"
  end
  language "nl" do
    sha256 "96321bd92d773cda57ed03ff7d9449657d60e6947aa66e9ad506c1afa7952364"
    "nl"
  end
  language "pl" do
    sha256 "2ac4634589a9d8fbf884516d0afa1d6ce678fa3463aa9f92ab464b63163ea41f"
    "pl"
  end
  language "pt" do
    sha256 "e818d744a4599777f16d04fd6e4f3a776a8261693105c0436b21157ad8989599"
    "pt-PT"
  end
  language "pt-BR" do
    sha256 "4733993f93076dd7a1d03ef1c8278b26669f1f037ce7e2fb390fdc87b520aecb"
    "pt-BR"
  end
  language "ru" do
    sha256 "51e734bbd5c4b60e7b9340963b7c2b913233cef0bfcbc0bdbeee2bbb791930fe"
    "ru"
  end
  language "uk" do
    sha256 "2bd13bceaa84a7fc6bbbf8541aa7601579c25c5dab8bfec18afce586ff2c7049"
    "uk"
  end
  language "zh-TW" do
    sha256 "a5c4646e2c625e4daaed818067fa95c82fc1c2c236eeeda0dd280703eb16e4f0"
    "zh-TW"
  end
  language "zh" do
    sha256 "021a5807db4c0c1ca28b124940b733fae7e2f1e157247a869fec764303d2aece"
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
