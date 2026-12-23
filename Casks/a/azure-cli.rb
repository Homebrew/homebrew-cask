cask "azure-cli" do
  arch arm: "arm64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  version "2.94.1"
  sha256 arm:          "e2cdfe5e6bad8d9bfdd801e80d54c33e4e56d53c9412b9ffc139b6ac6cf0051f",
         intel:        "456420ec5b18c4ebb2b39d29d62623f5653f94f49ecda797223e0ea5f999ffef",
         arm64_linux:  "fc644ddb7a5539c710985d4beb22942b9acfab866799107ab41db6935ffb2fb2",
         x86_64_linux: "f3b8624cf39ad26ce85d5c80a34d791992af42431878145caee1de6fb08fa933"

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
