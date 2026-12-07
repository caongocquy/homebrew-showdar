class ShowdarSkills < Formula
  desc "Software engineering lifecycle skills for coding agents"
  homepage "https://github.com/caongocquy/showdar-skills"
  version "0.19.2"
  license "MIT"

  depends_on macos: :sequoia

  on_arm do
    url "https://github.com/caongocquy/showdar-skills/releases/download/v0.19.2/showdar-skills-darwin-arm64.tar.gz"
    sha256 "7ce131998ae9d0b338877ccadabaf350214898b17bd3154c268553f380afe531"
  end

  on_intel do
    url "https://github.com/caongocquy/showdar-skills/releases/download/v0.19.2/showdar-skills-darwin-x64.tar.gz"
    sha256 "f198ff036a515afaa9fea81975a7370f471dca8120f93528defbd45735f5791a"
  end

  def install
    libexec.install Dir["*"]

    (bin/"showdar").write <<~SH
      #!/bin/sh
      exec "#{libexec}/runtime/node" "#{libexec}/node_modules/showdar-skills/bin/showdar.js" "$@"
    SH
    (bin/"showdar").chmod 0755
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/showdar --version")
  end
end
