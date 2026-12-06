cask "firefox@developer-edition" do
  version "162.0b5"

  language "ca" do
    sha256 "8d250a7402034a4db0bee7f694e7bfcc64ab0f398dc34ab0fc17b17a6cbe3010"
    "ca"
  end
  language "cs" do
    sha256 "866a4a09a1ada568a99b5a06645a2abc8c3826f7602ad0ddc879ee59ef6e659b"
    "cs"
  end
  language "de" do
    sha256 "3af20c665ec5aa3bb236a44b4f406a5b0f5370179ffce88d30c4ecf463adad07"
    "de"
  end
  language "en-CA" do
    sha256 "0624778295fe161b66ad2f44d585803205980232c73b8ff0061c012f74df252a"
    "en-CA"
  end
  language "en-GB" do
    sha256 "709bf39c5d84c74c4ead74d7a68b0eb59abcd9cf1aaefaa6b142c3f30f627a80"
    "en-GB"
  end
  language "en", default: true do
    sha256 "8744a0881e28ba5c8601e2c976330fab092c9ec8add7469c2aea46fd27c1812f"
    "en-US"
  end
  language "es" do
    sha256 "030464ae69c6777693e161688324583df36d471affa1583f76a8aa148dd56b5f"
    "es-ES"
  end
  language "fr" do
    sha256 "d2f520463419e0b8c0f9e508d9ee3c72befbcb30dfe001e9a7dc797ba5431dc8"
    "fr"
  end
  language "it" do
    sha256 "03ad6e318006879f96da307c7e7ed1795281c284f8c3b84495e19b3c373ef78f"
    "it"
  end
  language "ja" do
    sha256 "09e0b9b1031ca1d6959d0188a5924a7ea696baca752347b0bb0a147b70cb0105"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "03b05ac91f08dccb9f1897e97fb8bb0c7a35236dbd20f06a6a862c961a672fd1"
    "ko"
  end
  language "nl" do
    sha256 "2ca713bdcd4295d3e547020fd69d9e390e25b9914f8086fce7490325a8d4d154"
    "nl"
  end
  language "pt-BR" do
    sha256 "8e82140e8558c2341421ee2f936cbb0d8cc43d29952e965d23a734a402ac28e8"
    "pt-BR"
  end
  language "ru" do
    sha256 "f57e39675edb7840403f6580b8214b621734aadc3c96e2a8523405d7057a6ca6"
    "ru"
  end
  language "uk" do
    sha256 "3b11ceaf075039ba31847f07987f040047db7619605ce9cacf275fd64352e590"
    "uk"
  end
  language "zh-TW" do
    sha256 "17d0d0d2936e52541655ca5b2abe0263f7b9307079756fd8733816bb71133278"
    "zh-TW"
  end
  language "zh" do
    sha256 "b4dee2bdb548e64f09ac90a8eddb2ba14b30ef3f3751cbc31d09706cc1128ccf"
    "zh-CN"
  end

  url "https://download-installer.cdn.mozilla.net/pub/devedition/releases/#{version}/mac/#{language}/Firefox%20#{version}.dmg"
  name "Mozilla Firefox Developer Edition"
  desc "Web browser"
  homepage "https://www.mozilla.org/firefox/developer/"

  livecheck do
    url "https://product-details.mozilla.org/1.0/firefox_versions.json"
    strategy :json do |json|
      json["FIREFOX_DEVEDITION"]
    end
  end

  auto_updates true
  depends_on :macos

  app "Firefox Developer Edition.app"

  zap trash: [
        "/Library/Logs/DiagnosticReports/firefox_*",
        "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/org.mozilla.firefox.sfl*",
        "~/Library/Application Support/CrashReporter/firefox_*",
        "~/Library/Application Support/Firefox",
        "~/Library/Caches/Firefox",
        "~/Library/Caches/Mozilla/updates/Applications/Firefox",
        "~/Library/Caches/org.mozilla.firefox",
        "~/Library/Preferences/org.mozilla.firefox.plist",
        "~/Library/Preferences/org.mozilla.firefoxdeveloperedition.plist",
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
