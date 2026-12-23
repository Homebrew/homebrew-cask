cask "nvidia-geforce-now" do
  version "2.0.91.121"
  sha256 :no_check

  url "https://download.nvidia.com/gfnpc/GeForceNOW-release.dmg"
  name "NVIDIA GeForce NOW"
  desc "Cloud gaming platform"
  homepage "https://www.nvidia.com/en-us/geforce-now/download/"

  # The feed returns an empty array for the current version or without a
  # `deviceId`, so we query a truncated version with a placeholder ID.
  livecheck do
    url "https://ota.nvidia.com/release/available?product=GFN-mac&channel=OFFICIAL&version=#{version.major_minor_patch}&deviceId=0"
    strategy :json do |json|
      json.map { |release| release["version"] }
    end
  end

  auto_updates true
  depends_on :macos

  app "GeForceNOW.app"

  uninstall quit:   "com.nvidia.gfnpc.mall",
            signal: ["QUIT", "com.nvidia.nvcontainer"]

  zap trash: [
        "~/Library/Application Support/CrashReporter/GeForceNOWContainer_*.plist",
        "~/Library/Application Support/NVIDIA Corporation/MessageBus_GFN_session*.conf",
        "~/Library/Application Support/NVIDIA/GeForceNOW",
        "~/Library/Caches/com.apple.nsurlsessiond/Downloads/com.nvidia.gfnpc.mall",
        "~/Library/Caches/com.nvidia.nvcontainer",
        "~/Library/Caches/NVIDIA/GeForceNOW",
        "~/Library/HTTPStorages/com.nvidia.gfnpc.mall",
        "~/Library/Logs/DiagnosticReports/GeForceNOWContainer*.crash",
        "~/Library/Preferences/com.nvidia.gfnpc.mall.helper.plist",
        "~/Library/Preferences/com.nvidia.gfnpc.mall.helper.renderer.plist",
        "~/Library/Preferences/com.nvidia.nvcontainer.plist",
        "~/Library/Saved Application State/com.nvidia.gfnpc.mall.savedState",
      ],
      rmdir: [
        "~/Library/Application Support/NVIDIA",
        "~/Library/Caches/NVIDIA",
        "~/Movies/NVIDIA",
      ]
end
