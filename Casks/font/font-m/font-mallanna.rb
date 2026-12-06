cask "font-mallanna" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/mallanna/Mallanna-Regular.ttf"
  name "Mallanna"
  desc "Rounded sans serif typeface for Telugu and Latin"
  homepage "https://fonts.google.com/specimen/Mallanna"

  font "Mallanna-Regular.ttf"

  zap :not_required
end
