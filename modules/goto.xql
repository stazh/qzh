xquery version "3.1";

(:~
 : "Gehe zu": springt über die Stücknummer direkt zu einem Quellenstück.
 :
 : Akzeptiert z. B. "301", "023", "23", "QZH 301", "QZH_301", "qzh301", "Nr. 301".
 : Ohne Parameter format leitet die Anfrage zum Stück weiter (oder, wenn es keines gibt,
 : zur Volltextsuche). Mit format=json liefert sie das Ergebnis für das Skript im Menü.
 :)

declare namespace tei="http://www.tei-c.org/ns/1.0";
declare namespace output="http://www.w3.org/2010/xslt-xquery-serialization";

import module namespace config="http://www.tei-c.org/tei-simple/config" at "config.xqm";

declare option output:method "json";
declare option output:media-type "application/json";

declare variable $local:PATTERN := '^(QZH)?[\s_\-]*(Nr\.?\s*)?(\d{1,4})$';

(:~
 : Eingabe auf die Form der tei:seriesStmt/tei:idno bringen ("301" → "QZH_301").
 :)
declare function local:normalize($input as xs:string?) as xs:string? {
    let $input := normalize-space(replace($input, '^\s*"(.*)"\s*$', '$1'))
    return
        if (matches($input, $local:PATTERN, 'i')) then
            let $number := xs:integer(replace($input, $local:PATTERN, '$3', 'i'))
            return
                if ($number gt 0) then "QZH_" || format-number($number, '000') else ()
        else
            ()
};

(:~
 : Pfad des Stücks relativ zur App, z. B. "quellenstuecke/QZH_301".
 :)
declare function local:find($id as xs:string?) as xs:string? {
    if (empty($id)) then
        ()
    else
        let $idno := head(
            (collection($config:data-root) except collection($config:temp-root))
                //tei:teiHeader/tei:fileDesc/tei:seriesStmt/tei:idno[. = $id]
                    [not(ancestor::tei:TEI/@type = ('volinfo', 'introduction', 'biblio'))]
                    [ancestor::tei:TEI/tei:text//tei:body/*]
        )
        return
            if ($idno) then
                let $collection := substring-after(util:collection-name($idno), $config:data-root)
                let $collection := replace($collection, '^/+', '')
                let $name := replace(util:document-name($idno), '\.xml$', '')
                return
                    string-join(($collection[. != ''], $name), '/')
            else
                ()
};

let $nr := request:get-parameter('nr', '')
let $id := local:normalize($nr)
let $path := local:find($id)
return
    if (request:get-parameter('format', '') = 'json') then
        map {
            "query": $nr,
            "id": $id,
            "found": exists($path),
            "path": $path
        }
    else if ($path) then
        response:redirect-to(xs:anyURI($path))
    else
        response:redirect-to(xs:anyURI('search.html?query=' || encode-for-uri($nr)))
