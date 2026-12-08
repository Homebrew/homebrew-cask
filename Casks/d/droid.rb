cask "droid" do
  arch arm: "arm64", intel: "x64"

  version "1.29.0"
  sha256 arm:   "0eafa4afcd27b3ea679aebe5294fad871300c55ba5f61ebd01d0ab9d688442cc",
         intel: "da1119d597b4937fe327f565ed5fc359c8bf8e97f155546626432653eb4510fc"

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
