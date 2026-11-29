cask "font-delius-unicase" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/deliusunicase"
  name "Delius Unicase"
  desc "Handwritten typeface by Natalia Raices"
  homepage "https://fonts.google.com/specimen/Delius+Unicase"

  font "DeliusUnicase-Bold.ttf"
  font "DeliusUnicase-Regular.ttf"

  zap :not_required
end
