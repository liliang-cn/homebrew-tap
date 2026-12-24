class Cortexdb < Formula
  desc "Local-first AI memory, vector search, RAG, and RDF/SPARQL knowledge graph in one SQLite file"
  homepage "https://github.com/liliang-cn/cortexdb"
  version "2.187.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/liliang-cn/cortexdb/releases/download/v2.187.0/cortexdb-darwin-arm64", using: :nounzip
      sha256 "89b2d5a94a940f24bd23d5bc493939a771e26933476cfcf5258366d778b74be6"

      resource "cortexdb-mcp-stdio" do
        url "https://github.com/liliang-cn/cortexdb/releases/download/v2.187.0/cortexdb-mcp-darwin-arm64", using: :nounzip
        sha256 "1187b26e9569753a228588a168865af909931fa5269562b098b45b2c2c4f18e6"
      end

      resource "cortexdb-grpc" do
        url "https://github.com/liliang-cn/cortexdb/releases/download/v2.187.0/cortexdb-grpc_darwin_arm64.tar.gz"
        sha256 "15b588fe6e8229ffed1cf8ada52319dcfe401ec4b3b93c5e5d018e04a804f798"
      end
    end

    on_intel do
      url "https://github.com/liliang-cn/cortexdb/releases/download/v2.187.0/cortexdb-darwin-amd64", using: :nounzip
      sha256 "d54a21123c017fbe81dfb84b1b4a3acaba8926ae2be43ee812ede5969eaec676"

      resource "cortexdb-mcp-stdio" do
        url "https://github.com/liliang-cn/cortexdb/releases/download/v2.187.0/cortexdb-mcp-darwin-amd64", using: :nounzip
        sha256 "bf5ace4849d3819e7b6b283457fd698a1074e016272b395bbc0dc5086e6094ee"
      end

      resource "cortexdb-grpc" do
        url "https://github.com/liliang-cn/cortexdb/releases/download/v2.187.0/cortexdb-grpc_darwin_amd64.tar.gz"
        sha256 "0c9fae6f21acd28c29171068bd54722c3c960e2425f124e72f57868bf5adff5c"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/liliang-cn/cortexdb/releases/download/v2.187.0/cortexdb-linux-arm64", using: :nounzip
      sha256 "d6a9f07e494b71c813b8d702559787c4de7cfc06a47df44fe49afc2d69c710cb"

      resource "cortexdb-mcp-stdio" do
        url "https://github.com/liliang-cn/cortexdb/releases/download/v2.187.0/cortexdb-mcp-linux-arm64", using: :nounzip
        sha256 "2a56f77fd0d422979ac36be379987a392830b26bf1fa3d39ad2dbe62e9dc3174"
      end

      resource "cortexdb-grpc" do
        url "https://github.com/liliang-cn/cortexdb/releases/download/v2.187.0/cortexdb-grpc_linux_arm64.tar.gz"
        sha256 "fc6f446734b4f72dc6804ca27ad7817ab2f2181a9cf4a4b6d1481814df05825a"
      end
    end

    on_intel do
      url "https://github.com/liliang-cn/cortexdb/releases/download/v2.187.0/cortexdb-linux-amd64", using: :nounzip
      sha256 "07e1039ad93d9bff496390fc191e6c2aad51f481740f467db58d17b6543b08e3"

      resource "cortexdb-mcp-stdio" do
        url "https://github.com/liliang-cn/cortexdb/releases/download/v2.187.0/cortexdb-mcp-linux-amd64", using: :nounzip
        sha256 "6bad334bb60dcd08f443f8bb59b3d8d0c40bc1c924817d6b51a0ab6e1a6333fd"
      end

      resource "cortexdb-grpc" do
        url "https://github.com/liliang-cn/cortexdb/releases/download/v2.187.0/cortexdb-grpc_linux_amd64.tar.gz"
        sha256 "c6d5a3d42581abf35da1410020a16e00e9762bb8092a60f64d9c1f1a152d4932"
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
