cask "font-goblin-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/goblinone/GoblinOne.ttf"
  name "Goblin One"
  desc "Wood type-inspired display typeface by Riccardo De Franceschi"
  homepage "https://fonts.google.com/specimen/Goblin+One"

  font "GoblinOne.ttf"

  zap :not_required
end
