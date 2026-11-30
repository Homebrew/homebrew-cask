cask "font-delius-swash-caps" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/deliusswashcaps/DeliusSwashCaps-Regular.ttf"
  name "Delius Swash Caps"
  desc "Handwritten typeface by Natalia Raices"
  homepage "https://fonts.google.com/specimen/Delius+Swash+Caps"

  font "DeliusSwashCaps-Regular.ttf"

  zap :not_required
end
