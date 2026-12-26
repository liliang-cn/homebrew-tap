class Cortexdb < Formula
  desc "Local-first AI memory, vector search, RAG, and RDF/SPARQL knowledge graph in one SQLite file"
  homepage "https://github.com/liliang-cn/cortexdb"
  version "2.190.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/liliang-cn/cortexdb/releases/download/v2.190.0/cortexdb-darwin-arm64", using: :nounzip
      sha256 "fce8caf0dab8ac9b9257a19b876dbf3e44a88786f61aa30aeff555ea8bd0e9d2"

      resource "cortexdb-mcp-stdio" do
        url "https://github.com/liliang-cn/cortexdb/releases/download/v2.190.0/cortexdb-mcp-darwin-arm64", using: :nounzip
        sha256 "df1d68501934d601a5d10c934affe8c5c951de43d497cb30912a1e7dd771dbdd"
      end

      resource "cortexdb-grpc" do
        url "https://github.com/liliang-cn/cortexdb/releases/download/v2.190.0/cortexdb-grpc_darwin_arm64.tar.gz"
        sha256 "310ffe096e37dde1633fd74ef87c724f99520f1e6025c2137e419ddf7b7adf92"
      end
    end

    on_intel do
      url "https://github.com/liliang-cn/cortexdb/releases/download/v2.190.0/cortexdb-darwin-amd64", using: :nounzip
      sha256 "9cec36f77967f789df0b475ad9dcc34e0ade0b45740ede9aca087c332a7a72f8"

      resource "cortexdb-mcp-stdio" do
        url "https://github.com/liliang-cn/cortexdb/releases/download/v2.190.0/cortexdb-mcp-darwin-amd64", using: :nounzip
        sha256 "18db684d4665fe714ae5e045b0b39dc3c0718ab56539a3f08ee71b9304b7b8bd"
      end

      resource "cortexdb-grpc" do
        url "https://github.com/liliang-cn/cortexdb/releases/download/v2.190.0/cortexdb-grpc_darwin_amd64.tar.gz"
        sha256 "ec40db54facad361105c9549f3c6e34341cf4361eb9fc122cb373c78b7ba1d08"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/liliang-cn/cortexdb/releases/download/v2.190.0/cortexdb-linux-arm64", using: :nounzip
      sha256 "219cb0afbff90e59452572a7701ce60e0300ab7ba1232444b94ca35782a3cd15"

      resource "cortexdb-mcp-stdio" do
        url "https://github.com/liliang-cn/cortexdb/releases/download/v2.190.0/cortexdb-mcp-linux-arm64", using: :nounzip
        sha256 "59cc2e3203b826af4de0f1c71a3a13b1fae72b3f8da03ad6dc14b709c8098b5b"
      end

      resource "cortexdb-grpc" do
        url "https://github.com/liliang-cn/cortexdb/releases/download/v2.190.0/cortexdb-grpc_linux_arm64.tar.gz"
        sha256 "2bfe5adbe9d9efddf7216da7aefaf9277eaa5d3f28995d873b97890a7e01904a"
      end
    end

    on_intel do
      url "https://github.com/liliang-cn/cortexdb/releases/download/v2.190.0/cortexdb-linux-amd64", using: :nounzip
      sha256 "70d9b5d2dc7301619ea43d3e7fad7022f2b9032de231fcb06bbc7f22c622dfec"

      resource "cortexdb-mcp-stdio" do
        url "https://github.com/liliang-cn/cortexdb/releases/download/v2.190.0/cortexdb-mcp-linux-amd64", using: :nounzip
        sha256 "e09ed7acb636b1a04874276eb08d70cc4d91111e7ac197f203ce7a6361281841"
      end

      resource "cortexdb-grpc" do
        url "https://github.com/liliang-cn/cortexdb/releases/download/v2.190.0/cortexdb-grpc_linux_amd64.tar.gz"
        sha256 "68f4db8a1b2198cc3a6bafc98b0ef2234e232a7693c12666b10394eba81bdd78"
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
