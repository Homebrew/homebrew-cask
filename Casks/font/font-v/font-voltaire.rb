cask "font-voltaire" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/voltaire/Voltaire-Regular.ttf"
  name "Voltaire"
  desc "Grotesque sans serif typeface by Yvonne Schüttler"
  homepage "https://fonts.google.com/specimen/Voltaire"

  font "Voltaire-Regular.ttf"

  zap :not_required
end
