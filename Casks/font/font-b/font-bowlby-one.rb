cask "font-bowlby-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/bowlbyone/BowlbyOne-Regular.ttf"
  name "Bowlby One"
  desc "Grotesque sans serif display typeface by Vernon Adams"
  homepage "https://fonts.google.com/specimen/Bowlby+One"

  font "BowlbyOne-Regular.ttf"

  zap :not_required
end
