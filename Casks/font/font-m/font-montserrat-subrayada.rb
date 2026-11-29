cask "font-montserrat-subrayada" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/montserratsubrayada"
  name "Montserrat Subrayada"
  desc "Underlined display lettering inspired by signs in Buenos Aires"
  homepage "https://fonts.google.com/specimen/Montserrat+Subrayada"

  font "MontserratSubrayada-Bold.ttf"
  font "MontserratSubrayada-Regular.ttf"

  zap :not_required
end
