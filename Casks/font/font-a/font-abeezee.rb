cask "font-abeezee" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/abeezee"
  name "ABeeZee"
  desc "Sans serif designed for children learning to read and write"
  homepage "https://fonts.google.com/specimen/ABeeZee"

  font "ABeeZee-Italic.ttf"
  font "ABeeZee-Regular.ttf"

  zap :not_required
end
