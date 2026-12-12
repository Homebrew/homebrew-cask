cask "grok-build" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "2.0.21"
  sha256 arm:          "c4f9068969649f2b16253efd237348d93f34dd06d4f423422e756f149a8662e9",
         intel:        "e56c3b7a2b51d8fcbf85800d5a5d96d255718ff2eeabcbb58b482e643f62200a",
         arm64_linux:  "8f2f086ffa707f7780f8633f0ef25257d963e41f353a768a0f079709180dc825",
         x86_64_linux: "c2e1e0e9b2fdc73e22ca750b739661e937f235ae5813dd2c4549c350f55bc08a"

  url "https://x.ai/cli/unified/agent-host-#{version}-#{os}-#{arch}"
  name "Grok Build"
  desc "Extensible coding agent for the terminal"
  homepage "https://grok.com/product/build"

  livecheck do
    url "https://x.ai/cli/unified/latest"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  binary "agent-host-#{version}-#{os}-#{arch}", target: "grok"
  binary "agent-host-#{version}-#{os}-#{arch}", target: "agent"
  binary "agent-host-#{version}-#{os}-#{arch}", target: "agent-host"
  generate_completions_from_executable "agent-host-#{version}-#{os}-#{arch}", "completions", base_name: "grok"

  zap rmdir: "~/.grok"
end
