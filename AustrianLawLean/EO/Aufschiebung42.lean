import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.ZPO.UebergangRegel
import AustrianLawLean.ZPO.Sicherheitsleistung56
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.EO.Zustaendigkeit5b
import AustrianLawLean.EO.Bewilligung7
import AustrianLawLean.EO.Vollzug16
import AustrianLawLean.EO.Einstellung39
import AustrianLawLean.EO.Fristart78
import AustrianLawLean.Grundlagen.HemmungFruehjahr2020

/-!
# Aufschiebung der Exekution (§§ 42, 43, 44, 45 EO)

Das Modul erfasst die Gründe der Aufschiebung auf Antrag (§ 42 Abs 1, mit dem Verweis auf § 39 Abs 1 über `Einstellung39.Grund39`), die Aufschiebung bei Aufhebung der Bestätigung der Vollstreckbarkeit, die Verbindung der Anträge und die Weiterleitung (§ 42 Abs 2 und 3, abgeglichen mit `Bewilligung7.verbindung7` und `Bewilligung7.weiterleitung7`); das Fortbestehen vollzogener Akte, ihre Aufhebung nur gegen Sicherheit und die Teilaufschiebung (§ 43); den Ausschluss ohne Gefahr eines Vermögensnachteils, die Sicherheitsleistung mit der Frist von 14 Tagen der Z 2, die nachträgliche Sicherheit, die Erfolgsaussichten der außerordentlichen Revision, die Dauer und die Wiederaufnahme (§ 44); die besonderen Vorschriften, das zuständige Gericht vor und nach Beginn des Vollzugs (`Vollzug16.begonnen16`) und die Einvernehmung der Parteien (§ 45). Die Arten der Sicherheit rechnet `ZPO.Sicherheitsleistung56.zulaessig56`, die Wiederaufnahme ohne Erlag `Vollzug16.fortsetzungOhneSicherheit16`, die Fristenden `Fristart78.ende78`.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 42 (`NOR40233554`), § 43 (`NOR40237070`), § 44 (`NOR40237071`), § 45 (`NOR40233557`).

Zitate:
* **§ 42 EO:**
  * § 42 Abs 1 Satz 1: „Die Aufschiebung (Hemmung) der Exekution kann auf Antrag angeordnet werden:“
  * § 42 Abs 1 Z 1: „wenn eine Klage auf Ungültig- oder Unwirksamerklärung oder auf Aufhebung eines der im § 1 angeführten, einer bewilligten Exekution zugrunde liegenden Exekutionstitels erhoben wird;“
  * § 42 Abs 1 Z 2: „wenn in Bezug auf einen der im § 1 angeführten Exekutionstitel die Wiederaufnahme des Verfahrens oder die Wiedereinsetzung in den vorigen Stand begehrt oder wenn die Aufhebung eines Schiedsspruches (§ 1 Z 16) im Klagewege beantragt wird;“
  * § 42 Abs 1 Z 2a: „wenn gegen das der Exekution zu Grunde liegende Berufungsurteil außerordentliche Revision (§ 505 Abs. 4 ZPO) erhoben worden ist;“
  * § 42 Abs 1 Z 3: „wenn gemäß § 39 Abs. 1 Z 2 bis 4, 6, 8 und 10 oder § 40 die Einstellung der Exekution beantragt wird;“
  * § 42 Abs 1 Z 4: „wenn die Exekution wegen eines Anspruches stattfindet, der von einer Zug um Zug zu bewirkenden Gegenleistung des betreibenden Gläubigers abhängig ist, und der Gläubiger weder die ihm obliegende Gegenleistung bewirkt hat, noch dieselbe zu bewirken oder sicherzustellen bereit ist;“
  * § 42 Abs 1 Z 5: „wenn Einwendungen nach den §§ 35 oder 36 gerichtlich geltend gemacht werden oder Klage nach § 37 erhoben wird, wenn aus anderen Gründen auf Unzulässigerklärung der Exekution geklagt wird (§ 39 Abs. 1 Z 5) oder wenn Einwendungen gegen den Anspruch bei der Behörde erhoben werden, von welcher einer der in § 1 Z 10 und 12 bis 14 angeführten Exekutionstitel ausgegangen ist;“
  * § 42 Abs 1 Z 6: „wenn eine Einberufung der Verlassenschaftsgläubiger (§ 813 a. b. G. B.) bewilligt wird;“
  * § 42 Abs 1 Z 7: „wenn der die Exekution bewilligende Beschluss des Gerichtes mittels Rekurs angefochten wird;“
  * § 42 Abs 1 Z 8: „wenn gegen einen Vorgang des Exekutionsvollzugs Beschwerde geführt wird und die für die Entscheidung darüber erforderliche Einvernehmung der Parteien oder sonstigen Beteiligten nicht unverzüglich stattfinden kann (§ 68);“
  * § 42 Abs 1 Z 9: „wenn die Aufhebung oder Abänderung der rechtskräftigen Vollstreckbarerklärung beantragt wird;“
  * § 42 Abs 1 Z 10: „wenn gegen die Anpassung des Exekutionstitels Widerspruch erhoben wird.“
  * § 42 Abs 2: „Die Aufschiebung der Exekution kann ferner in den Fällen des § 7 Abs. 3 und 4, auf Begehren der Stelle, der die Aufhebung obliegt, oder auf Antrag eines Beteiligten angeordnet werden.“
  * § 42 Abs 3 Satz 1: „Die Anträge auf Aufhebung der Bestätigung der Vollstreckbarkeit und auf Aufschiebung der Exekution können miteinander verbunden werden.“
  * § 42 Abs 3 Satz 2: „Ist das Gericht, bei dem die Anträge eingebracht wurden, nur für einen Antrag zuständig, so hat es den anderen Antrag an das dafür zuständige Gericht weiterzuleiten.“
* **§ 43 EO:**
  * § 43 Abs 1: „Bei Aufschiebung der Exekution bleiben, sofern das Gericht nicht etwas anderes anordnet, alle Exekutionsakte einstweilen bestehen, welche zur Zeit des Ansuchens um Aufschiebung bereits in Vollzug gesetzt waren.“
  * § 43 Abs 2: „Die Aufhebung bereits vollzogener Exekutionsakte kann das Gericht bei Aufschiebung der Exekution nur dann anordnen, wenn die Aufrechterhaltung dieser Akte demjenigen, der die Aufschiebung verlangt, einen schwer zu ersetzenden Nachteil verursachen würde und er überdies für die volle Befriedigung des zu vollstreckenden Anspruches Sicherheit leistet.“
  * § 43 Abs 3: „Wenn nur in Ansehung einzelner der in Exekution gezogenen Gegenstände oder eines Teils des Anspruches Gründe für die Aufschiebung der Exekution eintreten, ist die Exekution in dem einen Falle einstweilen nur hinsichtlich der übrigen Gegenstände, in dem anderen Falle aber nur wegen des durch den Aufschiebungsgrund nicht betroffenen Teils des Anspruches fortzuführen.“
* **§ 44 EO:**
  * § 44 Abs 1: „Die Bewilligung der Exekutionsaufschiebung hat zu unterbleiben, wenn die Exekution begonnen oder fortgeführt werden kann, ohne dass dies für denjenigen, der die Aufschiebung verlangt, mit der Gefahr eines unersetzlichen oder schwer zu ersetzenden Vermögensnachteils verbunden wäre.“
  * § 44 Abs 2 Satz 1: „Die Aufschiebung der Exekution ist von einer entsprechenden Sicherheitsleistung des Antragstellers abhängig zu machen:“
  * § 44 Abs 2 Z 1: „wenn die Tatsachen, auf die sich die Einwendungen gegen den Anspruch oder gegen die Exekutionsbewilligung (§§ 35 und 36) stützen, nicht durch unbedenkliche Urkunden dargetan sind;“
  * § 44 Abs 2 Z 2: „wenn ein naher Angehöriger des Verpflichteten (§ 32 Insolvenzordnung) oder eine mit ihm in Hausgemeinschaft lebende Person später als 14 Tage nach dem Exekutionsvollzuge die Widerspruchsklage (§ 37) erhebt und der Kläger nicht bescheinigt, dass er von dem Vollzug erst kurz vor oder nach Ablauf dieses Zeitraumes Kenntnis erlangen konnte und dass er die Klage ohne unnötigen Aufschub eingebracht hat;“
  * § 44 Abs 2 Z 3 Satz 1: „wenn die Aufschiebung der Exekution die Befriedigung des betreibenden Gläubigers zu gefährden geeignet ist.“
  * § 44 Abs 2 Z 3 Satz 2: „Treten erst nach Bewilligung der Aufschiebung Umstände ein, die eine solche Gefährdung wahrscheinlich machen, so kann demjenigen, auf dessen Ansuchen die Aufschiebung bewilligt wurde, auf Antrag aufgetragen werden, innerhalb einer bestimmten Frist Sicherheit zu leisten, widrigens die Exekution wieder aufgenommen werden würde.“
  * § 44 Abs 3: „Bei der Entscheidung über einen Aufschiebungsantrag nach § 42 Abs. 1 Z 2a sind die Erfolgsaussichten der außerordentlichen Revision nicht zu prüfen.“
  * § 44 Abs 4: „Bei Bewilligung der Aufschiebung hat das Gericht anzugeben, für wie lange die Exekution aufgeschoben sein soll.“
  * § 44 Abs 5: „Ein aufgeschobenes Exekutionsverfahren wird, sofern nicht für einzelne Fälle etwas anderes angeordnet ist, nur auf Antrag wieder aufgenommen.“
* **§ 45 EO:**
  * § 45 Abs 1: „Durch die Bestimmungen der §§ 39 bis 44 wird die Anwendung der besonderen Vorschriften nicht ausgeschlossen, welche das gegenwärtige Gesetz in Ansehung einzelner Vollstreckungsarten über die Einstellung, Einschränkung oder Aufschiebung der Exekution oder gewisser Akte derselben enthält.“
  * § 45 Abs 2: „Sofern nicht für einzelne Fälle etwas anderes angeordnet ist, sind Anträge auf Einstellung, Einschränkung oder Aufschiebung der Exekution, sowie Anträge auf Wiederaufnahme einer aufgeschobenen Exekution bei dem Gericht, bei dem die Bewilligung der Exekution in erster Instanz beantragt wurde, oder beim Exekutionsgericht anzubringen, je nachdem der Antrag vor oder nach Beginn des Exekutionsvollzugs gestellt wird.“
  * § 45 Abs 3: „Sofern nicht für einzelne Fälle etwas anderes angeordnet ist oder schon eine rechtskräftige Entscheidung über die Einstellung, Einschränkung oder Aufschiebung des Exekutionsverfahrens vorliegt oder der Antrag offenkundig unberechtigt ist, sind die Parteien vor der Entscheidung über Anträge auf Einstellung, Einschränkung oder Aufschiebung des Exekutionsverfahrens, die nicht vom betreibenden Gläubiger selbst gestellt werden, einzuvernehmen (§ 55 Abs. 1).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text: § 42 (184 Treffer), § 43 (19 Treffer), § 44 (163 Treffer), § 45 (18 Treffer); je nur die ersten zehn gelesen. VwGH/VfGH: nicht abgefragt. Rechtssätze im Wortlaut:
