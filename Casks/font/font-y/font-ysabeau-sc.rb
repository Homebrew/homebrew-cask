cask "font-ysabeau-sc" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/ysabeausc/YsabeauSC%5Bwght%5D.ttf"
  name "Ysabeau SC"
  desc "Humanist sans serif typeface with small capitals"
  homepage "https://fonts.google.com/specimen/Ysabeau+SC"

  font "YsabeauSC[wght].ttf"

  zap :not_required
end
