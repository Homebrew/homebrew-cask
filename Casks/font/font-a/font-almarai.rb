cask "font-almarai" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/almarai"
  name "Almarai"
  desc "Neo-grotesque sans serif typeface for Arabic and Latin"
  homepage "https://fonts.google.com/specimen/Almarai"

  font "Almarai-Bold.ttf"
  font "Almarai-ExtraBold.ttf"
  font "Almarai-Light.ttf"
  font "Almarai-Regular.ttf"

  zap :not_required
end
