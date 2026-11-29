cask "font-courier-prime" do
  version :latest
  sha256 :no_check

  url "https://quoteunquoteapps.com/courierprime/downloads/courier-prime.zip"
  name "Courier Prime"
  desc "Monospaced typeface by Alan Dague-Greene"
  homepage "https://quoteunquoteapps.com/courierprime/"

  font "Courier Prime/Courier Prime Bold Italic.ttf"
  font "Courier Prime/Courier Prime Bold.ttf"
  font "Courier Prime/Courier Prime Italic.ttf"
  font "Courier Prime/Courier Prime.ttf"

  zap :not_required
end
