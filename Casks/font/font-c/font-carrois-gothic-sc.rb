cask "font-carrois-gothic-sc" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/carroisgothicsc/CarroisGothicSC-Regular.ttf"
  name "Carrois Gothic SC"
  desc "Neo-grotesque sans serif typeface with small capitals"
  homepage "https://fonts.google.com/specimen/Carrois+Gothic+SC"

  font "CarroisGothicSC-Regular.ttf"

  zap :not_required
end
