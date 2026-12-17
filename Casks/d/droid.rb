cask "droid" do
  arch arm: "arm64", intel: "x64"

  version "1.36.0"
  sha256 arm:   "608185205e8fa3956c7409035bc768f979fdcf8b708739461469c43127c1dcaa",
         intel: "5fe5937fa9782640d77a962a4b5455ca3b8593aaa02a22fdd64fa515af1effc9"

  url "https://downloads.factory.ai/factory-cli/releases/#{version}/darwin/#{arch}/droid"
  name "Droid"
  desc "AI-powered software engineering agent by Factory"
  homepage "https://docs.factory.ai/cli/getting-started/overview"

  livecheck do
    url "https://downloads.factory.ai/factory-cli/LATEST"
    regex(/v?(\d+(?:\.\d+)+)/i)
  end

  auto_updates true
  depends_on formula: "ripgrep"
  depends_on :macos

  binary "droid"

  zap trash: [
    "~/.factory",
    "~/.local/bin/droid",
  ]
end
