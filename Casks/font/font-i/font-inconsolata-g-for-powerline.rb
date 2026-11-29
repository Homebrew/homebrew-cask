cask "font-inconsolata-g-for-powerline" do
  version :latest
  sha256 :no_check

  url "https://github.com/powerline/fonts.git",
      branch:    "master",
      only_path: "Inconsolata-g"
  name "Inconsolata-g for Powerline"
  desc "Inconsolata-g with Powerline status line symbols"
  homepage "https://github.com/powerline/fonts/tree/master/Inconsolata-g"

  font "Inconsolata-g for Powerline.otf"

  zap :not_required
end
