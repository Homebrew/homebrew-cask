cask "tavotto" do
  arch arm: "macOS", intel: "macOS-Intel"

  version "1.0.2"
  sha256 arm:   "09344c483db0d4518280e3914b81ccb33eb72c764666a6808a732fdc9a1ed29a",
         intel: "aaae00cd9340052353f8b3b78ce5aaa5ec374a333ca54f03e95fa12a2684eb49"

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
