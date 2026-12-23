cask "dcv-viewer" do
  arch arm: "arm64", intel: "x86_64"

  version "2026.0.15662"
  sha256 arm:   "689d5313b4efe684732aab0c1382fc97beb264c6d3238bb5a1e4c55b214a8174",
         intel: "35db6f7e11a42ad52ca4c1a18d3b11f566701a780c3af1c5bddbc34bb54b194f"

  url "https://d1uj6qtbmh3dt5.cloudfront.net/#{version.major_minor}/Clients/nice-dcv-viewer-#{version}.#{arch}.dmg"
  name "NICE DCV Viewer"
  desc "Client for NICE DCV remote display protocol"
  homepage "https://www.amazondcv.com/"

  livecheck do
    url :homepage
    regex(%r{href=.*?/nice-dcv-viewer[._-]v?(\d+(?:\.\d+)+)[._-]#{arch}\.dmg}i)
  end

  depends_on macos: :sonoma

  app "DCV Viewer.app"

  zap trash: [
    "~/Library/Application Support/com.nicesoftware.dcvviewer",
    "~/Library/Logs/com.nicesoftware.dcvviewer",
    "~/Library/Preferences/com.nicesoftware.dcvviewer.plist",
  ]
end
