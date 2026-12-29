cask "chapar" do
  arch arm: "arm64", intel: "amd64"

  version "0.14.2"
  sha256 arm:   "2e713cd62921ea2d95254626197735034b98db06f115e7fa87bef4368499bfcc",
         intel: "f9e86d2897b840021762a79e27a10b168a3d22b0e1d1e983c264ddaf8c52100e"

  url "https://github.com/chapar-rest/chapar/releases/download/v#{version}/chapar-macos-v#{version}-#{arch}.dmg"
  name "Chapar"
  desc "Native API client"
  homepage "https://chapar.rest/"

  depends_on :macos

  app "Chapar.app"

  zap trash: "~/Library/Application Support/chapar"
end
