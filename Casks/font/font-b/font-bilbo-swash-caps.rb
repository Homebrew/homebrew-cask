cask "font-bilbo-swash-caps" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/bilboswashcaps/BilboSwashCaps-Regular.ttf"
  name "Bilbo Swash Caps"
  desc "Handwritten typeface by TypeSETit"
  homepage "https://fonts.google.com/specimen/Bilbo+Swash+Caps"

  font "BilboSwashCaps-Regular.ttf"

  zap :not_required
end
