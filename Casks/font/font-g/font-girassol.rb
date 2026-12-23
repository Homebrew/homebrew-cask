cask "font-girassol" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/girassol/Girassol-Regular.ttf"
  name "Girassol"
  desc "Old-style serif display typeface by Liam Spradlin"
  homepage "https://fonts.google.com/specimen/Girassol"

  font "Girassol-Regular.ttf"

  zap :not_required
end
