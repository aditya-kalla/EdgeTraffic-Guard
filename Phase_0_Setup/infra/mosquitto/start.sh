#!/bin/sh
# Builds the password and ACL files from the environment, then starts the broker.
set -eu
R="${RUN_DIR:-/run/etg}"
D="${DATA_DIR:-/mosquitto/data}"
mkdir -p "$R"
rm -f $R/passwd $R/acl
mosquitto_passwd -b -c $R/passwd "$MQTT_SERVER_USER" "$MQTT_SERVER_PASSWORD"
mosquitto_passwd -b $R/passwd "$MQTT_NODE_USER" "$MQTT_NODE_PASSWORD"
{
  echo "user $MQTT_SERVER_USER"
  echo "topic read et/v1/n/+/#"
  for f in ack cmd cfg; do echo "topic write et/v1/n/+/$f"; done
  echo "topic write et/health"
  echo
  echo "user $MQTT_NODE_USER"
  for f in rec/p0 state hist hb lwt; do echo "topic write et/v1/n/$MQTT_NODE_USER/$f"; done
  for f in ack cmd cfg; do echo "topic read et/v1/n/$MQTT_NODE_USER/$f"; done
} > $R/acl
chown -R mosquitto:mosquitto "$R" "$D"
chmod 0700 $R/passwd $R/acl
exec mosquitto -c "${CONF:-/etg/mosquitto.conf}"