* § 42, OGH **RS0116779** (`ECLI:AT:OGH0002:2002:RS0116779`, 1Ob48/02v; 1Ob66/11d; 6Ob26/26f; 2026-05-26): »Eine einstweilige Verfügung, mit der dem Gegner der gefährdeten Partei der Gebrauch eines Exekutionstitels untersagt werden soll, ist dann nicht zu erlassen, wenn ein näherer Rechtsbehelf, nämlich der Aufschiebungsantrag, zu Gebote steht, und nicht glaubhaft gemacht wird, dass die Anspruchsgefährdung schon vor der Möglichkeit, einen Aufschiebungsantrag zu stellen, einzutreten droht.« Einordnung: Einstweilige Verfügung gegen den Titelgebrauch neben dem Aufschiebungsantrag; nicht modelliert.
* § 42, OGH **RS0001522** (`ECLI:AT:OGH0002:1963:RS0001522`, 3Ob1/63; 3Ob142/64; 3Ob34/64 (3Ob35/64); 3Ob78/65; 3Ob81/65; 3Ob118/65; 3Ob133/66; 3Ob29/67; 3Ob109/67; 3Ob9/69; 3Ob70/70; 3Ob60/70; 3Ob152/70; 3Ob15/71 (3Ob16/71-3Ob18/71); 3Ob32/71; 3Ob34/71; 3Ob58/71; 3Ob9/72; 3Ob126/72; 3Ob146/72 (3Ob147/72); 3Ob119/73; 3Ob124/73 (3Ob125/73); 3Ob192/73; 3Ob166/75 (3Ob170/75); 3Ob232/75; 3Ob234/75; 3Ob16/76; 3Ob176/76; 3Ob71/77; 3Ob3/78; 3Ob103/78; 3Ob164/79; 3Ob110/79 (3Ob111/79); 3Ob149/81; 3Ob104/82; 3Ob142/82; 3Ob176/83; 3Ob64/88; 3Ob175/88; 3Ob56/89; 3Ob123/90; 3Ob120/92; 3Ob169/94; 3Ob176/94; 3Ob223/98k; 3Ob74/99z; 3Ob180/00t; 10Ob305/02d; 3Ob202/06m; 3Ob175/07t; 3Ob119/13s; 4Ob71/14s; 3Ob129/16s; 3Ob44/26f; 2026-04-29): »Die Aufschiebung ist unzulässig, wenn nach den eigenen Ausführungen in der Klage ihr Erfolg zweifelhaft ist.« Einordnung: Gerechnet in `bewilligungNach44` als offenbare Aussichtslosigkeit (siehe Spannungen).
* § 42, OGH **RS0001979** (`ECLI:AT:OGH0002:1964:RS0001979`, 3Ob142/64; 3Ob60/70; 3Ob70/70; 3Ob56/72; 3Ob64/72; 3Ob146/72 (3Ob147/72); 3Ob192/73; 3Ob198/74; 3Ob62/76; 3Ob88/76; 3Ob102/78; 3Ob103/78; 3Ob159/82; 3Ob92/83; 3Ob142/83; 3Ob89/85; 3Ob28/86; 3Ob13/86; 3Ob64/88; 3Ob93/88; 3Ob1047/88; 3Ob185/88; 3Ob135/89; 3Ob43/90; 3Ob7/91; 3Ob113/91; 3Ob112/92 (3Ob113/92); 3Ob1003/93; 3Ob169/94; 3Ob54/95; 3Ob4/97b; 3Ob223/98k; 3Ob74/99z; 3Ob32/00b; 1Ob48/02v; 3Ob248/03x; 3Ob143/04g; 3Ob175/07t; 3Ob163/13m; 4Ob71/14s; 3Ob10/15i (3Ob12/15h); 3Ob129/16s; 3Ob92/25p; 3Ob44/26f; 2026-04-29): »Bei der Entscheidung über einen Aufschiebungsantrag kommt es nicht darauf an, ob die Klage "aussichtsreich" ist, sondern darauf, ob sie als "offenbar aussichtslos" angesehen werden muss.« Einordnung: Gerechnet in `bewilligungNach44` (siehe Spannungen); bei Z 2a nach § 44 Abs 3 nicht (`pruefungErfolgsaussicht44`).
* § 42, OGH **RS0001793** (`ECLI:AT:OGH0002:1974:RS0001793`, 3Ob198/74; 3Ob25/13t; 3Ob52/14i; 3Ob143/14x; 3Ob116/25t; 5Ob196/25x; 2026-04-14): »1.) Bei den Kosten der Ersatzvornahme handelt es sich, obwohl sie auf Grund eines neuen, selbständigen Exekutionstitels in einem neuen Exekutionsverfahrens hereinzubringen sind, um Kosten der Exekution nach § 353 EO. 2.) Wird den Einwendungen gegen den Anspruch, zu dessen Durchsetzung die Exekution nach § 353 EO bewilligt wurde, mit rechtskräftigem Urteil gemäß § 35 EO stattgeben, so geht der betreibende Gläubiger aller Kosten des eingestellten Exekutionsverfahrens verlustig. Die zugunsten des betreibenden Gläubigers ergangenen Kostenbestimmungsbeschlüsse sind trotz ihrer formellen Rechtskraft aufzuheben. 3.) Daraus folgt, daß die zur Hereinbringung der Kosten der Ersatzvornahme bewilligte Exekution aus Anlaß der Einwendungen gegen den Anspruch aufgeschoben werden kann.« Einordnung: Kosten der Ersatzvornahme (§ 353); nicht modelliert.
* § 42, OGH **RS0001657** (`ECLI:AT:OGH0002:1974:RS0001657`, 3Ob198/74; 3Ob280/07h; 5Ob196/25x; 2026-04-14): »Infolge Aufschiebung der Ermächtigung des betreibenden Gläubigers zur Ersatzvornahme ist auch die Vollstreckung des rechtskräftigen Auftrages zur Vorauszahlung der Kosten gehemmt. Es bedarf aber eines eigenen Aufschiebungsbeschlusses. Nach Aufschiebung der Exekution nach § 353 EO kann ein Exekutionsantrag zur Hereinbringung der vorschussweisen Kosten nicht bewilligt werden (vgl 3 Ob 407/54).« Einordnung: Ersatzvornahme (§ 353); nicht modelliert.
* § 42, OGH **RS0001613** (`ECLI:AT:OGH0002:1963:RS0001613`, 3Ob101/63; 3Ob39/65; 3Ob137/65; 3Ob48/66; 3Ob132/69; 3Ob136/69; 3Ob15/70; 3Ob140/70; 3Ob142/70; 3Ob74/71; 3Ob140/71; 3Ob125/71; 3Ob64/72; 3Ob142/72; 3Ob123/74; 3Ob289/75; 3Ob175/76; 3Ob102/78; 3Ob1025/84 (3Ob1026/84); 3Ob122/92; 3Ob146/98m; 3Ob209/02k; 3Ob92/25p; 2025-06-24): »Die Aufschiebung der Exekution zur Hereinbringung von laufenden Unterhaltsbeträgen ist nur dann zulässig, wenn bescheinigt ist, daß der Unterhalt anderweitig sichergestellt ist.« Einordnung: Gerechnet in `bewilligungNach44` (laufender Unterhalt, siehe Spannungen).
* § 42, OGH **RS0112648** (`ECLI:AT:OGH0002:1999:RS0112648`, 3Ob270/99y (3Ob271/99w, 3Ob272/99t); 3Ob112/20x; 2020-10-08): »Haben die Vorinstanzen über einen Aufschiebungsantrag entschieden, der nicht vom Verpflichteten, sondern gemäß § 42 Abs 1 Z 5 EO von einer Exszindierungsklägerin (§ 37 EO) gestellt worden war, ist der Verpflichtete nicht zu einem Rechtsmittel legitimiert, wenn der überhaupt nicht von ihm gestellte Aufschiebungsantrag teilweise abgewiesen wurde.« Einordnung: Rechtsmittellegitimation; nicht modelliert.
* § 42, OGH **RS0013457** (`ECLI:AT:OGH0002:1990:RS0013457`, 3Ob134/89; 3Ob1121/94; 3Ob267/97d; 3Ob42/20b; 2020-08-18): »Soll ein Zwangsversteigerungsverfahren vor Erlassung des Versteigerungsediktes aufgeschoben werden, hat der Verpflichtete zu behaupten und zu bescheinigen, daß auf Grund besonderer Umstände die Gefahr eines schwer zu ersetzenden Vermögensnachteiles besteht.« Einordnung: Behauptungs- und Bescheinigungslast für die Gefahr; die Gefahr ist die Wertung `Antrag44.gefahr`.
* § 42, OGH **RS0001457** (`ECLI:AT:OGH0002:1986:RS0001457`, 3Ob84/86; 3Ob84/89; 3Ob137/89; 3Ob223/98k; 3Ob245/13w; 3Ob42/20b; 2020-08-18): »Ist aus einem Antrag erkennbar, daß es dem Aufschiebungswerber auf jeden Fall um die Aufschiebung der Exekution geht, gleichgültig unter welchen Bedingungen diese bewilligt werde, dann hat man einen schlichten Aufschiebungsantrag auch ohne ausdrückliches Anbot einer Sicherheit immer auch darauf zu prüfen, ob dem Antrag allenfalls unter Auferlegung einer Sicherheit stattgegeben werden kann. Hat aber die verpflichtete Partei ausdrücklich und unmißverständlich nur eine Aufschiebung ohne Auferlegung einer Sicherheit beantragt, ist das Gericht nicht befugt, der verpflichteten Partei sozusagen von Amts wegen die von ihr gar nicht angestrebte Aufschiebung der Exekution gegen Erlag einer Sicherheit aufzudrängen.« Einordnung: Sicherheit auch ohne Anbot; nicht modelliert (der Antrag ist Eingabe).
* § 42, OGH **RS0001421** (`ECLI:AT:OGH0002:1959:RS0001421`, 3Ob366/59; 3Ob36/62; 3Ob19/64; 3Ob73/64; 3Ob72/72; 3Ob141/72; 3Ob87/75; 3Ob53/76; 3Ob142/76; 3Ob4/77; 3Ob31/77; 3Ob18/83; 3Ob125/87; 3Ob94/91 (3Ob95/91); 3Ob1066/92; 3Ob73/13a; 3Ob168/19f; 2019-10-23): »Das Vorliegen der in dieser Gesetzesstelle normierten Voraussetzungen hat der Verpflichtete zu behaupten und zu bescheinigen.« Einordnung: Bescheinigungslast; die Voraussetzungen sind Wertungen.
* § 43, OGH **RS0107697** (`ECLI:AT:OGH0002:1997:RS0107697`, 3Ob4/97b; 5Ob81/98t; 7Ob164/01w; 4Ob172/03b; 3Ob156/06x; 8Ob95/25s; 3Ob51/26k; 2026-04-29): »Auch eine befristete Bankgarantie ist als Sicherheitsleistung geeignet, wenn sie weder zusätzliche Bedingungen noch Effektivklauseln enthält. Wird sie nicht rechtzeitig prolongiert, ist das Gericht verpflichtet, sie rechtzeitig abzurufen.« Einordnung: Gerechnet in `formNach44` (siehe Spannungen); Abruf der Garantie nicht modelliert.
* § 43, OGH **RS0001356** (`ECLI:AT:OGH0002:1960:RS0001356`, 3Ob47/60; 3Ob131/63; 3Ob2/77; 3Ob37/81; 3Ob123/82; 6Ob505/86; 3Ob72/98d; 3Ob116/14a; 2014-07-23): »Das Erlöschen des Anspruches ist nach dem Zeitpunkt zu beurteilen, in dem die den Anspruch aufhebende oder hemmende Tatsache wirksam wurde. Es ist daher möglich, daß eine Exekutionsbewilligung im Zeitpunkt der Bewilligung begründet war und erst durch die später eintretende Tatsache, die den Anspruch aufhebt oder hemmt, unzulässig wird. In einem solchen Fall kann die Exekution nur bezüglich des Kapitals und der Zinsen für unzulässig erklärt werden, während die Exekution zur Hereinbringung von Klagskosten weiterzuführen ist. In diesem Fall ist die Exekution nach § 39 Z 5 und 43 EO nur einzuschränken. Bezüglich der Exekutionskosten ist nicht im Oppositionsprozeß, sondern vom Exekutionsgericht gemäß § 75 EO zu entscheiden. Die Entscheidung hängt wieder von dem Zeitpunkt ab, in dem die aufhebende oder hemmende Tatsache wirksam wurde; vor diesem Zeitpunkt entstandene Exekutionskosten bleiben aufrecht. Auf nachher entstandene Exekutionskosten hat der betreibende Gläubiger keinen Anspruch.« Einordnung: Einschränkung nach § 39 Z 5 und § 43 bei späterem Erlöschen; nicht modelliert (Einstellung, `Einstellung39`).
* § 43, OGH **RS0114378** (`ECLI:AT:OGH0002:2000:RS0114378`, 3Ob342/99m; 3Ob22/05i; 3Ob151/06m; 17Ob11/08d; 3Ob268/08w; 3Ob29/09z; 4Ob71/14s; 2014-06-24): »Voraussetzung für die Aufschiebung einer Unterlassungsexekution ist, dass die Weiterführung der Exekution trotz Möglichkeit der Rückzahlung der Strafen mit Nachteilen verbunden wäre, deren Ersatz die verpflichtete Partei von der betreibenden Partei nicht erlangen könnte, falls die Exekutionsführung zu Unrecht erfolgt. Solche Umstände können etwa darin gelegen sein, dass die verpflichtete Partei geschäftliche Nachteile erleiden würde, deren Ersatz sie von der betreibenden Partei nicht erlangen kann (RPflSlgE 1989/70).« Einordnung: Nachteil bei der Unterlassungsexekution; Inhalt der Wertung `Antrag44.gefahr`.
* § 43, OGH **RS0001590** (`ECLI:AT:OGH0002:1962:RS0001590`, 3Ob147/62; 3Ob73/71; 3Ob117/73; 3Ob19/74; 3Ob68/83; 3Ob121/83; 3Ob114/86; 3Ob1004/87; 3Ob107/88; 3Ob175/88; 3Ob184/88; 3Ob1004/92; 3Ob106/97b; 3Ob243/98a; 3Ob207/99h; 3Ob149/00h; 3Ob35/06b; 3Ob212/08k; 3Ob73/13a; 2013-06-19): »Die Aufschiebung der Exekution ist grundsätzlich bei jeder Exekutionsart und in jedem Stadium der Exekution möglich, solange diese nicht beendet ist, also auch nach Bewilligung der Exekution. Die Aufschiebung einer noch nicht vollzogenen Exekution ist allerdings der Aufschiebung einer Exekution unter Aufhebung der vollzogenen Exekutionsakte nach § 43 Abs 2 EO gleichzuhalten, sie kann daher nur bei Leistung der Sicherheit für die volle Befriedigung des vollstreckbaren Anspruches bewilligt werden.« Einordnung: Gerechnet in `ohneVollzugNach43` (siehe Spannungen).
* § 43, OGH **RS0126065** (`ECLI:AT:OGH0002:2010:RS0126065`, 3Ob63/10a; 2010-06-30): »Nach Stellung eines Aufhebungsantrags hat sich das Exekutionsgericht bis zur Entscheidung darüber aller nicht mehr rückgängig zu machenden Exekutionsakte zu enthalten.« Einordnung: Enthaltung nach einem Aufhebungsantrag; nicht modelliert.
* § 43, OGH **RS0001561** (`ECLI:AT:OGH0002:1983:RS0001561`, 3Ob104/83; 3Ob131/87 (3Ob132/87, 3Ob133/87); 3Ob13/09x; 2009-04-22): »Die Gefahr eines unersetzlichen oder schwer zu ersetzenden Vermögensnachteiles ist bei der Zwangsversteigerung wegen des Verlustes der Liegenschaft und wegen Verschleuderungsgefahr offenkundig. Betrifft der Aufschiebungsgrund jedoch nur einen Teil des Anspruches (hier: Wiederaufnahmsklage hinsichtlich eines kleineren Anspruchsteiles), so kann die gemäß § 42 Abs 3 allein zulässige) Teilaufschiebung nicht bewilligt werden, weil der durch die Zwangsversteigerung drohende Vermögensnachteil durch eine Aufschiebung hinsichtlich des Teiles des betriebenen Anspruches nicht hintangehalten werden könnte.« Einordnung: Offenkundige Gefahr bei der Zwangsversteigerung und Teilaufschiebung nach § 43 Abs 3 (dort Abs 3 einer früheren Gliederung); Gefahr als Wertung, die Unwirksamkeit der Teilaufschiebung nicht modelliert.
* § 43, OGH **RS0001855** (`ECLI:AT:OGH0002:1988:RS0001855`, 3Ob107/88; 3Ob175/88; 3Ob22/05i; 3Ob41/05h; 3Ob203/05g; 2006-03-29): »Will der Verpflichtete durch Aufschiebung der Exekution zur Erwirkung von Unterlassungen die Verhängung weiterer Beugestrafen verhindern, so muss er behaupten und nachweisen, dass die Befolgung des Unterlassungsgebotes für ihn mit einem schwer zu ersetzenden Nachteil verbunden wäre.« Einordnung: Nachteil bei der Unterlassungsexekution; Inhalt der Wertung `Antrag44.gefahr`.
* § 43, OGH **RS0120507** (`ECLI:AT:OGH0002:2006:RS0120507`, 3Ob278/05m; 2006-01-25): »In der Zwangsverwaltung bewirkt die nach Bestellung des Zwangsverwalters wirksam gewordene Aufschiebung, wenn nicht auch die Aufhebung der Bestellung nach § 43 Abs 2 EO bewilligt wird, nicht, dass sich der Zwangsverwalter ab nun der Verwaltung zu enthalten hätte und die Verwaltung wieder an den Verpflichteten zurück fiele. Die Aufschiebung hat nur die Wirkung, dass der Verwaltungserlös nicht zu verteilen und auszufolgen ist, ansonsten muss der Zwangsverwalter seine Tätigkeit fortsetzen. Diese eingeschränkte Wirkung der Aufschiebung tritt aber nur dann ein, wenn der Zwangsverwalter bereits wirksam bestellt wurde. Diese Bestellung erfolgt nicht bereits mit der Exekutionsbewilligung, sondern erst mit der Übergabe der Liegenschaft an den Verwalter. Bis dahin übt der Verpflichtete die Verwaltung der Liegenschaft auch dann aus, wenn ihm die in § 99 Abs 1 EO vorgesehene Verständigung, sich jeder Verfügung zu enthalten, bereits zugestellt wurde. Eine nach der Bestellung, aber vor der Einführung des Zwangsverwalters (§ 109 Abs 1 EO) bewilligte Aufschiebung der Exekution gemäß § 42 Abs 1 Z 5 EO hindert die Einführung des Zwangsverwalters und die Übergabe der Liegenschaft an ihn.« Einordnung: Wirkung in der Zwangsverwaltung; nicht modelliert.
* § 43, OGH **RS0001610** (`ECLI:AT:OGH0002:1989:RS0001610`, 3Ob184/88; 3Ob275/97f; 3Ob207/99h; 3Ob144/04d; 2004-11-24): »Steht für gepfändete Gegenstände weder ein Schätz- noch ein Bleistiftwert fest, so sind sie, wenn bis zum Versteigerungstermin noch ausreichend Zeit zur Verfügung steht, zwecks Bemessung der bei der Aufschiebung der Exekution aufzuerlegenden Sicherheit zu schätzen. Dem steht § 275 Abs 2 Satz 2 EO nicht entgegen. Den Aufschiebungswerber trifft die Beweislast und die Pflicht, die Kosten der Schätzung vorzuschießen.« Einordnung: Schätzung zur Bemessung der Sicherheit; nicht modelliert.
* § 43, OGH **RS0001586** (`ECLI:AT:OGH0002:1946:RS0001586`, 1Ob248/46; 3Ob184/88; 3Ob84/89; 3Ob1004/92; 3Ob180/00t; 2001-01-29): »Der Zweck der Sicherheitsleistung besteht darin, dem Gläubiger für den Fall, als die angestrebte Einstellung abgewiesen wird, die Befriedigung zu gewährleisten. Für die Höhe der Sicherheit wird die mutmaßliche Höhe des dem betreibenden Gläubiger drohenden Schadens maßgebend sein.« Einordnung: Höhe der Sicherheit; nicht modelliert (Eingabe).
* § 44, OGH **RS0116779**: siehe § 42 (derselbe Rechtssatz).
* § 44, OGH **RS0107697**: siehe § 43 (derselbe Rechtssatz).
* § 44, OGH **RS0002277** (`ECLI:AT:OGH0002:1980:RS0002277`, 6Ob718/80; 3Ob51/81; 4Ob325/83 (4Ob326/83); 2Ob596/86; 7Ob592/87; 4Ob511/96; 3Ob179/97p; 3Ob4/97b; 5Ob81/98t; 7Ob164/01w; 4Ob172/03b; 9Ob22/06k; 3Ob156/06x; 8Ob95/25s; 3Ob51/26k; 2026-04-29): »Sicherheit kann auch in Form der Vorlage einer Bankgarantie geleistet werden.« Einordnung: Gerechnet in `formNach44` (siehe Spannungen).
* § 44, OGH **RS0103123** (`ECLI:AT:OGH0002:1996:RS0103123`, 3Ob2142/96p; 10ObS74/13z; 3Ob92/25p; 2025-06-24): »Der notwendige Unterhalt einer betreibenden Partei ist nur dann sichergestellt, wenn sie über Einkünfte in der Höhe des Ausgleichszulagenrichtsatzes verfügt.« Einordnung: Gerechnet in `unterhaltSichergestellt44` als notwendige Bedingung: unter dem Richtsatz nicht sichergestellt, ab dem Richtsatz `offen` (`unterhaltSichergestellt44_grenze`).
* § 44, OGH **RS0001703** (`ECLI:AT:OGH0002:1978:RS0001703`, 3Ob64/78; 3Ob145/79; 3Ob121/83; 3Ob2142/96p; 3Ob209/02k; 3Ob92/25p; 2025-06-24): »Voraussetzung für eine Exekutionsaufschiebung bei einer Exekutionsbewilligung zur Hereinbringung des laufenden Unterhaltes ist auch, daß der Unterhalt der betreibenden Partei anderweitig sichergestellt ist. Dies ist vom Aufschiebungswerber zu behaupten und zu bescheinigen.« Einordnung: Gerechnet in `bewilligungNach44` (laufender Unterhalt).
* § 44, OGH **RS0001391** (`ECLI:AT:OGH0002:1974:RS0001391`, 3Ob77/74; 3Ob131/80; 3Ob16/84; 3Ob85/84; 3Ob71/90; 5Ob140/10i; 3Ob207/11d; 6Ob5/13y; 2Ob178/13k; 4Ob166/14m; 2Ob75/17v; 2Ob124/21f; 3Ob170/22d; 2022-11-17): »Unbedenkliche Urkunden sind nicht solche, die frei von besonderen, ihre Glaubwürdigkeit beeinträchtigenden Mängeln sind (§ 27 GBG), es muss sich vielmehr um Schriftstücke handeln, denen eine besondere Glaubwürdigkeit zukommt, wie etwa Postaufgabescheine, gerichtliche Entscheidungen usw.« Einordnung: Was unbedenkliche Urkunden sind; Inhalt der Wertung in `z1_44`.
* § 44, OGH **RS0001395** (`ECLI:AT:OGH0002:1984:RS0001395`, 3Ob16/84; 5Ob140/10i; 2Ob124/21f; 2021-10-21): »Sollen private Urkunden als unbedenklich angesehen werden, wird in der Regel erforderlich sein, daß sie nicht nur frei von ihre Glaubwürdigkeit beeinträchtigenden Mängeln, wie etwa Radierungen, Ausbesserungen und dergleichen sind, sondern daß auch Zweifel darüber, daß die auf der Urkunde bekundeten Erklärungen von der betreibenden Partei (oder ihrem Vertreter) stammen und von ihr gefertigt sind, nicht bestehen.« Einordnung: Ebenso, private Urkunden; Wertung in `z1_44`.
* § 44, OGH **RS0013457**: siehe § 42 (derselbe Rechtssatz).
* § 44, OGH **RS0001457**: siehe § 42 (derselbe Rechtssatz).
* § 44, OGH **RS0001619** (`ECLI:AT:OGH0002:1960:RS0001619`, 3Ob345/60; 3Ob14/64; 3Ob137/65; 3Ob144/65; 3Ob158/65; 3Ob126/67; 3Ob101/68; 3Ob96/71; 3Ob72/72; 3Ob193/73; 3Ob198/74; 3Ob87/75; 3Ob53/76; 3Ob4/77; 3Ob31/77; 3Ob85/77; 3Ob76/78; 3Ob97/78; 3Ob1/82; 3Ob125/82; 3Ob142/82; 3Ob117/82; 3Ob34/83; 3Ob121/83; 3Ob114/86; 3Ob122/86 (3Ob123/86); 3Ob115/87; 3Ob131/87 (3Ob132/87, 3Ob133/87); 3Ob57/89 (3Ob58/89); 3Ob106/97b; 3Ob180/98m; 3Ob146/98m; 3Ob237/04f; 3Ob22/05i; 3Ob41/05h; 3Ob203/05g; 3Ob49/06m; 3Ob152/06h; 3Ob268/08w; 3Ob29/09z; 3Ob139/10b; 3Ob35/12m; 3Ob84/12t; 3Ob168/19f; 2019-10-23): »Der Aufschiebungswerber muss, abgesehen vom Falle der Offenkundigkeit, konkret einen Vermögensnachteil im Sinne dieser Gesetzesstelle behaupten und bescheinigen.« Einordnung: Bescheinigung des Nachteils; Wertung `Antrag44.gefahr`.
* § 45, OGH **RS0001630** (`ECLI:AT:OGH0002:1973:RS0001630`, 3Ob199/73; 3Ob234/24v; 2025-01-22): »Die Zuständigkeitsbestimmung des § 45 Abs 2 EO gilt für jede Art der Exekutionseinstellung gem § 39 (bzw § 40) EO, also auch für eine amtswegige Einstellung des Exekutionsverfahrens. Ein vom unzuständigen (hier: Prozeß) Gericht bewirkter Beschluß ist zufolge § 51 EO, § 477 Z 3 ZPO nichtig.« Einordnung: Gerechnet in `gerichtNach45` (siehe Spannungen); die amtswegige Einstellung nicht modelliert.
* § 45, OGH **RS0117816** (`ECLI:AT:OGH0002:2003:RS0117816`, 3Ob264/02y; 3Ob170/22d; 2022-11-17): »Wird ein Antrag auf Einstellung der Exekution gestellt, so sind vor der Entscheidung darüber die Parteien dann zu vernehmen, wenn der Antrag nicht vom betreibenden Gläubiger selbst gestellt wird (§45 Abs3 EO). Wurde die Vernehmung der betreibenden Partei unterlassen, so begründet dies eine von Amts wegen wahrzunehmende Nichtigkeit im Sinn des §477 Abs 1 Z 4 ZPO iVm §78 EO.« Einordnung: Gerechnet in `nichtigOhneEinvernehmung45`.
* § 45, OGH **RS0001328** (`ECLI:AT:OGH0002:1978:RS0001328`, 3Ob34/78; 3Ob119/93; 2Ob179/12f; 2013-10-23): »Auch gegen eine nach § 7 VVG 1950 geführte politische Exekution kann Widerspruch mittels Klage bei Gericht erhoben werden. Für die Entscheidung über den Antrag auf Aufschiebung einer solchen politischen Exekution bis zur rechtskräftigen Entscheidung über die Widerspruchsklage fehlt es jedoch an einer gerichtlichen Zuständigkeit.« Einordnung: Politische Exekution, keine gerichtliche Zuständigkeit; nicht modelliert.
* § 45, OGH **RS0032983** (`ECLI:AT:OGH0002:1994:RS0032983`, 3Ob15/94; 1Ob58/13f; 2013-05-21): »Ist das Exekutionsgericht vom Bewilligungsgericht verschieden, hat der Exekutionsvollzug erst dann begonnen, wenn die Ausfertigungen bei dem vom Bewilligungsgericht als Exekutionsgericht bezeichneten Gericht eingetroffen sind, mag dieses Gericht auch für den Exekutionsvollzug unzuständig gewesen sein.« Einordnung: Beginn des Vollzugs mit dem Einlangen; so rechnet `Vollzug16.begonnen16`, das `gerichtNach45` verwendet.
* § 45, OGH **RS0001220** (`ECLI:AT:OGH0002:1974:RS0001220`, 3Ob152/74; 3Ob121/76; 3Ob134/78; 3Ob12/80; 3Ob57/79; 3Ob10/82; 3Ob119/83; 3Ob105/91; 8Ob8/93; 3Ob33/08m; 2008-04-10): »Im Verfahren zur Feststellung der Zubehöreigenschaft bestimmter Sachen iS des § 252 Abs 1 EO sind grundsätzlich neben den Verpflichteten sowohl die Buchberechtigten als auch die Fahrnispfandgläubiger beizuziehen. Es ist allen gegenüber mit einem gemeinsamen Beschluss zu entscheiden, damit einander widersprechende Entscheidungen (im Fahrnisexekutions- bzw Liegenschaftszwangsversteigerungsverfahren) vermieden werden (Heller-Berger-Stix 1134; JBl 1903,570).« Einordnung: Zubehör im Versteigerungsverfahren; nicht einschlägig, nicht modelliert.
* § 45, LG Eisenstadt **RES0000035** (`ECLI:AT:LG00309:2004:RES0000035`, 13R83/04k; 2004-04-06; Gericht zweiter Instanz, nicht bindend): »§ 40 a JN kann auch für die Abgrenzung zwischen Erkenntnis- und Exekutionsverfahren von Bedeutung sein. Ein im Erkenntnisverfahren anstatt im Exekutionsverfahren gefasster Aufschiebungsbeschluss ist nichtig.« Einordnung: Nichtigkeit eines Aufschiebungsbeschlusses im Erkenntnisverfahren; wie RS0001630 in `gerichtNach45`.
* § 45, OGH **RS0001625** (`ECLI:AT:OGH0002:1954:RS0001625`, 3Ob652/54; 3Ob6/66; 3Ob141/70; 3Ob199/73; 3Ob22/81; 3Ob71/86; 3Ob80/90; 3Ob23/02g; 2002-01-30): »Zur Entscheidung über einen Antrag auf Aufschiebung und Einstellung des bereits beim Exekutionsgericht anhängigen Exekutionsverfahrens ist das Exekutionsgericht und das diesem übergeordnete Rekursgericht zuständig.« Einordnung: Bestätigt den Wortlaut (Exekutionsgericht nach Beginn); `gericht45_sichten`.
* § 45, OGH **RS0114670** (`ECLI:AT:OGH0002:2000:RS0114670`, 3Ob27/99p; 2000-12-20): »Erfolgt die Einstellung von Amts wegen, gilt § 39 Abs 2, erfolgt sie über Antrag, gilt § 45 Abs 3. Unabhängig von diesen Regelungen muss einer Partei immer dann die Gelegenheit zur Stellungnahme gegeben werden, wenn wesentliche Sachverhaltsfeststellungen zu ihren Lasten getroffen werden, und zwar unabhängig davon, ob ein förmliches Beweisverfahren oder Bescheinigungsverfahren abgeführt wird oder ob die Feststellungen auf Grund der bereits bestehenden Aktenlage getroffen werden.« Einordnung: Rechtliches Gehör über § 45 Abs 3 hinaus; nicht modelliert.
* § 45, OGH **RS0113954** (`ECLI:AT:OGH0002:2000:RS0113954`, 6Ob157/00g; 2000-06-28): »Die Aufhebung einer einstweiligen Verfügung wegen des unterbliebenen Erlages einer nachträglich auferlegten Sicherheitsleistung erfordert die vorangegangene Anhörung der gefährdeten Partei.« Einordnung: Einstweilige Verfügung (Analogie); nicht modelliert.
* § 45, OGH **RS0107726** (`ECLI:AT:OGH0002:1997:RS0107726`, 4Ob82/97f; 1997-05-13): »Die Beschlußfassung über die Aufhebung einstweiliger Verfügungen mangels Rechtfertigungsklage bedarf daher keiner vorangehenden mündlichen Verhandlung. Allerdings schließt die Bestimmung des § 45 Abs 3 EO eine einseitige Behandlung eines vom Gegner der gefährdeten Partei gestellten Aufhebungsantrages aus. Wurde die gefährdete Partei vor Beschlußfassung nicht gehört, ihr somit die Möglichkeit, vor Gericht zu verhandeln, entzogen so ist der Nichtigkeitsgrund des § 477 Abs 1 Z 4 ZPO verwirklicht.« Einordnung: Einstweilige Verfügung, § 45 Abs 3 analog; nicht modelliert.

