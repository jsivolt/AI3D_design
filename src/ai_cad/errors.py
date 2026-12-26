class AiCadError(Exception):
    """Base class; CLI maps it to a non-zero exit code."""
    exit_code = 1


class ConfigError(AiCadError):
    exit_code = 2


class GeometryError(AiCadError):
    exit_code = 3


class ValidationFailed(AiCadError):
    exit_code = 4
