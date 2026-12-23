cask "copilot-language-server" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.583.0"
  sha256 arm:          "66c6cda6a3468078de801034f46bf991bb6d845ed16d4831b5495d8aa077517f",
         intel:        "d1fc2ef0f9112220299f6377ec86f8d2d4676284592504726549cee08fca5c1c",
         arm64_linux:  "416a13c342826eba40ddfc27f9c3fa4f147336e0bf12bcc790b4eb0ab9851172",
         x86_64_linux: "cbd6474a0c386c015c8d700bf022d147d011f32285cbd4768917bd6bd7d06bb9"

  url "https://github.com/github/copilot-language-server-release/releases/download/#{version}/copilot-language-server-#{os}-#{arch}-#{version}.zip"
  name "GitHub Copilot Language Server"
  desc "Language Server Protocol server for GitHub Copilot"
  homepage "https://github.com/github/copilot-language-server-release"

  binary "copilot-language-server"

  zap :not_required
end
