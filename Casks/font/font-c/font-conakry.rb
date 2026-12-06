cask "font-conakry" do
  version :latest
  sha256 :no_check

  url "https://www.evertype.com/fonts/nko/ConakryFont.zip"
  name "Conakry"
  desc "Typeface for the N’Ko script"
  homepage "https://www.evertype.com/fonts/nko/"

  font "ConakryFont/Conakry.ttf"

  zap :not_required
end
