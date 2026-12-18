cask "rscode" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"
  url_end = on_system_conditional macos: "zip", linux: "AppImage"

  version "1.151.0.4"
  sha256 arm:          "7f093ca55309f7a580dd183bdca15a8efb918dfe1631d8b0366bcb8299950ea3",
         intel:        "1d4932d29a0447a3098ff0a167890a2b1a761efb52d25ed26ddfa813cc4ac629",
         arm64_linux:  "622eecc76f1b11bbd83ee5e84290fd26fba16278209bc82ca86780e7efb930d1",
         x86_64_linux: "c298cf81906f7c4c907bb4aedf2968ce4a36f87d8739385dc934b36fa6204912"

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
