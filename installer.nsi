!define PRODUCT_NAME "Proyecto Inventario"
!define PRODUCT_VERSION "1.0"
!define PYTHON_INSTALLER "python-3.11.9-amd64.exe"

SetCompressor lzma

Name "${PRODUCT_NAME} ${PRODUCT_VERSION}"
OutFile "Instalador_ProyectoInventario.exe"
InstallDir "$PROGRAMFILES\ProyectoInventario"
RequestExecutionLevel admin

Page directory
Page instfiles

Section "Instalar Proyecto Inventario"

  ; Crear carpeta del proyecto
  SetOutPath $INSTDIR

  ; Copiar archivos del proyecto
  File /r "AppInventario\*.*"
  File /r "ProyectoInventario\*.*"
  File inventario.bat
  File requirements.txt
  File .env

  ; Instalar Python (modo silencioso)
  File ${PYTHON_INSTALLER}
  ExecWait '"$INSTDIR\${PYTHON_INSTALLER}" /quiet InstallAllUsers=1 PrependPath=1 Include_test=0'

  ; Crear entorno virtual con python del PATH
  ExecWait 'python -m venv "$INSTDIR\venv"' $0

  ; Instalar dependencias con pip del entorno virtual
  ExecWait '"$INSTDIR\venv\Scripts\pip.exe" install -r "$INSTDIR\requirements.txt"' $0

  ; Crear acceso directo en el escritorio
  CreateShortCut "$DESKTOP\Proyecto Inventario.lnk" "$INSTDIR\inventario.bat"

SectionEnd
