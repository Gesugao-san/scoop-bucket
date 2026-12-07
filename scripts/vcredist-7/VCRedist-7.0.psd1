# Downloads and DLLs of gesu/VCRedist-7.0, read by Install-VCRedist7.ps1.
# Path: the download, then each entry to unpack in turn ('#:<name>': 7-Zip's split view of an exe; '<cab>': the cab appended to a hotfix exe).
@{
  Sources = @(
    'NetFx-1.0.exe'
    'VS7.0sp1-KB924642-X86.exe'
  )
  Files = @(
    @{ Name = 'msvcr70.dll'; Sha256 = 'F68E4CDBC879423EA47D763A6768567F5F8063924F13A74239750C13FA8D168A'
       Path = @('NetFx-1.0.exe', 'dotnetfx.exe', 'netfx.msi', 'Binary.URTCoreCab', 'msvcr70.dll') }
    @{ Name = 'msvcp70.dll'; Sha256 = '9255C60B194CF849F3DB54587627E1B8FCE10C88875748642B58EE8E27E22536'
       Path = @('NetFx-1.0.exe', 'dotnetfx.exe', 'netfx.msi', '_1085_VC_Runtime_DbgClr_RTL_X86____.msm', 'msvcp70_dll_2_____X86.3643236F_FC70_11D3_A536_0090278A1BB8') }
    @{ Name = 'mfc70.dll'; Sha256 = '0BA3168B794EFAFCB93C99D4E1517AA168209F524A14EEAF703998807F5A1568'
       Path = @('VS7.0sp1-KB924642-X86.exe', '#:2.exe', '<cab>', 'FL__VC_System_MFC__RTL_X86_____msm________.3643236F_FC70_11D3_A536_0090278A1BB8', 'MergeModule.CABinet', 'mfc70_dll_2_____X86.3643236F_FC70_11D3_A536_0090278A1BB8') }
    @{ Name = 'mfc70u.dll'; Sha256 = 'A80952F0664E25D003BEBC10F12B0400268A32A6A95DBA5B5D1250AA1181C12A'
       Path = @('VS7.0sp1-KB924642-X86.exe', '#:2.exe', '<cab>', 'FL__VC_System_MFC__RTL_X86_____msm________.3643236F_FC70_11D3_A536_0090278A1BB8', 'MergeModule.CABinet', 'mfc70u_dll_1_____X86.3643236F_FC70_11D3_A536_0090278A1BB8') }
    @{ Name = 'atl70.dll'; Sha256 = '624FCF89C5FD97B322726BCC61DC67A6D58AB564B71E883623B79C564B43F432'
       Path = @('VS7.0sp1-KB924642-X86.exe', '#:2.exe', '<cab>', 'FL_atl70_dll_1_____X86.3643236F_FC70_11D3_A536_0090278A1BB8') }
    @{ Name = 'mfc70chs.dll'; Sha256 = 'BBF9C6EEFC94013DAFD2FD64B4DB431FC1F1F1E36D3A657C7813B0704177EB40'
       Path = @('VS7.0sp1-KB924642-X86.exe', '#:2.exe', '<cab>', 'FL_mfc70chs_dll_____X86.3643236F_FC70_11D3_A536_0090278A1BB8') }
    @{ Name = 'mfc70cht.dll'; Sha256 = '7965E005C017C2C12209A9C4959FA16EB535D55BB9AAE8B70094FD86D914A949'
       Path = @('VS7.0sp1-KB924642-X86.exe', '#:2.exe', '<cab>', 'FL_mfc70cht_dll_____X86.3643236F_FC70_11D3_A536_0090278A1BB8') }
    @{ Name = 'mfc70deu.dll'; Sha256 = '09ADCD677C874E1F1C535535714A2798E34D008F6129D2036B94E024E2C1C446'
       Path = @('VS7.0sp1-KB924642-X86.exe', '#:2.exe', '<cab>', 'FL_mfc70deu_dll_____X86.3643236F_FC70_11D3_A536_0090278A1BB8') }
    @{ Name = 'mfc70enu.dll'; Sha256 = '78640C06B72F9FADF7353CA76137342E5EFA5DA07115DDAF1C3EFB03FFCB6BF1'
       Path = @('VS7.0sp1-KB924642-X86.exe', '#:2.exe', '<cab>', 'FL_mfc70enu_dll_____X86.3643236F_FC70_11D3_A536_0090278A1BB8') }
    @{ Name = 'mfc70esp.dll'; Sha256 = 'A6F328AE009456234E4F0547FE4A2959BFA9B83A44B5EF0E58C2107E86C548A0'
       Path = @('VS7.0sp1-KB924642-X86.exe', '#:2.exe', '<cab>', 'FL_mfc70esp_dll_____X86.3643236F_FC70_11D3_A536_0090278A1BB8') }
    @{ Name = 'mfc70fra.dll'; Sha256 = '2FFD1C4B9D38B59BA6ADFE7F202DB7CD722F36155A7C69AC8C8AF45BBC083C9B'
       Path = @('VS7.0sp1-KB924642-X86.exe', '#:2.exe', '<cab>', 'FL_mfc70fra_dll_____X86.3643236F_FC70_11D3_A536_0090278A1BB8') }
    @{ Name = 'mfc70ita.dll'; Sha256 = 'D2AE08ECEDED4996505470868F2A630C39C681571D754D6E3986ECFBF2A111A6'
       Path = @('VS7.0sp1-KB924642-X86.exe', '#:2.exe', '<cab>', 'FL_mfc70ita_dll_____X86.3643236F_FC70_11D3_A536_0090278A1BB8') }
    @{ Name = 'mfc70jpn.dll'; Sha256 = '69BA18A8FF06433DBF282C3F0F7C8E6AB399BA60515F03700BE0A9FCD3BD3FB1'
       Path = @('VS7.0sp1-KB924642-X86.exe', '#:2.exe', '<cab>', 'FL_mfc70jpn_dll_____X86.3643236F_FC70_11D3_A536_0090278A1BB8') }
    @{ Name = 'mfc70kor.dll'; Sha256 = '7EBCCDD2C9EF34D12F6DFAFBB4BE87B330A6CA704F87C5BDCEC401C1CCBF986D'
       Path = @('VS7.0sp1-KB924642-X86.exe', '#:2.exe', '<cab>', 'FL_mfc70kor_dll_____X86.3643236F_FC70_11D3_A536_0090278A1BB8') }
  )
}
