cask "btp" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "2.124.0"
  sha256 arm:          "01e1671a1a067b9eb4d3c84d8870167f1ea8be3fd628bfa7a530b34496dc1492",
         intel:        "4ce0979ef925bfc3c4355d84055c0745f0c4ab9fea50d1ea4aa2c4f357f231f8",
         arm64_linux:  "8b5e20aef517aa2b1efd996093f2e2c9e653267efa1ec2f7039833542c579935",
         x86_64_linux: "b1092fc2671679f80d8566d7da76be37dc5d8eee34db9d4680e6b4834057242d"

  url "https://tools.hana.ondemand.com/additional/btp-cli-#{os}-#{arch}-#{version}.tar.gz",
      cookies: {
        "eula_3_2_agreed" => "tools.hana.ondemand.com/developer-license-3_2.txt",
      }
  name "SAP Business Technology Platform Command Line Interface"
  desc "CLI for the SAP Business Technology Platform"
  homepage "https://tools.hana.ondemand.com/#cloud-cpcli"

  livecheck do
    url :homepage
    regex(/btp[._-]cli[._-]#{os}[._-]#{arch}[._-]v?(\d+(?:\.\d+)+)\.t/i)
  end

  binary "#{os}-#{arch}/btp"
  generate_completions_from_executable "#{os}-#{arch}/btp",
                                       shell_parameter_format: "--autocomplete=init:",
                                       shells:                 [:bash, :zsh, :pwsh]

  zap :not_required

  caveats do
    license "https://tools.hana.ondemand.com/developer-license-3_2.txt"
  end
end
