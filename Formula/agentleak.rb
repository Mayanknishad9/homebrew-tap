class Agentleak < Formula
  desc "Find the API keys and passwords AI coding agents saved in their session logs, and redact them"
  homepage "https://github.com/Mayanknishad9/agentleak"
  version "0.3.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Mayanknishad9/agentleak/releases/download/v0.3.2/agentleak_darwin_arm64"
      sha256 "1f95af6676e8828858db007408ec0c21201a42e095950e8f1d7d9f6bc2c4460f"

      def install
        bin.install "agentleak_darwin_arm64" => "agentleak"
      end
    end
    on_intel do
      url "https://github.com/Mayanknishad9/agentleak/releases/download/v0.3.2/agentleak_darwin_amd64"
      sha256 "04cdbb11b98253ae73a728e1c442fdb1285f0a41f71895c78e9f1f37486e5160"

      def install
        bin.install "agentleak_darwin_amd64" => "agentleak"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Mayanknishad9/agentleak/releases/download/v0.3.2/agentleak_linux_arm64"
      sha256 "c8fab911c658da259478e905271ef2713bfa27bfe91c2ad18879651da76c4f12"

      def install
        bin.install "agentleak_linux_arm64" => "agentleak"
      end
    end
    on_intel do
      url "https://github.com/Mayanknishad9/agentleak/releases/download/v0.3.2/agentleak_linux_amd64"
      sha256 "ed1558b7e32b34f2083e484e111e0775e1100a5d5d7f26e3d6f690bda9bd488f"

      def install
        bin.install "agentleak_linux_amd64" => "agentleak"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agentleak version")
  end
end
