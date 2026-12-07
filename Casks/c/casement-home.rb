cask "casement-home" do
  version "1.0.11,2126"
  sha256 "9f5831594cf7f2aeed55e78370113a08f27008f22577111ef5def1ee6ceb127f"

  url "https://download.casement.win/CasementHome-#{version.csv.first}-#{version.csv.second}.dmg"
  name "Casement Home"
  desc "Remote desktop server for Casement iOS/Android client"
  homepage "https://casement.win/"

  livecheck do
    url "https://casement.win/download"
    regex(/href=.*?CasementHome[._-]v?(\d+(?:\.\d+)+)[._-](\d+)\.dmg/i)
    strategy :page_match do |page, regex|
      page.scan(regex).map { |match| "#{match[0]},#{match[1]}" }
    end
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Casement Home.app"

  zap trash: [
    "~/Library/Application Support/Casement",
    "~/Library/Preferences/win.casement.home.plist",
  ]
end
