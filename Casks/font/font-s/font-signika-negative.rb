cask "font-signika-negative" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/signikanegative/SignikaNegative%5Bwght%5D.ttf"
  name "Signika Negative"
  desc "Humanist sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Signika+Negative"

  font "SignikaNegative[wght].ttf"

  zap :not_required
end
