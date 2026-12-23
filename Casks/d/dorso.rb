cask "dorso" do
  version "1.18.0"
  sha256 "aa8aa256f544f6729c56c5199522195db85017486dab3eaca3e48603301a0481"

  url "https://github.com/tldev/dorso/releases/download/v#{version}/Dorso-v#{version}.dmg"
  name "Dorso"
  desc "Posture monitoring app"
  homepage "https://github.com/tldev/dorso"

  auto_updates true
  depends_on macos: :ventura

  app "Dorso.app"

  zap trash: [
    "~/Library/Application Support/Dorso",
    "~/Library/Preferences/com.thelazydeveloper.posturr.plist",
  ]
end
