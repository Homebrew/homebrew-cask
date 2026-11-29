cask "font-jaro" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/jaro/Jaro%5Bopsz%5D.ttf"
  name "Jaro"
  desc "Sans serif typeface with variable optical size"
  homepage "https://fonts.google.com/specimen/Jaro"

  font "Jaro[opsz].ttf"

  zap :not_required
end
