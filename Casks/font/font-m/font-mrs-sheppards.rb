cask "font-mrs-sheppards" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/mrssheppards/MrsSheppards-Regular.ttf"
  name "Mrs Sheppards"
  desc "Brush script typeface by Sudtipos"
  homepage "https://fonts.google.com/specimen/Mrs+Sheppards"

  font "MrsSheppards-Regular.ttf"

  zap :not_required
end
