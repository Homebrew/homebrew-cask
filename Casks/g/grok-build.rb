cask "grok-build" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "1.0.97"
  sha256 arm:          "0b42371fb80db63b310a90cfef4ddcdab960dcaaae8ee6a7d23e7d18e190ecd1",
         intel:        "da7de5e7f1f1c6bace0b1f1f75b95f889ebd8c4069a1dff1ca7b86d755c6a22b",
         arm64_linux:  "0185afc76a8e026bbb886ba031458e22053a836e22920b01ba81a87005e126dd",
         x86_64_linux: "35a69ef3d4d480e5c4cae199fe07c39eaa9610cf7a6b5227d77a22f4a2b50270"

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
