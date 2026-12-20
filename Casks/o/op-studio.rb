cask "op-studio" do
  arch arm: "arm64", intel: "x64"

  version "0.10.0"
  sha256 arm:   "fb50c8159aa9360c0d53dcae2a31d827adc3a90d8bc1eff575f195659f0f896f",
         intel: "23cceaba7b186c3d58ecb48ace0537487804b2450bf0fa49da83d9af4749cee6"

  url "https://github.com/ZSeven-W/op-studio/releases/download/v#{version}/OpenPencil-#{version}-#{arch}-mac.dmg"
  name "OP Studio"
  desc "Vector design, prototyping and 3D modelling tool"
  homepage "https://github.com/ZSeven-W/op-studio"

  depends_on :macos

  app "OP Studio.app"

  zap trash: "~/Library/Preferences/com.zseven-w.openpencil.plist"
end
