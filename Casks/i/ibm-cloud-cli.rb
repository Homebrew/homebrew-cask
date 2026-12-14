cask "ibm-cloud-cli" do
  arch arm: "_arm64"

  version "2.50.0"
  sha256 arm:   "0a616fd6ae74707a6ffb9f2c920cc1bbe8dedebfd422986db5e9927b7d015ee0",
         intel: "d2885f5974aff211b08e1d69c42acedadbe4837fe432e1e9b99cabfd6054aae2"

  url "https://download.clis.cloud.ibm.com/ibm-cloud-cli-dn/#{version}/IBM_Cloud_CLI_#{version}#{arch}.pkg"
  name "IBM Cloud CLI"
  desc "Command-line API client"
  homepage "https://cloud.ibm.com/docs/cli/index.html"

  livecheck do
    url "https://github.com/IBM-Cloud/ibm-cloud-cli-release"
  end

  depends_on :macos

  pkg "IBM_Cloud_CLI_#{version}#{arch}.pkg"

  uninstall pkgutil: "com.ibm.cloud.cli",
            delete:  [
              "/usr/local/bin/bluemix",
              "/usr/local/bin/bx",
              "/usr/local/ibmcloud",
            ]

  zap trash: "~/.bluemix"

  caveats do
    files_in_usr_local
  end
end
