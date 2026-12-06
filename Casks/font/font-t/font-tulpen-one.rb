cask "font-tulpen-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/tulpenone/TulpenOne-Regular.ttf"
  name "Tulpen One"
  desc "Geometric sans serif display typeface by Naima Ben Ayed"
  homepage "https://fonts.google.com/specimen/Tulpen+One"

  font "TulpenOne-Regular.ttf"

  zap :not_required
end
