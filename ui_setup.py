"""
Contiene toda la lógica de creación y configuración de widgets.
Se usa como clase base en main.py:
    class CompiladorIDE(SetupInterfaz, QMainWindow)
"""
from PySide6.QtWidgets import (
    QWidget, QVBoxLayout, QHBoxLayout,
    QTabWidget, QTableWidget, QToolBar,
    QStatusBar, QStyle, QLabel,
    QPlainTextEdit, QTextEdit,
    QTreeView, QPushButton, QDialog, QCheckBox
)

from PySide6.QtWidgets import QFileSystemModel
from PySide6.QtCore import QDir
from PySide6.QtGui import QAction, QPainter, QTextFormat, QFontDatabase
from PySide6.QtCore import Qt, QRect, QSize
from PySide6.QtWidgets import QTreeView
from PySide6.QtWidgets import QSplitter
from PySide6.QtGui import QColor

# Resaltador de sintaxis para el editor de código
from syntax_highlighter import MiHighlighter


# ─── Estilos compartidos por los paneles de árboles ──────────────────────────
# (Árbol Sintáctico, Semántica y la ventana flotante)

ESTILO_ARBOL_LISTA = """
    QTreeWidget {
        background-color: #1e1e1e;
        color: #d4d4d4;
        border: 1px solid #3e3e3e;
        font-family: Consolas, monospace;
        font-size: 13px;
        outline: none;
    }
    QTreeWidget::item { padding: 3px 2px; }
    QTreeWidget::item:selected { background-color: #264f78; color: #ffffff; }
    QHeaderView::section {
        background-color: #2d2d2d;
        color: #ffffff;
        padding: 5px;
        border: 1px solid #3e3e3e;
        font-weight: bold;
    }
"""

ESTILO_BOTON = """
    QPushButton {
        background-color: #3e3e3e;
        color: #f5f5f5;
        border: none;
        border-radius: 4px;
        padding: 2px 10px;
        font-weight: bold;
    }
    QPushButton:hover { background-color: #264f78; color: #ffffff; }
"""

ESTILO_SUBPESTANAS = """
    QTabWidget::pane { border: 1px solid #3e3e3e; }
    QTabBar::tab {
        background: #2d2d2d; color: #d4d4d4;
        padding: 4px 12px; border: 1px solid #3e3e3e;
    }
    QTabBar::tab:selected { background: #264f78; color: #ffffff; }
"""


def crear_arbol_lista(titulo):
    """QTreeWidget oscuro de una columna para mostrar un árbol como lista desplegable."""
    from PySide6.QtWidgets import QTreeWidget
    arbol = QTreeWidget()
    arbol.setHeaderLabel(titulo)
    arbol.setStyleSheet(ESTILO_ARBOL_LISTA)
    arbol.header().setStretchLastSection(False)
    arbol.setHorizontalScrollBarPolicy(Qt.ScrollBarAsNeeded)
    return arbol


def _ruta_item(item):
    """Posición de un QTreeWidgetItem como lista de índices desde la raíz."""
    ruta = []
    while item is not None:
        padre = item.parent()
        if padre is None:
            ruta.append(item.treeWidget().indexOfTopLevelItem(item))
        else:
            ruta.append(padre.indexOfChild(item))
        item = padre
    return list(reversed(ruta))


def _item_por_ruta(arbol, ruta):
    """Item de 'arbol' en la misma posición (o None si no existe)."""
    if not ruta:
        return None
    item = arbol.topLevelItem(ruta[0])
    for indice in ruta[1:]:
        if item is None:
            return None
        item = item.child(indice)
    return item

class LineNumberArea(QWidget):
    def __init__(self, editor):
        super().__init__(editor)
        self.codeEditor = editor

    def sizeHint(self):
        return QSize(self.codeEditor.lineNumberAreaWidth(), 0)

    def paintEvent(self, event):
        self.codeEditor.lineNumberAreaPaintEvent(event)


class CodeEditor(QPlainTextEdit):
    def __init__(self, parent=None):
        super().__init__(parent)

        self._lineNumberArea = LineNumberArea(self)

        # señales para refrescar gutter
        self.blockCountChanged.connect(self.updateLineNumberAreaWidth)
        self.updateRequest.connect(self.updateLineNumberArea)
        self.cursorPositionChanged.connect(self.highlightCurrentLine)

        self.updateLineNumberAreaWidth(0)
        self.highlightCurrentLine()

        # evita saltos en el scroll horizontal
        
        self.setLineWrapMode(QPlainTextEdit.NoWrap)

    def lineNumberAreaWidth(self):
        digits = len(str(max(1, self.blockCount())))
        # 3px margen + ancho por dígito
        space = 3 + self.fontMetrics().horizontalAdvance('9') * digits
        return space

    def updateLineNumberAreaWidth(self, _):
        self.setViewportMargins(self.lineNumberAreaWidth(), 0, 0, 0)

    def updateLineNumberArea(self, rect, dy):
        if dy:
            self._lineNumberArea.scroll(0, dy)
        else:
            self._lineNumberArea.update(0, rect.y(), self._lineNumberArea.width(), rect.height())

        if rect.contains(self.viewport().rect()):
            self.updateLineNumberAreaWidth(0)

    def resizeEvent(self, event):
        super().resizeEvent(event)
        cr = self.contentsRect()
        self._lineNumberArea.setGeometry(QRect(cr.left(), cr.top(), self.lineNumberAreaWidth(), cr.height()))

    def lineNumberAreaPaintEvent(self, event):
        painter = QPainter(self._lineNumberArea)
        painter.fillRect(event.rect(), self.palette().window())

        block = self.firstVisibleBlock()
        blockNumber = block.blockNumber()
        top = int(self.blockBoundingGeometry(block).translated(self.contentOffset()).top())
        bottom = top + int(self.blockBoundingRect(block).height())

        while block.isValid() and top <= event.rect().bottom():
            if block.isVisible() and bottom >= event.rect().top():
                number = str(blockNumber + 1)
                painter.setPen(self.palette().text().color())
                painter.drawText(
                    0, top, self._lineNumberArea.width() - 4, self.fontMetrics().height(),
                    Qt.AlignRight, number
                )

            block = block.next()
            blockNumber += 1
            top = bottom
            bottom = top + int(self.blockBoundingRect(block).height())

    def highlightCurrentLine(self):
        extraSelections = []

        if not self.isReadOnly():
            selection = QTextEdit.ExtraSelection()
            selection.format.setBackground(QColor(255, 255, 255, 40))
            selection.format.setProperty(QTextFormat.FullWidthSelection, True)

            selection.cursor = self.textCursor()
            selection.cursor.clearSelection()
            extraSelections.append(selection)

        self.setExtraSelections(extraSelections)

    def cursorLineColumn(self):
        c = self.textCursor()
        line = c.blockNumber() + 1
        col = c.positionInBlock() + 1
        return line, col

