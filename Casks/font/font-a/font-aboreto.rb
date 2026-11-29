cask "font-aboreto" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/aboreto/Aboreto-Regular.ttf"
  name "Aboreto"
  desc "Humanist sans serif display typeface by Dominik Jáger"
  homepage "https://fonts.google.com/specimen/Aboreto"

  font "Aboreto-Regular.ttf"

  zap :not_required
end
