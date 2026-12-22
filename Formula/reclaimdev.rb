class Reclaimdev < Formula
  desc "Find and reclaim disk space used by WSL and Docker disks, package caches and node_modules"
  homepage "https://github.com/Mayanknishad9/reclaimdev"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Mayanknishad9/reclaimdev/releases/download/v0.1.0/reclaimdev_v0.1.0_darwin_arm64"
      sha256 "584e9ebf675cb83fee61a8fb9e29454e3dde4ebf605f1a379b37f96d29c638a9"

      def install
        bin.install "reclaimdev_v0.1.0_darwin_arm64" => "reclaimdev"
      end
    end
    on_intel do
      url "https://github.com/Mayanknishad9/reclaimdev/releases/download/v0.1.0/reclaimdev_v0.1.0_darwin_amd64"
      sha256 "28c0b65942b31313650bed8cd3c31d3dc283499d3682d47e50864eace616c729"

      def install
        bin.install "reclaimdev_v0.1.0_darwin_amd64" => "reclaimdev"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Mayanknishad9/reclaimdev/releases/download/v0.1.0/reclaimdev_v0.1.0_linux_arm64"
      sha256 "ef99ea6d66ea00e3eddaba350ee5a2189d5f7211a1709a2246b9e98337e75e5b"

      def install
        bin.install "reclaimdev_v0.1.0_linux_arm64" => "reclaimdev"
      end
    end
    on_intel do
      url "https://github.com/Mayanknishad9/reclaimdev/releases/download/v0.1.0/reclaimdev_v0.1.0_linux_amd64"
      sha256 "f43f8c047e23fdc61351a95e56c56c21539ee1979be3aeef8f9daa7fda3bb0de"

      def install
        bin.install "reclaimdev_v0.1.0_linux_amd64" => "reclaimdev"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/reclaimdev version")
  end
end