class SetupInterfaz:
    """Clase que agrupa todos los métodos de construcción de la interfaz."""

    # ─── Inicialización principal ─────────────────────────────────────────────

    """
    Metodos utilizados:
    - QWidget(): Crea un contenedor genérico para agrupar otros elementos de la UI.
    - QVBoxLayout(parent): Crea un organizador o un grid que apila los elementos de forma vertical.
    - setCentralWidget(widget): Establece el widget que ocupará el área principal de la ventana.
    - addWidget(widget, stretch): Añade un elemento al diseño vertical = 'stretch' e indica la prioridad de espacio.
    - QTabWidget(): Proporciona una barra de pestañas para cambiar entre diferentes paneles.
    - QStatusBar(): Crea la barra en la parte inferior de la ventana para mostrar información.
    - setStatusBar(bar): Asigna oficialmente la barra de estado a la ventana principal (QMainWindow).
    - connect(metodo): Conecta una señal (evento) con una ranura (función a ejecutar).
    """

    def crear_barra_actividades(self):
        self.barra_actividades = QFrame()
        self.barra_actividades.setFixedWidth(50)
        self.barra_actividades.setStyleSheet("""
            QFrame {
                background-color: #2d2d2d;
            }
            QPushButton {
                border: none;
                padding: 10px;
                color: white;
            }
            QPushButton:hover {
                background-color: #3e3e3e;
            }
        """)

        layout = QVBoxLayout(self.barra_actividades)
        layout.setAlignment(Qt.AlignTop)

        # Botones estilo VS Code
        self.btn_explorador = QPushButton("📁")
        self.btn_buscar = QPushButton("🔍")
        self.btn_compilar = QPushButton("⚙")
        self.btn_ejecutar = QPushButton("▶")

        layout.addWidget(self.btn_explorador)
        layout.addWidget(self.btn_buscar)
        layout.addWidget(self.btn_compilar)
        layout.addWidget(self.btn_ejecutar)
        # ─── Explorer tipo VS Code ─────────────────────────────
    def crear_explorer(self):
        self.explorer_model = QFileSystemModel()
        self.explorer_model.setRootPath(QDir.currentPath())

        self.explorer = QTreeView()
        self.explorer.setModel(self.explorer_model)
        self.explorer.setRootIndex(
            self.explorer_model.index(QDir.currentPath())
        )

        # Mostrar solo la columna del nombre
        self.explorer.hideColumn(1)
        self.explorer.hideColumn(2)
        self.explorer.hideColumn(3)

        # Estilo oscuro tipo VS Code
        self.explorer.setStyleSheet("""
            QTreeView {
                background-color: #1e1e1e;
                color: #d4d4d4;
                border: none;
            }
            QTreeView::item:selected {
                background-color: #264f78;
            }
        """)

        # Doble clic abre archivo
        self.explorer.doubleClicked.connect(self.abrir_archivo_desde_explorer)


    def abrir_archivo_desde_explorer(self, index):
        ruta = self.explorer_model.filePath(index)
        if not self.explorer_model.isDir(index):
            try:
                with open(ruta, "r", encoding="utf-8") as f:
                    contenido = f.read()
                self.editor.setPlainText(contenido)
                self.editor.document().setModified(False)
                self.archivo_actual = ruta
                self.setWindowTitle(f"IDE Compiladores - {ruta}")
            except Exception as e:
                self.barra_estado.showMessage(f"Error al abrir archivo: {e}")

    def inicializar_interfaz(self):


        # 1. Configurar Menús y Barra de Herramientas
        self.crear_menus()
        self.crear_barra_herramientas()

        # ─────────────────────────────────────────────
        # Widget Central Principal
        # ─────────────────────────────────────────────
        widget_central = QWidget()
        layout_principal = QVBoxLayout(widget_central)
        layout_principal.setContentsMargins(0, 0, 0, 0)
        self.setCentralWidget(widget_central)

        # ─────────────────────────────────────────────
        # Splitter Horizontal (Explorer | Editor+Tabs)
        # ─────────────────────────────────────────────
        splitter = QSplitter(Qt.Horizontal)

        layout_principal.addWidget(splitter)

        # ─────────────────────────────────────────────
        # Explorer
        # ─────────────────────────────────────────────
        self.crear_explorer()
        splitter.addWidget(self.explorer)

        # ─────────────────────────────────────────────
        # Contenedor Derecho
        # ─────────────────────────────────────────────
        contenedor_derecho = QWidget()
        layout_editor = QVBoxLayout(contenedor_derecho)
        layout_editor.setContentsMargins(0, 0, 0, 0)

        splitter.addWidget(contenedor_derecho)

        # Proporciones iniciales (Explorer pequeño)
        splitter.setSizes([250, 900])

        # ─────────────────────────────────────────────
        # Editor
        # ─────────────────────────────────────────────
        self.editor = CodeEditor()

        fixed_font = QFontDatabase.systemFont(QFontDatabase.FixedFont)
        self.editor.setFont(fixed_font)

        # Aplicar tema oscuro al editor para que el resaltado de sintaxis sea visible
        self.editor.setStyleSheet("""
            QPlainTextEdit {
                background-color: #1e1e1e;
                color: #d4d4d4;
                selection-background-color: #264f78;
                selection-color: #ffffff;
            }
        """)

        # Instanciar el resaltador de sintaxis sobre el documento del editor
        self.highlighter = MiHighlighter(self.editor.document())

        self.editor.cursorPositionChanged.connect(self.actualizar_posicion_cursor)

        # ─────────────────────────────────────────────
        # Tabs
        # ─────────────────────────────────────────────
        self.tabs_resultados = QTabWidget()
        self.configurar_paneles_resultados()

        # Si el fuente cambia, el código TM mostrado deja de corresponderle.
        self.editor.textChanged.connect(self._marcar_codigo_desactualizado)

        # Splitter vertical: permite redimensionar editor vs. panel inferior
        splitter_vertical = QSplitter(Qt.Vertical)
        splitter_vertical.addWidget(self.editor)
        splitter_vertical.addWidget(self.tabs_resultados)
        splitter_vertical.setSizes([600, 400])
        layout_editor.addWidget(splitter_vertical)

        # ─────────────────────────────────────────────
        # Barra de Estado
        # ─────────────────────────────────────────────
        self.barra_estado = QStatusBar()
        self.setStatusBar(self.barra_estado)

        self.lbl_pos = QLabel("Línea: 1 | Columna: 1")
        self.barra_estado.addPermanentWidget(self.lbl_pos)

        self.actualizar_posicion_cursor()

        # Widgets permanentes (no se pisan con showMessage)
        self.lbl_pos = QLabel("Línea: 1 | Columna: 1")
        self.barra_estado.addPermanentWidget(self.lbl_pos)

        self.actualizar_posicion_cursor()

    # ─── Menús ────────────────────────────────────────────────────────────────

    def crear_menus(self):
        """Crea la barra de menús superior y configura sus acciones."""
        barra_menus = self.menuBar()

        # ── Menú Archivo ─────────────────────────────────────────────────────────
        menu_archivo = barra_menus.addMenu("Archivo")

        self.act_nuevo = QAction(self.style().standardIcon(QStyle.SP_FileIcon), "Nuevo", self)
        self.act_nuevo.setShortcut("Ctrl+N")
        self.act_nuevo.setStatusTip("Crear un archivo nuevo")
        self.act_nuevo.triggered.connect(self.nuevo_archivo)
        menu_archivo.addAction(self.act_nuevo)

        self.act_abrir = QAction(self.style().standardIcon(QStyle.SP_DialogOpenButton), "Abrir", self)
        self.act_abrir.setShortcut("Ctrl+O")
        self.act_abrir.setStatusTip("Abrir un archivo existente")
        self.act_abrir.triggered.connect(self.abrir_archivo)
        menu_archivo.addAction(self.act_abrir)

        self.act_guardar = QAction(self.style().standardIcon(QStyle.SP_DialogSaveButton), "Guardar", self)
        self.act_guardar.setShortcut("Ctrl+S")
        self.act_guardar.setStatusTip("Guardar el archivo actual")
        self.act_guardar.triggered.connect(self.guardar_archivo)
        menu_archivo.addAction(self.act_guardar)

        self.act_guardar_como = QAction(self.style().standardIcon(QStyle.SP_DialogSaveButton), "Guardar como", self)
        self.act_guardar_como.setShortcut("Ctrl+Shift+S")
        self.act_guardar_como.setStatusTip("Guardar con un nombre nuevo")
        self.act_guardar_como.triggered.connect(self.guardar_como_archivo)
        menu_archivo.addAction(self.act_guardar_como)

        menu_archivo.addSeparator()

        self.act_salir = QAction(self.style().standardIcon(QStyle.SP_DialogCloseButton), "Salir", self)
        self.act_salir.setShortcut("Alt+F4")
        self.act_salir.setStatusTip("Cerrar el IDE")
        self.act_salir.triggered.connect(self.close)
        menu_archivo.addAction(self.act_salir)

        # ── Menú Compilar ────────────────────────────────────────────────────────
        menu_compilar = barra_menus.addMenu("Compilar")

        self.act_lexico = QAction(self.style().standardIcon(QStyle.SP_FileDialogContentsView), "Ejecutar Léxico", self)
        self.act_sintactico = QAction(self.style().standardIcon(QStyle.SP_FileDialogContentsView), "Ejecutar Sintáctico", self)
        self.act_semantico = QAction(self.style().standardIcon(QStyle.SP_FileDialogContentsView), "Ejecutar Semántico", self)
        self.act_intermedio = QAction(self.style().standardIcon(QStyle.SP_ComputerIcon), "Generar Cód. Intermedio", self)
        self.act_ejecutar = QAction(self.style().standardIcon(QStyle.SP_CommandLink), "Ejecutar", self)

        menu_compilar.addAction(self.act_lexico)
        menu_compilar.addAction(self.act_sintactico)
        menu_compilar.addAction(self.act_semantico)
        menu_compilar.addAction(self.act_intermedio)
        menu_compilar.addSeparator()
        menu_compilar.addAction(self.act_ejecutar)

        # ── Conectar acciones del compilador ──────────────────────────────────
        self.act_lexico.triggered.connect(self.ejecutar_lexico)
        self.act_sintactico.triggered.connect(self.ejecutar_sintactico)
        self.act_semantico.triggered.connect(self.ejecutar_semantico)
        self.act_intermedio.triggered.connect(self.generar_codigo)
        self.act_ejecutar.triggered.connect(self.ejecutar_programa)

    # ─── Barra de Herramientas ────────────────────────────────────────────────

    def crear_barra_herramientas(self):
        toolbar = QToolBar("Acceso Rápido")
        toolbar.setMovable(False)      # se siente más IDE
        toolbar.setFloatable(False)
        self.addToolBar(toolbar)

        # --- Archivo
        toolbar.addAction(self.act_nuevo)
        toolbar.addAction(self.act_abrir)
        toolbar.addAction(self.act_guardar)
        toolbar.addSeparator()

        # --- Compilar
        toolbar.addAction(self.act_lexico)
        toolbar.addAction(self.act_sintactico)
        toolbar.addAction(self.act_semantico)
        toolbar.addAction(self.act_intermedio)
        toolbar.addSeparator()
        toolbar.addAction(self.act_ejecutar)

    # ─── Paneles de Resultados ────────────────────────────────────────────────
    
    """
    Metodos:
    - QTableWidget(r, c): Crea una estructura de tabla con r filas y c columnas.
    - setHorizontalHeaderLabels([...]): Define los encabezados de cada columna en la tabla.
    - QTextEdit(): Crea un área de edición de texto (utilizada para visualizar salidas).
    - setReadOnly(True): Deshabilita la edición por parte del usuario, convirtiendo el área en solo lectura.
    - addTab(widget, "título"): Agrega el componente visual al panel de pestañas con un nombre específico.

    Logica:
        Se crean componentes especializados para cada tipo de dato (Tablas para tokens/errores y Áreas de texto 
        para árboles/consolas). 
        Se configuran como solo lectura para evitar ediciones accidentales y finalmente 
        se a plian dentro de un contenedor de pestañas **(QTabWidget) *, permitiendo navegar entre las diferentes 
        etapas del proceso de compilación de forma organizada.
    """

    def configurar_paneles_resultados(self):
        # ── Estilo oscuro compartido para todas las tablas ────────────────
        estilo_tabla = """
            QTableWidget {
                background-color: #1e1e1e;
                color: #f5f5f5;
                gridline-color: #555555;
                border: 1px solid #3e3e3e;
                alternate-background-color: #252526;
            }
            QTableWidget::item {
                padding: 4px;
            }git 
            QTableWidget::item:selected {
                background-color: #264f78;
                color: #ffffff;
            }
            QHeaderView::section {
                background-color: #2d2d2d;
                color: #ffffff;
                padding: 4px;
                border: 1px solid #3e3e3e;
                font-weight: bold;
            }
        """

        # Estilo oscuro compartido para las áreas de texto
        estilo_texto = """
            QTextEdit {
                background-color: #1e1e1e;
                color: #d4d4d4;
                border: none;
            }
        """

        # ── Tabla de Tokens ───────────────────────────────────────────────
        self.tabla_tokens = QTableWidget(0, 4)
        self.tabla_tokens.setHorizontalHeaderLabels(["Línea", "Columna", "Token", "Lexema"])
        self.tabla_tokens.setStyleSheet(estilo_tabla)
        self.tabla_tokens.horizontalHeader().setStretchLastSection(True)
        self.tabla_tokens.setEditTriggers(QTableWidget.NoEditTriggers)
        self.tabla_tokens.setSelectionBehavior(QTableWidget.SelectRows)
        self.tabla_tokens.setAlternatingRowColors(True)

        # ── Tabla de Símbolos ─────────────────────────────────────────────
        self.tabla_simbolos = QTableWidget(0, 9)
        self.tabla_simbolos.setHorizontalHeaderLabels(
            ["Nombre", "Tipo", "Dirección", "Tamaño", "Loc. TM", "Valor", "Ámbito", "Línea decl.", "Líneas"]
        )
        self.tabla_simbolos.setStyleSheet(estilo_tabla)
        self.tabla_simbolos.horizontalHeader().setStretchLastSection(True)
        self.tabla_simbolos.setEditTriggers(QTableWidget.NoEditTriggers)
        self.tabla_simbolos.setSelectionBehavior(QTableWidget.SelectRows)
        self.tabla_simbolos.setAlternatingRowColors(True)

        # ── Tabla de Errores ──────────────────────────────────────────────
        self.lista_errores = QTableWidget(0, 4)
        self.lista_errores.setHorizontalHeaderLabels(["Tipo", "Línea", "Columna", "Descripción"])
        self.lista_errores.setStyleSheet(estilo_tabla)
        self.lista_errores.horizontalHeader().setStretchLastSection(True)
        self.lista_errores.setEditTriggers(QTableWidget.NoEditTriggers)
        self.lista_errores.setSelectionBehavior(QTableWidget.SelectRows)
        self.lista_errores.setAlternatingRowColors(True)

        # ── Árbol Sintáctico (gráfico + lista) ────────────────────────────
        self.tab_arbol = self.crear_panel_arbol()

        # ── Análisis semántico (AST original vs anotado + recorrido) ──────
        self.tab_semantico = self.crear_panel_semantico(estilo_tabla)

        # ── Código Intermedio (.tm) + código de tres direcciones (.ci) ───
        self.tab_codigo = self.crear_panel_codigo(estilo_tabla)

        # ── Ejecución en la TM ────────────────────────────────────────────
        self.tab_ejecucion = self.crear_panel_ejecucion(estilo_texto)

        # ── Agregar pestañas ──────────────────────────────────────────────
        self.tabs_resultados.addTab(self.tabla_tokens,      "Tokens")
        self.tabs_resultados.addTab(self.tab_arbol,         "Árbol Sintáctico")
        self.tabs_resultados.addTab(self.tab_semantico,     "Semántica")
        self.tabs_resultados.addTab(self.tab_codigo,        "Código Intermedio")
        self.tabs_resultados.addTab(self.tabla_simbolos,    "Símbolos")
        self.tabs_resultados.addTab(self.lista_errores,     "Errores")
        self.tabs_resultados.addTab(self.tab_ejecucion,     "Ejecución")

    # ─── Panel "Código Intermedio" (código TM generado) ──────────────────────

    def crear_panel_codigo(self, estilo_tabla):
        """
        Pestaña "Código Intermedio":
          · Código TM (.tm)  — tabla Dirección | Instrucción | Operandos | Comentario
          · Archivo .tm      — el texto exacto que recibe el simulador
          · Código intermedio de tres direcciones (.ci) — salida didáctica aparte
        """
        panel = QWidget()
        layout = QVBoxLayout(panel)
        layout.setContentsMargins(4, 4, 4, 4)

        barra = QHBoxLayout()
        self.lbl_codigo_info = QLabel("Genera el código (Compilar → Generar Cód. Intermedio) para ver las instrucciones TM.")
        self.lbl_codigo_info.setStyleSheet("color: #858585; font-weight: bold;")
        self.lbl_codigo_info.setWordWrap(True)
        barra.addWidget(self.lbl_codigo_info, 1)

        self.chk_comentarios_tm = QCheckBox("Mostrar comentarios")
        self.chk_comentarios_tm.setChecked(True)
        self.chk_comentarios_tm.setStyleSheet("color: #d4d4d4;")
        self.chk_comentarios_tm.toggled.connect(self._alternar_comentarios_tm)
        barra.addWidget(self.chk_comentarios_tm)
        layout.addLayout(barra)

        self.tabs_codigo = QTabWidget()
        self.tabs_codigo.setStyleSheet(ESTILO_SUBPESTANAS)

        self.tabla_tm = QTableWidget(0, 4)
        self.tabla_tm.setHorizontalHeaderLabels(["Dirección", "Instrucción", "Operandos", "Comentario"])
        self.tabla_tm.setStyleSheet(estilo_tabla)
        self.tabla_tm.horizontalHeader().setStretchLastSection(True)
        self.tabla_tm.verticalHeader().setVisible(False)
        self.tabla_tm.setEditTriggers(QTableWidget.NoEditTriggers)
        self.tabla_tm.setSelectionBehavior(QTableWidget.SelectRows)
        self.tabla_tm.setFont(QFontDatabase.systemFont(QFontDatabase.FixedFont))

        estilo_codigo = """
            QPlainTextEdit {
                background-color: #1e1e1e;
                color: #d4d4d4;
                border: 1px solid #3e3e3e;
            }
        """
        self.texto_tm = QPlainTextEdit()
        self.texto_tm.setReadOnly(True)
        self.texto_tm.setLineWrapMode(QPlainTextEdit.NoWrap)
        self.texto_tm.setFont(QFontDatabase.systemFont(QFontDatabase.FixedFont))
        self.texto_tm.setStyleSheet(estilo_codigo)

        self.texto_ci = QPlainTextEdit()
        self.texto_ci.setReadOnly(True)
        self.texto_ci.setLineWrapMode(QPlainTextEdit.NoWrap)
        self.texto_ci.setFont(QFontDatabase.systemFont(QFontDatabase.FixedFont))
        self.texto_ci.setStyleSheet(estilo_codigo)

        self.tabs_codigo.addTab(self.tabla_tm, "Código TM (.tm)")
        self.tabs_codigo.addTab(self.texto_tm, "Archivo .tm (texto)")
        self.tabs_codigo.addTab(self.texto_ci, "Código intermedio de tres direcciones (.ci)")
        layout.addWidget(self.tabs_codigo)
        return panel

    def _alternar_comentarios_tm(self, mostrar):
        for fila in range(self.tabla_tm.rowCount()):
            item = self.tabla_tm.item(fila, 0)
            if item is not None and item.text() == "*":
                self.tabla_tm.setRowHidden(fila, not mostrar)

    # ─── Panel "Ejecución" (simulador TM) ────────────────────────────────────

    def crear_panel_ejecucion(self, estilo_texto):
        panel = QWidget()
        layout = QVBoxLayout(panel)
        layout.setContentsMargins(4, 4, 4, 4)

        barra = QHBoxLayout()
        self.lbl_ejecucion_info = QLabel("Compilar → Ejecutar: genera el .tm del programa actual y lo ejecuta en la TM.")
        self.lbl_ejecucion_info.setStyleSheet("color: #858585; font-weight: bold;")
        self.lbl_ejecucion_info.setWordWrap(True)
        barra.addWidget(self.lbl_ejecucion_info, 1)
        self.btn_detener_tm = QPushButton("Detener")
        self.btn_detener_tm.setStyleSheet(ESTILO_BOTON)
        self.btn_detener_tm.setEnabled(False)
        self.btn_detener_tm.clicked.connect(lambda: setattr(self, "_detener_tm", True))
        barra.addWidget(self.btn_detener_tm)
        btn_limpiar = QPushButton("Limpiar")
        btn_limpiar.setStyleSheet(ESTILO_BOTON)
        btn_limpiar.clicked.connect(lambda: self.consola_ejecucion.clear())
        barra.addWidget(btn_limpiar)
        layout.addLayout(barra)

        self.consola_ejecucion = QTextEdit()
        self.consola_ejecucion.setReadOnly(True)
        self.consola_ejecucion.setStyleSheet(estilo_texto)
        self.consola_ejecucion.setFont(QFontDatabase.systemFont(QFontDatabase.FixedFont))
        layout.addWidget(self.consola_ejecucion)
        return panel

    # ─── Panel del Árbol Sintáctico (gráfico + lista) ─────────────────────────

    def crear_panel_arbol(self):
        """
        Construye la pestaña "Árbol Sintáctico":
        un splitter con la vista GRÁFICA (cajas con zoom) a la izquierda
        y el ÁRBOL LISTA coloreado y colapsable a la derecha.

        Deja como atributos:
            self.arbol_grafico    -> ArbolGraficoView
            self.arbol_sintactico -> QTreeWidget  (usado por ejecutar_sintactico)
        """
        from arbol_grafico import ArbolGraficoView

        contenedor = QWidget()
        layout = QVBoxLayout(contenedor)
        layout.setContentsMargins(0, 0, 0, 0)
        layout.setSpacing(0)

        splitter = QSplitter(Qt.Horizontal)
        layout.addWidget(splitter)

        # ── Lado izquierdo: vista gráfica + barra de zoom ─────────────────
        lado_grafico = QWidget()
        lay_grafico = QVBoxLayout(lado_grafico)
        lay_grafico.setContentsMargins(0, 0, 0, 0)
        lay_grafico.setSpacing(0)

        barra_zoom = QWidget()
        barra_zoom.setStyleSheet("background-color: #2d2d2d;")
        lay_zoom = QHBoxLayout(barra_zoom)
        lay_zoom.setContentsMargins(8, 4, 8, 4)

        lbl_titulo = QLabel("ÁRBOL VISUAL")
        lbl_titulo.setStyleSheet("color: #4fc1ff; font-weight: bold;")
        lay_zoom.addWidget(lbl_titulo)

        lbl_ayuda = QLabel("Ctrl+Rueda = zoom · Arrastra = mover")
        lbl_ayuda.setStyleSheet("color: #858585; font-size: 11px;")
        lay_zoom.addWidget(lbl_ayuda)
        lay_zoom.addStretch()

        self.arbol_grafico = ArbolGraficoView()

        btn_menos = QPushButton("−")
        btn_reset = QPushButton("1:1")
        btn_mas = QPushButton("+")
        for b in (btn_menos, btn_reset, btn_mas):
            b.setStyleSheet(ESTILO_BOTON)
            b.setCursor(Qt.PointingHandCursor)
            lay_zoom.addWidget(b)

        btn_menos.clicked.connect(self.arbol_grafico.zoom_out)
        btn_reset.clicked.connect(self.arbol_grafico.zoom_reset)
        btn_mas.clicked.connect(self.arbol_grafico.zoom_in)

        lay_zoom.addSpacing(12)
        btn_ventana = QPushButton("⧉ Ventana")
        btn_ventana.setStyleSheet(ESTILO_BOTON)
        btn_ventana.setCursor(Qt.PointingHandCursor)
        btn_ventana.setToolTip("Abrir árbol en ventana flotante independiente")
        lay_zoom.addWidget(btn_ventana)
        btn_ventana.clicked.connect(self.abrir_arbol_en_ventana)

        lay_grafico.addWidget(barra_zoom)
        lay_grafico.addWidget(self.arbol_grafico)
        splitter.addWidget(lado_grafico)

        # ── Lado derecho: dos vistas desplegables en pestañas ─────────────
        #   • AST (abstracto): estructura esencial, sin nodos de relleno.
        #   • Gramática (extendido): árbol de derivación completo.

        # AST abstracto (vista limpia)
        self.arbol_ast = crear_arbol_lista("AST (abstracto)")

        # Gramática extendida / árbol de derivación.
        # Se mantiene el nombre 'arbol_sintactico' por compatibilidad y porque
        # es el árbol que se sincroniza con la vista gráfica.
        self.arbol_sintactico = crear_arbol_lista("Gramática (extendido)")

        tabs_listas = QTabWidget()
        tabs_listas.setStyleSheet(ESTILO_SUBPESTANAS)
        tabs_listas.addTab(self.arbol_ast, "AST")
        tabs_listas.addTab(self.arbol_sintactico, "Gramática extendida")
        splitter.addWidget(tabs_listas)
        splitter.setSizes([640, 380])

        # Sincronización: clic en cualquiera de las listas → gráfico + editor.
        # (El gráfico dibuja el árbol extendido; la lista de gramática comparte
        # sus nodos, por lo que el resaltado coincide exactamente.)
        self.arbol_sintactico.currentItemChanged.connect(self._on_arbol_item_changed)
        self.arbol_ast.currentItemChanged.connect(self._on_arbol_item_changed)

        return contenedor

    # ─── Panel del Análisis Semántico ─────────────────────────────────────────

    def crear_panel_semantico(self, estilo_tabla):
        """
        Construye la pestaña "Semántica":
            AST original | AST con anotaciones semánticas | Recorrido semántico

        Los dos árboles tienen la misma forma: al seleccionar un nodo en uno se
        selecciona el mismo nodo en el otro, para comparar qué atributos se
        agregaron. El recorrido muestra cada inserción/búsqueda en la tabla de
        símbolos, los tipos calculados, las conversiones y los errores.

        Deja como atributos:
            self.arbol_sem_original -> QTreeWidget (AST de la fase sintáctica)
            self.arbol_sem_anotado  -> QTreeWidget (AST anotado)
            self.tabla_traza        -> QTableWidget (recorrido semántico)
        """
        contenedor = QWidget()
        layout = QVBoxLayout(contenedor)
        layout.setContentsMargins(0, 0, 0, 0)
        layout.setSpacing(0)

        # ── Barra superior: título, leyenda y acciones ────────────────────
        barra = QWidget()
        barra.setStyleSheet("background-color: #2d2d2d;")
        lay_barra = QHBoxLayout(barra)
        lay_barra.setContentsMargins(8, 4, 8, 4)

        lbl_titulo = QLabel("ANÁLISIS SEMÁNTICO")
        lbl_titulo.setStyleSheet("color: #4fc1ff; font-weight: bold;")
        lay_barra.addWidget(lbl_titulo)

        lbl_leyenda = QLabel("↑ sintetizado · ↓ heredado · conv = conversión implícita · rojo = error")
        lbl_leyenda.setStyleSheet("color: #858585; font-size: 11px;")
        lay_barra.addWidget(lbl_leyenda)
        lay_barra.addStretch()

        btn_grafico = QPushButton("⧉ Árbol anotado")
        btn_grafico.setToolTip("Abrir el árbol anotado en una ventana con vista gráfica")
        btn_grafico.clicked.connect(self.abrir_arbol_anotado_en_ventana)

        btn_reporte = QPushButton("💾 Exportar reporte")
        btn_reporte.setToolTip("Guardar árbol anotado, tabla de símbolos, errores y recorrido en un .txt")
        btn_reporte.clicked.connect(self.exportar_reporte_semantico)

        for b in (btn_grafico, btn_reporte):
            b.setStyleSheet(ESTILO_BOTON)
            b.setCursor(Qt.PointingHandCursor)
            lay_barra.addWidget(b)

        layout.addWidget(barra)

        # ── AST original | AST anotado | Recorrido ────────────────────────
        splitter = QSplitter(Qt.Horizontal)
        layout.addWidget(splitter, 1)

        self.arbol_sem_original = crear_arbol_lista("AST original (fase sintáctica)")
        self.arbol_sem_anotado = crear_arbol_lista("AST con anotaciones semánticas")

        self.tabla_traza = QTableWidget(0, 3)
        self.tabla_traza.setHorizontalHeaderLabels(["Línea", "Acción", "Detalle"])
        self.tabla_traza.setStyleSheet(estilo_tabla)
        self.tabla_traza.horizontalHeader().setStretchLastSection(True)
        self.tabla_traza.verticalHeader().setVisible(False)
        self.tabla_traza.setEditTriggers(QTableWidget.NoEditTriggers)
        self.tabla_traza.setSelectionBehavior(QTableWidget.SelectRows)

        # Encabezado con el mismo estilo que el de los árboles
        panel_traza = QWidget()
        lay_traza = QVBoxLayout(panel_traza)
        lay_traza.setContentsMargins(0, 0, 0, 0)
        lay_traza.setSpacing(0)
        lbl_traza = QLabel("Recorrido semántico (tabla de símbolos y tipos)")
        lbl_traza.setStyleSheet(
            "background-color: #2d2d2d; color: #ffffff; font-weight: bold;"
            "padding: 5px; border: 1px solid #3e3e3e;"
        )
        lay_traza.addWidget(lbl_traza)
        lay_traza.addWidget(self.tabla_traza, 1)

        splitter.addWidget(self.arbol_sem_original)
        splitter.addWidget(self.arbol_sem_anotado)
        splitter.addWidget(panel_traza)
        splitter.setSizes([300, 460, 420])

        self.arbol_sem_original.currentItemChanged.connect(self._on_semantico_item_changed)
        self.arbol_sem_anotado.currentItemChanged.connect(self._on_semantico_item_changed)
        self.tabla_traza.cellClicked.connect(self._on_traza_clicked)

        return contenedor

    def _on_semantico_item_changed(self, current, _previous):
        """Selecciona el mismo nodo en el otro árbol y lo resalta en el editor."""
        if current is None or getattr(self, "_sincronizando_semantico", False):
            return

        otro = (self.arbol_sem_original
                if current.treeWidget() is self.arbol_sem_anotado
                else self.arbol_sem_anotado)
        par = _item_por_ruta(otro, _ruta_item(current))
        if par is not None:
            self._sincronizando_semantico = True
            try:
                otro.setCurrentItem(par)
                otro.scrollToItem(par)
            finally:
                self._sincronizando_semantico = False

        node = current.data(0, Qt.UserRole)
        if node and node.get("line"):
            self._resaltar_en_editor(node.get("line"), node.get("value"))

    def _on_traza_clicked(self, fila, _columna):
        item = self.tabla_traza.item(fila, 0)
        if item is not None and item.text().isdigit() and int(item.text()) > 0:
            self._resaltar_en_editor(int(item.text()))

    def abrir_arbol_anotado_en_ventana(self):
        """Abre una ventana flotante con el árbol anotado (gráfico + listas)."""
        self._ventana_arbol_anotado = VentanaArbol(
            getattr(self, "_ultimo_ast_anotado", None),
            getattr(self, "_ultimo_ast_anotado_abstracto", None),
            self,
            titulo="Árbol con anotaciones semánticas",
            con_atributos=True,
        )
        self._ventana_arbol_anotado.show()

    # ─── Barra de Estado ──────────────────────────────────────────────────────

    """
    Metodos:
    - textCursor(): Recupera el objeto cursor que contiene la información de posición del editor.
    - blockNumber(): Devuelve el número de fila (bloque) actual empezando desde 0.
    - columnNumber(): Devuelve la posición del cursor dentro de la fila empezando desde 0.
    - showMessage(texto): Muestra temporalmente un mensaje en la barra de estado.
    
    Logica: 
        Cada vez que el cursor se mueve, se capturan sus coordenadas base 0 y se suma 1 a cada valor.
        Se reinicia (formatea) el texto para mostrarlo constantemente en la parte inferior de la ventana
    """

    def _on_arbol_item_changed(self, current, _previous):
        """Sincroniza la selección del árbol lista con el árbol gráfico y el editor."""
        if current is None:
            return
        node = current.data(0, Qt.UserRole)
        if node is None:
            return
        self.arbol_grafico.highlight_nodo(node)
        linea = node.get("line")
        if linea:
            self._resaltar_en_editor(linea, node.get("value"))

    def _resaltar_en_editor(self, linea, valor=None):
        """Navega a la línea en el editor y selecciona el token si se conoce su valor."""
        from PySide6.QtGui import QTextCursor
        doc = self.editor.document()
        bloque = doc.findBlockByLineNumber(linea - 1)
        if not bloque.isValid():
            return
        cursor = QTextCursor(bloque)
        if valor is not None:
            texto = bloque.text()
            s = str(valor)
            idx = texto.find(s)
            if idx >= 0:
                cursor.setPosition(bloque.position() + idx)
                cursor.setPosition(bloque.position() + idx + len(s),
                                   QTextCursor.KeepAnchor)
            else:
                cursor.select(QTextCursor.LineUnderCursor)
        else:
            cursor.select(QTextCursor.LineUnderCursor)
        self.editor.setTextCursor(cursor)
        self.editor.ensureCursorVisible()

    def abrir_arbol_en_ventana(self):
        """Abre una ventana flotante con el árbol gráfico y el árbol lista."""
        ast_dict = getattr(self, '_ultimo_ast', None)
        ast_abstracto = getattr(self, '_ultimo_ast_abstracto', None)
        self._ventana_arbol = VentanaArbol(ast_dict, ast_abstracto, self)
        self._ventana_arbol.show()

    def actualizar_posicion_cursor(self):
        # Si usas CodeEditor:
        if hasattr(self.editor, "cursorLineColumn"):
            linea, columna = self.editor.cursorLineColumn()
        else:
            # fallback si algún día vuelves a QTextEdit
            cursor = self.editor.textCursor()
            linea = cursor.blockNumber() + 1
            columna = cursor.columnNumber() + 1

        # label permanente
        if hasattr(self, "lbl_pos"):
            self.lbl_pos.setText(f"Línea: {linea} | Columna: {columna}")
        else:
            # fallback
            self.barra_estado.showMessage(f"Línea: {linea} | Columna: {columna}")


