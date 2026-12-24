# Paketbericht: HeimAufG, Paket 1 (§§ 8 bis 10, 14, 17 bis 21, 23 bis 25)

Stand 24. Dezember 2026. Gesetzesnummer 20003231.

## Umfang

Vierzehn bisher fehlende Bestimmungen: §§ 8, 9, 10, 14, 17, 17a, 18, 19a, 20, 21, 23, 24, 25 (§ 0 ist nur Titel). Dazu § 22 im neuen Modul Geltung. Sieben Module unter `HeimAufG/`:

| Modul | Bestimmungen |
|---|---|
| Geltung | §§ 20 bis 23, 25 |
| Vertretung | §§ 8 bis 10 |
| Verhandlung | § 14 |
| Rechtsmittel | §§ 17, 17a |
| Aufhebung | § 18 |
| Nachpruefung | § 19a |
| Haftung | § 24 |

`tools/stellen.py --streng`: 35/35 Absätze, 70/70 Sätze zugeordnet, 0 Fehler, 0 Warnungen. In `Fragen/Unterbringung` drei neue Fragen (nachträgliche Überprüfung eines Gurtes, versperrte Tür, Haftung bei Fixierung). Im Modul `HeimAufG/Gericht` nur der Kommentar „Nicht modelliert“ geändert: Er führte §§ 14 und 17 noch als fehlend und nannte die Feststellung nach Aufhebung irrtümlich § 18.

## Lesarten

* § 22 Abs 4 nennt für die Videoverhandlung keine Übergangsregel: maßgebend ist der Tag der Verhandlung.
* „weiterhin andauern“ (§ 23 Abs 1): am Tag des Inkrafttretens noch andauernd.
* § 8 Abs 3 Satz 1: Die Befugnis hängt an der Namhaftmachung; die Schulung ist eine Pflicht des Vereins (wie § 13 UbG).
* § 8 Abs 3: Ein Widerruf der Namhaftmachung beendet die Befugnis; der Text ordnet nur die Berichtigung der Kundmachung an.
* § 10 Abs 2 Satz 1: „diesen“ meint den Bewohner.
* § 14 Abs 1: „erforderlichenfalls“ steht beim Arzt und bei den anderen Auskunftspersonen.
* § 17 Abs 3: „in diesem Fall“ meint die noch aufrechte Beschränkung. § 17a gilt nicht für das Verfahren nach § 19a (7 Ob 199/16i).
* § 18 Abs 1: Ein Antrag am letzten Tag der Frist liegt noch „vor Ablauf“.
* § 19a: Aufhebung und Antrag nach § 11 am selben Tag ist `offen`.
* § 23 Abs 3 Satz 3: Das Ende des Kalendervierteljahres wird bei freiem Tag nicht verschoben.
* § 24 Abs 2 Satz 2: Ob leichtes Organisationsverschulden allein den Rückgriff trägt, ist `offen`.
* § 8 Abs 2 mit RS0130202: Die Antrags- und Rechtsmittelbefugnis des Vereins besteht nach dem Tod weiter. 7 Ob 20/15i kommt damit zum Gegenteil von 9 Ob 148/06i (RS0121743). Für andere Vertreter ist die Frage `offen`.

## Übergangsrecht

