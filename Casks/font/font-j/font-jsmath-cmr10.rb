cask "font-jsmath-cmr10" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/apache/jsmathcmr10/jsMath-cmr10.ttf"
  name "jsMath cmr10"
  desc "Upright serif letters for jsMath in the Computer Modern style"
  homepage "https://fonts.google.com/specimen/jsMath+cmr10"

  font "jsMath-cmr10.ttf"

  zap :not_required
end
