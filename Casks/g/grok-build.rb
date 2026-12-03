cask "grok-build" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "1.0.100"
  sha256 arm:          "e35c309dcda56476eb8866ed1e675e17b0d461a14d917734384ee368683ca68b",
         intel:        "f6764ee9cf4e02afd0943c77fb77c68aa65973353021d639601720a2f9c9d576",
         arm64_linux:  "a23eaf7042b7858cecd01435e08e8bf5ffcfffc2e05325e68e2c9bfa10a111bd",
         x86_64_linux: "0d124621fd4e6fa9267fb9983779c037d9df0a4b47b0acc23724c9cae5924cba"

  url "https://x.ai/cli/grok-#{version}-#{os}-#{arch}"
  name "Grok Build"
  desc "Extensible coding agent for the terminal"
  homepage "https://x.ai/build", browsed: "2026-08-13"

  livecheck do
    url "https://x.ai/cli/stable"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  binary "grok-#{version}-#{os}-#{arch}", target: "grok"
  binary "grok-#{version}-#{os}-#{arch}", target: "agent"
  generate_completions_from_executable "grok-#{version}-#{os}-#{arch}", "completions", base_name: "grok"

  zap rmdir: "~/.grok"
end
