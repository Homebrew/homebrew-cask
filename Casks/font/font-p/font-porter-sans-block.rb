cask "font-porter-sans-block" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/portersansblock/PorterSansBlock-Regular.ttf"
  name "Porter Sans Block"
  desc "Block display typeface with three-dimensional letterforms"
  homepage "https://fonts.google.com/specimen/Porter+Sans+Block"

  font "PorterSansBlock-Regular.ttf"

  zap :not_required
end
