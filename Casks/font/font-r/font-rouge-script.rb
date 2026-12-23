cask "font-rouge-script" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/rougescript/RougeScript-Regular.ttf"
  name "Rouge Script"
  desc "Formal script typeface by Sabrina Mariela Lopez"
  homepage "https://fonts.google.com/specimen/Rouge+Script"

  font "RougeScript-Regular.ttf"

  zap :not_required
end
