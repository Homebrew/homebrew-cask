cask "thunderbird@daily" do
  version "164.0a1,2026-12-19-22-52-28"

  language "cs" do
    sha256 "6007c560f689389bd8a7e53a6bffd537baa6227423eba1135d4da9bf2497a08c"
    "cs"
  end
  language "de" do
    sha256 "4f7633d98a2d54b4f6917ce49279ada2d46036526b202ce1c8bbde78cb1117f9"
    "de"
  end
  language "en-GB" do
    sha256 "23a7351b02b0de01cb9c5335b56d40e2b43091db2da43af9312c5618cbe4b243"
    "en-GB"
  end
  language "en", default: true do
    sha256 "e64943b6768c2674eb640560b500dda24871a75f8dabc6c3412bd95437abefbf"
    "en-US"
  end
  language "fr" do
    sha256 "a0f6320b81dbf5dadfbaab5ec4fe4e2f2fc5ac1c257e176b0b02237ae4c2ea51"
    "fr"
  end
  language "gl" do
    sha256 "ab790a02ddf23d247bfda3e2caa50779fde085ec5a05b5657548e3f88982e239"
    "gl"
  end
  language "it" do
    sha256 "b80cbe878a7076defd17e50c9961b47434cc13eaeeb4c5a0f6be329b3811277d"
    "it"
  end
  language "ja" do
    sha256 "c87d77718521fb0348d789a3578546804a5ccac20f511bffc20c43de84a7583e"
    "ja-JP-mac"
  end
  language "nl" do
    sha256 "ef16a310c77d7402e4e39e20a64a6c88759953a5735917dcd8701d3881b2d7ef"
    "nl"
  end
  language "pl" do
    sha256 "0e32c2638dfa5925ce43b3e17578ef4b790442ee16facb814b31341cfa046c39"
    "pl"
  end
  language "pt" do
    sha256 "3c1bf51eaa28df0d6cd104a4a7d0bd0902b6dafa1be3a63c0101081d36e84ab0"
    "pt-PT"
  end
  language "pt-BR" do
    sha256 "72c3ebc21fe985ec83362f2ebd86860382e4a9f25373f7d3be2f5b43802685d5"
    "pt-BR"
  end
  language "ru" do
    sha256 "23c9a18f743d6588be697e6f12075c7dc10d2fd4fc5313fedc49ea29e837c5fc"
    "ru"
  end
  language "uk" do
    sha256 "52d46132f73fed3c1a528b8bac2ef5a4fb66a2f28a93016a801a23163838b538"
    "uk"
  end
  language "zh-TW" do
    sha256 "9df60723f2151f7adf08a5bb2b1f1b407cac844bfb9740ba24a1fe2d2707b858"
    "zh-TW"
  end
  language "zh" do
    sha256 "41f7c626428e957d71d5ce984af9ae9d90c52b6c21935c458c5ab4562d30cbbd"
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
