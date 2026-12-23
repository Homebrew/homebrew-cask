cask "font-reggae-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/reggaeone/ReggaeOne-Regular.ttf"
  name "Reggae One"
  desc "Display typeface for Japanese and Latin"
  homepage "https://fonts.google.com/specimen/Reggae+One"

  font "ReggaeOne-Regular.ttf"

  zap :not_required
end
