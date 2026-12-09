cask "eclipse-installer" do
  arch arm: "mac-aarch64", intel: "mac64"

  version "4.42,2026-12"
  sha256 arm:   "dd69f3e4db7af96fa65702aa52651eef47659ebf266fd67896159442d30c45d8",
         intel: "ee425da43a6bf5ddda61d8dbbe8d8bff059c6f7bd5996e6bb56bd921c13e755c"

  url "https://www.eclipse.org/downloads/download.php?file=/oomph/epp/#{version.csv.second}/R/eclipse-inst-jre-#{arch}.dmg&r=1"
  name "Eclipse Installer"
  name "Eclipse IDE installer"
  desc "Install and update your Eclipse Development Environment"
  homepage "https://eclipse.org/"

  livecheck do
    cask "eclipse-ide"
  end

  depends_on :macos

  app "Eclipse Installer.app"

  zap trash: [
    "~/Library/Preferences/org.eclipse.oomph.setup.installer.product.with-jre.restricted.plist",
    "~/Library/Saved Application State/org.eclipse.oomph.setup.installer.product.with-jre.restricted.savedState",
  ]

  caveats do
    depends_on_java
  end
end
