cask "aptible" do
  arch arm: "arm64", intel: "amd64"

  version "1.1.0"
  sha256 arm:   "fcfe50f3d3f4f8b7645536828b0584b58127d886a019349a45d5e3725b7be49c",
         intel: "d2bd2211c5102979571fd438a86a18f047ba6a80afc8415043d57736bc27bf0d"

  url "https://omnibus-aptible-toolbelt.s3.amazonaws.com/release/aptible-cli-go/aptible-cli-go_#{version}_darwin_#{arch}.pkg"
  name "Aptible Toolbelt"
  desc "Command-line tool for Aptible Deploy, an audit-ready App Deployment Platform"
  homepage "https://www.aptible.com/docs/reference/aptible-cli/overview"

  livecheck do
    url :homepage
    regex(%r{/release/aptible-cli-go/aptible-cli-go[._-]v?(\d+(?:\.\d+)+)_darwin[._-]arm64\.pkg}i)
  end

  depends_on formula: "libfido2"
  depends_on :macos

  pkg "aptible-cli-go_#{version}_darwin_#{arch}.pkg"

  uninstall pkgutil: "com.aptible.toolbelt"

  zap trash: "/usr/local/bin/aptible"
end
