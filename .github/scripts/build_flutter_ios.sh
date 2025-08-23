#!/bin/bash
echo "build_flutter_ios.sh"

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

if [ -z "${RUNNER_TEMP}" ]; then
    echo "RUNNER_TEMP is not set"
    exit 1
fi

echo "Environment: $e"

# create variables
CERTIFICATE_PATH=$RUNNER_TEMP/build_certificate.p12
DIST_PROVISIONING_PROFILE_PATH=$RUNNER_TEMP/build_pp.mobileprovision
KEYCHAIN_PATH=$RUNNER_TEMP/app-signing.keychain-db
EXPORT_OPTIONS_PATH="ios/Runner/ExportOptions.plist"

# import certificate and provisioning profile from secrets
echo -n "$BUILD_CERTIFICATE_BASE64" | base64 --decode -o $CERTIFICATE_PATH
echo -n "$DISTRIBUTION_PROVISIONING_PROFILE_BASE64" | base64 --decode -o $DIST_PROVISIONING_PROFILE_PATH
echo -n "$EXPORT_OPTIONS_BASE64" | base64 --decode -o $EXPORT_OPTIONS_PATH

# create temporary keychain
security create-keychain -p "$KEYCHAIN_PASSWORD" $KEYCHAIN_PATH
security set-keychain-settings -lut 21600 $KEYCHAIN_PATH
security unlock-keychain -p "$KEYCHAIN_PASSWORD" $KEYCHAIN_PATH

# import certificate to keychain
security import $CERTIFICATE_PATH -P "$P12_PASSWORD" -A -t cert -f pkcs12 -k $KEYCHAIN_PATH
security set-key-partition-list -S apple-tool:,apple: -k "$KEYCHAIN_PASSWORD" $KEYCHAIN_PATH
security list-keychain -d user -s $KEYCHAIN_PATH

# apply provisioning profile
rm -rf ~/Library/MobileDevice/Provisioning\ Profiles/
mkdir -p ~/Library/MobileDevice/Provisioning\ Profiles
cp $DIST_PROVISIONING_PROFILE_PATH ~/Library/MobileDevice/Provisioning\ Profiles

echo "cmd: flutter clean"
flutter clean

echo "cmd: flutter pub get"
flutter pub get

echo "cmd: ls -a ~/Library/MobileDevice/Provisioning\ Profiles/"
ls -a ~/Library/MobileDevice/Provisioning\ Profiles/
echo "cmd: flutter build ipa --release --flavor $e --target lib/main.dart --export-options-plist=$EXPORT_OPTIONS_PATH"
flutter build ipa --release --flavor $e --target lib/main.dart --export-options-plist=$EXPORT_OPTIONS_PATH
APP_FILE=$(find build/ios/ipa -name '*.ipa' | sort -n | head -n 1 | sed "s|^\./||")

echo "APP_FILE=$APP_FILE" >>$GITHUB_ENV
echo "APP_FILE=$APP_FILE"
