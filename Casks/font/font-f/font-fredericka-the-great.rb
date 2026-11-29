cask "font-fredericka-the-great" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/frederickathegreat/FrederickatheGreat-Regular.ttf"
  name "Fredericka the Great"
  desc "Didone serif display typeface by Tart Workshop"
  homepage "https://fonts.google.com/specimen/Fredericka+the+Great"

  font "FrederickatheGreat-Regular.ttf"

  zap :not_required
end
