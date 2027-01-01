cask "font-maple-mono" do
  version "8.1"
  sha256 "e9c35334e5e68894d26331794df29c8e80cd57b939e47b7a6507916094eb3624"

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
