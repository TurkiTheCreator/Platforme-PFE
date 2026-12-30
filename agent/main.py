import sys
import time
from pathlib import Path

from core.config import AgentConfig
from core.logging_setup import setup_logging

DEFAULT_CONFIG_PATH = "config.yaml"


def main() -> None:
    config_path = sys.argv[1] if len(sys.argv) > 1 else DEFAULT_CONFIG_PATH

    if not Path(config_path).exists():
        print(f"Config introuvable : {config_path}")
        print("Copie config.example.yaml vers config.yaml et adapte les valeurs.")
        sys.exit(1)

    config = AgentConfig.load(config_path)
    logger = setup_logging(config.log_file)

    logger.info("Agent démarré (serveur : %s)", config.server_url)

    while True:
        # TODO : brancher les collecteurs (Linux : journalctl/auditd, Windows : Sysmon)
        # TODO : envoyer les événements collectés au serveur central (PPC-29)
        logger.info("en attente des collecteurs...")
        time.sleep(config.send_interval_seconds)


if __name__ == "__main__":
    main()
