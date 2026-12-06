cask "font-questrial" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/questrial/Questrial-Regular.ttf"
  name "Questrial"
  desc "Geometric sans serif typeface by Joe Prince and Laura Meseguer"
  homepage "https://fonts.google.com/specimen/Questrial"

  font "Questrial-Regular.ttf"

  zap :not_required
end
