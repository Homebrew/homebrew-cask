cask "ollama-binary" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"
  url_end = on_system_conditional macos: ".tgz", linux: "-#{arch}.tar.zst"

  version "0.40.22"
  sha256 arm:          "52d17a0e4611b998c30aab437361a93503e0a9d0c9dc89e8f7eec21794aaa042",
         intel:        "52d17a0e4611b998c30aab437361a93503e0a9d0c9dc89e8f7eec21794aaa042",
         arm64_linux:  "4bb660af9bfc4314f88ee6645860b95c261be56a1c8eaf1614cc97330dbaad1a",
         x86_64_linux: "6145ff43ff5238ad5ff4ddec271f45ab87e6f068dd6be8c288b95417e78c4bc2"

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
