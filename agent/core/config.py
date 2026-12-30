from dataclasses import dataclass
from pathlib import Path

import yaml


@dataclass
class AgentConfig:
    server_url: str
    agent_token: str
    send_interval_seconds: int
    log_file: str

    @classmethod
    def load(cls, path: str) -> "AgentConfig":
        data = yaml.safe_load(Path(path).read_text())
        return cls(
            server_url=data["server_url"],
            agent_token=data["agent_token"],
            send_interval_seconds=int(data.get("send_interval_seconds", 30)),
            log_file=data.get("log_file", "agent.log"),
        )
