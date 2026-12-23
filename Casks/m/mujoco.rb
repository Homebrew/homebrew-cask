cask "mujoco" do
  arch arm: "arm64", intel: "universal2"

  on_arm do
    version "4.2.0"
    sha256 "88957351b58ed052e06d1c905083f745796ea2b61119800ff3b32c311047f5bf"
  end
  on_intel do
    version "4.1.0"
    sha256 "d32ee72dbb63a9a3e40947fabe89d8f16f19c8709c8a7e18ad43797b0ce4e699"

    livecheck do
      skip "Legacy version"
    end
  end

  url "https://github.com/google-deepmind/mujoco/releases/download/#{version}/mujoco-#{version}-macos-#{arch}.dmg"
  name "MuJoCo"
  desc "General purpose physics engine"
  homepage "https://mujoco.org/"

  depends_on :macos

  app "MuJoCo.app"
  app "MuJoCoStudio.app"

  zap trash: [
    "~/.mujoco.ini",
    "~/Library/Application Support/CrashReporter/mujoco_studio_*.plist",
    "~/Library/Caches/org.mujoco.mujoco",
    "~/Library/Logs/DiagnosticReports/mujoco_studio-*.ips",
    "~/Library/Preferences/org.mujoco.mujoco.plist",
    "~/Library/Saved Application State/org.mujoco.mujoco.savedState",
  ]
end
