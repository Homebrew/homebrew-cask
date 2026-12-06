cask "font-alata" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/alata/Alata-Regular.ttf"
  name "Alata"
  desc "Geometric sans serif typeface by Spyros Zevelakis and Eben Sorkin"
  homepage "https://fonts.google.com/specimen/Alata"

  font "Alata-Regular.ttf"

  zap :not_required
end
