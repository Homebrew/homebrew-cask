cask "copilot-language-server" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.577.0"
  sha256 arm:          "86719065f0f3656c59e18ff882a6345f582554d3799d9fffe363f21b40d90c80",
         intel:        "1bf505119625d1c1fe477548fa44cf77edcce699cd5bdaadcc78e23a5f82d9db",
         arm64_linux:  "109d607a2f92954824cc9f6f33ef51a2944595f29ae5576688e515c3b8214b88",
         x86_64_linux: "e9b35ee13abd1347231cc6eaab92424a450754230d18dfb7bdf631c08aaaf289"

  url "https://github.com/github/copilot-language-server-release/releases/download/#{version}/copilot-language-server-#{os}-#{arch}-#{version}.zip"
  name "GitHub Copilot Language Server"
  desc "Language Server Protocol server for GitHub Copilot"
  homepage "https://github.com/github/copilot-language-server-release"

  binary "copilot-language-server"

  zap :not_required
end
