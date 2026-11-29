cask "font-redressed" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/apache/redressed/Redressed-Regular.ttf"
  name "Redressed"
  desc "Script font"
  homepage "https://fonts.google.com/specimen/Redressed"

  font "Redressed-Regular.ttf"

  zap :not_required
end
