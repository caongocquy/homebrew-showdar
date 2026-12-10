class ShowdarSkills < Formula
  desc "Software engineering lifecycle skills for coding agents"
  homepage "https://github.com/caongocquy/showdar-skills"
  version "0.19.3"
  license "MIT"

  depends_on macos: :sequoia

  on_arm do
    url "https://github.com/caongocquy/showdar-skills/releases/download/v0.19.3/showdar-skills-darwin-arm64.tar.gz"
    sha256 "c784b9224536a0aca0f2c03e3247718eef6cf5b7192a7fa32a7fcd6184f2be19"
  end

  on_intel do
    url "https://github.com/caongocquy/showdar-skills/releases/download/v0.19.3/showdar-skills-darwin-x64.tar.gz"
    sha256 "753a42f420be6005b611903b0752fb58ef38fb26ff8376d8eaa3362d0d08da03"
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
