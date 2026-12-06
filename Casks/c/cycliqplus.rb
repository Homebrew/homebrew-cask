cask "cycliqplus" do
  arch arm: "aarch64", intel: "x86_64"
  livecheck_arch = on_arch_conditional arm: "silicon", intel: "intel"

  version "4.4.3"
  sha256 arm:   "8029d99f372b6d9cba2983941b3f1d0c2ced6b86db598421f4ec9b3cab35a459",
         intel: "c5b7996b4465b75c562b19f8832d0e1e2594f9d06b15811a47cb148eb17e75cc"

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
