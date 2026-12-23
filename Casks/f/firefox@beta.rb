cask "firefox@beta" do
  version "163.0b7"

  language "cs" do
    sha256 "c91e323a1cd29b8a72e9d679905fa74ce00ffdabde84c297735c0dc0ef32eeb7"
    "cs"
  end
  language "de" do
    sha256 "dafded9c625cf8f27ef1da06c4c2050b822d3b11590bea5c10383acbce2c17cc"
    "de"
  end
  language "en-CA" do
    sha256 "e8459514fb8b62b36e798494522c00134bd019db5416f4cf2d9e108a86a90204"
    "en-CA"
  end
  language "en-GB" do
    sha256 "f69fe17804e8d71e632776f0ff8c1df6b730c6f336aadf7d7402a7e22e1d1cd9"
    "en-GB"
  end
  language "en", default: true do
    sha256 "d9b1bfc68b79a3d8c19f93606fd6d830aaf5b7deab38cb9d649b2207406a8c95"
    "en-US"
  end
  language "es-AR" do
    sha256 "af1abca7c0c55ebef5353e933dedd41aeea5f3fece9f01b667d8cf3be1b7b0c3"
    "es-AR"
  end
  language "es-CL" do
    sha256 "9736b7ec76eb02aaddddeec50e948f9933abf9790ccf18448568a40ddda26738"
    "es-CL"
  end
  language "es-ES" do
    sha256 "ddb883029cfc21262bf75407c862ad1a256cab7fd50b68acd00d3f52e7c56492"
    "es-ES"
  end
  language "fi" do
    sha256 "c4806521d7c592f638dcfa9a1c06fc74e800b31989065bd62200bb7a58ad5e0b"
    "fi"
  end
  language "fr" do
    sha256 "df51340ecd90ba9b1f2db37744e65ac22e9442203e0a1c352584d1f05339be8d"
    "fr"
  end
  language "gl" do
    sha256 "771a4c20d54a5e9a9821372d6789311c6ce72af92fce262d97528413abef78e3"
    "gl"
  end
  language "in" do
    sha256 "62ba47950baad449ab347f306e25aa2e7b7b9d37fa9eb26ec1812874e58c7908"
    "hi-IN"
  end
  language "it" do
    sha256 "d4e01b133d0e105d2389b2b44f38ef54c5d2acc53d8c0473f6f092ca05a6845a"
    "it"
  end
  language "ja" do
    sha256 "6f8c5a147fba5a6e5fa4a54fa3db80afd69570450548dc8ca37455419710261c"
    "ja-JP-mac"
  end
  language "nl" do
    sha256 "e731b55fc15f9c5ba8edf06b4464accaf88eebd6a4ac1e6459e34a654690e458"
    "nl"
  end
  language "pl" do
    sha256 "4d97a51c22dcd4e7c7acd22aae08ae59f48df454b90199ee64a9d0b2b3c8d726"
    "pl"
  end
  language "pt-BR" do
    sha256 "1829e7c5b8ccce9592666a415907ec4360aa0983186f8ac77798fd9e1325381f"
    "pt-BR"
  end
  language "pt" do
    sha256 "8f1a322f99cd67ace1137d2e17b0d8b91afa8416448ea6e101bafeb966e86195"
    "pt-PT"
  end
  language "ru" do
    sha256 "027928a24edab60317041ed8414d3ce87ab0c99d3787e696a4e0316ffef88e01"
    "ru"
  end
  language "uk" do
    sha256 "c6cd93965f228c2331247a5737b9dc5a094d9eead82803ca150dfcf0f9bfffa0"
    "uk"
  end
  language "zh-TW" do
    sha256 "59d2a6d1deb5c8ed0276925f8ccb5c746e502bb3c33beedc772e669eac2c29b5"
    "zh-TW"
  end
  language "zh" do
    sha256 "ead292637f5dd96e5bca63e2894382e51a160a7b4e6d5fd987326129f10d1b29"
    "zh-CN"
  end

  url "https://download-installer.cdn.mozilla.net/pub/firefox/releases/#{version}/mac/#{language}/Firefox%20#{version}.dmg"
  name "Mozilla Firefox Beta"
  desc "Web browser"
  homepage "https://www.mozilla.org/firefox/channel/desktop/#beta"

  livecheck do
    url "https://product-details.mozilla.org/1.0/firefox_versions.json"
    strategy :json do |json|
      json["LATEST_FIREFOX_RELEASED_DEVEL_VERSION"]
    end
  end

  auto_updates true
  conflicts_with cask: [
    "firefox",
    "firefox@esr",
  ]
  depends_on :macos

  app "Firefox.app"

  zap trash: [
        "/Library/Logs/DiagnosticReports/firefox_*",
        "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/org.mozilla.firefox.sfl*",
        "~/Library/Application Support/CrashReporter/firefox_*",
        "~/Library/Application Support/Firefox",
        "~/Library/Caches/Firefox",
        "~/Library/Caches/Mozilla/updates/Applications/Firefox",
        "~/Library/Caches/org.mozilla.crashreporter",
        "~/Library/Caches/org.mozilla.firefox",
        "~/Library/Preferences/org.mozilla.crashreporter.plist",
        "~/Library/Preferences/org.mozilla.firefox.plist",
        "~/Library/Saved Application State/org.mozilla.firefox.savedState",
        "~/Library/WebKit/org.mozilla.firefox",
      ],
      rmdir: [
        "~/Library/Application Support/Mozilla", #  May also contain non-Firefox data
        "~/Library/Caches/Mozilla",
        "~/Library/Caches/Mozilla/updates",
        "~/Library/Caches/Mozilla/updates/Applications",
      ]
end
