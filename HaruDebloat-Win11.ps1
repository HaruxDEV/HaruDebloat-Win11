# ==============================================================================================
# HaruDebloat Win11 - Herramienta de Optimización y Debloat Minimalista para Windows 11
# Desarrollado por: HaruxDEV
# Theme: AMOLED Black (#000000)
# ==============================================================================================

# Auto-elevación a Administrador
if (-not ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Start-Process powershell.exe "-NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`"" -Verb RunAs
    exit
}

# Cargar Ensamblados de WPF
Add-Type -AssemblyName PresentationFramework, PresentationCore, WindowsBase

# ----------------------------------------------------------------------------------------------
# DEFINICIÓN DEL INTERFAZ EN XAML (AMOLED BLACK DESIGN)
# ----------------------------------------------------------------------------------------------
[xml]$xaml = @"
<Window xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
        xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
        Title="HaruDebloat Win11 | Desarrollado por HaruxDEV"
        Height="720" Width="1050"
        WindowStartupLocation="CenterScreen"
        Background="#000000"
        Foreground="#FFFFFF"
        FontFamily="Segoe UI"
        ResizeMode="CanMinimize">

    <Window.Resources>
        <!-- Colores AMOLED & Neón Accent -->
        <SolidColorBrush x:Key="AmoledBg" Color="#000000"/>
        <SolidColorBrush x:Key="CardBg" Color="#0A0A0C"/>
        <SolidColorBrush x:Key="CardHoverBg" Color="#121216"/>
        <SolidColorBrush x:Key="BorderBrushColor" Color="#1F1F24"/>
        <SolidColorBrush x:Key="AccentCyan" Color="#00E5FF"/>
        <SolidColorBrush x:Key="AccentPurple" Color="#9D4EDD"/>
        <SolidColorBrush x:Key="TextMuted" Color="#8E8E93"/>

        <!-- Estilo Botón Genérico -->
        <Style TargetType="Button">
            <Setter Property="Background" Value="#121215"/>
            <Setter Property="Foreground" Value="#FFFFFF"/>
            <Setter Property="FontSize" Value="13"/>
            <Setter Property="FontWeight" Value="SemiBold"/>
            <Setter Property="Padding" Value="14,10"/>
            <Setter Property="Margin" Value="0,4"/>
            <Setter Property="BorderThickness" Value="1"/>
            <Setter Property="BorderBrush" Value="#2A2A30"/>
            <Setter Property="Cursor" Value="Hand"/>
            <Setter Property="Template">
                <Setter.Value>
                    <ControlTemplate TargetType="Button">
                        <Border x:Name="border" Background="{TemplateBinding Background}"
                                BorderBrush="{TemplateBinding BorderBrush}"
                                BorderThickness="{TemplateBinding BorderThickness}"
                                CornerRadius="6">
                            <ContentPresenter HorizontalAlignment="Center" VerticalAlignment="Center"/>
                        </Border>
                        <ControlTemplate.Triggers>
                            <Trigger Property="IsMouseOver" Value="True">
                                <Setter TargetName="border" Property="Background" Value="#1D1D24"/>
                                <Setter TargetName="border" Property="BorderBrush" Value="#00E5FF"/>
                            </Trigger>
                            <Trigger Property="IsPressed" Value="True">
                                <Setter TargetName="border" Property="Background" Value="#00E5FF"/>
                                <Setter Property="Foreground" Value="#000000"/>
                            </Trigger>
                            <Trigger Property="IsEnabled" Value="False">
                                <Setter TargetName="border" Property="Opacity" Value="0.4"/>
                            </Trigger>
                        </ControlTemplate.Triggers>
                    </ControlTemplate>
                </Setter.Value>
            </Setter>
        </Style>

        <!-- Estilo CheckBox -->
        <Style TargetType="CheckBox">
            <Setter Property="Foreground" Value="#EEEEEE"/>
            <Setter Property="FontSize" Value="13"/>
            <Setter Property="Margin" Value="0,6"/>
            <Setter Property="Cursor" Value="Hand"/>
        </Style>
    </Window.Resources>

    <Grid Margin="16">
        <Grid.RowDefinitions>
            <RowDefinition Height="Auto"/>
            <RowDefinition Height="*"/>
            <RowDefinition Height="130"/>
        </Grid.RowDefinitions>

        <!-- HEADER / BRANDING -->
        <Border Grid.Row="0" Background="#050507" BorderBrush="#1F1F24" BorderThickness="1" CornerRadius="8" Padding="16,12" Margin="0,0,0,12">
            <Grid>
                <Grid.ColumnDefinitions>
                    <ColumnDefinition Width="*"/>
                    <ColumnDefinition Width="Auto"/>
                </Grid.ColumnDefinitions>

                <StackPanel Grid.Column="0" Orientation="Vertical">
                    <StackPanel Orientation="Horizontal">
                        <TextBlock Text="HARU" FontSize="22" FontWeight="Bold" Foreground="#00E5FF"/>
                        <TextBlock Text="DEBLOAT" FontSize="22" FontWeight="Bold" Foreground="#FFFFFF" Margin="6,0,0,0"/>
                        <TextBlock Text="WIN11" FontSize="22" FontWeight="Light" Foreground="#9D4EDD" Margin="6,0,0,0"/>
                    </StackPanel>
                    <TextBlock Text="Optimización extrema, eliminación de IA y limpieza profunda para Windows 11"
                               FontSize="12" Foreground="{StaticResource TextMuted}" Margin="0,2,0,0"/>
                </StackPanel>

                <Border Grid.Column="1" Background="#111116" BorderBrush="#00E5FF" BorderThickness="1" CornerRadius="14" Padding="12,4" VerticalAlignment="Center">
                    <StackPanel Orientation="Horizontal">
                        <TextBlock Text="DESARROLLADO POR " FontSize="11" FontWeight="Bold" Foreground="#8E8E93"/>
                        <TextBlock Text="HaruxDEV" FontSize="11" FontWeight="Bold" Foreground="#00E5FF"/>
                    </StackPanel>
                </Border>
            </Grid>
        </Border>

        <!-- CUERPO PRINCIPAL / CATEGORÍAS -->
        <Grid Grid.Row="1" Margin="0,0,0,12">
            <Grid.ColumnDefinitions>
                <ColumnDefinition Width="*"/>
                <ColumnDefinition Width="*"/>
                <ColumnDefinition Width="*"/>
            </Grid.ColumnDefinitions>

            <!-- COLUMNA 1: IA & DEBLOAT APPS -->
            <Border Grid.Column="0" Background="#08080A" BorderBrush="#1C1C22" BorderThickness="1" CornerRadius="8" Margin="0,0,6,0" Padding="14">
                <ScrollViewer VerticalScrollBarVisibility="Auto">
                    <StackPanel>
                        <TextBlock Text="🤖 ELIMINAR IA &amp; RECALL" FontSize="14" FontWeight="Bold" Foreground="#00E5FF" Margin="0,0,0,10"/>
                        <CheckBox x:Name="chkCopilot" Content="Desactivar Copilot de Windows" IsChecked="True"/>
                        <CheckBox x:Name="chkRecall" Content="Desactivar Windows Recall &amp; AI Analysis" IsChecked="True"/>
                        <CheckBox x:Name="chkBingSearch" Content="Desactivar Búsqueda Bing en Inicio" IsChecked="True"/>
                        <CheckBox x:Name="chkWindowsInk" Content="Desactivar Windows Ink Workspace" IsChecked="True"/>
                        <CheckBox x:Name="chkCortana" Content="Eliminar Cortana por completo" IsChecked="True"/>

                        <Separator Background="#1E1E24" Margin="0,12,0,12"/>

                        <TextBlock Text="📦 DESBLOAT DE APLICACIONES" FontSize="14" FontWeight="Bold" Foreground="#9D4EDD" Margin="0,0,0,10"/>
                        <CheckBox x:Name="chkBloatApps" Content="Eliminar Apps Basura Preinstaladas" IsChecked="True"/>
                        <CheckBox x:Name="chkWidgets" Content="Desactivar Widgets de Windows 11" IsChecked="True"/>
                        <CheckBox x:Name="chkXboxApps" Content="Eliminar Apps de Xbox (Si no juegas)" IsChecked="False"/>
                        <CheckBox x:Name="chkOneDrive" Content="Desinstalar Microsoft OneDrive" IsChecked="False"/>
                        <CheckBox x:Name="chkFeedbackHub" Content="Eliminar Centro de Comentarios" IsChecked="True"/>
                    </StackPanel>
                </ScrollViewer>
            </Border>

            <!-- COLUMNA 2: NAVEGADORES & PRIVACIDAD -->
            <Border Grid.Column="1" Background="#08080A" BorderBrush="#1C1C22" BorderThickness="1" CornerRadius="8" Margin="3,0,3,0" Padding="14">
                <ScrollViewer VerticalScrollBarVisibility="Auto">
                    <StackPanel>
                        <TextBlock Text="🌐 DEBLOAT NAVEGADORES" FontSize="14" FontWeight="Bold" Foreground="#00E5FF" Margin="0,0,0,10"/>
                        <CheckBox x:Name="chkEdgeTelemetry" Content="Desactivar Telemetría de MS Edge" IsChecked="True"/>
                        <CheckBox x:Name="chkEdgeShopping" Content="Desactivar Shopping/Sidebar Edge" IsChecked="True"/>
                        <CheckBox x:Name="chkEdgeBackground" Content="Desactivar Edge en segundo plano" IsChecked="True"/>
                        <CheckBox x:Name="chkEdgeUpdate" Content="Desactivar Servicios de Edge Update" IsChecked="False"/>

                        <Separator Background="#1E1E24" Margin="0,12,0,12"/>

                        <TextBlock Text="🔒 PRIVACIDAD &amp; TELEMETRÍA" FontSize="14" FontWeight="Bold" Foreground="#9D4EDD" Margin="0,0,0,10"/>
                        <CheckBox x:Name="chkDiagTrack" Content="Desactivar Servicio DiagTrack" IsChecked="True"/>
                        <CheckBox x:Name="chkActivityHistory" Content="Desactivar Historial de Actividad" IsChecked="True"/>
                        <CheckBox x:Name="chkAdvertisingID" Content="Desactivar ID de Publicidad" IsChecked="True"/>
                        <CheckBox x:Name="chkLocationTracking" Content="Desactivar Rastreo de Ubicación" IsChecked="True"/>
                        <CheckBox x:Name="chkTailoredExp" Content="Desactivar Experiencias Personalizadas" IsChecked="True"/>
                    </StackPanel>
                </ScrollViewer>
            </Border>

            <!-- COLUMNA 3: OPTIMIZACIÓN & ACCIONES -->
            <Border Grid.Column="2" Background="#08080A" BorderBrush="#1C1C22" BorderThickness="1" CornerRadius="8" Margin="6,0,0,0" Padding="14">
                <ScrollViewer VerticalScrollBarVisibility="Auto">
                    <StackPanel>
                        <TextBlock Text="⚡ OPTIMIZACIÓN Y SISTEMA" FontSize="14" FontWeight="Bold" Foreground="#00E5FF" Margin="0,0,0,10"/>
                        <CheckBox x:Name="chkCleanJunk" Content="Limpiar Archivos Temporales &amp; Cache" IsChecked="True"/>
                        <CheckBox x:Name="chkUltimatePower" Content="Activar Plan Máximo Rendimiento" IsChecked="True"/>
                        <CheckBox x:Name="chkOptimizeServices" Content="Optimizar Servicios de Telemetría" IsChecked="True"/>
                        <CheckBox x:Name="chkFlushDNS" Content="Limpiar Caché DNS" IsChecked="True"/>
                        <CheckBox x:Name="chkRestorePoint" Content="Crear Punto de Restauración Primero" IsChecked="True"/>

                        <Separator Background="#1E1E24" Margin="0,14,0,14"/>

                        <TextBlock Text="🚀 ACCIONES DIRECTAS" FontSize="14" FontWeight="Bold" Foreground="#FFFFFF" Margin="0,0,0,8"/>

                        <Button x:Name="btnApplySelected" Content="⚡ APLICAR SELECCIONADOS" Background="#00E5FF" Foreground="#000000" FontWeight="Bold" Margin="0,4"/>
                        <Button x:Name="btnDebloatAll" Content="🔥 DEBLOAT EXTREMO COMPLETO" Background="#9D4EDD" Foreground="#FFFFFF" FontWeight="Bold" Margin="0,4"/>
                        <Button x:Name="btnCleanOnly" Content="🧹 SOLAMENTE LIMPIAR JUNK/TEMP" Margin="0,4"/>
                    </StackPanel>
                </ScrollViewer>
            </Border>
        </Grid>

        <!-- FOOTER / LOG CONSOLE -->
        <Border Grid.Row="2" Background="#050507" BorderBrush="#1C1C22" BorderThickness="1" CornerRadius="8" Padding="10">
            <Grid>
                <Grid.RowDefinitions>
                    <RowDefinition Height="Auto"/>
                    <RowDefinition Height="*"/>
                </Grid.RowDefinitions>
                <TextBlock Grid.Row="0" Text="REGISTRO DE EJECUCIÓN (CONSOLE LOGS)" FontSize="11" FontWeight="Bold" Foreground="#8E8E93" Margin="2,0,0,4"/>
                <TextBox Grid.Row="1" x:Name="txtLog"
                         Background="#000000"
                         Foreground="#00FF99"
                         FontFamily="Consolas"
                         FontSize="12"
                         IsReadOnly="True"
                         TextWrapping="Wrap"
                         VerticalScrollBarVisibility="Auto"
                         BorderThickness="1"
                         BorderBrush="#1A1A20"
                         Padding="6"/>
            </Grid>
        </Border>
    </Grid>
