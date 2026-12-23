cask "font-seymour-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/seymourone/SeymourOne-Regular.ttf"
  name "Seymour One"
  desc "Grotesque sans serif typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Seymour+One"

  font "SeymourOne-Regular.ttf"

  zap :not_required
end
