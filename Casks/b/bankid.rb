cask "bankid" do
  version "7.19.2"
  sha256 "090eec0517551aec1a22e2617d03a4f8462eeb13cf7bd68ca583c1ef863dcd07"

  url "https://cdn.bankid.com/bisp/mac/BankID_installation_#{version.dots_to_underscores}.pkg"
  name "BankID Security Application (Sweden)"
  desc "Swedish personal electronic identification (eID) system"
  homepage "https://install.bankid.com/"

  livecheck do
    skip "Cannot be fetched due to Microsoft validate perfdrive protections"
  end

  depends_on macos: :monterey

  pkg "BankID_installation_#{version.dots_to_underscores}.pkg"

  uninstall pkgutil: "com.bankid.BankID"

  zap trash: "~/Library/Application Support/BankID"
end
