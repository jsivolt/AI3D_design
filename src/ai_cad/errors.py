class AiCadError(Exception):
    """Base class; CLI maps it to a non-zero exit code."""
    exit_code = 1


class ConfigError(AiCadError):
    exit_code = 2


class GeometryError(AiCadError):
    exit_code = 3


class ValidationFailed(AiCadError):
    exit_code = 4


class ParameterError(ConfigError):
    """Illegal parameter value passed to a geometry/feature/template function."""


class TemplateError(ConfigError):
    """Unknown template or invalid template configuration."""


class HardwareError(ConfigError):
    """Unknown hardware specification."""


class MaterialError(ConfigError):
    """Invalid material profile or measurement data."""


class AssemblyError(GeometryError):
    """Invalid assembly definition (unknown instance/frame, bad constraint)."""


class SlicerError(AiCadError):
    exit_code = 5

    def __init__(self, message: str = "", kind: str = "slicer_error"):
        super().__init__(message)
        self.kind = kind


class ProjectError(AiCadError):
    exit_code = 6
