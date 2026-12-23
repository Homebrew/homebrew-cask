cask "bitfocus-buttons" do
  arch arm: "arm", intel: "x64"
  livecheck_arch = on_arch_conditional arm: "arm", intel: "intel"

  on_arm do
    version "1.10.4,8418,d48bb7bc,4fe6ceb7583045f9afb2e49c33fe1807e7072ce2e701bd23c2751db4191cfeb2,8443550813b1dd378989dce3b4ebc2da859e674dac6c560e344f9e0336194bc8"
    sha256 "8443550813b1dd378989dce3b4ebc2da859e674dac6c560e344f9e0336194bc8"

    url "https://cf-pub.bitfocus.io/buttons/#{version.csv.fourth}/darwin-arm64/#{version.csv.fifth}/bitfocus-buttons-mac-#{arch}-#{version.csv.first}-#{version.csv.second}-stable-#{version.csv.third}.pkg"
  end
  on_intel do
    version "1.6.11,5658,cea7b6bf"
    sha256 "896be2bae110109c5b22b4136c01b3be38f95d47f466c7b4e6040b0a17af5342"

    url "https://cf-pub.bitfocus.io/buttons/buttons/bitfocus-buttons-mac-#{arch}-#{version.csv.first}-#{version.csv.second}-stable-#{version.csv.third}.pkg"
  end

  name "Bitfocus Buttons"
  desc "Unified control and monitoring software"
  homepage "https://bitfocus.io/buttons"

  livecheck do
    url "https://api.bitfocus.io/v1/product/buttons/packages?branch=stable&limit=150"
    regex(/buttons[._-]mac[._-]#{arch}[._-]v?(\d+(?:\.\d+)+)[._-](\d+)[._-]stable[._-](\h+)\.pkg/i)
    strategy :json do |json, regex|
      json["packages"]&.map do |package|
        next if package["target"] != "mac-#{livecheck_arch}"

        match = package["uri"]&.match(regex)
        next if match.blank?

        manifest = package["manifestSha256"]
        next if manifest.blank? && livecheck_arch == "arm"

        [match[1], match[2], match[3], manifest, (package["sha256"] if manifest)].compact.join(",")
      end
    end
  end

  depends_on :macos

  pkg "bitfocus-buttons-mac-#{arch}-#{version.csv.first}-#{version.csv.second}-stable-#{version.csv.third}.pkg"

  uninstall signal:     [["TERM", "io.bitfocus.buttons"]],
            on_upgrade: :signal,
            pkgutil:    "io.bitfocus.buttons.pkg"

  zap trash: [
    "~/Library/Application Support/Bitfocus Buttons",
    "~/Library/Caches/io.bitfocus.buttons",
    "~/Library/Preferences/io.bitfocus.buttons.plist",
    "~/Library/WebKit/io.bitfocus.buttons",
  ]
end
