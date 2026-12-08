xquery version "3.1";

import module namespace pmc="http://www.tei-c.org/tei-simple/xquery/config";
import module namespace config="http://www.tei-c.org/tei-simple/config" at "config.xqm";

(: The output-modes parameter of pmc:generate-pm-config only exists from tei-publisher-lib 6 on,
 : so it is looked up dynamically to support older versions as well (see post-install.xql). :)
let $odds := ($config:odd-available, $config:odd-internal)
let $generate := function-lookup(QName("http://www.tei-c.org/tei-simple/xquery/config", "generate-pm-config"), 4)
let $pmuConfig :=
    if (exists($generate)) then
        $generate($odds, $config:default-odd, $config:odd-root, $config:odd-media)
    else
        pmc:generate-pm-config($odds, $config:default-odd, $config:odd-root)
return
    xmldb:store($config:app-root || "/modules", "pm-config.xql", $pmuConfig, "application/xquery")