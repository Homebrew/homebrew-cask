cask "thunderbird@beta" do
  version "163.0b1"

  language "cs" do
    sha256 "0350d52889fff06604b5681647ff56500f83274f5d9ebc4669785e15ab530863"
    "cs"
  end
  language "de" do
    sha256 "ec02f6661bec78ae3419f4f6e2fd315e4ed94d43cb9595ac60b916ee7b26a171"
    "de"
  end
  language "en-GB" do
    sha256 "216460fa254939e4ff34584c0abd8084bd864737f271fef2c6d5c8ae9bef70b9"
    "en-GB"
  end
  language "en", default: true do
    sha256 "adcf6ad1a54fff313b691ca63c9468d872f9a0667d08e060123c250cecfd08ec"
    "en-US"
  end
  language "fr" do
    sha256 "e38e1cffd93e9be011e1929a44f31a81fd81646da47fc4981131da76554e48f3"
    "fr"
  end
  language "gl" do
    sha256 "5e7e951fea72c7594154953e16281c59dba63dbf4a5c19e409c928d751b7a221"
    "gl"
  end
  language "it" do
    sha256 "61e27207f73a2cff0f544993c6420b7ffd77bb647a1207cbdc61850db89230e5"
    "it"
  end
  language "ja" do
    sha256 "e2db0bc9baa999792f5cda4de8d5ced46a12d5ec2bf37caf1d3d5c3c59518520"
    "ja-JP-mac"
  end
  language "nl" do
    sha256 "1d925be73759530ff25f096d901defd217f65eb26717d4523fd43eafeca6e0bb"
    "nl"
  end
  language "pl" do
    sha256 "2005b7596b55b6589ce3bf5708cc02a877f4edf7c74e8d071c742a1b45b7ea86"
    "pl"
  end
  language "pt" do
    sha256 "ff3a4730c2ad99898a4df40911381ea7e5512eb3373073b88c10bec5cfbff700"
    "pt-PT"
  end
  language "pt-BR" do
    sha256 "6a3ca17f4df9e44f6f59fdf3d9f399cc58ed3320408cd4c8c805ac38710116d5"
    "pt-BR"
  end
  language "ru" do
    sha256 "08cb826dd90ec11b9e2b1b450e30c13bde46d637ca33219644e0c90ed93d3328"
    "ru"
  end
  language "uk" do
    sha256 "c9fc233afc6b923c1400db66f49c4c948d513dc70eada40a5c1623573d77e8b1"
    "uk"
  end
  language "zh-TW" do
    sha256 "a3031a50e3a68cb441928dbad9d597b42145aa598ca2c5e317aa56d777d61a54"
    "zh-TW"
  end
  language "zh" do
    sha256 "2787582f436d61c8f436319df70a8f8e1fe0b05d4e9a9542eaf45f1e8872ece4"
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
