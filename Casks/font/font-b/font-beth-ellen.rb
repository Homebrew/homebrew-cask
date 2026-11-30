cask "font-beth-ellen" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/bethellen/BethEllen-Regular.ttf"
  name "Beth Ellen"
  desc "Handwritten typeface by Rob Jelinski and Alyson Fraser Diaz"
  homepage "https://fonts.google.com/specimen/Beth+Ellen"

  font "BethEllen-Regular.ttf"

  zap :not_required
end
