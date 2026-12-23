cask "grok-build" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "2.0.25"
  sha256 arm:          "56a61d1d2a0636ef581fa187f9e1eaf13d707576035c8bfb06453c6737428ad6",
         intel:        "f446db804e8bf2384a7cdb6d72dbd1c0974f1cdb677ecaf03e68e9eba9c20bc9",
         arm64_linux:  "c44083e5302bb9eae96ab6d2a8b6509d26e871dec356832dd3e60c4cbf7f4f0e",
         x86_64_linux: "beab55874d800d0c12946f349f2508e83c64cf4773c03f377611dafcf30e6f6f"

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
