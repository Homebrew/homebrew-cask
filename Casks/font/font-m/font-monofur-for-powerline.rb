cask "font-monofur-for-powerline" do
  version :latest
  sha256 :no_check

  url "https://github.com/powerline/fonts.git",
      branch:    "master",
      only_path: "Monofur"
  name "monofur for Powerline"
  desc "Monospaced monofur typeface with Powerline status line symbols"
  homepage "https://github.com/powerline/fonts/tree/master/Monofur"

  font "Monofur Bold for Powerline.ttf"
  font "Monofur Italic for Powerline.ttf"
  font "Monofur for Powerline.ttf"

  zap :not_required
end
