cask "omniwm" do
  on_tahoe :or_older do
    version "0.9.7"
    sha256 "133cce1246ba6253ff3698140a23fd1efb7db480361724136fc9328e1dde7808"

    url "https://github.com/OmniNull/OmniWM/releases/download/v#{version}/OmniWM-v#{version}.zip"

    livecheck do
      skip "Legacy version"
    end
  end
  on_golden_gate :or_newer do
    version "0.9.8"
    sha256 "87418981b7285b1a4f1638fbfe70d7de8fd1017aa8d365ed995ac6cb96b7cf59"

    url "https://github.com/OmniNull/OmniWM/releases/download/v#{version}/OmniWM-v#{version}-macos.zip"

    livecheck do
      url :url
      strategy :github_latest
    end
  end

  name "OmniWM"
  desc "Tiling window manager"
  homepage "https://omniwm.app/"

  auto_updates true
  conflicts_with cask: "omniwm@canary"
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "OmniWM.app"
  binary "#{appdir}/OmniWM.app/Contents/MacOS/omniwmctl"
  generate_completions_from_executable "#{appdir}/OmniWM.app/Contents/MacOS/omniwmctl", "completion"

  uninstall quit: "com.barut.OmniWM"

  zap trash: [
    "~/.config/omniwm",
    "~/.local/state/omniwm",
    "~/Library/Application Support/com.barut.OmniWM",
    "~/Library/Application Support/CrashReporter/OmniWM_*.plist",
    "~/Library/Caches/com.barut.OmniWM",
    "~/Library/HTTPStorages/com.barut.OmniWM",
    "~/Library/Logs/DiagnosticReports/OmniWM-*.ips",
    "~/Library/Preferences/com.barut.OmniWM.plist",
  ]
end
