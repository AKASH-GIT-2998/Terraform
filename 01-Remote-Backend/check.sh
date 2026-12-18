if [ -n "$AWS_ACCESS_KEY_ID" ]; then
    echo "AWS Access Key: Loaded"
else
    echo "AWS Access Key: Missing"
fi

if [ -n "$AWS_SECRET_ACCESS_KEY" ]; then
    echo "AWS Secret Key: Loaded"
else
    echo "AWS Secret Key: Missing"
fi