| Stichtag | Anknüpfung | Wirkung | Funktion |
|---|---|---|---|
| 1. Juli 2005 | Andauern der Beschränkung (§ 23 Abs 1) | Gesetz in Kraft; ältere, noch andauernde Beschränkungen erfasst | `nach23` |
| 1. Juli 2010 | Tag der Vornahme (§ 22 Abs 2 Satz 2) | § 5 Abs 1 und 2 neu | `anordnungsregel2010` |
| 1. Juli 2010 | Tag des Beschlusses (§ 22 Abs 2 Satz 3) | § 17 Abs 3, § 17a zweiter Fall neu | `neuerUnzulaessigBeschluss` |
| 1. Juli 2010 | Tag (§ 22 Abs 2 Satz 1) | §§ 17a, 19a und die übrigen genannten in der Fassung 2010 | `ab2010` |
| 26. April 2017 | Tag des Schadens | § 24 Abs 2 Satz 2 (Organisationsverschulden) | `paragraf24Neu` |
| 1. Juli 2018 | Vornahme oder Andauern (§ 22 Abs 3 Satz 2) | §§ 2, 3, 5, 8, 9 neu; § 9 Abs 1 Satz 2 | `fassung2018` |
| 1. Juli 2018 | Anhängigwerden des Verfahrens (§ 22 Abs 3 Satz 3) | § 11 neu | `paragraf11Neu` |
| 14. Juli 2023 | Tag der Verhandlung (§ 22 Abs 4) | § 14 Abs 4, § 17 Abs 2, § 19a Abs 2 (und § 12 Abs 3) | `ab2023` |

§ 24 steht nach dem RIS in der heutigen Fassung seit dem 26. April 2017; § 22 Abs 3 nennt ihn nicht. §§ 10, 18, 20, 21, 23 und 25 sind seit 2005 unverändert. Die Vorfassungen der §§ 8, 9, 14, 17, 19a und 24 sind in `stand/` als historisch eingetragen.

## Wortvergleich je Funktion

