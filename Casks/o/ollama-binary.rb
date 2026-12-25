cask "ollama-binary" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"
  url_end = on_system_conditional macos: ".tgz", linux: "-#{arch}.tar.zst"

  version "0.40.26"
  sha256 arm:          "9398294c675959cbe0e01aa87682dc01efd36a38d307eaa7ce1ba4bae040ab3c",
         intel:        "9398294c675959cbe0e01aa87682dc01efd36a38d307eaa7ce1ba4bae040ab3c",
         arm64_linux:  "9be76f2e6c315b9d60b4a4bdcf6620e91bb742ab238f0daffb71a4c8e110aaaa",
         x86_64_linux: "af4d3fd9162092b20626fcf1c28903d45fffe4b32a58a10343121467122a802d"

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