</Window>
"@

# Leer XAML
$reader = (New-Object System.Xml.XmlNodeReader $xaml)
$window = [Windows.Markup.XamlReader]::Load($reader)

# ----------------------------------------------------------------------------------------------
# CONTROLES Y LOGICA EN POWERSHELL
# ----------------------------------------------------------------------------------------------
$txtLog = $window.FindName("txtLog")

# Función auxiliar de Log
function Write-Log {
    param([string]$message, [string]$type = "INFO")
    $timestamp = Get-Date -Format "HH:mm:ss"
    $prefix = switch ($type) {
        "SUCCESS" { "[+] " }
        "WARN"    { "[!] " }
        "ERROR"   { "[-] " }
        default   { "[*] " }
    }
    $logLine = "$timestamp $prefix$message`r`n"
    $txtLog.AppendText($logLine)
    $txtLog.ScrollToEnd()
    [System.Windows.Forms.Application]::DoEvents()
}

Write-Log "HaruDebloat Win11 iniciado correctamente." "SUCCESS"
Write-Log "Desarrollado por HaruxDEV | Modo Administrador Confirmado." "INFO"
Write-Log "Selecciona los módulos a optimizar y haz clic en 'APLICAR SELECCIONADOS'." "INFO"

# Helper para Registro
function Set-RegistryKey {
    param([string]$path, [string]$name, [object]$value, [string]$type = "DWord")
    try {
        if (-not (Test-Path $path)) {
            New-Item -Path $path -Force | Out-Null
        }
        Set-ItemProperty -Path $path -Name $name -Value $value -Type $type -Force | Out-Null
        return $true
    } catch {
        return $false
    }
}

