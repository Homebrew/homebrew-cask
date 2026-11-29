cask "font-aksara-bali-galang" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/aksarabaligalang/AksaraBaliGalang-Regular.ttf"
  name "Aksara Bali Galang"
  desc "Typeface for the Balinese script with Graphite shaping"
  homepage "https://fonts.google.com/specimen/Aksara+Bali+Galang"

  font "AksaraBaliGalang-Regular.ttf"

  zap :not_required
end
