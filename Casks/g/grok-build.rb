cask "grok-build" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "1.0.104"
  sha256 arm:          "c7e41cfa17ff46bc7098e52cb5f820fb29bac48e8e99b5aba245da1edc7a4a1b",
         intel:        "0296742c7293efc6565553421188e4045fed919481dfdbc229307416fc1ce641",
         arm64_linux:  "001c0e0e1cafe59eebc10fee070037efe3df2b96484e50e502671c7f5a88391d",
         x86_64_linux: "04d1d6192c3e9f0f3ae1b646444309d79e6fa9ec02bbcc7ba57f384b8d0406b1"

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
