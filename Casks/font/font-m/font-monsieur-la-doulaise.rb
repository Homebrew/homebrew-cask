cask "font-monsieur-la-doulaise" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/monsieurladoulaise/MonsieurLaDoulaise-Regular.ttf"
  name "Monsieur La Doulaise"
  desc "Formal script typeface by Sudtipos"
  homepage "https://fonts.google.com/specimen/Monsieur+La+Doulaise"

  font "MonsieurLaDoulaise-Regular.ttf"

  zap :not_required
end
