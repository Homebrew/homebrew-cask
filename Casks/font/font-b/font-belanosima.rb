cask "font-belanosima" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/belanosima"
  name "Belanosima"
  desc "Rounded sans serif typeface by The DocRepair Project and Santiago Orozco"
  homepage "https://fonts.google.com/specimen/Belanosima"

  font "Belanosima-Bold.ttf"
  font "Belanosima-Regular.ttf"
  font "Belanosima-SemiBold.ttf"

  zap :not_required
end
