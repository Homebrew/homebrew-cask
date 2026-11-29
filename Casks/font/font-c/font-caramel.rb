cask "font-caramel" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/caramel/Caramel-Regular.ttf"
  name "Caramel"
  desc "Hand-lettered script with alternate forms and stylistic sets"
  homepage "https://fonts.google.com/specimen/Caramel"

  font "Caramel-Regular.ttf"

  zap :not_required
end
