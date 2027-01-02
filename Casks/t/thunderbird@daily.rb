cask "thunderbird@daily" do
  version "164.0a1,2027-01-02-06-49-16"

  language "cs" do
    sha256 "02b31169a057eb8fd793e0215d42ba8b9d4fea19738ec334090eaa6b89a4525f"
    "cs"
  end
  language "de" do
    sha256 "a946f5e809f54e9a3fc7faa269db1a89a03ac08b2b65edd1451ac891555d2015"
    "de"
  end
  language "en-GB" do
    sha256 "74e00243f2c621c6b25541fbb7de65f37783707a06b77a86d7eabb76dc3eb785"
    "en-GB"
  end
  language "en", default: true do
    sha256 "8244c9a62ea220220047d08d6a3d01cc7f6ff1ecd6d16e263a4647f2a23cc17b"
    "en-US"
  end
  language "fr" do
    sha256 "68008099b99b29cf2b8bc58b301607256974e688cbce2f1e73d61acb96ff2601"
    "fr"
  end
  language "gl" do
    sha256 "9c794ffad52417ec3240627154ebe34127048453902c96608ca9b51c9f95f079"
    "gl"
  end
  language "it" do
    sha256 "aa42ee90fc586784596ac84c91a3524e98f6ec663d3d5c61ae75e32dd2cc378a"
    "it"
  end
  language "ja" do
    sha256 "78bf46d8ce5b6d11a91f648e803043b7b5ece6ee3c15b041dd3fb2ba143709f8"
    "ja-JP-mac"
  end
  language "nl" do
    sha256 "bf62e325dcc5e7155b2d885492c16546e3e4f9e0c224f8a65402a1003016303e"
    "nl"
  end
  language "pl" do
    sha256 "2c2a46eb6af51ed94032a6eeccd5a8b653614b1bfb01b9309f286be1ffeeaffa"
    "pl"
  end
  language "pt" do
    sha256 "29006d32587f6cdfd242d6a4dc2c9a45fa2c983c682364e6526f22b34a2eb4d9"
    "pt-PT"
  end
  language "pt-BR" do
    sha256 "0960b8bd8bef50977ef7a9f39588a10d18564b4b053857e62ca841573d03ce12"
    "pt-BR"
  end
  language "ru" do
    sha256 "2d1f16bf2c3751d63eaff9a8c934535d5fa548a4cfdba775e1d63cbd7f123c12"
    "ru"
  end
  language "uk" do
    sha256 "e5b069bf7d263dd16eb0532e5dd5146e2250336c0d474710a1729bd7c4b171ee"
    "uk"
  end
  language "zh-TW" do
    sha256 "ad875ad5c7f495af39afc420cbf255ad94f8e2eb33ccd336a7b310a3958a298c"
    "zh-TW"
  end
  language "zh" do
    sha256 "e2bab695034c05e34f33e51c9ce0a54544232aefc85a8c8c7275e4e69a4bd194"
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