## Spannungen

### Offenbar aussichtslose Klage
**Art:** Einschränkung

**Wortlaut:** § 44 Abs 1 EO: „Die Bewilligung der Exekutionsaufschiebung hat zu unterbleiben, wenn die Exekution begonnen oder fortgeführt werden kann, ohne dass dies für denjenigen, der die Aufschiebung verlangt, mit der Gefahr eines unersetzlichen oder schwer zu ersetzenden Vermögensnachteils verbunden wäre.“ (`NOR40237071`)

**Rechtsprechung:** OGH RS0001979, zuletzt 3Ob44/26f, 2026-04-29: »Bei der Entscheidung über einen Aufschiebungsantrag kommt es nicht darauf an, ob die Klage "aussichtsreich" ist, sondern darauf, ob sie als "offenbar aussichtslos" angesehen werden muss.« Ebenso OGH RS0001522: »Die Aufschiebung ist unzulässig, wenn nach den eigenen Ausführungen in der Klage ihr Erfolg zweifelhaft ist.«

**Modell:** Der Wortlaut nennt die Aussichten nur in § 44 Abs 3 (für Z 2a nicht zu prüfen). `bewilligungNach44` rechnet beide Sichten: nach dem Wortlaut keine Prüfung, nach der Rechtsprechung Ausschluss bei offenbarer Aussichtslosigkeit, außer bei Z 2a. `bewilligung44_sichten` zeigt den Unterschied und die Ausnahme.

