cask "font-nerko-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/nerkoone/NerkoOne-Regular.ttf"
  name "Nerko One"
  desc "Brush script typeface by Nermin Kahrimanovic"
  homepage "https://fonts.google.com/specimen/Nerko+One"

  font "NerkoOne-Regular.ttf"

  zap :not_required
end
