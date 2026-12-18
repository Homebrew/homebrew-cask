cask "nvidia-pair" do
  arch arm: "arm64", intel: "x64"

  version "1.2.0"
  sha256 arm:   "25d879ab579a3acd7cd34cbd6e63b567a5f3a4710c9ea0eaedb695cb5a759b61",
         intel: "9d0f7753a531708cdd7dbe3ef6a544477344a384c03d479ab23ba1ff7dea9423"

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
