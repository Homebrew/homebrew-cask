cask "xiangqi-commune" do
  version "5.4.3"
  sha256 "18b7cd6cea837607d72ae16460c214c03fdb3a3d9b87f067c4ad060a885550f2"

  url "https://github.com/hezhaoyun/chesscamp/releases/download/desktop-v#{version}/XiangqiCommune-#{version}.dmg"
  name "象棋公社"
  desc "Chinese chess app with AI review and PGN study tools"
  homepage "https://chessroad.cn"

  livecheck do
    url :url
    strategy :github_latest
    regex(/^desktop-v?(\d+(?:\.\d+)+)$/i)
  end

  auto_updates true
  depends_on macos: ">= :monterey"

  app "象棋公社.app"

  zap trash: [
    "~/Library/Application Support/cn.mdevs.apps.camp",
    "~/Library/Preferences/cn.mdevs.apps.camp.plist",
    "~/Library/Saved Application State/cn.mdevs.apps.camp.savedState",
  ]
end
