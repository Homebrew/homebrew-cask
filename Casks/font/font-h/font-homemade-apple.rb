cask "font-homemade-apple" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/apache/homemadeapple/HomemadeApple-Regular.ttf"
  name "Homemade Apple"
  desc "Handwritten typeface by Font Diner"
  homepage "https://fonts.google.com/specimen/Homemade+Apple"

  font "HomemadeApple-Regular.ttf"

  zap :not_required
end
