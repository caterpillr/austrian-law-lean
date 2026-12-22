import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.ZPO.Beschluesse425
import AustrianLawLean.ZPO.Verhandlungsprotokoll207
import AustrianLawLean.EO.Zustaendigkeit5b
import AustrianLawLean.EO.Vollzug16
import AustrianLawLean.EO.Vollstreckungsorgan24

/-!
# Protokoll über Exekutionshandlungen, Weisungen und Form der Entscheidungen (§§ 60, 61, 62 EO)

Das Modul erfasst das Protokoll des Vollstreckungsorgans über eine Exekutionshandlung (§ 60 Abs 1), seinen Inhalt, die Beurkundung von Zahlungen, den Beleg über übernommene Beträge und die Unterschrift (Abs 2), die Entgegennahme und Beurkundung von Anträgen und Erklärungen der Parteien (Abs 3), die Weisungen des Gerichts an das Vollstreckungsorgan von Amts wegen (§ 61) und die Form der gerichtlichen Entscheidungen und Verfügungen im Exekutionsverfahren (§ 62). Wer vollzieht, rechnet über `Vollzug16.Organ16`, Gerichtsvollzieher und andere Gerichtsbedienstete über `Vollstreckungsorgan24.Organ24`; § 61 wird mit `Vollstreckungsorgan24.taetigkeit25` (§ 25 Abs 1), § 62 mit `ZPO.Beschluesse425.massgeblicheForm` (§ 425 Abs 1 ZPO), die Unterschrift mit `ZPO.Verhandlungsprotokoll207.unterschriftErforderlich` (§ 209 Abs 3 ZPO) abgeglichen. Die Sichten rechnen über `Zustaendigkeit5b.Sicht5b`.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 60 (`NOR40237079`), § 61 (`NOR40237080`), § 62 (`NOR40234041`).

Zitate:
* **§ 60 EO:**
  * § 60 Abs 1: „Über die durch ein Vollstreckungsorgan vorgenommenen Exekutionshandlung ist von demselben ein kurzes Protokoll aufzunehmen.“
  * § 60 Abs 2 Satz 1: „Das Protokoll hat Ort und Zeit der Aufnahme, die Namen der bei der Exekutionshandlung anwesenden beteiligten Personen, den Gegenstand der Exekutionshandlung und eine Angabe der wesentlichen Vorgänge zu enthalten.“
  * § 60 Abs 2 Satz 2: „Insbesondere ist jede bei Vornahme einer Exekutionshandlung vom Verpflichteten oder für denselben geleistete Zahlung im Protokolle zu beurkunden.“
  * § 60 Abs 2 Satz 3: „Wenn sich nicht aus dem vom betreibenden Gläubiger unterfertigten Protokoll ergibt, dass die vom Vollstreckungsorgan übernommenen Beträge unmittelbar dem betreibenden Gläubiger übergeben wurden, hat der Gerichtsvollzieher dem Protokoll den entsprechenden Beleg anzuschließen.“
  * § 60 Abs 2 Satz 4: „Das Protokoll ist vom Vollstreckungsorgan zu unterschreiben.“
  * § 60 Abs 3: „Überdies hat das Vollstreckungsorgan die mit seiner Amtshandlung in Zusammenhang stehenden Anträge und Erklärungen der Parteien entgegenzunehmen und erforderlichenfalls zu beurkunden.“
* **§ 61 EO:**
  * § 61: „Wenn eine Exekutionshandlung vom Vollstreckungsorgan nicht gesetzgemäß oder auftraggemäß ausgeführt wurde, hat das Gericht von amtswegen dem Vollstreckungsorgan die Weisungen zu erteilen, welche zur Behebung der unterlaufenen Fehler oder sonst zum richtigen Vollzug der Exekutionshandlung nötig sind.“
* **§ 62 EO:**
  * § 62: „Sofern nicht ein durch Klage eingeleiteter Streit zu entscheiden ist oder das Gesetz etwas anderes anordnet, erfolgen die gerichtlichen Entscheidungen im Exekutionsverfahren und alle in diesem Verfahren vorkommenden gerichtlichen Verfügungen durch Beschluss.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text: § 60 (1 Treffer), § 61 (2 Treffer), § 62 (7 Treffer); alle Treffer gelesen. VwGH/VfGH: nicht abgefragt. Rechtssätze im Wortlaut:
