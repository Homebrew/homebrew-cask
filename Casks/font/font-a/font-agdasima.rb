cask "font-agdasima" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/agdasima"
  name "Agdasima"
  desc "Humanist sans serif typeface by The DocRepair Project and Patric King"
  homepage "https://fonts.google.com/specimen/Agdasima"

  font "Agdasima-Bold.ttf"
  font "Agdasima-Regular.ttf"

  zap :not_required
end
