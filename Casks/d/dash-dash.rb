cask "dash-dash" do
  arch arm: "arm64", intel: "x86_64"

  version "24.0.5"
  sha256 arm:   "884d1af6f7bc32344cc9c13b0ab294da8042133c29e08adb077faa31df0677d2",
         intel: "f1ed726071ebc6c7703886d9e7e3f9ae6e586dfa758b3f5d18ae3626afcdb222"

  url "https://github.com/dashpay/dash/releases/download/v#{version}/dashcore-#{version}-#{arch}-apple-darwin.zip"
  name "Dash"
  desc "Dash - Reinventing Cryptocurrency"
  homepage "https://www.dash.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Dash-Qt.app"

  preflight_steps do
    set_permissions "Dash-Qt.app", "0755"
  end

  uninstall quit: "org.dash.Dash-Qt"

  zap trash: [
    "~/Library/Application Support/DashCore",
    "~/Library/Preferences/org.dash.Dash-Qt.plist",
    "~/Library/Saved Application State/org.dash.Dash-Qt.savedState",
  ]
end
