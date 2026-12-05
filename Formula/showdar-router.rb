class ShowdarRouter < Formula
  desc "Web dashboard and AI routing gateway"
  homepage "https://github.com/caongocquy/showdar-router"
  version "0.8.0"
  license "MIT"

  depends_on macos: :sequoia

  on_arm do
    url "https://github.com/caongocquy/showdar-router/releases/download/v0.8.0/showdar-router-darwin-arm64.tar.gz"
    sha256 "53abe6e8cc6a1a54e9a00a3503d435fe15e13e2cf76040b0334495f882ee7b90"
  end

  on_intel do
    url "https://github.com/caongocquy/showdar-router/releases/download/v0.8.0/showdar-router-darwin-x64.tar.gz"
    sha256 "c5c2764b62aa9bcb7419f036c6fc3d8f03cd9f59ee00026bcabd6e90b982732b"
  end

  def install
    libexec.install Dir["*"]

    (bin/"showdar-router").write <<~SH
      #!/bin/sh
      exec "#{libexec}/runtime/node" "#{libexec}/node_modules/showdar-router/cli.js" "$@"
    SH
    (bin/"showdar-router").chmod 0755
  end

  test do
    assert_path_exists libexec/"node_modules/showdar-router/cli.js"
  end
end
