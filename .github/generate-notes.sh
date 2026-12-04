#!/bin/bash

set -euo pipefail

readonly tag=$1
readonly swift_version=$2
readonly archive=$3

readonly upstream_url="https://github.com/apple/llvm-project/releases/tag/swift-$swift_version-RELEASE"
readonly repository_url="https://github.com/keith/StaticIndexStore"
commit=$(git rev-parse HEAD)
readonly patch_url="$repository_url/blob/$commit/example.patch"
checksum=$(shasum -a 256 "$archive" | cut -d " " -f 1)

cat <<EOF
This release was built from [\`swift-$swift_version-RELEASE\`]($upstream_url) with [\`this patch\`]($patch_url) applied.

Sha256:
\`\`\`
$checksum  $archive
\`\`\`

Swift Package Manager snippet:

\`\`\`swift
.binaryTarget(
    name: "libIndexStore",
    url: "$repository_url/releases/download/$tag/$archive",
    checksum: "$checksum"
),
\`\`\`
EOF
