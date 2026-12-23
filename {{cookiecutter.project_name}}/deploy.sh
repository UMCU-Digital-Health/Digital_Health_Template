for VAR in API_KEY APP_ID APP_NAME
do
    # eval instead of ${!VAR} because this script is sourced from bash and zsh
    if eval "[ -z \"\${$VAR:-}\" ]"; then
        echo "env variable" $VAR "missing"
        return 1
    fi
done

uv run rsconnect deploy dash \
    --entrypoint {{cookiecutter.package_name}}.app:app \
    --server https://rsc.ds.umcutrecht.nl/ \
    --api-key $API_KEY \
    --app-id $APP_ID \
    --title $APP_NAME \
    .
