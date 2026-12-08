cask "grok-build" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "2.0.15"
  sha256 arm:          "07f9aa0b4048c2887888f5419b808bd7cc81bb67237720f32080ca6ed56ef410",
         intel:        "c5e3571b598aa5d4c42b97beb158471f98884c2eb361dc7afc831cc2921e15ea",
         arm64_linux:  "97ab22d444ff3a30ec7ac54dd51b52eb6af8bc86679122c4d670be498efd8eb7",
         x86_64_linux: "20ffe0ce67642d8e24092ec0e63d7ae0c3108c8aaf804f929066a63f583cf7cf"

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
