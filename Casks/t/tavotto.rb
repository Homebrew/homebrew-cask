cask "tavotto" do
  arch arm: "macOS", intel: "macOS-Intel"

  version "1.0.0"
  sha256 arm:   "7f66ed626303929835f54bffab280eac9ac4cb81b6d419cdf764fafd7b967cbe",
         intel: "369e189bf4602303942c64652b5aa77bbd838c32a4bdf809a33bfe6d60407f37"

  on_arm do
    depends_on macos: :sonoma
  end
  on_intel do
    depends_on macos: :sequoia
  end

  url "https://github.com/Tavotto/Tavotto/releases/download/v#{version}/Tavotto-#{version}-#{arch}.dmg"
  name "Tavotto"
  desc "Scientific figure editor"
  homepage "https://www.tavotto.com/"

  auto_updates true

  app "Tavotto.app"

  zap trash: [
    "~/Library/Caches/com.tavotto.tavotto",
    "~/Library/Logs/com.tavotto.tavotto",
  ]
end
