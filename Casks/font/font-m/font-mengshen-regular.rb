cask "font-mengshen-regular" do
  version "3.1.0"
  sha256 "0c1f8bb19a102be3c5ee6e24f6785532cc981c1e189c42d26c141738a72c14dd"

  url "https://github.com/MaruTama/Mengshen-pinyin-font/releases/download/v#{version}/Mengshen-Serif.ttf"
  name "Mengshen Pinyin"
  name "萌神拼音"
  desc "Chinese typeface with pinyin pronunciation guides"
  homepage "https://github.com/MaruTama/Mengshen-pinyin-font"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  font "Mengshen-Serif.ttf"

  zap :not_required
end
