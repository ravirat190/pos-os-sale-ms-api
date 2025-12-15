#!/bin/bash

set -e
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
VERSION_FILE="$SCRIPT_DIR/../version.json"
mkdir -p base-jars extn-jars

# resolve latest/timestamp snapshot version
resolve_version() {
     local base_url=$1
     curl -L -H "Authorization: Bearer $GCP_SA_KEY" "$base_url/maven-metadata.xml" | xmllint --xpath "string(//snapshotVersion[extension='jar']/value)" -
}

# -------- Download base jar (direct, no metadata) --------
download_base_jar() {
   local region=$1
   local project=$2
   local repo=$3
   local groupId=$4
   local artifactId=$5
   local version=$6
   local type=$7
   local out_dir=$8
   local group_path=$(echo "$groupId" | tr '.' '/')
   local base_url="https://$region-maven.pkg.dev/$project/$repo/$group_path/$artifactId/$version"
   jar_name="$artifactId-$version.$type"
   jar_url="$base_url/$jar_name"
   echo "Downloading base jar $jar_url ..."
   curl -L -H "Authorization: Bearer $GCP_SA_KEY" -o "$out_dir/$jar_name" "$jar_url"
   echo "Downloaded base jar: $out_dir/$jar_name"
}

# -------- Download extn jar (via metadata) --------
download_extn_jar() {
     local region=$1
     local project=$2
     local repo=$3
     local groupId=$4
     local artifactId=$5
     local version=$6
     local type=$7
     local out_dir=$8
     local group_path=$(echo "$groupId" | tr '.' '/')
     local base_url="https://$region-maven.pkg.dev/$project/$repo/$group_path/$artifactId/$version"
     echo "Resolving version via metadata for $artifactId ..."
     resolved_version=$(resolve_version "$base_url")
     jar_name="$artifactId-$resolved_version.$type"
     jar_url="$base_url/$jar_name"
     echo "Downloading extn jar $jar_url ..."
     curl -L -H "Authorization: Bearer $GCP_SA_KEY" -o "$out_dir/$jar_name" "$jar_url"
     echo "Downloaded extn jar: $out_dir/$jar_name"
}

# -------- BASE JAR --------
region=$(jq -r '.["base-jar"].region' $VERSION_FILE)
project=$(jq -r '.["base-jar"].project' $VERSION_FILE)
repo=$(jq -r '.["base-jar"].repository' $VERSION_FILE)
groupId=$(jq -r '.["base-jar"].groupId' $VERSION_FILE)
artifactId=$(jq -r '.["base-jar"].artifactId' $VERSION_FILE)
version=$(jq -r '.["base-jar"].version' $VERSION_FILE)
type=$(jq -r '.["base-jar"].type' $VERSION_FILE)
download_base_jar "$region" "$project" "$repo" "$groupId" "$artifactId" "$version" "$type" "base-jars"
ls -lR base-jars

# -------- EXTN JARS --------
extn_count=$(jq '.["extn-jars"] | length' $VERSION_FILE)
for ((i=0; i<$extn_count; i++)); do
     region=$(jq -r ".\"extn-jars\"[$i].region" $VERSION_FILE)
     project=$(jq -r ".\"extn-jars\"[$i].project" $VERSION_FILE)
     repo=$(jq -r ".\"extn-jars\"[$i].repository" $VERSION_FILE)
     groupId=$(jq -r ".\"extn-jars\"[$i].groupId" $VERSION_FILE)
     artifactId=$(jq -r ".\"extn-jars\"[$i].artifactId" $VERSION_FILE)
     version=$(jq -r ".\"extn-jars\"[$i].version" $VERSION_FILE)
     type=$(jq -r ".\"extn-jars\"[$i].type" $VERSION_FILE)
     download_extn_jar "$region" "$project" "$repo" "$groupId" "$artifactId" "$version" "$type" "extn-jars"
     ls -lR extn-jars
done
