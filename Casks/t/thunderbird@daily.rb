cask "thunderbird@daily" do
  version "164.0a1,2026-12-04-08-54-30"

  language "cs" do
    sha256 "e1cdc3490cb9030b2219cb565706f3bf1e9913dcc806e042937c97cc8df2baa7"
    "cs"
  end
  language "de" do
    sha256 "2668dd9ce0a7a48894e6cd3e6e10d0957072bcc671a471787082f70b96dd3eaf"
    "de"
  end
  language "en-GB" do
    sha256 "5fbb8ee2cd3d89a7f0926ab8c90693fb84a5991c0dc8a1f0bd4872faca580eff"
    "en-GB"
  end
  language "en", default: true do
    sha256 "44822d660ae48120b99f32b6fc0136e1804717432fc853e94b6a568e3a2a9ce4"
    "en-US"
  end
  language "fr" do
    sha256 "8f197426a0d2d72e534a2732fbcf326f44a260f19a8444f09d4556c5cb9c2665"
    "fr"
  end
  language "gl" do
    sha256 "be7d14a185b5117dc80d03fe67cc8424996c8fa47343b7719266a897f44ba55b"
    "gl"
  end
  language "it" do
    sha256 "e50532ddb0a3bbb83859b60cdc12fe8e63b47325e78cb6ef20d635c3a4e399e6"
    "it"
  end
  language "ja" do
    sha256 "1920e24d7384083686b3e7bff14fe570d2de10ed8853f0c83414d292f46ef24a"
    "ja-JP-mac"
  end
  language "nl" do
    sha256 "8d37413cf277d1886b5f5f3a2b0366c19fc45a420802badccb257651109cec58"
    "nl"
  end
  language "pl" do
    sha256 "73f3e28c8b068f2d5e5ac50b8cf3661ecdb12fac41135deabdf6698a207a2dc8"
    "pl"
  end
  language "pt" do
    sha256 "19b744e188d4a752da0c28ff8efb8310c0f559a36a0c1427f9719edb5314de02"
    "pt-PT"
  end
  language "pt-BR" do
    sha256 "b51bb47e71a2972a2fde779e2ca469047156f2b50afcea764a3fe6611dbcdac9"
    "pt-BR"
  end
  language "ru" do
    sha256 "f51ae2ed7de331dc4867d8d0f8a8f727a2b95c768dedb016e9bea931afe70f64"
    "ru"
  end
  language "uk" do
    sha256 "75382ed25d80539b5c61551e5065b8f5f16114eff95415de7b2cb62f04cd9f91"
    "uk"
  end
  language "zh-TW" do
    sha256 "d08eb7e1a7f0428d823608b5668242e1a552d21c56a3a4eccdbf72f1a3741e96"
    "zh-TW"
  end
  language "zh" do
    sha256 "20ff45826dbde91b84e1ad637d96abda9aacee7df6e1b28c29115bd0f1515f5f"
    "zh-CN"
  end

  year = version.csv.second.split("-").first
  month = version.csv.second.split("-").second
  locale_suffix = "-l10n" if language != "en-US"
  url "https://ftp.mozilla.org/pub/thunderbird/nightly/#{year}/#{month}/#{version.csv.second}-comm-central#{locale_suffix}/thunderbird-#{version.csv.first}.#{language}.mac.dmg"
  name "Mozilla Thunderbird Daily"
  desc "Customizable email client"
  homepage "https://www.thunderbird.net/#{language}/download/daily/"

  livecheck do
    url "https://product-details.mozilla.org/1.0/thunderbird_versions.json"
    regex(%r{/(\d+(?:[._-]\d+)+)[^/]*/thunderbird}i)
    strategy :json do |json, regex|
      version = json["LATEST_THUNDERBIRD_NIGHTLY_VERSION"]
      next if version.blank?

      content = Homebrew::Livecheck::Strategy.page_content("https://ftp.mozilla.org/pub/thunderbird/nightly/latest-comm-central/thunderbird-#{version}.en-US.mac.buildhub.json")
      next if content[:content].blank?

      build_json = Homebrew::Livecheck::Strategy::Json.parse_json(content[:content])
      build = build_json.dig("download", "url")&.[](regex, 1)
      next if build.blank?

      "#{version},#{build}"
    end
  end

  auto_updates true
  depends_on :macos

  app "Thunderbird Daily.app"

  uninstall quit: "org.mozilla.thunderbird-daily"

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
