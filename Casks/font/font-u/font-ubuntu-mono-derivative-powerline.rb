cask "font-ubuntu-mono-derivative-powerline" do
  version :latest
  sha256 :no_check

  url "https://github.com/powerline/fonts.git",
      branch:    "master",
      only_path: "UbuntuMono"
  name "Ubuntu Mono derivative Powerline"
  desc "Ubuntu Mono with Powerline status line symbols"
  homepage "https://github.com/powerline/fonts/tree/master/UbuntuMono"

  font "Ubuntu Mono derivative Powerline Bold Italic.ttf"
  font "Ubuntu Mono derivative Powerline Bold.ttf"
  font "Ubuntu Mono derivative Powerline Italic.ttf"
  font "Ubuntu Mono derivative Powerline.ttf"

  zap :not_required
end
