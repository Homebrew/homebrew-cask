cask "flectar-mail" do
  arch arm: "arm64", intel: "x64"
  os macos: "macos", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.1.0-beta.2"
  sha256 arm:          "ca80791a798d38ac5fdbd873afa88eb45fb40ba91da8f4c6416cbdf583d4d110",
         intel:        "933c10991488ff29b4abba883541d7f115c1099c66cd8e39ff95cf52ef11cd21",
         arm64_linux:  "4453dc1d0d8dac92680b434ca1f4d032cd14886526a621513a7d169a40d8cbc1",
         x86_64_linux: "e1ab83252aafc7e35f6fe1ecfc611e2b825dd95a040dd630b4c30a94edaa1d63"

  on_macos do
    depends_on macos: :sonoma

    app "Flectar Mail.app"

    uninstall quit: "com.flectar.mail"

    zap trash: [
      "~/Library/Application Support/flectar-mail",
      "~/Library/Caches/flectar-mail",
      "~/Library/Preferences/com.flectar.mail.plist",
      "~/Library/Saved Application State/com.flectar.mail.savedState",
    ]
  end
  on_linux do
    app_image "flectar-mail-#{version}-linux-#{arch}.AppImage", target: "Flectar Mail.AppImage"

    zap trash: [
      "~/.cache/flectar-mail",
      "~/.config/autostart/com.flectar.mail.desktop",
      "~/.local/share/flectar-mail",
      "~/.local/share/icons/hicolor/512x512/apps/com.flectar.mail.png",
      "~/.local/share/icons/hicolor/scalable/apps/com.flectar.mail.svg",
    ]
  end

  url "https://github.com/flectar/mail/releases/download/v#{version}/flectar-mail-#{version}-#{os}-#{arch}.#{url_end}"
  name "Flectar Mail"
  desc "Email client"
  homepage "https://flectar.com/mail/"

  # Upstream can push a tag hours before publishing the release, so we use the
  # `GithubLatest` strategy. The regex has to match unstable versions until a
  # stable version is available and should only match stable versions after that.
  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-(?:alpha|beta|rc)\.\d+)?)$/i)
    strategy :github_latest
  end
end
