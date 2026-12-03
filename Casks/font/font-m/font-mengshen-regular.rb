cask "font-mengshen-regular" do
  version "2.0.2"
  sha256 "449c8358a205a3883ff98e832512e5f0a2db516d53cf61e1e355eff0279932c2"

  url "https://github.com/MaruTama/Mengshen-pinyin-font/releases/download/v#{version}/Mengshen-HanSerif.ttf"
  name "Mengshen Pinyin"
  name "萌神拼音"
  desc "Chinese typeface with pinyin pronunciation guides"
  homepage "https://github.com/MaruTama/Mengshen-pinyin-font"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  font "Mengshen-HanSerif.ttf"

  zap :not_required
end
