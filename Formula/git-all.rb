class GitAll < Formula
  desc "Parallel git operations across many repositories"
  homepage "https://github.com/rsanheim/git-all"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rsanheim/git-all/releases/download/v0.7.9/git-all-0.7.9-darwin-arm64.tar.gz"
      sha256 "ed556c21f7484b0dd3a5fb50773747f1bafcd143f61805ed1e3cbb60b340d0cd"
    end
    on_intel do
      url "https://github.com/rsanheim/git-all/releases/download/v0.7.9/git-all-0.7.9-darwin-x86_64.tar.gz"
      sha256 "ff2e29b54fccea123d781bcf113603fc83c615427a8a9aa5cdd30b20d1cf73ef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rsanheim/git-all/releases/download/v0.7.9/git-all-0.7.9-linux-arm64.tar.gz"
      sha256 "4d73a54950a1a0a409260b2783076f644dff804493a99d0be47b2668818da916"
    end
    on_intel do
      url "https://github.com/rsanheim/git-all/releases/download/v0.7.9/git-all-0.7.9-linux-x86_64.tar.gz"
      sha256 "05e2e73fde88904ed3e0560ada2bd25a4b24e48c951ba16dc73b4589f8f0b564"
    end
  end

  def install
    bin.install "git-all"
    man1.install "git-all.1"
  end

  test do
    assert_match "git-all v#{version}", shell_output("#{bin}/git-all meta")
    assert_path_exists man1/"git-all.1"
  end
end
