cask "ollama-binary" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"
  url_end = on_system_conditional macos: ".tgz", linux: "-#{arch}.tar.zst"

  version "0.40.20"
  sha256 arm:          "67fb8a3df48a0ebf7467c4d1fc25907ba83b9baa31db9954776d6940e7b427b0",
         intel:        "67fb8a3df48a0ebf7467c4d1fc25907ba83b9baa31db9954776d6940e7b427b0",
         arm64_linux:  "1d04e79690487c124b82b330156b319d84b8220d3f72d324c4759cffb4f3ceb5",
         x86_64_linux: "69b6063f8c403b813da7c8f910766dba99839343937b12f0477c8c88989ca059"

  on_macos do
    conflicts_with cask: "ollama-app"
    depends_on macos: :sonoma

    binary "ollama"
  end
  on_linux do
    binary "bin/ollama"
  end

  url "https://github.com/ollama/ollama/releases/download/v#{version}/ollama-#{os}#{url_end}"
  name "Ollama"
  desc "Get up and running with large language models locally"
  homepage "https://ollama.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  zap trash: "~/.ollama"
end
