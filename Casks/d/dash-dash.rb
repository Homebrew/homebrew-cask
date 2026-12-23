cask "dash-dash" do
  arch arm: "arm64", intel: "x86_64"

  version "24.0.7"
  sha256 arm:   "01b85cf6a2944e667815ee1fa1d9c1dab6169ffb0726fb5615930c7365148d1f",
         intel: "2c0c792a39487ddce4f34743c5b4025301fbef1e6d83ba9f18fa31b8a2c55958"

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
