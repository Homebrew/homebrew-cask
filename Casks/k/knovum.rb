cask "knovum" do
  arch arm: "aarch64", intel: "x64"

  version "0.4.1"
  sha256 arm:   "af8a541178feb8d46b724499fb05e490ac7700b4ca54bbc79acd9058123a4bca",
         intel: "9cc197e249983b5da8104b350761b7008d7f1a1410eacb4089334faca29921df"

  url "https://github.com/madebyzan/knovum/releases/download/v#{version}/Knovum_#{version}_#{arch}.dmg"
  name "Knovum"
  desc "Local-first AI knowledge workspace that connects notes, documents and recordings"
  homepage "https://github.com/madebyzan/knovum"

  livecheck do
    url "https://github.com/madebyzan/knovum/releases/latest"
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Knovum.app"

  zap trash: [
    "~/Library/Caches/com.zand.knovum",
    "~/Library/HTTPStorages/com.zand.knovum",
    "~/Library/Preferences/com.zand.knovum.plist",
    "~/Library/Saved Application State/com.zand.knovum.savedState",
  ]
end
