#!/bin/sh

#  run-unit-test-case.sh
#  Contentstack
#
#  Created by Uttam Ukkoji on 30/03/2023.
#  Copyright © 2026 Contentstack. All rights reserved.

echo "Removing files"
rm -rf "./Contentstack.Utils.Tests/TestResults"

FILE_NAME="Contentstack-DotNet-Test-Case"

echo "Running test case..."
dotnet test "Contentstack.Utils.Tests/Contentstack.Utils.Tests.csproj" --logger "trx;LogFileName=Report-$FILE_NAME.trx" --collect:"XPlat code coverage"
result=$?

echo "Test case Completed..."

# Without this the script always ends well, and a failing test does not fail the check
exit $result
