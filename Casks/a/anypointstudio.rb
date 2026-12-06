cask "anypointstudio" do
  arch arm: "Arm", intel: "64"

  version "7.29.2"
  sha256 arm:   "fc098b285b904f3ca2a1f4d6cb72de57c030dc80a2a45fa76b30b5a04edb7f68",
         intel: "d934cf87e02d1ee34f060d81bb8fb58dda97d3ecfc5b72b573cfe7b48ad663b4"

  url "https://www.mulesoft.com/downloads/studio/latest/AnypointStudio-#{version}-macos#{arch}.zip",
      referer: "https://www.mulesoft.com/api/products"
  name "Anypoint Studio"
  desc "Eclipse-based IDE for designing and testing Mule applications"
  homepage "https://www.mulesoft.com/platform/studio"

  livecheck do
    url "https://docs.mulesoft.com/release-notes/studio/anypoint-studio"
    regex(/Anypoint\s+Studio\s+v?(\d+(?:\.\d+)+)/i)
  end

  depends_on :macos

  app "AnypointStudio.app"

  uninstall quit:   "studio.product",
            delete: "/Library/Logs/DiagnosticReports/AnypointStudio*.diag"

  zap trash: "~/Library/Preferences/studio.product.plist"
end
