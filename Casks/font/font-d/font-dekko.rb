cask "font-dekko" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/dekko/Dekko-Regular.ttf"
  name "Dekko"
  desc "Handwritten typeface for Devanagari and Latin"
  homepage "https://fonts.google.com/specimen/Dekko"

  font "Dekko-Regular.ttf"

  zap :not_required
end
