cask "font-fasthand" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/fasthand/Fasthand-Regular.ttf"
  name "Fasthand"
  desc "Informal script display typeface for Khmer and Latin"
  homepage "https://fonts.google.com/specimen/Fasthand"

  font "Fasthand-Regular.ttf"

  zap :not_required
end
