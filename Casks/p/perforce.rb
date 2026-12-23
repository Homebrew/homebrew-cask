cask "perforce" do
  arch arm: "12arm64", intel: "12x86_64"

  version "2026.2,3151160"
  sha256 arm:   "f8d34dce8c0c9254239248dcc49e262164079db95f1d7e69f9f245016cde89e5",
         intel: "a418d11860bc668855bb7dd6e4fa89de452dfebcfb2ea21568912934ce042f4f"

  url "https://filehost.perforce.com/perforce/r#{version.major[-2..]}.#{version.minor}/bin.macosx#{arch}/helix-core-server.tgz"
  name "Perforce Helix Core Server"
  name "Perforce Helix Command-Line Client (P4)"
  name "Perforce Helix Broker (P4Broker)"
  name "Perforce Helix Versioning Engine (P4D)"
  name "Perforce Helix Proxy (P4P)"
  desc "Version control"
  homepage "https://www.perforce.com/"

  livecheck do
    url "https://www.perforce.com/perforce/doc.current/user/relnotes.txt"
    regex(%r{\((\d+(?:\.\d+)+)/(\d+)\)}i)
    strategy :page_match do |page, regex|
      page.scan(regex).map { |match| "#{match[0]},#{match[1]}" }
    end
  end

  conflicts_with cask: "p4"
  depends_on :macos

  binary "p4"
  binary "p4broker"
  binary "p4d"
  binary "p4p"

  zap :not_required

  caveats <<~EOS
    Instructions on using the Helix Versioning Engine are available in

      #{staged_path}
  EOS
end
