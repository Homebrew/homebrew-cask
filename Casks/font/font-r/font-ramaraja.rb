cask "font-ramaraja" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/ramaraja/Ramaraja-Regular.ttf"
  name "Ramaraja"
  desc "Old-style serif typeface for Telugu and Latin"
  homepage "https://fonts.google.com/specimen/Ramaraja"

  font "Ramaraja-Regular.ttf"

  zap :not_required
end
