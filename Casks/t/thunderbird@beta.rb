cask "thunderbird@beta" do
  version "163.0b2"

  language "cs" do
    sha256 "71bb01ddd6ffe76eb6747adc820988c0b5b0417335075227c9c61e6404dcb5ab"
    "cs"
  end
  language "de" do
    sha256 "0a59ca1e5f50f5c4e97e1e6ff4b41b98f22b4fcb7687986e24073ebdebb30727"
    "de"
  end
  language "en-GB" do
    sha256 "df84a415003bf4a257135c0a5439a376980a2d3a7d32a5ed1e9b26203db9dfc0"
    "en-GB"
  end
  language "en", default: true do
    sha256 "5472d8c657626d197df2b422eda66a6b25cf7c8cfe27b847f310aa14943df42e"
    "en-US"
  end
  language "fr" do
    sha256 "10b4d9b180a284ab6b5abba40c9e5f66551a1b774cc7cbd909a2ab0afcec5332"
    "fr"
  end
  language "gl" do
    sha256 "5985428331e5effbb9ee841c09c02f1778ed872a582a16741025c8ff01f494bf"
    "gl"
  end
  language "it" do
    sha256 "460ae287c55f7ff32b993dfa9b3a033ad04bcd6df8842f63d04d9af1c06bf232"
    "it"
  end
  language "ja" do
    sha256 "1cc55c0e243d0fa61b9427b56fe81cdfba09b9f82e3260dcbd95fcbb9c3412ad"
    "ja-JP-mac"
  end
  language "nl" do
    sha256 "60e2a80793598599a3a0a25da1b9a0701aecbef65590c093940903f220245b32"
    "nl"
  end
  language "pl" do
    sha256 "f596c25382db84e2751fa2655240cfef0fcd4b49fa3eb1a106dbe7bfa57de78e"
    "pl"
  end
  language "pt" do
    sha256 "506557f0e779d4313a1deced6d0d0c68c3e22c26e41ed0cc326f412a3c5fe382"
    "pt-PT"
  end
  language "pt-BR" do
    sha256 "6195120bbdf722a9bf2a42dea6b15c892264208ebf0666f038ac31579c45a5be"
    "pt-BR"
  end
  language "ru" do
    sha256 "83b6b7bc771e40ed282bd46167eb6962e8a3a4e421c70f4b04c1f038dc57c75f"
    "ru"
  end
  language "uk" do
    sha256 "6e76804e2156b941db86c011602db0fef586116936b0a9e0e8754ed6b58847b7"
    "uk"
  end
  language "zh-TW" do
    sha256 "70d4fef0533d8ae87c6f004a25c1ef6973f4f0b8a44e25a0141af0a01effff01"
    "zh-TW"
  end
  language "zh" do
    sha256 "092bed4ebdd23f087e0075232c7cec05d76a92a2910dafc2d730fd928c7e26f2"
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