* § 60, OGH **RS0002138** (`ECLI:AT:OGH0002:1972:RS0002138`, 5Ob99/72; 1972-05-02): »Die Abnahme eines Minderjährigen durch das Vollstreckungsorgan ist eine dem Vollstreckungsorgan nach § 19 AußStrG obliegende Tätigkeit. Sie fällt unter jene Amtshandlungen, die den Vollstreckungsorganen neben ihrer Tätigkeit auf Grund der Exekutionsordnung vom Gericht aufgetragen werden können. Auf die über solche Amtshandlungen aufgenommenen Protokolle ist § 60 EO sinngemäß anzuwenden. Diese Protokolle (Berichte) unterscheiden sich ua von den Verhandlungsprotokollen iS der ZPO dadurch, daß sie nur vom Vollstreckungsorgan und nicht von den Parteien zu unterfertigen sind, daß sie ferner nicht in Gegenwart der Parteien diktiert werden müssen, sondern häufig nachträglich vom Vollstreckungsorgan verfaßt werden. Ihre Ergänzung oder die Klarstellung ihres Inhaltes erfolgt in der Regel durch die Einholung eines zusätzlichen Berichtes des Vollstreckungsorganes. Es ist aber auch eine Vernehmung der an der versuchten Kindesabnahme beteiligten Personen zulässig. Die Bestimmungen der ZPO über den Widerspruch gegen ein Verhandlungsprotokoll greifen nach § 78 EO nur dort Platz, wo im Rahmen der Tätigkeit des Exekutionsgerichtes Verhandlungsprotokolle aufzunehmen sind.« Einordnung: Rechtssatz zu älterer Rechtslage: Entscheidung zum AußStrG in der Fassung von 1972 (§ 19 AußStrG alt, die Abnahme eines Minderjährigen als dem Vollstreckungsorgan aufgetragene Tätigkeit). Dass er unter dem geltenden AußStrG fortgilt, ist nicht belegt; er wird darum nicht als gleichrangige Sicht gerechnet, sondern die Sicht Rechtsprechung gibt `offen`. Betroffen: § 60 sinngemäß für vom Gericht aufgetragene Amtshandlungen außerhalb der EO (Analogie, siehe Spannungen; `protokoll60` mit `Handlung60.aufgetrageneAmtshandlung`) und die Unterschrift nur des Vollstreckungsorgans, nicht der Parteien (siehe Spannungen; `unterschrift60`). Diktat, Ergänzung durch Bericht und Widerspruch nach der ZPO: nicht modelliert.
* § 61, OGH **RS0112270** (`ECLI:AT:OGH0002:1999:RS0112270`, 3Ob28/99k; 3Ob73/03m; 2003-03-26): »Eine Partei hat nicht das Recht, die Erteilung einer bestimmten Weisung zu beantragen. Es steht ihr nur die Vollzugsbeschwerde nach § 68 EO offen.« Einordnung: Über den Wortlaut hinaus (‚von amtswegen‘ schließt einen Antrag der Partei nicht ausdrücklich aus); gerechnet in `antrag61` (siehe Spannungen). Die Vollzugsbeschwerde nach § 68 ist nicht modelliert.
* § 61, LG Krems/Donau **RKR0000154** (`ECLI:AT:LG00129:1998:RKR0000154`, 1R191/97m; 1998-09-02; Gericht zweiter Instanz, nicht bindend): »Die Bestimmung des Versteigerungsortes ist ein Vorgang des Exekutionsvollzuges. Die Parteien können auf diesen Vorgang nur durch Vollzugsbeschwerde Einfluß nehmen. Von dieser Möglichkeit abgesehen, steht den Parteien kein eigener Antrag a« Einordnung: Der Rechtssatz ist im RIS abgeschnitten; soweit lesbar, wie RS0112270 (kein eigener Antrag der Parteien, nur Vollzugsbeschwerde); gerechnet in `antrag61`.
* § 62, OGH **RS0116953** (`ECLI:AT:OGH0002:2002:RS0116953`, 3Ob236/02f; 3Ob214/02w; 3Ob14/03k; 3Ob8/03b; 3Ob208/03i; 3Ob215/05x; 3Ob57/06p; 3Ob36/09d; 3Ob187/09k; 3Ob196/09h; 3Ob91/11w; 3Ob61/12k; 3Ob130/15m; 3Ob228/16z; 3Ob95/18v; 3Ob230/21a; 2022-01-26): »Im Liegenschaftsexekutionsverfahren erfolgt nach neuer Rechtslage (EO-Novelle 2000) die Bekanntgabe des Schätzwertes zwar gemäß § 62 letzter Halbsatz EO in Form eines Beschlusses, die Parteien des Exekutionsverfahrens und die in § 144 EO genannten Buchberechtigten haben jedoch kein Rekursrecht, sondern nur die Möglichkeit, gegen den ihnen bekannt gegebenen Schätzwert Einwendungen zu erheben. In einem solchen Fall hat der Exekutionsrichter nach § 145 EO vorzugehen. Selbst wenn Einwendungen gemäß § 144 EO erhoben wurden, ist die beschlussmäßige Festsetzung des Schätzwertes nicht vorgesehen; es ist über die Einwendungen auch dann nicht beschlussmäßig zu entscheiden, wenn sie der Richter als unzulässig oder unberechtigt ansieht.« Einordnung: Die Bekanntgabe des Schätzwerts ist eine Verfügung und ergeht als Beschluss (bestätigt § 62); über die Einwendungen ordnen §§ 144 und 145 anderes an (in `form62` die Wertung, ob das Gesetz etwas anderes anordnet). Das Rekursrecht und §§ 144, 145 sind nicht modelliert.
* § 62, OGH **RS0124284** (`ECLI:AT:OGH0002:2008:RS0124284`, 3Ob156/08z; 3Ob189/10f; 3Ob247/10k; 3Ob16/12t; 3Ob196/16v; 2016-11-23): »Nicht bloß prozessleitende Beschlüsse sind im Exekutionsverfahren der materiellen Rechtskraft fähig.« Einordnung: Entspricht § 425 Abs 2 ZPO über § 78 EO (`ZPO.Beschluesse425.gerichtGebundenAnBeschluss`); hier nicht eigens modelliert.
* § 62, OGH **RS0002141** (`ECLI:AT:OGH0002:1975:RS0002141`, 3Ob7/75; 7Ob70/76; 3Ob556/86; 3Ob568/90; 5Ob133/99s; 6Ob30/08t; 6Ob22/08s; 2008-05-08): »Die "Amtsurkunde" iS des § 278 Abs 2 AußStrG, 352 EO ist ein (Feststellungs-) Beschluss (§§ 62, 65 EO).« Einordnung: Bestätigt die Beschlussform (`form62`); Quelle, kein eigener Rechtsprechungssatz.
* § 62, OGH **RS0000620** (`ECLI:AT:OGH0002:1974:RS0000620`, 3Ob1/74; 3Ob19/90; 3Ob15/94; 1994-11-09): »Die Bezeichnung des Exekutionsgerichtes iS des § 63 Z 5 EO stellt keinen förmlichen Beschluß über die Zuständigkeit dar, dessen Rechtskraft - für sämtliche Exekutionshandlungen - in jeder Lage des Verfahrens zu beachten wäre. Das derart als Exekutionsgericht bezeichnete Gericht ist vielmehr als (zum Vollzug) "angerufenes" Gericht im Sinne des § 44 JN anzusehen.« Einordnung: Betrifft § 63 Z 5 und § 44 JN (Inhalt der Bewilligung, Zuständigkeit); nicht modelliert.
* § 62, OGH **RS0028000** (`ECLI:AT:OGH0002:1994:RS0028000`, 3Ob56/94; 1994-09-07): »Bewilligt das Exekutionsgericht, das gleichzeitig Buchgericht ist, die zwangsweise Pfandrechtsvormerkung, so handelt es sich bei der gemäß § 131 Z 3 Geo notwendigen Weisung der Übergabe an den Grundbuchsführer zum Vollzug um keinen mit Rekurs anfechtbaren Beschluß.« Einordnung: Anfechtbarkeit einer Weisung nach der Geo, nicht die Form nach § 62; nicht modelliert.
* § 62, OGH **RS0001432** (`ECLI:AT:OGH0002:1985:RS0001432`, 6Ob718/84; 1985-06-13): »Dem Betreibenden muß nur dann der Einstellungsbeschluß nicht zugestellt werden, wenn der Antrag von ihm ausgeht, nicht aber, wenn der Verpflichtete zum Beispiel auf Grund eines sogenannten Einstellungsschreibens, das Begehren anbringt.« Einordnung: Zustellung des Einstellungsbeschlusses nach § 39 Abs 2 Satz 3 (an den Antragsteller, `Einstellung39.zustellungUnterbleibt39`); hier nicht modelliert.
* § 62, OGH **RS0001430** (`ECLI:AT:OGH0002:1985:RS0001430`, 6Ob718/84; 1985-06-13): »Aus der Undeutlichkeit des Schreibens des Betreibenden über die vom Verpflichteten beantragte Einstellung folgt auch, daß der in diesem Schreiben erklärte Beschlußausfertigungsverzicht nicht als solcher für den Fall der Einstellung gemäß § 39 Abs 1 Z 6 EO angesehen werden darf.« Einordnung: Auslegung eines Verzichts im Einzelfall (§ 39 Abs 1 Z 6); nicht modelliert.

