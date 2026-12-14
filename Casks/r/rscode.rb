cask "rscode" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"
  url_end = on_system_conditional macos: "zip", linux: "AppImage"

  version "1.150.0.1"
  sha256 arm:          "8239391aaea77ecfb0cc253ccd0550dd01cda748597ade7a27f38e7aa01b618b",
         intel:        "eceeba357f7f34ddf828f5c38d2ac2ac8d5cb8c2e6382920e20c2a601f7e74f7",
         arm64_linux:  "17194563b0ae7770c412b94c3a40bca36e44aa864e52024cd39fd31e2e86fc53",
         x86_64_linux: "9f6dc978ca5bf0cee0c26704b8271eb66a671e3131883e6c631914e699bfebf7"

  on_macos do
    auto_updates true
    depends_on macos: :ventura

    app "RSCode.app"
    binary "#{appdir}/RSCode.app/Contents/Resources/app/bin/code", target: "rscode"

    uninstall quit: "com.rokartur.rscode"

    zap trash: [
      "/Library/Logs/DiagnosticReports/rscode_*.cpu_resource.diag",
      "~/.rscode",
      "~/.vscode-gpui-shared",
      "~/Library/Caches/com.rokartur.rscode",
      "~/Library/Caches/com.rokartur.rscode.ShipIt",
      "~/Library/HTTPStorages/com.rokartur.rscode",
      "~/Library/Preferences/com.rokartur.rscode.plist",
      "~/Library/Saved Application State/com.rokartur.rscode.savedState",
      "~/Library/WebKit/com.rokartur.rscode",
    ]
  end
  on_linux do
    app_image "RSCode-#{version}-linux-#{arch}.AppImage", target: "RSCode.AppImage"

    zap trash: [
      "~/.cache/rscode",
      "~/.rscode",
      "~/.vscode-gpui-shared",
    ]
  end

  url "https://github.com/rokartur/rscode/releases/download/v#{version}/RSCode-#{version}-#{os}-#{arch}.#{url_end}"
  name "RSCode"
  desc "Code editor"
  homepage "https://rscode.app/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end
end
