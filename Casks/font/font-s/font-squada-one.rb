cask "font-squada-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/squadaone/SquadaOne-Regular.ttf"
  name "Squada One"
  desc "Grotesque sans serif display typeface by Joe Prince"
  homepage "https://fonts.google.com/specimen/Squada+One"

  font "SquadaOne-Regular.ttf"

  zap :not_required
end
