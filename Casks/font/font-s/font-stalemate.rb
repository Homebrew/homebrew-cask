cask "font-stalemate" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/stalemate/Stalemate-Regular.ttf"
  name "Stalemate"
  desc "Upright script typeface by Astigmatic"
  homepage "https://fonts.google.com/specimen/Stalemate"

  font "Stalemate-Regular.ttf"

  zap :not_required
end
