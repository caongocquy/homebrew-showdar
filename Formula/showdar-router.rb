class ShowdarRouter < Formula
  desc "Web dashboard and AI routing gateway"
  homepage "https://github.com/caongocquy/showdar-router"
  version "0.8.3"
  license "MIT"

  depends_on macos: :sequoia

  on_arm do
    url "https://github.com/caongocquy/showdar-router/releases/download/v0.8.3/showdar-router-darwin-arm64.tar.gz"
    sha256 "9e6b5051f8747858ce4a8d3f875e7d1faa2925f72d129450e38abf91d41a3763"
  end

  on_intel do
    url "https://github.com/caongocquy/showdar-router/releases/download/v0.8.3/showdar-router-darwin-x64.tar.gz"
    sha256 "12b6709f195d69a06a39942dde95ac60c3fce0d96c2a407c434b5184fa16807f"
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
