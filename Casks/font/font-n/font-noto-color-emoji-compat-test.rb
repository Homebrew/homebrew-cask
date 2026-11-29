cask "font-noto-color-emoji-compat-test" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notocoloremojicompattest/NotoColorEmojiCompatTest-Regular.ttf"
  name "Noto Color Emoji Compat Test"
  desc "Colour emoji font for testing rendering compatibility"
  homepage "https://fonts.google.com/specimen/Noto+Color+Emoji+Compat+Test"

  font "NotoColorEmojiCompatTest-Regular.ttf"

  zap :not_required
end
