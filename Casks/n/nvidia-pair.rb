cask "nvidia-pair" do
  arch arm: "arm64", intel: "x64"

  version "1.1.1"
  sha256 arm:   "f8144bbf777c918e066967a4496d2a0871489d9b01a2a2749e80e80c7e45a6bf",
         intel: "8c095b4d6f1388a9fc5abde38308a15eb3f3a899ac0fcf68392c719570491925"

  url "https://github.com/NVIDIA/Personal-AI-Router/releases/download/v#{version}/NVPAIR-Setup-#{version}-#{arch}.dmg"
  name "NVIDIA Personal AI Router"
  name "PAIR"
  desc "Local inference router for a group of compatible computers"
  homepage "https://github.com/NVIDIA/Personal-AI-Router"

  depends_on macos: :ventura

  app "NVIDIA PAIR.app"

  uninstall quit: "com.nvidia.nvpair"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.nvidia.nvpair.sfl*",
    "~/Library/Application Support/Nvidia Corporation/Personal AI Router",
    "~/Library/Logs/Personal AI Router",
    "~/Library/Preferences/com.nvidia.nvpair.plist",
    "~/Library/Saved Application State/com.nvidia.nvpair.savedState",
  ]
end
