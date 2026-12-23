cask "semeru-jdk-open@25" do
  arch arm: "aarch64", intel: "x64"

  version "25.0.5.10"
  sha256 arm:   "0893ca5456cb294cfdba158f22a93a76b028c5393669542a0be953e64e1860df",
         intel: "f2087ab4cb67a512f61d8d773e5f82b6db0fc724d6beaa4ec1e5e0083a375fa2"

  url "https://github.com/ibmruntimes/semeru#{version.major}-binaries/releases/download/jdk-#{version}/ibm-semeru-open-jdk_#{arch}_mac_#{version}.pkg"
  name "IBM Semeru Runtime (JDK 25) Open Edition"
  desc "Production-ready JDK with the OpenJDK class libraries and the Eclipse OpenJ9 JVM"
  homepage "https://developer.ibm.com/languages/semeru-runtimes/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  pkg "ibm-semeru-open-jdk_#{arch}_mac_#{version}.pkg"

  uninstall pkgutil: "net.ibm-semeru-open.#{version.major}.jdk"

  zap :not_required
end
