cask "font-gajraj-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/gajrajone/GajrajOne-Regular.ttf"
  name "Gajraj One"
  desc "Display typeface for Devanagari and Latin"
  homepage "https://fonts.google.com/specimen/Gajraj+One"

  font "GajrajOne-Regular.ttf"

  zap :not_required
end
