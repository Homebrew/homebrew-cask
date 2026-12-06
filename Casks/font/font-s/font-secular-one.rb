cask "font-secular-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/secularone/SecularOne-Regular.ttf"
  name "Secular One"
  desc "Humanist sans serif typeface for Hebrew and Latin"
  homepage "https://fonts.google.com/specimen/Secular+One"

  font "SecularOne-Regular.ttf"

  zap :not_required
end
