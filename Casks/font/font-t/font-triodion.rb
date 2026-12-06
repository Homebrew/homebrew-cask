cask "font-triodion" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/triodion/Triodion-Regular.ttf"
  name "Triodion"
  desc "Display typeface for Cyrillic and Latin"
  homepage "https://fonts.google.com/specimen/Triodion"

  font "Triodion-Regular.ttf"

  zap :not_required
end
