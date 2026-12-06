cask "font-paprika" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/paprika/Paprika-Regular.ttf"
  name "Paprika"
  desc "Venetian serif display typeface by Eduardo Tunni"
  homepage "https://fonts.google.com/specimen/Paprika"

  font "Paprika-Regular.ttf"

  zap :not_required
end
