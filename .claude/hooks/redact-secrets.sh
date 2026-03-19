#!/bin/bash

# Remove API keys
sed -E 's/(api_key=)[A-Za-z0-9]+/\1REDACTED/g' |

# Remove tokens
sed -E 's/(token=)[A-Za-z0-9]+/\1REDACTED/g'
