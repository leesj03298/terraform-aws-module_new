#!/bin/bash
THUMBPRINT=$(echo |openssl s_client -servername oidc.eks.$1.amazonaws.com -connect oidc.eks.ap-northeast-2.amazonaws.com:443 2>&- | openssl x509 -fingerprint -sha1 -noout 2>&- | sed 's/://g' | awk -F= '{print tolower($2)}')
THUMBPRINT_JSON="{\"thumbprint\": \"${THUMBPRINT}\"}"
echo $THUMBPRINT_JSON


