cask "font-jaini" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/jaini/Jaini-Regular.ttf"
  name "Jaini"
  desc "Blackletter typeface for Devanagari and Latin"
  homepage "https://fonts.google.com/specimen/Jaini"

  font "Jaini-Regular.ttf"

  zap :not_required
end
