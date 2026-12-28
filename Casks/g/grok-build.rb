cask "grok-build" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "2.0.30"
  sha256 arm:          "c540a71ae0539bf6034e53a092297fef7ad11afe283ae9f360566bc37a5ccb5c",
         intel:        "17164b6a7ad22da66d9d4e34545471136b4da0955f654f4413454e1c88e2353c",
         arm64_linux:  "4206a2e45693e1f7514729f451a1142b3881e929be551e41a5bcc9e9c9d23fea",
         x86_64_linux: "7e4411b49dbf6d89a1dac104220e8fb6fd37c19b6d65397fbf16756db287db95"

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
