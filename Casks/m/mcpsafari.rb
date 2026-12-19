cask "mcpsafari" do
  arch arm: "arm64", intel: "x86_64"

  version "0.5.0"
  sha256 arm:   "bfef144d690224b3853bdc0e299435dac4bfa1fa79d03a068e76e697153bbd49",
         intel: "182b28b8e6737d64cef16e54d43065882ede50bff023038e26318648119c536a"

  url "https://github.com/Epistates/MCPSafari/releases/download/v#{version}/MCPSafari-Extension-#{arch}.tar.gz"
  name "MCPSafari"
  desc "Native Safari browser automation via the Model Context Protocol"
  homepage "https://github.com/Epistates/MCPSafari"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "MCPSafari.app"
  binary "#{appdir}/MCPSafari.app/Contents/Helpers/mcp-safari"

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

  caveats <<~EOS
    Open MCPSafari.app once, then enable its extension in:
      Safari > Settings > Extensions
  EOS
end
