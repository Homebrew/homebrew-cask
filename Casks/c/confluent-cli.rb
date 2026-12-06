cask "confluent-cli" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "4.84.0"
  sha256 arm:          "f62db44029160062b66cc361c00613b1a7a7ad1550b4ad041a346120e1f73d14",
         intel:        "3ecf428dd8e93a4f0567421cd9764ea64dc90d7aac4cd5a3c48c61f1eac56566",
         arm64_linux:  "b66840067e1970b10028d7f50b74c97a19bb90571be89202885f6260ac3e26d6",
         x86_64_linux: "fc35372d92a7560bed7549ebf13d688a4d245ece684de8e9134916956ab1f4c5"

  url "https://s3-us-west-2.amazonaws.com/confluent.cloud/confluent-cli/archives/#{version}/confluent_#{version}_#{os}_#{arch}.tar.gz"
  name "Confluent CLI"
  desc "Enables developers to manage Confluent Cloud or Confluent Platform"
  homepage "https://docs.confluent.io/confluent-cli/current/overview.html"

  livecheck do
    url "https://s3-us-west-2.amazonaws.com/confluent.cloud?prefix=confluent-cli/archives/&delimiter=/"
    regex(%r{confluent[._-]cli/archives/v?(\d+(?:\.\d+)+)/}i)
    strategy :xml do |xml, regex|
      xml.get_elements("//Prefix").map do |item|
        match = item.text&.strip&.match(regex)
        next if match.blank?

        match[1]
      end
    end
  end

  binary "confluent/confluent"

  zap trash: "~/.confluent"
end
