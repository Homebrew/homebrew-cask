cask "dbvr" do
  arch arm: "aarch64", intel: "x86_64"

  version "26.3.0"
  sha256 arm:   "e3797c454d86970500d4b9da77eac799fa60121275449bc48d8de75eb24d86f5",
         intel: "bb20e8672b0237943d5d838ace7bb3aa733c5cccaf07912c60e6123042c1141c"

  url "https://downloads.dbeaver.net/dbvr/pro/#{version}/dbvr-pro-#{version}-macos-#{arch}.dmg"
  name "dbvr"
  desc "Lightweight CLI tool for running database operations"
  homepage "https://dbeaver.com/dbvr/"

  livecheck do
    url "https://dbeaver.com/product/dbvr-pro-version.xml"
    strategy :xml do |xml|
      xml.elements["//version/number"]&.text&.strip
    end
  end

  depends_on :macos

  app "dbvr.app"

  uninstall signal: ["TERM", "org.dbvr.app.pro.product"]

  zap trash: "~/Library/DBeaverData"
end
