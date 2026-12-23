cask "font-twinkle-star" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/twinklestar/TwinkleStar-Regular.ttf"
  name "Twinkle Star"
  desc "Handwriting typeface with cursive and informal children’s lettering"
  homepage "https://fonts.google.com/specimen/Twinkle+Star"

  font "TwinkleStar-Regular.ttf"

  zap :not_required
end
