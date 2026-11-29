cask "font-ms-madi" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/msmadi/MsMadi-Regular.ttf"
  name "Ms Madi"
  desc "Connected cursive handwriting typeface with monoline strokes"
  homepage "https://fonts.google.com/specimen/Ms+Madi"

  font "MsMadi-Regular.ttf"

  zap :not_required
end
