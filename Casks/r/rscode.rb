cask "rscode" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"
  url_end = on_system_conditional macos: "zip", linux: "AppImage"

  version "1.151.0.1"
  sha256 arm:          "0798c3893e60a6874e09adb0feed65b506fa84f4466dbf55c7fba49f950821ce",
         intel:        "64fba5c36767774293fdf1f0b4579e57d7b9685f3785e92207ece3b90e045d55",
         arm64_linux:  "77f0723ab433b8832ca845f32d93dc8b60ec39bb8adaaccebb1098898c40e82e",
         x86_64_linux: "21db6eeb6ba4e53de9f29aeafaea064af703c88e80de489182d53aab4487df21"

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
