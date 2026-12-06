cask "font-almendra-sc" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/almendrasc/AlmendraSC-Regular.ttf"
  name "Almendra SC"
  desc "Venetian serif typeface with small capitals"
  homepage "https://fonts.google.com/specimen/Almendra+SC"

  font "AlmendraSC-Regular.ttf"

  zap :not_required
end
