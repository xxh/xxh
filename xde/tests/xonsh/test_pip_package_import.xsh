#!/usr/bin/env xonsh

# Print the error to stdout: the test runner only shows stdout, so a failed
# import (e.g. after a pip install that failed quietly) would show up empty.
try:
    import pandas as pd
except Exception as e:
    import sys, traceback
    traceback.print_exc(file=sys.stdout)
    print(f'python: {sys.executable} {sys.version}')
else:
    print(pd.DataFrame([1,2,3]).values.tolist())
