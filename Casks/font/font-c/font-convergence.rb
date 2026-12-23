cask "font-convergence" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/convergence/Convergence-Regular.ttf"
  name "Convergence"
  desc "Sans serif typeface by Nicolás Silva and John Vargas Beltrán"
  homepage "https://fonts.google.com/specimen/Convergence"

  font "Convergence-Regular.ttf"

  zap :not_required
end
