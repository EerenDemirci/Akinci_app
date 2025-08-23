#!/bin/bash
echo "build_flutter_android.sh"

usage() {
    echo "Usage: $0 [-e <dev|prod>]" 1>&2
    exit 1
}

while getopts ":e:" v; do
    case "${v}" in
    e)
        e=${OPTARG}
        [[ $e == 'dev' || $e == 'prod' ]] || usage
        ;;
    *)
        usage
        ;;
    esac
done
shift $((OPTIND - 1))

if [ -z "${e}" ]; then
    usage
fi

echo "Environment: $e"

echo "cmd: flutter clean"
flutter clean

if [ -n "$RUNNER_TEMP" ]; then
    KEYSTORE_PATH=android/app/key.keystore
    KEYSTORE_PROPERTIES_PATH=android/key.properties
    touch $KEYSTORE_PATH
    echo $KEYSTORE_BASE64 | base64 --decode >$KEYSTORE_PATH
    touch $KEYSTORE_PROPERTIES_PATH
    echo "signing_keystore_file=key.keystore" >$KEYSTORE_PROPERTIES_PATH
    echo "signing_key_alias=$KEYSTORE_ALIAS" >>$KEYSTORE_PROPERTIES_PATH
    echo "signing_key_password=$KEYSTORE_PASSWORD" >>$KEYSTORE_PROPERTIES_PATH
    echo "signing_keystore_password=$KEYSTORE_KEY_PASSWORD" >>$KEYSTORE_PROPERTIES_PATH
fi

echo "cmd: flutter pub get"
flutter pub get
echo "cmd: flutter build appbundle --release --flavor $e --target lib/main.dart"
flutter build appbundle --release --flavor $e --target lib/main.dart

APP_FILE=$(find build/app/outputs/bundle/"$e"Release -name '*.aab' | sort -n | head -n 1 | sed "s|^\./||")

echo "APP_FILE=$APP_FILE" >>$GITHUB_ENV
echo "APP_FILE=$APP_FILE"
