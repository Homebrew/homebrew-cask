cask "font-ark-pixel-16px-monospaced" do
  version "2026.09.01"
  sha256 "3b6ac7a9a44f202207603390cbc78cb5a7d18c10c126b4cae5b0be9235eceaaf"

  url "https://github.com/TakWolf/ark-pixel-font/releases/download/#{version}/ark-pixel-font-16px-monospaced-otf-v#{version}.zip"
  name "Ark Pixel 16px Monospaced"
  desc "Monospaced East Asian pixel font on a 16-pixel grid"
  homepage "https://github.com/TakWolf/ark-pixel-font"

  deprecate! date: "2026-09-26", because: :discontinued

  font "ark-pixel-16px-monospaced-ja.otf"
  font "ark-pixel-16px-monospaced-ko.otf"
  font "ark-pixel-16px-monospaced-latin.otf"
  font "ark-pixel-16px-monospaced-zh_cn.otf"
  font "ark-pixel-16px-monospaced-zh_hk.otf"
  font "ark-pixel-16px-monospaced-zh_tr.otf"
  font "ark-pixel-16px-monospaced-zh_tw.otf"

  zap :not_required
end
