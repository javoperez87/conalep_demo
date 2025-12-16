# Script para actualizar URLs en index.html
$indexPath = "index.html"
$content = Get-Content $indexPath -Raw -Encoding UTF8

# Mapeo de URLs
$urls = @{
    'https://www.conalep.edu.mx/aguascalientes/plantel-aguascalientes-i' = 'planteles/aguascalientes/aguascalientes-i.html'
    'https://www.conalep.edu.mx/aguascalientes/plantel-aguascalientes-ii' = 'planteles/aguascalientes/aguascalientes-ii.html'
    'https://www.conalep.edu.mx/bajacalifornia/plantel-mexicali' = 'planteles/bajacalifornia/mexicali.html'
    'https://www.conalep.edu.mx/bajacalifornia/plantel-tijuana-i' = 'planteles/bajacalifornia/tijuana-i.html'
    'https://www.conalep.edu.mx/bajacalifornia/plantel-tijuana-ii' = 'planteles/bajacalifornia/tijuana-ii.html'
    'https://www.conalep.edu.mx/bajacaliforniasur/plantel-la-paz' = 'planteles/bajacaliforniasur/la-paz.html'
    'https://www.conalep.edu.mx/bajacaliforniasur/plantel-los-cabos' = 'planteles/bajacaliforniasur/los-cabos.html'
    'https://www.conalep.edu.mx/campeche/plantel-campeche-i' = 'planteles/campeche/campeche-i.html'
    'https://www.conalep.edu.mx/campeche/plantel-campeche-ii' = 'planteles/campeche/campeche-ii.html'
    'https://www.conalep.edu.mx/chiapas/plantel-tuxtla-gutierrez-i' = 'planteles/chiapas/tuxtla-gutierrez-i.html'
    'https://www.conalep.edu.mx/chiapas/plantel-tapachula' = 'planteles/chiapas/tapachula.html'
    'https://www.conalep.edu.mx/chihuahua/plantel-chihuahua-i' = 'planteles/chihuahua/chihuahua-i.html'
    'https://www.conalep.edu.mx/chihuahua/plantel-juarez-i' = 'planteles/chihuahua/cd-juarez-i.html'
    'https://www.conalep.edu.mx/cdmx/plantel-gustavo-a-madero' = 'planteles/cdmx/gustavo-a-madero.html'
    'https://www.conalep.edu.mx/cdmx/plantel-tlalpan' = 'planteles/cdmx/tlalpan.html'
    'https://www.conalep.edu.mx/coahuila/plantel-saltillo' = 'planteles/coahuila/saltillo.html'
    'https://www.conalep.edu.mx/coahuila/plantel-torreon' = 'planteles/coahuila/torreon.html'
    'https://www.conalep.edu.mx/colima/plantel-colima-i' = 'planteles/colima/colima-i.html'
    'https://www.conalep.edu.mx/colima/plantel-manzanillo' = 'planteles/colima/manzanillo.html'
    'https://www.conalep.edu.mx/durango/plantel-durango-i' = 'planteles/durango/durango-i.html'
    'https://www.conalep.edu.mx/durango/plantel-gomez-palacio' = 'planteles/durango/gomez-palacio.html'
    'https://www.conalep.edu.mx/guanajuato/plantel-leon-i' = 'planteles/guanajuato/leon-i.html'
    'https://www.conalep.edu.mx/guanajuato/plantel-irapuato' = 'planteles/guanajuato/irapuato.html'
    'https://www.conalep.edu.mx/guanajuato/plantel-celaya' = 'planteles/guanajuato/celaya.html'
    'https://www.conalep.edu.mx/guerrero/plantel-acapulco-i' = 'planteles/guerrero/acapulco-i.html'
    'https://www.conalep.edu.mx/guerrero/plantel-chilpancingo' = 'planteles/guerrero/chilpancingo.html'
    'https://www.conalep.edu.mx/hidalgo/plantel-pachuca-i' = 'planteles/hidalgo/pachuca-i.html'
    'https://www.conalep.edu.mx/hidalgo/plantel-tula' = 'planteles/hidalgo/tula.html'
    'https://www.conalep.edu.mx/jalisco/plantel-zapopan' = 'planteles/jalisco/zapopan.html'
    'https://www.conalep.edu.mx/jalisco/plantel-puerto-vallarta' = 'planteles/jalisco/puerto-vallarta.html'
    'https://www.conalep.edu.mx/edomex/plantel-ecatepec-i' = 'planteles/edomex/ecatepec-i.html'
    'https://www.conalep.edu.mx/edomex/plantel-naucalpan' = 'planteles/edomex/naucalpan.html'
    'https://www.conalep.edu.mx/edomex/plantel-toluca' = 'planteles/edomex/toluca.html'
    'https://www.conalep.edu.mx/michoacan/plantel-morelia-i' = 'planteles/michoacan/morelia-i.html'
    'https://www.conalep.edu.mx/michoacan/plantel-uruapan' = 'planteles/michoacan/uruapan.html'
    'https://www.conalep.edu.mx/morelos/plantel-cuernavaca' = 'planteles/morelos/cuernavaca.html'
    'https://www.conalep.edu.mx/morelos/plantel-cuautla' = 'planteles/morelos/cuautla.html'
    'https://www.conalep.edu.mx/nayarit/plantel-tepic' = 'planteles/nayarit/tepic.html'
    'https://www.conalep.edu.mx/nuevoleon/plantel-san-nicolas' = 'planteles/nuevoleon/san-nicolas.html'
    'https://www.conalep.edu.mx/oaxaca/plantel-oaxaca-i' = 'planteles/oaxaca/oaxaca-i.html'
    'https://www.conalep.edu.mx/oaxaca/plantel-salina-cruz' = 'planteles/oaxaca/salina-cruz.html'
    'https://www.conalep.edu.mx/queretaro/plantel-queretaro-i' = 'planteles/queretaro/queretaro-i.html'
    'https://www.conalep.edu.mx/queretaro/plantel-san-juan-del-rio' = 'planteles/queretaro/san-juan-del-rio.html'
    'https://www.conalep.edu.mx/quintanaroo/plantel-cancun-i' = 'planteles/quintanaroo/cancun-i.html'
    'https://www.conalep.edu.mx/quintanaroo/plantel-playa-del-carmen' = 'planteles/quintanaroo/playa-del-carmen.html'
    'https://www.conalep.edu.mx/sanluispotosi/plantel-slp-i' = 'planteles/sanluispotosi/san-luis-potosi-i.html'
    'https://www.conalep.edu.mx/sinaloa/plantel-culiacan' = 'planteles/sinaloa/culiacan.html'
    'https://www.conalep.edu.mx/sinaloa/plantel-mazatlan' = 'planteles/sinaloa/mazatlan.html'
    'https://www.conalep.edu.mx/sonora/plantel-hermosillo' = 'planteles/sonora/hermosillo.html'
    'https://www.conalep.edu.mx/sonora/plantel-nogales' = 'planteles/sonora/nogales.html'
    'https://www.conalep.edu.mx/tabasco/plantel-villahermosa-i' = 'planteles/tabasco/villahermosa-i.html'
    'https://www.conalep.edu.mx/tamaulipas/plantel-reynosa' = 'planteles/tamaulipas/reynosa.html'
    'https://www.conalep.edu.mx/tamaulipas/plantel-matamoros' = 'planteles/tamaulipas/matamoros.html'
    'https://www.conalep.edu.mx/tlaxcala/plantel-tlaxcala' = 'planteles/tlaxcala/tlaxcala.html'
    'https://www.conalep.edu.mx/veracruz/plantel-veracruz-i' = 'planteles/veracruz/veracruz-i.html'
    'https://www.conalep.edu.mx/veracruz/plantel-xalapa' = 'planteles/veracruz/xalapa.html'
    'https://www.conalep.edu.mx/yucatan/plantel-merida-i' = 'planteles/yucatan/merida-i.html'
    'https://www.conalep.edu.mx/yucatan/plantel-merida-ii' = 'planteles/yucatan/merida-ii.html'
    'https://www.conalep.edu.mx/zacatecas/plantel-zacatecas' = 'planteles/zacatecas/zacatecas.html'
}

$count = 0
foreach ($url in $urls.GetEnumerator()) {
    if ($content -match [regex]::Escape($url.Key)) {
        $content = $content -replace [regex]::Escape($url.Key), $url.Value
        $count++
        Write-Host "✅ Actualizado: $($url.Key)"
    }
}

$content | Out-File -FilePath $indexPath -Encoding UTF8 -NoNewline

Write-Host "`n🎉 Total de URLs actualizadas: $count"
Write-Host "✅ Archivo index.html actualizado correctamente"
