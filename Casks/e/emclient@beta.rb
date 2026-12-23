cask "emclient@beta" do
  version "11.1.495"
  sha256 "43ab2ded68775f6914cba9deb26a67b406825db9fdc97f90b42d9b91a97bc940"

  url "https://cdn-dist.emclient.com/dist/v#{version}_Mac/setup.pkg"
  name "eM Client"
  desc "Email client"
  homepage "https://www.emclient.com/"

  livecheck do
    url "https://www.emclient.com/dist/latest-beta-mac/"
    regex(/v?(\d+(?:\.\d+)+)[._-]Mac/i)
    strategy :header_match
  end

  auto_updates true
  conflicts_with cask: "emclient"
  depends_on macos: :sonoma

  pkg "setup.pkg"

  uninstall pkgutil: "com.emclient.mail.client.pkg",
            delete:  "/Applications/eM Client.app"

  zap trash: [
    "~/Library/Application Scripts/com.emclient.mail.client.share",
    "~/Library/Caches/com.emclient.mail.client",
    "~/Library/Containers/com.emclient.mail.client.share",
    "~/Library/Preferences/com.emclient.mail.*.plist",
    "~/Library/Saved Application State/com.emclient.mail.client.savedState",
  ]
end
