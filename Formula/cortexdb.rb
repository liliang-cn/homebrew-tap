class Cortexdb < Formula
  desc "Local-first AI memory, vector search, RAG, and RDF/SPARQL knowledge graph in one SQLite file"
  homepage "https://github.com/liliang-cn/cortexdb"
  version "2.186.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/liliang-cn/cortexdb/releases/download/v2.186.0/cortexdb-darwin-arm64", using: :nounzip
      sha256 "29ee2953befb698806428f4ae576e8bd290e1c372e8a257093acf0a0844b57dc"

      resource "cortexdb-mcp-stdio" do
        url "https://github.com/liliang-cn/cortexdb/releases/download/v2.186.0/cortexdb-mcp-darwin-arm64", using: :nounzip
        sha256 "876093b315ceb5d76f45897199ad2c4d9a86db531e01f7953459c2c9ed6fcfc1"
      end

      resource "cortexdb-grpc" do
        url "https://github.com/liliang-cn/cortexdb/releases/download/v2.186.0/cortexdb-grpc_darwin_arm64.tar.gz"
        sha256 "11b9e882eb1c35d64ce8987c62ca1f20a8d07a07a0b302a69c4feb50ef75c862"
      end
    end

    on_intel do
      url "https://github.com/liliang-cn/cortexdb/releases/download/v2.186.0/cortexdb-darwin-amd64", using: :nounzip
      sha256 "f73436fe52aadcf4b0d5ad5765e373c62bdc8b64a44fd316e78bfd16ccab3501"

      resource "cortexdb-mcp-stdio" do
        url "https://github.com/liliang-cn/cortexdb/releases/download/v2.186.0/cortexdb-mcp-darwin-amd64", using: :nounzip
        sha256 "e98f36302c8eeab45862c251d76d0cced30970b32fb421dd6f832e4f311d360d"
      end

      resource "cortexdb-grpc" do
        url "https://github.com/liliang-cn/cortexdb/releases/download/v2.186.0/cortexdb-grpc_darwin_amd64.tar.gz"
        sha256 "a339e1a20eacb737ff73538836b1225d0ff538d7c7b538ed5a5a53aef31f35ec"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/liliang-cn/cortexdb/releases/download/v2.186.0/cortexdb-linux-arm64", using: :nounzip
      sha256 "5366768dd206cbafcec5141755db521c291e699c90deb1dccd5040d2ae9c9987"

      resource "cortexdb-mcp-stdio" do
        url "https://github.com/liliang-cn/cortexdb/releases/download/v2.186.0/cortexdb-mcp-linux-arm64", using: :nounzip
        sha256 "2f600eb5d73cf64320e288d63e48461fa6e84025bb3868d93e32c75782097b1b"
      end

      resource "cortexdb-grpc" do
        url "https://github.com/liliang-cn/cortexdb/releases/download/v2.186.0/cortexdb-grpc_linux_arm64.tar.gz"
        sha256 "525b2095a00ad1ea9834c65b19510bd37316932c2b42d2e47db4a5038bec1156"
      end
    end

    on_intel do
      url "https://github.com/liliang-cn/cortexdb/releases/download/v2.186.0/cortexdb-linux-amd64", using: :nounzip
      sha256 "975571ae5e0fffe5b0fee86b56063b9e902329f899f783960081d35f545e96e5"

      resource "cortexdb-mcp-stdio" do
        url "https://github.com/liliang-cn/cortexdb/releases/download/v2.186.0/cortexdb-mcp-linux-amd64", using: :nounzip
        sha256 "79e276d59a0b35f52b757c7123dc8582aa7cec77083cec53644cfecdbe082ef3"
      end

      resource "cortexdb-grpc" do
        url "https://github.com/liliang-cn/cortexdb/releases/download/v2.186.0/cortexdb-grpc_linux_amd64.tar.gz"
        sha256 "5fa9df78574f3a12b74fa3ba9a35b5a650887b25c93af7fb150d58d1c6d5b0a7"
      end
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "cortexdb-#{os}-#{arch}" => "cortexdb"
    resource("cortexdb-mcp-stdio").stage do
      bin.install "cortexdb-mcp-#{os}-#{arch}" => "cortexdb-mcp-stdio"
    end
    resource("cortexdb-grpc").stage do
      bin.install "cortexdb-grpc"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cortexdb --version")
    assert_match version.to_s, shell_output("#{bin}/cortexdb-mcp-stdio --version")
    assert_match version.to_s, shell_output("#{bin}/cortexdb-grpc -version")
  end
end
