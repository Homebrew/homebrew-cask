cask "rscode" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"
  url_end = on_system_conditional macos: "zip", linux: "AppImage"

  version "1.151.0.6"
  sha256 arm:          "c4923648e276e00bcb4942754e9f2ee3308082ee6b73511ddc4e9058403d2c67",
         intel:        "939f0a12ae4e817a4404c46ac4861558f975b6bf528dd33232390074537e1fde",
         arm64_linux:  "186d408031018d24cc9bffbe0eac50a80c3d13506060dfa2967acd831aa7d400",
         x86_64_linux: "ebbd1751190905ffeedc9ebd03e3d43e48334c10611b4db7fcbadbc52ed2b373"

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
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.rokartur.rscode.sfl*",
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
