cask "thunderbird@beta" do
  version "162.0b3"

  language "cs" do
    sha256 "1e1a2e33794dab5f7eda86e20414daa89e64cc7b7a6d777192990ec1b55c9194"
    "cs"
  end
  language "de" do
    sha256 "42329df9218c6ae25c4de67d5b23fc34fc96fe86157a2d965841b7e12be9ffd9"
    "de"
  end
  language "en-GB" do
    sha256 "a47ae98d2d803d9e6adbc7f60a6cdfab84948639fe43ee148d6275a96cd74c9d"
    "en-GB"
  end
  language "en", default: true do
    sha256 "a6e35e78901ee8f55a5fb7e6d47ff43a11c1f41636df057d85d16ade9e1a049a"
    "en-US"
  end
  language "fr" do
    sha256 "80bf5cc302d2a12e0543fb4291eaaf40680ab7d79ae1233a93138aa6d4db73ac"
    "fr"
  end
  language "gl" do
    sha256 "d9cdc485783e052461d2375d43bc1e704ec9e9c0d9b17716a5b3b3c9125cee5b"
    "gl"
  end
  language "it" do
    sha256 "b2a650012ffa161ed1a803636a5b3f589ed14e782bb6ca286623e4d02e003746"
    "it"
  end
  language "ja" do
    sha256 "4df681417191be149670697ce516c33bcaec1900ed660a7a9c9df1fd51d7b849"
    "ja-JP-mac"
  end
  language "nl" do
    sha256 "33717dd44e63824ea4da5610698e21226c60c381a9ace50b03ca517be4ddb4fa"
    "nl"
  end
  language "pl" do
    sha256 "f3d544812e6cddbd5cfddf5b5fa4735ec842f0c398c317f908b46b673385edab"
    "pl"
  end
  language "pt" do
    sha256 "ff78defc0b60c52aed8ccbddb76848b5920bdce308cbceb4ffefb141d209e103"
    "pt-PT"
  end
  language "pt-BR" do
    sha256 "8e462901785c8c9f65b9e7944806a289d875563001ff9e0a3906370986785b28"
    "pt-BR"
  end
  language "ru" do
    sha256 "ccfd01e5b82788578e60d877a986446f21150e6c5ad0fa4e657cbe7d653ae487"
    "ru"
  end
  language "uk" do
    sha256 "e3c3a13a54fca9a5b0ac2ddc379c9eef4f3e6e99558c450b637ecb2f81a8130c"
    "uk"
  end
  language "zh-TW" do
    sha256 "8e0de8430caf01af101b0c2102f2bb604efa8f431ac39f72355ca2117eab33c3"
    "zh-TW"
  end
  language "zh" do
    sha256 "56028f6b032c4b84e05c7ff70bb9e70f4017c812dc19784f2d508dd628f9854b"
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