| Funktion | Stelle | tragende Worte |
|---|---|---|
| `nach23` | § 23 Abs 1 | „vor seinem In-Kraft-Treten vorgenommen worden sind und weiterhin andauern“ |
| `fassung2018` | § 22 Abs 3 S 2 | „nach dem 30. Juni 2018 vorgenommen werden oder am 1. Juli 2018 noch andauern“ |
| `neuerUnzulaessigBeschluss` | § 22 Abs 2 S 3 | „den Beschluss, die Freiheitsbeschränkung für unzulässig zu erklären, nach dem 30. Juni 2010 fasst“ |
| `anordnungsregel2010` | § 22 Abs 2 S 2 | „auf Freiheitsbeschränkungen anzuwenden, die nach dem 30. Juni 2010 vorgenommen werden“ |
| `paragraf11Neu` | § 22 Abs 3 S 3 | „wenn das Verfahren nach dem 30. Juni 2018 bei Gericht anhängig wird“ |
| `ab2010`, `ab2023` | § 22 Abs 2, 4 | „treten mit 1. Juli 2010 in Kraft“, „treten mit 14. Juli 2023 in Kraft“ |
| `notbestellung` | § 23 Abs 2 S 1 | „Sofern ein Verein keinen Bewohnervertreter namhaft macht“, „geeignete und dazu bereite Personen“ |
| `gebuehr` | § 23 Abs 3 S 1 | „Reise- und Aufenthaltskosten sowie der notwendigen Barauslagen und auf Abgeltung des Zeitaufwands“ |
| `quartalsende` | § 23 Abs 3 S 3 | „am Ende jedes Kalendervierteljahres auszuzahlen“ |
| `vollziehung` | § 25 | „hinsichtlich der §§ 1 bis 7 und des § 23 Abs. 1, soweit diese Bestimmung sich auf die §§ 1 bis 7 bezieht“, „hinsichtlich der übrigen Bestimmungen“ |
| `vollmacht` | § 8 Abs 1 | „bedarf der Schriftform und muss sich ausdrücklich auf die Wahrnehmung dieses Rechtes beziehen“, „nicht in einem Abhängigkeitsverhältnis oder in einer anderen engen Beziehung“ |
| `vertreter` | § 8 Abs 2 | „sobald eine Freiheitsbeschränkung vorgenommen oder in Aussicht gestellt wird“, „werden … nicht berührt“ |
| `istBewohnervertreter` | § 8 Abs 3 S 1 | „von ihm ausgebildete und für die besonderen Verhältnisse im Pflegebereich geschulte Personen namhaft zu machen“ |
| `vorsteherAufgabe` | § 8 Abs 3 S 2, 3 | „Namen und die Büroadresse … kundzumachen“, „widerruft … zu berichtigen“ |
| `zuVerstaendigen8` | § 8 Abs 4 | „den Leiter der Einrichtung und – sofern ein gerichtliches Verfahren anhängig ist – auch das Gericht“ |
| `antragsbefugnisNachTod` | RS0130202 | »erlischt nicht mit dem Tod des Bewohners« |
| `befugnis` | § 9 Abs 1 S 1, 2 | „insbesondere berechtigt“, „sofern diese Angelegenheit in seinen Wirkungsbereich fällt“, „im Bereich der Pflege und Erziehung“ |
| `mitteilungsbefugnis`, `auskunftspflicht` | § 9 Abs 3 | „Aufsicht über die Einrichtung oder zur Bearbeitung von Beschwerden zuständigen Behörden“, „insoweit Auskünfte … erforderlich ist“ |
| `aufklaerungGeschuldet` | § 10 Abs 1 S 1 | „beabsichtigten Vertretungshandlungen und sonstige wichtige Angelegenheiten“ |
| `wunschZuEntsprechen` | § 10 Abs 1 S 2 | „nicht offenbar abträglich und dem Bewohnervertreter zumutbar“ |
| `verschwiegenheit` | § 10 Abs 2 S 1, 2 | „im Interesse des Bewohners erforderlich ist und nicht diesen selbst eine Auskunftspflicht trifft“, „gilt nicht gegenüber dem Gericht, dem Verein, dem Vertreter und der Vertrauensperson … sowie … Behörden“ |
| `laden` | § 14 Abs 1 | „sowie erforderlichenfalls auch den Arzt … und andere zur Verfügung stehende Auskunftspersonen“ |
| `oeffentlichkeit` | § 14 Abs 2 S 3 bis 5 | „gilt § 19 AußStrG“, „kann die Öffentlichkeit auch ausschließen“, „Auf Verlangen … jedenfalls auszuschließen“ |
| `sachverstaendigerTauglich` | § 14 Abs 3 | „nicht der Einrichtung angehörenden und von dieser unabhängigen Sachverständigen“ |
| `videoVerhandlung` | § 14 Abs 4 | „geeigneter technischer Kommunikationsmittel“, „allgemein vorherrschenden Krisensituation ernstlich gefährdet“, „nicht anders abgewendet werden kann“ |
| `entscheidungSpaetestens` | § 17 Abs 1 | „wenn die Freiheitsbeschränkung noch andauert, innerhalb von 14 Tagen ab dem Einlangen der Akten“ |
| `verhandlungWiederholen`, `nochmaligesFragerecht`, `gehoerGewahrt` | RS0123869 bis RS0123871 | »nicht in jedem Fall«, »grundsätzlich nicht erforderlich«, »so rechtzeitig Kenntnis zu verschaffen« |
| `folgenUnzulaessig` | § 17 Abs 3 | „sofern diese noch aufrecht ist, unverzüglich den Leiter … sowie den Bewohnervertreter“, „sogleich aufzuheben“ |
| `videoImRekurs` | § 17 Abs 2 S 3 | „§ 14 Abs. 4 gilt entsprechend“ |
| `revisionsrekursBeantwortung` | § 17a erster Fall | „gelten § 16 Abs. 3 … sinngemäß“ |
| `leiterBeschwer` | RS0128572 | »auf jene Fälle eingeschränkt, in denen eine Freiheitsbeschränkung für unzulässig erklärt wird« |
| `neuentscheidung` | § 18 Abs 1 | „Vor Ablauf der gerichtlich festgesetzten Frist“, „der Bewohner, sein Vertreter oder seine Vertrauensperson beantragt“ |
| `nachZulaessigerklaerung` | § 18 Abs 2 S 1 | „ist sofort aufzuheben, wenn deren Voraussetzungen nicht mehr vorliegen“ |
| `zuVerstaendigen18` | § 18 Abs 2 S 2 | „neben den in § 7 Abs. 1 und 2 genannten Personen auch das Gericht“ |
| `verfahren`, `nachtraeglich` | § 19a Abs 1 | „des Bewohners oder seines Vertreters“, „bereits vor einer Antragstellung nach § 11 aufgehoben“ |
| `zuLaden19a` | § 19a Abs 2 S 2 | „den Bewohner, seine Vertreter, seine Vertrauensperson, den Leiter … und die Person, die … angeordnet hat“ |
| `sachverstaendigerTauglich19a` | § 19a Abs 2 S 3 | „kann auch einen Sachverständigen beiziehen (§ 14 Abs. 3)“ |
| `fehlendeUnterlagen` | § 19a Abs 2 S 4 | „ärztliche Dokument … die Krankengeschichte, die Pflegedokumentation und sonstige Aufzeichnungen“ |
| `videoNachpruefung`, `oeffentlichkeitNachpruefung` | § 19a Abs 2 S 5 | „§ 14 Abs. 2 und 4 gilt entsprechend“ |
| `rekurs19a` | § 19a Abs 3 | „innerhalb von 14 Tagen ab Zustellung Rekurs erheben“ |
| `bundeshaftung`, `bediensteteHaftung` | § 24 Abs 1 | „in Vollziehung dieses Bundesgesetzes“, „haftet dem Geschädigten nicht“ |
| `traegerHaftung` | § 24 Abs 2 | „sofern der Schaden vorsätzlich oder grob fahrlässig verursacht worden ist“, „Organisationsverschulden“ |
| `rueckersatz`, `maessigungImRueckersatz` | § 24 Abs 3 | „sofern dieser den Schaden vorsätzlich oder grob fahrlässig verursacht hat“, „Bestimmungen des Amtshaftungsgesetzes über den Rückersatz“ |

