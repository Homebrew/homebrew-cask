cask "font-sansita-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/sansitaone/SansitaOne-Regular.ttf"
  name "Sansita One"
  desc "Heavy display typeface with calligraphic lowercase letters"
  homepage "https://fonts.google.com/specimen/Sansita+One"

  font "SansitaOne-Regular.ttf"

  zap :not_required
end
