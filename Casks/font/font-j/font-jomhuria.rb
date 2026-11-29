cask "font-jomhuria" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/jomhuria/Jomhuria-Regular.ttf"
  name "Jomhuria"
  desc "Venetian serif display typeface for Arabic and Latin"
  homepage "https://fonts.google.com/specimen/Jomhuria"

  font "Jomhuria-Regular.ttf"

  zap :not_required
end
