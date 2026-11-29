cask "font-yesteryear" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/yesteryear/Yesteryear-Regular.ttf"
  name "Yesteryear"
  desc "Handwritten typeface by Astigmatic"
  homepage "https://fonts.google.com/specimen/Yesteryear"

  font "Yesteryear-Regular.ttf"

  zap :not_required
end
