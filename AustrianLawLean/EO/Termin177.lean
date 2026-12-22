import AustrianLawLean.EO.Versteigerung133
import AustrianLawLean.EO.Versteigerung84a
import AustrianLawLean.EO.Schaetzung140

/-!
# Versteigerungstermin, Ablauf, Vadium und Verwahrung (§§ 177 bis 181 EO)

Das Modul erfasst den Versteigerungstermin der Zwangsversteigerung: Öffentlichkeit, Ort, Auflage der Urkunden und Leitung durch den Richter mit seinen Befugnissen (§ 177); die Bekanntgaben vor der Aufforderung zum Bieten, die Aufklärungen auf Befragen und die Reihenfolge mehrerer Liegenschaften (§ 178); die Höhe und die Art des Vadiums und die Befreiung von Staat, Land und Anstalten (§ 179); die Aufforderung zum Erlag, die Folgen des Nichterlags, die Verwahrung, den Erlass beim Pfandgläubiger und das Veräußerungs- und Belastungsverbot (§ 180); die Aufhebung des Verbots durch nachträglichen Erlag und die Pfandhaftung der verwahrten Sache (§ 181).

Das Modul legt die Grundtypen des Termins an, die die Bestimmungen über Widerspruch, Zuschlag und einstweilige Verwaltung lesen: den Termin (`Termin177`, über `Versteigerung133.Einleitung133`), die Folge der Bietgebote (`steigend177`, `meistbot177`), den Bieter (`Bieter179`), die Sicherheit (`Sicherheit179`) und das Vadium des Meistbietenden (`Vadium180`, `erlagGenuegt180`). Was nur die Liegenschaft nennt, gilt für Anteil, Superädifikat und Baurecht über `Versteigerung133.liegenschaft238`. Die gleich lautenden Bestimmungen der allgemeinen Versteigerung vergleicht das Modul mit `Versteigerung84a` (Ordnungsstrafe nach § 86 Abs 2, `strafrahmen180_wie_86`); die gemeinsame Festlegung nach § 146 Abs 1 Z 2 kommt aus `Schaetzung140.festlegung146`.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 177 (`NOR40233725`), § 178 (`NOR40233726`), § 179 (`NOR40233698`), § 180 (`NOR40233699`), § 181 (`NOR40233700`).

Zitierte Normen außerhalb dieser Paragraphen (nur zitiert, nicht vollständig abgebildet): § 85 EO (gleiche Gesetzesnummer, `NOR40233627`, abgebildet in `EO.Versteigerung84a`), § 86 EO (gleiche Gesetzesnummer, `NOR40233628`, abgebildet in `EO.Versteigerung84a`), § 146 EO (gleiche Gesetzesnummer, `NOR40163859`, abgebildet in `EO.Schaetzung140`), § 238 EO (gleiche Gesetzesnummer, `NOR40233749`); frühere Fassung des § 180 EO (gleiche Gesetzesnummer, `NOR40009551`, Fassung vom 30. Juni 2021, nur zur Einordnung der Rechtssätze).

Zitate:
* **§ 177 EO:**
  * § 177 Abs 1 Satz 1: „Der Versteigerungstermin ist öffentlich; er ist in der Regel an der Gerichtsstelle abzuhalten.“
  * § 177 Abs 1 Satz 2: „Aus wichtigen Gründen kann die Versteigerung auf Antrag an dem Orte vorgenommen werden, an dem sich die Liegenschaft befindet.“
  * § 177 Abs 2: „Bei dem Termin sind alle das Versteigerungsverfahren betreffenden Urkunden, insbesondere der Auszug aus dem Grundstücksverzeichnis, das Schätzungsgutachten und die zum Nachweis der geschehenen Bekanntmachungen und Zustellungen dienenden Urkunden zur Einsicht aufzulegen.“
  * § 177 Abs 3 Satz 1: „Die Leitung des Termins und der Versteigerung obliegt dem Richter.“
  * § 177 Abs 3 Satz 2: „Er ist befugt, alle zur Wahrung der Ruhe und Ordnung, sowie zur Hintanhaltung unerlaubter Verabredungen, Einschüchterungen und sonstiger Verhinderungen von Anboten nötigen Verfügungen zu treffen und sie zwangsweise, erforderlichenfalls mit Unterstützung der den Sicherheitsbehörden zur Verfügung stehenden Organe des öffentlichen Sicherheitsdienstes, durchzuführen.“
  * § 177 Abs 3 Satz 3: „Er hat über alle während der Versteigerung von einzelnen Beteiligten vorgebrachten Einwendungen und Anträge zu entscheiden, unbeschadet der Befugnis dieser Personen, gegen die Erteilung des Zuschlages später Widerspruch zu erheben.“
* **§ 178 EO:**
  * § 178 Abs 1 Satz 1: „Vor der Aufforderung zum Bieten hat der Richter bekannt zu geben:“
  * § 178 Abs 1 Z 1: „die Höhe der Steuern, Zuschläge, Gebühren und sonstigen öffentlichen Abgaben samt Nebengebühren, deren Barzahlung verlangt wird;“
  * § 178 Abs 1 Z 2: „die von den Gläubigern in Bezug auf die Übernahme der Schuld durch den Ersteher abgegebenen Erklärungen;“
  * § 178 Abs 1 Z 3: „inwieweit von den gesetzlichen Versteigerungsbedingungen abgewichen wird;“
  * § 178 Abs 1 Z 4: „die Bestimmungen der §§ 86 und 180.“
  * § 178 Abs 2 Satz 1: „Hierauf hat der Richter auf Befragen über die Versteigerungsbedingungen, über die Beträge der auf der Liegenschaft sichergestellten Forderungen, über die vom Ersteher zu übernehmenden Lasten, sowie über alle sonstigen die zu versteigernde Liegenschaft betreffenden Verhältnisse, sofern diese aus den Akten zu entnehmen sind, die erbetenen näheren Aufklärungen zu geben.“
  * § 178 Abs 2 Satz 2: „Endlich ist die Reihenfolge zu verkünden, in welcher mehrere im selben Termine zur Versteigerung gelangende Liegenschaften desselben Verpflichteten, oder Anteile an Liegenschaften ausgeboten werden.“
  * § 178 Abs 3: „Hierauf wird zum Bieten aufgefordert.“
* **§ 179 EO:**
  * § 179 Abs 1 Satz 1: „Die zu leistende Sicherheit beträgt 10% des Schätzwerts, zumindest jedoch 1 000 Euro.“
  * § 179 Abs 1 Satz 2: „Als Sicherheitsleistung kommen nur Sparurkunden in Betracht.“
  * § 179 Abs 1 Satz 3: „Auch eine Sparurkunde, die durch Losungswort gesichert ist oder die auf den Namen des gemäß § 40 Abs. 1 BWG identifizierten Kunden lautet, ist als Sicherheitsleistung geeignet.“
  * § 179 Abs 1 Satz 4: „Das Gericht kann hierüber auch ohne Angabe des Losungsworts verfügen.“
  * § 179 Abs 1 Satz 5: „Bei einer Sparurkunde, die auf den gemäß § 40 Abs. 1 BWG identifizierten Kunden lautet, ist das Versteigerungsprotokoll oder ein Beschluss, der die für den Ersteher maßgeblichen Angaben nach § 194 Abs. 1 Z 3 enthält, vorzulegen.“
  * § 179 Abs 2 Satz 1: „Personen, die sich namens einer unter staatlicher oder Landesverwaltung stehenden Anstalt an der Versteigerung beteiligen und eine Bestätigung der für die Verwaltung zuständigen Bundes- oder Landesbehörde vorlegen, dass es sich um eine Anstalt der genannten Art handelt, sowie Personen, die sich namens des Staates oder eines Landes an der Versteigerung beteiligen, haben keine Sicherheitsleistung zu erlegen.“
* **§ 180 EO:**
  * § 180 Abs 1 Satz 1: „Vor Zuschlagserteilung ist der Meistbietende zum Erlag des Vadiums aufzufordern.“
  * § 180 Abs 1 Satz 2: „Erlegt er nicht unverzüglich, so ist ausgehend von dem dem Bietgebot des Meistbietenden vorangehenden Bietgebot die Versteigerung weiterzuführen und über den Meistbietenden, der die Sicherheitsleistung nicht erlegt hat, eine Ordnungsstrafe bis zu 10 000 Euro zu verhängen.“
  * § 180 Abs 2: „Das erlegte Vadium ist bis zum vollständigen Erlag des Meistbots oder bis zur rechtskräftigen Versagung des Zuschlags in gerichtlicher Verwahrung zu halten.“
  * § 180 Abs 2a: „Haftet für den Meistbietenden auf der versteigerten Liegenschaft ein Pfandrecht, so ist ihm im Versteigerungstermin auf seinen Antrag die Verpflichtung zum Erlag des Vadiums in dem Umfang zu erlassen, in dem die pfandrechtlich sichergestellte Forderung für das Vadium voraussichtlich Deckung bietet.“
  * § 180 Abs 3 Satz 1: „Insoweit dem Ersteher die Sicherheitsleistung erlassen wurde, ist ihm sogleich nach Schluss der Versteigerung die Veräußerung, Belastung oder Verpfändung der bücherlich sichergestellten Forderung zu untersagen und dieses Verbot von Amts wegen im Grundbuch bei der betreffenden Forderung anzumerken.“
  * § 180 Abs 3 Satz 2: „Eintragungen, die gegen ihn nach dieser Anmerkung erwirkt werden, können die Verwendung der Forderung zur Befriedigung aller aus der Versteigerung gegen den Ersteher sich ergebenden Ansprüche nicht hindern.“
* **§ 181 EO:**
  * § 181 Abs 1: „Der Ersteher kann im Fall des § 180 Abs. 3 jederzeit durch nachträglichen Erlag des Vadiums (§ 179 Abs. 1) die Aufhebung des zufolge § 180 erlassenen Verbots und die bücherliche Löschung der Anmerkung erwirken.“
  * § 181 Abs 2: „Jede als Sicherheitsleistung des Erstehers bei Gericht verwahrte Sache haftet von der Zeit ihrer Übergabe als Pfand für alle aus der Versteigerung wider den Ersteher sich ergebenden Ansprüche.“
* **Zitierte Normen:**
  * § 85 Abs 1 EO (`NOR40233627`): „Der Versteigerungstermin ist öffentlich; er ist mit Edikt bekanntzumachen.“
  * § 86 Abs 2 EO (`NOR40233628`): „Das Gericht kann über eine Person, die während des Versteigerungsverfahrens Vereinbarungen im Sinn des Abs. 1 schließt oder zu schließen versucht, eine Ordnungsstrafe bis zu 10 000 Euro verhängen.“
  * § 146 Abs 1 Z 2 EO (`NOR40163859`): „mehrere ein wirtschaftliches Ganzes bildende Grundbuchskörper gemeinsam ausgeboten werden sollen;“
  * § 238 EO (`NOR40233749`): „Soweit das Gesetz nichts anderes bestimmt, sind die Bestimmungen über die Zwangsversteigerung von Liegenschaften auch auf einzelne Liegenschaftsanteile, Superädifikate und Baurechte anzuwenden.“
  * § 180 Abs 2 Satz 1 EO in der Fassung vom 30. Juni 2021 (`NOR40009551`): „Anbote eines Vertreters dürfen nur zugelassen werden, wenn dessen Vertretungsbefugnis durch öffentliche Urkunden oder durch öffentlich beglaubigte Vollmacht nachgewiesen ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text: § 177 (9 Treffer, alle gelesen), § 178 (4 Treffer, alle gelesen), § 179 (0 Treffer; das heißt nur, dass unter dieser Abfrage nichts verzeichnet ist), § 180 (15 Treffer; nur die ersten zehn gelesen, die übrigen fünf nicht gelesen), § 181 (0 Treffer; ebenso). VwGH und VfGH: nicht abgefragt. Alle gelesenen Rechtssätze zu § 180 ergingen zu der Fassung vor BGBl. I Nr. 86/2021, in der § 180 die ‚Zulassung von Anboten und von Vertretern‘ regelte (frühere Fassung `NOR40009551`, gelesen); deren Inhalt steht heute wortgleich oder fast wortgleich in § 85 Abs 4 bis 7 (Wortlautvergleich mit `EO.Versteigerung84a`), der geltende § 180 regelt das Vadium. Diese Rechtssätze betreffen den geltenden § 180 nicht und werden hier nicht als Sicht geführt. Rechtssätze im Wortlaut:
* § 177, OGH **RS0121555** (`ECLI:AT:OGH0002:2006:RS0121555`, 4Ob193/06w; 2006-11-21): »Die dem Verbot bestimmter gläubigerschädigender Vereinbarungen im Fall der gerichtlichen Veräußerung zugrunde liegenden Wertungen können im Analogieschluss wegen der vergleichbaren Interessenlage der Betroffenen auf den ungeregelten Fall der freihändigen Verwertung durch den Masseverwalter erstreckt werden.« Einordnung: Analogie für die freihändige Verwertung im Insolvenzverfahren; außerhalb der Zwangsversteigerung, nicht modelliert.
* § 177, OGH **RS0003068** (`ECLI:AT:OGH0002:1982:RS0003068`, 6Ob765/81; 3Ob582/86; 1Ob502/92; 10Ob523/94; 4Ob193/06w; 2006-11-21): »Dem Hofdekret vom 6.6.1838, Nr 277 zuwiderlaufende Vereinbarungen sind nichtig.« Einordnung: Betrifft Bieterabsprachen nach dem Hofdekret; heute regelt § 86 Abs 1 ihre Ungültigkeit (`Versteigerung84a.vereinbarung86`, **Folgerung**); Quelle, kein eigener Satz hier.
* § 177, OGH **RS0003044** (`ECLI:AT:OGH0002:1969:RS0003044`, 6Ob53/69; 10Ob523/94; 1997-06-10): »Eine Vereinbarung, die darauf hinausläuft, jemanden zum Erwerb eines Hauses um einen bestimmten Betrag zu verpflichten, und die zugleich einen Zuschlag an einen anderen Bieter zu einem geringeren Meistbot ausschließen soll, ist weder gegen die guten Sitten noch verstößt sie gegen ein gesetzliches Verbot (vgl auch ZBl 1934/133).« Einordnung: Gültigkeit einer Erwerbsvereinbarung; Vertragsrecht, nicht modelliert.
* § 177, OGH **RS0003029** (`ECLI:AT:OGH0002:1948:RS0003029`, 3Ob253/48; 3Ob302/61; 5Ob230/69; 6Ob2024/96g; 1997-03-20): »Voraussetzung des Eigentumserwerbes durch öffentliche Versteigerung ist die Durchführung der Versteigerung nach vorheriger gehöriger Kundmachung durch das vom zuständigen Gerichte beauftragte Vollstreckungsorgan unter Einhaltung der einschlägigen Bestimmungen der EO. Umtriebe und Verabredungen, durch die Mitbieter vom Bieten abgehalten werden, machen die Versteigerung nicht ungültig, sondern verpflichten zum Schadenersatz.« Einordnung: Über den Wortlaut des § 177 Abs 3 Satz 2 hinaus (der nur die Befugnis des Richters nennt): Umtriebe machen die Versteigerung nicht ungültig (siehe Spannungen, `gueltigNach177`); der Schadenersatz ist nicht modelliert.
* § 177, OGH **RS0003055** (`ECLI:AT:OGH0002:1992:RS0003055`, 1Ob502/92; 1992-01-15): »Ein Übereinkommen zwischen dem Verpflichteten und einem Dritten über ein einzureichendes Überbot ist zulässig und gültig (GlU 13518).« Einordnung: Gültigkeit eines Übereinkommens über ein Überbot; Vertragsrecht, nicht modelliert.
* § 177, OGH **RS0003062** (`ECLI:AT:OGH0002:1982:RS0003062`, 6Ob765/81; 1Ob502/92; 1992-01-15): »Verabredungen, die zum Zwecke der Unterlassung eines gesetzlich zulässigen Überbotes getroffen werden sind nichtig und begründen auch keine Naturalobligation.« Einordnung: Wie RS0003068 (heute § 86 Abs 1, **Folgerung**); Quelle, nicht eigens modelliert.
* § 177, OGH **RS0003049** (`ECLI:AT:OGH0002:1982:RS0003049`, 6Ob765/81; 1Ob502/92; 1992-01-15): »Vereinbarungen zum Zwecke der Unterlassung eines gesetzlich zulässigen Überbotes sind unter der Sanktion der Nichtigkeit verboten; daher ist auch ein Auftrag, der den Abschluß einer solchen unerlaubten und daher verbotenen Vereinbarung zum Gegenstand hat, ungültig.« Einordnung: Wie RS0003062; die Ungültigkeit des Auftrags ist nicht modelliert.
* § 177, OGH **RS0003032** (`ECLI:AT:OGH0002:1930:RS0003032`, 3Ob1015/30; 5Ob193/75; 5Ob990/90; 1990-12-20): »Das Versprechen eines Bieters, eine durch das Meistbot nicht gedeckte Pfandforderung zu bezahlen, ist ungültig, wenn es zu dem Zwecke geschieht, um den an der Bezahlung der Pfandforderung beteiligten Eigentümer einer simultan mitverpfändeten Liegenschaft vom Mitbieten oder von einem Überbote abzuhalten.« Einordnung: Ein Fall der Bieterabsprache (heute § 86 Abs 1, **Folgerung**); nicht eigens modelliert.
* § 177, OGH **RS0003041** (`ECLI:AT:OGH0002:1982:RS0003041`, 7Ob737/82; 1982-10-21): »Ein Klagsvorbringen, wonach sich der Beklagte ausdrücklich verpflichtet, das Zwangsversteigerungsverfahren durch Zwischenfinanzierung zur Einstellung zu bringe, ist schlüssig. Die Einhaltung einer solchen Verpflichtung ist deshalb nicht unmöglich, weil die Befriedigung sämtlicher Gläubigerforderungen zur Einstellung eines Zwangsversteigerungsverfahrens führen muß.« Einordnung: Schlüssigkeit einer Klage aus einer Finanzierungszusage; nicht modelliert.
* § 178, OGH **RS0029499** (`ECLI:AT:OGH0002:1994:RS0029499`, 3Ob88/94; 1994-11-30): »Die Frage, ob Grundstücke getrennt oder gemeinsam versteigert werden sollen, hat mit der Beschreibung und Schätzung der Liegenschaft nichts zu tun. Wurde daher eine Einzelbewertung mehrerer Grundbuchskörper unterlassen und ein gemeinsamer Schätzwert festgesetzt, so folgt daraus noch nicht, daß eine gesonderte Versteigerung der einzelnen Grundbuchskörper nicht möglich wäre; für eine solche wäre dann allerdings die Bewertung der einzelnen Grundbuchskörper als Voraussetzung für die Entscheidung nachzuholen, ob eine in den Versteigerungsbedingungen vorgesehene, von den Normativbedingungen abweichende Art der Versteigerung genehmigt wird.« Einordnung: Ein gemeinsamer Schätzwert hindert das getrennte Ausbieten nicht; im Modell liest `getrenntNach178` keinen Schätzwert. Die Genehmigung einer abweichenden Art ist heute die Festlegung nach § 146 Abs 1 (**Folgerung**).
* § 178, OGH **RS0029521** (`ECLI:AT:OGH0002:1994:RS0029521`, 3Ob88/94; 1994-11-30): »Unter Liegenschaft im Sinn des § 178 Abs 2 EO ist ein Grundbuchskörper im Sinn des § 5 Abs 1 AllgGAG zu verstehen. Bilden mehrere Grundbuchskörper den Gegenstand der Zwangsversteigerung, so sind sie nach dem Gesetz getrennt zu versteigern, auch wenn die Zwangsversteigerung in einem einheitlichen Beschluß bewilligt wurde. Dies gilt auch für Grundbuchskörper, die eine wirtschaftliche Einheit bilden.« Einordnung: Über den Wortlaut hinaus (der nur die Verkündung der Reihenfolge verlangt): mehrere Grundbuchskörper sind getrennt zu versteigern (siehe Spannungen, `getrenntNach178`).
* § 178, OGH **RS0002148** (`ECLI:AT:OGH0002:1980:RS0002148`, 3Ob145/80; 1980-11-26): »Eine Übernahme einer Forderung im Zuge des Verteilungsverfahrens ist im übrigen überhaupt nur in Ansehung pfandrechtlich sichergestellter Forderungen rechtlich möglich. Eine allfällige Mithaftung einer dritten Person (neben dem Verpflichteten des Exekutionsverfahrens) für eine im Verteilungsverfahren angemeldete Forderung begründet für diesen Mithaftenden an sich noch kein Recht auf Beteiligung am Verteilungsverfahren, solange das Verteilungsverfahren nicht ausdrücklich und unmittelbar in seine Rechte und Pflichten eingreift.« Einordnung: Betrifft das Verteilungsverfahren; nicht modelliert.
* § 178, OGH **RS0003073** (`ECLI:AT:OGH0002:1959:RS0003073`, 3Ob508/59; 1959-12-22): »Die Aufklärungspflicht des Richters nach § 178 Abs 2 EO erstreckt sich nicht nur auf dingliche Rechte, sondern auch auf alle Verhältnisse, die zum Beispiel anläßlich der Schätzung erhoben und aktenkundig gemacht wurden. Daß sich durch Bekanntgabe der Mitteilung auf Befragen im Versteigerungstermin, vielleicht Interessenten von Mitbieten abhalten lassen, ist richtig, muß aber in Kauf genommen werden. Die Bieter sollen, wenn sie eine Aufklärung über die sonstigen Verhältnisse verlangen, nicht im Unklaren gelassen werden, daß sie mit der Möglichkeit eines Zivilprozesses rechnen müssen.« Einordnung: Bestätigt den Wortlaut (‚alle sonstigen … Verhältnisse‘, soweit aktenkundig); Quelle zu `aufklaerung178`, kein Rechtsprechungssatz.
* § 180, OGH **RS0121587** (`ECLI:AT:OGH0002:2006:RS0121587`, 3Ob258/06x; 6Ob27/10d; 2010-03-19): »§ 5 Wiener Ausländergrunderwerbsgesetz ordnet eine dem Grunderwerb vorangehende, materielle Kontrolle an, die vom EuGH als nicht gemeinschaftsrechtskonform angesehen wird, wenn die Möglichkeit des gelinderen Mittels einer Nachprüfung besteht. Daraus folgt die Unanwendbarkeit der gesetzlichen Bestimmung über die Vorlagepflicht einer Negativbestätigung in der Versteigerungstagsatzung.« Einordnung: Frühere Fassung des § 180 (Zulassung der Bieter) und Landesrecht; betrifft den geltenden § 180 nicht, nicht modelliert.
* § 180, OGH **RS0118834** (`ECLI:AT:OGH0002:2004:RS0118834`, 3Ob267/03s; 2004-03-25): »Mit "Vertreter" ist nicht nur jene Person gemeint, die als Vertreter des Verpflichteten im Exekutionsverfahren selbst einschreitet. Auch gesetzliche oder vom Gericht bestellte Vertreter sind umfasst, ebenso organschaftliche Vertreter wie Geschäftsführer einer GmbH. Darunter fallen aber auch gewählte Vertreter (Bevollmächtigte) der verpflichteten Partei.« Einordnung: Frühere Fassung des § 180 Abs 3 (Vertreter des Verpflichteten), heute § 85 Abs 4 Satz 2 (**Folgerung** aus dem Wortlautvergleich); nicht hier modelliert.
* § 180, OGH **RS0002881** (`ECLI:AT:OGH0002:1970:RS0002881`, 3Ob12/70; 3Ob13/70; 3Ob573/81 (3Ob574/81); 4Ob5/97g; 1997-01-28): »Eine Mehrheit von Personen ist nur dann als Bieter und Ersteher zuzulassen, falls sie sich dem Gericht gegenüber solidarisch zur Erfüllung der Versteigerungsbedingungen verpflichten. Es bedarf zur Bewirkung dieser aus den Bestimmungen der Exekutionsordnung zwingend abzuleitenden Solidarverpflichtung keiner ausdrücklichen Erklärung.« Einordnung: Frühere Fassung des § 180 (Zulassung der Bieter); die Zulassung mehrerer Personen ist hier nicht modelliert.
* § 180, OGH **RS0003110** (`ECLI:AT:OGH0002:1962:RS0003110`, 3Ob125/62; 3Ob37/91; 1991-04-24): »Vertreter des Verpflichteten dürfen auch nicht im Namen dritter Personen bei der Zwangsversteigerung mitbieten.« Einordnung: Frühere Fassung des § 180 Abs 3, heute § 85 Abs 4 Satz 2 (**Folgerung**); nicht hier modelliert.
* § 180, OGH **RS0003113** (`ECLI:AT:OGH0002:1991:RS0003113`, 3Ob37/91; 1991-04-24): »Ein vom Vertreter des Verpflichteten vertretener Dritter selbst ist vom Bieten nicht ausgeschlossen. Der vom Vertreter des Verpflichteten vertretene Dritte wäre keineswegs gehindert, noch im Versteigerungstermin persönlich und im eigenen Namen mitzubieten, und er ist ebensowenig durch die Bestimmung des § 195 Abs 2 EO daran gehindert, ein zu berücksichtigendes Überbot anzubringen, da kein ihn persönlich vom Bieten im Versteigerungstermin ausschließendes Hindernis entgegensteht.« Einordnung: Ebenso (frühere Fassung, heute § 85 Abs 4); nicht hier modelliert.
* § 180, OGH **RS0003100** (`ECLI:AT:OGH0002:1970:RS0003100`, 3Ob140/69 (3Ob141/69); 3Ob13/84; 3Ob36/85; 1985-04-24): »Die Bestimmung des § 186 Abs 2 EO ändert nichts an dem grundsätzlichen Gebot des § 180 Abs 2 EO, dass Anbote eines Vertreters ohne urkundlichen Nachweis seiner Vertretungsbefugnis nicht zugelassen werden dürfen.« Einordnung: Frühere Fassung des § 180 Abs 2 (Vollmachtsnachweis), heute § 85 Abs 5 Satz 1 (`Versteigerung84a.vertretung85`, **Folgerung**); nicht hier modelliert.
* § 180, OGH **RS0003079** (`ECLI:AT:OGH0002:1985:RS0003079`, 3Ob36/85; 1985-04-24): »Eine bedingte Zulassung des nicht gehörig ausgewiesenen Vertreters kann zu erheblichen Schwierigkeitne und Gefahren für alle Beteiligten führen, wenn der Nachweis der Vertretungsbefugnis vom Meistbietenden nicht rechtzeitig nachgetragen werden sollte. Nur wenn einem Meistbietenden, der ohne die Voraussetzung des Vollmachtsnachweises zum Bieten zugelassen wurde, zuzuschlagen wäre, will der Gesetzgeber es dann, wenn der Vollmachtsnachweis erbracht ist, nicht an der verfehlten Zulassung scheitern lassen, weil kein Grund mehr besteht, an der Förmlichkeit festzuhalten, wenn keine Nachteile mehr eintreten können.« Einordnung: Ebenso (Vollmachtsnachweis, § 186 Abs 2); nicht hier modelliert.
* § 180, OGH **RS0002806** (`ECLI:AT:OGH0002:1984:RS0002806`, 6Ob601/82; 8Ob618/84; 1985-01-25): »Der spätere Ersteher tritt erst durch die in seinem Ermessen gelegene Beteiligung am Bietvorgang in einer verpflichtenden Weise in den Verfahrensgang ein. Für ihn sind die Versteigerungsbedingungen eine dem Anbot des Verkäufers beim bürgerlich-rechtlichen Kauf vergleichbare Grundlage für die von ihm für seine Leistung zu erwartende Gegenleistung.« Einordnung: Stellung des Bieters allgemein (zur früheren Fassung); nicht modelliert.
* § 180, OGH **RS0002847** (`ECLI:AT:OGH0002:1984:RS0002847`, 6Ob601/82; 1984-06-07): »Dem Ersteher ist lediglich ein schutzwürdiges Interesse an einer klaren Umschreibung der in das Austauschverhältnis zu setzenden gegenseitigen Leistungen in den Versteigerungsbedingungen zuzubilligen. Er hat keinen Anspruch auf einen Zuschlag zu einem objektiv gerechtfertigten Meistbot. Das Gesetz kennt ein geringes Gebot, aber kein höchstes Gebot. Der spätere Ersteher hat als Kauflustiger keinen Anspruch auf die in Zwangsversteigerung gezogene Liegenschaft, er hat nur einen im Verfahrensrecht begründeten Anspruch nicht ungünstiger behandelt zu werden als andere Kauflustige.« Einordnung: Stellung des Bieters allgemein; im Modell liest `meistbot177` keine Obergrenze der Gebote (Quelle, kein eigener Satz).
* § 180, OGH **RS0003103** (`ECLI:AT:OGH0002:1984:RS0003103`, 3Ob13/84; 1984-04-25): »Dem Meistbietenden, dessen Anbote trotz Fehlens einer ausreichenden Vollmacht zugelassen wurden, soll die Möglichkeit gegeben werden, nachträglich durch Beibringung des urkundlichen Nachweises seiner Vertretungsbefugnis jene Voraussetzungen für die Erteilung des Zuschlages zu schaffen, die nach dem Gesetz bereits vor Stellung der Anbote hätten gegeben sein müssen.« Einordnung: Ebenso (Vollmachtsnachweis zur früheren Fassung); nicht hier modelliert.

