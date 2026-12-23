cask "font-ark-pixel-16px-proportional" do
  version "2026.09.01"
  sha256 "7b52b5e5405fe8e37dd59feb8a455b63f820de00aabb3ff532419bebf233a8d3"

  url "https://github.com/TakWolf/ark-pixel-font/releases/download/#{version}/ark-pixel-font-16px-proportional-otf-v#{version}.zip"
  name "Ark Pixel 16px Proportional"
  desc "Proportional East Asian pixel font on a 16-pixel grid"
  homepage "https://github.com/TakWolf/ark-pixel-font"

  deprecate! date: "2026-09-26", because: :discontinued

  font "ark-pixel-16px-proportional-ja.otf"
  font "ark-pixel-16px-proportional-ko.otf"
  font "ark-pixel-16px-proportional-latin.otf"
  font "ark-pixel-16px-proportional-zh_cn.otf"
  font "ark-pixel-16px-proportional-zh_hk.otf"
  font "ark-pixel-16px-proportional-zh_tr.otf"
  font "ark-pixel-16px-proportional-zh_tw.otf"

  zap :not_required
end
