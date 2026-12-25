class Cortexdb < Formula
  desc "Local-first AI memory, vector search, RAG, and RDF/SPARQL knowledge graph in one SQLite file"
  homepage "https://github.com/liliang-cn/cortexdb"
  version "2.188.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/liliang-cn/cortexdb/releases/download/v2.188.3/cortexdb-darwin-arm64", using: :nounzip
      sha256 "c6d1bb3f94937304ebe63464efc5e06f960e951ec3734799b54568915cf192b3"

      resource "cortexdb-mcp-stdio" do
        url "https://github.com/liliang-cn/cortexdb/releases/download/v2.188.3/cortexdb-mcp-darwin-arm64", using: :nounzip
        sha256 "015dce6f84e0a061a12764dd8db0e6fa748f43a7e0ba93a4c7526cd14773c8bd"
      end

      resource "cortexdb-grpc" do
        url "https://github.com/liliang-cn/cortexdb/releases/download/v2.188.3/cortexdb-grpc_darwin_arm64.tar.gz"
        sha256 "83c5184cd9a2a0e522f665bc2d242a14b3a29f41fcaa9f47d72d073489cf2e64"
      end
    end

    on_intel do
      url "https://github.com/liliang-cn/cortexdb/releases/download/v2.188.3/cortexdb-darwin-amd64", using: :nounzip
      sha256 "a2d38a7c5d3f629588cfdc75b9d8ca81d18519c83850b714086fbf970c2d9475"

      resource "cortexdb-mcp-stdio" do
        url "https://github.com/liliang-cn/cortexdb/releases/download/v2.188.3/cortexdb-mcp-darwin-amd64", using: :nounzip
        sha256 "3c932c12e24457892636313a89385309c88c15c8813dcb8b8d7b2668b7674332"
      end

      resource "cortexdb-grpc" do
        url "https://github.com/liliang-cn/cortexdb/releases/download/v2.188.3/cortexdb-grpc_darwin_amd64.tar.gz"
        sha256 "83f9e48ecbeae6779d21839b863e9ec4ace40c58387295f405064419b364cb50"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/liliang-cn/cortexdb/releases/download/v2.188.3/cortexdb-linux-arm64", using: :nounzip
      sha256 "2872e31b7569935fbfa7395c4c909758588e4af26630c958ae6ce79739f9e870"

      resource "cortexdb-mcp-stdio" do
        url "https://github.com/liliang-cn/cortexdb/releases/download/v2.188.3/cortexdb-mcp-linux-arm64", using: :nounzip
        sha256 "290a66b4b332edc68152de8b69ebfc6e75ea73ea3c8f9aa7ba805b99df859786"
      end

      resource "cortexdb-grpc" do
        url "https://github.com/liliang-cn/cortexdb/releases/download/v2.188.3/cortexdb-grpc_linux_arm64.tar.gz"
        sha256 "ab8d52c0f335651355a0a195b7cfa371e5feddce760bebbe8cfb6107398e09e5"
      end
    end

    on_intel do
      url "https://github.com/liliang-cn/cortexdb/releases/download/v2.188.3/cortexdb-linux-amd64", using: :nounzip
      sha256 "edba2464fb8990996be9062a45a003af71fba7774e8d89c6115bb8ef6be5ddc0"

      resource "cortexdb-mcp-stdio" do
        url "https://github.com/liliang-cn/cortexdb/releases/download/v2.188.3/cortexdb-mcp-linux-amd64", using: :nounzip
        sha256 "c9e8bc158b93f7a0d818b2514409e5bc0ce8891c2d523e96f5de2f86f53d07ac"
      end

      resource "cortexdb-grpc" do
        url "https://github.com/liliang-cn/cortexdb/releases/download/v2.188.3/cortexdb-grpc_linux_amd64.tar.gz"
        sha256 "c9db936921f3b9d8ecb5bbb6a6519f896fc5b275d4828ea07a6fbda453969130"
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
