cask "tavotto" do
  arch arm: "macOS", intel: "macOS-Intel"

  version "1.0.1"
  sha256 arm:   "1de63c60f45bc82f53a78f2fc8337d6d6f6a365a70581fa356d89ca9c4fc1421",
         intel: "79693007b7042f009a0241ec25b392491afe0dd55312c86d592b297f6ac23cd1"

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
