cask "dash-dash" do
  arch arm: "arm64", intel: "x86_64"

  version "24.0.6"
  sha256 arm:   "1cac9392aee46ce93185d15a2435fc5726241d658205f8993560f937c29d2f5a",
         intel: "09913164eb43bf7123c175b860a4867cd5dca8b05338a5d0b04da1cde0e8df92"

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
