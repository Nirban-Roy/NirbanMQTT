FROM eclipse-mosquitto:latest

# Install nginx (Alpine-based Mosquitto image)
RUN apk add --no-cache nginx

# Copy configs
COPY mosquitto.conf /mosquitto/config/mosquitto.conf
COPY nginx.conf /etc/nginx/nginx.conf

# Expose only the WS port we'll proxy (Mosquitto on 1884 + nginx on 9001)
EXPOSE 1883 1884 9001

# Launch both Mosquitto and nginx.
# If BRIDGE_ADDRESS, BRIDGE_USER and BRIDGE_PASSWORD are set (in the hosting dashboard,
# never in this file), Mosquitto also relays the FruitGuard topics of another broker.
CMD cp /mosquitto/config/mosquitto.conf /tmp/mosquitto.conf ; \
    if [ -n "$BRIDGE_ADDRESS" ]; then \
      printf '\nconnection fruitguard\naddress %s\nremote_username %s\nremote_password %s\ntopic fruitguard/chamber1/# in 0\ntopic fruitguard/chamber2/# in 0\ntopic fruitguard/alert_status out 0\n' \
        "$BRIDGE_ADDRESS" "$BRIDGE_USER" "$BRIDGE_PASSWORD" >> /tmp/mosquitto.conf ; \
    fi ; \
    mosquitto -c /tmp/mosquitto.conf & \
    nginx -g 'daemon off;'
