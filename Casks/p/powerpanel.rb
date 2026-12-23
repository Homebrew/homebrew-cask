cask "powerpanel" do
  version "2.7.3"
  sha256 "14f7e2c2f9bfc901f210e6230eed5fa8f93756345ca15bc7ae873b02b386d625"

  url "https://dl4jz3rbrsfum.cloudfront.net/software/PPP_Mac_v#{version}.pkg"
  name "CyberPower PowerPanel Personal"
  desc "Manage and control UPS systems"
  homepage "https://www.cyberpowersystems.com/products/software/power-panel-personal/"

  livecheck do
    url "https://www.cyberpowersystems.com/product/software/power-panel-personal/powerpanel-personal-mac/",
        user_agent: :browser
    regex(/href=.*?PPP[._-]Mac[._-]v?(\d+(?:\.\d+)+)\.pkg/i)
  end

  depends_on :macos

  pkg "PPP_Mac_v#{version}.pkg"

  uninstall launchctl: [
              "com.cpsww.ppupsd",
              "com.cyberpower.powerpanel-personal.client",
              "com.cyberpower.powerpanel-personal.daemon",
            ],
            quit:      "com.cyberpower.powerpanel-personal.client",
            pkgutil:   [
              "com.cpsww.ppupsd",
              "com.cyberpower.powerpanelpersonal.ppp",
            ],
            delete:    [
              "/Applications/PowerPanel Personal.app",
              "/Library/LaunchAgents/com.cyberpower.powerpanel-personal.client.plist",
            ]

  zap delete: "/Library/LaunchDaemons/com.cyberpower.powerpanel-personal.daemon.plist",
      trash:  [
        "~/Library/Preferences/PowerPanel Personal.plist",
        "~/Library/Saved Application State/PowerPanel Personal.savedState",
      ]
end
