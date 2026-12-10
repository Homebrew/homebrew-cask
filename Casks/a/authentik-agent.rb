cask "authentik-agent" do
  version "0.83.0"
  sha256 "5a79116324077711854b0a47b3e4f78bc55a85cdd2cc5312081a481ab3f62bae"

  url "https://github.com/goauthentik/platform/releases/download/v#{version}/authentik.Agent.Installer.pkg"
  name "authentik Agent"
  desc "Endpoint agent for device authentication and single sign-on"
  homepage "https://docs.goauthentik.io/endpoint-devices/authentik-agent/"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  pkg "authentik.Agent.Installer.pkg"

  uninstall launchctl: "io.goauthentik.platform.sysd",
            quit:      "io.goauthentik.platform.agent",
            script:    {
              executable:   "/usr/bin/security",
              args:         ["authorizationdb", "remove", "io.goauthentik.sysd.manage-domains"],
              must_succeed: false,
              sudo:         true,
            },
            pkgutil:   "io.goauthentik.agent",
            delete:    [
              "/Library/Application Support/Chromium/NativeMessagingHosts/io.goauthentik.platform.json",
              "/Library/Application Support/Mozilla/NativeMessagingHosts/io.goauthentik.platform.json",
              "/Library/Google/Chrome/NativeMessagingHosts/io.goauthentik.platform.json",
              "/Library/Microsoft/Edge/NativeMessagingHosts/io.goauthentik.platform.json",
              "/usr/local/bin/ak",
            ]

  zap delete: [
        "/Library/Logs/io.goauthentik",
        "/opt/authentik",
      ],
      trash:  [
        "~/Library/Application Scripts/io.goauthentik.platform.psso",
        "~/Library/Application Support/authentik",
        "~/Library/Caches/io.goauthentik.platform.agent",
        "~/Library/Containers/io.goauthentik.platform.psso",
        "~/Library/Preferences/io.goauthentik.platform.agent.plist",
        "~/Library/WebKit/io.goauthentik.platform.agent",
      ]
end
