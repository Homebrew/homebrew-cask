cask "fractal-bot" do
  version "3.01.01"
  sha256 "eee718f1f25fcf28110f2c5acc2952dfc2308d02919f2d563b7ebe00a3bea4bb"

  url "https://www.fractalaudio.com/downloads/fractal-bot/Fractal-Bot-Mac-v#{version.tr(".", "p")}.dmg"
  name "Fractal Bot"
  desc "Send and receive data to and from your Fractal Audio Systems products"
  homepage "https://www.fractalaudio.com/fractal-bot/"

  livecheck do
    url :homepage
    regex(/Version\s*(\d+(?:\.\d+)+).*?\.dmg/i)
  end

  depends_on :macos

  app "Fractal-Bot.app"

  zap trash: [
    "~/Library/Application Support/Fractal Audio/Fractal-Bot",
    "~/Library/Caches/com.fractalaudio.fractalbot",
    "~/Library/HTTPStorages/com.fractalaudio.fractalbot",
  ]
end
