cask "thunderbird@daily" do
  version "164.0a1,2026-12-18-10-17-16"

  language "cs" do
    sha256 "86e547ffbb71f08a74657cd80c58de77a95d79f1f3e4292fb9e2fccc6d650140"
    "cs"
  end
  language "de" do
    sha256 "4bab785f7d52b46e11fa89e4a6b64f94c95739c1bb006bef80b26fbb3ca9977f"
    "de"
  end
  language "en-GB" do
    sha256 "9c74a4071fab9c60487a680e0add4d7c91f36853eb2cbdfc6f977641e0f201fc"
    "en-GB"
  end
  language "en", default: true do
    sha256 "a5ac9fe90fe1106d105a81acdbb7c79217d99f0571dc12ac3b03eb8e210a7143"
    "en-US"
  end
  language "fr" do
    sha256 "544d07dd2071670501638e699bb46b31ed4f4279af04d9b55273d40baa3a3162"
    "fr"
  end
  language "gl" do
    sha256 "fb08db383961014833e268b4b5db1479773d4cc68a201221a312d9a974d1c9d9"
    "gl"
  end
  language "it" do
    sha256 "f4d4b670f0624be035d925186030eeb2b878a4a230f5fa8ed0f3c593ba54f608"
    "it"
  end
  language "ja" do
    sha256 "a59f891ce5ceeb42923368639ab1e9053dbf7137bc6d5161811d2be5c01b1331"
    "ja-JP-mac"
  end
  language "nl" do
    sha256 "cebf853a2810cc39d001780a3b3e5d88a4dd5c2d7f2a8b5a8132b440b91fb36c"
    "nl"
  end
  language "pl" do
    sha256 "bb141726618edf0177311f5d0617d8ad93ec1f8cd26f0cae1538448c935c6725"
    "pl"
  end
  language "pt" do
    sha256 "159d560bce1b876adb0b51f6e158a7e7dd4eb23e9f42971369c67a235075e82f"
    "pt-PT"
  end
  language "pt-BR" do
    sha256 "b639a2429e71af8f1a20eb87fe6d018f7b9e88cb58aefeb55e60cea0bbc5f942"
    "pt-BR"
  end
  language "ru" do
    sha256 "7839c357e4c64c826dd45fbe1d504a5e34ff986c4c90d98bc3e9299b1f16c3d2"
    "ru"
  end
  language "uk" do
    sha256 "d50b9acef69624e02a99d74617b1075ba0132e3e707f5c068be92717626df79c"
    "uk"
  end
  language "zh-TW" do
    sha256 "6d95ae29d69f41a3f1d7ce9c2313525094889f322e6e3fec7b9f72678de4bbc9"
    "zh-TW"
  end
  language "zh" do
    sha256 "93a5bdb6e469d7a6689fe42756bd1ca8cf0bb017f0ac0fe1fa5bdd4e4d6b637b"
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
