cask "font-akaya-telivigala" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/akayatelivigala/AkayaTelivigala-Regular.ttf"
  name "Akaya Telivigala"
  desc "Upright script display typeface for Telugu and Latin"
  homepage "https://fonts.google.com/specimen/Akaya+Telivigala"

  font "AkayaTelivigala-Regular.ttf"

  zap :not_required
end
