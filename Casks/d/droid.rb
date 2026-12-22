cask "droid" do
  arch arm: "arm64", intel: "x64"

  version "1.39.0"
  sha256 arm:   "fc92a36af363aa77051a0693c3a986177e62c2a24c8406aded58f6aa14951ef4",
         intel: "c3436181edad5e672422d5d4192cc0e1d07ff6365999f3ec2e21120fd4be2948"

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
