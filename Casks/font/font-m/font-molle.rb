cask "font-molle" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/molle/Molle-Regular.ttf"
  name "Molle"
  desc "Brush script typeface by Elena Albertoni"
  homepage "https://fonts.google.com/specimen/Molle"

  font "Molle-Regular.ttf"

  zap :not_required
end
