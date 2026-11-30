cask "font-ribeye-marrow" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/ribeyemarrow/RibeyeMarrow-Regular.ttf"
  name "Ribeye Marrow"
  desc "Display typeface by Astigmatic"
  homepage "https://fonts.google.com/specimen/Ribeye+Marrow"

  font "RibeyeMarrow-Regular.ttf"

  zap :not_required
end
