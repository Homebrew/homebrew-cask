cask "font-koulen" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/koulen/Koulen-Regular.ttf"
  name "Koulen"
  desc "Squarish sans serif display typeface for Khmer and Latin"
  homepage "https://fonts.google.com/specimen/Koulen"

  font "Koulen-Regular.ttf"

  zap :not_required
end