## Spannungen

### Protokoll über eine aufgetragene Amtshandlung außerhalb der EO
**Art:** Analogie

**Wortlaut:** § 60 Abs 1 EO: „Über die durch ein Vollstreckungsorgan vorgenommenen Exekutionshandlung ist von demselben ein kurzes Protokoll aufzunehmen.“ (`NOR40237079`)

**Rechtsprechung:** OGH RS0002138, 5Ob99/72, 1972-05-02 (Rechtssatz zu älterer Rechtslage, § 19 AußStrG alt): »Auf die über solche Amtshandlungen aufgenommenen Protokolle ist § 60 EO sinngemäß anzuwenden.«

**Modell:** `protokoll60` gibt für eine vom Gericht aufgetragene Amtshandlung außerhalb der EO nach dem Wortlaut ‚nicht geregelt‘ (sie ist keine Exekutionshandlung). Der Rechtssatz ist zu älterer Rechtslage ergangen, seine Fortgeltung ist nicht belegt: die Sicht Rechtsprechung gibt `offen`, nicht `besteht`; beide Sichten zusammen `offen` (`protokoll60_sichten`).

### Unterschrift der Parteien unter dem Protokoll des Vollstreckungsorgans
**Art:** Ergänzung

**Wortlaut:** § 60 Abs 2 Satz 4 EO: „Das Protokoll ist vom Vollstreckungsorgan zu unterschreiben.“ (`NOR40237079`)

**Rechtsprechung:** OGH RS0002138, 5Ob99/72, 1972-05-02 (Rechtssatz zu älterer Rechtslage, § 19 AußStrG alt): »Diese Protokolle (Berichte) unterscheiden sich ua von den Verhandlungsprotokollen iS der ZPO dadurch, daß sie nur vom Vollstreckungsorgan und nicht von den Parteien zu unterfertigen sind, daß sie ferner nicht in Gegenwart der Parteien diktiert werden müssen, sondern häufig nachträglich vom Vollstreckungsorgan verfaßt werden.«

**Modell:** `unterschrift60` verlangt die Unterschrift des Vollstreckungsorgans (`besteht`); die der Parteien regelt der Wortlaut nicht (‚nicht geregelt‘, Satz 3 setzt ein vom Gläubiger unterfertigtes Protokoll als möglich voraus). Der Rechtssatz betrifft die Protokolle über Amtshandlungen nach § 19 AußStrG alt und ist zu älterer Rechtslage ergangen; die Sicht Rechtsprechung gibt darum `offen`, nicht `ausgeschlossen`. Beim gerichtlichen Vergleich nach § 209 Abs 3 Satz 2 ZPO ist die Unterschrift der Parteien erforderlich (`unterschrift60_und_209`).

### Antrag einer Partei auf eine bestimmte Weisung
**Art:** Ergänzung

**Wortlaut:** § 61 EO: „Wenn eine Exekutionshandlung vom Vollstreckungsorgan nicht gesetzgemäß oder auftraggemäß ausgeführt wurde, hat das Gericht von amtswegen dem Vollstreckungsorgan die Weisungen zu erteilen, welche zur Behebung der unterlaufenen Fehler oder sonst zum richtigen Vollzug der Exekutionshandlung nötig sind.“ (`NOR40237080`)

