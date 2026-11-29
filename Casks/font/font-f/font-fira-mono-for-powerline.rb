cask "font-fira-mono-for-powerline" do
  version :latest
  sha256 :no_check

  url "https://github.com/powerline/fonts.git",
      branch:    "master",
      only_path: "FiraMono"
  name "Fira Mono for Powerline"
  desc "Fira Mono with Powerline status line symbols"
  homepage "https://github.com/powerline/fonts/tree/master/FiraMono"

  font "FuraMono-Bold Powerline.otf"
  font "FuraMono-Medium Powerline.otf"
  font "FuraMono-Regular Powerline.otf"

  zap :not_required
end
