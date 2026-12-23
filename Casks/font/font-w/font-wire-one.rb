cask "font-wire-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/wireone/WireOne-Regular.ttf"
  name "Wire One"
  desc "Rounded sans serif typeface by Cyreal"
  homepage "https://fonts.google.com/specimen/Wire+One"

  font "WireOne-Regular.ttf"

  zap :not_required
end
