cask "font-numans" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/numans/Numans-Regular.ttf"
  name "Numans"
  desc "Sans serif typeface by Jovanny Lemonad"
  homepage "https://fonts.google.com/specimen/Numans"

  font "Numans-Regular.ttf"

  zap :not_required
end
