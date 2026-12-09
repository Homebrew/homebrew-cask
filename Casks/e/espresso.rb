cask "espresso" do
  version "27.1"
  sha256 "0d2d0336f3bd863e78288a31957dc8cad9f7459c0b131ea6d380b253658b59ee"

  url "https://download.ixian.au/espresso/Espresso_#{version}.zip"
  name "Espresso"
  desc "Website editor focusing on flair and efficiency"
  homepage "https://ixian.au/espresso/"

  livecheck do
    url "https://ixian.au/espresso/download/"
    regex(/data-title=["']?v?(\d+(?:\.\d+)*)["' >]/i)
  end

  depends_on macos: :golden_gate

  app "Espresso.app"

  uninstall quit: "au.ixian.espresso"

  zap trash: [
    "~/Library/Application Support/Espresso",
    "~/Library/Caches/au.ixian.espresso",
    "~/Library/Caches/com.kanagacode.espresso",
    "~/Library/Preferences/au.ixian.espresso.plist",
    "~/Library/Preferences/com.kanagacode.espresso.plist",
    "~/Library/WebKit/com.kanagacode.espresso",
  ]
end
