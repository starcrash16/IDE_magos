import sys
# Importamos las clases QApplication y QMainWindow del módulo PySide6.QtWidgets 
# QApplication: Gestiona el bucle de eventos de la aplicación.
# QMainWindow: Proporciona la estructura básica de una ventana principal (menús, barra de estado, etc.)
from PySide6.QtWidgets import QApplication, QMainWindow
# Clase que contiene la lógica de construcción de la interfaz gráfica (widgets, menús, paneles)
from ui_setup import SetupInterfaz

# Módulo de acciones sobre archivos (nuevo, abrir, guardar, cerrar)
from funciones_ide import (
    nuevo_archivo,
    abrir_archivo,
    guardar_archivo,
    guardar_como_archivo,
    ejecutar_lexico,
    ejecutar_sintactico,
    ejecutar_semantico,
    exportar_reporte_semantico,
    generar_codigo,
    ejecutar_programa,
    _marcar_codigo_desactualizado,
    _hay_cambios_sin_guardar,
    _confirmar_perder_cambios_o_guardar,
)

class CompiladorIDE(SetupInterfaz, QMainWindow):
    """
    Ventana principal del IDE de Compiladores.
    La clase hereda de:
    Las acciones de archivo se inyectan como métodos desde funciones_ide.py.
    """
    def __init__(self):
        super().__init__()
        self.setWindowTitle("IDE Compiladores")
        self.resize(1200, 800)
        self.archivo_actual = None
        # Definido en SetupInterfaz
        self.inicializar_interfaz()   


# ── Acciones de archivo como métodos de la clase ─────────────────────────────

CompiladorIDE.nuevo_archivo                      = nuevo_archivo
CompiladorIDE.abrir_archivo                      = abrir_archivo
CompiladorIDE.guardar_archivo                    = guardar_archivo
CompiladorIDE.guardar_como_archivo               = guardar_como_archivo
CompiladorIDE.ejecutar_lexico                    = ejecutar_lexico
CompiladorIDE.ejecutar_sintactico                = ejecutar_sintactico
CompiladorIDE.ejecutar_semantico                 = ejecutar_semantico
CompiladorIDE.exportar_reporte_semantico         = exportar_reporte_semantico
CompiladorIDE.generar_codigo                     = generar_codigo
CompiladorIDE.ejecutar_programa                  = ejecutar_programa
CompiladorIDE._marcar_codigo_desactualizado      = _marcar_codigo_desactualizado
CompiladorIDE._hay_cambios_sin_guardar           = _hay_cambios_sin_guardar
CompiladorIDE._confirmar_perder_cambios_o_guardar = _confirmar_perder_cambios_o_guardar

# ─────────────────────────────────────────────────────────────────────────────


if __name__ == "__main__":
    app = QApplication(sys.argv)
    ventana = CompiladorIDE()
    ventana.show()
    sys.exit(app.exec())