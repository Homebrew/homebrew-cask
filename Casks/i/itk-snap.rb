cask "itk-snap" do
  arch arm: "arm64", intel: "x64"

  version "4.6.0"
  sha256 arm:   "a00fc1fd5d25ca6042fbd22f28822893ce2c7538dc82130ac72f628415274c5e",
         intel: "8c22880c5626d8d794f30c8acfc7d8edca43dcf9ffb5dceae7f77dd28ccf4251"

  url "https://downloads.sourceforge.net/itk-snap/itksnap-#{version}-macos-#{arch}.dmg"
  name "ITK-SNAP"
  desc "Segment structures in 3D medical images"
  homepage "https://www.itksnap.org/pmwiki/pmwiki.php"

  livecheck do
    url "https://sourceforge.net/projects/itk-snap/rss?path=/itk-snap"
    regex(%r{url=.*?/itksnap[._-]v?(\d+(?:\.\d+)+)[._-]macos[._-]#{arch}\.dmg}i)
  end

  depends_on macos: :sonoma

  app "ITK-SNAP.app"

  uninstall quit: "org.itksnap"

  zap trash: [
    "~/Library/Application Support/itksnap.org",
    "~/Library/Preferences/org.itksnap.plist",
    "~/Library/Saved Application State/org.itksnap.savedState",
  ]
end
