cask "thunderbird@beta" do
  version "163.0b3"

  language "cs" do
    sha256 "469d1825a2b3f7a8a1498f703cd00bdf79a2752a1cc203341ae9b11c20faa022"
    "cs"
  end
  language "de" do
    sha256 "1a6fe998a6d81b45540eab7a436694b653765b9bf8ccf347b8c849c794df7e14"
    "de"
  end
  language "en-GB" do
    sha256 "24546e37df36da1132d6f8d1ce8a764cc8c3c70b7aad28e707657185e3e1197e"
    "en-GB"
  end
  language "en", default: true do
    sha256 "5b3a9df480c999ef7d13420ac8889546a99806a2095f59c1ceaf73fca4d876e7"
    "en-US"
  end
  language "fr" do
    sha256 "8ffe4f183a98c84c1a4d880417343616ad0b0cf0616e1a9d6709c70ae4324ed0"
    "fr"
  end
  language "gl" do
    sha256 "7f8e6359f60e4e457b65138109ef0bf9cda5c3c46a8290b504381b78252f645a"
    "gl"
  end
  language "it" do
    sha256 "a23c088c77a86f59b0c947acedd236c5ae456b4d01f5cc698098c73c4a477e42"
    "it"
  end
  language "ja" do
    sha256 "37288d123acf8d187087436a11ab64737bf63f6d0f86fab210335907d09ef585"
    "ja-JP-mac"
  end
  language "nl" do
    sha256 "22052374ed03447447c1fd3726964638dd5a88ff2bd33179337056bbb7bf5b6d"
    "nl"
  end
  language "pl" do
    sha256 "a2c59bbb42acf22176b0fe7d4d1dc1b64b95dfa140386cf9ee9e46863aa1142b"
    "pl"
  end
  language "pt" do
    sha256 "a765d7e8027cd5efe05f847174f08bf233cc9f8a1d493c86f35d14c40017be8b"
    "pt-PT"
  end
  language "pt-BR" do
    sha256 "52afef64e095bc44b5179c2d5e8c8903c6841798a5f55175f2911cde1a390261"
    "pt-BR"
  end
  language "ru" do
    sha256 "9cc70b181ada1538c493aeedd9f52a2bd6debcd9016db152529e4667e4005006"
    "ru"
  end
  language "uk" do
    sha256 "891e0d6d1d4b9d14422bd78b5799e032be4b49ca4ae6cc614e2fffa7e877413a"
    "uk"
  end
  language "zh-TW" do
    sha256 "730fcd3d41505948aebbeea16e9c405d2e550ec7308f336d48902bd60866d8b3"
    "zh-TW"
  end
  language "zh" do
    sha256 "be09e1b86a048f4bc2bb063d11af68705205548e9d96d421958443e4df2cf209"
    "zh-CN"
  end

  url "https://download-installer.cdn.mozilla.net/pub/thunderbird/releases/#{version}/mac/#{language}/Thunderbird%20#{version}.dmg"
  name "Mozilla Thunderbird Beta"
  desc "Customizable email client"
  homepage "https://www.thunderbird.net/#{language}/download/beta/"

  livecheck do
    url "https://product-details.mozilla.org/1.0/thunderbird_versions.json"
    strategy :json do |json|
      json["LATEST_THUNDERBIRD_DEVEL_VERSION"]
    end
  end

  auto_updates true
  depends_on :macos

  # Sometimes different languages can serve the latest beta version as Thunderbird Daily.app
  rename "Thunderbird*.app", "Thunderbird Beta.app"

  app "Thunderbird Beta.app"

  uninstall quit: "org.mozilla.thunderbirdbeta"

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
