cask "font-ibm-plex-math" do
  version "1.1.0"
  sha256 "d85ed404394ced3a79a519af24611acdee9cc0483363c07cd5ac0656c06db42a"

  url "https://github.com/IBM/plex/releases/download/%40ibm%2Fplex-math%40#{version}/ibm-plex-math.zip"
  name "IBM Plex Math"
  desc "Mathematical notation font for the IBM Plex family"
  homepage "https://github.com/IBM/plex"

  livecheck do
    url :url
    regex(%r{^@ibm/plex-math@?(\d+(?:\.\d+)+)$}i)
  end

  font "ibm-plex-math/fonts/complete/otf/IBMPlexMath-Regular.otf"

  zap :not_required
end
