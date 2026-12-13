cask "thunderbird@daily" do
  version "164.0a1,2026-12-13-10-40-39"

  language "cs" do
    sha256 "af982e4a8ba0c6e0a793ed0e15d119d5a1fead9ad347a6028e04f6bddec2bd8b"
    "cs"
  end
  language "de" do
    sha256 "e07624b6a55f156b6faad040812634cc416cdcdb1b116fadbe10d77ebce76a69"
    "de"
  end
  language "en-GB" do
    sha256 "9c611b31735bc904a8e29eda02fc6325aece6dbfdc8934a8f4b134af88fa44d2"
    "en-GB"
  end
  language "en", default: true do
    sha256 "a31db8ef491a9863292906d932c7cd8a0d016d87bd832c3abcf781a50fe348d7"
    "en-US"
  end
  language "fr" do
    sha256 "b99500e5c4cd4729d19fc1d440adc1c4a12ef2814113ebb7130f015785195331"
    "fr"
  end
  language "gl" do
    sha256 "5b18c9ee96817a9adfe0ae21b3420be9347239548f05c0bf328ec1f4354be7bb"
    "gl"
  end
  language "it" do
    sha256 "0619af9cb7772238c18845f6c35561bf1aa34d21777dc65e669cf62d0938c1f4"
    "it"
  end
  language "ja" do
    sha256 "84e7c8374cbda15b42c622eed9bc52c472ee5582eb8dbeff72e29dc0f55ffd97"
    "ja-JP-mac"
  end
  language "nl" do
    sha256 "02021f69a871f8196ab638a12401477b9cb132760183f584607a09704ad30c70"
    "nl"
  end
  language "pl" do
    sha256 "411cc357a97b3def43f001a916c42bcd62fbf17ad8fa6bff8f54fbd402361374"
    "pl"
  end
  language "pt" do
    sha256 "59b0e539134a8763f6e15d1c3a17b88f1efc3dd23600f09342d97ef8489772f8"
    "pt-PT"
  end
  language "pt-BR" do
    sha256 "994c2c63d7157b0656bda85e5865125bd0d6be8ff0ef1abc16f09ce4171762ac"
    "pt-BR"
  end
  language "ru" do
    sha256 "cd869f4abd822ed3c894117918a1da08b93088c52037e20628443272f1738fe9"
    "ru"
  end
  language "uk" do
    sha256 "b7a46b7750936f01dbf0ed5db49927617a5f9593c266b20184333d94d1394753"
    "uk"
  end
  language "zh-TW" do
    sha256 "4cd98ff1654d5779f98a2ae68294dd98995b8d26754d867bb426a294001a7901"
    "zh-TW"
  end
  language "zh" do
    sha256 "a1bd7bb3a612eb0b2c5b8205c77cc513a07565ab84a15d91f3de92bef791d8f0"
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
