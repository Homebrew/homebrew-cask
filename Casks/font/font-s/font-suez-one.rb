cask "font-suez-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/suezone/SuezOne-Regular.ttf"
  name "Suez One"
  desc "Serif typeface for Hebrew and Latin"
  homepage "https://fonts.google.com/specimen/Suez+One"

  font "SuezOne-Regular.ttf"

  zap :not_required
end
