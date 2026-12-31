cask "gigperformer" do
  version "5.4.2"
  sha256 "1bb1ffc3d7d6f48c008558b0ebb3a35f66def3a318fe61052b49bf9fc07fe29e"

  url "https://files.gigperformer.com/GP#{version.major}Pro/GigPerformer#{version.major}-Universal-#{version}.dmg"
  name "Gig Performer Pro"
  desc "Audio plugin host for live performance"
  homepage "https://gigperformer.com/"

  livecheck do
    url "https://damar.gigperformer.com/cgibin/appcasts/gp/#{version.major}/mac/appcast.xml"
    strategy :sparkle
  end

  depends_on :macos

  pkg "GigPerformer#{version.major} #{version}.pkg"

  uninstall quit:    "com.deskew.gigperformer#{version.major}",
            pkgutil: [
              "com.deskew.GPRelayer",
              "com.deskew.pkg.GP#{version.major}",
              "com.lostin70s.plugins",
              "com.mygreatcompany.pkg.SynthMasterPlayerVST3",
              "com.overloud.THUGigPerformer",
              "com.synthmaster.pkg.SynthMasterPlayerContentGP",
            ],
            delete:  "/Library/Application Support/Overloud/TH-U/.install_timestamp.txt",
            rmdir:   "/Library/Application Support/Overloud"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.deskew.gigperformer*.sfl*",
    "~/Library/Application Support/GigPerformer",
    "~/Library/Caches/com.deskew.gigperformer*",
    "~/Library/HTTPStorages/com.deskew.gigperformer*",
    "~/Library/Preferences/com.deskew.gigperformer*.plist",
    "~/Library/WebKit/com.deskew.gigperformer*",
  ]
end
