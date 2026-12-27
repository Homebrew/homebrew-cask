cask "tavotto" do
  arch arm: "macOS", intel: "macOS-Intel"

  version "1.1.0"
  sha256 arm:   "d8973b19678b569ac9b11ec13ded4d36e5b176b78f618c2aed38122ed7dd5640",
         intel: "cfba31e79085cfd499a895f4a67c10991d2789f92e8d91e9a94f9767add931f6"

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
