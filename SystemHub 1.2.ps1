# necessario -Version 5.1 Powershell
# ============================================================
# SystemHub - funcoes basicas suporte TI
# PowerShell 5.1+ c/ WPF
# ============================================================
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName PresentationFramework, PresentationCore, WindowsBase, System.Xaml, Microsoft.VisualBasic
trap {
    $details = $_.Exception.Message
    try {
        [System.Windows.MessageBox]::Show(
            "O SystemHub encontrou um erro durante a inicialização:`n`n$details",
            'SystemHub - Erro de inicialização',
            [System.Windows.MessageBoxButton]::OK,
            [System.Windows.MessageBoxImage]::Error
        ) | Out-Null
    } catch {
        Write-Error $details
        Read-Host 'Pressione ENTER para fechar'
    }
    break
}
# ============================================================
# força admin
# ============================================================
#$identity  = [Security.Principal.WindowsIdentity]::GetCurrent()
#$principal = New-Object Security.Principal.WindowsPrincipal($identity)
#if (-not $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
#    try {
#        $quotedScript = '"' + $PSCommandPath + '"'
#        $argumentLine = '-NoProfile -ExecutionPolicy Bypass -File ' + $quotedScript
#        Start-Process `
#            -FilePath "$env:SystemRoot\System32\WindowsPowerShell\v1.0\powershell.exe" `
#            -ArgumentList $argumentLine `
#            -Verb RunAs | Out-Null
#    } catch {
#        [System.Windows.MessageBox]::Show(
#            "O SystemHub precisa de permissões administrativas.`n`n$($_.Exception.Message)",
#            'SystemHub - Permissão necessária',
#            'OK',
#            'Warning'
#        ) | Out-Null
#    }
#    exit
#}
# ============================================================
# INTERFACE XAML
# ============================================================
[xml]$xaml = @'
<Window xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
        xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
        Title=" "
		Height="480"
        Width="530"
        MinHeight="480"
        MinWidth="530"
		MaxHeight="480"
		MaxWidth="530"
        WindowStartupLocation="CenterScreen"
        Background="#F5F7FA"
        FontFamily="Segoe UI"
        ResizeMode="NoResize">

    <Window.Resources>

        <Style x:Key="ToolButton" TargetType="Button">

            <Setter Property="Background" Value="#FFFFFF"/>
            <Setter Property="Foreground" Value="#34495E"/>
            <Setter Property="BorderBrush" Value="#8297AC"/>
            <Setter Property="BorderThickness" Value="1"/>
            <Setter Property="Padding" Value="8,2"/>
            <Setter Property="FontSize" Value="11"/>
            <Setter Property="HorizontalContentAlignment" Value="Center"/>
			<Setter Property="VerticalContentAlignment" Value="Center"/>
            <Setter Property="Cursor" Value="Hand"/>

            <Setter Property="Template">
                <Setter.Value>

                    <ControlTemplate TargetType="Button">

                        <Border x:Name="Bd"
                                Background="{TemplateBinding Background}"
                                BorderBrush="{TemplateBinding BorderBrush}"
                                BorderThickness="{TemplateBinding BorderThickness}"
                                CornerRadius="4"
                                Padding="{TemplateBinding Padding}">

                            <ContentPresenter
								HorizontalAlignment="Center"
								VerticalAlignment="Center"
								RecognizesAccessKey="True"/>

                        </Border>

                        <ControlTemplate.Triggers>

                            <Trigger Property="IsMouseOver" Value="True">

                                <Setter TargetName="Bd"
                                        Property="Background"
                                        Value="#EAF1F7"/>

                                <Setter TargetName="Bd"
                                        Property="BorderBrush"
                                        Value="#426B91"/>

                            </Trigger>

                            <Trigger Property="IsPressed" Value="True">

                                <Setter TargetName="Bd"
                                        Property="Background"
                                        Value="#DCE7F0"/>

                            </Trigger>

                            <Trigger Property="IsEnabled" Value="False">

                                <Setter TargetName="Bd"
                                        Property="Background"
                                        Value="#F0F2F4"/>

                                <Setter Property="Foreground"
                                        Value="#A3ADB7"/>

                                <Setter TargetName="Bd"
                                        Property="BorderBrush"
                                        Value="#D5DADF"/>

                                <Setter Property="Cursor"
                                        Value="Arrow"/>

                            </Trigger>

                        </ControlTemplate.Triggers>

                    </ControlTemplate>

                </Setter.Value>
            </Setter>

        </Style>

    </Window.Resources>

    <Grid>

		<Grid.RowDefinitions>
			<RowDefinition Height="48"/>
			<RowDefinition Height="*"/>
			<RowDefinition Height="25"/>
		</Grid.RowDefinitions>

    <!-- CABEÇALHO -->

		<Border Grid.Row="0"
				Background="#FFFFFF"
				BorderBrush="#DCE3E9"
				BorderThickness="0,0,0,1">

			<Grid Margin="14,0">

				<Grid.ColumnDefinitions>
					<ColumnDefinition Width="*"/>
					<ColumnDefinition Width="Auto"/>
				</Grid.ColumnDefinitions>

				<StackPanel VerticalAlignment="Center">
					<!-- ÍCONE ANIMADO -->
					<TextBlock Text="🛠️"
							   FontFamily="Segoe UI Emoji"
							   FontSize="19"
							   Foreground="#29445D"
							   VerticalAlignment="Center"/>

					<!-- NOME SYSTEMHUB -->
					<TextBlock Text="SystemHub"
							   FontSize="19"
							   FontFamily="Arial Rounded MT Bold"
							   FontWeight="SemiBold"
							   Foreground="#29445D"
							   VerticalAlignment="Center"
							   Margin="27,-25,0,0"/>

					<TextBlock Text="Desenvolvido por Guilherme Augusto"
							   FontSize="9"
							   Foreground="#7B8996"/>

				</StackPanel>

				<StackPanel Grid.Column="1"
							VerticalAlignment="Center"
							HorizontalAlignment="Right">

					<TextBlock x:Name="ComputerNameText"
							   Text="NOME-DO-COMPUTADOR"
							   FontSize="11"
							   FontWeight="SemiBold"
							   Foreground="#29445D"
							   TextAlignment="Right"/>

					<TextBlock x:Name="HardwareInfoText"
							   Text="Identificando hardware..."
							   FontSize="9"
							   Foreground="#7B8996"
							   TextAlignment="Right"
							   Margin="0,3,0,0"/>

				</StackPanel>

			</Grid>

		</Border>

    <!-- ÁREA PRINCIPAL -->

    <Grid Grid.Row="1" Margin="12,10">

        <Grid.ColumnDefinitions>
            <ColumnDefinition Width="40*"/>
            <ColumnDefinition Width="60*"/>
        </Grid.ColumnDefinitions>

        <!-- MENU LATERAL -->

        <Border Grid.Column="0"
                Background="#FFFFFF"
                BorderBrush="#E0E6EB"
                BorderThickness="1"
                CornerRadius="6"
                Padding="9"
                Margin="-5,0,90,0">

            <StackPanel>

                <!-- <TextBlock Text="FERRAMENTAS" teste sem o nome lateral -->
                <!--           FontSize="10" -->
                <!--           FontWeight="Bold" -->
                <!--           Foreground="#718496" -->
                <!--           Margin="3,3,0,12"/> -->

                <StackPanel x:Name="MenuArea"/>

            </StackPanel>

        </Border>

        <!-- ÁREA DAS FERRAMENTAS -->

        <Border Grid.Column="1"
                Background="#FFFFFF"
                BorderBrush="#E0E6EB"
                BorderThickness="1"
                CornerRadius="6"
                Padding="10"
                Margin="-80,0,0,0">

            <ScrollViewer VerticalScrollBarVisibility="Auto"
                          HorizontalScrollBarVisibility="Disabled">

                <StackPanel x:Name="ToolArea"/>

            </ScrollViewer>

        </Border>

    </Grid>

    <!-- RODAPÉ -->

    <Border Grid.Row="2"
        Background="#F3F5F8"
        BorderBrush="#E1E5EB"
        BorderThickness="0,1,0,0">

    <Grid Margin="12,0">

        <Grid.ColumnDefinitions>
            <ColumnDefinition Width="*"/>
            <ColumnDefinition Width="Auto"/>
        </Grid.ColumnDefinitions>

        <!-- MONITORAMENTO DE RECURSOS -->
        <StackPanel Grid.Column="0"
                    Orientation="Horizontal"
                    VerticalAlignment="Center">

            <!-- MEMÓRIA -->
            <TextBlock x:Name="RamLabel"
					   Text="RAM"
                       FontSize="9"
                       FontWeight="SemiBold"
                       Foreground="#42586B"
                       VerticalAlignment="Center"
                       Margin="0,0,4,0"/>

            <ProgressBar x:Name="RamProgress"
                         Width="35"
                         Height="6"
                         Minimum="0"
                         Maximum="100"
                         Value="0"
                         VerticalAlignment="Center"/>

            <TextBlock x:Name="RamPercent"
                       Text="0%"
                       FontSize="9"
                       Foreground="#42586B"
                       VerticalAlignment="Center"
                       Margin="4,0,12,0"/>

            <!-- DISCO -->
            <TextBlock x:Name="DiskLabel"
					   Text="DISCO"
                       FontSize="9"
                       FontWeight="SemiBold"
                       Foreground="#42586B"
                       VerticalAlignment="Center"
                       Margin="0,0,4,0"/>

            <ProgressBar x:Name="DiskProgress"
                         Width="35"
                         Height="6"
                         Minimum="0"
                         Maximum="100"
                         Value="0"
                         VerticalAlignment="Center"/>

            <TextBlock x:Name="DiskPercent"
                       Text="0%"
                       FontSize="9"
                       Foreground="#42586B"
                       VerticalAlignment="Center"
                       Margin="4,0,12,0"/>

            <!-- CPU -->
            <TextBlock x:Name="CpuLabel"
					   Text="CPU"
                       FontSize="9"
                       FontWeight="SemiBold"
                       Foreground="#42586B"
                       VerticalAlignment="Center"
                       Margin="0,0,4,0"/>

            <TextBlock x:Name="CpuPercent"
                       Text="0%"
                       FontSize="9"
                       FontWeight="Bold"
                       Foreground="#087F91"
                       VerticalAlignment="Center"/>

        </StackPanel>

        <!-- PROGRESSO DAS OPERAÇÕES E LOG -->
        <StackPanel Grid.Column="1"
                    Orientation="Horizontal"
                    VerticalAlignment="Center">

            <ProgressBar x:Name="Progress"
                         Width="60"
                         Height="6"
                         Minimum="0"
                         Maximum="100"
                         IsIndeterminate="False"
                         VerticalAlignment="Center"
                         Margin="0,0,8,0"/>

            <Button x:Name="BtnLog"
                    Content="📋"
                    Width="25"
                    Height="22"
                    FontSize="12"
                    Padding="0"
                    Background="Transparent"
					BorderThickness="0"
					BorderBrush="Transparent"
					Focusable="False"
					Cursor="Hand"
					ToolTip="Visualizar histórico de operações"/>

        </StackPanel>

    </Grid>
