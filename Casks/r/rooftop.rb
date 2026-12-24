cask "rooftop" do
  arch arm: "arm64", intel: "x64"
  livecheck_arch = on_arch_conditional intel: "-x64"

  on_arm do
    version "3056.0.0"
    sha256 "bb86839592334c245c99926bffa5c4d06c8e9de65bf70586cf213df57b903074"
  end
  on_intel do
    version "2978.0.0"
    sha256 "6a0559a6737b19479d4dcedc30cbf3f95370c4d7b5531593ee3d56b36867da7f"
  end

  url "https://dl.rooftop.gg/rooftop-#{version}-mac-#{arch}.zip"
  name "Rooftop"
  desc "Voice chat and screen sharing"
  homepage "https://rooftop.gg/"

  livecheck do
    url "https://dl.rooftop.gg/latest-mac#{livecheck_arch}.yml"
    strategy :electron_builder
    throttle days: 1
  end

  auto_updates true
  depends_on macos: :monterey

  app "Rooftop.app"

  uninstall quit: "gg.rooftop.Rooftop"

  zap trash: [
    "~/Library/Application Support/rooftop-native",
    "~/Library/Caches/rooftop-native",
    "~/Library/Preferences/gg.rooftop.Rooftop.plist",
  ]
end
