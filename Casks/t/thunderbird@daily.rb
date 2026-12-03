cask "thunderbird@daily" do
  version "163.0a1,2026-12-03-10-51-38"

  language "cs" do
    sha256 "db0a106ec2e3f11a97953753c2c653c5f2196f3f51ecf7eb5027dafce155f7cf"
    "cs"
  end
  language "de" do
    sha256 "a30a1ab0dc8f594fec1ad3c6413fbca7fcce9263b71ebac002f9a9080d84878e"
    "de"
  end
  language "en-GB" do
    sha256 "ac0ed2168cd95f168eeda109831248e931b414897aad909ba3d56ab5d2d9c957"
    "en-GB"
  end
  language "en", default: true do
    sha256 "32ce787079539b3c66bc084dc55e24cafab6697e30be68328da2a563fccaa58c"
    "en-US"
  end
  language "fr" do
    sha256 "ca5a4c09db9b1f92a5857e88d83628d4bebce3bcf653c622bbbf8047eec60666"
    "fr"
  end
  language "gl" do
    sha256 "ebcace360b639f6b9acea9d25b951319e945caa5bd7ae1b31e8e815bc3d46eb6"
    "gl"
  end
  language "it" do
    sha256 "be51d7eadec4518faa39e0aaeb4407bbfab2d16c7dee31e5930f3a7b7715abd6"
    "it"
  end
  language "ja" do
    sha256 "b6694c4d2e023c4f0edbace8eff7d322395a0e88446191f9445251beb390373e"
    "ja-JP-mac"
  end
  language "nl" do
    sha256 "474cb3e2fa0c7b6b5401ca668a315dc76797f2a162457442f6f523d38ad44dc2"
    "nl"
  end
  language "pl" do
    sha256 "adfca680e1024a7b8e063e5554e0aeedd1a7e966cde76d46263b398766e3a4e4"
    "pl"
  end
  language "pt" do
    sha256 "0447fb0364828b4cb92a60d209658de69874e1cee2322dac43f808b6cbcdcc40"
    "pt-PT"
  end
  language "pt-BR" do
    sha256 "3333f3edfc6608a6c498471f6e73919096a668938246cbdfb45eae20ddbbc44e"
    "pt-BR"
  end
  language "ru" do
    sha256 "cdcc2899237f236894f5ee170b93a05c0390f73119dd3fc89004d1b228ceb19f"
    "ru"
  end
  language "uk" do
    sha256 "4eea52202c64227731aafd9a0e75262881acead13afb7b9016f54c87f86f8071"
    "uk"
  end
  language "zh-TW" do
    sha256 "69ef38b736f6ab5dc0ffdcfd3eddaae7b4798fb1f1166c1fdb8ffe14e9833d68"
    "zh-TW"
  end
  language "zh" do
    sha256 "b798e7d14dda1cf9be9de75374b4ddcb9e44b4ddecdfe885005af510edf157bf"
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