### Laufender Unterhalt nur bei anderweitiger Sicherstellung
**Art:** Einschränkung

**Wortlaut:** § 42 Abs 1 Satz 1 EO: „Die Aufschiebung (Hemmung) der Exekution kann auf Antrag angeordnet werden:“ (`NOR40233554`)

**Rechtsprechung:** OGH RS0001613, zuletzt 3Ob92/25p, 2025-06-24: »Die Aufschiebung der Exekution zur Hereinbringung von laufenden Unterhaltsbeträgen ist nur dann zulässig, wenn bescheinigt ist, daß der Unterhalt anderweitig sichergestellt ist.«

**Modell:** `bewilligungNach44` macht die Sicherstellung nach der Rechtsprechung zur notwendigen Bedingung; der Wortlaut kennt sie nicht. Nach OGH RS0103123 ist der Unterhalt unter dem Ausgleichszulagenrichtsatz nicht sichergestellt; ab dem Richtsatz bleibt es `offen` (`unterhaltSichergestellt44`, notwendige Bedingung). `bewilligung44_sichten`, `unterhaltSichergestellt44_grenze`.

### Noch nicht vollzogene Exekution nur gegen Sicherheit
**Art:** Analogie

**Wortlaut:** § 43 Abs 2 EO: „Die Aufhebung bereits vollzogener Exekutionsakte kann das Gericht bei Aufschiebung der Exekution nur dann anordnen, wenn die Aufrechterhaltung dieser Akte demjenigen, der die Aufschiebung verlangt, einen schwer zu ersetzenden Nachteil verursachen würde und er überdies für die volle Befriedigung des zu vollstreckenden Anspruches Sicherheit leistet.“ (`NOR40237070`)

**Rechtsprechung:** OGH RS0001590, zuletzt 3Ob73/13a, 2013-06-19: »Die Aufschiebung einer noch nicht vollzogenen Exekution ist allerdings der Aufschiebung einer Exekution unter Aufhebung der vollzogenen Exekutionsakte nach § 43 Abs 2 EO gleichzuhalten, sie kann daher nur bei Leistung der Sicherheit für die volle Befriedigung des vollstreckbaren Anspruches bewilligt werden.«

**Modell:** `ohneVollzugNach43` rechnet beide Sichten: Abs 2 betrifft nach dem Wortlaut nur vollzogene Akte (‚nicht geregelt‘), nach dem Rechtssatz gilt er entsprechend für die noch nicht vollzogene Exekution (Analogie, notwendige Bedingung). `ohneVollzug43_sichten`.

### Bankgarantie als Sicherheit
**Art:** Ergänzung

**Wortlaut:** § 44 Abs 2 Satz 1 EO: „Die Aufschiebung der Exekution ist von einer entsprechenden Sicherheitsleistung des Antragstellers abhängig zu machen:“ (`NOR40237071`)

**Rechtsprechung:** OGH RS0002277, zuletzt 3Ob51/26k, 2026-04-29: »Sicherheit kann auch in Form der Vorlage einer Bankgarantie geleistet werden.« OGH RS0107697: »Auch eine befristete Bankgarantie ist als Sicherheitsleistung geeignet, wenn sie weder zusätzliche Bedingungen noch Effektivklauseln enthält.«

**Modell:** Die Arten der Sicherheit rechnet nach beiden Sichten § 56 ZPO (`ZPO.Sicherheitsleistung56.zulaessig56`, über § 78 EO); er kennt keine Bankgarantie. `formNach44` gibt ihr nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung `besteht` ohne Bedingungen und Effektivklauseln. `form44_sichten`.

### Antrag beim unzuständigen Gericht
**Art:** Ergänzung

**Wortlaut:** § 45 Abs 2 EO: „Sofern nicht für einzelne Fälle etwas anderes angeordnet ist, sind Anträge auf Einstellung, Einschränkung oder Aufschiebung der Exekution, sowie Anträge auf Wiederaufnahme einer aufgeschobenen Exekution bei dem Gericht, bei dem die Bewilligung der Exekution in erster Instanz beantragt wurde, oder beim Exekutionsgericht anzubringen, je nachdem der Antrag vor oder nach Beginn des Exekutionsvollzugs gestellt wird.“ (`NOR40233557`)

**Rechtsprechung:** OGH RS0001630, zuletzt 3Ob234/24v, 2025-01-22: »Ein vom unzuständigen (hier: Prozeß) Gericht bewirkter Beschluß ist zufolge § 51 EO, § 477 Z 3 ZPO nichtig.«

**Modell:** `gerichtNach45` rechnet beide Sichten: ein anderes Gericht nennt der Wortlaut nicht (‚nicht geregelt‘), nach dem Rechtssatz ist sein Beschluss nichtig (`ausgeschlossen`). `gericht45_sichten`.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚kann … angeordnet werden‘ (§ 42 Abs 1 und 2):** Befugnis (`besteht`); ohne Grund oder ohne Antrag sagt § 42 nichts (‚nicht geregelt‘, kein Umkehrschluss, `befugnis42`).
* **Zur Zeit des Ansuchens (§ 43 Abs 1):** Ein am Tag des Ansuchens vollzogener Akt: ob er ‚bereits‘ in Vollzug gesetzt war, hängt von der Stunde ab: `offen` (`bestehenBleiben43`).
* **14 Tage (§ 44 Abs 2 Z 2):** Klage und Erlag sind Handlungen gegenüber dem Gericht; ein Ende an einem freien Tag rückt nach § 126 Abs 2 ZPO über § 78 EO (`Fristart78`, `z2_44_feiertag`), ebenso bei der Frist zum Erlag nach Z 3 Satz 2 (`wiederaufnahmeOhneSicherheit44_feiertag`).
* **Wiederaufnahme (§ 44 Abs 5):** ‚nur auf Antrag‘ ist notwendige Bedingung; § 44 Abs 2 Z 3 Satz 2 ist eine andere Anordnung, die das Modell als Tatsache eingibt (`wiederaufnahme44_beispiele`).
* **Einvernehmung (§ 45 Abs 3):** ‚sofern nicht‘ nimmt die Fälle aus; dort ‚nicht geregelt‘, nicht ausgeschlossen (`einvernehmung45`).

## Befunde

* **Abgleich mit `Bewilligung7` (`abs3_42_wie_7`):** Für alle Gerichte, die nicht Exekutionsgericht sind, verlangen § 7 Abs 5 und § 42 Abs 3 Satz 2 gleich die Weiterleitung eines verbundenen Aufschiebungsantrags, wenn das Gericht nur für die Aufhebung zuständig ist; die Verbindung erlauben beide.
* **Verweis auf § 39 (`z3_42_auswahl`):** Von den elf Gründen des § 39 Abs 1 tragen genau Z 2, 3, 4, 6, 8 und 10 eine Aufschiebung.
* **Ohne Gefahr nie (`bewilligung44_ohne_gefahr`):** Für alle Anträge ist die Aufschiebung ohne Gefahr eines Vermögensnachteils nach beiden Sichten ausgeschlossen.
* **14 Tage am Feiertag (`z2_44_feiertag`):** Vollzug am 24. 11. 2026, Ende am Feiertag 8. 12. 2026: Die Frist rückt auf den 9. 12.; Klage am 8. und 9. 12. nicht später, am 10. 12. später.
* **Abgleich mit § 56 ZPO (`form44_sichten`):** Für alle Arten und Lagen rechnet die Sicherheit nach § 44 wie `ZPO.Sicherheitsleistung56.zulaessig56`; nur die Bankgarantie weicht ab.
* **Gericht nach dem Beginn des Vollzugs (`gericht45_sichten`):** Ersuchen am 3. 12. 2026 beim Vollzugsgericht eingelangt: am 2. 12. ist das Bewilligungsgericht zuständig, am 3. 12. das Exekutionsgericht.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Befugnis oder Pflicht = `besteht`; ‚hat zu unterbleiben‘, ‚nur dann‘, ‚nur auf Antrag‘ und ‚nicht zu prüfen‘ = `ausgeschlossen`, wo die Voraussetzung fehlt oder die Prüfung verneint ist; der Text schweigt = ‚nicht geregelt‘.
* Antrag, Klage, Vollzug, Erlag, Anordnungen, Zuständigkeit und Tage sind Tatsachen (Eingaben); Gefahr, Gefährdung, Aussichtslosigkeit, Unbedenklichkeit der Urkunden, Bescheinigung und offenkundige Unberechtigung sind Wertungen. Ob jemand naher Angehöriger nach § 32 IO ist, ist Eingabe (§ 32 IO ist nicht modelliert). Der Ausgleichszulagenrichtsatz ist Eingabe. Beträge in Cent, Tage als `KalenderTag`.

## Mutationstest

`tools/mutiere.py` mit `-j 1` (ohne die Muster `musterAntrag44` und `musterLage44`): 103 Mutanten, 87 gültig, 80 getötet, 7 überlebt, 16 ungültig. Alle 7 Überlebenden sind gleichwertig: vertauschte Argumente des Kleene-‚und‘ oder ‚oder‘ (`aufhebung43`, `z1_44`, `sicherheitPflicht44`) und von `Zustaendigkeit5b.beide5b` (`bewilligung44`, `form44`; symmetrisch); `ohneVollzug43` mit verneintem ‚vollzogen‘ in der Wortlautsicht (die es nicht liest); `wiederaufnahmeOhneSicherheit44` mit ‚<‘ statt ‚≤‘ zwischen Erlag und Tag (bei Gleichheit rechnen beide Zweige denselben Tag).

