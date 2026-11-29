cask "font-average-sans" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/averagesans/AverageSans-Regular.ttf"
  name "Average Sans"
  desc "Humanist sans serif typeface by Eduardo Tunni"
  homepage "https://fonts.google.com/specimen/Average+Sans"

  font "AverageSans-Regular.ttf"

  zap :not_required
end
