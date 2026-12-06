cask "font-jsmath-cmex10" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/apache/jsmathcmex10/jsMath-cmex10.ttf"
  name "jsMath cmex10"
  desc "Extensible mathematical symbols for jsMath in the Computer Modern style"
  homepage "https://fonts.google.com/specimen/jsMath+cmex10"

  font "jsMath-cmex10.ttf"

  zap :not_required
end