## Spannungen

### Umtriebe und Verabredungen machen die Versteigerung nicht ungültig
**Art:** Ergänzung

**Wortlaut:** § 177 Abs 3 Satz 2 EO: „Er ist befugt, alle zur Wahrung der Ruhe und Ordnung, sowie zur Hintanhaltung unerlaubter Verabredungen, Einschüchterungen und sonstiger Verhinderungen von Anboten nötigen Verfügungen zu treffen und sie zwangsweise, erforderlichenfalls mit Unterstützung der den Sicherheitsbehörden zur Verfügung stehenden Organe des öffentlichen Sicherheitsdienstes, durchzuführen.“ (`NOR40233725`)

**Rechtsprechung:** OGH RS0003029, 3 Ob 253/48 (zuletzt 6 Ob 2024/96g, 20. 3. 1997): »Umtriebe und Verabredungen, durch die Mitbieter vom Bieten abgehalten werden, machen die Versteigerung nicht ungültig, sondern verpflichten zum Schadenersatz.«

**Modell:** `gueltigNach177` rechnet beide Sichten: Nach dem Wortlaut sagt § 177 nichts zur Gültigkeit (‚nicht geregelt‘), nach der Rechtsprechung macht die Verabredung die Versteigerung nicht ungültig (Ungültigkeit `ausgeschlossen`). `gueltig177_beispiele` zeigt den Unterschied (`gueltig177`: `offen`).

### Mehrere Grundbuchskörper sind getrennt zu versteigern
**Art:** Ergänzung

**Wortlaut:** § 178 Abs 2 Satz 2 EO: „Endlich ist die Reihenfolge zu verkünden, in welcher mehrere im selben Termine zur Versteigerung gelangende Liegenschaften desselben Verpflichteten, oder Anteile an Liegenschaften ausgeboten werden.“ (`NOR40233726`)

**Rechtsprechung:** OGH RS0029521, 3 Ob 88/94, 30. 11. 1994: »Bilden mehrere Grundbuchskörper den Gegenstand der Zwangsversteigerung, so sind sie nach dem Gesetz getrennt zu versteigern, auch wenn die Zwangsversteigerung in einem einheitlichen Beschluß bewilligt wurde. Dies gilt auch für Grundbuchskörper, die eine wirtschaftliche Einheit bilden.«

