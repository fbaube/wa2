echo Ignore WARN mssages...
wkg wit build
# Build a WIT package from a directory. By default, this will fetch all
# dependencies needed and encode them in the WIT package. This will gene-
# rate a lock file that can be used to fetch the dependencies in the future.
#
# TinyGo cannot resolve WIT imports on its own - it needs all dependencies
# to be either bundled into a single WASM file or pre-resolved into a local
# directory. For example, when TinyGo sees "include wasi:cli/imports@0.2.0;",
# it doesn't know where to find that external package or what's inside it.
# The wkg tool handles dependency resolution by fetching all imported WIT
# interfaces and creating a complete WIT package:
#
# The command creates the namespaced wasm file containing all the WIT
# definitions needed. The command also generates a wkg.lock file that
# locks the dependency versions for reproducible builds.
#
# expect: WIT package written to docs:adder@0.1.0.wasm
