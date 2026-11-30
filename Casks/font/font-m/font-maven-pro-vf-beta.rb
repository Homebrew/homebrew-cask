cask "font-maven-pro-vf-beta" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/mavenprovfbeta/MavenProVFBeta.ttf"
  name "Maven Pro VF Beta"
  desc "Variable geometric sans serif from the Maven Pro family"
  homepage "https://fonts.google.com/earlyaccess"

  font "MavenProVFBeta.ttf"

  zap :not_required
end