## Rechtsprechung

Abfrage `HeimAufG` (Justiz, Rechtssätze): 61 Treffer. Je Paragraph: § 8: 4, § 9: 2, § 10: 0, § 14: 2, § 17: 4, § 17a: 1, § 18: 0, § 19a: 2, §§ 20 bis 25: 0. Volltextsuche (Justiz): § 24 HeimAufG 0, HeimAufG und Amtshaftung 0, Amtshaftung und Freiheitsbeschränkung und Heim 0, Heimaufenthaltsgesetz und Haftung und Sturz 0, § 19a HeimAufG 26, § 18 HeimAufG 0, § 23 HeimAufG 0, § 9 HeimAufG 1 (7 Ob 235/11a), § 10 HeimAufG 0. VwGH, VfGH und LVwG: je 0 Rechtssätze zum HeimAufG. LVwG-Volltext nach „HeimAufG“ 5 Treffer, VwGH-Volltext 4 Treffer (nicht gelesen).

Im Volltext gelesen: 7 Ob 20/15i, 9 Ob 148/06i, 7 Ob 131/26d; ausschnittsweise 7 Ob 6/17h, 7 Ob 101/13y, 7 Ob 199/16i. RS0133780 ist nicht eingeordnet; RS0127366 ist im Modul Vertretung eingeordnet (Kosten eines selbst bestellten Vertreters).

## Nicht modelliert

