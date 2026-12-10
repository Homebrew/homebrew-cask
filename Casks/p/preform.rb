cask "preform" do
  version "3.66.0,679_169939"
  sha256 "1095c947741d2894eb23bdaea40fc1b2e326b87125e3bf90a4bf7b5be9ac45d0"

  url "https://downloads.formlabs.com/PreForm/Release/#{version.csv.first}/PreForm_mac_#{version.csv.first}_release_releaser_#{version.csv.second}.dmg"
  name "PreForm"
  desc "3D printing setup, management, and monitoring"
  homepage "https://formlabs.com/tools/preform/"

  livecheck do
    url "https://updates.formlabs.com/v2/preform/release/mac/sparkle.xml"
    regex(%r{/PreForm[._-]mac[._-]v?(\d+(?:\.\d+)+)[._-]release[._-]releaser[._-](\d+(?:[._-]\d+)+)\.dmg}i)
    strategy :sparkle do |item, regex|
      item.url.scan(regex).map { |match| "#{match[0]},#{match[1]}" }
    end
  end

  depends_on macos: :ventura

  app "PreForm.app"

  uninstall quit: "com.formlabs.PreForm"

  zap trash: [
    "~/Library/HTTPStorages/com.formlabs.PreForm",
    "~/Library/Preferences/com.formlabs.PreForm.plist",
    "~/Library/Saved Application State/com.formlabs.PreForm.savedState",
  ]

  caveats do
    requires_rosetta
  end
end