**Rechtsprechung:** OGH RS0112270, zuletzt 2003: »Eine Partei hat nicht das Recht, die Erteilung einer bestimmten Weisung zu beantragen. Es steht ihr nur die Vollzugsbeschwerde nach § 68 EO offen.« Ebenso, soweit lesbar, LG Krems/Donau RKR0000154 (zweite Instanz).

**Modell:** `antrag61` gibt nach dem Wortlaut ‚nicht geregelt‘ (er nennt nur die Weisung von Amts wegen), nach der Rechtsprechung `ausgeschlossen`; die Pflicht zur Weisung von Amts wegen (`weisung61`) hängt davon nicht ab (`antrag61_sichten`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚der Gerichtsvollzieher‘ (§ 60 Abs 2 Satz 3):** Anders als die übrigen Sätze nennt Satz 3 den Gerichtsvollzieher, nicht das Vollstreckungsorgan. Ob ein anderer Gerichtsbediensteter, der nach § 24 Abs 1 Satz 2 als Vollstreckungsorgan einschreitet, den Beleg ebenso anzuschließen hat, sagt der Text nicht: `offen` (`beleg60_beispiele`).
* **‚Sofern nicht ein durch Klage eingeleiteter Streit … oder das Gesetz etwas anderes anordnet‘ (§ 62):** Beide Ausnahmen stehen nebeneinander; steht eine fest, sagt § 62 nichts (‚nicht geregelt‘), auch wenn die andere offen ist (`form62_beispiele`).

## Befunde

Das Modul `Beschluesse60` bildet §§ 60, 61 und 62 in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Protokoll (`protokoll60_sichten`, `protokoll60_nur_vollstreckungsorgan`):** Für alle Handlungen und Sichten besteht die Protokollpflicht nach § 60 Abs 1 nur für ein Vollstreckungsorgan, und dann handelt es im Auftrag und unter Leitung des Gerichts (`Vollzug16.imAuftragDesGerichts16`); für die aufgetragene Amtshandlung außerhalb der EO bleibt sie `offen` (Rechtssatz zu älterer Rechtslage).
* **Inhalt und Beleg (`vorgabenErfuellt60_beispiele`, `beleg60_beispiele`):** Fehlt bei einer geleisteten Zahlung die Beurkundung oder die Unterschrift, sind die Vorgaben nicht erfüllt; ohne Zahlung kommt es auf die Beurkundung nicht an. Der Beleg ist nur nötig, wenn nicht das vom Gläubiger unterfertigte Protokoll die unmittelbare Übergabe ausweist.
* **Weisung (`weisung61_gdw_25`, `antrag61_sichten`):** Für alle Wertungen ist die Weisung nach § 61 genau dann zu erteilen, wenn die Tätigkeit des Vollstreckungsorgans mit denselben Wertungen nach § 25 Abs 1 Satz 1 unzulässig ist (`Vollstreckungsorgan24.taetigkeit25`); Annahme: gesetzgemäß heißt im gesetzlichen Wirkungskreis, auftraggemäß heißt innerhalb der Aufträge.
* **Form (`form62_wie_425`, `form62_beispiele`):** Ordnet das Gesetz nichts anderes an, rechnet § 62 für alle Eingaben wie § 425 Abs 1 ZPO: Beschluss genau dann, wenn kein durch Klage eingeleiteter Streit (dort: kein Urteil vorgeschrieben) zu entscheiden ist.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht oder Rechtsfolge = `besteht`; von der Rechtsprechung ausgeschlossen = `ausgeschlossen`; ‚Norm schweigt‘ = ‚nicht geregelt‘. Ein Rechtssatz zu älterer Rechtslage, dessen Fortgeltung nicht belegt ist (RS0002138), ergibt in der Sicht Rechtsprechung `offen`. Wer die Handlung vornimmt (Gericht, Vollstreckungsorgan, Verwalter), ob eine Zahlung geleistet und ob Beträge übernommen wurden, sind Tatsachen; ob die wesentlichen Vorgänge angegeben, eine Beurkundung erforderlich und eine Handlung gesetzgemäß oder auftraggemäß ist, sind Wertungen.
* Die Vorgaben des § 60 Abs 2 nennen keine Rechtsfolge für ein mangelhaftes Protokoll; `vorgabenErfuellt60` sagt nur, ob sie erfüllt sind (keine Unwirksamkeit). Ob ein mangelhaftes Protokoll eine nicht gesetzgemäß ausgeführte Exekutionshandlung im Sinn des § 61 ist, ist Wertung der Eingabe von `weisung61`.

## Mutationstest

`tools/mutiere.py` mit `-j 1`: 18 Mutanten, 16 gültig, 13 getötet, 3 überlebt, 2 ungültig. Alle drei Überlebenden sind gleichwertig: vertauschte Sichten in `protokollBeide60` (`Zustaendigkeit5b.beide5b` ist symmetrisch), vertauschte Glieder des Kleene-‚und‘ in `beurkundung60` und des Kleene-‚oder‘ in `weisung61` (kommutativ). Nach dem Lauf sind keine Sätze hinzugekommen.

Handmutanten für die Definitionen ohne gültigen Werkzeug-Mutanten (`protokoll60`, `unterschrift60`, `entgegennahme60`, `antrag61`; Kopien unter `~/scratch/eo/tmp-Beschluesse60/`): 10 Mutanten, alle getötet: `protokoll60` mit ‚nicht geregelt‘ statt `besteht` für die Exekutionshandlung und für die aufgetragene Amtshandlung nach der Rechtsprechung, mit `besteht` für die übrigen Fälle (`protokoll60_sichten`, `protokoll60_nur_vollstreckungsorgan`); `unterschrift60` mit vertauschten Ausgängen je Unterzeichner und Sicht (`unterschrift60_und_209`); `entgegennahme60` mit verneinter Wertung und mit `ausschlussWenn` (`abs3_60_beispiele`); `antrag61` mit vertauschten Ausgängen je Sicht (`antrag61_sichten`). Damit haben auch die Sätze ohne brechenden Werkzeug-Mutanten (`protokoll60_sichten`, `protokoll60_nur_vollstreckungsorgan`, `unterschrift60_und_209`) je einen brechenden Mutanten.

Nachlauf nach dem Review (RS0002138 als Rechtssatz zu älterer Rechtslage: Sicht Rechtsprechung `offen` in `protokoll60` und `unterschrift60`), `tools/mutiere.py` mit `-j 1` für `protokoll60`, `protokollBeide60` und `unterschrift60`: 3 Mutanten, 1 gültig, 0 getötet, 1 überlebt, 2 ungültig. Der Überlebende ist gleichwertig (vertauschte Sichten in `protokollBeide60`, `Zustaendigkeit5b.beide5b` ist symmetrisch). Für `protokoll60` und `unterschrift60` ohne gültigen Werkzeug-Mutanten 8 neue Handmutanten (je Zweig ein anderer Ausgang, darunter die alten Ausgänge `besteht` und `ausgeschlossen` der Rechtsprechungs-Sicht), alle getötet (`protokoll60_sichten`, `unterschrift60_und_209`).

## Nicht modelliert

Alle Stellen der §§ 60 bis 62 sind in Definitionen oder Sätzen zugeordnet; es gibt keine `@nicht-modelliert`-Stelle.

Nicht abgebildet sind die Vollzugsbeschwerde nach § 68 (RS0112270, RKR0000154), der Inhalt der Weisung selbst (welche Weisung zur Behebung nötig ist), das Rekursrecht gegen einzelne Beschlüsse und Verfügungen (RS0116953, RS0028000), §§ 63, 65, 144, 145 und 352 (RS0000620, RS0002141) und die Zustellung des Einstellungsbeschlusses (RS0001432, RS0001430). Die Bindung an nicht bloß prozessleitende Beschlüsse (RS0124284) rechnet § 425 Abs 2 ZPO.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 60, 61, 62 EO, OGH RS0002138, RS0112270 | `protokoll60_sichten`, `weisung61_gdw_25`, `form62_wie_425`, `unterschrift60_und_209`

namespace AustrianLawLean.EO.Beschluesse60

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Vollzug16 (Organ16)
open AustrianLawLean.EO.Vollstreckungsorgan24 (Organ24)

/-! ## Protokoll (§ 60) -/

/-- Welche Handlung das Organ vorgenommen hat. -/
inductive Handlung60 where
  /-- Eine Exekutionshandlung (§ 60 Abs 1). -/
  | exekutionshandlung
  /-- Eine andere Amtshandlung, die das Gericht dem Vollstreckungsorgan neben seiner Tätigkeit nach der EO aufträgt (etwa die Abnahme eines Minderjährigen, OGH RS0002138). -/
  | aufgetrageneAmtshandlung
  deriving DecidableEq, Repr

/-- **§ 60 Abs 1 (je Sicht):** Ist über die Handlung ein kurzes Protokoll aufzunehmen, von dem Organ, das sie vorgenommen hat? Nur für ein Vollstreckungsorgan (`Vollzug16.Organ16.vollstreckungsorgan`); vollzieht das Gericht unmittelbar oder ein Verwalter, sagt Abs 1 nichts. Über eine Exekutionshandlung `besteht`. Über eine aufgetragene Amtshandlung außerhalb der EO sagt der **Wortlaut** nichts (‚nicht geregelt‘). Nach der **Rechtsprechung** gilt § 60 sinngemäß (OGH RS0002138), aber zu älterer Rechtslage (§ 19 AußStrG alt); ihre Fortgeltung ist nicht belegt: `offen`.
    * @key p60/abs1 -/
def protokoll60 (s : Sicht5b) (o : Organ16) (h : Handlung60) : Ausgang :=
  match o, h, s with
  | .vollstreckungsorgan, .exekutionshandlung, _ => .besteht
  | .vollstreckungsorgan, .aufgetrageneAmtshandlung, .rechtsprechung => .offen
  | _, _, _ => .nichtGeregelt

/-- **§ 60 Abs 1 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen` (`Zustaendigkeit5b.beide5b`).
    * @key p60/abs1 -/
def protokollBeide60 (o : Organ16) (h : Handlung60) : Ausgang :=
  beide5b (protokoll60 .wortlaut o h) (protokoll60 .rechtsprechung o h)

/-- Was das Protokoll enthält (§ 60 Abs 2 Satz 1, 2 und 4); Tatsachen außer der Angabe der wesentlichen Vorgänge (Wertung). -/
structure Protokoll60 where
  /-- Ort und Zeit der Aufnahme. -/
  ortUndZeit : Bool
  /-- Die Namen der bei der Exekutionshandlung anwesenden beteiligten Personen. -/
  namenDerAnwesenden : Bool
  /-- Der Gegenstand der Exekutionshandlung. -/
  gegenstand : Bool
  /-- Eine Angabe der wesentlichen Vorgänge (ob sie die wesentlichen Vorgänge erfasst, ist Wertung). -/
  wesentlicheVorgaenge : Wertung
  /-- Die bei Vornahme geleisteten Zahlungen sind beurkundet. -/
  zahlungenBeurkundet : Bool
  /-- Das Vollstreckungsorgan hat unterschrieben. -/
  unterschrieben : Bool
  deriving DecidableEq, Repr

/-- **§ 60 Abs 2 Satz 1, 2 und 4:** Erfüllt das Protokoll die Vorgaben? Ort und Zeit, Namen der anwesenden beteiligten Personen, Gegenstand und die wesentlichen Vorgänge (Satz 1); jede bei Vornahme vom Verpflichteten oder für ihn geleistete Zahlung beurkundet (Satz 2; nur wenn eine Zahlung geleistet wurde, `zahlungGeleistet`); vom Vollstreckungsorgan unterschrieben (Satz 4). Kleene-‚und‘. Eine Rechtsfolge für ein mangelhaftes Protokoll nennt § 60 nicht; die Funktion sagt nur, ob die Vorgaben erfüllt sind.
    * @key p60/abs2/satz1
    * @key p60/abs2/satz2
    * @key p60/abs2/satz4 -/
def vorgabenErfuellt60 (zahlungGeleistet : Bool) (p : Protokoll60) : Wertung :=
  Wertung.und (Wertung.ofBool (p.ortUndZeit && p.namenDerAnwesenden && p.gegenstand && p.unterschrieben &&
    (!zahlungGeleistet || p.zahlungenBeurkundet))) p.wesentlicheVorgaenge

/-- **§ 60 Abs 2 Satz 3:** Hat das Organ dem Protokoll den Beleg über die übernommenen Beträge anzuschließen? Nur wenn es Beträge übernommen hat (`betraegeUebernommen`) und sich nicht aus dem vom betreibenden Gläubiger unterfertigten Protokoll ergibt, dass sie ihm unmittelbar übergeben wurden (`unmittelbarUebergebenLautProtokoll`); sonst sagt Satz 3 nichts. Der Satz nennt ‚der Gerichtsvollzieher‘: für ihn `besteht`; für einen anderen Gerichtsbediensteten, der nach § 24 Abs 1 Satz 2 als Vollstreckungsorgan einschreitet, `offen` (Wortlautfrage).
    * @key p60/abs2/satz3 -/
def beleg60 (o : Organ24) (betraegeUebernommen unmittelbarUebergebenLautProtokoll : Bool) : Ausgang :=
  if betraegeUebernommen && !unmittelbarUebergebenLautProtokoll then
    match o with
    | .gerichtsvollzieher => .besteht
    | .andererGerichtsbediensteter => .offen
  else .nichtGeregelt

/-- Wer das Protokoll unterschreiben könnte. -/
inductive Unterzeichner60 where
  /-- Das Vollstreckungsorgan. -/
  | vollstreckungsorgan
  /-- Eine Partei (der betreibende Gläubiger oder der Verpflichtete). -/
  | partei
  deriving DecidableEq, Repr

/-- **§ 60 Abs 2 Satz 4 (je Sicht):** Ist die Unterschrift erforderlich? Die des Vollstreckungsorgans: `besteht`. Die einer Partei regelt der **Wortlaut** nicht (‚nicht geregelt‘; Satz 3 setzt ein vom Gläubiger unterfertigtes Protokoll als möglich voraus); nach der **Rechtsprechung** sind diese Protokolle nur vom Vollstreckungsorgan und nicht von den Parteien zu unterfertigen (OGH RS0002138), aber zu älterer Rechtslage (§ 19 AußStrG alt); ihre Fortgeltung ist nicht belegt: `offen`.
    * @key p60/abs2/satz4 -/
def unterschrift60 (s : Sicht5b) : Unterzeichner60 → Ausgang
  | .vollstreckungsorgan => .besteht
  | .partei => match s with
    | .wortlaut => .nichtGeregelt
    | .rechtsprechung => .offen

/-- **§ 60 Abs 3:** Hat das Vollstreckungsorgan Anträge und Erklärungen der Parteien entgegenzunehmen? Wenn sie mit seiner Amtshandlung in Zusammenhang stehen (Wertung): `besteht`; sonst sagt Abs 3 nichts.
    * @key p60/abs3 -/
def entgegennahme60 (zusammenhang : Wertung) : Ausgang :=
  folgeWenn zusammenhang

/-- **§ 60 Abs 3:** Hat das Vollstreckungsorgan sie zu beurkunden? ‚erforderlichenfalls‘: wenn sie mit der Amtshandlung in Zusammenhang stehen und die Beurkundung erforderlich ist (beides Wertungen, Kleene-‚und‘): `besteht`; sonst sagt Abs 3 nichts.
    * @key p60/abs3 -/
def beurkundung60 (zusammenhang erforderlich : Wertung) : Ausgang :=
  folgeWenn (Wertung.und zusammenhang erforderlich)

/-! ## Weisungen (§ 61) -/

/-- **§ 61:** Hat das Gericht dem Vollstreckungsorgan von Amts wegen Weisungen zu erteilen? Wenn die Exekutionshandlung nicht gesetzgemäß oder nicht auftraggemäß ausgeführt wurde (Wertungen, Kleene-‚oder‘ der Verneinungen): `besteht`; wurde sie gesetz- und auftraggemäß ausgeführt, sagt § 61 nichts.
    * @key p61/t1 -/
def weisung61 (gesetzgemaess auftraggemaess : Wertung) : Ausgang :=
  folgeWenn (Wertung.oder (Wertung.nicht gesetzgemaess) (Wertung.nicht auftraggemaess))

/-- **§ 61 (je Sicht):** Hat eine Partei das Recht, die Erteilung einer bestimmten Weisung zu beantragen? Der **Wortlaut** nennt nur die Weisung von Amts wegen und sagt dazu nichts (‚nicht geregelt‘); nach der **Rechtsprechung** nicht, nur die Vollzugsbeschwerde nach § 68 (OGH RS0112270, LG Krems/Donau RKR0000154: `ausgeschlossen`).
    * @key p61/t1 -/
def antrag61 : Sicht5b → Ausgang
  | .wortlaut => .nichtGeregelt
  | .rechtsprechung => .ausgeschlossen

/-! ## Form der Entscheidungen (§ 62) -/

/-- **§ 62:** Ergeht die gerichtliche Entscheidung oder Verfügung im Exekutionsverfahren durch Beschluss? ‚Sofern nicht‘ ein durch Klage eingeleiteter Streit zu entscheiden ist (Tatsache) oder das Gesetz etwas anderes anordnet (Wertung): Steht eine der Ausnahmen fest, sagt § 62 nichts (‚nicht geregelt‘, es gilt die andere Regel). Ordnet das Gesetz nichts anderes an, `besteht`; ist das offen, `offen`.
    * @key p62/t1 -/
def form62 (klagestreit : Bool) (gesetzOrdnetAnderesAn : Wertung) : Ausgang :=
  if klagestreit then .nichtGeregelt
  else match gesetzOrdnetAnderesAn with
    | .ja => .nichtGeregelt
    | .nein => .besteht
    | .offen => .offen

/-! ## Sätze -/

/-- **§ 60 Abs 1 (je Sicht):** Exekutionshandlung eines Vollstreckungsorgans: beide Sichten `besteht`. Aufgetragene Amtshandlung: Wortlaut ‚nicht geregelt‘, Rechtsprechung zu älterer Rechtslage `offen` (RS0002138), beide `offen`. Vollzieht das Gericht oder ein Verwalter: ‚nicht geregelt‘. -/
theorem protokoll60_sichten :
    protokoll60 .wortlaut .vollstreckungsorgan .exekutionshandlung = .besteht ∧
    protokoll60 .rechtsprechung .vollstreckungsorgan .exekutionshandlung = .besteht ∧
    protokoll60 .wortlaut .vollstreckungsorgan .aufgetrageneAmtshandlung = .nichtGeregelt ∧
    protokoll60 .rechtsprechung .vollstreckungsorgan .aufgetrageneAmtshandlung = .offen ∧
    protokollBeide60 .vollstreckungsorgan .aufgetrageneAmtshandlung = .offen ∧
    protokollBeide60 .vollstreckungsorgan .exekutionshandlung = .besteht ∧
    protokoll60 .rechtsprechung .gericht .exekutionshandlung = .nichtGeregelt ∧
    protokoll60 .rechtsprechung .verwalter .aufgetrageneAmtshandlung = .nichtGeregelt ∧
    protokollBeide60 .gericht .exekutionshandlung = .nichtGeregelt := by decide

/-- **§ 60 Abs 1 mit § 16 Abs 2 (für alle Organe, Handlungen und Sichten):** Besteht die Protokollpflicht, ist das Organ ein Vollstreckungsorgan, das im Auftrag und unter Leitung des Gerichts handelt (`Vollzug16.imAuftragDesGerichts16`). -/
theorem protokoll60_nur_vollstreckungsorgan (s : Sicht5b) (o : Organ16) (h : Handlung60) (hp : protokoll60 s o h = .besteht) :
    o = .vollstreckungsorgan ∧ Vollzug16.imAuftragDesGerichts16 o = .besteht := by
  cases o <;> cases h <;> cases s <;> simp_all [protokoll60, Vollzug16.imAuftragDesGerichts16]

/-- Ein vollständiges Protokoll für die Beispiele.
    * Keine Stelle des Gesetzes; Beispiel. -/
def musterProtokoll60 : Protokoll60 := ⟨true, true, true, .ja, true, true⟩

/-- **§ 60 Abs 2 Satz 1, 2 und 4:** Vollständiges Protokoll: `ja`. Bei geleisteter Zahlung ohne Beurkundung: `nein`; ohne Zahlung kommt es auf die Beurkundung nicht an (`ja`). Ohne Unterschrift, ohne Ort und Zeit, ohne Namen oder Gegenstand: `nein`. Wesentliche Vorgänge offen: `offen`, fehlen sie: `nein`. -/
theorem vorgabenErfuellt60_beispiele :
    vorgabenErfuellt60 true musterProtokoll60 = .ja ∧
    vorgabenErfuellt60 true { musterProtokoll60 with zahlungenBeurkundet := false } = .nein ∧
    vorgabenErfuellt60 false { musterProtokoll60 with zahlungenBeurkundet := false } = .ja ∧
    vorgabenErfuellt60 false { musterProtokoll60 with unterschrieben := false } = .nein ∧
    vorgabenErfuellt60 false { musterProtokoll60 with ortUndZeit := false } = .nein ∧
    vorgabenErfuellt60 false { musterProtokoll60 with namenDerAnwesenden := false } = .nein ∧
    vorgabenErfuellt60 false { musterProtokoll60 with gegenstand := false } = .nein ∧
    vorgabenErfuellt60 false { musterProtokoll60 with wesentlicheVorgaenge := .offen } = .offen ∧
    vorgabenErfuellt60 false { musterProtokoll60 with wesentlicheVorgaenge := .nein } = .nein := by decide

/-- **§ 60 Abs 2 Satz 3:** Beträge übernommen, unmittelbare Übergabe nicht ausgewiesen: Gerichtsvollzieher `besteht`, anderer Gerichtsbediensteter `offen` (Wortlautfrage). Unmittelbare Übergabe ausgewiesen oder keine Beträge übernommen: ‚nicht geregelt‘. -/
theorem beleg60_beispiele :
    beleg60 .gerichtsvollzieher true false = .besteht ∧
    beleg60 .andererGerichtsbediensteter true false = .offen ∧
    beleg60 .gerichtsvollzieher true true = .nichtGeregelt ∧
    beleg60 .gerichtsvollzieher false false = .nichtGeregelt ∧
    beleg60 .andererGerichtsbediensteter false false = .nichtGeregelt := by decide

/-- **§ 60 Abs 2 Satz 4 und § 209 Abs 3 ZPO:** Die Unterschrift des Vollstreckungsorgans ist erforderlich wie die des leitenden Richters. Die einer Partei ist beim Verhandlungsprotokoll über einen Vergleich nach § 209 Abs 3 Satz 2 ZPO erforderlich (`ZPO.Verhandlungsprotokoll207.unterschriftErforderlich`); beim Protokoll nach § 60 nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung zu älterer Rechtslage (RS0002138) `offen`. -/
theorem unterschrift60_und_209 :
    unterschrift60 .wortlaut .vollstreckungsorgan = .besteht ∧
    unterschrift60 .rechtsprechung .vollstreckungsorgan = .besteht ∧
    ZPO.Verhandlungsprotokoll207.unterschriftErforderlich .leitenderRichter false false = .besteht ∧
    unterschrift60 .wortlaut .partei = .nichtGeregelt ∧
    unterschrift60 .rechtsprechung .partei = .offen ∧
    beide5b (unterschrift60 .wortlaut .partei) (unterschrift60 .rechtsprechung .partei) = .offen ∧
    ZPO.Verhandlungsprotokoll207.unterschriftErforderlich .parteiOderVertreter true false = .besteht := by decide

/-- **§ 60 Abs 3:** Im Zusammenhang mit der Amtshandlung entgegenzunehmen (`besteht`), nur erforderlichenfalls zu beurkunden; ohne Zusammenhang sagt Abs 3 nichts; offen bleibt offen. -/
theorem abs3_60_beispiele :
    entgegennahme60 .ja = .besteht ∧ entgegennahme60 .nein = .nichtGeregelt ∧ entgegennahme60 .offen = .offen ∧
    beurkundung60 .ja .ja = .besteht ∧ beurkundung60 .ja .nein = .nichtGeregelt ∧
    beurkundung60 .nein .ja = .nichtGeregelt ∧ beurkundung60 .ja .offen = .offen := by decide

/-- **§ 61 mit § 25 Abs 1 Satz 1 (für alle Wertungen):** Die Weisung ist genau dann zu erteilen, wenn die Tätigkeit des Vollstreckungsorgans mit denselben Wertungen nach § 25 Abs 1 Satz 1 unzulässig ist (`Vollstreckungsorgan24.taetigkeit25`: außerhalb des gesetzlichen Wirkungskreises oder der erteilten Aufträge). Annahme: gesetzgemäß heißt im gesetzlichen Wirkungskreis, auftraggemäß innerhalb der Aufträge. -/
theorem weisung61_gdw_25 (gesetzgemaess auftraggemaess : Wertung) :
    weisung61 gesetzgemaess auftraggemaess = .besteht ↔
      Vollstreckungsorgan24.taetigkeit25 gesetzgemaess auftraggemaess = .ausgeschlossen := by
  cases gesetzgemaess <;> cases auftraggemaess <;> decide

/-- **§ 61:** Nicht gesetzgemäß oder nicht auftraggemäß: Weisung `besteht`; beides gemäß: ‚nicht geregelt‘; offen: `offen`. -/
theorem weisung61_beispiele :
    weisung61 .nein .ja = .besteht ∧ weisung61 .ja .nein = .besteht ∧ weisung61 .ja .ja = .nichtGeregelt ∧
    weisung61 .offen .ja = .offen ∧ weisung61 .ja .offen = .offen ∧ weisung61 .offen .nein = .besteht := by decide

/-- **§ 61 (je Sicht):** Antrag einer Partei auf eine bestimmte Weisung: Wortlaut ‚nicht geregelt‘, Rechtsprechung `ausgeschlossen` (RS0112270), beide `offen`. Die Weisung von Amts wegen hängt vom Antrag nicht ab. -/
theorem antrag61_sichten :
    antrag61 .wortlaut = .nichtGeregelt ∧ antrag61 .rechtsprechung = .ausgeschlossen ∧
    beide5b (antrag61 .wortlaut) (antrag61 .rechtsprechung) = .offen ∧ weisung61 .nein .ja = .besteht := by decide

/-- **§ 62:** Kein Klagestreit, das Gesetz ordnet nichts anderes an: Beschluss (`besteht`); offen: `offen`. Klagestreit oder andere Anordnung: ‚nicht geregelt‘, beim Klagestreit auch wenn die andere Anordnung offen ist. -/
theorem form62_beispiele :
    form62 false .nein = .besteht ∧ form62 false .offen = .offen ∧ form62 false .ja = .nichtGeregelt ∧
    form62 true .nein = .nichtGeregelt ∧ form62 true .offen = .nichtGeregelt := by decide

/-- **§ 62 mit § 425 Abs 1 ZPO (für alle Eingaben):** Ordnet das Gesetz nichts anderes an, ergeht die Entscheidung genau dann durch Beschluss, wenn § 425 Abs 1 ZPO die Beschlussform ergibt (`ZPO.Beschluesse425.massgeblicheForm`); der durch Klage eingeleitete Streit entspricht dort dem vorgeschriebenen Urteil (Annahme). -/
theorem form62_wie_425 (klagestreit : Bool) (f : ZPO.Beschluesse425.Form425) :
    form62 klagestreit .nein = .besteht ↔ ZPO.Beschluesse425.massgeblicheForm klagestreit f = .beschluss := by
  cases klagestreit <;> simp [form62, ZPO.Beschluesse425.massgeblicheForm]

end AustrianLawLean.EO.Beschluesse60
