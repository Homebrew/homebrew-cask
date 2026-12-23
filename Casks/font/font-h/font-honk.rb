cask "font-honk" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/honk/Honk%5BMORF%2CSHLN%5D.ttf"
  name "Honk"
  desc "Colour display typeface inspired by video game lettering"
  homepage "https://fonts.google.com/specimen/Honk"

  font "Honk[MORF,SHLN].ttf"

  zap :not_required
end
