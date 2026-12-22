cask "thunderbird@daily" do
  version "164.0a1,2026-12-22-10-30-14"

  language "cs" do
    sha256 "e6041b026c94b96084f9e5a22241fd99319908f1788e60947b4199033ae524ce"
    "cs"
  end
  language "de" do
    sha256 "4ebcaf027ef4f795cd2be5a4f2bb9fe1714ee2cdd681d5ab4251a0b16e22fd09"
    "de"
  end
  language "en-GB" do
    sha256 "3480af77a0ce0a9155bf9ab4a6ac9576753220e5777af68362526086bb80a309"
    "en-GB"
  end
  language "en", default: true do
    sha256 "dd85f6d4ec9ccddd843406e43778869158125e39c61dba44222c629bd9e174fa"
    "en-US"
  end
  language "fr" do
    sha256 "51c34d08952befda6dfddb36b376ae43905528a822c080ce3624ebaf2bf10712"
    "fr"
  end
  language "gl" do
    sha256 "5ccabf8e08a537455516f66e7c65be7feb644d19ff28f00ddc104cf614f8e07d"
    "gl"
  end
  language "it" do
    sha256 "807fca9b40860e73616f43dd0fd04193769dc68392e5360f0907a0e05839d273"
    "it"
  end
  language "ja" do
    sha256 "02c19249b9fe0df47841d3a017a1198062dbfe5f8bda5835635c9c2f134c0a1b"
    "ja-JP-mac"
  end
  language "nl" do
    sha256 "40c7703592bf51de38aca0f5413510ef12a42124b4242d4e17c738d3933e7674"
    "nl"
  end
  language "pl" do
    sha256 "acbfe3a60813ceba66dfe9cb845f1d9625fdc5bf440b1c14a6a979d62fa75b1c"
    "pl"
  end
  language "pt" do
    sha256 "ebd8549e0785b0309844f0653504b2a9c269be7355e43ebfa4dbf6b6e537bfcd"
    "pt-PT"
  end
  language "pt-BR" do
    sha256 "d7137abdb85f4abcff2d24cd839dbcdcaaa84f57ff494e532f866635defc1e0e"
    "pt-BR"
  end
  language "ru" do
    sha256 "8caed99dc2f96b2a1eb16c4aa8c9287ade65ff981c44bbc2fc6c5a23e28a336f"
    "ru"
  end
  language "uk" do
    sha256 "b2b12bab5405210c8f875561849eb1dbbd3ec88a21f37b6b3a63fbd80846847d"
    "uk"
  end
  language "zh-TW" do
    sha256 "5f339190bd400089c0e66d54464f5a253653a84e84e1eb70c0f2c5b5209098f3"
    "zh-TW"
  end
  language "zh" do
    sha256 "c56cbc192e844d3c75998e9e26956a1bc9f48b27f3028dd4a1bddbb74d51dd65"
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
