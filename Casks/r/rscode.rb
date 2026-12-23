cask "rscode" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"
  url_end = on_system_conditional macos: "zip", linux: "AppImage"

  version "1.151.0.5"
  sha256 arm:          "5ca6c4f791cfd3e8e1f9e1ed0463c2b95e01f5b8c295b16280d05745202a75eb",
         intel:        "06f7ac94354d9c9070d7cc38bb0c19061d248490dcc3b262872419978c752606",
         arm64_linux:  "4fc67973a6114f077f1b3cf32b1cb12c54f14965f2b9a708c83f08d06e6897e4",
         x86_64_linux: "46352b7d64ce76f51aa440b63f0939beaa261c13e494bba3c72a0ec94e3a9cdc"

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
      "~/Library/Application Support/CrashReporter/rscode_*.plist",
      "~/Library/Caches/com.rokartur.rscode",
      "~/Library/Caches/com.rokartur.rscode.ShipIt",
      "~/Library/HTTPStorages/com.rokartur.rscode",
      "~/Library/Logs/DiagnosticReports/rscode-*.ips",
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
