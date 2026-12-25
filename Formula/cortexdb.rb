class Cortexdb < Formula
  desc "Local-first AI memory, vector search, RAG, and RDF/SPARQL knowledge graph in one SQLite file"
  homepage "https://github.com/liliang-cn/cortexdb"
  version "2.189.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/liliang-cn/cortexdb/releases/download/v2.189.0/cortexdb-darwin-arm64", using: :nounzip
      sha256 "cc214628462c952d2751658da5ef54145547238268f691e2add4555aa7ebcf55"

      resource "cortexdb-mcp-stdio" do
        url "https://github.com/liliang-cn/cortexdb/releases/download/v2.189.0/cortexdb-mcp-darwin-arm64", using: :nounzip
        sha256 "4a0e23e815a0908b8ad1372a26669544fb9c29241b8949f734ac4928011d2e7b"
      end

      resource "cortexdb-grpc" do
        url "https://github.com/liliang-cn/cortexdb/releases/download/v2.189.0/cortexdb-grpc_darwin_arm64.tar.gz"
        sha256 "fed8cc4b6eab685ca791a974e81ae8212856ec2df6734c6662579b919a697443"
      end
    end

    on_intel do
      url "https://github.com/liliang-cn/cortexdb/releases/download/v2.189.0/cortexdb-darwin-amd64", using: :nounzip
      sha256 "0eb41a1a4321dc416ec03fcad71f30ff70bf290300bac7d3a78e685185345bf5"

      resource "cortexdb-mcp-stdio" do
        url "https://github.com/liliang-cn/cortexdb/releases/download/v2.189.0/cortexdb-mcp-darwin-amd64", using: :nounzip
        sha256 "528b5216b04996f332b21fd96aee74c9ddaead41aa392725845b606ece18ad28"
      end

      resource "cortexdb-grpc" do
        url "https://github.com/liliang-cn/cortexdb/releases/download/v2.189.0/cortexdb-grpc_darwin_amd64.tar.gz"
        sha256 "91caaf663ee2b5ada054987324b4257ae3585d7c3933956f3a2654c1120dbb9e"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/liliang-cn/cortexdb/releases/download/v2.189.0/cortexdb-linux-arm64", using: :nounzip
      sha256 "5006b2bf6af0ac7d18478be3de074986198f73883e245562c08c93a9349c753e"

      resource "cortexdb-mcp-stdio" do
        url "https://github.com/liliang-cn/cortexdb/releases/download/v2.189.0/cortexdb-mcp-linux-arm64", using: :nounzip
        sha256 "a8730766cdaa2a9e02b91acda7c1706062409703e402cd3da3b0a2d1a1c40512"
      end

      resource "cortexdb-grpc" do
        url "https://github.com/liliang-cn/cortexdb/releases/download/v2.189.0/cortexdb-grpc_linux_arm64.tar.gz"
        sha256 "9828e6b804a8ff20015c46da95ca9405ddad032810d0fb8443d69fe27c985c2f"
      end
    end

    on_intel do
      url "https://github.com/liliang-cn/cortexdb/releases/download/v2.189.0/cortexdb-linux-amd64", using: :nounzip
      sha256 "9f500e73740f0575b932353ea3996472826ca9bcf462735dac94ca670a0260b1"

      resource "cortexdb-mcp-stdio" do
        url "https://github.com/liliang-cn/cortexdb/releases/download/v2.189.0/cortexdb-mcp-linux-amd64", using: :nounzip
        sha256 "e43c91b22828d01c0cbb7b177b6c1adb436032fa48c8f75fa99aa1ceb76171da"
      end

      resource "cortexdb-grpc" do
        url "https://github.com/liliang-cn/cortexdb/releases/download/v2.189.0/cortexdb-grpc_linux_amd64.tar.gz"
        sha256 "94127fc18a33c5ea51e4b18e6406c2217a5450c49011e342c4fd141694868aa0"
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
