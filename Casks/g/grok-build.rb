cask "grok-build" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "2.0.31"
  sha256 arm:          "f2bcda2e0fa5c9a0606d3e52f75ffe0956ee2c999265bbe5273b42c9e0cbf5c0",
         intel:        "456d45b25db31e9e6ff8213c37c5d1bf81b79467b6ac039e38d57063c8ffa830",
         arm64_linux:  "a862c2ddf80a818b03730a5077725f46fbe5cc1d1869e0194ceececde086ffc1",
         x86_64_linux: "096dcc26c625c745dc045761b5ca3025c2c95b954f049af1de4b4af6ec6287fc"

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