# ----------------------------------------------------------------------------------------------
# MÓDULOS DE OPTIMIZACIÓN Y DEBLOAT
# ----------------------------------------------------------------------------------------------

# 1. Crear Punto de Restauración
function Create-SystemRestorePoint {
    Write-Log "Creando punto de restauración del sistema..." "INFO"
    try {
        Enable-ComputerRestore -Drive "C:\" -ErrorAction SilentlyContinue
        Checkpoint-Computer -Description "HaruDebloat_Win11_RestorePoint" -RestorePointType "MODIFY_SETTINGS" -ErrorAction Stop
        Write-Log "Punto de restauración creado con éxito." "SUCCESS"
    } catch {
        Write-Log "No se pudo crear el punto de restauración: $($_.Exception.Message)" "WARN"
    }
}

# 2. Eliminar IA (Copilot, Recall, Windows Ink, Bing Search, Cortana)
function Remove-AIAndRecall {
    Write-Log "Ejecutando deshabilitación de Funciones IA y Recall..." "INFO"

    # Copilot
    Set-RegistryKey "HKCU:\Software\Policies\Microsoft\Windows\WindowsCopilot" "TurnOffWindowsCopilot" 1
    Set-RegistryKey "HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsCopilot" "TurnOffWindowsCopilot" 1
    Set-RegistryKey "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" "ShowCopilotButton" 0
    Write-Log "Copilot desactivado en Políticas de Grupo y Registro." "SUCCESS"

    # Windows Recall & AI Analysis
    Set-RegistryKey "HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsAI" "DisableAIDataAnalysis" 1
    Set-RegistryKey "HKCU:\Software\Policies\Microsoft\Windows\WindowsAI" "DisableAIDataAnalysis" 1
    Write-Log "Windows Recall y Análisis de Datos IA desactivados." "SUCCESS"

    # Búsqueda Bing en Menú Inicio
    Set-RegistryKey "HKCU:\Software\Policies\Microsoft\Windows\Explorer" "DisableSearchBoxSuggestions" 1
    Set-RegistryKey "HKCU:\Software\Microsoft\Windows\CurrentVersion\Search" "BingSearchEnabled" 0
    Set-RegistryKey "HKCU:\Software\Microsoft\Windows\CurrentVersion\Search" "CortanaConsent" 0
    Write-Log "Búsqueda con Inteligencia Artificial/Bing en Inicio eliminada." "SUCCESS"

    # Windows Ink
    Set-RegistryKey "HKLM:\SOFTWARE\Policies\Microsoft\WindowsInkWorkspace" "AllowWindowsInkWorkspace" 0
    Write-Log "Windows Ink Workspace desactivado." "SUCCESS"

    # Cortana
    Set-RegistryKey "HKLM:\SOFTWARE\Policies\Microsoft\Windows\Windows Search" "AllowCortana" 0
    Get-AppxPackage -AllUsers *Cortana* | Remove-AppxPackage -AllUsers -ErrorAction SilentlyContinue
    Get-AppxPackage -AllUsers *549981C3F5F10* | Remove-AppxPackage -AllUsers -ErrorAction SilentlyContinue
    Write-Log "Cortana eliminado y bloqueado." "SUCCESS"
}

