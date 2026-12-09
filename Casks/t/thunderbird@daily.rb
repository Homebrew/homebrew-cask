cask "thunderbird@daily" do
  version "164.0a1,2026-12-09-09-22-50"

  language "cs" do
    sha256 "93a2afb70c1473ff55ba42b96aeb783f9d3d9d1da1b00eefe268442b4790822c"
    "cs"
  end
  language "de" do
    sha256 "236daf8ec89251a2b0e8cda8e1b93326339fb7f45cfdda5e48bf221ae37e00ee"
    "de"
  end
  language "en-GB" do
    sha256 "f04fe5bcfdbe1efc6004c9e3025e06b0de6511485d854f293d667d3fbe778691"
    "en-GB"
  end
  language "en", default: true do
    sha256 "7b5e60f0c4551e378df3219fbb7701141b005755d93b432a7cf6dcb90a9090a8"
    "en-US"
  end
  language "fr" do
    sha256 "acc060af24ef613953564e2a8efc412ed4da31bcca8b06b1a1c9e4cf75d227f0"
    "fr"
  end
  language "gl" do
    sha256 "9c1a6c36c1da91c02f0e143a9da8825f9749f63ab70343f68dbfb5d82c6a433b"
    "gl"
  end
  language "it" do
    sha256 "116148c9a013c29b7a50f0e554c11f981bbf2906a6bb107528542cd834f7af13"
    "it"
  end
  language "ja" do
    sha256 "742d0b06a379da56cc3082a79fcd8ee8dac356be38cd206ae4d113d528f55a8f"
    "ja-JP-mac"
  end
  language "nl" do
    sha256 "4993857866096151f69223a302f1ba7a5fc98b45075640d3d0509e792f745ab8"
    "nl"
  end
  language "pl" do
    sha256 "2c689758fb8894d295575fdbd756df56ef9ec31d7dc4d161d02ceeda61efe5b9"
    "pl"
  end
  language "pt" do
    sha256 "539acb6979f1756aafc66c8d168b2d8ad28da29efb281e412231e11a5de6f881"
    "pt-PT"
  end
  language "pt-BR" do
    sha256 "99f5ca073591d8b46ad32377cf5283e7e8adc81d7f2faec42e31cf2ee8df57aa"
    "pt-BR"
  end
  language "ru" do
    sha256 "c6b2f65a4019c8400330f608d4b5a74b84814fbf8c8057fa0bc82f432fbfd8ca"
    "ru"
  end
  language "uk" do
    sha256 "914f797057ef138d3bcd15e36b8831aec21d8172afabb18313ea65497890bc40"
    "uk"
  end
  language "zh-TW" do
    sha256 "2acaec28246fda96af572c278761ab7d9c92738978d6aad0038b89e9cc59b161"
    "zh-TW"
  end
  language "zh" do
    sha256 "29d7a039f9445e9b6245ca306ef397811fed7e766d153ca42e111bb7b37e841d"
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
