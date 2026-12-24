cask "droid" do
  arch arm: "arm64", intel: "x64"

  version "1.41.0"
  sha256 arm:   "f567da7448762992fa98a7ce749087188be9f4ac403aa1554d4af95ca06447a5",
         intel: "267c350b8af869e601f5718655b2dabc77d1f315a4237d05d71df1502a01228e"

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
