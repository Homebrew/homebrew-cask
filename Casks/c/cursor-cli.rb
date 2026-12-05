cask "cursor-cli" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "2026.12.04-3564be9"
  sha256 arm:          "9a4e9409f1c7505827289229a8c8327c2ab5796226402f094e1a8cc8e9c5d91d",
         intel:        "8277f3e9690321c01152dbd2afaa6ae42e03bf5164409b89b6f23aac8d74088c",
         arm64_linux:  "53792978c23e6fdd50f7153908a3e0a4afa41d861026c16fd745959eaaf5ee44",
         x86_64_linux: "49a6a2d2c1aa87ad1156d1e639bdefc679c698e90191f7ef591803824063bc68"

  url "https://downloads.cursor.com/lab/#{version}/#{os}/#{arch}/agent-cli-package.tar.gz"
  name "Cursor CLI"
  desc "Command-line agent for Cursor"
  homepage "https://cursor.com/"

  livecheck do
    url "https://cursor.com/install"
    regex(%r{downloads\.cursor\.com/lab/v?(\d+(?:[.-]\d+)+(?:[._-]\h+)?)/}i)
  end

  binary "#{staged_path}/dist-package/cursor-agent", target: "cursor-agent"

  zap trash: [
    "~/.config/cursor-agent",
    "~/.local/share/cursor-agent",
    "~/Library/Logs/CursorAgent",
  ]
end
