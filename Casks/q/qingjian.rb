cask "qingjian" do
  arch arm: "arm64", intel: "x86_64"

  version "0.4.2"
  sha256 arm:   "e1acb34feabb9c2647df35f4ee7831f6c82e948b8483405e9df0150dee3be1c0",
         intel: "30a8f3c83167d3a9d2e49da65f106c15cdd9281d94b7826459bc3e39835abd24"

  url "https://github.com/qingjian-team/qingjian/releases/download/v#{version}/qingjian-#{version}-macos-#{arch}.pkg"
  name "Qingjian"
  name "青简"
  desc "Multilingual input method"
  homepage "https://qingjian.app/"

  livecheck do
    url :url
    regex(/^v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on macos: :ventura

  pkg "qingjian-#{version}-macos-#{arch}.pkg"

  uninstall quit:    "app.qingjian.settings",
            signal:  [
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