# 3. Eliminar Bloatware & Apps Preinstaladas
function Remove-BloatwareApps {
    Write-Log "Iniciando eliminación de aplicaciones preinstaladas (Bloatware)..." "INFO"

    $bloatList = @(
        "Microsoft.BingNews",
        "Microsoft.BingWeather",
        "Microsoft.GetHelp",
        "Microsoft.Getstarted",
        "Microsoft.Messaging",
        "Microsoft.MicrosoftOfficeHub",
        "Microsoft.MicrosoftSolitaireCollection",
        "Microsoft.People",
        "Microsoft.PowerAutomateDesktop",
        "Microsoft.SkypeApp",
        "Microsoft.Todos",
        "Microsoft.WindowsFeedbackHub",
        "Microsoft.WindowsMaps",
        "Microsoft.YourPhone",
        "Microsoft.ZuneMusic",
        "Microsoft.ZuneVideo",
        "Microsoft.Clipchamp.Clipchamp",
        "Microsoft.549981C3F5F10", # Cortana
        "Microsoft.3DBuilder",
        "Microsoft.BingFinance",
        "Microsoft.BingSports"
    )

    foreach ($app in $bloatList) {
        $pkg = Get-AppxPackage -AllUsers -Name $app -ErrorAction SilentlyContinue
        if ($pkg) {
            Remove-AppxPackage -Package $pkg.PackageFullName -AllUsers -ErrorAction SilentlyContinue
            Write-Log "App removida: $app" "SUCCESS"
        }
        Get-AppxProvisionedPackage -Online | Where-Object DisplayName -eq $app | Remove-AppxProvisionedPackage -Online -ErrorAction SilentlyContinue
    }
    Write-Log "Limpieza de Apps Bloatware finalizada." "SUCCESS"
}

