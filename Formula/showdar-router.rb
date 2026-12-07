class ShowdarRouter < Formula
  desc "Web dashboard and AI routing gateway"
  homepage "https://github.com/caongocquy/showdar-router"
  version "0.8.1"
  license "MIT"

  depends_on macos: :sequoia

  on_arm do
    url "https://github.com/caongocquy/showdar-router/releases/download/v0.8.1/showdar-router-darwin-arm64.tar.gz"
    sha256 "1ee01ba6df43e5f085489d9e7d5c9fdd8a5d21c111a840a702d61bb1fb8e025a"
  end

  on_intel do
    url "https://github.com/caongocquy/showdar-router/releases/download/v0.8.1/showdar-router-darwin-x64.tar.gz"
    sha256 "365881b8e5966a9cd44c3b0958e443d42ff68d6697a01e55234faf4614a2e40d"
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