</Border>

</Grid>

</Window>
'@
# ============================================================
# CARREGAMENTO DA INTERFACE
# ============================================================
$reader = New-Object System.Xml.XmlNodeReader $xaml
$Window = [Windows.Markup.XamlReader]::Load($reader)
$Progress     = $Window.FindName('Progress')
$ToolArea     = $Window.FindName('ToolArea')
$MenuArea     = $Window.FindName('MenuArea')
$BtnLog       = $Window.FindName('BtnLog')
# Monitoramento
$RamProgress = $Window.FindName('RamProgress')
$RamPercent  = $Window.FindName('RamPercent')
$DiskProgress = $Window.FindName('DiskProgress')
$DiskPercent  = $Window.FindName('DiskPercent')
$CpuPercent = $Window.FindName('CpuPercent')
$RamLabel  = $Window.FindName('RamLabel')
$DiskLabel = $Window.FindName('DiskLabel')
$CpuLabel  = $Window.FindName('CpuLabel')
# ============================================================
# ATALHOS DO MONITORAMENTO DE RECURSOS
# ============================================================
# ------------------------------------------------------------
# GERENCIADOR DE TAREFAS - DESEMPENHO
# ------------------------------------------------------------
$OpenTaskManager = {
    try {
        Start-Process -FilePath "$env:SystemRoot\System32\Taskmgr.exe"
    }
    catch {
        [System.Windows.MessageBox]::Show(
            "Não foi possível abrir o Gerenciador de Tarefas.`n`n$($_.Exception.Message)",
            "SystemHub",
            "OK",
            "Warning"
        ) | Out-Null
    }
}
# ------------------------------------------------------------
# GERENCIAMENTO DE DISCO
# ------------------------------------------------------------
$OpenDiskManager = {
    try {
        Start-Process -FilePath "$env:SystemRoot\System32\diskmgmt.msc"
    }
    catch {
        [System.Windows.MessageBox]::Show(
            "Não foi possível abrir o Gerenciamento de Disco.`n`n$($_.Exception.Message)",
            "SystemHub",
            "OK",
            "Warning"
        ) | Out-Null
    }
}
# ------------------------------------------------------------
# CLIQUES - RAM
# ------------------------------------------------------------
$RamLabel.Add_MouseLeftButtonUp($OpenTaskManager)
$RamProgress.Add_MouseLeftButtonUp($OpenTaskManager)
$RamPercent.Add_MouseLeftButtonUp($OpenTaskManager)
# ------------------------------------------------------------
# CLIQUES - CPU
# ------------------------------------------------------------
$CpuLabel.Add_MouseLeftButtonUp($OpenTaskManager)
$CpuPercent.Add_MouseLeftButtonUp($OpenTaskManager)
# ------------------------------------------------------------
# CLIQUES - DISCO
# ------------------------------------------------------------
$DiskLabel.Add_MouseLeftButtonUp($OpenDiskManager)
$DiskProgress.Add_MouseLeftButtonUp($OpenDiskManager)
$DiskPercent.Add_MouseLeftButtonUp($OpenDiskManager)
# ============================================================
# IDENTIFICAÇÃO DO COMPUTADOR E HARDWARE
# ============================================================
$ComputerNameText = $Window.FindName('ComputerNameText')
$HardwareInfoText = $Window.FindName('HardwareInfoText')
try {
    # --------------------------------------------------------
    # NOME DO COMPUTADOR
    # --------------------------------------------------------
    $ComputerNameText.Text = $env:COMPUTERNAME
    # --------------------------------------------------------
    # PROCESSADOR - IDENTIFICAÇÃO RESUMIDA
    # --------------------------------------------------------
    $CPU = Get-CimInstance Win32_Processor |
        Select-Object -First 1
    $CPUName = $CPU.Name
    if ($CPUName -match 'Intel.*Core.*i([3579])-\s*(\d{4,5})') {
        $Model = $Matches[2]
        $Generation = if ($Model.Length -eq 5) {
            [int]$Model.Substring(0,2)
        }
        else {
            [int]$Model.Substring(0,1)
        }
        $CPUShort = "Intel i$($Matches[1]) ${Generation}ª"
    }
    elseif ($CPUName -match 'AMD.*Ryzen\s+([3579])\s+(\d+)') {
        $CPUShort = "AMD Ryzen $($Matches[1])"
    }
    else {
        $CPUShort = $CPUName
    }
    # --------------------------------------------------------
    # MEMÓRIA RAM
    # --------------------------------------------------------
    $RAM = Get-CimInstance Win32_ComputerSystem
    $RAMGB = [math]::Round(
        $RAM.TotalPhysicalMemory / 1GB
    )
    # --------------------------------------------------------
    # DISCOS FÍSICOS - CAPACIDADE TOTAL
    # --------------------------------------------------------
    $PhysicalDisks = @(Get-PhysicalDisk -ErrorAction Stop)
    $DiskInfo = @()
    $SSD = ($PhysicalDisks |
        Where-Object MediaType -eq 'SSD' |
        Measure-Object -Property Size -Sum).Sum
    $HDD = ($PhysicalDisks |
        Where-Object MediaType -eq 'HDD' |
        Measure-Object -Property Size -Sum).Sum
    if ($SSD -gt 0) {
        $SSDGB = [math]::Round($SSD / 1GB)
        $DiskInfo += "${SSDGB}GB SSD"
    }
    if ($HDD -gt 0) {
        $HDDGB = [math]::Round($HDD / 1GB)
        $DiskInfo += "${HDDGB}GB HD"
    }
    if ($DiskInfo.Count -eq 0) {
        $DiskInfo += 'Disco não identificado'
    }
    # --------------------------------------------------------
    # INFORMAÇÕES RESUMIDAS
    # --------------------------------------------------------
    $HardwareInfoText.Text = "$CPUShort | ${RAMGB}GB | $($DiskInfo -join ' + ')"
}
catch {
    $HardwareInfoText.Text = 'Informações de hardware indisponíveis'
    Add-Log "Aviso: Falha ao identificar hardware: $($_.Exception.Message)"
}
# ============================================================
# LOG
# ============================================================
function Add-Log([string]$Message) {
    $stamp = Get-Date -Format 'HH:mm:ss'
    $LogBox.AppendText("[$stamp] $Message`r`n")
    $LogBox.ScrollToEnd()
}
# ============================================================
# LOG DO SYSTEMHUB
# ============================================================
$script:LogHistory = New-Object System.Collections.Generic.List[string]
function Add-Log {
    param(
        [string]$Message
    )
    $stamp = Get-Date -Format 'HH:mm:ss'
    $entry = "[$stamp] $Message"
    $script:LogHistory.Add($entry)
    # Atualiza popup caso esteja aberto
    if ($script:LogTextBox) {
        $script:LogTextBox.AppendText("$entry`r`n")
        $script:LogTextBox.ScrollToEnd()
    }
}
# ============================================================
# JANELA DE LOG
# ============================================================
function Show-LogWindow {
    if ($script:LogWindow -and $script:LogWindow.IsVisible) {
        $script:LogWindow.Activate()
        return
    }
    $logWindow = New-Object Windows.Window
    $logWindow.Title = 'SystemHub - Histórico de Operações'
    $logWindow.Width = 600
    $logWindow.Height = 420
    $logWindow.MinWidth = 500
    $logWindow.MinHeight = 300
    $logWindow.WindowStartupLocation = 'CenterOwner'
    $logWindow.Owner = $Window
    $logWindow.Background = '#F5F7FA'
    $logWindow.FontFamily = 'Segoe UI'
    $grid = New-Object Windows.Controls.Grid
    $grid.Margin = '14'
    $grid.RowDefinitions.Add(
        (New-Object Windows.Controls.RowDefinition -Property @{
            Height = 'Auto'
        })
    )
    $grid.RowDefinitions.Add(
        (New-Object Windows.Controls.RowDefinition -Property @{
            Height = '*'
        })
    )
    $grid.RowDefinitions.Add(
        (New-Object Windows.Controls.RowDefinition -Property @{
            Height = 'Auto'
        })
    )
    # TÍTULO
    $title = New-Object Windows.Controls.TextBlock
    $title.Text = 'HISTÓRICO DE OPERAÇÕES'
    $title.FontSize = 15
    $title.FontWeight = 'SemiBold'
    $title.Foreground = '#29445D'
    $title.Margin = '0,0,0,10'
    [Windows.Controls.Grid]::SetRow($title, 0)
    $grid.Children.Add($title) | Out-Null
    # CAMPO DE LOG
    $txtLog = New-Object Windows.Controls.TextBox
    $txtLog.IsReadOnly = $true
    $txtLog.AcceptsReturn = $true
    $txtLog.TextWrapping = 'Wrap'
    $txtLog.VerticalScrollBarVisibility = 'Auto'
    $txtLog.FontFamily = 'Consolas'
    $txtLog.FontSize = 10
    $txtLog.Background = '#FFFFFF'
    $txtLog.Foreground = '#42586B'
    $txtLog.BorderBrush = '#DCE3E9'
    $txtLog.Padding = '8'
    $script:LogTextBox = $txtLog
    # Recupera histórico anterior
    $txtLog.Text = $script:LogHistory -join "`r`n"
    $txtLog.ScrollToEnd()
    [Windows.Controls.Grid]::SetRow($txtLog, 1)
    $grid.Children.Add($txtLog) | Out-Null
    # BOTÃO FECHAR
    $btnClose = New-Object Windows.Controls.Button
    $btnClose.Content = 'Fechar'
    $btnClose.Width = 85
    $btnClose.Height = 28
    $btnClose.Margin = '0,10,0,0'
    $btnClose.HorizontalAlignment = 'Right'
    $btnClose.Background = '#426B91'
    $btnClose.Foreground = '#FFFFFF'
    $btnClose.BorderThickness = 0
    [Windows.Controls.Grid]::SetRow($btnClose, 2)
    $grid.Children.Add($btnClose) | Out-Null
    $btnClose.Add_Click({
        $script:LogWindow.Close()
    })
    $logWindow.Content = $grid
    $script:LogWindow = $logWindow
    $logWindow.Add_Closed({
        $script:LogTextBox = $null
        $script:LogWindow = $null
    })
    $logWindow.ShowDialog() | Out-Null
}
# ============================================================
# EVENTO DO BOTÃO LOG
# ============================================================
$BtnLog.Add_Click({
    Show-LogWindow
})
# ============================================================
# MENSAGENS
# ============================================================
function Show-Result(
    [string]$Title,
    [string]$Message,
    [bool]$Success = $true
) {
    $icon = if ($Success) {
        [System.Windows.MessageBoxImage]::Information
    } else {
        [System.Windows.MessageBoxImage]::Error
    }
    [System.Windows.MessageBox]::Show(
        $Window,
        $Message,
        $Title,
        [System.Windows.MessageBoxButton]::OK,
        $icon
    ) | Out-Null
}
# ============================================================
# EXECUÇÃO EM SEGUNDO PLANO
# ============================================================
function Start-BackgroundTask {
    param(
        [Parameter(Mandatory)]
        [string]$Name,
        [Parameter(Mandatory)]
        [scriptblock]$Action,
        [object[]]$ArgumentList = @()
    )
    if ($script:CurrentJob -and $script:CurrentJob.State -eq 'Running') {
        Show-Result 'SystemHub' 'Já existe uma operação em andamento. Aguarde a conclusão.' $false
        return
    }
    $Progress.IsIndeterminate = $true
    Add-Log "Iniciando: $Name"
    $script:CurrentJob = Start-Job `
        -Name 'SystemHubTask' `
        -ScriptBlock $Action `
        -ArgumentList $ArgumentList
    $script:JobTimer = New-Object Windows.Threading.DispatcherTimer
    $script:JobTimer.Interval = [TimeSpan]::FromMilliseconds(700)
    $script:JobTimer.Add_Tick({
        if (
            $script:CurrentJob -and
            $script:CurrentJob.State -ne 'Running' -and
            $script:CurrentJob.State -ne 'NotStarted'
        ) {
            $script:JobTimer.Stop()
            $state = $script:CurrentJob.State
            $output = Receive-Job -Job $script:CurrentJob 2>&1 | Out-String
            $reason = if ($script:CurrentJob.ChildJobs[0].JobStateInfo.Reason) {
                $script:CurrentJob.ChildJobs[0].JobStateInfo.Reason.Message
            } else {
                ''
            }
            Remove-Job -Job $script:CurrentJob -Force -ErrorAction SilentlyContinue
            $script:CurrentJob = $null
            $Progress.IsIndeterminate = $false
            $Progress.Value = 0
            if ($state -eq 'Completed') {
                Add-Log "Concluído: $Name"
                if ([string]::IsNullOrWhiteSpace($output)) {
                    $output = 'Operação concluída com sucesso.'
                }
                Show-Result 'Operação concluída' $output.Trim() $true
            } else {
                Add-Log "Erro: $Name - $reason"
                $message = if ($reason) {
                    $reason
                } elseif ($output.Trim()) {
                    $output.Trim()
                } else {
                    'A operação não foi concluída.'
                }
                Show-Result 'Erro na operação' $message $false
            }
        }
    })
    $script:JobTimer.Start()
}
# ============================================================
# MENU DE NAVEGAÇÃO
# ============================================================
$script:CategoryPanels = @{}
$script:CurrentCategory = $null
$script:ButtonPanel = $null
# ============================================================
# CRIAR CATEGORIA
# ============================================================
function Add-Section {
    param(
        [string]$Title,
        [string]$Subtitle
    )
    # Cria um painel exclusivo para esta categoria
    $categoryPanel = New-Object System.Windows.Controls.StackPanel
    $categoryPanel.Visibility = [System.Windows.Visibility]::Collapsed
    # Registra o painel
    $script:CategoryPanels[$Title] = $categoryPanel
    # Adiciona o painel à área direita
    $ToolArea.Children.Add($categoryPanel) | Out-Null
    # IMPORTANTE:
    # Atualiza a categoria atual para que os próximos
    # grupos e botões sejam adicionados ao painel correto.
    $script:CurrentCategory = $Title
    # Cria o botão no menu esquerdo
    $menuButton = New-Object System.Windows.Controls.Button
    $menuButton.Content = $Title
    $menuButton.Height = 35
    $menuButton.Margin = '0,0,0,6'
    $menuButton.HorizontalContentAlignment = 'Left'
    $menuButton.Padding = '10,5'
    $menuButton.Background = '#FFFFFF'
    $menuButton.Foreground = '#42586B'
    $menuButton.BorderBrush = '#DCE3E9'
    $menuButton.FontSize = 11
    $menuButton.FontWeight = 'SemiBold'
    $menuButton.Cursor = 'Hand'
    $menuButton.ToolTip = $Subtitle
    $menuButton.Style = $Window.FindResource('ToolButton')
    # Guarda o nome da categoria para o evento
    $targetTitle = $Title
    $menuButton.Add_Click({
        Show-Category $targetTitle
    }.GetNewClosure())
    $MenuArea.Children.Add($menuButton) | Out-Null
}
# ============================================================
# EXIBIR SOMENTE A CATEGORIA SELECIONADA
# ============================================================
function Show-Category {
    param(
        [string]$Title
    )
    if (-not $script:CategoryPanels.ContainsKey($Title)) {
        return
    }
    # Esconde todas as categorias
    foreach ($category in $script:CategoryPanels.Keys) {
        $script:CategoryPanels[$category].Visibility =
            [System.Windows.Visibility]::Collapsed
    }
    # Exibe somente a categoria selecionada
    $script:CategoryPanels[$Title].Visibility =
        [System.Windows.Visibility]::Visible
    $script:CurrentCategory = $Title
}
# ============================================================
# GRUPOS DE BOTÕES
# ============================================================
function New-ButtonGroup {
    $panel = New-Object Windows.Controls.StackPanel
    $panel.Margin = '0,0,0,10'
    $script:ButtonPanel = $panel
    $script:CategoryPanels[$script:CurrentCategory].Children.Add(
        $panel
    ) | Out-Null
}
# ============================================================
# ADICIONAR FERRAMENTA
# ============================================================
function Add-ToolButton {
    param(
        [int]$Number,
        [string]$Label,
        [scriptblock]$Action,
        [bool]$Enabled = $true
    )
    $button = New-Object Windows.Controls.Button
    $button.Content = $Label
    $button.Style = $Window.FindResource('ToolButton')
    $button.IsEnabled = $Enabled
    $button.Height = 30
    $button.Margin = '0,0,0,6'
    $button.HorizontalAlignment = 'Stretch'
    $button.HorizontalContentAlignment = 'Left'
    $button.Padding = '10,4'
    $button.FontSize = 10
    $button.ToolTip = if ($Enabled) {
        "Executar: $Label"
    }
    else {
        'Função reservada - ainda não configurada'
    }
    if ($Enabled -and $Action) {
        $button.Add_Click($Action)
    }
    $script:ButtonPanel.Children.Add($button) | Out-Null
}
# ============================================================
# 1 - LIMPEZA DE TEMPORÁRIOS
# ============================================================
$actTemp = {
    Start-BackgroundTask 'Limpeza Temporários' {
        $paths = @(
            "$env:WINDIR\Temp"
            "$env:LOCALAPPDATA\Temp"
        ) | Select-Object -Unique
        $removidos = 0
        $ignorados = 0
        foreach ($path in $paths) {
            if (Test-Path -LiteralPath $path) {
                $items = Get-ChildItem -LiteralPath $path -Force -ErrorAction SilentlyContinue
                foreach ($item in $items) {
                    try {
                        Remove-Item -LiteralPath $item.FullName -Recurse -Force -ErrorAction Stop
                        $removidos++
                    }
                    catch {
                        $ignorados++
                    }
                }
            }
        }
        if ($ignorados -gt 0) {
            "Limpeza concluída! $removidos itens removidos. Aviso: $ignorados itens não puderam ser removidos porque estavam em uso ou bloqueados."
        }
        else {
            "Limpeza concluída! $removidos itens removidos. Nenhum arquivo ficou pendente."
        }
    }
}
# ============================================================
# 2 - LIMPEZA DE DISCO
# ============================================================
$actCleanMgr = {
    try {
        Start-Process cleanmgr.exe
        Add-Log 'Cleanmgr aberto.'
    } catch {
        Show-Result 'Erro' $_.Exception.Message $false
    }
}
# ============================================================
# 3 - SFC
# ============================================================
$actSfc = {
    Start-BackgroundTask 'Verifica Disco (SFC)' {
        $p = Start-Process `
            -FilePath 'sfc.exe' `
            -ArgumentList '/scannow' `
            -Wait `
            -PassThru `
            -WindowStyle Hidden
        if ($p.ExitCode -ne 0) {
            throw "SFC terminou com código $($p.ExitCode). Consulte o log CBS do Windows."
        }
        'Verificação SFC concluída. Consulte o resultado no log CBS para detalhes, caminho "C:\Windows\Logs\CBS\CBS.log".'
    }
}
# ============================================================
# 4 - DISM
# ============================================================
$actDism = {
    Start-BackgroundTask 'Repara Disco (DISM)' {
        $p = Start-Process `
            -FilePath 'dism.exe' `
            -ArgumentList '/Online','/Cleanup-Image','/RestoreHealth' `
            -Wait `
            -PassThru `
            -WindowStyle Hidden
        if ($p.ExitCode -ne 0) {
            throw "DISM terminou com código $($p.ExitCode)."
        }
        'Restauração da imagem do Windows concluída.'
    }
}
# ============================================================
# 5 - SAÚDE DO DISCO
# ============================================================
$actDiskHealth = {
    try {
        # ============================================================
        # FUNÇÃO: CONSULTAR SAÚDE DOS DISCOS
        # ============================================================
        $GetDiskReport = {
            $disks = @(Get-PhysicalDisk -ErrorAction Stop)
            if (-not $disks.Count) {
                throw 'O Windows não retornou discos físicos compatíveis.'
            }
            $report = foreach ($disk in $disks) {
                $reliability = $null
                try {
                    $reliability = $disk |
                        Get-StorageReliabilityCounter -ErrorAction Stop
                }
                catch {
                    $reliability = $null
                }
                # Capacidade
                $capacity = if ($disk.Size -gt 0) {
                    "{0:N1} GB" -f ($disk.Size / 1GB)
                }
                else {
                    "Não disponível"
                }
                # Temperatura atual
                $temperature = if ($null -ne $reliability.Temperature) {
                    "$($reliability.Temperature) °C"
                }
                else {
                    "Não disponível"
                }
                # Temperatura máxima
                $temperatureMax = if ($null -ne $reliability.TemperatureMax) {
                    "$($reliability.TemperatureMax) °C"
                }
                else {
                    "Não disponível"
                }
                # Horas de funcionamento
                $powerOnHours = if ($null -ne $reliability.PowerOnHours) {
                    "$($reliability.PowerOnHours) horas"
                }
                else {
                    "Não disponível"
                }
                # Desgaste
                $wear = if ($null -ne $reliability.Wear) {
                    "$($reliability.Wear)% (valor reportado pelo Windows)"
                }
                else {
                    "Não disponível"
                }
                # Erros de leitura
                $readErrors = if ($null -ne $reliability.ReadErrorsTotal) {
                    "$($reliability.ReadErrorsTotal)"
                }
                else {
                    "Não disponível"
                }
                # Erros de gravação
                $writeErrors = if ($null -ne $reliability.WriteErrorsTotal) {
                    "$($reliability.WriteErrorsTotal)"
                }
                else {
                    "Não disponível"
                }
                # Tipo de mídia
                $mediaType = if ($disk.MediaType -ne 'Unspecified') {
                    "$($disk.MediaType)"
                }
                else {
                    "Não identificado"
                }
                # Status operacional
                $operational = $disk.OperationalStatus -join ', '

                @"
DISCO $($disk.DeviceId) - $($disk.FriendlyName)
------------------------------------------------------------

Modelo:                  $($disk.FriendlyName)
Tipo:                    $mediaType
Capacidade:              $capacity

SAÚDE E FUNCIONAMENTO
------------------------------------------------------------

Saúde:                   $($disk.HealthStatus)
Status operacional:      $operational

TEMPERATURA
------------------------------------------------------------

Temperatura atual:       $temperature
Temperatura máxima:      $temperatureMax

CONFIABILIDADE
------------------------------------------------------------

Horas de funcionamento:  $powerOnHours
Desgaste reportado:      $wear
Erros de leitura:        $readErrors
Erros de gravação:       $writeErrors

"@
            }

            return ($report -join "`r`n")
        }

        # ============================================================
        # INTERFACE WPF
        # ============================================================
        [xml]$xaml = @'
<Window
    xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
    xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
    Title="Saúde dos Discos"
    Height="560"
    Width="700"
    MinHeight="450"
    MinWidth="550"
    WindowStartupLocation="CenterOwner"
    Background="#F5F7FA"
    FontFamily="Segoe UI">

    <Grid Margin="18">

        <Grid.RowDefinitions>
            <RowDefinition Height="Auto"/>
            <RowDefinition Height="*"/>
            <RowDefinition Height="Auto"/>
        </Grid.RowDefinitions>

        <StackPanel Grid.Row="0" Margin="0,0,0,14">

            <TextBlock
                Text="DIAGNÓSTICO DE DISCOS"
                FontSize="19"
                FontWeight="SemiBold"
                Foreground="#26364A"/>

            <TextBlock
                Text="Informações de saúde e confiabilidade fornecidas pelo Windows"
                FontSize="11"
                Foreground="#718096"
                Margin="0,4,0,0"/>

        </StackPanel>

        <Border
            Grid.Row="1"
            Background="White"
            BorderBrush="#DCE3EB"
            BorderThickness="1"
            CornerRadius="6"
            Padding="12">

            <TextBox
                x:Name="TxtDiskReport"
                IsReadOnly="True"
                BorderThickness="0"
                Background="White"
                Foreground="#26364A"
                FontFamily="Consolas"
                FontSize="12"
                TextWrapping="NoWrap"
                AcceptsReturn="True"
                VerticalScrollBarVisibility="Auto"
                HorizontalScrollBarVisibility="Auto"/>

        </Border>

        <Grid Grid.Row="2" Margin="0,14,0,0">

            <TextBlock
                Text="Dados dependem do suporte do disco e controlador."
                FontSize="10"
                Foreground="#718096"
                VerticalAlignment="Center"/>

            <StackPanel
                Orientation="Horizontal"
                HorizontalAlignment="Right">

                <Button
                    x:Name="BtnRefreshDisk"
                    Content="ATUALIZAR"
                    Width="105"
                    Height="30"
                    Margin="0,0,8,0"
                    Background="#DCE8F5"
                    Foreground="#26364A"
                    BorderThickness="0"
                    FontWeight="SemiBold"
                    Cursor="Hand"/>

                <Button
                    x:Name="BtnCloseDisk"
                    Content="FECHAR"
                    Width="85"
                    Height="30"
                    Background="#E5E9EF"
                    Foreground="#26364A"
                    BorderThickness="0"
                    FontWeight="SemiBold"
                    Cursor="Hand"/>

            </StackPanel>

        </Grid>

    </Grid>
</Window>
'@

        $reader = New-Object System.Xml.XmlNodeReader $xaml
        $DiskWindow = [Windows.Markup.XamlReader]::Load($reader)
        $TxtDiskReport = $DiskWindow.FindName('TxtDiskReport')
        $BtnRefreshDisk = $DiskWindow.FindName('BtnRefreshDisk')
        $BtnCloseDisk = $DiskWindow.FindName('BtnCloseDisk')
        # ============================================================
        # ATUALIZAR RELATÓRIO
        # ============================================================
        $UpdateDiskReport = {
            try {
                $TxtDiskReport.Text = & $GetDiskReport
                if ([string]::IsNullOrWhiteSpace($TxtDiskReport.Text)) {
                    $TxtDiskReport.Text = 'Nenhuma informação foi retornada.'
                }
            }
            catch {
                $TxtDiskReport.Text = @"
NÃO FOI POSSÍVEL CONSULTAR OS DISCOS

Detalhes:
$($_.Exception.Message)
"@

            }
        }
        # Eventos
        $BtnRefreshDisk.Add_Click({
            & $UpdateDiskReport
        })
        $BtnCloseDisk.Add_Click({
            $DiskWindow.Close()
        })
        # Primeira consulta
        & $UpdateDiskReport

        # Centralizar em relação à janela principal, se disponível
        if ($null -ne $Window -and $Window.IsVisible) {
            $DiskWindow.Owner = $Window
        }
        $DiskWindow.ShowDialog() | Out-Null
    }
    catch {
        Show-Result 'Saúde dos discos' `
            ("Não foi possível abrir o diagnóstico.`n`n" + $_.Exception.Message) `
            $false
    }
}
# ============================================================
# 6 - RESET DE REDE
# ============================================================
$actNetworkReset = {
    $confirm = [System.Windows.MessageBox]::Show(
        $Window,
        'Isso pode interromper conexões de rede e VPN temporariamente. Deseja continuar?',
        'Reset de Rede',
        'YesNo',
        'Warning'
    )
    if ($confirm -ne 'Yes') {
        return
    }
    Start-BackgroundTask 'Reset de Rede' {
        foreach ($cmd in @(
            { ipconfig.exe /release },
            { ipconfig.exe /flushdns },
            { netsh.exe winsock reset },
            { netsh.exe int ip reset }
        )) {
            & $cmd 2>&1 | Out-Null
        }
        'Reset de IP, Winsock e DNS executado. Reinicie o computador para concluir todas as alterações.'
    }
}
# ============================================================
# 7 - INFORMAÇÕES DE REDE
# ============================================================
$actNetworkInfo = {
    try {
        $ip = ipconfig.exe /all 2>&1 | Out-String
        # Janela de informações em WPF separado para nao usar VisualBasic
        $infoWindow = New-Object Windows.Window
        $infoWindow.Title = 'Informações de Rede'
        $infoWindow.Width = 560
        $infoWindow.Height = 420
        $infoWindow.MinWidth = 560
        $infoWindow.MinHeight = 420
        $infoWindow.MaxWidth = 560
        $infoWindow.MaxHeight = 420
        $infoWindow.ResizeMode = 'NoResize'
        $infoWindow.WindowStartupLocation = 'CenterOwner'
        $infoWindow.Owner = $Window
        $infoWindow.Background = '#F5F7FA'
        $infoWindow.FontFamily = 'Segoe UI'
        # Layout principal
        $grid = New-Object Windows.Controls.Grid
        $grid.Margin = '14'
        $grid.RowDefinitions.Add((New-Object Windows.Controls.RowDefinition -Property @{ Height = 'Auto' }))
        $grid.RowDefinitions.Add((New-Object Windows.Controls.RowDefinition -Property @{ Height = '*' }))
        $grid.RowDefinitions.Add((New-Object Windows.Controls.RowDefinition -Property @{ Height = 'Auto' }))
        # Título
        $title = New-Object Windows.Controls.TextBlock
        $title.Text = 'Configurações dos adaptadores de rede'
        $title.FontSize = 13
        $title.FontWeight = 'SemiBold'
        $title.Foreground = '#29445D'
        $title.Margin = '0,0,0,10'
        [Windows.Controls.Grid]::SetRow($title, 0)
        $grid.Children.Add($title) | Out-Null
        # Área de informações com rolagem
        $txtInfo = New-Object Windows.Controls.TextBox
        $txtInfo.Text = $ip
        $txtInfo.IsReadOnly = $true
        $txtInfo.AcceptsReturn = $true
        $txtInfo.TextWrapping = 'NoWrap'
        $txtInfo.VerticalScrollBarVisibility = 'Auto'
        $txtInfo.HorizontalScrollBarVisibility = 'Auto'
        $txtInfo.FontFamily = 'Consolas'
        $txtInfo.FontSize = 10
        $txtInfo.Background = '#FFFFFF'
        $txtInfo.Foreground = '#42586B'
        $txtInfo.BorderBrush = '#DCE3E9'
        $txtInfo.BorderThickness = 1
        $txtInfo.Padding = '8'
        [Windows.Controls.Grid]::SetRow($txtInfo, 1)
        $grid.Children.Add($txtInfo) | Out-Null
        # Botão fechar
        $btnClose = New-Object Windows.Controls.Button
        $btnClose.Content = 'Fechar'
        $btnClose.Width = 85
        $btnClose.Height = 27
        $btnClose.Margin = '0,10,0,0'
        $btnClose.HorizontalAlignment = 'Right'
        $btnClose.Background = '#426B91'
        $btnClose.Foreground = '#FFFFFF'
        $btnClose.BorderThickness = 0
        $btnClose.IsCancel = $true
        [Windows.Controls.Grid]::SetRow($btnClose, 2)
        $grid.Children.Add($btnClose) | Out-Null
		#Botao funcao 
        $btnClose.Add_Click({
            $infoWindow.Close()
        })
        $infoWindow.Content = $grid
        $infoWindow.ShowDialog() | Out-Null
    }
    catch {
        Show-Result 'Informações de Rede' $_.Exception.Message $false
    }
}
# ============================================================
# 8 - CONECTIVIDADE IPV4
# ============================================================
#Configuracao janela POPuP aparencia WPF
$actConnectivity = {
    # Janela WPF para inserir IP
    $ipWindow = New-Object Windows.Window
    $ipWindow.Title = 'Teste de Conectividade'
    $ipWindow.Width = 340
    $ipWindow.Height = 190
    $ipWindow.ResizeMode = 'NoResize'
    $ipWindow.WindowStartupLocation = 'CenterOwner'
    $ipWindow.Owner = $Window
    $ipWindow.Background = '#F5F7FA'
    $ipWindow.FontFamily = 'Segoe UI'
    $grid = New-Object Windows.Controls.Grid
    $grid.Margin = '18'
    $grid.RowDefinitions.Add((New-Object Windows.Controls.RowDefinition))
    $grid.RowDefinitions.Add((New-Object Windows.Controls.RowDefinition))
    $grid.RowDefinitions.Add((New-Object Windows.Controls.RowDefinition))
    # Título
    $label = New-Object Windows.Controls.TextBlock
    $label.Text = 'Digite um endereço IPv4:'
    $label.FontSize = 12
    $label.Foreground = '#42586B'
    $label.Margin = '0,0,0,8'
    [Windows.Controls.Grid]::SetRow($label, 0)
    $grid.Children.Add($label) | Out-Null
    # Campo IP
    $txtIP = New-Object Windows.Controls.TextBox
    $txtIP.Height = 29
    $txtIP.FontSize = 12
    $txtIP.Padding = '6,4'
    $txtIP.BorderBrush = '#8297AC'
    $txtIP.VerticalContentAlignment = 'Center'
    $txtIP.Margin = '0,0,0,12'
    [Windows.Controls.Grid]::SetRow($txtIP, 1)
    $grid.Children.Add($txtIP) | Out-Null
    # Botões
    $buttons = New-Object Windows.Controls.StackPanel
    $buttons.Orientation = 'Horizontal'
    $buttons.HorizontalAlignment = 'Right'
    $btnOK = New-Object Windows.Controls.Button
    $btnOK.Content = 'Testar'
    $btnOK.Width = 85
    $btnOK.Height = 27
    $btnOK.Margin = '0,0,8,0'
    $btnOK.Background = '#426B91'
    $btnOK.Foreground = 'White'
    $btnOK.BorderThickness = 0
    $btnOK.IsDefault = $true
    $btnCancel = New-Object Windows.Controls.Button
    $btnCancel.Content = 'Cancelar'
    $btnCancel.Width = 85
    $btnCancel.Height = 27
    $btnCancel.Background = '#E5EAF0'
    $btnCancel.Foreground = '#34495E'
    $btnCancel.BorderThickness = 0
    $btnCancel.IsCancel = $true
    $buttons.Children.Add($btnOK) | Out-Null
    $buttons.Children.Add($btnCancel) | Out-Null
    [Windows.Controls.Grid]::SetRow($buttons, 2)
    $grid.Children.Add($buttons) | Out-Null
    $ipWindow.Content = $grid
	#funcao IP
    $btnOK.Add_Click({
        $ipWindow.DialogResult = $true
    })
    $result = $ipWindow.ShowDialog()
    if ($result -ne $true) {
        return
    }
    $ip = $txtIP.Text.Trim()
    # Validação IPv4
    $parsed = $null
    if (
        -not [System.Net.IPAddress]::TryParse($ip, [ref]$parsed) -or
        $parsed.AddressFamily -ne [System.Net.Sockets.AddressFamily]::InterNetwork
    ) {
        Show-Result 'IP inválido' 'Informe um endereço IPv4 válido.' $false
        return
    }
    $targetIP = $parsed.IPAddressToString
    # Execução em segundo plano
    $task = {
        param([string]$TargetIP)
        $pings = @(
            Test-Connection -ComputerName $TargetIP -Count 4 -ErrorAction SilentlyContinue
        )
        if ($pings.Count -eq 0) {
            throw "Sem resposta de $TargetIP. O destino pode estar offline ou bloquear ICMP."
        }
        $avg = [math]::Round(
            (($pings | Measure-Object -Property ResponseTime -Average).Average),
            2
        )
        "Conexão com $TargetIP confirmada.`nPacotes recebidos: $($pings.Count)/4`nLatência média: $avg ms"
    }
    Start-BackgroundTask `
        -Name "$targetIP" `
        -Action $task `
        -ArgumentList @($targetIP)
}
# ============================================================
# 9 - LIMPEZA DNS
# ============================================================
$actDns = {
    Start-BackgroundTask 'Limpeza de Cache DNS' {
        $out = ipconfig.exe /flushdns 2>&1 | Out-String
        if ($LASTEXITCODE -ne 0) {
            throw $out
        }
        $out.Trim()
    }
}
# ============================================================
# 10 - PAINEL DE REDE
# ============================================================
$actNcpa = {
    try {
        Start-Process 'ncpa.cpl'
    } catch {
        Show-Result 'Erro' $_.Exception.Message $false
    }
}
# ============================================================
# 11 - FILA DE IMPRESSÃO
# ============================================================
$actPrintQueue = {
    $confirm = [System.Windows.MessageBox]::Show(
        $Window,
        'Deseja interromper o Spooler e remover todos os trabalhos pendentes de impressão?',
        'Limpar fila',
        'YesNo',
        'Warning'
    )
    if ($confirm -ne 'Yes') {
        return
    }
    Start-BackgroundTask 'Limpeza da fila de impressão' {
        Stop-Service -Name Spooler -Force -ErrorAction Stop
        try {
            Get-ChildItem "$env:WINDIR\System32\spool\PRINTERS" -Force -ErrorAction SilentlyContinue |
                Remove-Item -Force -ErrorAction Stop
        } finally {
            Start-Service -Name Spooler -ErrorAction Stop
        }
        'Fila de impressão limpa e serviço Spooler iniciado novamente.'
    }
}
# ============================================================
# 12 - LISTA DE IMPRESSORAS
# ============================================================
$actPrintList = {
    try {
        $printers = Get-Printer -ErrorAction Stop
        if (-not $printers) {
            $text = 'Nenhuma impressora foi encontrada.'
        } else {
            $text = ($printers | Format-Table Name, PrinterStatus, DriverName -AutoSize | Out-String -Width 180)
        }
        Show-Result 'Impressoras disponíveis' $text $true
    } catch {
        Show-Result 'Impressoras disponíveis' $_.Exception.Message $false
    }
}
# ============================================================
# 13 - PAINEL DE IMPRESSORAS
# ============================================================
$actPrinterPanel = {
    try {
        Start-Process `
		-FilePath "explorer.exe" `
		-ArgumentList "shell:::{A8A91A66-3A7D-4424-8D24-04E180695C7A}"
    } catch {
        Show-Result 'Erro' $_.Exception.Message $false
    }
}
# ============================================================
# 14 - SERVIDOR DE IMPRESSÃO
# ============================================================
$actPrintServer = {
    try {
        Start-Process explorer.exe -ArgumentList '\\10.0.0.206'
    } catch {
        Show-Result 'Erro' $_.Exception.Message $false
    }
}
# ============================================================
# 15 - INFORMAÇÕES DO SISTEMA
# ============================================================
$actSystemInfo = {
    try {
        Start-Process 'msinfo32.exe'
    } catch {
        Show-Result 'Erro' $_.Exception.Message $false
    }
}
# ============================================================
# 16 - MONITOR DE RECURSOS
# ============================================================
$actMonitor = {
    try {
        Start-Process 'resmon.exe'
    } catch {
        Show-Result 'Erro' $_.Exception.Message $false
    }
}
# ============================================================
# 17 - WINDOWS UPDATE
# ============================================================
$actUpdate = {
    try {
        Start-Process 'ms-settings:windowsupdate'
    } catch {
        Show-Result 'Erro' $_.Exception.Message $false
    }
}
# ============================================================
# 18 - ABRIR SERVICOS WINDOWS
# ============================================================
$actServices = {
	try {
        Start-Process 'services.msc'
    } catch {
        Show-Result 'Erro' $_.Exception.Message $false
    }
}
# ============================================================
# 19 - LIMPEZA DO CACHE DO WINDOWS UPDATE
# ============================================================
$actUpdateCache = {
    $UpdateServices = @('wuauserv', 'BITS')
    $DownloadPath = Join-Path $env:windir 'SoftwareDistribution\Download'
    $ResultMessage = $null
    $StoppedServices = @()
    try {
        Add-Log "Iniciando limpeza do cache do Windows Update..."
        # ----------------------------------------------------
        # PARAR SERVIÇOS
        # ----------------------------------------------------
        foreach ($ServiceName in $UpdateServices) {
            $Service = Get-Service -Name $ServiceName -ErrorAction Stop
            if ($Service.Status -ne 'Stopped') {
                Add-Log "Parando serviço: $ServiceName"
                Stop-Service -Name $ServiceName -Force -ErrorAction Stop
                $Service.WaitForStatus(
                    [System.ServiceProcess.ServiceControllerStatus]::Stopped,
                    [TimeSpan]::FromSeconds(30)
                )
                $StoppedServices += $ServiceName
            }
        }
        # ----------------------------------------------------
        # LIMPAR CACHE
        # ----------------------------------------------------
        if (Test-Path $DownloadPath) {
            Add-Log "Limpando arquivos temporários do Windows Update..."
            $Files = Get-ChildItem -Path $DownloadPath -Force -ErrorAction Stop
            foreach ($File in $Files) {
                Remove-Item -LiteralPath $File.FullName `
                    -Recurse -Force -ErrorAction Stop
            }
            Add-Log "Cache removido com sucesso."
            $ResultMessage = "Cache do Windows Update limpo com sucesso!"
        }
        else {
            Add-Log "Pasta de cache não encontrada."
            $ResultMessage = "A pasta de cache do Windows Update não foi encontrada."
        }
    }
    catch {
        $ErrorMessage = $_.Exception.Message
        Add-Log "ERRO na limpeza do Windows Update: $ErrorMessage"
        $ResultMessage = "Falha ao limpar o cache do Windows Update.`n`n$ErrorMessage"
    }
    finally {
        # ----------------------------------------------------
        # REINICIAR SERVIÇOS
        # ----------------------------------------------------
        foreach ($ServiceName in $StoppedServices) {
            try {
                Add-Log "Reiniciando serviço: $ServiceName"
                Start-Service -Name $ServiceName -ErrorAction Stop
            }
            catch {
                Add-Log "ERRO ao iniciar $ServiceName : $($_.Exception.Message)"
                $ResultMessage += "`n`nAtenção: não foi possível iniciar o serviço $ServiceName."
            }
        }
    }
    # --------------------------------------------------------
    # RESULTADO FINAL
    # --------------------------------------------------------
    Add-Log "Processo de limpeza finalizado."
    Show-Result "Resultado da Limpeza" $ResultMessage
}
# ============================================================
# Posicao dos botoes e reservados 
# ============================================================
# ------------------------------------------------------------
# 1 - MANUTENÇÃO
# ------------------------------------------------------------
Add-Section 'Manutenção de sistema' 'Limpeza, verificação e reparo do Windows'
New-ButtonGroup
Add-ToolButton 1 'Limpeza Temporários' $actTemp
Add-ToolButton 2 'Limpeza de Disco (Cleanmgr)' $actCleanMgr
Add-ToolButton 3 'Verificar Disco (SFC)' $actSfc
Add-ToolButton 4 'Reparar Componentes do Sistema (DISM)' $actDism
Add-ToolButton 5 'Informações sobre o Disco' $actDiskHealth
# ------------------------------------------------------------
# 2 - REDE
# ------------------------------------------------------------
Add-Section 'Rede' 'Configuração e diagnóstico de conectividade'
New-ButtonGroup
Add-ToolButton 6 'Resetar Configurações de Rede' $actNetworkReset
Add-ToolButton 7 'Informações de Rede' $actNetworkInfo
Add-ToolButton 8 'Teste de Conexão (Ping)' $actConnectivity
Add-ToolButton 9 'Limpeza do Cache DNS' $actDns
Add-ToolButton 10 'Painel de Conexões de Rede' $actNcpa
# ------------------------------------------------------------
# 3 - IMPRESSÃO
# ------------------------------------------------------------
Add-Section 'Impressão' 'Gerenciamento de impressoras e filas'
New-ButtonGroup
Add-ToolButton 11 'Limpeza Fila de Impressão' $actPrintQueue
Add-ToolButton 12 'Impressoras Configuradas' $actPrintList
Add-ToolButton 13 'Dispositivos e Impressoras' $actPrinterPanel
Add-ToolButton 14 'Listagem de Impressoras - Servidor' $actPrintServer
# ------------------------------------------------------------
# 4 - ADMINISTRAÇÃO E DIAGNÓSTICO
# ------------------------------------------------------------
Add-Section 'Administração e Diagnóstico' 'Gerenciamento e monitoramento'
New-ButtonGroup
Add-ToolButton 15 'Informações do Sistema' $actSystemInfo
Add-ToolButton 16 'Monitor de Recursos' $actMonitor
Add-ToolButton 18 'Gerenciador de Serviços' $actServices
# ------------------------------------------------------------
# 5 - ATUALIZAÇÃO
# ------------------------------------------------------------
Add-Section 'Atualização' 'Ferramentas de atualização do Windows'
New-ButtonGroup
Add-ToolButton 17 'Windows Update' $actUpdate
Add-ToolButton 19 'Limpeza de Cache do Windows Update' $actUpdateCache
# ------------------------------------------------------------
# 6 - FERRAMENTAS RESERVADAS
# ------------------------------------------------------------
Add-Section 'Ferramentas reservadas' 'Posições aguardando definição'
New-ButtonGroup
20..30 | ForEach-Object {
    $n = $_
    Add-ToolButton $n ("Ferramenta {0:00} - Reservado" -f $n) $null $false
}
# ============================================================
# MONITORAMENTO DE HARDWARE - SEGUNDO PLANO
# ============================================================
# ============================================================
# MONITORAMENTO DE HARDWARE - SEGUNDO PLANO
# ============================================================

$script:HardwareJob = $null

# ============================================================
# FUNCAO DE CONSULTA DE HARDWARE
# ============================================================

function Start-HardwareMonitor {

    # Não inicia outra consulta enquanto existir uma em andamento
    if ($script:HardwareJob) {
        return
    }

    $script:HardwareJob = Start-Job -ScriptBlock {

        try {

            # ------------------------------------------------
            # MEMORIA RAM
            # ------------------------------------------------

            $Memory = Get-CimInstance Win32_OperatingSystem -ErrorAction Stop

            $TotalMemory = [double]$Memory.TotalVisibleMemorySize
            $FreeMemory  = [double]$Memory.FreePhysicalMemory

            $RamUsage = 0

            if ($TotalMemory -gt 0) {

                $RamUsage = [math]::Round(
                    (($TotalMemory - $FreeMemory) / $TotalMemory) * 100
                )
            }

            # ------------------------------------------------
            # DISCO DO SISTEMA
            # ------------------------------------------------

            $SystemDisk = Get-CimInstance Win32_LogicalDisk `
                -Filter "DeviceID='$env:SystemDrive'" `
                -ErrorAction Stop

            $DiskUsage = 0

            if ($SystemDisk.Size -gt 0) {

                $DiskUsage = [math]::Round(
                    (($SystemDisk.Size - $SystemDisk.FreeSpace) /
                    $SystemDisk.Size) * 100
                )
            }

            # ------------------------------------------------
            # PROCESSADOR
            # ------------------------------------------------

            $Processor = Get-CimInstance Win32_Processor -ErrorAction Stop

            $CpuValue = (
                $Processor |
                Measure-Object -Property LoadPercentage -Average
            ).Average

            $CpuUsage = 0

            if ($null -ne $CpuValue) {
                $CpuUsage = [math]::Round($CpuValue)
            }

            # ------------------------------------------------
            # RETORNO DOS RESULTADOS
            # ------------------------------------------------

            [PSCustomObject]@{
                RAM  = $RamUsage
                DISK = $DiskUsage
                CPU  = $CpuUsage
            }

        }
        catch {
            Write-Error $_.Exception.Message
        }

    }
}

# ============================================================
# CORES DINÂMICAS DO MONITORAMENTO
# ============================================================

function Set-ResourceColor {
    param(
        [int]$Value,
        $ProgressBar,
        $PercentText
    )

    # Define a cor conforme utilização
    if ($Value -ge 90) {
        $Color = '#DC3545' # Vermelho
    }
    elseif ($Value -ge 80) {
        $Color = '#E5A000' # Amarelo
    }
    else {
        $Color = '#087F91' # Verde azulado
    }

    # Converte para Brush
    $Brush = [System.Windows.Media.BrushConverter]::new().ConvertFromString($Color)

    # Aplica na barra, quando existir
    if ($null -ne $ProgressBar) {
        $ProgressBar.Foreground = $Brush
    }

    # Aplica no percentual
    if ($null -ne $PercentText) {
        $PercentText.Foreground = $Brush
    }
}

# ============================================================
# TIMER DE MONITORAMENTO
# ============================================================

$script:ResourceTimer = New-Object System.Windows.Threading.DispatcherTimer

$script:ResourceTimer.Interval = [TimeSpan]::FromSeconds(3)

$script:ResourceTimer.Add_Tick({

    if (-not $script:HardwareJob) {
        return
    }

    $State = $script:HardwareJob.State

    # --------------------------------------------------------
    # CONSULTA FINALIZADA
    # --------------------------------------------------------

    if ($State -eq 'Completed') {

        $HardwareResult = @(
            Receive-Job -Job $script:HardwareJob -ErrorAction SilentlyContinue
        )

        if ($HardwareResult.Count -gt 0) {

            $Result = $HardwareResult[-1]

            if ($null -ne $Result.RAM) {

				$RamProgress.Value = $Result.RAM
				$RamPercent.Text = "$($Result.RAM)%"

				Set-ResourceColor `
					-Value $Result.RAM `
					-ProgressBar $RamProgress `
					-PercentText $RamPercent
			}

            if ($null -ne $Result.DISK) {

				$DiskProgress.Value = $Result.DISK
				$DiskPercent.Text = "$($Result.DISK)%"

				Set-ResourceColor `
					-Value $Result.DISK `
					-ProgressBar $DiskProgress `
					-PercentText $DiskPercent
			}

            if ($null -ne $Result.CPU) {

				$CpuPercent.Text = "$($Result.CPU)%"

				Set-ResourceColor `
					-Value $Result.CPU `
					-ProgressBar $null `
					-PercentText $CpuPercent
			}
        }

        Remove-Job -Job $script:HardwareJob -Force -ErrorAction SilentlyContinue

        $script:HardwareJob = $null

        # Inicia próxima consulta
        Start-HardwareMonitor
    }

    # --------------------------------------------------------
    # CONSULTA COM ERRO
    # --------------------------------------------------------

    elseif ($State -eq 'Failed' -or $State -eq 'Stopped') {

        Remove-Job -Job $script:HardwareJob -Force -ErrorAction SilentlyContinue

        $script:HardwareJob = $null

        Start-HardwareMonitor
    }

})

# Primeira consulta
Start-HardwareMonitor

# Inicia timer
$script:ResourceTimer.Start()
# ============================================================
# ENCERRAMENTO DO SYSTEMHUB
# ============================================================

$Window.Add_Closed({

    # Para monitoramento
    if ($script:ResourceTimer) {
        $script:ResourceTimer.Stop()
    }

    # Encerra consulta de hardware
    if ($script:HardwareJob) {

        Stop-Job -Job $script:HardwareJob -ErrorAction SilentlyContinue

        Remove-Job -Job $script:HardwareJob -Force -ErrorAction SilentlyContinue

        $script:HardwareJob = $null
    }

    # Encerra timer das ferramentas
    if ($script:JobTimer) {
        $script:JobTimer.Stop()
    }

    # Encerra Job atual das ferramentas
    if ($script:CurrentJob) {

        Stop-Job $script:CurrentJob -ErrorAction SilentlyContinue

        Remove-Job $script:CurrentJob -Force -ErrorAction SilentlyContinue
    }

})
# ============================================================
# INICIALIZACAO
# ============================================================
Add-Log 'SystemHub iniciado com privilégios administrativos.'
$Window.ShowDialog() | Out-Null
