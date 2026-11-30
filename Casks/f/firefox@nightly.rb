cask "firefox@nightly" do
  version "163.0a1,2026-11-30-09-51-55"

  language "ca" do
    sha256 "b06367e4cddfcd3e61d69b17d6ee6e4f62f8d2a9565d09b7e9a4b282c48f76e2"
    "ca"
  end
  language "cs" do
    sha256 "f461574a3a3f4cfa1013f4dd00b8bc667e5f752041466d57026d079b3a8ee83c"
    "cs"
  end
  language "de" do
    sha256 "2cb9ba57b6de1f48e2a1b182deee3113d48f73e3adb58d69e1fe491963142d2c"
    "de"
  end
  language "en-CA" do
    sha256 "bb51ede6e7421fe596128cba54633621132783c7b345a503eb981bd44f81fd7e"
    "en-CA"
  end
  language "en-GB" do
    sha256 "3f7f9af9c76afdf8bdd7bcf9b34cf7602f235a47809f20603cf067ee45ff8e69"
    "en-GB"
  end
  language "en", default: true do
    sha256 "7a407a1cdbaaab63de9b8e1158853f0ce7849313ce5c8a2ba32fcaf941c3b9f7"
    "en-US"
  end
  language "es" do
    sha256 "4d5fe7a5c4c2935bb0254d250021ebd45ec5aea4739c354e4c8d62a946402e80"
    "es-ES"
  end
  language "fr" do
    sha256 "ba493e4e92482a3f903916067cfb7055fc6b3822f5b03e941b19175ab26e2e48"
    "fr"
  end
  language "it" do
    sha256 "1f1302a578b8a3d12377cbea1ab035ff1f117600b95e5cbc6c223d14bd71c109"
    "it"
  end
  language "ja" do
    sha256 "ccab125659318635beb222786f0c8e8ec4be43b23660241b1da3241d4f1a4966"
    "ja-JP-mac"
  end
  language "ko" do
    sha256 "17b54d27c04046f9bacaec2a1217d4921064f28bf27fc8404150175943ea9c7c"
    "ko"
  end
  language "nl" do
    sha256 "b70290543c6e3b89cfdb96f29576985750a90af44dc7adbe345c03a9872df5e7"
    "nl"
  end
  language "pt-BR" do
    sha256 "913de5f97d7f79640b0430f56c1f21bdcb6ccf2abdd3feb47dfaa2235f18fecc"
    "pt-BR"
  end
  language "ru" do
    sha256 "f28277bdc14589cae23d6fcdb520cc8cb71977cd67b80ffa29ab4269b5971f84"
    "ru"
  end
  language "uk" do
    sha256 "8fd327be2df01d0a274e78afefe137e42f6c1f933ff561ad75568e939be2f521"
    "uk"
  end
  language "zh-TW" do
    sha256 "bad629e0a75b9f8e09b7377f7a7411006ab0cecd1348967722bc3a77cd424528"
    "zh-TW"
  end
  language "zh" do
    sha256 "39c4e419a6076f12a2be3152683ec61e1e679df398588f8c0f599117feb5f718"
    "zh-CN"
  end

  year = version.csv.second.split("-").first
  month = version.csv.second.split("-").second
  locale_suffix = "-l10n" if language != "en-US"
  url "https://ftp.mozilla.org/pub/firefox/nightly/#{year}/#{month}/#{version.csv.second}-mozilla-central#{locale_suffix}/firefox-#{version.csv.first}.#{language}.mac.dmg"
  name "Mozilla Firefox Nightly"
  desc "Web browser"
  homepage "https://www.mozilla.org/firefox/channel/desktop/#nightly"

  livecheck do
    url "https://product-details.mozilla.org/1.0/firefox_versions.json"
    regex(%r{/(\d+(?:[._-]\d+)+)[^/]*/firefox}i)
    strategy :json do |json, regex|
      version = json["FIREFOX_NIGHTLY"]
      next if version.blank?

      content = Homebrew::Livecheck::Strategy.page_content("https://ftp.mozilla.org/pub/firefox/nightly/latest-mozilla-central/firefox-#{version}.en-US.mac.buildhub.json")
      next if content[:content].blank?

      build_json = Homebrew::Livecheck::Strategy::Json.parse_json(content[:content])
      build = build_json.dig("download", "url")&.[](regex, 1)
      next if build.blank?

      "#{version},#{build}"
    end
  end

  auto_updates true
  depends_on :macos

  app "Firefox Nightly.app"

  zap trash: [
        "/Library/Logs/DiagnosticReports/firefox_*",
        "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/org.mozilla.firefox.sfl*",
        "~/Library/Application Support/CrashReporter/firefox_*",
        "~/Library/Application Support/Firefox",
        "~/Library/Caches/Firefox",
        "~/Library/Caches/Mozilla/updates/Applications/Firefox",
        "~/Library/Caches/org.mozilla.firefox",
        "~/Library/Preferences/org.mozilla.firefox.plist",
        "~/Library/Preferences/org.mozilla.nightly.plist",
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
