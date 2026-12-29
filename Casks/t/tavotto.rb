cask "tavotto" do
  arch arm: "macOS", intel: "macOS-Intel"

  version "1.1.1"
  sha256 arm:   "6914f0b72565346bf1ab76f1db70b827c81a2110ef0b772e615dd708ef2c6d14",
         intel: "c2ae246d4048b0e4dd58e014c15ed1cf4b7fcb371d59dc24848b645de7fca292"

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
