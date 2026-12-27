cask "terax" do
  arch arm: "aarch64", intel: on_system_conditional(macos: "x64", linux: "amd64")
  os macos: "dmg", linux: "AppImage"

  version "1.0.1"
  sha256 arm:          "632f4d735e389c96ca443d57ae3b67bc20c31c8e611c16d1bbb415d2d724c326",
         intel:        "204bbed9d3902ba79ae5d534481f68eb80ce22123c6534bed13f9c2bf624a4b9",
         x86_64_linux: "d728b46d1fe6c6555a0a66f4a90ad976486f93770107b74bc280f771eb99243e"

  on_macos do
    depends_on macos: :ventura

    app "Terax.app"

    zap trash: [
      "~/Library/Application Support/app.crynta.terax",
      "~/Library/Application Support/Terax",
      "~/Library/Caches/app.crynta.terax",
      "~/Library/Caches/terax",
      "~/Library/Logs/app.crynta.terax",
      "~/Library/Preferences/app.crynta.terax.plist",
      "~/Library/WebKit/app.crynta.terax",
    ]
  end
  on_linux do
    depends_on arch: :x86_64

    app_image "Terax_#{version}_#{arch}.AppImage", target: "Terax.AppImage"

    zap trash: [
      "~/.cache/terax",
      "~/.local/share/app.crynta.terax",
    ]
  end

  url "https://github.com/crynta/terax-ai/releases/download/v#{version}/Terax_#{version}_#{arch}.#{os}"
  name "Terax"
  desc "Terminal-first AI-native developer workspace"
  homepage "https://terax.app/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  auto_updates true
end