Handmutanten für `verbindung42`, `pruefungErfolgsaussicht44` und `formNach44`, die keinen gültigen Werkzeug-Mutanten haben (Kopien unter `~/scratch/eo/tmp-Aufschiebung42/hm/`): 7, alle getötet (Verbindung ‚nicht geregelt‘, Prüfung bei Z 2a nicht verneint oder für alle verneint, § 56 ZPO übergangen, Bankgarantie nach dem Wortlaut zulässig oder nach der Rechtsprechung nicht oder ausgeschlossen; `abs3_42_wie_7`, `bewilligung44_sichten`, `form44_sichten`).

Nachlauf nach dem Review (`-j 1 --def unterhaltSichergestellt44`, notwendige Bedingung nach OGH RS0103123): 4 Mutanten, 4 gültig, 4 getötet, 0 überlebt, 0 ungültig (`unterhaltSichergestellt44_grenze`).

## Nicht modelliert

Nicht abgebildet sind die Höhe der Sicherheit (OGH RS0001586), der Abruf einer Bankgarantie, die Wirkung der Aufschiebung in einzelnen Exekutionsarten (Zwangsverwaltung, Ersatzvornahme), die besonderen Vorschriften selbst (§ 45 Abs 1; Eingabe) und die Rechtsmittel.

Alle Stellen der §§ 42 bis 45 sind in Definitionen oder Sätzen zugeordnet; es gibt keine `@nicht-modelliert`-Stelle.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 42, 43, 44, 45 EO, OGH RS0001979, RS0001613, RS0001590, RS0002277, RS0001630 | `abs3_42_wie_7`, `z3_42_auswahl`, `bewilligung44_ohne_gefahr`, `z2_44_feiertag`, `form44_sichten`, `gericht45_sichten`