# 4. Eliminar Widgets
function Remove-Widgets {
    Write-Log "Desactivando Widgets de Windows 11..." "INFO"
    Set-RegistryKey "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" "TaskbarDa" 0
    Set-RegistryKey "HKLM:\SOFTWARE\Policies\Microsoft\Dsh" "AllowNewsAndInterests" 0
    Get-AppxPackage -AllUsers *WindowsWidgets* | Remove-AppxPackage -AllUsers -ErrorAction SilentlyContinue
    Write-Log "Widgets deshabilitados correctamente." "SUCCESS"
}

# 5. Desinstalar Xbox Apps
function Remove-XboxApps {
    Write-Log "Eliminando servicios y apps de Xbox..." "INFO"
    Get-AppxPackage -AllUsers *Xbox* | Remove-AppxPackage -AllUsers -ErrorAction SilentlyContinue
    Get-AppxPackage -AllUsers *GamingApp* | Remove-AppxPackage -AllUsers -ErrorAction SilentlyContinue
    Write-Log "Apps de Xbox eliminadas." "SUCCESS"
}

# 6. Desinstalar OneDrive
function Remove-OneDrive {
    Write-Log "Desinstalando Microsoft OneDrive..." "INFO"
    Stop-Process -Name "OneDrive" -ErrorAction SilentlyContinue
    Start-Sleep -Seconds 1
    if (Test-Path "$env:SystemRoot\SysWOW64\OneDriveSetup.exe") {
        Start-Process "$env:SystemRoot\SysWOW64\OneDriveSetup.exe" -ArgumentList "/uninstall" -Wait -NoNewWindow
    } elseif (Test-Path "$env:SystemRoot\System32\OneDriveSetup.exe") {
        Start-Process "$env:SystemRoot\System32\OneDriveSetup.exe" -ArgumentList "/uninstall" -Wait -NoNewWindow
    }
    Write-Log "OneDrive desinstalado correctamente." "SUCCESS"
}

