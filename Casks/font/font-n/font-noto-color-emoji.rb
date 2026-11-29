cask "font-noto-color-emoji" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notocoloremoji/NotoColorEmoji-Regular.ttf"
  name "Noto Color Emoji"
  desc "Colour font for Unicode emoji"
  homepage "https://fonts.google.com/specimen/Noto+Color+Emoji"

  font "NotoColorEmoji-Regular.ttf"

  zap :not_required
end
