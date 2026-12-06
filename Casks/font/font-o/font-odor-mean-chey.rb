cask "font-odor-mean-chey" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/odormeanchey/OdorMeanChey-Regular.ttf"
  name "Odor Mean Chey"
  desc "Serif typeface for Khmer and Latin"
  homepage "https://fonts.google.com/specimen/Odor+Mean+Chey"

  font "OdorMeanChey-Regular.ttf"

  zap :not_required
end
