cask "thunderbird@beta" do
  version "163.0b4"

  language "cs" do
    sha256 "6309edac9cdd93d35897522ec5111bca7dd001248b19b0bbf12a4aad3bab151e"
    "cs"
  end
  language "de" do
    sha256 "d76ae08eace689b765bb88d5c286d1493d77d6a4f03805887a17af140cf04db9"
    "de"
  end
  language "en-GB" do
    sha256 "63db79f56857c1adf3685e4f41076df60a5951166b361389304019e98bd0aeee"
    "en-GB"
  end
  language "en", default: true do
    sha256 "b04cf3393f762eaec91c96248f947f4cc81b4b82c1cce0ac3c48a4a25f563cc1"
    "en-US"
  end
  language "fr" do
    sha256 "bf96aa068b1495797bbb1727ccce93ff070edee8e0d0d2ef5f9df3baf59532be"
    "fr"
  end
  language "gl" do
    sha256 "64f505845c12be30162609555190715c7b05aedfb7212a0a7392893583921695"
    "gl"
  end
  language "it" do
    sha256 "5f13de1709c03e3f50c2afee65df08605792cd41e23b693c7f375d588dd18b42"
    "it"
  end
  language "ja" do
    sha256 "aaff0eae816281da2b98274ac39aec2bf77b6d2c908c116aa533c9c3d0fae672"
    "ja-JP-mac"
  end
  language "nl" do
    sha256 "f503c874601256ef014e4e6a06c0a300f245366d3d62780f412bc541da22fa2f"
    "nl"
  end
  language "pl" do
    sha256 "77bd4994868a789c679f75fcd38f100898f259db1d1a5ce3440afbaf0e65e1e9"
    "pl"
  end
  language "pt" do
    sha256 "84271ac9b3be9c8b260c7e519645e718a3dc3d4259ee5b912caa057e5982096b"
    "pt-PT"
  end
  language "pt-BR" do
    sha256 "29759db6b94531431b893da3de3983f46ba2ac6934fa687cc725ccae23a711db"
    "pt-BR"
  end
  language "ru" do
    sha256 "63102cfae64acbbbc437cced4fcc31011eb8cf217c192ff968f7cf96a36c62e9"
    "ru"
  end
  language "uk" do
    sha256 "7279b459ea85df718e7edcaf7291c9667b729835d217bc811d108e6e2e7c48ed"
    "uk"
  end
  language "zh-TW" do
    sha256 "84e4efa5a7ab5fe4f5a5fcdfec08ca3f85c85056cd86adcff88b8780a9373c75"
    "zh-TW"
  end
  language "zh" do
    sha256 "b13ea497b4f75489e4e1ac4052da116bca37f514709627d02297228d6e00887e"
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
