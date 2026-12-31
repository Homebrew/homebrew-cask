cask "font-maple-mono" do
  version "8.0"
  sha256 "416086c287cf43060ddfc4ba59a481e991a6fb1009e3c2baac8c84dbc543e797"

  url "https://github.com/subframe7536/Maple-font/releases/download/v#{version}/MapleMono-VF.zip"
  name "Maple Mono"
  desc "Monospaced coding font with programming ligatures"
  homepage "https://font.subf.dev/en/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-beta\d+)?)$/i)
    strategy :github_latest
  end

  font "MapleMono-Italic[wght].ttf"
  font "MapleMono[wght].ttf"

  zap :not_required
end
