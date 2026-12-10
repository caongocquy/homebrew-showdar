class ShowdarRouter < Formula
  desc "Web dashboard and AI routing gateway"
  homepage "https://github.com/caongocquy/showdar-router"
  version "0.8.2"
  license "MIT"

  depends_on macos: :sequoia

  on_arm do
    url "https://github.com/caongocquy/showdar-router/releases/download/v0.8.2/showdar-router-darwin-arm64.tar.gz"
    sha256 "54ef5755c8326584ec7c7bb1c32cd02a1658e628dd5f76fa2b42255b89645a5d"
  end

  on_intel do
    url "https://github.com/caongocquy/showdar-router/releases/download/v0.8.2/showdar-router-darwin-x64.tar.gz"
    sha256 "e9f65e654cbd7008333acab56d2beff6940da3e602b1f5aebcdbc4849fdca1ec"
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
