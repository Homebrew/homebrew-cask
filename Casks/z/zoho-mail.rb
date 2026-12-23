cask "zoho-mail" do
  livecheck_arch = on_arch_conditional arm: "arm64", intel: "x64"
  os macos: "mac", linux: "linux"
  livecheck_ext = on_system_conditional macos: "dmg", linux: "AppImage"

  version "1.10.7"
  sha256 arm:          "cc1299e345144497b7d4ca0376067bab41300ef14a7ad9bf668b8e135c448087",
         intel:        "b93b248fedb276e255251bd51398440cff2c4fd680afa2f2dbc1dd885c7c38af",
         x86_64_linux: "ecf8edff7f3025e85be2d43281958a4d04dcaf711a0b6ea2e89d26cfff52e17c"

  on_macos do
    arch arm: "arm64-"

    url "https://downloads.zohocdn.com/zmail-desktop/mac/zoho-mail-desktop-lite-installer-#{arch}v#{version}.dmg"

    disable! date: "2026-09-01", because: :fails_gatekeeper_check

    depends_on macos: :monterey

    app "Zoho Mail - Desktop.app"

    uninstall quit: "com.zoho.mail.desktop"

    zap trash: [
      "~/Library/Application Support/Zoho Mail - Desktop",
      "~/Library/Logs/Zoho Mail - Desktop",
      "~/Library/Preferences/com.zoho.mail.desktop.plist",
      "~/Library/Saved Application State/com.zoho.mail.desktop.savedState",
    ]
  end
  on_linux do
    url "https://downloads.zohocdn.com/zmail-desktop/linux/zoho-mail-desktop-lite-x64-v#{version}.AppImage"

    depends_on arch: :x86_64

    app_image "zoho-mail-desktop-lite-x64-v#{version}.AppImage", target: "Zoho Mail.AppImage"

    zap trash: [
      "~/.cache/zoho-mail-desktop-updater",
      "~/.config/Zoho Mail - Desktop",
    ]
  end

  name "Zoho Mail"
  desc "Email client"
  homepage "https://www.zoho.com/mail/desktop/"

  livecheck do
    url "https://downloads.zohocdn.com/zmail-desktop/artifacts.json"
    regex(/v?(\d+(?:\.\d+)+)\.#{livecheck_ext}$/i)
    strategy :json do |json, regex|
      json[os]&.values&.filter_map { |item| item[livecheck_arch]&.[](regex, 1) }
    end
  end
end
