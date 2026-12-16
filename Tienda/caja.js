window.onerror = stopError;
function stopError(){
return true;
};
var total_importe=0;
var gastos_lugar=0;
var gastos_forma=0;
var impuestos=0;
var total=0;
var cadena='';
var peso=0;
var cantidad=0;
var total_impuestos_pais=0;
var total_impuestos_envio=0;
var total_importe_sin_impuestos=0;
var forma_envio;
var ped = buscar_cookie('pedido');
var distribuidor = buscar_cookie('distribuidor');
function pone_miles(num) {
    var re = /(-?\d+)(\d{3})/
    while (re.test(num)) {
        num = num.replace(re,"$1.$2")
}
    return(num);
}
function corregir_decimales(n, d)
{  d = (d>10?10:d);
   d = (d<0?0:d);
   var r = "" + Math.round(n * Math.pow(10,d));
   return (d==0?r:r.substring(0,r.length-d)+"."+r.substring(r.length-d,r.length));
}
function formato_numeros(valor,decimales)
{
    var numero=corregir_decimales(valor,decimales);
if (numero.charAt(0)=='.')
{
        numero = "0" + numero;
}
if (decimales!=0){
    var pos= numero.indexOf('.',0);
    if (pos!=0)
    {
        var entero=numero.substring(0,pos);
        return(pone_miles(entero)+ ',' + numero.substring(pos+1,numero.length));
    }
}else{
        return(pone_miles(numero.toString()));
}
}
function recoger_pedido(){
//total_importe =buscar_cookie('total');
document.forms[0].total_articulos.value = formato_numeros(total_importe,2);
actualizar_costes();
};
function buscar_cookie(nombre){
var dc = document.cookie;
var prefix = nombre +'=';
var begin = dc.indexOf('; ' + prefix);
if (begin == -1) {
begin = dc.indexOf(prefix);
if (begin != 0) return null;
}else
begin +=2;
var end = document.cookie.indexOf(';', begin);
if (end == -1)
end = dc.length;
return unescape(dc.substring(begin + prefix.length, end));
};
function tabla(){
cadena += ' </FONT> ';
cadena += '<TABLE cellSpacing=0 cellPadding=0 width="85%" align=center background="" ';
cadena += 'border=0>';
cadena += '  <TBODY>';
cadena += '  <TR>';
cadena += '    <TD noWrap align=middle width="1%" background="" ';
cadena += '      bgColor=#1086ef><STRONG><FONT face="Tempus Sans ITC" ';
cadena += '      color=#ffffff size=2>Unid. ';
cadena += '      </FONT></STRONG></TD>';
cadena += '    <TD noWrap width="1%" background="" bgColor=#1086ef><STRONG><FONT ';
cadena += '      face="Tempus Sans ITC" ';
cadena += '      color=#ffffff size=2>Referencia </FONT></STRONG></TD>';
cadena += '    <TD noWrap width=1 background="" bgColor=#1086ef>';
cadena += '      <P align=center><FONT color=#804000><STRONG><FONT face="Tempus ';
cadena += '      &#13;&#10; Sans ';
cadena += '      ITC" color=#ffffff size=2 ';
cadena += '     >Precio Artículo </FONT></STRONG></P></FONT></TD>';
cadena += '    <TD noWrap align=middle width=1 background="" ';
cadena += '      bgColor=#1086ef><STRONG><FONT face="Tempus Sans ';
cadena += '      &#13;&#10; ';
cadena += '      ITC" color=#ffffff size=2 ';
cadena += '     >Artículo </FONT></STRONG></TD>';
cadena += '    <TD noWrap align=middle width="1%" background="" ';
cadena += '      bgColor=#1086ef><STRONG><FONT face="Tempus Sans ';
cadena += '      &#13;&#10; ';
cadena += '      ITC" color=#ffffff size=2 ';
cadena += '     >Importe </FONT></STRONG></TD>';
cadena += '    <TD noWrap align=middle width="1%" background="" bgColor=#1086ef><FONT ';
cadena += '      face="Tempus Sans ITC" color=#ffffff size=2 ';
cadena += '     ><STRONG>Total ';
cadena += '      </STRONG></FONT></STRONG></TD></TR>';
cadena += '  <TR>';
cadena += '    <TD colSpan=7><FONT face="Tempus Sans ITC">';
var referencia;
var nombre;
var unidades;
var precio;
var importe;
var nombre;
var opciones;
var tam = ped.length;
var i = 0;
var id = 0;
var t = 0;
var tr=0;
while (i < tam) {
i = ped.indexOf('#',i);
t = ped.indexOf('#',i+1);
if (t!=-1) {
if (tr<9) {
if (tr==0){
id=ped.substring(i+1,t)
cadena += '<tr>';
};
    if (tr==1){
        referencia = ped.substring(i + 1, t)
    }
    if (tr==2){
        unidades = ped.substring(i + 1, t)
        cantidad = cantidad + eval(unidades);
    }
    if (tr==3){
        precio = ped.substring(i + 1, t)
     }
    if (tr==4){
        peso = peso + eval(ped.substring(i + 1, t))* eval(unidades);
 }
     if (tr==5){
         nombre = ped.substring(i + 1, t)
     }
     if (tr==6){
         opciones = ped.substring(i + 1, t)
     }
     if (tr==7) {
         importe = ped.substring(i + 1, t)
     }
     if (tr==8) {
         iva = ped.substring(i + 1, t)
     }
tr = tr+1;
}else{
cadena += '</FONT></TD></TR>';
cadena += '  <TR>';
cadena += '    <TD noWrap align=middle width="1%" background=""><FONT color="#000000" ';
cadena += '      ize="2" ><FONT ';
cadena += '      face="Tempus Sans ITC"><FONT><FONT size=2>' + unidades + '</FONT> </FONT></FONT> </FONT></TD>';
cadena += '    <TD width=10 background=""><FONT face="Tempus Sans ';
cadena += '      &#13;&#10; ';
cadena += '      ITC" color=#000000 size=2 ';
cadena += '     >' + referencia + ' </FONT></TD>';
cadena += '    <TD noWrap align=right width="1%" background=""><FONT ';
cadena += '      face="Tempus Sans ITC"><FONT><FONT color=#000000 ';
cadena += '      size=2 ';
cadena += '     >'  + formato_numeros(precio,2) + ' </FONT>&nbsp; <FONT color=#000000 ';
cadena += '      size=2 >$ </FONT></FONT></FONT></TD>';
cadena += '    <TD noWrap width="1%" background=""><FONT face="Tempus Sans ';
cadena += '      &#13;&#10; ITC" color=#000000 ';
cadena += '     size=2 ';
cadena += '     >' + nombre + ' </FONT></TD>';
cadena += '    <TD noWrap align=right width="1%" background=""><FONT ';
cadena += '      face="Tempus Sans ITC"><FONT><FONT color=#000000 ';
cadena += '      size=2 ';
cadena += '     >' + formato_numeros(importe*unidades,2) + '&nbsp;</FONT>&nbsp;&nbsp; <FONT ';
cadena += '      color=#000000 size=2 ></FONT></FONT></FONT></TD>';
cadena += '    <TD noWrap align=right width="1%" background=""><FONT color=#000000 ';
cadena += '      size=2 ><INPUT  size=7 ';
cadena += '       name=t' + id + ' value='  + formato_numeros(eval(unidades)* eval(importe) * ((iva/100)+1),2) + ' onFocus=blur()> <FONT ';
cadena += '      face="Tempus Sans ITC">$ </FONT> </FONT></TD></TR>';
cadena += '  <TR>';
cadena += '    <TD colSpan=7><FONT face="Tempus Sans ITC">';
tr = 0 ;
i--;
total_importe_sin_impuestos=total_importe_sin_impuestos+(importe*unidades);
};
i++;
}else{
cadena += '</FONT></TD></TR>';
cadena += '  <TR>';
cadena += '    <TD noWrap align=middle width="1%" background=""><FONT color="#000000" ';
cadena += '      ize="2" ><FONT ';
cadena += '      face="Tempus Sans ITC"><FONT><FONT size=2>' + unidades + '</FONT> </FONT></FONT> </FONT></TD>';
cadena += '    <TD width=10 background=""><FONT face="Tempus Sans ';
cadena += '      &#13;&#10; ';
cadena += '      ITC" color=#000000 size=2 ';
cadena += '     >' + referencia + ' </FONT></TD>';
cadena += '    <TD noWrap align=right width="1%" background=""><FONT ';
cadena += '      face="Tempus Sans ITC"><FONT><FONT color=#000000 ';
cadena += '      size=2 ';
cadena += '     >'  + formato_numeros(precio,2) + ' </FONT>&nbsp; <FONT color=#000000 ';
cadena += '      size=2 >$ </FONT></FONT></FONT></TD>';
cadena += '    <TD noWrap width="1%" background=""><FONT face="Tempus Sans ';
cadena += '      &#13;&#10; ITC" color=#000000 ';
cadena += '     size=2 ';
cadena += '     >' + nombre + ' </FONT></TD>';
cadena += '    <TD noWrap align=right width="1%" background=""><FONT ';
cadena += '      face="Tempus Sans ITC"><FONT><FONT color=#000000 ';
cadena += '      size=2 ';
cadena += '     >' + formato_numeros(importe*unidades,2) + '&nbsp;</FONT>&nbsp;&nbsp; <FONT ';
cadena += '      color=#000000 size=2 ></FONT></FONT></FONT></TD>';
cadena += '    <TD noWrap align=right width="1%" background=""><FONT color=#000000 ';
cadena += '      size=2 ><INPUT  size=7 ';
cadena += '       name=t' + id + ' value='  + formato_numeros(eval(unidades)* eval(importe) * (( ped.substring(ped.lastIndexOf('#')+1,tam) /100)+1),2) + ' onFocus=blur()> <FONT ';
cadena += '      face="Tempus Sans ITC">$ </FONT> </FONT></TD></TR>';
cadena += '  <TR>';
cadena += '    <TD colSpan=7><FONT face="Tempus Sans ITC">';
total_importe_sin_impuestos=total_importe_sin_impuestos+(importe*unidades);
total_importe =buscar_cookie('total');
cadena += '</FONT></TD></TR>';
cadena += '  <TR>';
cadena += '    <TD background="" bgColor=#1086ef colSpan=5><STRONG><FONT face="Tempus ';
cadena += '      &#13;&#10; Sans ITC" color=#ffffff ';
cadena += '     size=2>Importe total </FONT></STRONG></TD>';
cadena += '    <TD noWrap align=right width="1%" background="" bgColor=#1086ef><FONT ';
cadena += '      color=#ffffff size=2 ><FONT color=#ffffff><STRONG><INPUT ';
cadena += '       size=7  name=mostrar value=' +  formato_numeros(total_importe,2) + ' onFocus=blur()> <FONT ';
cadena += '      face="Tempus Sans ITC">$</FONT></STRONG></FONT><FONT ';
cadena += '      face="Tempus Sans ITC"> </FONT> ';
cadena += '      </FONT></TD></TR></TBODY></TABLE><FONT ';
cadena += 'face="Tempus Sans ITC">';
break;
}
}
cadena += '</table>'
}
paises = new Array();
function UpdateIndex(tipo,pais,nombre){
if(tipo == 0){
        /// Aplicar impuestos sobre articulos ¿Si o No?
        if (pais.indexOf('$',0)!=-1) {
        pais1 = pais.substring(0,pais.indexOf('$',0));
        }
       if (pais.indexOf('$',0)!=-1) {
           pais = pais.substring(0,pais.indexOf('$',0));
       }
}else if (tipo == 1){
        if (pais.indexOf('#',0)!=-1) {
            impuestos_envio = pais.substring(pais.indexOf('#',0)+1,pais.length);
        }
       if (pais.indexOf('$',0)!=-1) {
           pais = pais.substring(0,pais.indexOf('$',0));
       }
};
actualizar_costes();
actualiza_impuestos_envio()
};
function actualiza_impuestos_envio()
{
}
function actualizar_costes(){
doc = document.forms[0];
var tot=0;
tot = eval(total_importe);
total = tot;
doc.total_final.value= formato_numeros(total,2) ;
};


function EnviarForm()
{
texto ='';
error = 0;
if (window.document.forms[0].nombreyapellidos0201.value=='')
{
error=1;
texto= texto + 'Falta por completar el campo Nombre y Apellidos' + '\n'
};
if (window.document.forms[0].direcciondeenvio0202.value=='')
{
error=1;
texto= texto + 'Falta por completar el campo Dirección de Envío' + '\n'
};
var quantit = parseInt(window.document.forms[0].telefono0203.value);
var testnum = quantit.toString();
if (testnum=='NaN')
{
error=1;
texto= texto + 'Campo Telefono es numérico' + '\n'
};
if (error == 0)
{
window.document.forms[0].pedido.value=cadena + "<br>";
window.document.forms[0].ped.value=ped + "<br>" ;
window.document.forms[0].tablaphp.value=cadena;
window.document.forms[0].distri_cook.value=distribuidor;
window.document.forms[0].action ='cgi_abshop.asp';
window.document.forms[0].submit();
document.cookie = 'pedido=0';
}else
{
alert(texto);
};
};

