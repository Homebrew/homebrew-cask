cask "font-hind-madurai" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/hindmadurai"
  name "Hind Madurai"
  desc "Humanist sans serif typeface for Tamil and Latin"
  homepage "https://fonts.google.com/specimen/Hind+Madurai"

  font "HindMadurai-Bold.ttf"
  font "HindMadurai-Light.ttf"
  font "HindMadurai-Medium.ttf"
  font "HindMadurai-Regular.ttf"
  font "HindMadurai-SemiBold.ttf"

  zap :not_required
end
