cask "font-train-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/trainone/TrainOne-Regular.ttf"
  name "Train One"
  desc "Inline display typeface for Japanese and Latin"
  homepage "https://fonts.google.com/specimen/Train+One"

  font "TrainOne-Regular.ttf"

  zap :not_required
end