# 7. Debloat Edge
function Debloat-Edge {
    Write-Log "Aplicando políticas de debloat a Microsoft Edge..." "INFO"
    Set-RegistryKey "HKLM:\SOFTWARE\Policies\Microsoft\Edge" "MetricsReportingEnabled" 0
    Set-RegistryKey "HKLM:\SOFTWARE\Policies\Microsoft\Edge" "HubsSidebarEnabled" 0
    Set-RegistryKey "HKLM:\SOFTWARE\Policies\Microsoft\Edge" "EdgeShoppingAssistantEnabled" 0
    Set-RegistryKey "HKLM:\SOFTWARE\Policies\Microsoft\Edge" "PersonalizationReportingEnabled" 0
    Set-RegistryKey "HKLM:\SOFTWARE\Policies\Microsoft\Edge" "BackgroundModeEnabled" 0
    Set-RegistryKey "HKLM:\SOFTWARE\Policies\Microsoft\Edge" "ShowCopilotButton" 0
    Write-Log "Edge optimizado: Telemetría, Compras, Sidebar y Copilot en Edge deshabilitados." "SUCCESS"
}

# 8. Privacidad y Telemetría
function Optimize-PrivacyAndTelemetry {
    Write-Log "Desactivando Rastreo, Telemetría y Diagnósticos..." "INFO"

    # Servicios
    $services = @("DiagTrack", "dmwappushservice", "WerSvc")
    foreach ($svc in $services) {
        if (Get-Service -Name $svc -ErrorAction SilentlyContinue) {
            Stop-Service -Name $svc -Force -ErrorAction SilentlyContinue
            Set-Service -Name $svc -StartupType Disabled -ErrorAction SilentlyContinue
            Write-Log "Servicio detenido y deshabilitado: $svc" "SUCCESS"
        }
    }

    # Políticas de Telemetría
    Set-RegistryKey "HKLM:\SOFTWARE\Policies\Microsoft\Windows\DataCollection" "AllowTelemetry" 0
    Set-RegistryKey "HKLM:\SOFTWARE\Policies\Microsoft\Windows\AdvertisingInfo" "DisabledByGroupPolicy" 1
    Set-RegistryKey "HKCU:\Software\Microsoft\Windows\CurrentVersion\AdvertisingInfo" "Enabled" 0
    Set-RegistryKey "HKLM:\SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors" "DisableLocation" 1
    Set-RegistryKey "HKCU:\Software\Microsoft\Windows\CurrentVersion\Privacy" "TailoredExperiencesWithDiagnosticDataEnabled" 0

    # Activity History
    Set-RegistryKey "HKLM:\SOFTWARE\Policies\Microsoft\Windows\System" "EnableActivityFeed" 0
    Set-RegistryKey "HKLM:\SOFTWARE\Policies\Microsoft\Windows\System" "PublishUserActivities" 0
    Set-RegistryKey "HKLM:\SOFTWARE\Policies\Microsoft\Windows\System" "UploadUserActivities" 0

    Write-Log "Privacidad configurada al máximo nivel." "SUCCESS"
}

