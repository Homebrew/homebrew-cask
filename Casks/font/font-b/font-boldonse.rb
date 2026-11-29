cask "font-boldonse" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/boldonse/Boldonse-Regular.ttf"
  name "Boldonse"
  desc "Grotesque sans serif display typeface by Universitype"
  homepage "https://fonts.google.com/specimen/Boldonse"

  font "Boldonse-Regular.ttf"

  zap :not_required
end
