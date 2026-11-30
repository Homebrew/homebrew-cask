cask "font-kumar-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/kumarone/KumarOne-Regular.ttf"
  name "Kumar One"
  desc "Modern-face serif display typeface for Gujarati and Latin"
  homepage "https://fonts.google.com/specimen/Kumar+One"

  font "KumarOne-Regular.ttf"

  zap :not_required
end