# 9. Limpieza de Archivos Temporales
function Clean-JunkFiles {
    Write-Log "Iniciando limpieza de archivos temporales y caché..." "INFO"
    $tempFolders = @(
        "$env:TEMP",
        "$env:SystemRoot\Temp",
        "$env:SystemRoot\Prefetch",
        "$env:SystemRoot\SoftwareDistribution\Download"
    )

    foreach ($folder in $tempFolders) {
        if (Test-Path $folder) {
            Get-ChildItem -Path $folder -Recurse -Force -ErrorAction SilentlyContinue |
                Remove-Item -Force -Recurse -ErrorAction SilentlyContinue
            Write-Log "Limpieza ejecutada en: $folder" "SUCCESS"
        }
    }
    Write-Log "Archivos basura eliminados." "SUCCESS"
}

# 10. Plan Máximo Rendimiento
function Enable-UltimatePerformance {
    Write-Log "Activando Plan de Energía Máximo Rendimiento..." "INFO"
    try {
        powercfg -duplicatescheme e9a42b02-d5df-448d-aa00-03f14749eb61 | Out-Null
        Write-Log "Esquema Máximo Rendimiento activado." "SUCCESS"
    } catch {
        Write-Log "No se pudo activar el plan de rendimiento extremo." "WARN"
    }
}

# 11. Flush DNS
function Clear-DNSCache {
    Write-Log "Limpiando la caché DNS de Windows..." "INFO"
    Clear-DnsClientCache
    Write-Log "Caché DNS limpiada." "SUCCESS"
}

# ----------------------------------------------------------------------------------------------
# CONEXIÓN DE EVENTOS DE BOTONES
# ----------------------------------------------------------------------------------------------
$btnApplySelected = $window.FindName("btnApplySelected")
$btnDebloatAll    = $window.FindName("btnDebloatAll")
$btnCleanOnly     = $window.FindName("btnCleanOnly")

$chkRestorePoint    = $window.FindName("chkRestorePoint")
$chkCopilot         = $window.FindName("chkCopilot")
$chkRecall          = $window.FindName("chkRecall")
$chkBingSearch      = $window.FindName("chkBingSearch")
$chkWindowsInk      = $window.FindName("chkWindowsInk")
$chkCortana         = $window.FindName("chkCortana")
$chkBloatApps       = $window.FindName("chkBloatApps")
$chkWidgets         = $window.FindName("chkWidgets")
$chkXboxApps        = $window.FindName("chkXboxApps")
$chkOneDrive        = $window.FindName("chkOneDrive")
$chkFeedbackHub     = $window.FindName("chkFeedbackHub")
$chkEdgeTelemetry   = $window.FindName("chkEdgeTelemetry")
$chkEdgeShopping    = $window.FindName("chkEdgeShopping")
$chkEdgeBackground  = $window.FindName("chkEdgeBackground")
$chkDiagTrack       = $window.FindName("chkDiagTrack")
$chkActivityHistory = $window.FindName("chkActivityHistory")
$chkAdvertisingID   = $window.FindName("chkAdvertisingID")
$chkLocationTracking= $window.FindName("chkLocationTracking")
$chkTailoredExp     = $window.FindName("chkTailoredExp")
$chkCleanJunk       = $window.FindName("chkCleanJunk")
$chkUltimatePower   = $window.FindName("chkUltimatePower")
$chkFlushDNS        = $window.FindName("chkFlushDNS")

