cask "font-calistoga" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/calistoga/Calistoga-Regular.ttf"
  name "Calistoga"
  desc "Transitional serif display typeface"
  homepage "https://fonts.google.com/specimen/Calistoga"

  font "Calistoga-Regular.ttf"

  zap :not_required
end
