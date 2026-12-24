cask "netpdf" do
  arch arm: "arm64", intel: "x64"

  version "1.1.7.16"
  sha256 arm:   "d4ac539505fbd0dd866a4e772a569fc1b19b944c926c4577b139da6e872cca0a",
         intel: "162442acb6c461020c8eb65be1c88589bca336b0b34c5e94182ba2c4ecde42a4"

  url "https://reg.net-base-software-gmbh.de/downloads/netpdf/#{version}/macos-#{arch}"
  name "netPDF"
  desc "PDF viewer and editor with e-invoice tools"
  homepage "https://net-base-software-gmbh.de/netpdf/"

  livecheck do
    url "https://reg.net-base-software-gmbh.de/downloads/netpdf/macos-arm64"
    regex(/netPDF[._-]v?(\d+(?:\.\d+)+)\.dmg/i)
    strategy :header_match
  end

  auto_updates true
  depends_on macos: ">= :monterey"

  app "netPDF.app"

  zap trash: [
    "~/.config/Net-Base Software GmbH/netPDF",
    "~/Library/Application Support/Net-Base Software GmbH/netPDF",
    "~/Library/Caches/netPDF",
    "~/Library/LaunchAgents/de.net-base.netpdf.drucker.plist",
  ]
end
