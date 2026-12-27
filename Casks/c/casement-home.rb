cask "casement-home" do
  version "1.0.14,2284"
  sha256 "a27ee2c3fdfd10b50348919090b0058502249f8683de8742f08f7220f3808b84"

  url "https://download.casement.win/CasementHome-#{version.csv.first}-#{version.csv.second}.dmg"
  name "Casement Home"
  desc "Remote desktop server for Casement clients"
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
