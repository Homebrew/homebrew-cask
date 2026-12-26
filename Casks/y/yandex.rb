cask "yandex" do
  arch arm: "Arm64"

  on_arm do
    version "26.12.1.2546,125582"
    sha256 "cf087ccc71ff78e9dc660c40fd35fd966b62c1a351ba9ddcc2f0da1df2be7479"
  end
  on_intel do
    version "26.12.1.2552,125601"
    sha256 "41117e392fe6e3d98a0c61cd78ee456aef4484bfc65cac864794ca3f820b1cb9"
  end

  url "https://download.cdn.yandex.net/browser/update/#{version.csv.first.dots_to_underscores}_#{version.csv.second}_m_s_r/yandex.dmg"
  name "Yandex.Browser"
  desc "Web browser"
  homepage "https://browser.yandex.ru/"

  livecheck do
    url "https://api.browser.yandex.ru/update-info/browser/yandex/mac-yandex.xml?manual=yes&version=0"
    regex(%r{/update/v?(\d+(?:[._-]\d+)+)[._-](\d+)}i)
    strategy :xml do |xml, regex|
      url = xml.elements["//item/guid#{arch}"]&.text&.strip
      match = url.match(regex) if url
      next if match.blank?

      release_version = match[1].tr("_", ".")
      "#{release_version},#{match[2]}"
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "Yandex.app"

  uninstall quit: "ru.yandex.desktop.yandex-browser"

  zap trash: [
    "~/.yandex",
    "~/Library/Application Support/Yandex",
    "~/Library/Caches/Yandex",
    "~/Library/Preferences/ru.yandex.desktop.yandex-browser.plist",
    "~/Library/Saved Application State/ru.yandex.desktop.yandex-browser.savedState",
  ]
end
