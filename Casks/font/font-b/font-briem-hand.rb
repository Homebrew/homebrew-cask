cask "font-briem-hand" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/briemhand/BriemHand%5Bwght%5D.ttf"
  name "Briem Hand"
  desc "Handwriting typeface by Gunnlaugur SE Briem"
  homepage "https://fonts.google.com/specimen/Briem+Hand"

  font "BriemHand[wght].ttf"

  zap :not_required
end
