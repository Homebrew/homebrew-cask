cask "tla+-toolbox" do
  version "1.8.0"
  sha256 "9835220d7f07159eacb75488487954454c897d2d47062169c0039ce67ff2114e"

  url "https://github.com/tlaplus/tlaplus/releases/download/v#{version}/TLAToolbox-#{version}-macosx.cocoa.x86_64.zip"
  name "TLA+ Toolbox"
  desc "IDE for TLA+"
  homepage "https://lamport.azurewebsites.net/tla/toolbox.html"

  disable! date: "2026-12-08", because: :fails_gatekeeper_check

  depends_on :macos

  app "TLA+ Toolbox.app"

  uninstall quit: "org.lamport.tla.toolbox.product.product"

  zap trash: [
    "~/.tlaplus",
    "~/Library/Preferences/org.lamport.tla.toolbox.product.product.plist",
    "~/Library/Saved Application State/org.lamport.tla.toolbox.product.product.savedState",
  ]

  caveats do
    requires_rosetta
  end
end
