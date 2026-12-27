class GitAll < Formula
  desc "Parallel git operations across many repositories"
  homepage "https://github.com/rsanheim/git-all"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rsanheim/git-all/releases/download/v0.7.10/git-all-0.7.10-darwin-arm64.tar.gz"
      sha256 "22ae17ebc6b87116fd646c7991b71fe6ecb49203abca6648f344a8a85fe75377"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rsanheim/git-all/releases/download/v0.7.10/git-all-0.7.10-linux-arm64.tar.gz"
      sha256 "fc6dee317d72a6bcd96710f363445497e044a18d52d5f6473a924c16b595dfe0"
    end
    on_intel do
      url "https://github.com/rsanheim/git-all/releases/download/v0.7.10/git-all-0.7.10-linux-x86_64.tar.gz"
      sha256 "f19132c29b50086e8fe002a5d23fd2e9424d4264513dba6a7baefdbbb466ea84"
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
