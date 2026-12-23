cask "font-jsmath-cmmi10" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/apache/jsmathcmmi10/jsMath-cmmi10.ttf"
  name "jsMath cmmi10"
  desc "Italic mathematical letters for jsMath in the Computer Modern style"
  homepage "https://fonts.google.com/specimen/jsMath+cmmi10"

  font "jsMath-cmmi10.ttf"

  zap :not_required
end
