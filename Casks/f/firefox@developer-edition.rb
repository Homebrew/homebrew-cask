cask "firefox@developer-edition" do
  version "162.0b4"

  language "ca" do
    sha256 "4325d825a5c7fdd61a4eeaccec466979d79213444014e68721f303cfb4881b5d"
    "ca"
  end
  language "cs" do
    sha256 "8b32f99191e8a9535ce2be1cc8030c22ddeeb9cdcb36ff7ad7b024eab0ac3569"
    "cs"
  end
  language "de" do
    sha256 "e86dc79094163e5e0c5575351833d18274405ba91468d434377d951e1eecf41d"
    "de"
  end
  language "en-CA" do
    sha256 "3d9ef23c1921ef35adb29e82a5f8e00d581fc4459bdb2f90a7c0075d89e46e72"
    "en-CA"
  end
  language "en-GB" do
    sha256 "f7d6451ab9cfa835c0a364a76f00cc99e3fe4faf3eab403b3ea2fc68b48d9ad0"
    "en-GB"
  end
  language "en", default: true do
    sha256 "1cb966575ca9b8f6f30f9bea146447abbd01809aa7cc0794999839f08b687a63"
    "en-US"
  end
  language "es" do
    sha256 "0e9c860671de93048fd80725772c905b167b9ff50af326c0b34c32b8f7bffafb"
    "es-ES"
  end
  language "fr" do
    sha256 "019426a437a914f12b58ce63d4bb681480ce2089d2fce98f7bd850a04ccf9727"
    "fr"
  end
  language "it" do
    sha256 "24ecb9e701bafa526d8c2db3401e80fc4a59b7d9f071b1e6d188eea1899a8667"
    "it"
  end
  language "ja" do
    sha256 "2ba18cbb60de6cc77ba78c4ec12ef322a6d16f476bd568b0835e2485ff6d5366"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "659023a97dcfb66e0d93a1b684a1cd767f53b1b2f107250a24361669af364bdd"
    "ko"
  end
  language "nl" do
    sha256 "461855d817f0bfbf4b015727a57d4b46da97f13d19b44246700e2a0b71237a39"
    "nl"
  end
  language "pt-BR" do
    sha256 "90a740aab835f84f1dda16557ff8a3908cb064cf2a07e3308025a96651566b02"
    "pt-BR"
  end
  language "ru" do
    sha256 "72e548d5204116b265ab67d140cf9d30fbc0a0ff7beafaf49c7294c078853fad"
    "ru"
  end
  language "uk" do
    sha256 "9434582790d41fd58a88a3fe7b4f38f858572a8e8ffe045739514c67662265d4"
    "uk"
  end
  language "zh-TW" do
    sha256 "c81dc0777052d04b81bfc5643c0b507cde460012f173790076f15150917484f1"
    "zh-TW"
  end
  language "zh" do
    sha256 "af727d0580c673ff6e782b845ce555ee8651adfef64eac260cecfb7fca6d03c6"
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
