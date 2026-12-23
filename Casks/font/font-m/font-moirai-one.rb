cask "font-moirai-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/moiraione/MoiraiOne-Regular.ttf"
  name "Moirai One"
  desc "Display typeface for Korean and Latin"
  homepage "https://fonts.google.com/specimen/Moirai+One"

  font "MoiraiOne-Regular.ttf"

  zap :not_required
end
