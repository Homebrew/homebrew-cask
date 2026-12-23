cask "mcpsafari" do
  arch arm: "arm64", intel: "x86_64"

  version "0.7.0"
  sha256 arm:   "c7d7f5d1a0553b6be43ba714e9802e4db73da966a7dd822602b8256614f815aa",
         intel: "04cbdb86cec8b455566ff6313824e147765e313ff4bd5766cc3b1fdd5a139fb9"

  url "https://github.com/Epistates/MCPSafari/releases/download/v#{version}/MCPSafari-Extension-#{arch}.tar.gz"
  name "MCPSafari"
  desc "MCP server for Safari browser automation"
  homepage "https://github.com/Epistates/MCPSafari"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "MCPSafari.app"
  binary "mcp-safari"

  preflight_steps do
    # Stop running servers so they don't keep serving an older version.
    terminate_process "mcp-safari"
  end

  uninstall_preflight_steps do
    # MCP clients keep servers running after the app quits.
    terminate_process "mcp-safari"
  end

  uninstall quit: "com.epistates.MCPSafari"

  zap trash: [
    "~/.config/mcp-safari",
    "~/Library/Application Scripts/com.epistates.MCPSafari",
    "~/Library/Application Scripts/com.epistates.MCPSafari.Extension",
    "~/Library/Application Support/MCPSafari",
    "~/Library/Containers/com.epistates.MCPSafari",
    "~/Library/Containers/com.epistates.MCPSafari.Extension",
  ]
end
