cask "font-goldman" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/goldman"
  name "Goldman"
  desc "Squarish sans serif display typeface by Jaikishan Patel"
  homepage "https://fonts.google.com/specimen/Goldman"

  font "Goldman-Bold.ttf"
  font "Goldman-Regular.ttf"

  zap :not_required
end
