cask "yaak@beta" do
  arch arm: "aarch64", intel: on_system_conditional(macos: "x64", linux: "amd64")
  os macos: "Yaak", linux: "yaak"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "2026.10.0-beta.4"
  sha256 arm:          "0d968dc59e7b74e52de1a6b38e573467c619e534c54f74d4980e7bcac6c40002",
         intel:        "b91c7459bf3e75f073a162db704e1ce174c59372b1e001786859abe96f4737a7",
         arm64_linux:  "18c2f8b4c64097fb655dcace52e142509d238a3599919af24b55fea4ae2558d1",
         x86_64_linux: "5cf59e728fab4ee07de947bf8671bd45ccba5e49cd26603fcb720db9aa07ac42"

  on_macos do
    auto_updates true
    depends_on macos: :ventura

    app "Yaak.app"

    zap trash: [
      "~/Library/Application Support/app.yaak.desktop",
      "~/Library/Caches/app.yaak.desktop",
      "~/Library/Logs/app.yaak.desktop",
      "~/Library/Saved Application State/app.yaak.desktop.savedState",
      "~/Library/Webkit/app.yaak.desktop",
    ]
  end
  on_linux do
    app_image "yaak_#{version}_#{arch}.AppImage", target: "Yaak.AppImage"

    zap trash: [
      "~/.config/app.yaak.desktop",
      "~/.local/share/app.yaak.desktop",
    ]
  end

  url "https://github.com/mountain-loop/yaak/releases/download/v#{version}/#{os}_#{version}_#{arch}.#{url_end}"
  name "Yaak Beta"
  desc "REST, GraphQL and gRPC client"
  homepage "https://yaak.app/"

  livecheck do
    url "https://update.yaak.app/check/darwin/#{arch}/#{version}",
        header: "X-Update-Mode: beta"
    strategy :json do |json|
      json["version"]
    end
  end

  conflicts_with cask: "yaak"
end
