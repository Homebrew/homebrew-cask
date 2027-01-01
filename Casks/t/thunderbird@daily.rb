cask "thunderbird@daily" do
  version "164.0a1,2027-01-01-06-49-57"

  language "cs" do
    sha256 "6e5f8d6f39b59c699fdfbde21170d8c31f9d5ffcf604a1084f6f7629b7588eb6"
    "cs"
  end
  language "de" do
    sha256 "40e5b074be2c9e44399fdd9083903d33680c5086c3790e541ab996c5a3137a9f"
    "de"
  end
  language "en-GB" do
    sha256 "882d23f90c0b77a15e373749ce5d6b9e9d8891262d310dce98635031a811dfd6"
    "en-GB"
  end
  language "en", default: true do
    sha256 "df8dadfba7acb17fe68c806d86b8ba2d83f7409da8fd17919e577c3d1e19c163"
    "en-US"
  end
  language "fr" do
    sha256 "f4ef34e9c693906082fe1e774907fd2a51df31e69b0548a5220eb245e177e5b3"
    "fr"
  end
  language "gl" do
    sha256 "29bf1b30d09bcb4fbb5841c9cacffc53c4d448d2c83507ceba082d82d8a54988"
    "gl"
  end
  language "it" do
    sha256 "d013e8832cd2d36a2dfca99df62c1f7675c69d02146afb696128f37aad4fad55"
    "it"
  end
  language "ja" do
    sha256 "06c36e000b9105744372d77c8d4a9d212ff74f20eb78debdeb64bdf596a16f8f"
    "ja-JP-mac"
  end
  language "nl" do
    sha256 "f87ac33e2db74f6ff438029c7ff9f2d81617c34fc9665ba2e11ed15ef2ff8bf6"
    "nl"
  end
  language "pl" do
    sha256 "52a828e98cb40c5b58508d9a716a33b5ec2a24325c8d1dd0a90010eaa19728fc"
    "pl"
  end
  language "pt" do
    sha256 "288e52191511d63be0487a4962f5af4647ed958bfd3a136910a93d4df3598ff7"
    "pt-PT"
  end
  language "pt-BR" do
    sha256 "eec839e6aa08e81e8b596d923e1370e5ed94929933f76c5c0801e2b7ca0b9235"
    "pt-BR"
  end
  language "ru" do
    sha256 "9dc562fea2cdaf3e7ff00e233e11665e7ef06fa26deec03b4faf6928c2b3aa14"
    "ru"
  end
  language "uk" do
    sha256 "06c2c75be81975774f899236d8fc3c05d0c94f45a02da04aeb76c0fccfe74c83"
    "uk"
  end
  language "zh-TW" do
    sha256 "7ad43bf420924ae30fa548323f184d89a47ea75af3e6a5b03b2de33ed1b0aeb3"
    "zh-TW"
  end
  language "zh" do
    sha256 "0e0c7d39406cce99b7231c4328cd77efe051bb534fa8cdd164ebb31ad16c7b8f"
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
