<%

Randomize
Mivalor = Int((1000 * Rnd) + 1)
Order = Day(Date) & Month(Date) & Year(Date) & Mivalor
mensaje=mensaje & "" & vbCrlf
mensaje=mensaje & "<P align=center><B><FONT ><FONT face='Tempus Sans ITC'><FONT><FONT size=+0>Confirmar compra</FONT> " & vbCrlf
mensaje=mensaje & "</FONT></FONT> " & vbCrlf
mensaje=mensaje & "</FONT></B></P><FONT face='Tempus Sans ITC'>" & vbCrlf
mensaje=mensaje & "<HR>" & vbCrlf
mensaje=mensaje & "" & request("pedido") & " " & vbCrlf
mensaje=mensaje & "<HR>" & vbCrlf
mensaje=mensaje & "</FONT>" & vbCrlf
mensaje=mensaje & "" & vbCrlf
mensaje=mensaje & "<TABLE id=tabla_facturacion cellSpacing=2 cellPadding=4 width='85%' border=0>" & vbCrlf
mensaje=mensaje & "  <TBODY>" & vbCrlf
mensaje=mensaje & "  <TR>" & vbCrlf
mensaje=mensaje & "    <TD id=celda_header align=middle width='100%' bgColor=#1086ef " & vbCrlf
mensaje=mensaje & "      colSpan=2><FONT face='Tempus Sans ITC' color=#000e00 size=3 " & vbCrlf
mensaje=mensaje & "     >Datos envío</FONT></TD></TR>" & vbCrlf
mensaje=mensaje & "  <TR>" & vbCrlf
mensaje=mensaje & "    <TD id=celda_maestro noWrap width='1%'><FONT face='Tempus Sans " & vbCrlf
mensaje=mensaje & "      &#13;&#10; ITC' color=#000e00 size=3 " & vbCrlf
mensaje=mensaje & "     >Nombre y Apellidos :</FONT></TD>" & vbCrlf
mensaje=mensaje & "    <TD id=celda_detalle>" & request("NombreyApellidos0201") & "<FONT " & vbCrlf
mensaje=mensaje & "      face='Tempus Sans ITC'></FONT></TD></TR>" & vbCrlf
mensaje=mensaje & "  <TR>" & vbCrlf
mensaje=mensaje & "    <TD id=celda_maestro noWrap width='1%'><FONT face='Tempus Sans " & vbCrlf
mensaje=mensaje & "      &#13;&#10; ITC' color=#000e00 size=3 " & vbCrlf
mensaje=mensaje & "     >Dirección de Envío :</FONT></TD>" & vbCrlf
mensaje=mensaje & "    <TD id=celda_detalle>" & request("DirecciondeEnvio0202") & "<FONT " & vbCrlf
mensaje=mensaje & "      face='Tempus Sans ITC'></FONT></TD></TR>" & vbCrlf
mensaje=mensaje & "  <TR>" & vbCrlf
mensaje=mensaje & "    <TD id=celda_maestro noWrap width='1%'><FONT face='Tempus Sans " & vbCrlf
mensaje=mensaje & "      &#13;&#10; ITC' color=#000e00 size=3 " & vbCrlf
mensaje=mensaje & "     >Telefono :</FONT></TD>" & vbCrlf
mensaje=mensaje & "    <TD id=celda_detalle>" & request("Telefono0203") & "<FONT " & vbCrlf
mensaje=mensaje & "      face='Tempus Sans ITC'></FONT></TD></TR></TBODY></TABLE></FONT><FONT " & vbCrlf
mensaje=mensaje & "face='Tempus Sans ITC'>" & vbCrlf
mensaje=mensaje & "<HR id=hr_separador>" & vbCrlf
mensaje=mensaje & "</FONT>" & vbCrlf
mensaje=mensaje & "" & vbCrlf
mensaje=mensaje & "<TABLE id=tabla_formas_envio cellSpacing=2 cellPadding=4 width='85%' border=0>" & vbCrlf
mensaje=mensaje & "  <TBODY>" & vbCrlf
mensaje=mensaje & "  <TR>" & vbCrlf
mensaje=mensaje & "    <TD id=celda_header align=middle bgColor=#1086ef colSpan=2><FONT face='Tempus " & vbCrlf
mensaje=mensaje & "      &#13;&#10; Sans ITC' color=#000e00 " & vbCrlf
mensaje=mensaje & "     size=3>Formas de envío</FONT></TD></TR>" & vbCrlf
mensaje=mensaje & "  <TR>" & vbCrlf
mensaje=mensaje & "    <TD id=celda_maestro><FONT " & vbCrlf
mensaje=mensaje & "      face='Tempus Sans ITC'><FONT>" & vbCrlf
if InStr(1,request("envio"),"Correo") then
mensaje=mensaje & "<input type='Radio' name='envio' value='5$Correo' checked>" & vbCrlf
else
mensaje=mensaje & "<input type='Radio' name='envio' value='5$Correo'  disabled>" & vbCrlf
end if
mensaje=mensaje & " " & vbCrlf
mensaje=mensaje & "      <FONT color=#000e00 size=3 " & vbCrlf
mensaje=mensaje & "     >Correo</FONT></FONT></FONT></TD>" & vbCrlf
mensaje=mensaje & "    <TD id=celda_detalle><FONT face='Tempus Sans ITC' " & vbCrlf
mensaje=mensaje & "      color=#000e00 size=3>&nbsp; " & vbCrlf
mensaje=mensaje & "    </FONT></TD></TR>" & vbCrlf
mensaje=mensaje & "  <TR>" & vbCrlf
mensaje=mensaje & "    <TD id=celda_maestro><FONT " & vbCrlf
mensaje=mensaje & "      face='Tempus Sans ITC'><FONT>" & vbCrlf
if InStr(1,request("envio"),"Mensajería") then
mensaje=mensaje & "<input type='Radio' name='envio' value='8$Mensajería' checked>" & vbCrlf
else
mensaje=mensaje & "<input type='Radio' name='envio' value='8$Mensajería'  disabled>" & vbCrlf
end if
mensaje=mensaje & " <FONT color=#000e00 size=3 " & vbCrlf
mensaje=mensaje & "     >Mensajería</FONT></FONT></FONT></TD>" & vbCrlf
mensaje=mensaje & "    <TD id=celda_detalle><FONT face='Tempus Sans ITC' " & vbCrlf
mensaje=mensaje & "      color=#000e00 size=3>&nbsp; " & vbCrlf
mensaje=mensaje & "    </FONT></TD></TR></TBODY></TABLE><FONT size=2 ></FONT><FONT " & vbCrlf
mensaje=mensaje & "face='Tempus Sans ITC'>" & vbCrlf
mensaje=mensaje & "<HR id=hr_separador>" & vbCrlf
mensaje=mensaje & "</FONT>" & vbCrlf
mensaje=mensaje & "" & vbCrlf
mensaje=mensaje & "<TABLE id=tabla_totales cellSpacing=2 cellPadding=4 width='85%' border=0>" & vbCrlf
mensaje=mensaje & "  <TBODY>" & vbCrlf
mensaje=mensaje & "  <TR>" & vbCrlf
mensaje=mensaje & "    <TD id=celda_header align=middle bgColor=#1086ef colSpan=2><FONT face='Tempus " & vbCrlf
mensaje=mensaje & "      &#13;&#10; Sans ITC' color=#000e00 " & vbCrlf
mensaje=mensaje & "     size=3>Totales</FONT></TD></TR>" & vbCrlf
mensaje=mensaje & "  <TR>" & vbCrlf
mensaje=mensaje & "    <TD id=celda_maestro width='50%'><FONT face='Tempus Sans " & vbCrlf
mensaje=mensaje & "      &#13;&#10; ITC' color=#000e00 " & vbCrlf
mensaje=mensaje & "     size=3 " & vbCrlf
mensaje=mensaje & "     >Total importe artículos</FONT></TD>" & vbCrlf
mensaje=mensaje & "    <TD id=celda_detalle align=right><FONT color=#000e00 size=3 " & vbCrlf
mensaje=mensaje & "      ><INPUT id=total_articulos onfocus=blur() align=right size=15 " & vbCrlf
mensaje=mensaje & "       name=total_articulos value='" & request("total_articulos") & "'><FONT " & vbCrlf
mensaje=mensaje & "      face='Tempus Sans ITC'> &nbsp;$</FONT> </FONT></TD></TR>" & vbCrlf
mensaje=mensaje & "  <TR>" & vbCrlf
mensaje=mensaje & "    <TD id=celda_maestro><FONT " & vbCrlf
mensaje=mensaje & "      face='Tempus Sans ITC'><FONT><FONT color=#000e00 size=3 " & vbCrlf
mensaje=mensaje & "     >Total</FONT> </FONT></FONT> " & vbCrlf
mensaje=mensaje & "    </TD>" & vbCrlf
mensaje=mensaje & "    <TD id=celda_detalle noWrap align=right><FONT color=#000e00 size=3 " & vbCrlf
mensaje=mensaje & "      ><INPUT id=total_final onfocus=blur() size=15  " & vbCrlf
mensaje=mensaje & "      name=total_final value='" & request("total_final") & "'><FONT " & vbCrlf
mensaje=mensaje & "      face='Tempus Sans ITC'> " & vbCrlf
mensaje=mensaje & "&nbsp;$</FONT> </FONT></TD></TR></TBODY></TABLE><FONT " & vbCrlf
mensaje=mensaje & "face='Tempus Sans ITC'>" & vbCrlf
mensaje=mensaje & "<HR id=hr_separador>" & vbCrlf
mensaje=mensaje & "</FONT>" & vbCrlf
mensaje=mensaje & "" & vbCrlf
mensaje=mensaje & "<TABLE id=tabla_formas_de_pago cellPadding=4 width='85%' border=0>" & vbCrlf
mensaje=mensaje & "  <TBODY>" & vbCrlf
mensaje=mensaje & "  <TR>" & vbCrlf
mensaje=mensaje & "    <TD id=celda_header align=middle bgColor=#1086ef colSpan=3><FONT face='Tempus " & vbCrlf
mensaje=mensaje & "      &#13;&#10; Sans ITC' color=#000e00 " & vbCrlf
mensaje=mensaje & "     size=3>Formas de pago</FONT></TD></TR>" & vbCrlf
mensaje=mensaje & "  <TR>" & vbCrlf
mensaje=mensaje & "    <TD id=celda_maestro><FONT " & vbCrlf
mensaje=mensaje & "      face='Tempus Sans ITC'>" & vbCrlf
if InStr(1,request("forma_pago"),"Transferencia") then
mensaje=mensaje & "<input type=Radio name='forma_pago' value='Transferencia' checked>" & vbCrlf
else
mensaje=mensaje & "<input type=Radio name='forma_pago' value='Transferencia' disabled>" & vbCrlf
end if
mensaje=mensaje & " " & vbCrlf
mensaje=mensaje & "      <FONT color=#000e00 size=3 >&nbsp; Transferencia</FONT></FONT></TD>" & vbCrlf
mensaje=mensaje & "    <TD id=celda_detalle colSpan=2><FONT face='Tempus Sans " & vbCrlf
mensaje=mensaje & "      &#13;&#10; ITC' color=#000e00 size=3 " & vbCrlf
mensaje=mensaje & "     >Forma de pago por transferencia</FONT></TD></TR>" & vbCrlf
mensaje=mensaje & "  <TR>" & vbCrlf
mensaje=mensaje & "    <TD id=celda_maestro><FONT " & vbCrlf
mensaje=mensaje & "      face='Tempus Sans ITC'>" & vbCrlf
if InStr(1,request("forma_pago"),"Authorized.Net") then
mensaje=mensaje & "<input type=Radio name='forma_pago' value='Authorized.Net' checked>" & vbCrlf
else
mensaje=mensaje & "<input type=Radio name='forma_pago' value='Authorized.Net' disabled>" & vbCrlf
end if
mensaje=mensaje & " " & vbCrlf
mensaje=mensaje & "      <FONT color=#000e00 size=3 >&nbsp; Authorized.Net</FONT></FONT></TD>" & vbCrlf
mensaje=mensaje & "    <TD id=celda_detalle colSpan=2><FONT face='Tempus Sans " & vbCrlf
mensaje=mensaje & "      &#13;&#10; ITC' color=#000e00 " & vbCrlf
mensaje=mensaje & " size=3 " & vbCrlf
mensaje=mensaje & "     ></FONT></TD></TR></TBODY></TABLE><FONT " & vbCrlf
mensaje=mensaje & "face='Tempus Sans ITC'>" & vbCrlf
mensaje=mensaje & "<HR id=hr_separador>" & vbCrlf
mensaje=mensaje & "</FONT>" & vbCrlf
mensaje=mensaje & "" & vbCrlf
mensaje=mensaje & "<P align=center><FONT " & vbCrlf
mensaje=mensaje & "face='Tempus Sans ITC'> </FONT> " & vbCrlf
mensaje=mensaje & "<FONT " & vbCrlf
mensaje=mensaje & "face='Tempus Sans ITC'> </FONT> </P>" & vbCrlf
mensaje=mensaje & "<P align=center><FONT face='Tempus Sans ITC' size=1><FONT face='Arial Narrow'>Copyright (c) 2006 Software-Shop. " & vbCrlf
mensaje=mensaje & "All rights reserved.</FONT>    " & vbCrlf
mensaje=mensaje & "  <BR></FONT></P>" & vbCrlf
if request("distri_cook")<>"" and request("distri_cook")<>"null" then
mensaje=mensaje & "<table width=100% border=2><tr><td><font face=arial size=3><b>Distribuidor</td></tr>" & vbCrlf
mensaje=mensaje & "<tr><td><font face=arial size=2>" & request("distri_cook") & "</td></tr></table>" & vbCrlf
End If
mensaje=mensaje & "Nº: " & Order & "<br>Fecha:" & Date & "" & vbCrlf
Set Mail = Server.CreateObject("Persits.MailSender")
Mail.host = "smtp.pruebas.com"
Mail.From = "info@pruebas.com"
Mail.FromName = "Pedidos tienda"
Mail.AddCC "info@pruebas.com"
Mail.Subject = "Pedidos tienda nº " & Order & " " & Date 
Mail.ContentTransferEncoding = "Quoted-Printable"
Mail.body = mensaje
Mail.IsHTML = True
On Error Resume Next
Mail.Send
If err <> 0 Then
response.Write "Error encountered: " & err.Description
End If
Set objCDO = Nothing
%>
<!---
Make with AB-Shop version 3.0 Demo
Date: 11/25/2006
http://www.ab-shop.com 

--->
<html><head><title>Compra Realizada</title>
<META content="text/html; charset=iso-8859-1" http-equiv=Content-Type>
<script language='JavaScript'>
function volver(){
window.top.location.href = "index.html";
}
</script>
</head>
<body bgcolor='#ffffff' background=''><p align=center><%= mensaje %>
</p><p align=center><form><input type=button value="Volver a la tienda" onClick=volver()></p></body></html>

