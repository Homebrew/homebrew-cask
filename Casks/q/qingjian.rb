cask "qingjian" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.1"
  sha256 arm:   "7dbeab693b9b9942b311b5082b67ea0f2df129a70ddb42d8ccb4ff8a9cd05e66",
         intel: "01419bcda1665be46fe407f04530e3e3ef21b22847f9c067d16e0a0a1590e61a"

  url "https://github.com/qingjian-team/qingjian/releases/download/v#{version}/qingjian-#{version}-macos-#{arch}.pkg"
  name "Qingjian"
  name "青简"
  desc "Offline-first multilingual input method"
  homepage "https://qingjian.app/"

  livecheck do
    url :url
    regex(/^v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on macos: :ventura

  pkg "qingjian-#{version}-macos-#{arch}.pkg"

  uninstall signal:  [
              ["TERM", "app.qingjian.clipboard"],
              ["TERM", "app.qingjian.inputmethod"],
            ],
            pkgutil: "app.qingjian.inputmethod",
            delete:  "/Library/Input Methods/Qingjian.app"

  zap trash: [
    "~/Library/Application Support/Qingjian",
    "~/Library/Logs/Qingjian",
    "~/Library/Preferences/app.qingjian.inputmethod.plist",
    "~/Library/Preferences/app.qingjian.settings.plist",
  ]
end
