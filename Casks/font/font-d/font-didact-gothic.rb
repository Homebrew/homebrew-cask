cask "font-didact-gothic" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/didactgothic/DidactGothic-Regular.ttf"
  name "Didact Gothic"
  desc "Geometric sans serif typeface for Latin, Greek and Cyrillic"
  homepage "https://fonts.google.com/specimen/Didact+Gothic"

  font "DidactGothic-Regular.ttf"

  zap :not_required
end
