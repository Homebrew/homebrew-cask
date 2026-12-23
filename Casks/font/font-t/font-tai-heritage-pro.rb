cask "font-tai-heritage-pro" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/taiheritagepro"
  name "Tai Heritage Pro"
  desc "Transitional serif typeface for Tai Viet and Latin"
  homepage "https://fonts.google.com/specimen/Tai+Heritage+Pro"

  font "TaiHeritagePro-Bold.ttf"
  font "TaiHeritagePro-Regular.ttf"

  zap :not_required
end