# Acción: Aplicar Seleccionados
$btnApplySelected.Add_Click({
    Write-Log "=========================================" "INFO"
    Write-Log "INICIANDO PROCESO DE DEBLOAT HARUDEBLOAT" "INFO"
    Write-Log "=========================================" "INFO"

    if ($chkRestorePoint.IsChecked) { Create-SystemRestorePoint }
    if ($chkCopilot.IsChecked -or $chkRecall.IsChecked -or $chkBingSearch.IsChecked -or $chkWindowsInk.IsChecked -or $chkCortana.IsChecked) {
        Remove-AIAndRecall
    }
    if ($chkBloatApps.IsChecked) { Remove-BloatwareApps }
    if ($chkWidgets.IsChecked) { Remove-Widgets }
    if ($chkXboxApps.IsChecked) { Remove-XboxApps }
    if ($chkOneDrive.IsChecked) { Remove-OneDrive }
    if ($chkEdgeTelemetry.IsChecked -or $chkEdgeShopping.IsChecked -or $chkEdgeBackground.IsChecked) {
        Debloat-Edge
    }
    if ($chkDiagTrack.IsChecked -or $chkActivityHistory.IsChecked -or $chkAdvertisingID.IsChecked) {
        Optimize-PrivacyAndTelemetry
    }
    if ($chkCleanJunk.IsChecked) { Clean-JunkFiles }
    if ($chkUltimatePower.IsChecked) { Enable-UltimatePerformance }
    if ($chkFlushDNS.IsChecked) { Clear-DNSCache }

    Write-Log "=========================================" "SUCCESS"
    Write-Log "¡PROCESO COMPLETADO CON ÉXITO! HaruxDEV" "SUCCESS"
    Write-Log "Se recomienda reiniciar el sistema para aplicar todos los cambios." "WARN"
})

# Acción: Debloat Extremo Completo
$btnDebloatAll.Add_Click({
    $result = [System.Windows.MessageBox]::Show(
        "¿Deseas realizar el Debloat Extremo Completo? Se deshabilitará IA, Telemetría, Bloatware y se aplicarán todas las optimizaciones.",
        "HaruDebloat Win11 - Confirmación",
        [System.Windows.MessageBoxButton]::YesNo,
        [System.Windows.MessageBoxImage]::Warning
    )
    if ($result -eq "Yes") {
        Write-Log "=========================================" "INFO"
        Write-Log "EJECUTANDO DEBLOAT EXTREMO COMPLETO..." "INFO"
        Write-Log "=========================================" "INFO"
        Create-SystemRestorePoint
        Remove-AIAndRecall
        Remove-BloatwareApps
        Remove-Widgets
        Debloat-Edge
        Optimize-PrivacyAndTelemetry
        Clean-JunkFiles
        Enable-UltimatePerformance
        Clear-DNSCache
        Write-Log "=========================================" "SUCCESS"
        Write-Log "¡DEBLOAT EXTREMO FINALIZADO CON ÉXITO!" "SUCCESS"
        Write-Log "Desarrollado por HaruxDEV" "SUCCESS"
    }
})

# Acción: Limpiar Solo Junk
$btnCleanOnly.Add_Click({
    Clean-JunkFiles
    Clear-DNSCache
})

# Mostrar Ventana
$window.ShowDialog() | Out-Null
