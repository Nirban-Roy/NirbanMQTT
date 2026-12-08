<div align="center">

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:3a1c71,100:d76d77&height=180&section=header&text=Nirban%20MQTT&fontColor=ffffff&fontSize=42&fontAlignY=35&desc=A%20WebSocket%20MQTT%20broker%20in%20one%20container&descAlignY=58" alt="Nirban MQTT" />

![MQTT](https://img.shields.io/badge/MQTT-660066?style=for-the-badge&logo=mqtt&logoColor=white) ![Docker](https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white) ![Nginx](https://img.shields.io/badge/Nginx-009639?style=for-the-badge&logo=nginx&logoColor=white) ![Render](https://img.shields.io/badge/Render-46E3B7?style=for-the-badge&logo=render&logoColor=black)

**🔌 Broker address:** `wss://nirbanmqtt.onrender.com`

<sub>This is an MQTT broker, not a website. Connect to it with an MQTT client. The first connection might take some time.</sub>

</div>

A small online message server. Your programs and devices connect to it and send messages to each other, for example a sensor sending its readings to your Python code. This way of sharing messages is called MQTT, and the server in the middle is called a broker.

> ⚠️ We allow anonymous connections, so you can connect without a username or password. Others can do the same, so please use it for testing and demos and do not send private data.

## ✨ Features

| | |
|---|---|
| 📡 **MQTT over WebSockets** | Browsers and devices can publish and subscribe |
| 🔀 **Nginx proxy** | Forwards traffic from port 9001 to Mosquitto on 1884 |
| ❤️ **Health check** | `/health` returns OK |
| ☁️ **One-file deploy** | Configured by `render.yaml` |

## 🔄 How it works

```mermaid
flowchart LR
    A(["Web app / device"]):::input <--> B["Nginx :9001"]:::process
    B <--> C["Mosquitto :1884"]:::process
    C <--> D[("Persisted messages")]:::data
    classDef input fill:#1D4ED8,stroke:#0B2A6F,color:#FFFFFF,stroke-width:2px,font-weight:bold
    classDef process fill:#6D28D9,stroke:#3B0F7A,color:#FFFFFF,stroke-width:2px,font-weight:bold
    classDef data fill:#047857,stroke:#023D2C,color:#FFFFFF,stroke-width:2px,font-weight:bold
    classDef output fill:#B45309,stroke:#5C2A04,color:#FFFFFF,stroke-width:2px,font-weight:bold
```

## ▶️ Run it

```bash
docker build -t nirbanmqtt .
docker run -p 9001:9001 nirbanmqtt
```

Connect your client to `ws://localhost:9001`.

## 🗂️ Directory structure

```text
NirbanMQTT/
├── Dockerfile
├── mosquitto.conf
├── nginx.conf
└── render.yaml
```

<div align="center">

Made by **[Nirban Roy](http://www.nirbanroy.com)**

</div>
