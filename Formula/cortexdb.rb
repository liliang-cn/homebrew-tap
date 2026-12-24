class Cortexdb < Formula
  desc "Local-first AI memory, vector search, RAG, and RDF/SPARQL knowledge graph in one SQLite file"
  homepage "https://github.com/liliang-cn/cortexdb"
  version "2.188.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/liliang-cn/cortexdb/releases/download/v2.188.0/cortexdb-darwin-arm64", using: :nounzip
      sha256 "09e1c486c73c876e5c56b97c1f9eb66aa3450002b8cf81bf0b4d24f8242bea84"

      resource "cortexdb-mcp-stdio" do
        url "https://github.com/liliang-cn/cortexdb/releases/download/v2.188.0/cortexdb-mcp-darwin-arm64", using: :nounzip
        sha256 "3363e99415e94851b3206612f50a5fa86ca466a32c5894ba19113a435a3f79ff"
      end

      resource "cortexdb-grpc" do
        url "https://github.com/liliang-cn/cortexdb/releases/download/v2.188.0/cortexdb-grpc_darwin_arm64.tar.gz"
        sha256 "8789630af2e088cef09288f713d04521f62d5fd585f6350b59d43c9fdbc6c38f"
      end
    end

    on_intel do
      url "https://github.com/liliang-cn/cortexdb/releases/download/v2.188.0/cortexdb-darwin-amd64", using: :nounzip
      sha256 "6016ebf31f8f7dd316e75000dfabad40044e28c617f8ddf121008b6e6682972c"

      resource "cortexdb-mcp-stdio" do
        url "https://github.com/liliang-cn/cortexdb/releases/download/v2.188.0/cortexdb-mcp-darwin-amd64", using: :nounzip
        sha256 "3973642ded00e8f63442196e323146c62c48d9d5b9ed4edae6b1a87ffa3a2fa7"
      end

      resource "cortexdb-grpc" do
        url "https://github.com/liliang-cn/cortexdb/releases/download/v2.188.0/cortexdb-grpc_darwin_amd64.tar.gz"
        sha256 "e40a2d6096b1f50c12fe4014251df08b8cdfb8c75079e19fff7a3c17a3fd8b0a"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/liliang-cn/cortexdb/releases/download/v2.188.0/cortexdb-linux-arm64", using: :nounzip
      sha256 "16b6a0b9f6ab7f6dd71c016ed98aecbeb9cef0880265833e744b1d83cc290467"

      resource "cortexdb-mcp-stdio" do
        url "https://github.com/liliang-cn/cortexdb/releases/download/v2.188.0/cortexdb-mcp-linux-arm64", using: :nounzip
        sha256 "9a2f2d3c52932d2121fee07be1fdd33751ea118177668b89b0cc79ea8e8d5587"
      end

      resource "cortexdb-grpc" do
        url "https://github.com/liliang-cn/cortexdb/releases/download/v2.188.0/cortexdb-grpc_linux_arm64.tar.gz"
        sha256 "b5439e0b1614c72ad60b6dcd3783b2364b72cda7a6bfa140471a8e420cb35494"
      end
    end

    on_intel do
      url "https://github.com/liliang-cn/cortexdb/releases/download/v2.188.0/cortexdb-linux-amd64", using: :nounzip
      sha256 "e194fa9900e37e19e505eb945db591ee59b71a629224487166789ffbd5b3711c"

      resource "cortexdb-mcp-stdio" do
        url "https://github.com/liliang-cn/cortexdb/releases/download/v2.188.0/cortexdb-mcp-linux-amd64", using: :nounzip
        sha256 "d4514c4f9383f01d34e223e95f174f39c974efc48d5b4de00a63f824e2dfeb1e"
      end

      resource "cortexdb-grpc" do
        url "https://github.com/liliang-cn/cortexdb/releases/download/v2.188.0/cortexdb-grpc_linux_amd64.tar.gz"
        sha256 "dfaa556ca6af651393042b5c8d00160af66cf68c3fd4cdcf7008d5bc3edb0eeb"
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
