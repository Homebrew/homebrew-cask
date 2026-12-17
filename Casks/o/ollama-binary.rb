cask "ollama-binary" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"
  url_end = on_system_conditional macos: ".tgz", linux: "-#{arch}.tar.zst"

  version "0.40.23"
  sha256 arm:          "db9a87f4340ab65a2231d728f15a44cb63532c6882994dc3bdb16469e53093ed",
         intel:        "db9a87f4340ab65a2231d728f15a44cb63532c6882994dc3bdb16469e53093ed",
         arm64_linux:  "8e390d3bc05f75e48eedc23f26d169de84f820c121c05e63f33ce34e296502a9",
         x86_64_linux: "fbf188459b018a528cfac8b6b0c084bf090999a4d68e7508d74cc714b30b5963"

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
