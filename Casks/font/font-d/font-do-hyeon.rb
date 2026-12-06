cask "font-do-hyeon" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/dohyeon/DoHyeon-Regular.ttf"
  name "Do Hyeon"
  desc "Squarish sans serif typeface for Korean and Latin"
  homepage "https://fonts.google.com/specimen/Do+Hyeon"

  font "DoHyeon-Regular.ttf"

  zap :not_required
end
