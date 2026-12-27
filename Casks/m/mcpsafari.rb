cask "mcpsafari" do
  arch arm: "arm64", intel: "x86_64"

  version "0.7.1"
  sha256 arm:   "4cf4d9b3d9fa9d4ce8d5f34d6125136f85b9ab56c0e67f50cba1cb24cfb1a6cb",
         intel: "61d4592031a67455461da394e31b99174405dbc43fb2c75be9dbde5abf975a77"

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
