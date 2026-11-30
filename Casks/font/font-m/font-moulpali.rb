cask "font-moulpali" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/moulpali/Moulpali-Regular.ttf"
  name "Moulpali"
  desc "Squarish sans serif typeface for Khmer and Latin"
  homepage "https://fonts.google.com/specimen/Moulpali"

  font "Moulpali-Regular.ttf"

  zap :not_required
end
