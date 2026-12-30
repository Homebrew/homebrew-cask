cask "pritunl" do
  version "1.4.4856.96"
  sha256 "d49ef2e0dd17c150a4c587e7fb8d1b0ac8a98b97ab8f89aa4950be4c01b1f2e6"

  url "https://github.com/pritunl/pritunl-client-electron/releases/download/#{version}/Pritunl.pkg.zip"
  name "Pritunl"
  desc "OpenVPN client"
  homepage "https://client.pritunl.com/"

  depends_on :macos

  pkg "Pritunl#{arch}.pkg"

  uninstall launchctl: [
              "com.pritunl.client",
              "com.pritunl.service",
            ],
            signal:    ["TERM", "com.electron.pritunl"],
            pkgutil:   "com.pritunl.pkg.Pritunl",
            delete:    "/Applications/Pritunl.app"

  zap trash: [
    "~/Library/Application Support/pritunl",
    "~/Library/Caches/pritunl",
    "~/Library/Preferences/com.electron.pritunl*",
  ]
end
