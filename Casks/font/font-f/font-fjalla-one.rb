cask "font-fjalla-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/fjallaone/FjallaOne-Regular.ttf"
  name "Fjalla One"
  desc "Grotesque sans serif typeface by Sorkin Type and Irina Smirnova"
  homepage "https://fonts.google.com/specimen/Fjalla+One"

  font "FjallaOne-Regular.ttf"

  zap :not_required
end
