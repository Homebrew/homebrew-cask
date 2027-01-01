cask "rooftop" do
  arch arm: "arm64", intel: "x64"
  livecheck_arch = on_arch_conditional intel: "-x64"

  on_arm do
    version "4008.0.0"
    sha256 "b5f9b546eb1e4239f0b76da51c831d85c252620c9758f1c5144e0613f601d9a7"
  end
  on_intel do
    version "3988.0.0"
    sha256 "6c96127e6f0381a3b31ddb1be102574c0bbf7e4adcd5a1914961d6e8be9da002"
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