namespace AustrianLawLean.EO.Aufschiebung42

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (ausschlussWenn folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Einstellung39 (Grund39)
open AustrianLawLean.ZPO.Sicherheitsleistung56 (Art56 Lage56)

/-! ## Aufschiebungsgründe (§ 42 Abs 1) -/

/-- **§ 42 Abs 1 Z 3 (Verweis auf § 39 Abs 1):** Ist der Einstellungsgrund einer der Z 2 bis 4, 6, 8 und 10 des § 39 Abs 1 (`Einstellung39.Grund39`)?
    * @key p42/abs1/z3 -/
def z3Grund42 : Grund39 → Bool
  | .z2 | .z3 | .z4 | .z6 | .z8 | .z10 => true
  | _ => false

/-- Der Anlass, auf den der Aufschiebungsantrag gestützt wird (§ 42 Abs 1); Tatsachen außer den eigens genannten Wertungen. -/
inductive Fall42 where
  /-- Z 1: Klage auf Ungültig- oder Unwirksamerklärung oder Aufhebung des Titels erhoben. -/
  | titelklage
  /-- Z 2: Wiederaufnahme oder Wiedereinsetzung begehrt oder Aufhebung eines Schiedsspruchs im Klageweg beantragt. -/
  | wiederaufnahme
  /-- Z 2a: außerordentliche Revision gegen das zugrunde liegende Berufungsurteil erhoben. -/
  | ausserordentlicheRevision
  /-- Z 3: Einstellung nach § 39 Abs 1 aus dem Grund `g` beantragt. -/
  | einstellung39 (g : Grund39)
  /-- Z 3: Einstellung nach § 40 beantragt. -/
  | einstellung40
  /-- Z 4: Anspruch Zug um Zug; ob der Gläubiger die Gegenleistung bewirkt hat oder sie zu bewirken oder sicherzustellen bereit ist. -/
  | zugUmZug (bewirkt bereit : Bool)
  /-- Z 5: Einwendungen nach §§ 35 oder 36, Klage nach § 37 oder § 39 Abs 1 Z 5, Einwendungen bei der Titelbehörde. -/
  | einwendungen
  /-- Z 6: Einberufung der Verlassenschaftsgläubiger bewilligt. -/
  | verlassenschaft
  /-- Z 7: Exekutionsbewilligung mit Rekurs angefochten. -/
  | rekurs
  /-- Z 8: Vollzugsbeschwerde; ob die Einvernehmung unverzüglich stattfinden kann (Wertung). -/
  | beschwerde (einvernehmungUnverzueglich : Wertung)
  /-- Z 9: Aufhebung oder Abänderung der rechtskräftigen Vollstreckbarerklärung beantragt. -/
  | vollstreckbarerklaerung
  /-- Z 10: Widerspruch gegen die Anpassung des Titels erhoben. -/
  | anpassung
  /-- Ein anderer Anlass. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 42 Abs 1 Z 1 bis 10:** Liegt ein Aufschiebungsgrund vor? Z 3 nur für die dort genannten Ziffern des § 39 Abs 1 (`z3Grund42`) und für § 40; Z 4, wenn der Gläubiger die Gegenleistung weder bewirkt hat noch bereit ist; Z 8, wenn die Einvernehmung nicht unverzüglich stattfinden kann. Ein anderer Anlass: `nein`.
    * @key p42/abs1/z1
    * @key p42/abs1/z2
    * @key p42/abs1/z2a
    * @key p42/abs1/z3
    * @key p42/abs1/z4
    * @key p42/abs1/z5
    * @key p42/abs1/z6
    * @key p42/abs1/z7
    * @key p42/abs1/z8
    * @key p42/abs1/z9
    * @key p42/abs1/z10 -/
def grund42 : Fall42 → Wertung
  | .einstellung39 g => Wertung.ofBool (z3Grund42 g)
  | .zugUmZug b r => Wertung.ofBool (!b && !r)
  | .beschwerde u => Wertung.nicht u
  | .anderer => .nein
  | _ => .ja

/-- **§ 42 Abs 1 Satz 1:** Kann die Aufschiebung angeordnet werden? ‚kann auf Antrag angeordnet werden‘: auf Antrag bei einem Grund des Abs 1 Befugnis (`besteht`); sonst sagt Abs 1 nichts (‚nicht geregelt‘).
    * @key p42/abs1/satz1 -/
def befugnis42 (antrag : Bool) (f : Fall42) : Ausgang :=
  if antrag then folgeWenn (grund42 f) else .nichtGeregelt

/-! ## Aufschiebung bei Aufhebung der Bestätigung (§ 42 Abs 2 und 3) -/

/-- Wer die Aufschiebung nach § 42 Abs 2 begehrt. -/
inductive Begehrender42 where
  /-- Die Stelle, der die Aufhebung der Bestätigung obliegt. -/
  | aufhebungsstelle
  /-- Ein Beteiligter. -/
  | beteiligter
  /-- Jemand anderer. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 42 Abs 2:** Kann die Aufschiebung in den Fällen des § 7 Abs 3 und 4 (Aufhebung der Bestätigung der Vollstreckbarkeit, Tatsache) auf Begehren der Aufhebungsstelle oder auf Antrag eines Beteiligten angeordnet werden? Dann Befugnis; sonst ‚nicht geregelt‘.
    * @key p42/abs2 -/
def abs2_42 (fall7Abs3oder4 : Bool) (a : Begehrender42) : Ausgang :=
  if fall7Abs3oder4 && a != .anderer then .besteht else .nichtGeregelt

/-- Einer der beiden Anträge des § 42 Abs 3. -/
inductive Antrag42 where
  /-- Antrag auf Aufhebung der Bestätigung der Vollstreckbarkeit. -/
  | aufhebung
  /-- Antrag auf Aufschiebung der Exekution. -/
  | aufschiebung
  deriving DecidableEq, Repr

/-- **§ 42 Abs 3 Satz 1:** Können die Anträge auf Aufhebung der Bestätigung und auf Aufschiebung verbunden werden? Ja (`besteht`).
    * @key p42/abs3/satz1 -/
def verbindung42 : Ausgang := .besteht

/-- **§ 42 Abs 3 Satz 2:** Hat das Gericht, bei dem beide Anträge eingebracht wurden, den Antrag `a` weiterzuleiten? Ist es nur für den anderen Antrag zuständig (Tatsachen): `besteht`; sonst ‚nicht geregelt‘.
    * @key p42/abs3/satz2 -/
def weiterleitung42 (zustaendigAufhebung zustaendigAufschiebung : Bool) : Antrag42 → Ausgang
  | .aufhebung => if zustaendigAufschiebung && !zustaendigAufhebung then .besteht else .nichtGeregelt
  | .aufschiebung => if zustaendigAufhebung && !zustaendigAufschiebung then .besteht else .nichtGeregelt

/-! ## Wirkung der Aufschiebung (§ 43) -/

/-- **§ 43 Abs 1:** Bleibt ein Exekutionsakt, der am Tag `vollzug` in Vollzug gesetzt wurde, bei einem Aufschiebungsansuchen am Tag `ansuchen` einstweilen bestehen? Ordnet das Gericht etwas anderes an (Tatsache), sagt Abs 1 nichts. Vor dem Tag des Ansuchens vollzogen: `besteht`; am selben Tag `offen` (ob ‚zur Zeit des Ansuchens bereits‘ in Vollzug gesetzt, hängt von der Stunde ab); danach ‚nicht geregelt‘.
    * @key p43/abs1 -/
def bestehenBleiben43 (andereAnordnung : Bool) (vollzug ansuchen : KalenderTag) : Ausgang :=
  if andereAnordnung then .nichtGeregelt
  else if vollzug.val.toTag < ansuchen.val.toTag then .besteht
  else if vollzug.val.toTag = ansuchen.val.toTag then .offen
  else .nichtGeregelt

/-- **§ 43 Abs 2:** Kann das Gericht bei der Aufschiebung die Aufhebung bereits vollzogener Akte anordnen? ‚nur dann‘, wenn die Aufrechterhaltung einen schwer zu ersetzenden Nachteil verursachen würde und der Antragsteller für die volle Befriedigung Sicherheit leistet: notwendige Bedingung (fehlt eine, `ausgeschlossen`); sind beide erfüllt, folgt aus Abs 2 allein nichts (‚nicht geregelt‘).
    * @key p43/abs2 -/
def aufhebung43 (nachteil sicherheitFuerVolleBefriedigung : Wertung) : Ausgang :=
  notwendigeBedingung (Wertung.und nachteil sicherheitFuerVolleBefriedigung)

/-- **OGH RS0001590 zu § 43 Abs 2 (je Sicht):** Darf eine noch nicht vollzogene Exekution aufgeschoben werden? Der **Wortlaut** des Abs 2 betrifft nur vollzogene Akte (‚nicht geregelt‘). Nach der **Rechtsprechung** ist die Aufschiebung einer noch nicht vollzogenen Exekution der Aufhebung nach Abs 2 ‚gleichzuhalten‘: nur bei Sicherheit für die volle Befriedigung (notwendige Bedingung). Schon vollzogen: nach beiden Sichten ‚nicht geregelt‘ (es gilt Abs 1 und 2). -/
def ohneVollzugNach43 (s : Sicht5b) (vollzogen : Bool) (sicherheitFuerVolleBefriedigung : Wertung) : Ausgang :=
  match s with
  | .wortlaut => .nichtGeregelt
  | .rechtsprechung => if vollzogen then .nichtGeregelt else notwendigeBedingung sicherheitFuerVolleBefriedigung

/-- **OGH RS0001590 zu § 43 Abs 2 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`. -/
def ohneVollzug43 (vollzogen : Bool) (sicherheitFuerVolleBefriedigung : Wertung) : Ausgang :=
  beide5b (ohneVollzugNach43 .wortlaut vollzogen sicherheitFuerVolleBefriedigung)
    (ohneVollzugNach43 .rechtsprechung vollzogen sicherheitFuerVolleBefriedigung)

/-- **§ 43 Abs 3 (Gegenstände):** Ist die Exekution auf einen Gegenstand einstweilen fortzuführen, wenn Aufschiebungsgründe nur für einzelne Gegenstände eintreten? ‚nur hinsichtlich der übrigen‘: für einen betroffenen Gegenstand `ausgeschlossen`, für die übrigen `besteht`.
    * @key p43/abs3 -/
def fortfuehrungGegenstand43 (betroffen : Bool) : Ausgang :=
  if betroffen then .ausgeschlossen else .besteht

/-- **§ 43 Abs 3 (Teil des Anspruchs):** Wegen welchen Betrags ist die Exekution fortzuführen, wenn der Aufschiebungsgrund nur einen Teil des Anspruchs (Cent) betrifft? ‚nur wegen des … nicht betroffenen Teils‘: Anspruch minus betroffener Teil. Betroffener Teil größer als der Anspruch: `none`.
    * @key p43/abs3 -/
def fortfuehrungBetrag43 (anspruch betroffen : Nat) : Option Nat :=
  if anspruch < betroffen then none else some (anspruch - betroffen)

/-! ## Bewilligung der Aufschiebung (§ 44) -/

/-- Die Tatsachen und Wertungen eines Aufschiebungsantrags nach § 42 Abs 1 für § 44 Abs 1 und 3 und die Rechtsprechung dazu. -/
structure Antrag44 where
  /-- Der Anlass (§ 42 Abs 1). -/
  fall : Fall42
  /-- Gefahr eines unersetzlichen oder schwer zu ersetzenden Vermögensnachteils für den Antragsteller (Wertung). -/
  gefahr : Wertung
  /-- Die Klage oder das Rechtsmittel ist offenbar aussichtslos (Wertung, OGH RS0001979). -/
  offenbarAussichtslos : Wertung
  /-- Die Exekution dient der Hereinbringung laufenden Unterhalts (Tatsache, OGH RS0001613). -/
  laufenderUnterhalt : Bool
  /-- Der Unterhalt des betreibenden Gläubigers ist anderweitig sichergestellt (Wertung, OGH RS0001703; siehe `unterhaltSichergestellt44`). -/
  unterhaltSichergestellt : Wertung
  deriving DecidableEq, Repr

/-- Ein Ausschlussgrund über einem Ergebnis: `ja` schließt aus; `nein` lässt `x`; `offen` lässt einen Ausschluss stehen und macht alles andere `offen`.
    * Keine Stelle des Gesetzes; Baustein für § 44. -/
def ausschlussUeber44 (ausschluss : Wertung) (x : Ausgang) : Ausgang :=
  match ausschluss with
  | .ja => .ausgeschlossen
  | .nein => x
  | .offen => if x = .ausgeschlossen then .ausgeschlossen else .offen

/-- **§ 44 Abs 3:** Sind die Erfolgsaussichten des Rechtsbehelfs zu prüfen? Bei einem Antrag nach § 42 Abs 1 Z 2a ‚nicht zu prüfen‘ (ausdrückliche Verneinung, `ausgeschlossen`); für die übrigen Fälle sagt Abs 3 nichts.
    * @key p44/abs3 -/
def pruefungErfolgsaussicht44 : Fall42 → Ausgang
  | .ausserordentlicheRevision => .ausgeschlossen
  | _ => .nichtGeregelt

/-- **§ 44 Abs 1 (je Sicht):** Ist die Aufschiebung (auf Antrag, § 42 Abs 1) zu bewilligen? Die Befugnis nach `befugnis42`; sie ‚hat zu unterbleiben‘, wenn die Exekution ohne Gefahr eines unersetzlichen oder schwer zu ersetzenden Vermögensnachteils fortgeführt werden kann (`ausgeschlossen`). Nach der **Rechtsprechung** zusätzlich ausgeschlossen, wenn die Klage offenbar aussichtslos ist (OGH RS0001979, RS0001522), außer im Fall der Z 2a (`pruefungErfolgsaussicht44`), und bei laufendem Unterhalt, wenn er nicht anderweitig sichergestellt ist (OGH RS0001613, RS0001703, notwendige Bedingung).
    * @key p44/abs1 -/
def bewilligungNach44 (s : Sicht5b) (antrag : Bool) (a : Antrag44) : Ausgang :=
  let x := ausschlussUeber44 (Wertung.nicht a.gefahr) (befugnis42 antrag a.fall)
  match s with
  | .wortlaut => x
  | .rechtsprechung =>
    let y := if pruefungErfolgsaussicht44 a.fall = .ausgeschlossen then x else ausschlussUeber44 a.offenbarAussichtslos x
    if a.laufenderUnterhalt then ausschlussUeber44 (Wertung.nicht a.unterhaltSichergestellt) y else y

/-- **§ 44 Abs 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p44/abs1 -/
def bewilligung44 (antrag : Bool) (a : Antrag44) : Ausgang :=
  beide5b (bewilligungNach44 .wortlaut antrag a) (bewilligungNach44 .rechtsprechung antrag a)

/-- **OGH RS0103123:** Ist der notwendige Unterhalt des betreibenden Gläubigers sichergestellt? ‚nur dann‘, wenn seine Einkünfte (`einkuenfte`, Cent je Monat) den Ausgleichszulagenrichtsatz (`ausgleichszulagenrichtsatz`, Eingabe) erreichen. Der Rechtssatz nennt eine notwendige Bedingung: darunter `nein`; ab dem Richtsatz `offen` (der Rechtssatz sagt nicht, dass Einkünfte in dieser Höhe genügen). Der Wert dient als `Antrag44.unterhaltSichergestellt`. -/
def unterhaltSichergestellt44 (einkuenfte ausgleichszulagenrichtsatz : Nat) : Wertung :=
  if einkuenfte < ausgleichszulagenrichtsatz then .nein else .offen

/-- **§ 44 Abs 2 Z 1:** Stützen sich Einwendungen nach §§ 35 oder 36 (Tatsache) auf Tatsachen, die nicht durch unbedenkliche Urkunden dargetan sind (Wertung)?
    * @key p44/abs2/z1 -/
def z1_44 (einwendungen3536 : Bool) (unbedenklicheUrkunden : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool einwendungen3536) (Wertung.nicht unbedenklicheUrkunden)

/-- **§ 44 Abs 2 Z 2 (Ende der 14 Tage):** 14 Tage nach dem Exekutionsvollzug; ein Ende an einem freien Tag rückt nach § 126 Abs 2 ZPO (Verfahrensfrist, `Fristart78.ende78`). Die Tage vom 22. März bis 30. April 2020 zählen nach § 2 1. COVID-19-JuBG
    nicht mit, denn die Frist ist für eine Klage.
    * @key p44/abs2/z2
    * @key 20011087/p2/t1 -/
def klagefristEnde44 (k : Fristkalender) (vollzug : KalenderTag) : Ende :=
  let e := vollzug.val.toTag + 14
  let t := fun guenstig => AustrianLawLean.Grundlagen.HemmungFruehjahr2020.tageMit .zpo126 k false guenstig vollzug.val.toTag e
  Ende.aus (Fristart78.ende78 .verfahren k (e + t false)).frueh (Fristart78.ende78 .verfahren k (e + t true)).spaet

/-- **§ 44 Abs 2 Z 2:** Erhebt ein naher Angehöriger des Verpflichteten (§ 32 IO) oder eine Person in Hausgemeinschaft mit ihm (Tatsache) die Widerspruchsklage nach § 37 ‚später als 14 Tage nach dem Exekutionsvollzuge‘ (`klagefristEnde44`), ohne zu bescheinigen, dass er erst kurz vor oder nach Ablauf davon erfahren konnte und ohne unnötigen Aufschub geklagt hat (Wertung)? Klage vor dem Vollzug: `none`.
    * @key p44/abs2/z2 -/
def z2_44 (k : Fristkalender) (angehoerigOderHausgemeinschaft widerspruchsklage : Bool) (vollzug klage : KalenderTag)
    (bescheinigt : Wertung) : Option Wertung :=
  if klage.val.toTag < vollzug.val.toTag then none
  else some (Wertung.und (Wertung.ofBool (angehoerigOderHausgemeinschaft && widerspruchsklage))
    (Wertung.und (Bewilligung7.fristAbgelaufen7 (klagefristEnde44 k vollzug) klage.val.toTag) (Wertung.nicht bescheinigt)))

/-- **§ 44 Abs 2 Satz 1:** Ist die Aufschiebung von einer Sicherheitsleistung abhängig zu machen? Bei einem der Fälle Z 1 (`z1_44`), Z 2 (`z2_44`) oder Z 3 (Gefährdung der Befriedigung des Gläubigers, Wertung): Pflicht (`besteht`); sonst sagt Abs 2 nichts.
    * @key p44/abs2/satz1
    * @key p44/abs2/z3/satz1 -/
def sicherheitPflicht44 (z1 z2 gefaehrdung : Wertung) : Ausgang :=
  folgeWenn (Wertung.oder z1 (Wertung.oder z2 gefaehrdung))

/-- **§ 44 Abs 2 Z 3 Satz 2:** Kann dem Aufschiebungswerber nachträglich aufgetragen werden, binnen einer Frist Sicherheit zu leisten? Wenn ‚erst nach Bewilligung‘ Umstände eintreten, die die Gefährdung wahrscheinlich machen (Wertung), auf Antrag: Befugnis; ohne Antrag oder bei Umständen schon vor der Bewilligung ‚nicht geregelt‘.
    * @key p44/abs2/z3/satz2 -/
def nachtraeglicheSicherheit44 (antrag umstaendeNachBewilligung : Bool) (gefaehrdungWahrscheinlich : Wertung) : Ausgang :=
  if antrag && umstaendeNachBewilligung then folgeWenn gefaehrdungWahrscheinlich else .nichtGeregelt

/-- **§ 44 Abs 2 Z 3 Satz 2 (Folge, ‚widrigens die Exekution wieder aufgenommen werden würde‘):** Ist die Exekution nach Ablauf der Frist zum Erlag (Ende am Tag `fristEnde`, an einem freien Tag nach § 126 Abs 2 ZPO am nächsten Werktag) am Tag `tag` wieder aufzunehmen? Erlegt an oder vor `tag`: ob rechtzeitig; sonst, ob die Frist abgelaufen ist. Die Wiederaufnahme von Amts wegen rechnet `Vollzug16.fortsetzungOhneSicherheit16` (OGH RS0000606). Tag oder Erlag vor dem Auftrag: `none`.
    * @key p44/abs2/z3/satz2 -/
def wiederaufnahmeOhneSicherheit44 (k : Fristkalender) (auftrag fristEnde : KalenderTag) (erlag : Option KalenderTag) (tag : KalenderTag) :
    Option Ausgang :=
  let ende := Fristart78.ende78 .verfahren k fristEnde.val.toTag
  if tag.val.toTag < auftrag.val.toTag then none
  else match erlag with
    | some e =>
      if e.val.toTag < auftrag.val.toTag then none
      else if e.val.toTag ≤ tag.val.toTag then some (Vollzug16.fortsetzungOhneSicherheit16 (ende.rechtzeitig e.val.toTag))
      else some (Vollzug16.fortsetzungOhneSicherheit16 (ende.rechtzeitig tag.val.toTag))
    | none => some (Vollzug16.fortsetzungOhneSicherheit16 (ende.rechtzeitig tag.val.toTag))

/-- Die Form einer Sicherheit. -/
inductive Sicherheit44 where
  /-- Eine Art des § 56 ZPO (über § 78 EO). -/
  | zpo (a : Art56) (l : Lage56)
  /-- Eine Bankgarantie; ob sie weder zusätzliche Bedingungen noch Effektivklauseln enthält (Wertung). -/
  | bankgarantie (ohneBedingungenUndEffektivklauseln : Wertung)
  deriving DecidableEq, Repr

/-- **§ 44 Abs 2 mit § 56 ZPO (je Sicht):** Ist die Sicherheit in dieser Form zulässig? Die Arten des § 56 ZPO rechnet `ZPO.Sicherheitsleistung56.zulaessig56` (Verweis über § 78 EO, eine Folgerung). Eine Bankgarantie nennt der **Wortlaut** nicht (‚nicht geregelt‘); nach der **Rechtsprechung** ist sie zulässig, wenn sie weder Bedingungen noch Effektivklauseln enthält (OGH RS0002277, RS0107697).
    * @key p44/abs2/satz1 -/
def formNach44 (s : Sicht5b) : Sicherheit44 → Ausgang
  | .zpo a l => ZPO.Sicherheitsleistung56.zulaessig56 a l
  | .bankgarantie w => match s with
    | .wortlaut => .nichtGeregelt
    | .rechtsprechung => folgeWenn w

/-- **§ 44 Abs 2 mit § 56 ZPO (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p44/abs2/satz1 -/
def form44 (f : Sicherheit44) : Ausgang :=
  beide5b (formNach44 .wortlaut f) (formNach44 .rechtsprechung f)

/-- **§ 44 Abs 4:** Hat das Gericht bei Bewilligung anzugeben, für wie lange die Exekution aufgeschoben sein soll? Bei Bewilligung (Tatsache) Pflicht; sonst ‚nicht geregelt‘.
    * @key p44/abs4 -/
def dauerAngeben44 (bewilligt : Bool) : Ausgang :=
  if bewilligt then .besteht else .nichtGeregelt

/-- **§ 44 Abs 5:** Wird ein aufgeschobenes Verfahren wieder aufgenommen? ‚nur auf Antrag‘, ‚sofern nicht für einzelne Fälle etwas anderes angeordnet ist‘ (Tatsache; etwa § 44 Abs 2 Z 3 Satz 2): ohne andere Anordnung ist der Antrag notwendige Bedingung (ohne Antrag `ausgeschlossen`, mit Antrag ‚nicht geregelt‘); mit anderer Anordnung sagt Abs 5 nichts.
    * @key p44/abs5 -/
def wiederaufnahme44 (andereAnordnung antrag : Bool) : Ausgang :=
  if andereAnordnung then .nichtGeregelt else notwendigeBedingung (Wertung.ofBool antrag)

/-! ## Besondere Vorschriften, Gericht, Einvernehmung (§ 45) -/

/-- **§ 45 Abs 1:** Ist eine besondere Vorschrift der EO für eine einzelne Vollstreckungsart über Einstellung, Einschränkung oder Aufschiebung (Tatsache) neben §§ 39 bis 44 anzuwenden? ‚nicht ausgeschlossen‘: `besteht`; ohne solche Vorschrift ‚nicht geregelt‘.
    * @key p45/abs1 -/
def besondereVorschrift45 (vorhanden : Bool) : Ausgang :=
  if vorhanden then .besteht else .nichtGeregelt

/-- **§ 45 Abs 2 (je Sicht):** Ist der Antrag auf Einstellung, Einschränkung, Aufschiebung oder Wiederaufnahme beim Gericht `bei` anzubringen? Vor dem Beginn des Vollzugs (`Vollzug16.begonnen16`, aus Bewilligungs- und Vollzugsgericht, Auftrag und Einlangen) beim Gericht, bei dem die Bewilligung in erster Instanz beantragt wurde, danach beim Exekutionsgericht: `besteht`. Ein anderes Gericht nennt der **Wortlaut** nicht (‚nicht geregelt‘); nach der **Rechtsprechung** ist sein Beschluss nichtig (OGH RS0001630; LG Eisenstadt RES0000035): `ausgeschlossen`. Andere Anordnung (Tatsache): ‚nicht geregelt‘.
    * @key p45/abs2 -/
def gerichtNach45 (s : Sicht5b) (andereAnordnung : Bool) (bewilligungsgericht vollzugsgericht exekutionsgericht bei : Nat)
    (auftrag einlangen antrag : KalenderTag) : Ausgang :=
  if andereAnordnung then .nichtGeregelt
  else
    let zustaendig := if Vollzug16.begonnen16 bewilligungsgericht vollzugsgericht auftrag einlangen antrag
      then exekutionsgericht else bewilligungsgericht
    if bei = zustaendig then .besteht
    else match s with
      | .wortlaut => .nichtGeregelt
      | .rechtsprechung => .ausgeschlossen

/-- **§ 45 Abs 2 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p45/abs2 -/
def gericht45 (andereAnordnung : Bool) (bewilligungsgericht vollzugsgericht exekutionsgericht bei : Nat)
    (auftrag einlangen antrag : KalenderTag) : Ausgang :=
  beide5b (gerichtNach45 .wortlaut andereAnordnung bewilligungsgericht vollzugsgericht exekutionsgericht bei auftrag einlangen antrag)
    (gerichtNach45 .rechtsprechung andereAnordnung bewilligungsgericht vollzugsgericht exekutionsgericht bei auftrag einlangen antrag)

/-- **§ 45 Abs 3:** Sind die Parteien vor der Entscheidung über einen Antrag auf Einstellung, Einschränkung oder Aufschiebung einzuvernehmen? Pflicht, wenn der Antrag nicht vom betreibenden Gläubiger stammt, ‚sofern nicht‘ etwas anderes angeordnet ist, schon eine rechtskräftige Entscheidung vorliegt (Tatsachen) oder der Antrag offenkundig unberechtigt ist (Wertung); in diesen Fällen ‚nicht geregelt‘.
    * @key p45/abs3 -/
def einvernehmung45 (vomBetreibenden andereAnordnung rechtskraeftigEntschieden : Bool) (offenkundigUnberechtigt : Wertung) : Ausgang :=
  if vomBetreibenden || andereAnordnung || rechtskraeftigEntschieden then .nichtGeregelt
  else folgeWenn (Wertung.nicht offenkundigUnberechtigt)

/-- **OGH RS0117816 zu § 45 Abs 3:** Ist die Entscheidung nichtig, weil die gebotene Einvernehmung (`einvernehmung45` = `besteht`) unterblieben ist (Tatsache)? Dann `besteht` (Nichtigkeit nach § 477 Abs 1 Z 4 ZPO mit § 78 EO); sonst ‚nicht geregelt‘; offene Pflicht `offen`. -/
def nichtigOhneEinvernehmung45 (pflicht : Ausgang) (einvernommen : Bool) : Ausgang :=
  if einvernommen then .nichtGeregelt else folgeWenn (Vollzug16.alsWertung18 pflicht)

/-! ## Sätze -/

/-- **§ 42 Abs 1 Z 3 (Verweis auf § 39 Abs 1):** Von den elf Einstellungsgründen des § 39 Abs 1 (`Einstellung39.Grund39`) tragen genau Z 2, 3, 4, 6, 8 und 10 eine Aufschiebung nach Z 3. -/
theorem z3_42_auswahl :
    [Grund39.z1, .z2, .z3, .z4, .z5, .z6, .z7, .z8, .z9, .z10, .z11].filter z3Grund42 = [.z2, .z3, .z4, .z6, .z8, .z10] := by decide

/-- **§ 42 Abs 1:** Auf Antrag bei Titelklage, außerordentlicher Revision oder Einstellungsantrag nach § 39 Abs 1 Z 2 Befugnis; ohne Antrag oder bei § 39 Abs 1 Z 1 ‚nicht geregelt‘; Zug um Zug nur, wenn der Gläubiger weder geleistet hat noch bereit ist; Vollzugsbeschwerde nur, wenn die Einvernehmung nicht unverzüglich stattfinden kann (offen `offen`). -/
theorem befugnis42_beispiele :
    befugnis42 true .titelklage = .besteht ∧ befugnis42 false .titelklage = .nichtGeregelt ∧
    befugnis42 true .ausserordentlicheRevision = .besteht ∧
    befugnis42 true (.einstellung39 .z2) = .besteht ∧ befugnis42 true (.einstellung39 .z1) = .nichtGeregelt ∧
    befugnis42 true .einstellung40 = .besteht ∧
    befugnis42 true (.zugUmZug false false) = .besteht ∧ befugnis42 true (.zugUmZug true false) = .nichtGeregelt ∧
    befugnis42 true (.zugUmZug false true) = .nichtGeregelt ∧
    befugnis42 true (.beschwerde .nein) = .besteht ∧ befugnis42 true (.beschwerde .ja) = .nichtGeregelt ∧
    befugnis42 true (.beschwerde .offen) = .offen ∧ befugnis42 true .anderer = .nichtGeregelt := by decide

/-- **§ 42 Abs 2:** Im Fall des § 7 Abs 3 oder 4 auf Begehren der Aufhebungsstelle oder eines Beteiligten Befugnis; auf Antrag eines anderen oder außerhalb dieser Fälle ‚nicht geregelt‘. -/
theorem abs2_42_beispiele :
    abs2_42 true .aufhebungsstelle = .besteht ∧ abs2_42 true .beteiligter = .besteht ∧
    abs2_42 true .anderer = .nichtGeregelt ∧ abs2_42 false .beteiligter = .nichtGeregelt := by decide

/-- **Abgleich mit `EO.Bewilligung7` (§ 42 Abs 2 und 3 mit § 7 Abs 5, für alle Gerichte):** Beide Bestimmungen erlauben die Verbindung des Aufschiebungsantrags mit dem Antrag auf Aufhebung der Bestätigung (`Bewilligung7.verbindung7`). Hat ein Gericht, das nicht Exekutionsgericht ist, beide Anträge erhalten und ist es nur für die Aufhebung zuständig, verlangen § 7 Abs 5 (`Bewilligung7.weiterleitung7`) und § 42 Abs 3 Satz 2 gleich die Weiterleitung des Aufschiebungsantrags; die Aufhebung leitet § 42 Abs 3 dann nicht weiter. -/
theorem abs3_42_wie_7 (gestelltBei exekutionsgericht : Nat) (h : gestelltBei ≠ exekutionsgericht) :
    Bewilligung7.verbindung7 .aufschiebung42Abs2 = verbindung42 ∧
    Bewilligung7.weiterleitung7 .aufschiebung42Abs2 gestelltBei exekutionsgericht = weiterleitung42 true false .aufschiebung ∧
    weiterleitung42 true false .aufhebung = .nichtGeregelt := by
  simp [Bewilligung7.weiterleitung7, Bewilligung7.verbindung7, verbindung42, weiterleitung42, h]

/-- **§ 42 Abs 3 Satz 2:** Zuständig nur für die Aufschiebung: die Aufhebung weiterleiten; für beide oder keinen: ‚nicht geregelt‘. -/
theorem weiterleitung42_beispiele :
    weiterleitung42 false true .aufhebung = .besteht ∧ weiterleitung42 false true .aufschiebung = .nichtGeregelt ∧
    weiterleitung42 true true .aufhebung = .nichtGeregelt ∧ weiterleitung42 true true .aufschiebung = .nichtGeregelt ∧
    weiterleitung42 false false .aufschiebung = .nichtGeregelt := by decide

/-- **Grenze (§ 43 Abs 1):** Ansuchen am 8. 12. 2026: ein am 7. 12. vollzogener Akt bleibt bestehen, ein am 8. 12. vollzogener `offen`, ein am 9. 12. vollzogener ‚nicht geregelt‘; ordnet das Gericht anderes an, ‚nicht geregelt‘. -/
theorem bestehenBleiben43_grenze :
    bestehenBleiben43 false (kt 2026 12 7) (kt 2026 12 8) = .besteht ∧
    bestehenBleiben43 false (kt 2026 12 8) (kt 2026 12 8) = .offen ∧
    bestehenBleiben43 false (kt 2026 12 9) (kt 2026 12 8) = .nichtGeregelt ∧
    bestehenBleiben43 true (kt 2026 12 7) (kt 2026 12 8) = .nichtGeregelt := by decide +kernel

/-- **§ 43 Abs 2 und 3:** Aufhebung vollzogener Akte ohne Nachteil oder ohne Sicherheit ausgeschlossen, mit beiden ‚nicht geregelt‘. Teilaufschiebung: betroffener Gegenstand nicht fortzuführen, die übrigen schon; Anspruch 10 000 Euro, betroffen 3 000 Euro: fortzuführen wegen 7 000 Euro; ganz betroffen: 0; mehr betroffen als der Anspruch: `none`. -/
theorem abs2_abs3_43_beispiele :
    aufhebung43 .ja .ja = .nichtGeregelt ∧ aufhebung43 .ja .nein = .ausgeschlossen ∧
    aufhebung43 .nein .ja = .ausgeschlossen ∧ aufhebung43 .offen .ja = .offen ∧
    fortfuehrungGegenstand43 true = .ausgeschlossen ∧ fortfuehrungGegenstand43 false = .besteht ∧
    fortfuehrungBetrag43 1000000 300000 = some 700000 ∧ fortfuehrungBetrag43 1000000 1000000 = some 0 ∧
    fortfuehrungBetrag43 1000000 1000001 = none := by decide

/-- **Spannung (§ 43 Abs 2, OGH RS0001590):** Noch nicht vollzogene Exekution ohne Sicherheit für die volle Befriedigung: nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung ausgeschlossen, zusammen `offen`; mit Sicherheit nach beiden ‚nicht geregelt‘; schon vollzogen: ‚nicht geregelt‘. -/
theorem ohneVollzug43_sichten :
    ohneVollzugNach43 .wortlaut false .nein = .nichtGeregelt ∧ ohneVollzugNach43 .rechtsprechung false .nein = .ausgeschlossen ∧
    ohneVollzug43 false .nein = .offen ∧ ohneVollzug43 false .ja = .nichtGeregelt ∧
    ohneVollzug43 true .nein = .nichtGeregelt ∧ ohneVollzug43 false .offen = .offen := by decide

/-- Ein Muster für § 44: Oppositionsklage, Gefahr eines schwer zu ersetzenden Nachteils, nicht offenbar aussichtslos, kein laufender Unterhalt. -/
def musterAntrag44 : Antrag44 := ⟨.einwendungen, .ja, .nein, false, .ja⟩

/-- **Spannungen (§ 44 Abs 1 und 3, OGH RS0001979, RS0001613):** Das Muster: zu bewilligen. Ohne Gefahr ausgeschlossen, offene Gefahr `offen`. Offenbar aussichtslose Klage: nach dem Wortlaut zu bewilligen, nach der Rechtsprechung ausgeschlossen, zusammen `offen`; bei außerordentlicher Revision (Z 2a) prüft auch die Rechtsprechung die Aussichten nicht. Laufender Unterhalt nicht anderweitig sichergestellt: nach der Rechtsprechung ausgeschlossen. Ohne Antrag ‚nicht geregelt‘. -/
theorem bewilligung44_sichten :
    bewilligung44 true musterAntrag44 = .besteht ∧
    bewilligung44 true { musterAntrag44 with gefahr := .nein } = .ausgeschlossen ∧
    bewilligung44 true { musterAntrag44 with gefahr := .offen } = .offen ∧
    bewilligungNach44 .wortlaut true { musterAntrag44 with offenbarAussichtslos := .ja } = .besteht ∧
    bewilligungNach44 .rechtsprechung true { musterAntrag44 with offenbarAussichtslos := .ja } = .ausgeschlossen ∧
    bewilligung44 true { musterAntrag44 with offenbarAussichtslos := .ja } = .offen ∧
    bewilligung44 true { musterAntrag44 with offenbarAussichtslos := .offen } = .offen ∧
    bewilligung44 true { musterAntrag44 with fall := .ausserordentlicheRevision, offenbarAussichtslos := .ja } = .besteht ∧
    pruefungErfolgsaussicht44 .ausserordentlicheRevision = .ausgeschlossen ∧ pruefungErfolgsaussicht44 .titelklage = .nichtGeregelt ∧
    bewilligungNach44 .rechtsprechung true { musterAntrag44 with laufenderUnterhalt := true, unterhaltSichergestellt := .nein } = .ausgeschlossen ∧
    bewilligung44 true { musterAntrag44 with laufenderUnterhalt := true, unterhaltSichergestellt := .nein } = .offen ∧
    bewilligung44 true { musterAntrag44 with laufenderUnterhalt := true, unterhaltSichergestellt := .ja } = .besteht ∧
    bewilligung44 true { musterAntrag44 with laufenderUnterhalt := false, unterhaltSichergestellt := .nein } = .besteht ∧
    bewilligung44 false musterAntrag44 = .nichtGeregelt ∧
    bewilligung44 true { musterAntrag44 with fall := .anderer } = .nichtGeregelt := by decide

/-- **§ 44 Abs 1 (für alle Anträge):** Ohne Gefahr eines Vermögensnachteils ist die Aufschiebung nach beiden Sichten ausgeschlossen, welcher Grund und welche Rechtsprechung auch immer. -/
theorem bewilligung44_ohne_gefahr (antrag : Bool) (a : Antrag44) (h : a.gefahr = .nein) :
    bewilligung44 antrag a = .ausgeschlossen := by
  have hx : ∀ w : Wertung, ausschlussUeber44 w .ausgeschlossen = .ausgeschlossen := by
    intro w; cases w <;> rfl
  have h1 : bewilligungNach44 .wortlaut antrag a = .ausgeschlossen := by
    simp [bewilligungNach44, h, Wertung.nicht, ausschlussUeber44]
  have h2 : bewilligungNach44 .rechtsprechung antrag a = .ausgeschlossen := by
    have hy : ausschlussUeber44 (Wertung.nicht a.gefahr) (befugnis42 antrag a.fall) = .ausgeschlossen := by
      simp [h, Wertung.nicht, ausschlussUeber44]
    simp only [bewilligungNach44, hy, hx]
    split <;> simp [hx]
  simp [bewilligung44, h1, h2, beide5b]

/-- **OGH RS0103123 (Grenze):** Bei angenommenem Richtsatz von 1 200 Euro ist der Unterhalt mit Einkünften von 1 199,99 Euro nicht sichergestellt; mit 1 200 Euro und mit 2 000 Euro ist er `offen` (notwendige, keine hinreichende Bedingung). Bei laufendem Unterhalt schließt die Rechtsprechung die Aufschiebung daher unter dem Richtsatz aus; ab dem Richtsatz bleibt sie `offen`. -/
theorem unterhaltSichergestellt44_grenze :
    unterhaltSichergestellt44 119999 120000 = .nein ∧ unterhaltSichergestellt44 120000 120000 = .offen ∧
    unterhaltSichergestellt44 200000 120000 = .offen ∧
    bewilligungNach44 .rechtsprechung true
      { musterAntrag44 with laufenderUnterhalt := true, unterhaltSichergestellt := unterhaltSichergestellt44 119999 120000 } = .ausgeschlossen ∧
    bewilligungNach44 .rechtsprechung true
      { musterAntrag44 with laufenderUnterhalt := true, unterhaltSichergestellt := unterhaltSichergestellt44 120000 120000 } = .offen ∧
    bewilligung44 true
      { musterAntrag44 with laufenderUnterhalt := true, unterhaltSichergestellt := unterhaltSichergestellt44 120000 120000 } = .offen := by decide

/-- **§ 44 Abs 2 Z 2, Ende am Feiertag:** Vollzug am Dienstag, 24. 11. 2026; die 14 Tage enden am Feiertag 8. 12. 2026. Widerspruchsklage eines nahen Angehörigen ohne Bescheinigung: am 8. 12. nicht ‚später‘, am 9. 12. auch nicht (Verschiebung nach § 126 Abs 2 ZPO), am 10. 12. später. Mit Bescheinigung, ohne Angehörigen oder ohne Widerspruchsklage `nein`; Klage vor dem Vollzug `none`. -/
theorem z2_44_feiertag :
    z2_44 (argKalender .offen) true true (kt 2026 11 24) (kt 2026 12 8) .nein = some .nein ∧
    z2_44 (argKalender .offen) true true (kt 2026 11 24) (kt 2026 12 9) .nein = some .nein ∧
    z2_44 (argKalender .offen) true true (kt 2026 11 24) (kt 2026 12 10) .nein = some .ja ∧
    z2_44 (argKalender .offen) true true (kt 2026 11 24) (kt 2026 12 10) .ja = some .nein ∧
    z2_44 (argKalender .offen) false true (kt 2026 11 24) (kt 2026 12 10) .nein = some .nein ∧
    z2_44 (argKalender .offen) true false (kt 2026 11 24) (kt 2026 12 10) .nein = some .nein ∧
    z2_44 (argKalender .offen) true true (kt 2026 11 24) (kt 2026 11 24) .nein = some .nein ∧
    z2_44 (argKalender .offen) true true (kt 2026 11 24) (kt 2026 11 23) .nein = none := by decide +kernel

/-- **§ 44 Abs 2:** Sicherheit abhängig zu machen, wenn eine Ziffer zutrifft: Einwendungen ohne unbedenkliche Urkunden (Z 1), späte Widerspruchsklage (Z 2), Gefährdung (Z 3); keine: ‚nicht geregelt‘; offen `offen`. Nachträglich nur auf Antrag und bei Umständen erst nach der Bewilligung. -/
theorem sicherheit44_beispiele :
    sicherheitPflicht44 (z1_44 true .nein) .nein .nein = .besteht ∧ sicherheitPflicht44 (z1_44 false .nein) .nein .nein = .nichtGeregelt ∧
    sicherheitPflicht44 (z1_44 true .ja) .nein .nein = .nichtGeregelt ∧ sicherheitPflicht44 (z1_44 true .offen) .nein .nein = .offen ∧
    sicherheitPflicht44 .nein .ja .nein = .besteht ∧ sicherheitPflicht44 .nein .nein .ja = .besteht ∧
    sicherheitPflicht44 .nein .offen .nein = .offen ∧
    nachtraeglicheSicherheit44 true true .ja = .besteht ∧ nachtraeglicheSicherheit44 false true .ja = .nichtGeregelt ∧
    nachtraeglicheSicherheit44 true false .ja = .nichtGeregelt ∧ nachtraeglicheSicherheit44 true true .offen = .offen := by decide

/-- **§ 44 Abs 2 Z 3 Satz 2, Ende am Feiertag:** Auftrag am 20. 11. 2026, Frist bis zum Feiertag 8. 12. 2026. Ohne Erlag: am 8. und 9. 12. keine Wiederaufnahme, am 10. 12. von Amts wegen (`Vollzug16.fortsetzungOhneSicherheit16`). Erlag am 7. oder 9. 12.: keine. Erlag oder Tag vor dem Auftrag `none`. -/
theorem wiederaufnahmeOhneSicherheit44_feiertag :
    wiederaufnahmeOhneSicherheit44 (argKalender .offen) (kt 2026 11 20) (kt 2026 12 8) none (kt 2026 12 8) = some .nichtGeregelt ∧
    wiederaufnahmeOhneSicherheit44 (argKalender .offen) (kt 2026 11 20) (kt 2026 12 8) none (kt 2026 12 9) = some .nichtGeregelt ∧
    wiederaufnahmeOhneSicherheit44 (argKalender .offen) (kt 2026 11 20) (kt 2026 12 8) none (kt 2026 12 10) = some .besteht ∧
    wiederaufnahmeOhneSicherheit44 (argKalender .offen) (kt 2026 11 20) (kt 2026 12 8) (some (kt 2026 12 7)) (kt 2027 1 15) = some .nichtGeregelt ∧
    wiederaufnahmeOhneSicherheit44 (argKalender .offen) (kt 2026 11 20) (kt 2026 12 8) (some (kt 2026 12 9)) (kt 2027 1 15) = some .nichtGeregelt ∧
    wiederaufnahmeOhneSicherheit44 (argKalender .offen) (kt 2026 11 20) (kt 2026 12 8) (some (kt 2026 12 20)) (kt 2026 12 10) = some .besteht ∧
    wiederaufnahmeOhneSicherheit44 (argKalender .offen) (kt 2026 11 20) (kt 2026 12 8) (some (kt 2026 11 20)) (kt 2026 12 10) = some .nichtGeregelt ∧
    wiederaufnahmeOhneSicherheit44 (argKalender .offen) (kt 2026 11 20) (kt 2026 12 8) (some (kt 2026 11 19)) (kt 2026 12 10) = none ∧
    wiederaufnahmeOhneSicherheit44 (argKalender .offen) (kt 2026 11 20) (kt 2026 12 8) none (kt 2026 11 20) = some .nichtGeregelt ∧
    wiederaufnahmeOhneSicherheit44 (argKalender .offen) (kt 2026 11 20) (kt 2026 12 8) none (kt 2026 11 19) = none := by decide +kernel

/-- **§ 44 Abs 5 und Abs 2 Z 3 Satz 2:** Ohne andere Anordnung nur auf Antrag (ohne Antrag ausgeschlossen); nach § 44 Abs 2 Z 3 Satz 2 (eine andere Anordnung) wird das Verfahren nach Fristablauf von Amts wegen wieder aufgenommen, und Abs 5 steht dem nicht entgegen. Dauer der Aufschiebung bei Bewilligung anzugeben. -/
theorem wiederaufnahme44_beispiele :
    wiederaufnahme44 false false = .ausgeschlossen ∧ wiederaufnahme44 false true = .nichtGeregelt ∧
    wiederaufnahme44 true false = .nichtGeregelt ∧
    wiederaufnahmeOhneSicherheit44 (argKalender .offen) (kt 2026 11 20) (kt 2026 12 8) none (kt 2026 12 10) = some .besteht ∧
    dauerAngeben44 true = .besteht ∧ dauerAngeben44 false = .nichtGeregelt := by decide +kernel

/-- Eine Lage nach § 56 ZPO ohne Vereinbarung, mit tauglichen Wertpapieren, ohne Ermessen und ohne Beschaffungsschwierigkeit. -/
def musterLage44 : Lage56 := ⟨false, false, .nein, .nein, .nein, .nein, true, true⟩

/-- **Spannung (§ 44 Abs 2, OGH RS0002277, RS0107697):** Bargeld zulässig, Bürgen ohne Beschaffungsschwierigkeit ausgeschlossen, beides wie § 56 ZPO nach jeder Sicht (für alle Arten und Lagen gleich `ZPO.Sicherheitsleistung56.zulaessig56`). Bankgarantie ohne Bedingungen: nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung zulässig, zusammen `offen`. -/
theorem form44_sichten :
    form44 (.zpo .bargeld musterLage44) = .besteht ∧ form44 (.zpo .buergen musterLage44) = .ausgeschlossen ∧
    formNach44 .wortlaut (.bankgarantie .ja) = .nichtGeregelt ∧ formNach44 .rechtsprechung (.bankgarantie .ja) = .besteht ∧
    form44 (.bankgarantie .ja) = .offen ∧ form44 (.bankgarantie .nein) = .nichtGeregelt ∧
    (∀ (s : Sicht5b) (a : Art56) (l : Lage56), formNach44 s (.zpo a l) = ZPO.Sicherheitsleistung56.zulaessig56 a l) := by
  refine ⟨by decide, by decide, rfl, rfl, by decide, by decide, ?_⟩
  intro s a l; cases s <;> rfl

/-- **§ 44 Abs 2 Z 2, Ende an einem Werktag:** Vollzug am Mittwoch, 25. 11. 2026: vierzehn Tage enden am Mittwoch, 9. 12. Bindet die Länge der Frist. -/
theorem klagefrist44_werktag :
    klagefristEnde44 (argKalender .offen) (kt 2026 11 25) = .am (kt 2026 12 9).val.toTag := by
  decide +kernel

/-- **§ 44 Abs 2 Z 2 und Z 3 Satz 2, Ende am Karfreitag:** Vollzug am 20. 3. 2026 oder Frist zum Erlag bis Karfreitag, 3. 4. 2026: als Verfahrensfrist bis Dienstag, 7. 4. (§ 126 Abs 2 ZPO); eine materielle Frist bliebe hier offen. Ohne Erlag am 7. 4. keine Wiederaufnahme. -/
theorem fristen44_karfreitag :
    klagefristEnde44 (argKalender .offen) (kt 2026 3 20) = .am (kt 2026 4 7).val.toTag ∧
    wiederaufnahmeOhneSicherheit44 (argKalender .offen) (kt 2026 3 10) (kt 2026 4 3) none (kt 2026 4 7) = some .nichtGeregelt := by
  decide +kernel

/-- **§ 45 Abs 2 mit § 16 Abs 3:** Bewilligung beim Bezirksgericht 1 beantragt, Vollzug durch Gericht 2 (Exekutionsgericht), Auftrag am 1. 12. 2026, Ersuchen eingelangt am 3. 12. 2026. Antrag am 2. 12. beim Gericht 1: zuständig; beim Gericht 2: nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung nichtig (`ausgeschlossen`), zusammen `offen`. Am 3. 12. (Vollzug begonnen) beim Gericht 2 zuständig, beim Gericht 1 nicht. Andere Anordnung: ‚nicht geregelt‘. Besondere Vorschriften bleiben anwendbar. -/
theorem gericht45_sichten :
    gericht45 false 1 2 2 1 (kt 2026 12 1) (kt 2026 12 3) (kt 2026 12 2) = .besteht ∧
    gerichtNach45 .wortlaut false 1 2 2 2 (kt 2026 12 1) (kt 2026 12 3) (kt 2026 12 2) = .nichtGeregelt ∧
    gerichtNach45 .rechtsprechung false 1 2 2 2 (kt 2026 12 1) (kt 2026 12 3) (kt 2026 12 2) = .ausgeschlossen ∧
    gericht45 false 1 2 2 2 (kt 2026 12 1) (kt 2026 12 3) (kt 2026 12 2) = .offen ∧
    gericht45 false 1 2 2 2 (kt 2026 12 1) (kt 2026 12 3) (kt 2026 12 3) = .besteht ∧
    gericht45 false 1 2 2 1 (kt 2026 12 1) (kt 2026 12 3) (kt 2026 12 3) = .offen ∧
    gericht45 true 1 2 2 3 (kt 2026 12 1) (kt 2026 12 3) (kt 2026 12 3) = .nichtGeregelt ∧
    gericht45 false 1 1 1 1 (kt 2026 12 1) (kt 2026 12 3) (kt 2026 12 1) = .besteht ∧
    besondereVorschrift45 true = .besteht ∧ besondereVorschrift45 false = .nichtGeregelt := by decide +kernel

/-- **§ 45 Abs 3 mit OGH RS0117816:** Antrag des Verpflichteten: Einvernehmung Pflicht, außer bei anderer Anordnung, rechtskräftiger Entscheidung oder offenkundig unberechtigtem Antrag; Antrag des betreibenden Gläubigers: ‚nicht geregelt‘. Unterlassen trotz Pflicht: nichtig; einvernommen oder keine Pflicht: ‚nicht geregelt‘. -/
theorem einvernehmung45_beispiele :
    einvernehmung45 false false false .nein = .besteht ∧ einvernehmung45 true false false .nein = .nichtGeregelt ∧
    einvernehmung45 false true false .nein = .nichtGeregelt ∧ einvernehmung45 false false true .nein = .nichtGeregelt ∧
    einvernehmung45 false false false .ja = .nichtGeregelt ∧ einvernehmung45 false false false .offen = .offen ∧
    nichtigOhneEinvernehmung45 (einvernehmung45 false false false .nein) false = .besteht ∧
    nichtigOhneEinvernehmung45 (einvernehmung45 false false false .nein) true = .nichtGeregelt ∧
    nichtigOhneEinvernehmung45 (einvernehmung45 true false false .nein) false = .nichtGeregelt ∧
    nichtigOhneEinvernehmung45 .offen false = .offen := by decide

/-- Frühjahr 2020: Vollzug am 10. März 2020, die 14 Tage enden rechnerisch am 24. März, mit den 40 Tagen am 4. Mai (der 3. ist ein Sonntag). -/
theorem klagefrist44_fruehjahr2020 : klagefristEnde44 (argKalender .offen) (kt 2020 3 10) = .am (kt 2020 5 4).val.toTag := by decide +kernel

end AustrianLawLean.EO.Aufschiebung42
