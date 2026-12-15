cask "copilot-language-server" do
  arch arm: "arm64", intel: "x64"
  os macos: "darwin", linux: "linux"

  version "1.580.3"
  sha256 arm:          "8d97fb8ab6fefa7b571a6906d61268c4a818ee4ba231db118d5bcfe8b8ea3980",
         intel:        "7bbb7a3a0c66d42902401c950f53ca89b417a42ffb0d726162e74c84b950f942",
         arm64_linux:  "42b1ce6ff6dda6599af528e8fc9d6c5bdf6c26a0aa9cd84def8e7821512e6483",
         x86_64_linux: "dda17950b58f0a0fcb6061699ed4415877b6c44699970eebd4369f7d906f7655"

  url "https://github.com/github/copilot-language-server-release/releases/download/#{version}/copilot-language-server-#{os}-#{arch}-#{version}.zip"
  name "GitHub Copilot Language Server"
  desc "Language Server Protocol server for GitHub Copilot"
  homepage "https://github.com/github/copilot-language-server-release"

  binary "copilot-language-server"

  zap :not_required
end