**Modell:** `getrenntNach178` rechnet beide Sichten: Nach dem Wortlaut verlangt Satz 2 nur die Verkündung der Reihenfolge, das getrennte Ausbieten nicht (‚nicht geregelt‘); nach der Rechtsprechung sind mehrere Grundbuchskörper getrennt zu versteigern (`besteht`), außer das gemeinsame Ausbieten ist nach § 146 Abs 1 Z 2 festgelegt (`Schaetzung140.festlegung146`; **Folgerung** aus RS0029499). `getrennt178_beispiele` zeigt den Unterschied (`getrennt178`: `offen`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Liegenschaft‘ und § 238:** § 177 Abs 1 Satz 2, § 178 Abs 2 Satz 1, § 180 Abs 2a und Abs 3 nennen die Liegenschaft, das Grundbuch oder die bücherliche Sicherstellung; für Anteil, Superädifikat und Baurecht rechnen sie über `Versteigerung133.liegenschaft238` (`offen`, wo bei der Liegenschaft eine Folge bestünde). § 178 Abs 2 Satz 2 nennt Anteile selbst, § 177 Abs 1 Satz 1 und §§ 179 und 181 nennen keinen Gegenstand.
* **Höhe des Vadiums (§ 179 Abs 1 Satz 1):** 10 % des Schätzwerts in Cent ist nicht immer ein ganzer Cent. Das Modell rundet nicht, sondern prüft, ob die Sicherheit reicht (`reicht179`: zehnfacher Betrag mindestens der Schätzwert und mindestens 1 000 Euro); der kleinste reichende Betrag ist `hoehe179` (aufgerundet), für alle Eingaben gleichwertig (`reicht179_gdw`).
* **Bezug von ‚sofern diese aus den Akten zu entnehmen sind‘ (§ 178 Abs 2 Satz 1):** auf alle Gegenstände der Aufklärung oder nur auf die sonstigen Verhältnisse: `Bezug178`, beide gerechnet (`aufklaerung178`, `offen`, wo sie abweichen).
* **‚inwieweit … abgewichen wird‘ (§ 178 Abs 1 Z 3):** ob auch bekanntzugeben ist, dass nicht abgewichen wird: `Lesart178`, beide gerechnet (`aufforderung178`).
* **Kein vorangehendes Bietgebot (§ 180 Abs 1 Satz 2):** Hat nur der Meistbietende geboten, sagt der Text nicht, wovon die Versteigerung ausgeht (`start180`: `Start180.ohneVorangehendes`).
* **Befreite Bieter und Erlass (§ 179 Abs 2, § 180 Abs 1 und 2a):** Muss jemand nichts erlegen (befreit oder ganz erlassen), sagt § 180 Abs 1 nichts über die Aufforderung und die Folgen (‚nicht geregelt‘, `aufforderung180`, `nichterlag180`); `erlagGenuegt180` gibt dann `true` (es fehlt kein Vadium).
* **Nachträglicher Erlag (§ 181 Abs 1):** ‚Erlag des Vadiums (§ 179 Abs. 1)‘ kann das ganze Vadium meinen oder den erlassenen Teil: `Lesart181`, beide gerechnet (`aufhebung181`, `aufhebung181_lesarten`).
* **Meistbietender und Ersteher (§ 180 Abs 2a und 3):** Abs 2a erlässt dem Meistbietenden, Abs 3 knüpft an den Ersteher an; das Modell liest beide als dieselbe Person nach dem Schluss der Versteigerung (Annahme).

## Befunde

* **Grundtypen (`Termin177`, `Vadium180`, `meistbot177`):** für §§ 177 bis 192 (Widerspruch, Zuschlag und einstweilige Verwaltung lesen Termin, Bietgebote und Vadium).
* **Vadium (`reicht179_gdw`, `hoehe179_grenzen`):** Die Sicherheit reicht genau ab dem aufgerundeten Zehntel des Schätzwerts, mindestens 1 000 Euro, für alle Eingaben; bei 9 999 999 Cent Schätzwert sind 1 000 000 Cent zu erlegen, 999 999 Cent reichen nicht.
* **Erlass (`erlassUmfang180_grenze`):** Der Erlass nach § 180 Abs 2a übersteigt für alle Eingaben weder das Vadium noch die voraussichtliche Deckung; der Rest ist nie negativ (`rest180`: `none`, wenn mehr erlassen ist als das Vadium).
* **Ordnungsstrafe wie § 86 Abs 2 (`strafrahmen180_wie_86`):** Für jeden Betrag über null Cent ist die Ordnungsstrafe nach § 180 Abs 1 genau dann außerhalb des Rahmens, wenn es die nach § 86 Abs 2 ist; § 180 macht sie zur Pflicht (`nichterlag180`), § 86 Abs 2 zur Befugnis.
* **Weiterführung (`start180_unter_meistbot`):** Die Versteigerung geht für alle gültigen Folgen von Bietgeboten von einem Gebot unter dem Meistbot aus.
* **Verbot und nachträglicher Erlag (`verbot180_beispiele`, `aufhebung181_lesarten`):** Nur ein Erlass führt zum Verbot; der nachträgliche Erlag des erlassenen Teils hebt es nach der einen Lesart auf, nach der anderen erst das ganze Vadium.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`); nach einem Beitritt kommt es auf den Antrag des führenden betreibenden Gläubigers an (§ 502 Abs 5). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung wie `EO.Versteigerung133`: Pflicht, Befugnis oder Rechtsfolge = `besteht`; ausdrücklich verneint (‚nur‘, ‚keine … zu erlegen‘, ‚nicht hindern‘, ‚bis zu‘ darüber) = `ausgeschlossen`; Norm schweigt = ‚nicht geregelt‘; ‚in der Regel‘ und ‚kann … auf Antrag‘ ohne Umkehrschluss.
* Beträge in Cent; Ränge im Grundbuch als Zeitpunkt des Einlangens (Zahl, wie `GBG.Rangordnung`); Tage als `KalenderTag`.

## Mutationstest

`tools/mutiere.py`, 21. Dezember 2026, `-j 1`: 184 Mutanten, 149 gültig, 141 getötet, 8 überlebt, 35 ungültig (Fehler in einer Definition). Die Grenzfälle zu `fehlend178`, `steigend177`, `erlass180` und `aufhebungNach181` binden `termin177_grenzen`. Die acht Überlebenden sind gleichwertig: vertauschte Argumente von `beide5b` in `gueltig177`, `aufforderung178`, `aufklaerung178`, `getrennt178` und `aufhebung181` (`beide5b` ist symmetrisch), von `Wertung.und` in `durchsetzung177` (symmetrisch) und von `GBG.Rangordnung.gleicherRang` in `eintragung180` (Gleichheit); die Negation des Umtriebs im Aufruf `gueltigNach177 .wortlaut` (die Wortlautsicht liest ihn nicht).

## Nicht modelliert

Nicht abgebildet sind der Schadenersatz aus Umtrieben (RS0003029), die Gültigkeit von Vereinbarungen über Erwerb und Überbot (RS0003044, RS0003055), die Zulassung der Bieter (heute § 85 Abs 4 bis 7, `EO.Versteigerung84a`) und die Verfügung des Gerichts über die Sparurkunde im Einzelnen (§ 194 Abs 1 Z 3).

* @nicht-modelliert p179/abs2/satz2: ‚(Anm.: Abs. 3 aufgehoben durch BGBl. I Nr. 37/2008)‘, kein geltender Normtext.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 177, 178, 179, 180, 181 EO, OGH RS0003029, RS0029521 | `reicht179_gdw`, `erlassUmfang180_grenze`, `strafrahmen180_wie_86`, `start180_unter_meistbot`, `aufhebung181_lesarten`, `getrennt178_beispiele`

namespace AustrianLawLean.EO.Termin177

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn ausschlussWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Zwangsverwaltung97 (Gegenstand97)
open AustrianLawLean.EO.Versteigerung133 (Einleitung133 liegenschaft238)

/-! ## Der Termin (§ 177) -/

/-- Der Versteigerungstermin einer Zwangsversteigerung: die Einleitung (`Versteigerung133.Einleitung133`: Gegenstand, Bewilligung, Zustellung, Anmerkung) und der Tag des Termins. Gemeinsamer Typ für §§ 177 bis 192; Tatsachen, keine Voreinstellungen. -/
structure Termin177 where
  /-- Die bewilligte Zwangsversteigerung. -/
  einleitung : Einleitung133
  /-- Der Tag des Versteigerungstermins. -/
  tag : KalenderTag
  deriving DecidableEq, Repr

/-- Sind die Tage des Termins möglich? Die Einleitung muss möglich sein (`Versteigerung133.Einleitung133.moeglich`), und ein Termin vor dem Tag der Bewilligung ist unmöglich.
    * Keine Stelle des Gesetzes; Baustein für unmögliche Eingaben. -/
def Termin177.moeglich (t : Termin177) : Bool :=
  t.einleitung.moeglich && decide (t.einleitung.bewilligung.val.toTag ≤ t.tag.val.toTag)

/-- Wo der Termin abgehalten wird (§ 177 Abs 1). -/
inductive Ort177 where
  /-- An der Gerichtsstelle (Satz 1). -/
  | gerichtsstelle
  /-- An dem Ort, an dem sich die Liegenschaft befindet (Satz 2). -/
  | ortDerLiegenschaft
  /-- An einem anderen Ort. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 177 Abs 1 Satz 1 und 2:** Kann der Termin an diesem Ort abgehalten werden? An der Gerichtsstelle ‚in der Regel‘ (`besteht`). Am Ort der Liegenschaft ‚aus wichtigen Gründen‘ (Wertung) ‚auf Antrag‘ (Tatsache): Befugnis (`besteht`); beim Anteil, beim Superädifikat und beim Baurecht über § 238 (`Versteigerung133.liegenschaft238`). Ohne Antrag oder an einem anderen Ort sagt Abs 1 nichts (‚in der Regel‘ und ‚kann … auf Antrag‘ sind kein Umkehrschluss). Die Öffentlichkeit (Satz 1, wie § 85 Abs 1) prüft `maengel177`.
    * @key p177/abs1/satz1
    * @key p177/abs1/satz2 -/
def ort177 (g : Gegenstand97) (o : Ort177) (antrag : Bool) (wichtigeGruende : Wertung) : Ausgang :=
  match o with
  | .gerichtsstelle => .besteht
  | .ortDerLiegenschaft => if antrag then liegenschaft238 g (folgeWenn wichtigeGruende) else .nichtGeregelt
  | .anderer => .nichtGeregelt

/-- Die Urkunden, die § 177 Abs 2 ausdrücklich (‚insbesondere‘) nennt. -/
inductive Urkunde177 where
  /-- Der Auszug aus dem Grundstücksverzeichnis. -/
  | grundstuecksverzeichnis
  /-- Das Schätzungsgutachten. -/
  | schaetzungsgutachten
  /-- Die Urkunden zum Nachweis der Bekanntmachungen und Zustellungen. -/
  | nachweise
  deriving DecidableEq, Repr

/-- Was im Termin tatsächlich geschah (§ 177 Abs 1 Satz 1, Abs 2, Abs 3 Satz 1). Tatsachen, Pflichtfelder. -/
structure Ablauf177 where
  /-- War der Termin öffentlich? -/
  oeffentlich : Bool
  /-- Welche der ausdrücklich genannten Urkunden lagen zur Einsicht auf? -/
  aufgelegt : List Urkunde177
  /-- Leitete der Richter Termin und Versteigerung? -/
  leitungDurchRichter : Bool
  deriving DecidableEq, Repr

/-- Ein Mangel des Ablaufs nach § 177. -/
inductive Mangel177 where
  /-- Der Termin war nicht öffentlich (Abs 1 Satz 1). -/
  | nichtOeffentlich
  /-- Eine ausdrücklich genannte Urkunde lag nicht auf (Abs 2). -/
  | nichtAufgelegt (u : Urkunde177)
  /-- Nicht der Richter leitete (Abs 3 Satz 1). -/
  | leitung
  deriving DecidableEq, Repr

/-- **§ 177 Abs 1 Satz 1, Abs 2 und Abs 3 Satz 1:** Welche Vorgaben des § 177 wurden nicht eingehalten? Der Termin ‚ist öffentlich‘; die Urkunden ‚sind … zur Einsicht aufzulegen‘ (für die drei ausdrücklich genannten geprüft; ob alle übrigen das Verfahren betreffenden Urkunden auflagen, ist nicht abgebildet); die Leitung ‚obliegt dem Richter‘. Eine Folge eines Mangels nennt § 177 nicht (Ordnungsvorschrift; Widerspruch und Rekurs regeln §§ 184 und 187).
    * @key p177/abs1/satz1
    * @key p177/abs2
    * @key p177/abs3/satz1 -/
def maengel177 (a : Ablauf177) : List Mangel177 :=
  (if a.oeffentlich then [] else [.nichtOeffentlich]) ++
  ([Urkunde177.grundstuecksverzeichnis, .schaetzungsgutachten, .nachweise].filter (fun u => !a.aufgelegt.contains u)).map .nichtAufgelegt ++
  (if a.leitungDurchRichter then [] else [.leitung])

/-- Wozu eine Verfügung des Richters dient (§ 177 Abs 3 Satz 2). -/
inductive Zweck177 where
  /-- Wahrung der Ruhe und Ordnung. -/
  | ruheOrdnung
  /-- Hintanhaltung unerlaubter Verabredungen. -/
  | verabredungen
  /-- Hintanhaltung von Einschüchterungen. -/
  | einschuechterungen
  /-- Hintanhaltung sonstiger Verhinderungen von Anboten. -/
  | sonstigeVerhinderung
  /-- Ein anderer Zweck. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 177 Abs 3 Satz 2 (Verfügung):** Ist der Richter befugt, die Verfügung zu treffen? Für die genannten Zwecke, soweit sie ‚nötig‘ ist (Wertung): `besteht`; für einen anderen Zweck sagt Satz 2 nichts.
    * @key p177/abs3/satz2 -/
def verfuegung177 (z : Zweck177) (noetig : Wertung) : Ausgang :=
  match z with
  | .anderer => .nichtGeregelt
  | _ => folgeWenn noetig

/-- **§ 177 Abs 3 Satz 2 (Durchsetzung):** Darf der Richter die Verfügung (Ausgang von `verfuegung177`) zwangsweise durchführen, mit Organen des öffentlichen Sicherheitsdienstes nur ‚erforderlichenfalls‘ (Wertung)? Befugte Verfügung: zwangsweise `besteht`, mit Sicherheitsdienst `besteht`, wenn erforderlich; offene Verfügung `offen`; sonst sagt Satz 2 nichts.
    * @key p177/abs3/satz2 -/
def durchsetzung177 (verfuegung : Ausgang) (mitSicherheitsdienst : Bool) (erforderlich : Wertung) : Ausgang :=
  let befugt : Wertung := match verfuegung with
    | .besteht => .ja
    | .offen => .offen
    | _ => .nein
  folgeWenn (if mitSicherheitsdienst then Wertung.und befugt erforderlich else befugt)

/-- Wer im Termin etwas vorbringt (§ 177 Abs 3 Satz 3). -/
inductive Vorbringer177 where
  /-- Ein Beteiligter. -/
  | beteiligter
  /-- Jemand anderer. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 177 Abs 3 Satz 3:** Hat der Richter über die Einwendung oder den Antrag zu entscheiden? Von einem Beteiligten ‚während der Versteigerung‘ vorgebracht (Tatsache): `besteht`; sonst sagt Satz 3 nichts. ‚unbeschadet‘: Die Entscheidung nimmt den Beteiligten nicht das Recht, später gegen den Zuschlag Widerspruch zu erheben (das regelt § 182; die Funktion liest den Widerspruch nicht).
    * @key p177/abs3/satz3 -/
def entscheidung177 (p : Vorbringer177) (waehrendVersteigerung : Bool) : Ausgang :=
  if p = .beteiligter && waehrendVersteigerung then .besteht else .nichtGeregelt

/-- **§ 177 Abs 3 Satz 2 mit der Rechtsprechung (je Sicht):** Macht eine Verabredung oder ein Umtrieb, der Mitbieter vom Bieten abhielt (Tatsache), die Versteigerung ungültig? Nach dem **Wortlaut** sagt § 177 dazu nichts (er nennt nur die Befugnis, sie hintanzuhalten): ‚nicht geregelt‘. Nach der **Rechtsprechung** (OGH RS0003029) machen sie ‚die Versteigerung nicht ungültig‘: `ausgeschlossen`. Ohne Umtrieb: ‚nicht geregelt‘.
    * @key p177/abs3/satz2 -/
def gueltigNach177 (s : Sicht5b) (umtrieb : Bool) : Ausgang :=
  if umtrieb && s = .rechtsprechung then .ausgeschlossen else .nichtGeregelt

/-- **§ 177 Abs 3 Satz 2 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p177/abs3/satz2 -/
def gueltig177 (umtrieb : Bool) : Ausgang :=
  beide5b (gueltigNach177 .wortlaut umtrieb) (gueltigNach177 .rechtsprechung umtrieb)

/-! ## Ablauf vor dem Bieten (§ 178) -/

/-- Was der Richter vor der Aufforderung zum Bieten bekannt zu geben und zu verkünden hat (§ 178 Abs 1 Z 1 bis 4, Abs 2 Satz 2). -/
inductive Z178 where
  /-- Z 1: die Höhe der öffentlichen Abgaben, deren Barzahlung verlangt wird. -/
  | z1
  /-- Z 2: die Erklärungen der Gläubiger zur Übernahme der Schuld. -/
  | z2
  /-- Z 3: inwieweit von den gesetzlichen Versteigerungsbedingungen abgewichen wird. -/
  | z3
  /-- Z 4: die Bestimmungen der §§ 86 und 180. -/
  | z4
  /-- Abs 2 Satz 2: die Reihenfolge mehrerer Liegenschaften oder Anteile. -/
  | reihenfolge
  deriving DecidableEq, Repr

/-- Ob nach § 178 Abs 1 Z 3 auch bekanntzugeben ist, dass nicht abgewichen wird (Lesart, keine Voreinstellung). -/
inductive Lesart178 where
  /-- Nur bei einer Abweichung. -/
  | nurBeiAbweichung
  /-- Immer (‚inwieweit‘ umfasst ‚gar nicht‘). -/
  | immer
  deriving DecidableEq, Repr

/-- Der Anlass des Termins für § 178 (Tatsachen, Pflichtfelder). -/
structure Anlass178 where
  /-- Wird die Barzahlung öffentlicher Abgaben verlangt (Z 1)? -/
  barzahlungVerlangt : Bool
  /-- Haben Gläubiger Erklärungen zur Übernahme der Schuld abgegeben (Z 2)? -/
  erklaerungenAbgegeben : Bool
  /-- Wird von den gesetzlichen Versteigerungsbedingungen abgewichen (Z 3)? -/
  abweichung : Bool
  /-- Gelangen mehrere Liegenschaften desselben Verpflichteten oder Anteile im selben Termin zur Versteigerung (Abs 2 Satz 2)? -/
  mehrere : Bool
  deriving DecidableEq, Repr

/-- **§ 178 Abs 1 Z 1 bis 4 und Abs 2 Satz 2 (eine Lesart):** Ist der Punkt im Termin bekanntzugeben oder zu verkünden? Z 1 bei verlangter Barzahlung, Z 2 bei abgegebenen Erklärungen, Z 3 bei einer Abweichung (Lesart `Lesart178.immer`: immer), Z 4 immer, die Reihenfolge bei mehreren Liegenschaften oder Anteilen. -/
def pflichtig178 (l : Lesart178) (a : Anlass178) : Z178 → Bool
  | .z1 => a.barzahlungVerlangt
  | .z2 => a.erklaerungenAbgegeben
  | .z3 => a.abweichung || l = .immer
  | .z4 => true
  | .reihenfolge => a.mehrere

/-- **§ 178 Abs 1 und Abs 2 Satz 2 (eine Lesart):** Welche Punkte fehlen, gemessen an den tatsächlich bekannt gegebenen?
    * @key p178/abs1/satz1
    * @key p178/abs1/z1
    * @key p178/abs1/z2
    * @key p178/abs1/z3
    * @key p178/abs1/z4
    * @key p178/abs2/satz2 -/
def fehlend178 (l : Lesart178) (a : Anlass178) (bekanntgegeben : List Z178) : List Z178 :=
  [Z178.z1, .z2, .z3, .z4, .reihenfolge].filter (fun z => pflichtig178 l a z && !bekanntgegeben.contains z)

/-- **§ 178 Abs 3 (eine Lesart):** ‚Hierauf wird zum Bieten aufgefordert‘: Ist alles bekannt gegeben und verkündet (`fehlend178` leer), `besteht`. Fehlt etwas, sagt § 178 nicht, dass nicht aufgefordert werden darf (Ordnungsvorschrift ohne Folge; ‚nicht geregelt‘).
    * @key p178/abs3 -/
def aufforderungNach178 (l : Lesart178) (a : Anlass178) (bekanntgegeben : List Z178) : Ausgang :=
  if (fehlend178 l a bekanntgegeben).isEmpty then .besteht else .nichtGeregelt

/-- **§ 178 Abs 3 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p178/abs3 -/
def aufforderung178 (a : Anlass178) (bekanntgegeben : List Z178) : Ausgang :=
  beide5b (aufforderungNach178 .nurBeiAbweichung a bekanntgegeben) (aufforderungNach178 .immer a bekanntgegeben)

/-- Worüber Aufklärung erbeten wird (§ 178 Abs 2 Satz 1). -/
inductive Thema178 where
  /-- Die Versteigerungsbedingungen. -/
  | versteigerungsbedingungen
  /-- Die Beträge der auf der Liegenschaft sichergestellten Forderungen. -/
  | forderungen
  /-- Die vom Ersteher zu übernehmenden Lasten. -/
  | lasten
  /-- Sonstige die Liegenschaft betreffende Verhältnisse. -/
  | sonstigeVerhaeltnisse
  /-- Etwas anderes. -/
  | anderes
  deriving DecidableEq, Repr

/-- Worauf sich ‚sofern diese aus den Akten zu entnehmen sind‘ bezieht (Lesart, keine Voreinstellung). -/
inductive Bezug178 where
  /-- Auf alle Gegenstände der Aufklärung. -/
  | alle
  /-- Nur auf die sonstigen Verhältnisse. -/
  | nurSonstige
  deriving DecidableEq, Repr

/-- **§ 178 Abs 2 Satz 1 (eine Lesart):** Hat der Richter die erbetene Aufklärung zu geben? Nur ‚auf Befragen‘ (Tatsache; sonst sagt Satz 1 nichts). Zu den vier genannten Gegenständen `besteht`, soweit sie aus den Akten zu entnehmen sind (Wertung; nach `Bezug178.nurSonstige` gilt dieser Vorbehalt nur für die sonstigen Verhältnisse); andere Gegenstände: nicht geregelt. Alle Gegenstände betreffen die Liegenschaft: beim Anteil, beim Superädifikat und beim Baurecht über § 238 (`Versteigerung133.liegenschaft238`).
    * @key p178/abs2/satz1 -/
def aufklaerungNach178 (b : Bezug178) (g : Gegenstand97) (befragt : Bool) (t : Thema178) (ausAkten : Wertung) : Ausgang :=
  if !befragt then .nichtGeregelt
  else match t with
    | .anderes => .nichtGeregelt
    | .sonstigeVerhaeltnisse => liegenschaft238 g (folgeWenn ausAkten)
    | _ => liegenschaft238 g (if b = .alle then folgeWenn ausAkten else .besteht)

/-- **§ 178 Abs 2 Satz 1 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p178/abs2/satz1 -/
def aufklaerung178 (g : Gegenstand97) (befragt : Bool) (t : Thema178) (ausAkten : Wertung) : Ausgang :=
  beide5b (aufklaerungNach178 .alle g befragt t ausAkten) (aufklaerungNach178 .nurSonstige g befragt t ausAkten)

/-- **§ 178 Abs 2 Satz 2 mit der Rechtsprechung (je Sicht):** Sind die Grundbuchskörper (Zahl, Tatsache) getrennt zu versteigern? Nach dem **Wortlaut** verlangt Satz 2 nur, die Reihenfolge zu verkünden (‚nicht geregelt‘). Nach der **Rechtsprechung** (OGH RS0029521) sind mehrere Grundbuchskörper ‚nach dem Gesetz getrennt zu versteigern‘, auch als wirtschaftliche Einheit: `besteht`, außer das gemeinsame Ausbieten ist nach § 146 Abs 1 Z 2 festgelegt (Ausgang der Festlegung, etwa `Schaetzung140.festlegung146`: `besteht` hebt die Pflicht auf, `offen` macht sie `offen`; **Folgerung** aus RS0029499). Ein Grundbuchskörper: ‚nicht geregelt‘. Kein Grundbuchskörper: `none`.
    * @key p178/abs2/satz2 -/
def getrenntNach178 (s : Sicht5b) (koerper : Nat) (festlegung146 : Ausgang) : Option Ausgang :=
  if koerper = 0 then none
  else if koerper = 1 || s = .wortlaut then some .nichtGeregelt
  else some (match festlegung146 with
    | .besteht => .nichtGeregelt
    | .offen => .offen
    | _ => .besteht)

/-- **§ 178 Abs 2 Satz 2 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p178/abs2/satz2 -/
def getrennt178 (koerper : Nat) (festlegung146 : Ausgang) : Option Ausgang :=
  match getrenntNach178 .wortlaut koerper festlegung146, getrenntNach178 .rechtsprechung koerper festlegung146 with
  | some a, some b => some (beide5b a b)
  | _, _ => none

/-! ## Bietgebote (§ 180 Abs 1) -/

/-- Ist die Folge der Bietgebote (in Cent, in der Reihenfolge ihrer Abgabe) gültig? Jedes Gebot über null Cent und höher als das vorangehende (jedes neue Gebot überbietet). Eine leere Folge ist gültig, hat aber kein Meistbot.
    * Keine Stelle des Gesetzes; Baustein für unmögliche Eingaben. -/
def steigend177 : List Nat → Bool
  | [] => true
  | [a] => decide (0 < a)
  | a :: b :: r => decide (0 < a) && decide (a < b) && steigend177 (b :: r)

/-- Das Meistbot: das letzte Gebot einer gültigen Folge. Keine Gebote oder eine ungültige Folge: `none`.
    * Keine Stelle des Gesetzes; Baustein für §§ 180 und 183 (‚Meistbietender‘, ‚Meistbot‘). -/
def meistbot177 (gebote : List Nat) : Option Nat :=
  if steigend177 gebote then gebote.getLast? else none

/-- Wovon die Versteigerung nach § 180 Abs 1 Satz 2 ausgeht. -/
inductive Start180 where
  /-- Vom Bietgebot, das dem des Meistbietenden vorangeht. -/
  | gebot (betrag : Nat)
  /-- Es gibt kein vorangehendes Bietgebot; der Text sagt nicht, wovon dann auszugehen ist. -/
  | ohneVorangehendes
  deriving DecidableEq, Repr

/-- Das vorletzte Gebot einer Folge (`none` bei weniger als zwei Geboten).
    * Keine Stelle des Gesetzes; Baustein für § 180 Abs 1 Satz 2. -/
def vorletztes177 : List Nat → Option Nat
  | [] => none
  | [_] => none
  | [a, _] => some a
  | _ :: b :: c :: r => vorletztes177 (b :: c :: r)

/-- **§ 180 Abs 1 Satz 2 (Ausgangspunkt):** Von welchem Gebot ist die Versteigerung weiterzuführen? ‚ausgehend von dem dem Bietgebot des Meistbietenden vorangehenden Bietgebot‘: das vorletzte Gebot (`vorletztes177`); nur ein Gebot: `Start180.ohneVorangehendes`. Keine Gebote oder ungültige Folge: `none`.
    * @key p180/abs1/satz2 -/
def start180 (gebote : List Nat) : Option Start180 :=
  if !steigend177 gebote || gebote.isEmpty then none
  else match vorletztes177 gebote with
    | some v => some (.gebot v)
    | none => some .ohneVorangehendes

/-! ## Vadium (§ 179) -/

/-- Wer als Meistbietender das Vadium leisten müsste (§ 179 Abs 2). -/
inductive Bieter179 where
  /-- Eine Person, die namens des Staates oder eines Landes bietet. -/
  | staatOderLand
  /-- Eine Person, die namens einer unter staatlicher oder Landesverwaltung stehenden Anstalt bietet; das Feld sagt, ob sie die Bestätigung der zuständigen Behörde vorlegt. -/
  | anstalt (bestaetigungVorgelegt : Bool)
  /-- Jeder andere Bieter. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Ist der Bieter nach § 179 Abs 2 befreit? Staat und Land immer, die Anstalt mit vorgelegter Bestätigung.
    * Keine eigene Stelle; Baustein für § 179 Abs 2 Satz 1. -/
def befreit179 : Bieter179 → Bool
  | .staatOderLand => true
  | .anstalt b => b
  | .sonstiger => false

/-- **§ 179 Abs 2 Satz 1:** Hat der Bieter eine Sicherheitsleistung zu erlegen? Befreite ‚haben keine Sicherheitsleistung zu erlegen‘ (`ausgeschlossen`); die anderen haben sie zu leisten (Abs 1 Satz 1 ‚Die zu leistende Sicherheit‘, mit § 180 Abs 1: `besteht`). Die Anstalt ohne Bestätigung ist nicht befreit.
    * @key p179/abs2/satz1 -/
def pflicht179 (b : Bieter179) : Ausgang :=
  if befreit179 b then .ausgeschlossen else .besteht

/-- **§ 179 Abs 1 Satz 1:** Reicht ein Betrag (Cent) als Sicherheit beim Schätzwert (Cent)? ‚10% des Schätzwerts, zumindest jedoch 1 000 Euro‘: das Zehnfache des Betrags mindestens der Schätzwert und der Betrag mindestens 100 000 Cent (ohne Rundung).
    * @key p179/abs1/satz1 -/
def reicht179 (schaetzwert betrag : Nat) : Bool :=
  decide (schaetzwert ≤ 10 * betrag) && decide (100000 ≤ betrag)

/-- **§ 179 Abs 1 Satz 1:** Die Höhe des Vadiums in Cent: das auf ganze Cent aufgerundete Zehntel des Schätzwerts, mindestens 100 000 Cent. Der kleinste Betrag, der reicht (`reicht179_gdw`).
    * @key p179/abs1/satz1 -/
def hoehe179 (schaetzwert : Nat) : Nat :=
  max ((schaetzwert + 9) / 10) 100000

/-- Art der Sparurkunde (§ 179 Abs 1 Satz 2 und 3). -/
inductive Sparurkunde179 where
  /-- Eine Sparurkunde ohne Losungswort und nicht auf einen Namen. -/
  | einfach
  /-- Eine durch Losungswort gesicherte Sparurkunde. -/
  | losungswort
  /-- Eine auf den Namen des nach § 40 Abs 1 BWG identifizierten Kunden lautende Sparurkunde. -/
  | namen
  deriving DecidableEq, Repr

/-- Was als Sicherheit erlegt wird (Beträge in Cent). -/
inductive Sicherheit179 where
  /-- Eine Sparurkunde mit ihrem Betrag. -/
  | sparurkunde (art : Sparurkunde179) (betrag : Nat)
  /-- Etwas anderes (Bargeld, Garantie, andere Wertpapiere) mit seinem Wert. -/
  | andere (betrag : Nat)
  deriving DecidableEq, Repr

/-- **§ 179 Abs 1 Satz 2 und 3:** Ist die Sache als Sicherheitsleistung geeignet? ‚nur Sparurkunden‘: jede Sparurkunde, auch mit Losungswort oder auf den Namen (`besteht`); etwas anderes `ausgeschlossen`.
    * @key p179/abs1/satz2
    * @key p179/abs1/satz3 -/
def geeignet179 : Sicherheit179 → Ausgang
  | .sparurkunde _ _ => .besteht
  | .andere _ => .ausgeschlossen

/-- **§ 179 Abs 1 Satz 4 und 5:** Was gilt für die Verfügung über die Sparurkunde? Bei Losungswort ‚kann‘ das Gericht ohne Angabe des Losungsworts verfügen (`besteht`); bei der Sparurkunde auf den Namen ist das Versteigerungsprotokoll oder ein Beschluss mit den Angaben nach § 194 Abs 1 Z 3 vorzulegen (`besteht`); sonst sagen die Sätze nichts.
    * @key p179/abs1/satz4
    * @key p179/abs1/satz5 -/
def verfuegung179 : Sparurkunde179 → Ausgang
  | .losungswort => .besteht
  | .namen => .besteht
  | .einfach => .nichtGeregelt

/-! ## Erlag, Erlass und Verwahrung (§ 180) -/

/-- Das Vadium des Meistbietenden: wer er ist, der Schätzwert (Cent), der nach § 180 Abs 2a erlassene Betrag (Cent; null, wenn nichts erlassen ist) und was er erlegt hat (`none`: nichts). Gemeinsamer Typ für §§ 180 bis 188; Tatsachen, keine Voreinstellungen. -/
structure Vadium180 where
  /-- Der Meistbietende. -/
  bieter : Bieter179
  /-- Der Schätzwert in Cent. -/
  schaetzwert : Nat
  /-- Der erlassene Betrag in Cent. -/
  erlassen : Nat
  /-- Die erlegte Sicherheit. -/
  erlegt : Option Sicherheit179
  deriving DecidableEq, Repr

/-- **§ 179 Abs 1 und 2, § 180 Abs 1 und 2a:** Fehlt kein Vadium? Befreite Bieter: `true`. Sonst reicht die erlegte Sparurkunde zusammen mit dem Erlass für die Höhe (`hoehe179`); eine andere Sache zählt nicht (`geeignet179`). Mehr erlassen als das Vadium: unmöglich, `none`.
    * @key p179/abs1/satz1
    * @key p180/abs1/satz1 -/
def erlagGenuegt180 (v : Vadium180) : Option Bool :=
  let h := hoehe179 v.schaetzwert
  if h < v.erlassen then none
  else if befreit179 v.bieter then some true
  else match v.erlegt with
    | some (.sparurkunde _ b) => some (decide (h ≤ b + v.erlassen))
    | _ => some (decide (h ≤ v.erlassen))

/-- **§ 180 Abs 1 Satz 1:** Ist der Meistbietende zum Erlag aufzufordern? Muss er etwas erlegen (nicht befreit, nicht ganz erlassen): `besteht`; sonst sagt Satz 1 nichts. Mehr erlassen als das Vadium: `none`.
    * @key p180/abs1/satz1 -/
def aufforderung180 (v : Vadium180) : Option Ausgang :=
  let h := hoehe179 v.schaetzwert
  if h < v.erlassen then none
  else if befreit179 v.bieter || h = v.erlassen then some .nichtGeregelt
  else some .besteht

/-- **§ 180 Abs 1 Satz 2 (Pflicht):** Ist die Versteigerung vom vorangehenden Gebot (`start180`) weiterzuführen und über den Meistbietenden eine Ordnungsstrafe zu verhängen? Wenn er ‚nicht unverzüglich‘ erlegt: fehlt das Vadium (`erlagGenuegt180`), `besteht`; ist es erlegt, entscheidet die Wertung, ob unverzüglich (nicht unverzüglich `besteht`, offen `offen`, unverzüglich ‚nicht geregelt‘). Muss er nichts erlegen: ‚nicht geregelt‘. Die Höhe der Strafe prüft `strafrahmen180`. Mehr erlassen als das Vadium: `none`.
    * @key p180/abs1/satz2 -/
def nichterlag180 (v : Vadium180) (unverzueglich : Wertung) : Option Ausgang :=
  match aufforderung180 v, erlagGenuegt180 v with
  | some .besteht, some g => some (folgeWenn (Wertung.nicht (if g then unverzueglich else .nein)))
  | some a, some _ => some a
  | _, _ => none

/-- **§ 180 Abs 1 Satz 2 (Rahmen):** Ist eine Ordnungsstrafe in dieser Höhe (Cent) zulässig? ‚bis zu 10 000 Euro‘: bis 1 000 000 Cent `besteht` (die Bemessung bleibt Ermessen), darüber `ausgeschlossen`. Null Cent: keine Strafe, `none`.
    * @key p180/abs1/satz2 -/
def strafrahmen180 (betrag : Nat) : Option Ausgang :=
  if betrag = 0 then none
  else if 1000000 < betrag then some .ausgeschlossen
  else some .besteht

/-- **§ 180 Abs 2:** Ist das erlegte Vadium in gerichtlicher Verwahrung zu halten? Erlegt (Tatsache) und weder das Meistbot vollständig erlegt noch der Zuschlag rechtskräftig versagt: `besteht`; danach sagt Abs 2 nichts mehr (die Rückgabe regelt § 188 Abs 1). Nichts erlegt: nicht geregelt. Beides zugleich (Meistbot erlegt und Zuschlag versagt) ist unmöglich: `none`.
    * @key p180/abs2 -/
def verwahrung180 (erlegt meistbotErlegt versagtRechtskraeftig : Bool) : Option Ausgang :=
  if !erlegt then some .nichtGeregelt
  else if meistbotErlegt && versagtRechtskraeftig then none
  else if meistbotErlegt || versagtRechtskraeftig then some .nichtGeregelt
  else some .besteht

/-- **§ 180 Abs 2a (Pflicht):** Ist dem Meistbietenden die Verpflichtung zum Erlag (teilweise) zu erlassen? Haftet für ihn auf der versteigerten Liegenschaft ein Pfandrecht (die voraussichtliche Deckung seiner Forderung für das Vadium in Cent; `none`: kein Pfandrecht), beantragt er es im Termin (Tatsache) und bietet die Forderung voraussichtlich Deckung (über null Cent): `besteht`; beim Anteil, beim Superädifikat und beim Baurecht über § 238 (`Versteigerung133.liegenschaft238`). Sonst sagt Abs 2a nichts. Den Umfang rechnet `erlassUmfang180`.
    * @key p180/abs2a -/
def erlass180 (g : Gegenstand97) (deckung : Option Nat) (antrag : Bool) : Ausgang :=
  match deckung with
  | some d => if antrag && decide (0 < d) then liegenschaft238 g .besteht else .nichtGeregelt
  | none => .nichtGeregelt

/-- **§ 180 Abs 2a (Umfang):** ‚in dem Umfang, in dem die pfandrechtlich sichergestellte Forderung für das Vadium voraussichtlich Deckung bietet‘: die voraussichtliche Deckung, höchstens das Vadium (`hoehe179`).
    * @key p180/abs2a -/
def erlassUmfang180 (schaetzwert deckung : Nat) : Nat :=
  min deckung (hoehe179 schaetzwert)

/-- **§ 180 Abs 2a:** Was nach dem Erlass noch zu erlegen ist (Cent). Mehr erlassen als das Vadium ist unmöglich: `none`.
    * @key p180/abs2a -/
def rest180 (schaetzwert erlassen : Nat) : Option Nat :=
  if hoehe179 schaetzwert < erlassen then none else some (hoehe179 schaetzwert - erlassen)

/-- **§ 180 Abs 3 Satz 1:** Ist dem Ersteher die Veräußerung, Belastung oder Verpfändung der bücherlich sichergestellten Forderung zu untersagen und das Verbot von Amts wegen anzumerken? ‚Insoweit … erlassen‘: bei einem Erlass über null Cent `besteht` (im Umfang des Erlasses), beim Anteil, beim Superädifikat und beim Baurecht über § 238 (Grundbuch, `Versteigerung133.liegenschaft238`); ohne Erlass sagt Satz 1 nichts.
    * @key p180/abs3/satz1 -/
def verbot180 (g : Gegenstand97) (erlassen : Nat) : Ausgang :=
  if 0 < erlassen then liegenschaft238 g .besteht else .nichtGeregelt

/-- **§ 180 Abs 3 Satz 2:** Kann eine Eintragung gegen den Ersteher (Rang, Zeitpunkt des Einlangens) die Verwendung der Forderung zur Befriedigung der Ansprüche aus der Versteigerung hindern? Nach der Anmerkung des Verbots erwirkt (`GBG.Rangordnung.geht_vor`): ‚nicht hindern‘ (`ausgeschlossen`); im selben Zeitpunkt ist die Reihenfolge nicht bekannt (`offen`); vorher sagt Satz 2 nichts.
    * @key p180/abs3/satz2 -/
def eintragung180 (anmerkung eintragung : Nat) : Ausgang :=
  if GBG.Rangordnung.geht_vor anmerkung eintragung then .ausgeschlossen
  else if GBG.Rangordnung.gleicherRang anmerkung eintragung then .offen
  else .nichtGeregelt

/-! ## Aufhebung des Verbots und Pfandhaftung (§ 181) -/

/-- Was ‚Erlag des Vadiums (§ 179 Abs. 1)‘ in § 181 Abs 1 verlangt (Lesart, keine Voreinstellung). -/
inductive Lesart181 where
  /-- Das ganze Vadium (`hoehe179`). -/
  | ganzesVadium
  /-- Den erlassenen Teil. -/
  | erlassenerTeil
  deriving DecidableEq, Repr

/-- **§ 181 Abs 1 (eine Lesart):** Kann der Ersteher durch den nachträglichen Erlag die Aufhebung des Verbots und die Löschung der Anmerkung erwirken? Nur ‚im Fall des § 180 Abs. 3‘ (Erlass über null Cent; sonst nicht geregelt). ‚jederzeit‘: kein Zeitpunkt wird gelesen. Die Sicherheit muss nach § 179 Abs 1 geeignet sein (sonst `ausgeschlossen`, `geeignet179`); eine Sparurkunde im verlangten Betrag (`Lesart181`): `besteht`, darunter nicht geregelt. Mehr erlassen als das Vadium: `none`.
    * @key p181/abs1 -/
def aufhebungNach181 (l : Lesart181) (schaetzwert erlassen : Nat) (nachtraeglich : Sicherheit179) : Option Ausgang :=
  let h := hoehe179 schaetzwert
  if h < erlassen then none
  else if erlassen = 0 then some .nichtGeregelt
  else match nachtraeglich with
    | .andere _ => some (geeignet179 nachtraeglich)
    | .sparurkunde _ b =>
      let verlangt := if l = .ganzesVadium then h else erlassen
      some (if verlangt ≤ b then .besteht else .nichtGeregelt)

/-- **§ 181 Abs 1 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p181/abs1 -/
def aufhebung181 (schaetzwert erlassen : Nat) (nachtraeglich : Sicherheit179) : Option Ausgang :=
  match aufhebungNach181 .ganzesVadium schaetzwert erlassen nachtraeglich, aufhebungNach181 .erlassenerTeil schaetzwert erlassen nachtraeglich with
  | some a, some b => some (beide5b a b)
  | _, _ => none

/-- **§ 181 Abs 2:** Haftet die bei Gericht verwahrte Sicherheit des Erstehers am Tag als Pfand für die Ansprüche aus der Versteigerung? ‚von der Zeit ihrer Übergabe‘: ab dem Tag der Übergabe (Tatsache) `besteht`; vorher oder ohne Übergabe sagt Abs 2 nichts.
    * @key p181/abs2 -/
def pfand181 (uebergabe : Option KalenderTag) (tag : KalenderTag) : Ausgang :=
  match uebergabe with
  | some u => if u.val.toTag ≤ tag.val.toTag then .besteht else .nichtGeregelt
  | none => .nichtGeregelt

/-! ## Sätze -/

/-- Musterfall: Termin am 14. 12. 2026 in der Zwangsversteigerung aus `Versteigerung133.musterEinleitung133` (bewilligt am 1. 12. 2026). -/
def musterTermin177 : Termin177 :=
  { einleitung := Versteigerung133.musterEinleitung133, tag := kt 2026 12 14 }

/-- **Möglicher Termin:** am 14. 12. 2026 und am Tag der Bewilligung möglich, am 30. 11. 2026 (vor der Bewilligung) unmöglich. -/
theorem termin177_moeglich :
    musterTermin177.moeglich = true ∧
    { musterTermin177 with tag := kt 2026 12 1 }.moeglich = true ∧
    { musterTermin177 with tag := kt 2026 11 30 }.moeglich = false := by decide +kernel

/-- **§ 177 Abs 1:** Gerichtsstelle immer; Ort der Liegenschaft auf Antrag aus wichtigen Gründen, Gründe offen `offen`, ohne Gründe oder ohne Antrag ‚nicht geregelt‘; beim Anteil und beim Superädifikat `offen` (§ 238); ein anderer Ort ‚nicht geregelt‘. -/
theorem ort177_beispiele :
    ort177 .liegenschaft .gerichtsstelle false .nein = .besteht ∧
    ort177 .liegenschaft .ortDerLiegenschaft true .ja = .besteht ∧
    ort177 .liegenschaft .ortDerLiegenschaft true .offen = .offen ∧
    ort177 .liegenschaft .ortDerLiegenschaft true .nein = .nichtGeregelt ∧
    ort177 .liegenschaft .ortDerLiegenschaft false .ja = .nichtGeregelt ∧
    ort177 (.anteil false) .ortDerLiegenschaft true .ja = .offen ∧
    ort177 .superaedifikat .ortDerLiegenschaft true .ja = .offen ∧
    ort177 .liegenschaft .anderer true .ja = .nichtGeregelt := by decide

/-- **§ 177 Abs 1 Satz 1, Abs 2, Abs 3 Satz 1:** Ein öffentlicher, vom Richter geleiteter Termin mit allen drei Urkunden ist ohne Mangel; ein nicht öffentlicher ohne Schätzungsgutachten und ohne Richter hat drei Mängel. -/
theorem maengel177_beispiele :
    maengel177 ⟨true, [.grundstuecksverzeichnis, .schaetzungsgutachten, .nachweise], true⟩ = [] ∧
    maengel177 ⟨false, [.grundstuecksverzeichnis, .nachweise], false⟩ =
      [.nichtOeffentlich, .nichtAufgelegt .schaetzungsgutachten, .leitung] ∧
    maengel177 ⟨true, [.schaetzungsgutachten], true⟩ =
      [.nichtAufgelegt .grundstuecksverzeichnis, .nichtAufgelegt .nachweise] := by decide

/-- **§ 177 Abs 3 Satz 2 und 3:** Verfügung zur Ruhe und Ordnung, wenn nötig; zu einem anderen Zweck ‚nicht geregelt‘. Zwangsweise Durchführung einer befugten Verfügung; mit dem Sicherheitsdienst nur, wenn erforderlich; eine offene Verfügung bleibt `offen`. Einwendung eines Beteiligten während der Versteigerung: zu entscheiden; vor der Versteigerung oder von anderen ‚nicht geregelt‘. -/
theorem verfuegung177_beispiele :
    verfuegung177 .ruheOrdnung .ja = .besteht ∧ verfuegung177 .verabredungen .offen = .offen ∧
    verfuegung177 .einschuechterungen .nein = .nichtGeregelt ∧ verfuegung177 .anderer .ja = .nichtGeregelt ∧
    durchsetzung177 .besteht false .nein = .besteht ∧ durchsetzung177 .besteht true .nein = .nichtGeregelt ∧
    durchsetzung177 .besteht true .ja = .besteht ∧ durchsetzung177 .offen false .ja = .offen ∧
    durchsetzung177 .nichtGeregelt false .ja = .nichtGeregelt ∧
    entscheidung177 .beteiligter true = .besteht ∧ entscheidung177 .beteiligter false = .nichtGeregelt ∧
    entscheidung177 .anderer true = .nichtGeregelt := by decide

/-- **Spannung (RS0003029):** Ein Umtrieb macht die Versteigerung nach der Rechtsprechung nicht ungültig, der Wortlaut sagt nichts, beide zusammen `offen`; ohne Umtrieb in beiden Sichten ‚nicht geregelt‘. -/
theorem gueltig177_beispiele :
    gueltigNach177 .wortlaut true = .nichtGeregelt ∧ gueltigNach177 .rechtsprechung true = .ausgeschlossen ∧
    gueltig177 true = .offen ∧ gueltig177 false = .nichtGeregelt := by decide

/-- Musteranlass: Barzahlung verlangt, Erklärungen abgegeben, keine Abweichung, eine Liegenschaft. -/
def musterAnlass178 : Anlass178 := ⟨true, true, false, false⟩

/-- **§ 178 Abs 1 und 3:** Ohne Abweichung sind Z 1, 2 und 4 bekanntzugeben; ob auch Z 3, hängt an der Lesart (`aufforderung178`: `offen` ohne Z 3). Mit allen Punkten ist aufzufordern; fehlt Z 4, ‚nicht geregelt‘. Bei mehreren Liegenschaften ist die Reihenfolge zu verkünden. -/
theorem aufforderung178_beispiele :
    fehlend178 .nurBeiAbweichung musterAnlass178 [.z1, .z2, .z4] = [] ∧
    fehlend178 .immer musterAnlass178 [.z1, .z2, .z4] = [.z3] ∧
    aufforderung178 musterAnlass178 [.z1, .z2, .z4] = .offen ∧
    aufforderung178 musterAnlass178 [.z1, .z2, .z3, .z4] = .besteht ∧
    aufforderung178 musterAnlass178 [.z1, .z2, .z3] = .nichtGeregelt ∧
    fehlend178 .nurBeiAbweichung ⟨false, false, true, true⟩ [.z4] = [.z3, .reihenfolge] ∧
    aufforderung178 ⟨false, false, false, false⟩ [.z3, .z4] = .besteht := by decide

/-- **§ 178 Abs 2 Satz 1:** Auf Befragen über die Lasten: aus den Akten zu entnehmen `besteht`; nicht aus den Akten nach der einen Lesart ‚nicht geregelt‘, nach der anderen `besteht`, zusammen `offen`; sonstige Verhältnisse nur aus den Akten; ohne Befragen ‚nicht geregelt‘; beim Anteil `offen` (§ 238). -/
theorem aufklaerung178_beispiele :
    aufklaerung178 .liegenschaft true .lasten .ja = .besteht ∧
    aufklaerungNach178 .alle .liegenschaft true .lasten .nein = .nichtGeregelt ∧
    aufklaerungNach178 .nurSonstige .liegenschaft true .lasten .nein = .besteht ∧
    aufklaerung178 .liegenschaft true .lasten .nein = .offen ∧
    aufklaerung178 .liegenschaft true .sonstigeVerhaeltnisse .nein = .nichtGeregelt ∧
    aufklaerung178 .liegenschaft true .sonstigeVerhaeltnisse .ja = .besteht ∧
    aufklaerung178 .liegenschaft false .lasten .ja = .nichtGeregelt ∧
    aufklaerung178 .liegenschaft true .anderes .ja = .nichtGeregelt ∧
    aufklaerung178 (.anteil true) true .versteigerungsbedingungen .ja = .offen := by decide

/-- **Spannung (RS0029521):** Drei Grundbuchskörper ohne Festlegung: nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung getrennt zu versteigern, zusammen `offen`; mit Festlegung nach § 146 Abs 1 Z 2 (`Schaetzung140.festlegung146`, Antrag und höherer Erlös) in beiden Sichten ‚nicht geregelt‘; Festlegung offen: `offen`. Ein Grundbuchskörper: ‚nicht geregelt‘; keiner: `none`. -/
theorem getrennt178_beispiele :
    getrenntNach178 .wortlaut 3 .nichtGeregelt = some .nichtGeregelt ∧
    getrenntNach178 .rechtsprechung 3 .nichtGeregelt = some .besteht ∧
    getrennt178 3 .nichtGeregelt = some .offen ∧
    getrennt178 3 (Schaetzung140.festlegung146 .z2 .ja .nein .ja .nein) = some .nichtGeregelt ∧
    getrenntNach178 .rechtsprechung 3 (Schaetzung140.festlegung146 .z2 .ja .nein .offen .nein) = some .offen ∧
    getrenntNach178 .rechtsprechung 2 .ausgeschlossen = some .besteht ∧
    getrennt178 1 .nichtGeregelt = some .nichtGeregelt ∧
    getrennt178 0 .nichtGeregelt = none := by decide

/-- **Meistbot:** Gebote 100, 200, 350: Meistbot 350, weiter ab 200; ein Gebot: ohne vorangehendes; fallende oder leere Folge und ein Gebot von null Cent: `none`. -/
theorem meistbot177_beispiele :
    meistbot177 [100, 200, 350] = some 350 ∧ start180 [100, 200, 350] = some (.gebot 200) ∧
    meistbot177 [100] = some 100 ∧ start180 [100] = some .ohneVorangehendes ∧
    meistbot177 [100, 100] = none ∧ start180 [200, 100] = none ∧
    meistbot177 [] = none ∧ start180 [] = none ∧ meistbot177 [0, 5] = none := by decide

/-- Hilfssatz: In einer gültigen Folge liegt das vorletzte Gebot unter dem letzten. -/
theorem vorletztes177_lt : ∀ (l : List Nat) (v m : Nat), steigend177 l = true → vorletztes177 l = some v →
    l.getLast? = some m → v < m
  | [], _, _, _, hv, _ => by simp [vorletztes177] at hv
  | [_], _, _, _, hv, _ => by simp [vorletztes177] at hv
  | [a, b], v, m, hs, hv, hm => by
    simp [steigend177, vorletztes177] at hs hv hm
    omega
  | a :: b :: c :: r, v, m, hs, hv, hm => by
    have h2 : steigend177 (b :: c :: r) = true := by
      simp only [steigend177, Bool.and_eq_true, decide_eq_true_eq] at hs ⊢; exact hs.2
    exact vorletztes177_lt (b :: c :: r) v m h2 (by simpa [vorletztes177] using hv)
      (by simpa [List.getLast?_cons_cons] using hm)

/-- **Satz (§ 180 Abs 1 Satz 2, für alle Folgen):** Geht die Versteigerung von einem vorangehenden Gebot aus, liegt es unter dem Meistbot. -/
theorem start180_unter_meistbot (gebote : List Nat) (m v : Nat) (hm : meistbot177 gebote = some m)
    (hs : start180 gebote = some (.gebot v)) : v < m := by
  unfold meistbot177 at hm
  unfold start180 at hs
  by_cases h : steigend177 gebote = true
  · simp only [h, Bool.not_true, Bool.false_or] at hs
    by_cases he : gebote.isEmpty = true
    · simp [he] at hs
    · simp only [he, Bool.false_eq_true, ite_false] at hs
      simp only [h, ite_true] at hm
      cases hv : vorletztes177 gebote with
      | none => simp [hv] at hs
      | some w =>
        simp [hv] at hs
        subst hs
        exact vorletztes177_lt gebote w m h hv hm
  · simp [h] at hm

/-- **Satz (§ 179 Abs 1 Satz 1, für alle Beträge):** Ein Betrag reicht genau dann, wenn er mindestens die Höhe des Vadiums (`hoehe179`) erreicht. -/
theorem reicht179_gdw (schaetzwert betrag : Nat) : reicht179 schaetzwert betrag = true ↔ hoehe179 schaetzwert ≤ betrag := by
  simp only [reicht179, hoehe179, Bool.and_eq_true, decide_eq_true_eq, Nat.max_le]
  omega

/-- **§ 179 Abs 1 Satz 1, Grenzen:** Schätzwert 9 999 999 Cent: Vadium 1 000 000 Cent (aufgerundet), 999 999 Cent reichen nicht; Schätzwert 10 000 000 Cent: genau 1 000 000 Cent; kleiner Schätzwert 500 000 Cent: Mindestbetrag 100 000 Cent, 99 999 Cent reichen nicht. -/
theorem hoehe179_grenzen :
    hoehe179 9999999 = 1000000 ∧ reicht179 9999999 1000000 = true ∧ reicht179 9999999 999999 = false ∧
    hoehe179 10000000 = 1000000 ∧ hoehe179 10000001 = 1000001 ∧
    hoehe179 500000 = 100000 ∧ reicht179 500000 100000 = true ∧ reicht179 500000 99999 = false ∧
    hoehe179 1000000 = 100000 ∧ hoehe179 1000010 = 100001 := by decide

/-- **§ 179:** Staat und Land und die Anstalt mit Bestätigung erlegen nichts; die Anstalt ohne Bestätigung und andere Bieter schon. Jede Sparurkunde ist geeignet, Bargeld nicht. Verfügung ohne Losungswort und Vorlage bei der Namenssparurkunde. -/
theorem vadium179_beispiele :
    pflicht179 .staatOderLand = .ausgeschlossen ∧ pflicht179 (.anstalt true) = .ausgeschlossen ∧
    pflicht179 (.anstalt false) = .besteht ∧ pflicht179 .sonstiger = .besteht ∧
    geeignet179 (.sparurkunde .namen 100000) = .besteht ∧ geeignet179 (.sparurkunde .einfach 1) = .besteht ∧
    geeignet179 (.andere 5000000) = .ausgeschlossen ∧
    verfuegung179 .losungswort = .besteht ∧ verfuegung179 .namen = .besteht ∧ verfuegung179 .einfach = .nichtGeregelt := by decide

/-- Musterfall: ein Bieter, Schätzwert 300 000 Euro (Vadium 30 000 Euro), nichts erlassen, Sparurkunde über 30 000 Euro erlegt. -/
def musterVadium180 : Vadium180 := ⟨.sonstiger, 30000000, 0, some (.sparurkunde .losungswort 3000000)⟩

/-- **§ 180 Abs 1 und 2a:** Sparurkunde über das ganze Vadium: genügt; ein Cent zu wenig: nicht; mit einem Erlass von 1 000 Euro genügen 29 000 Euro; Bargeld genügt nicht; der Staat ohne Erlag genügt; mehr erlassen als das Vadium: `none`. Aufforderung beim gewöhnlichen Bieter, nicht beim Staat und nicht bei ganzem Erlass. -/
theorem erlag180_beispiele :
    erlagGenuegt180 musterVadium180 = some true ∧
    erlagGenuegt180 { musterVadium180 with erlegt := some (.sparurkunde .einfach 2999999) } = some false ∧
    erlagGenuegt180 { musterVadium180 with erlassen := 100000, erlegt := some (.sparurkunde .einfach 2900000) } = some true ∧
    erlagGenuegt180 { musterVadium180 with erlegt := some (.andere 3000000) } = some false ∧
    erlagGenuegt180 { musterVadium180 with bieter := .staatOderLand, erlegt := none } = some true ∧
    erlagGenuegt180 { musterVadium180 with erlassen := 3000000, erlegt := none } = some true ∧
    erlagGenuegt180 { musterVadium180 with erlassen := 3000001 } = none ∧
    aufforderung180 musterVadium180 = some .besteht ∧
    aufforderung180 { musterVadium180 with bieter := .staatOderLand } = some .nichtGeregelt ∧
    aufforderung180 { musterVadium180 with erlassen := 3000000 } = some .nichtGeregelt ∧
    aufforderung180 { musterVadium180 with erlassen := 2999999 } = some .besteht ∧
    aufforderung180 { musterVadium180 with erlassen := 3000001 } = none := by decide

/-- **§ 180 Abs 1 Satz 2:** Fehlt das Vadium, ist weiterzuführen und eine Strafe zu verhängen; ist es erlegt, entscheidet ‚unverzüglich‘; beim Staat ‚nicht geregelt‘. Rahmen: 10 000 Euro zulässig, ein Cent mehr nicht, null Cent `none`. -/
theorem nichterlag180_beispiele :
    nichterlag180 { musterVadium180 with erlegt := none } .ja = some .besteht ∧
    nichterlag180 musterVadium180 .ja = some .nichtGeregelt ∧
    nichterlag180 musterVadium180 .nein = some .besteht ∧
    nichterlag180 musterVadium180 .offen = some .offen ∧
    nichterlag180 { musterVadium180 with bieter := .staatOderLand, erlegt := none } .nein = some .nichtGeregelt ∧
    nichterlag180 { musterVadium180 with erlassen := 3000001 } .nein = none ∧
    strafrahmen180 1000000 = some .besteht ∧ strafrahmen180 1000001 = some .ausgeschlossen ∧
    strafrahmen180 1 = some .besteht ∧ strafrahmen180 0 = none := by decide

/-- **Satz (§ 180 Abs 1 Satz 2 und § 86 Abs 2, für alle Beträge über null Cent):** Der Rahmen der Ordnungsstrafe ist derselbe wie bei der Bieterabsprache nach § 86 Abs 2 (`Versteigerung84a.ordnungsstrafe86`, Abschluss einer Vereinbarung im Termin): außerhalb des Rahmens genau dann, wenn dort; innerhalb gibt § 180 den Betrag frei wie § 86 Abs 2. -/
theorem strafrahmen180_wie_86 (betrag : Nat) (h : 0 < betrag) :
    strafrahmen180 betrag = Versteigerung84a.ordnungsstrafe86 .garNichtMitbieten .imTermin .schliesst betrag := by
  have : ¬ betrag = 0 := by omega
  simp [strafrahmen180, Versteigerung84a.ordnungsstrafe86, Versteigerung84a.erfasst86, this]

/-- **§ 180 Abs 2:** Erlegt und offen: zu verwahren; nach dem Erlag des Meistbots oder der rechtskräftigen Versagung ‚nicht geregelt‘; nichts erlegt ‚nicht geregelt‘; beides zugleich: `none`. -/
theorem verwahrung180_beispiele :
    verwahrung180 true false false = some .besteht ∧ verwahrung180 true true false = some .nichtGeregelt ∧
    verwahrung180 true false true = some .nichtGeregelt ∧ verwahrung180 false false false = some .nichtGeregelt ∧
    verwahrung180 true true true = none := by decide

/-- **Satz (§ 180 Abs 2a, für alle Eingaben):** Der Erlass übersteigt weder die voraussichtliche Deckung noch das Vadium, und der Rest nach dem Erlass ist das Vadium weniger dem Erlass. -/
theorem erlassUmfang180_grenze (schaetzwert deckung : Nat) :
    erlassUmfang180 schaetzwert deckung ≤ deckung ∧ erlassUmfang180 schaetzwert deckung ≤ hoehe179 schaetzwert ∧
    rest180 schaetzwert (erlassUmfang180 schaetzwert deckung) =
      some (hoehe179 schaetzwert - erlassUmfang180 schaetzwert deckung) := by
  have h1 : erlassUmfang180 schaetzwert deckung ≤ hoehe179 schaetzwert := Nat.min_le_right _ _
  refine ⟨Nat.min_le_left _ _, h1, ?_⟩
  simp [rest180, Nat.not_lt.mpr h1]

/-- **§ 180 Abs 2a:** Pfandgläubiger mit Antrag und Deckung: zu erlassen; ohne Antrag, ohne Pfandrecht oder ohne Deckung ‚nicht geregelt‘; beim Anteil `offen` (§ 238). Umfang: Deckung 10 000 Euro bei einem Vadium von 30 000 Euro, Deckung 50 000 Euro gibt das ganze Vadium; Rest 20 000 Euro; mehr erlassen als das Vadium: `none`. -/
theorem erlass180_beispiele :
    erlass180 .liegenschaft (some 1000000) true = .besteht ∧ erlass180 .liegenschaft (some 1000000) false = .nichtGeregelt ∧
    erlass180 .liegenschaft none true = .nichtGeregelt ∧ erlass180 .liegenschaft (some 0) true = .nichtGeregelt ∧
    erlass180 (.anteil false) (some 1000000) true = .offen ∧
    erlassUmfang180 30000000 1000000 = 1000000 ∧ erlassUmfang180 30000000 5000000 = 3000000 ∧
    rest180 30000000 1000000 = some 2000000 ∧ rest180 30000000 3000000 = some 0 ∧ rest180 30000000 3000001 = none := by decide

/-- **§ 180 Abs 3:** Mit Erlass ist das Verbot auszusprechen und anzumerken, ohne Erlass ‚nicht geregelt‘, beim Baurecht `offen` (§ 238). Eintragung nach der Anmerkung: hindert nicht; gleicher Zeitpunkt `offen`; davor ‚nicht geregelt‘. -/
theorem verbot180_beispiele :
    verbot180 .liegenschaft 1 = .besteht ∧ verbot180 .liegenschaft 0 = .nichtGeregelt ∧
    verbot180 .baurecht 1000000 = .offen ∧
    eintragung180 10 11 = .ausgeschlossen ∧ eintragung180 10 10 = .offen ∧ eintragung180 10 9 = .nichtGeregelt := by decide

/-- **§ 181 Abs 1, Lesarten:** Vadium 30 000 Euro, 10 000 Euro erlassen. Nachträglicher Erlag von 10 000 Euro: nach dem erlassenen Teil `besteht`, nach dem ganzen Vadium ‚nicht geregelt‘, zusammen `offen`; 30 000 Euro: in beiden `besteht`; 9 999,99 Euro: in beiden ‚nicht geregelt‘. Bargeld: `ausgeschlossen`. Ohne Erlass ‚nicht geregelt‘; mehr erlassen als das Vadium: `none`. -/
theorem aufhebung181_lesarten :
    aufhebungNach181 .erlassenerTeil 30000000 1000000 (.sparurkunde .einfach 1000000) = some .besteht ∧
    aufhebungNach181 .ganzesVadium 30000000 1000000 (.sparurkunde .einfach 1000000) = some .nichtGeregelt ∧
    aufhebung181 30000000 1000000 (.sparurkunde .einfach 1000000) = some .offen ∧
    aufhebung181 30000000 1000000 (.sparurkunde .namen 3000000) = some .besteht ∧
    aufhebung181 30000000 1000000 (.sparurkunde .namen 999999) = some .nichtGeregelt ∧
    aufhebung181 30000000 1000000 (.andere 3000000) = some .ausgeschlossen ∧
    aufhebung181 30000000 0 (.sparurkunde .einfach 3000000) = some .nichtGeregelt ∧
    aufhebung181 30000000 3000001 (.sparurkunde .einfach 3000001) = none := by decide

/-- **§ 181 Abs 2:** Übergeben am 9. 12. 2026: an diesem Tag und danach haftet die Sache als Pfand, am 8. 12. nicht geregelt; ohne Übergabe nicht geregelt. -/
theorem pfand181_beispiele :
    pfand181 (some (kt 2026 12 9)) (kt 2026 12 9) = .besteht ∧ pfand181 (some (kt 2026 12 9)) (kt 2026 12 20) = .besteht ∧
    pfand181 (some (kt 2026 12 9)) (kt 2026 12 8) = .nichtGeregelt ∧ pfand181 none (kt 2026 12 20) = .nichtGeregelt := by decide +kernel

/-- **Grenzfälle (gegen Mutanten):** Z 1 fehlt, wenn Barzahlung verlangt und nichts bekannt gegeben wurde; die leere Folge und ein einzelnes Gebot von einem Cent sind gültig, ein Gebot von null Cent nicht; schon eine Deckung von einem Cent begründet den Erlass; ist das ganze Vadium erlassen, hebt der Erlag dieses Betrags das Verbot nach beiden Lesarten auf. -/
theorem termin177_grenzen :
    fehlend178 .nurBeiAbweichung ⟨true, false, false, false⟩ [] = [.z1, .z4] ∧
    steigend177 [] = true ∧ steigend177 [1] = true ∧ steigend177 [0] = false ∧ steigend177 [1, 2] = true ∧
    erlass180 .liegenschaft (some 1) true = .besteht ∧
    aufhebungNach181 .erlassenerTeil 30000000 3000000 (.sparurkunde .einfach 3000000) = some .besteht ∧
    aufhebungNach181 .ganzesVadium 30000000 3000000 (.sparurkunde .einfach 3000000) = some .besteht := by
  decide

end AustrianLawLean.EO.Termin177
