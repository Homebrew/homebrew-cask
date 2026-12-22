cask "cycliqplus" do
  arch arm: "aarch64", intel: "x86_64"
  livecheck_arch = on_arch_conditional arm: "silicon", intel: "intel"

  version "4.4.4"
  sha256 arm:   "3d48eaac4fceb3f2cac73e7765e1c8e4bf6ee937ae339c3cd8bb5e550132cebf",
         intel: "9cc9ec133e93f0c1de9a90eca61ed5bbd19c7cd8e20023f1a8dbbf18b47c24e3"

  url "https://downloads.cycliq.com/CycliqPlus-#{version}-#{arch}.dmg"
  name "CycliqPlus"
  desc "Manage and export footage from Cycliq bike cameras"
  homepage "https://cycliq.com/pages/cycliqplus-desktop"

  livecheck do
    url "https://cycliq.com/software/cycliqplus/macos-#{livecheck_arch}"
    regex(/CycliqPlus[._-]v?(\d+(?:\.\d+)+)[._-]#{arch}\.dmg/i)
    strategy :header_match
  end

  auto_updates true
  depends_on :macos

  app "CycliqPlus.app"

  zap trash: "~/Library/Caches/Cycliq"
end
