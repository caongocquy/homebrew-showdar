class ShowdarSkills < Formula
  desc "Software engineering lifecycle skills for coding agents"
  homepage "https://github.com/caongocquy/showdar-skills"
  version "0.18.1"
  license "MIT"

  depends_on macos: :sequoia

  on_arm do
    url "https://github.com/caongocquy/showdar-skills/releases/download/v0.18.1/showdar-skills-darwin-arm64.tar.gz"
    sha256 "9e85969b3a80cc3c1f8446d1548007d45e307bbe37b9079801b8e7d1c4f1713a"
  end

  on_intel do
    url "https://github.com/caongocquy/showdar-skills/releases/download/v0.18.1/showdar-skills-darwin-x64.tar.gz"
    sha256 "311b50f674efaeb1c20560af8016bfefc628980ab10f3b1509f24f1e8f40cfa1"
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
