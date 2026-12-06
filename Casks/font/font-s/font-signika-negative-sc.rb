cask "font-signika-negative-sc" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/signikanegativesc"
  name "Signika Negative SC"
  desc "Humanist sans serif typeface with small capitals"
  homepage "https://fonts.google.com/specimen/Signika+Negative"

  font "SignikaNegativeSC-Bold.ttf"
  font "SignikaNegativeSC-Light.ttf"
  font "SignikaNegativeSC-Regular.ttf"
  font "SignikaNegativeSC-SemiBold.ttf"

  zap :not_required
end
