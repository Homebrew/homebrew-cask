cask "font-mandali" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/mandali/Mandali-Regular.ttf"
  name "Mandali"
  desc "Rounded sans serif typeface for Telugu and Latin"
  homepage "https://fonts.google.com/specimen/Mandali"

  font "Mandali-Regular.ttf"

  zap :not_required
end
