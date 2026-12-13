cask "mujoco" do
  version "4.1.0"
  sha256 "d32ee72dbb63a9a3e40947fabe89d8f16f19c8709c8a7e18ad43797b0ce4e699"

  url "https://github.com/google-deepmind/mujoco/releases/download/#{version}/mujoco-#{version}-macos-universal2.dmg"
  name "MuJoCo"
  desc "General purpose physics engine"
  homepage "https://mujoco.org/"

  depends_on :macos

  app "MuJoCo.app"
  app "MuJoCoStudio.app"

  zap trash: [
    "~/.mujoco.ini",
    "~/Library/Caches/org.mujoco.mujoco",
    "~/Library/Preferences/org.mujoco.mujoco.plist",
    "~/Library/Saved Application State/org.mujoco.mujoco.savedState",
  ]
end
