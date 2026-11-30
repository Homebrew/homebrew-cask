cask "grok-build" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "1.0.96"
  sha256 arm:          "09f783e9e5e3049ffd177493e3ba89e7c9686dfac47bdc5000bdf205d6880531",
         intel:        "8e338716666246545118ada68cfa4ead57c6b446b4164e0d6e7380f835322b8e",
         arm64_linux:  "e44b17079643f56ea424c2f9f54c51f89a767d02769ee1b6a23571177e72a4ea",
         x86_64_linux: "1b4b99dd057eed06065988c046f3045bb3da27f698cc9a2e5d1f934b08f5ea1f"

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
