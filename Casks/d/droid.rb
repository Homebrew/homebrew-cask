cask "droid" do
  arch arm: "arm64", intel: "x64"

  version "1.28.0"
  sha256 arm:   "fcbbad82ab2c58f5fc25d2867fa177276f7883eefe0db8d29dae6a08f60cb15b",
         intel: "0b71bacbcbd6102afad0055773ab01b55d2abe0ce57afe437a66f1da9ff5c02a"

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
