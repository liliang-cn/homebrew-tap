class Vigil < Formula
  desc "Keep a Mac running with the lid closed, and say so when it can't"
  homepage "https://github.com/liliang-cn/vigil"
  version "0.1.0"
  license "MIT"

  # 一个 universal 二进制同时覆盖 Apple Silicon 和 Intel，不用分两份 URL。
  url "https://github.com/liliang-cn/vigil/releases/download/v0.1.0/vigil_0.1.0_darwin_universal.tar.gz"
  sha256 "61f0f244a12836a8727c978f34f93b0ab22dd1fc2d9f94a48b6025e9fafaa610"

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

  test do
    assert_match "0.1.0", shell_output("#{bin}/vigil version")
    # status 在任何机器上都该能跑出结论，不依赖有没有电池或外接屏。
    assert_match(/合盖/, shell_output("#{bin}/vigil status"))
  end
end
