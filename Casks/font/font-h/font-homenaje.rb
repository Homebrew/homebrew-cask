cask "font-homenaje" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/homenaje/Homenaje-Regular.ttf"
  name "Homenaje"
  desc "Geometric sans serif typeface"
  homepage "https://fonts.google.com/specimen/Homenaje"

  font "Homenaje-Regular.ttf"

  zap :not_required
end
