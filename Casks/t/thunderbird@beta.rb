cask "thunderbird@beta" do
  version "162.0b4"

  language "cs" do
    sha256 "6ba52d88e0036a99cee2b33cea050f792dcc94b9cde654b3b07d586af26c3e4e"
    "cs"
  end
  language "de" do
    sha256 "f56bc5a38b893a75003406072fa743ac51a3c3640e8743034240e6c6149fd6eb"
    "de"
  end
  language "en-GB" do
    sha256 "cd60d11a56a2097141f91644585115e9d0d6e4c872174e44fc4c40a127aebe23"
    "en-GB"
  end
  language "en", default: true do
    sha256 "a327ac7293d2450bd0d465e5ee06eedd8e5bc499a2c35cfe8605cd9f4e8ce2e7"
    "en-US"
  end
  language "fr" do
    sha256 "69beb5e09d9d2f1b97622d596fe4b977f8ffeccdd18722326abaf2f8e8d675ba"
    "fr"
  end
  language "gl" do
    sha256 "31ea661b7b68b57748a10cd97e840464fe1112df6fec8c5c7cf15e777d0a15af"
    "gl"
  end
  language "it" do
    sha256 "ab008184743828025cbdf86f6ed916eab074246ba475efbdc7bed9dc2dc42f34"
    "it"
  end
  language "ja" do
    sha256 "49f2fd1b6369662636560240cdda8222187a07d10fa006d6852a6ab3cb5f1c3b"
    "ja-JP-mac"
  end
  language "nl" do
    sha256 "ba4072911f14d3226fd92009f47bad728c733cac15b39ce1ebfdfb04e51a38d3"
    "nl"
  end
  language "pl" do
    sha256 "ffc7efd65e76df24d85c463f410e4d21df951b9dd521cbf9f64b5f7309e488bc"
    "pl"
  end
  language "pt" do
    sha256 "6d3737b07ca732f82575e5a6ec73b00bdfb61bdab7f77e02b0b0008945ca52bb"
    "pt-PT"
  end
  language "pt-BR" do
    sha256 "29f249e11d3adbc0645f691ef3a64fbea6836059d155044eb73524d25e808d40"
    "pt-BR"
  end
  language "ru" do
    sha256 "2d50bee85ff04ebf078a64b956bc0800dc8f86d75a7116be8293b569b719beab"
    "ru"
  end
  language "uk" do
    sha256 "bf83d34dd77950ae230bb5b1ccb611e632b5537cee2fdd62809cc2f13e9146d4"
    "uk"
  end
  language "zh-TW" do
    sha256 "f533143324e2e9b3aad9a5c50cf0c1799508307b06a43e36e0207e74861a573f"
    "zh-TW"
  end
  language "zh" do
    sha256 "548ec9e7dfad3789322ae5c6719e94b611f86519ad670b7ea28a01142fce4871"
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