# ─── Ventana flotante del Árbol Sintáctico ────────────────────────────────────

class VentanaArbol(QWidget):
    """Ventana independiente que muestra el árbol gráfico y el árbol lista."""

    def __init__(self, ast_dict, ast_abstracto=None, parent=None,
                 titulo="Árbol Sintáctico", con_atributos=False):
        super().__init__(parent, Qt.Window)
        self.setWindowTitle(f"{titulo} — Vista Expandida")
        self.resize(1300, 750)
        self.setStyleSheet("background-color: #1e1e1e;")

        from arbol_grafico import ArbolGraficoView
        from funciones_ide import _populate_tree_widget

        layout = QVBoxLayout(self)
        layout.setContentsMargins(0, 0, 0, 0)
        layout.setSpacing(0)

        splitter = QSplitter(Qt.Horizontal)
        layout.addWidget(splitter)

        # ── Lado izquierdo: árbol gráfico + barra de zoom ─────────────────
        lado_grafico = QWidget()
        lay_grafico = QVBoxLayout(lado_grafico)
        lay_grafico.setContentsMargins(0, 0, 0, 0)
        lay_grafico.setSpacing(0)

        barra_zoom = QWidget()
        barra_zoom.setStyleSheet("background-color: #2d2d2d;")
        lay_zoom = QHBoxLayout(barra_zoom)
        lay_zoom.setContentsMargins(8, 4, 8, 4)

        lbl_titulo = QLabel("ÁRBOL ANOTADO (AST)" if con_atributos else "ÁRBOL VISUAL (AST)")
        lbl_titulo.setStyleSheet("color: #4fc1ff; font-weight: bold;")
        lay_zoom.addWidget(lbl_titulo)

        ayuda = "Ctrl+Rueda = zoom · Arrastra = mover"
        if con_atributos:
            ayuda += " · ↑ sintetizado · ↓ heredado · =valor · @dirección · →conversión"
        lbl_ayuda = QLabel(ayuda)
        lbl_ayuda.setStyleSheet("color: #858585; font-size: 11px;")
        lay_zoom.addWidget(lbl_ayuda)
        lay_zoom.addStretch()

        self._grafico = ArbolGraficoView()
        btn_menos = QPushButton("−")
        btn_reset = QPushButton("1:1")
        btn_mas = QPushButton("+")
        for b in (btn_menos, btn_reset, btn_mas):
            b.setStyleSheet(ESTILO_BOTON)
            b.setCursor(Qt.PointingHandCursor)
            lay_zoom.addWidget(b)

        btn_menos.clicked.connect(self._grafico.zoom_out)
        btn_reset.clicked.connect(self._grafico.zoom_reset)
        btn_mas.clicked.connect(self._grafico.zoom_in)

        lay_grafico.addWidget(barra_zoom)
        lay_grafico.addWidget(self._grafico)
        splitter.addWidget(lado_grafico)

        # ── Lado derecho: dos pestañas (AST abstracto + Gramática extendida) ──
        self._lista_ast = crear_arbol_lista("AST (abstracto)")
        self._lista_gramatical = crear_arbol_lista("Gramática (extendido)")

        tabs_listas = QTabWidget()
        tabs_listas.setStyleSheet(ESTILO_SUBPESTANAS)
        tabs_listas.addTab(self._lista_ast, "AST")
        tabs_listas.addTab(self._lista_gramatical, "Gramática extendida")
        splitter.addWidget(tabs_listas)
        splitter.setSizes([800, 500])

        # ── Sincronización listas → gráfico + editor principal ─────────────
        self._lista_ast.currentItemChanged.connect(self._on_item_changed)
        self._lista_gramatical.currentItemChanged.connect(self._on_item_changed)

        # ── Poblar las vistas ─────────────────────────────────────────────
        # El árbol gráfico muestra el AST abstracto (más limpio en vista ampliada)
        arbol_grafico_src = ast_abstracto if ast_abstracto else ast_dict
        if arbol_grafico_src:
            self._grafico.dibujar(arbol_grafico_src, con_atributos)
        if ast_abstracto:
            _populate_tree_widget(self._lista_ast, ast_abstracto)
            self._lista_ast.expandAll()
            self._lista_ast.resizeColumnToContents(0)
        if ast_dict:
            _populate_tree_widget(self._lista_gramatical, ast_dict)
            self._lista_gramatical.expandAll()
            self._lista_gramatical.resizeColumnToContents(0)
        if not arbol_grafico_src:
            fase = "semántico" if con_atributos else "sintáctico"
            placeholder = QLabel(f"Ejecuta el análisis {fase} primero.")
            placeholder.setStyleSheet("color: #858585; font-size: 14px;")
            placeholder.setAlignment(Qt.AlignCenter)
            layout.addWidget(placeholder)

    def _on_item_changed(self, current, _previous):
        """Sincroniza la selección de cualquier lista con el gráfico y el editor."""
        if current is None:
            return
        node = current.data(0, Qt.UserRole)
        if node is None:
            return

        self._grafico.highlight_nodo(node)

        ide = self.parent()
        if ide is not None and hasattr(ide, '_resaltar_en_editor'):
            linea = node.get("line")
            if linea:
                ide._resaltar_en_editor(linea, node.get("value"))
