cask "font-itim" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/itim/Itim-Regular.ttf"
  name "Itim"
  desc "Brush script typeface for Thai and Latin"
  homepage "https://fonts.google.com/specimen/Itim"

  font "Itim-Regular.ttf"

  zap :not_required
end
