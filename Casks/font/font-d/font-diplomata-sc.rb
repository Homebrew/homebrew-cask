cask "font-diplomata-sc" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/diplomatasc/DiplomataSC-Regular.ttf"
  name "Diplomata SC"
  desc "Didone serif display typeface with small capitals"
  homepage "https://fonts.google.com/specimen/Diplomata+SC"

  font "DiplomataSC-Regular.ttf"

  zap :not_required
end
