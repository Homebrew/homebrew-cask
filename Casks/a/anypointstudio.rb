cask "anypointstudio" do
  arch arm: "Arm", intel: "64"

  version "7.29.3"
  sha256 arm:   "cf14d74bb38f8fe8ca35b3967c5f7085c421c6171f709dda6ae1fe794a3bb456",
         intel: "18398e5bda9ed075e107332acd893357adcd03bec8885b3481dc0dff218ba2b0"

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
