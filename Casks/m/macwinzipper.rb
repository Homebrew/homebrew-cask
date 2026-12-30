cask "macwinzipper" do
  version "2.8"
  sha256 "645647901d931606b40ddd4750e23644fbae4b8cbe42a3f9759413d9060c2b9c"

  url "https://tida.co.jp/files/MacWinZipper-#{version}.dmg"
  name "MacWinZipper"
  desc "Zip archiver"
  homepage "https://tida.co.jp/macwinzipper"

  livecheck do
    url :homepage
    regex(%r{href=.*?/MacWinZipper[._-]v?(\d+(?:\.\d+)+)\.dmg}i)
  end

  depends_on macos: :monterey

  app "MacWinZipper.app"

  zap trash: [
    "~/Library/Caches/bz.tida.MacWinZipper",
    "~/Library/HTTPStorages/bz.tida.MacWinZipper",
    "~/Library/Preferences/bz.tida.MacWinZipper.plist",
    "~/Library/Saved Application State/bz.tida.MacWinZipper.savedState",
  ]
end
