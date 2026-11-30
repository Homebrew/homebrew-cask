cask "font-vina-sans" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/vinasans/VinaSans-Regular.ttf"
  name "Vina Sans"
  desc "Geometric sans serif display typeface by Nguyen Type"
  homepage "https://fonts.google.com/specimen/Vina+Sans"

  font "VinaSans-Regular.ttf"

  zap :not_required
end
