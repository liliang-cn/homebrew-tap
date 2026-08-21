class Vigil < Formula
  desc "Keep a Mac running with the lid closed, and say so when it can't"
  homepage "https://github.com/liliang-cn/vigil"
  version "0.1.1"
  license "MIT"

  # 一个 universal 二进制同时覆盖 Apple Silicon 和 Intel，不用分两份 URL。
  url "https://github.com/liliang-cn/vigil/releases/download/v0.1.1/vigil_0.1.1_darwin_universal.tar.gz"
  sha256 "02dffaebecc974767e58967150b3d81345c08fa253b33b758a6090cbc3053bcc"

  depends_on :macos

  def install
    bin.install "vigil"
  end

  # `sudo brew services start vigil` 装的是 LaunchDaemon —— **开机就跑**。
  # 不加 sudo 装的是 LaunchAgent，只在登录后跑；如果这台 Mac 重启后没人登录，
  # 守护就不会启动。要当服务器用就必须走 sudo 这条。
  #
  # force 模式（--mode force）改的是系统级电源设置，无论如何都需要 root。
  service do
    run [opt_bin/"vigil", "daemon", "--mode", "assert"]
    keep_alive true
    log_path var/"log/vigil.log"
    error_log_path var/"log/vigil.log"
  end

  def caveats
    <<~EOS
      开机自启（LaunchDaemon）：
        sudo brew services start vigil

      查看当前合盖会不会睡：
        vigil status

      默认是 assert 模式：不干预外接显示器，但 macOS 规定它只在接电源时有效。
      要在电池供电时也拦住合盖睡眠，得改用 force 模式 —— 代价是外接显示器会黑。
    EOS
  end

  # 只验装没装上。formula 的测试不该去探硬件 —— 电源、盖子、显示器
  # 在构建机和沙箱里都不是真实的，探出来的结论没有意义。
  test do
    assert_match "0.1.1", shell_output("#{bin}/vigil version")
    assert_match "合上盖子", shell_output("#{bin}/vigil help")
  end
end
