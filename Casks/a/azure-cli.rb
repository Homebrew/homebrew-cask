cask "azure-cli" do
  arch arm: "arm64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "2.94.0"
  sha256 arm:          "c11cd80b00dac743555a0b10774216895ddb797d5aa2986a425bfd6ec985d2ae",
         intel:        "ddb15676f52c0b9615fdf6dc11305eac633dbeb0965c3b55a95f68a2864aae14",
         arm64_linux:  "1e1f7d8abcb1bf3eafbdf70b4a4777cd2939e970e85ea0672da41987a5136c87",
         x86_64_linux: "1c9e2a1386202bc276214fb6bd292f2bc77d42b3de2af524b2e79e149781eec4"

  url "https://github.com/Azure/azure-cli/releases/download/azure-cli-#{version}/azure-cli-#{version}-#{os}-#{arch}.tar.gz"
  name "Azure CLI"
  desc "Microsoft Azure CLI 2.0"
  homepage "https://docs.microsoft.com/cli/azure/overview"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on formula: "python@3.14"

  binary "bin/az"
  bash_completion "completions/bash/az"
  zsh_completion "completions/zsh/_az"
  fish_completion "completions/fish/az.fish"

  zap trash: "~/.azure"
end
