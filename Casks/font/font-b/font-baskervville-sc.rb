cask "font-baskervville-sc" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/baskervvillesc/BaskervvilleSC%5Bwght%5D.ttf"
  name "Baskervville SC"
  desc "Transitional serif typeface with small capitals"
  homepage "https://fonts.google.com/specimen/Baskervville+SC"

  font "BaskervvilleSC[wght].ttf"

  zap :not_required
end