* § 9 Abs 1 S 3, § 9 Abs 2: Sorge- und Verhaltenspflichten ohne genannte Rechtsfolge. Der Umfang der Einsicht (§ 9 Abs 1 S 1) ist eine Wertung ohne eigene Funktion.
* § 10 Abs 2 S 3: Strafdrohung nach § 121 StGB.
* § 14 Abs 2 S 1 und 2, Abs 3 S 2: Sorge- und Verhaltenspflichten, Fragerecht ohne Voraussetzung.
* § 17 Abs 2 S 2: Befugnis zum persönlichen Eindruck durch ein Mitglied (Ermessen).
* § 19a Abs 2 S 1: Pflicht zur mündlichen Verhandlung.
* § 20, § 21: Verweisungs- und Sprachregel.
* § 23 Abs 2 S 2 und 3, Abs 3 S 2: Gleichstellung, Kundmachung, Zuständigkeit.
* § 14 in der Fassung vor dem 1. Juli 2010 und dessen alte Ladungsliste.
* § 24: Zuständigkeit des Gerichts (folgt allein dem AHG). Ob daneben Art 7 PersFrBVG oder Art 5 Abs 5 EMRK greift, ist offen.

## Mutation

`tools/mutiere.py -j 1` über alle sieben Module; nach Ergänzungen für Geltung und Nachpruefung wiederholt.

| Modul | Mutanten | gültig | getötet | überlebt |
|---|---|---|---|---|
| Geltung | 95 | 92 | 90 | 2 |
| Vertretung | 68 | 54 | 53 | 1 |
| Verhandlung | 35 | 24 | 23 | 1 |
| Rechtsmittel | 37 | 30 | 30 | 0 |
| Aufhebung | 9 | 9 | 9 | 0 |
| Nachpruefung | 32 | 25 | 24 | 1 |
| Haftung | 17 | 10 | 10 | 0 |

Die fünf Überlebenden des ersten Laufs sind gleichwertig (Läufe nach dem Fix: Abschnitt Erledigung im Review-Bericht):

* `nach23`, `fassung2018`: Der spätere Vergleichstag wirkt nur, wenn die Beschränkung vor ihrer Vornahme geendet hätte.
* `wunschZuEntsprechen`, `videoVerhandlung`: Vertauschen der Glieder einer Konjunktion.
* `rekurs19a`: Vertauschen der Summanden (Tag plus 14).

Sätze ohne brechenden Mutanten: `heimaufg_edikt_ohne_wirkung` (zeigt, dass das Feld nicht gelesen wird) und `heimaufg_nachpruefung_antragsteller` (mit gezieltem Mutanten geprüft, der die Vertrauensperson zulässt: getötet). Ohne gültigen Mutanten waren `videoImRekurs`, `zuVerstaendigen18`, `zuLaden19a`, `videoNachpruefung` und `maessigungImRueckersatz`; alle mit gezielten Mutanten geprüft und getötet. Der Lauf der Module Vertretung, Verhandlung, Rechtsmittel, Aufhebung und Haftung liegt vor der Ergänzung von Beispielen in Rechtsmittel; diese kann nur weitere Mutanten töten. In Vertretung wurde danach nur Text geändert.

## Geänderte Ergebnisse

Keine Ergebnisse veröffentlichter Module geändert; die Signaturänderungen nach dem Review betreffen nur die neuen Module (siehe Review-Bericht, Erledigung).

## Mängel bestehender Module (nicht geändert)

`HeimAufG/Freiheitsbeschraenkung`: `anordnungsbefugt` und `aerztlichesDokumentNoetig` haben keinen Tag als Eingabe; der Geltungsbeginn der Fassung 2010 (§ 22 Abs 2 Satz 2) steht nur im Kopf. `HeimAufG.Geltung.anordnungsregel2010` beantwortet die Frage nun eigens, ist dort aber nicht angeschlossen.

## Hinweise zum RIS

§ 22 Abs 4 beginnt im RIS mit „Die § 12 Abs. 3 …“ (Schreibfehler, ohne Folgen).

## Nicht geprüft

* Gate und Vollbau, damit auch der Link-Check gegen den API-Index: nach Auftrag nicht gelaufen.
* Die Volltexte der VwGH- und LVwG-Treffer.
* Die Erläuterungen zu den Regierungsvorlagen.
