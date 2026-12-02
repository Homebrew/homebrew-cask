cask "grok-build" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "1.0.98"
  sha256 arm:          "24f2280ab78d679b0cee09d3714845ca466034f8a8ec95b061f33ba12b7c3351",
         intel:        "ecef42ef000123b5360c348ac9ae1db72882756180f0c9fbdab1e9a55a16977d",
         arm64_linux:  "3b8c74a2131245730738765e2a15699f594f067e74cfd4121352062cd4915a20",
         x86_64_linux: "60e9ae9afbe0f06ed154877593a31a26460b6bc61374ebab1ec1009261c5b0aa"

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
