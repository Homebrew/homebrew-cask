cask "font-noto-sans-mono" do
  version "2.015"
  sha256 "0ae8a469e7a4bcd2be9c340c3327c8caeb8455bc28d708a70ec3a7a824b8d455"

  url "https://github.com/notofonts/latin-greek-cyrillic/releases/download/NotoSansMono-v#{version}/NotoSansMono-v#{version}.zip"
  name "Noto Sans Mono"
  desc "Monospaced Noto typeface for Latin, Greek and Cyrillic"
  homepage "https://notofonts.github.io/"

  livecheck do
    url :url
    regex(/^NotoSansMono-v?(\d+(?:\.\d+)+)$/i)
  end

  font "NotoSansMono/unhinted/variable-ttf/NotoSansMono[wdth,wght].ttf"

  zap :not_required
end
