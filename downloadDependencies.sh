#!/usr/bin/env bash
set -e
SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )
LIB_DIR=$SCRIPT_DIR/lib
mkdir -p $LIB_DIR
mvn -N -B dependency:copy \
    -Dartifact="org.apache.maven.resolver:maven-resolver-ant-tasks:1.6.0:jar:uber" \
    -DoutputDirectory="$LIB_DIR"

