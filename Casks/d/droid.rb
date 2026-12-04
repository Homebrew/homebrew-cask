cask "droid" do
  arch arm: "arm64", intel: "x64"

  version "1.27.0"
  sha256 arm:   "88ce63e939c2b59de7c1b8ca35de4d57745ff5ba5eeec3701322314ea5944d9d",
         intel: "a9c80f216e44a3dccec7a64cbd06c687563ebae741772bab268428f1d46a31b8"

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
