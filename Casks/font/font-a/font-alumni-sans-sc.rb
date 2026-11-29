cask "font-alumni-sans-sc" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/alumnisanssc"
  name "Alumni Sans SC"
  desc "Sans serif typeface with small capitals"
  homepage "https://fonts.google.com/specimen/Alumni+Sans+SC"

  font "AlumniSansSC-Italic[wght].ttf"
  font "AlumniSansSC[wght].ttf"

  zap :not_required
end
