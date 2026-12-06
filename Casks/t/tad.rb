cask "tad" do
  arch arm: "-arm64"

  version "1.0.0"
  sha256 arm:   "e6ab5f3cca33612c97b1741cc7555db5728acfe3d200523f30549bd629cad511",
         intel: "f24aac7e2a03e6bc5f3483adf28acd3cc97567b5a4bd92091fab6c523d8bfbbf"

  url "https://github.com/antonycourtney/tad/releases/download/v#{version}/Tad-#{version}#{arch}.dmg"
  name "Tad"
  desc "Desktop application for viewing and analyzing tabular data"
  homepage "https://www.tadviewer.com/"

  depends_on macos: :ventura

  app "Tad.app"
  binary "#{appdir}/Tad.app/Contents/Resources/tad.sh", target: "tad"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.antonycourtney.tad.sfl*",
    "~/Library/Application Support/Tad",
    "~/Library/Logs/Tad",
    "~/Library/Preferences/com.antonycourtney.tad.plist",
    "~/Library/Saved Application State/com.antonycourtney.tad.savedState",
  ]
end
