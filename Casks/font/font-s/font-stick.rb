cask "font-stick" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/stick/Stick-Regular.ttf"
  name "Stick"
  desc "Sans serif typeface for Japanese and Latin"
  homepage "https://fonts.google.com/specimen/Stick"

  font "Stick-Regular.ttf"

  zap :not_required
end
