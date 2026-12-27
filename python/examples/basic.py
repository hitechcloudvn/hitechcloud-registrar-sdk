"""Example: credentials come from HITECHCLOUD_REGISTRAR_KEY."""

from hitechcloud_registrar import ApiError, Registrar


def main() -> None:
    client = Registrar()
    try:
        print(client.system.health())
    except ApiError as exc:
        print(f"HTTP {exc.status} {exc.code or ''}: {exc.message}")


if __name__ == "__main__":
    main()
