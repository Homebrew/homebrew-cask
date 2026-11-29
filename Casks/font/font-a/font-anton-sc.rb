cask "font-anton-sc" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/antonsc/AntonSC-Regular.ttf"
  name "Anton SC"
  desc "Neo-grotesque sans serif typeface with small capitals"
  homepage "https://fonts.google.com/specimen/Anton+SC"

  font "AntonSC-Regular.ttf"

  zap :not_required
end
