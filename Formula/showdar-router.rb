class ShowdarRouter < Formula
  desc "Web dashboard and AI routing gateway"
  homepage "https://github.com/caongocquy/showdar-router"
  version "0.7.0"
  license "MIT"

  depends_on macos: :sequoia

  on_arm do
    url "https://github.com/caongocquy/showdar-router/releases/download/v0.7.0/showdar-router-darwin-arm64.tar.gz"
    sha256 "47fd8b2e6c227029ff1f62fc3c800d6c03714ceda7d1c4f183e996e515835eef"
  end

  on_intel do
    url "https://github.com/caongocquy/showdar-router/releases/download/v0.7.0/showdar-router-darwin-x64.tar.gz"
    sha256 "b338831064ef96ba9db64e5eb807a0c5378ca2c732db31cf958d54ef149cfc4d"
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
