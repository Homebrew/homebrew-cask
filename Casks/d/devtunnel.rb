cask "devtunnel" do
  arch arm: "arm64", intel: "x64"
  os macos: "osx", linux: "linux"

  version "1.0.2214+1f0bfebb14"
  sha256 arm:          "0de64bba4c7b420e6f3d6873da8d786c60c20f3879f62265243f9739fa05eb53",
         intel:        "86395c6bf6a9a0fb67e188fae423c924cd52588e928a8923a5a0b506d2e96edf",
         arm64_linux:  "dee0ac5e3867906d0e995f1f316b565f7052ad251983ed27f5d31a08a5270f5e",
         x86_64_linux: "cd6e57213281b8fa41962e827e0068e0292601a3bf622250a774fc5956904b0a"

  url "https://tunnelsassetsprod.blob.core.windows.net/cli/#{version}/#{os}-#{arch}-devtunnel"
  name "Microsoft Dev Tunnels"
  desc "Provides developers secure tunnels to share local web services"
  homepage "https://aka.ms/devtunnels/docs"

  livecheck do
    url "https://tunnelsassetsprod.blob.core.windows.net/cli/cli-version.json"
    strategy :json do |json|
      json["version"]
    end
  end

  container type: :naked

  binary "#{os}-#{arch}-devtunnel", target: "devtunnel"

  zap :not_required
end
