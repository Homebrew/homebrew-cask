cask "tavotto" do
  arch arm: "macOS", intel: "macOS-Intel"

  version "1.0.3"
  sha256 arm:   "4df87dec7a45583e4ed422b3ef109f9a1296c1db0b0547c93f30e6682240852b",
         intel: "c77a90fe20105e3055944bc2296214a95af05e57b595770332a83cd82a0a326d"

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
        "~/Library/Application Support/com.tavotto.tavotto",
        "~/Library/Caches/com.tavotto.tavotto",
        "~/Library/Logs/com.tavotto.tavotto",
        "~/Library/WebKit/com.tavotto.tavotto",
      ],
      rmdir: "~/Library/Application Support/Tavotto"
end
