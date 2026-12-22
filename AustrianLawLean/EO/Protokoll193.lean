import AustrianLawLean.EO.Verwaltung188
import AustrianLawLean.EO.Verteilung122

/-!
# Übergang der Zwangsverwaltung und Protokoll über den Versteigerungstermin (§§ 193, 194 EO)

Das Modul erfasst den Übergang einer vor dem Versteigerungstermin eingeleiteten Zwangsverwaltung in eine Verwaltung zugunsten des Erstehers mit dem Tag des Zuschlags (§ 193 Abs 1 Satz 1, mit den Auslagen nach `Verwaltung188.berichtigung191`), die Verständigung des Verwalters, die Ernennung des Erstehers zum Verwalter mit den Lesarten des Verweises ‚§ 190 Z 1‘ (über `Verwaltung188.antrag190` und `Verwaltung188.ernennung191`), die Verteilung der Erträgnisse vor dem Zuschlag nach §§ 122 bis 128 (§ 193 Abs 2, mit `Verteilung122.zeitpunkt122`), sowie die Angaben im Protokoll über den Versteigerungstermin, die Unterschriften und die Beurkundung ihrer Verweigerung (§ 194).

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 193 (`NOR40237094`), § 194 (`NOR40237095`).

Zitierte Normen (nicht vollständig modelliert): §§ 190 bis 192 EO (über `Verwaltung188`), §§ 122 bis 128 EO (über `Verteilung122`).

Frühere Gliederung und Fassungen (gelesen, zum Einordnen der Rechtsprechung, gleiche Gesetzesnummer): Der heutige § 193 stand vor der Neugliederung durch BGBl. I Nr. 86/2021 als § 161 in der EO (Fassung vom 30. Juni 2021 gelesen, `NOR40009533`): gleicher Wortlaut, aber mit den Verweisen ‚(§§. 158 bis 160)‘ und ‚unter den im §. 159 Z 1 angegebenen Voraussetzungen‘; die früheren §§ 158 bis 160 sind heute §§ 190 bis 192. § 194 hatte schon damals seine Nummer (Fassung vom 30. Juni 2021 gelesen, `NOR40009563`, gleich lautend); in der Fassung vom 1. August 1989 bis 30. September 2000 (`NOR12021117`) verlangte Z 3 ‚die Namen der Bieter und die von jedem derselben geleistete Sicherheit‘, Z 7 ‚die Rückstellung des Vadiums an die Bieter‘ und Abs 3 die Unterfertigung der Versteigerungsbedingungen durch den Meistbietenden (Z 7 und Abs 3 aufgehoben durch BGBl. I Nr. 59/2000 mit Wirkung ab 1. Oktober 2000).

Zitate:
* **§ 193 EO:**
  * § 193 Abs 1 Satz 1: „Eine vor dem Versteigerungstermin zu Gunsten eines Gläubigers eingeleitete Zwangsverwaltung geht mit dem Tage des Zuschlages ohne Unterbrechung in eine Verwaltung zu Gunsten des Erstehers über (§§ 190 bis 192).“
  * § 193 Abs 1 Satz 2: „Der Verwalter ist von der Erteilung des Zuschlages von amtswegen zu verständigen.“
  * § 193 Abs 1 Satz 3: „An dessen Stelle kann unter den im § 190 Z 1 angegebenen Voraussetzungen auf Antrag der Ersteher zum Verwalter ernannt werden.“
  * § 193 Abs 2: „Die Verteilung der Erträgnisse, die auf die Zeit vor dem Tag des Zuschlages entfallen, hat nach den Vorschriften der §§ 122 bis 128 zu geschehen; wenn das Versteigerungsverfahren vor seinem Abschluss eingestellt wird, erfolgt die Verteilung der Erträgnisse ohne Rücksicht auf eine dazwischenliegende Verwaltung zu Gunsten des Erstehers.“
* **§ 194 EO:**
  * § 194 Abs 1 Satz 1: „Das über den Versteigerungstermin aufzunehmende Protokoll hat insbesondere anzugeben:“
  * § 194 Abs 1 Z 1: „die Namen des Richters, des Schriftführers und derjenigen anwesenden Personen, die vom Versteigerungstermin zu verständigen waren;“
  * § 194 Abs 1 Z 2: „die Zeit des Beginnes des Termins, der Aufforderung zur Abgabe von Anboten und des Schlusses der Versteigerung;“
  * § 194 Abs 1 Z 3: „die Namen der Bieter und jeweils deren Geburtsdatum, Adresse und Staatsangehörigkeit sowie beim Ersteher zusätzlich die von ihm geleistete Sicherheit;“
  * § 194 Abs 1 Z 4: „alle bei der Versteigerung vorgekommenen, zugelassenen oder vom Richter zurückgewiesenen Anbote;“
  * § 194 Abs 1 Z 5: „die im Termine verkündete Entscheidung über den Zuschlag;“
  * § 194 Abs 1 Z 6 Satz 1: „bei Erhebung von Widersprüchen gegen die Erteilung des Zuschlages den Namen der Widerspruch erhebenden Personen, die für den Widerspruch angeführten Gründe, die vorgebrachten Beweise und das aus den Erklärungen der Beteiligten sich ergebende Sachverhältnis.“
  * § 194 Abs 2 Satz 1: „Das Protokoll ist von den Personen zu unterschreiben, die beim Versteigerungsakt als Bieter mitgewirkt oder gegen den Zuschlag Widerspruch erhoben haben.“
  * § 194 Abs 2 Satz 2: „Wird die Unterschrift verweigert, so ist dies unter Angabe des hiefür geltend gemachten Grundes in einem Anhange zum Protokolle zu beurkunden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026, Justiz, mit Text: § 193 (0 Treffer), § 194 (3 Treffer, alle gelesen); unter der früheren Nummer § 161 (8 Treffer, alle gelesen). 0 Treffer heißt nur, dass unter dieser Abfrage nichts verzeichnet ist. VwGH und VfGH: nicht abgefragt. Bei nicht einschlägigen Rechtssätzen ist meist nur der erste Satz wiedergegeben. Rechtssätze:
* früher § 161 (heute § 193), OGH **RS0002633** (`ECLI:AT:OGH0002:1991:RS0002633`, 1Ob606/91; 7Ob502/94; 5Ob239/07v; 2008-01-22): »Der Zwangsverwalter ist gesetzlicher Vertreter der Zwangsverwaltungsmasse.« Einordnung: Rechtssatz zu früherer Gliederung (früher § 161 = heute § 193; Fassung vom 30. 6. 2021 gelesen, `NOR40009533`, gleicher Wortlaut bis auf die Verweise ‚§§ 158 bis 160‘ und ‚§ 159 Z 1‘). Wechsel in der gesetzlichen Vertretung, wenn der Ersteher den Verwalter ersetzt; nicht modelliert.
* früher § 161 (heute § 193), OGH **RS0112554** (`ECLI:AT:OGH0002:1999:RS0112554`, 3Ob94/99s; 1999-08-25): »Die bewilligte Zwangsverwaltung ist gemäß § 161 Abs 1 EO bereits mit dem Tag, an dem der Zuschlag im Versteigerungstermin verkündet wurde, in eine (einstweilige) Verwaltung zugunsten des Erstehers übergegangen.« Einordnung: Rechtssatz zu früherer Gliederung (früher § 161 = heute § 193; Fassung vom 30. 6. 2021 gelesen, `NOR40009533`, gleicher Wortlaut bis auf die Verweise ‚§§ 158 bis 160‘ und ‚§ 159 Z 1‘). Übergang schon am Tag der Verkündung des Zuschlags; bestätigt Abs 1 Satz 1 (Quelle für `uebergang193`).
* früher § 161 (heute § 193), OGH **RS0106141** (`ECLI:AT:OGH0002:1996:RS0106141`, 8Ob2114/96g; 1996-10-17): »Ab dem Zeitpunkt, zu welchem feststeht, daß nach Rechtswirksamkeit des Kaufvertrages zwischen Masseverwalter und Freihandkäufer der Weiterbestand der exekutiven Zwangsverwaltung einer Liegenschaft zu einer konkurswidrigen Bevorzugung eines Gläubigers führen würde, ist das Absonderungsrecht unbeachtlich und hat das Konkursgericht in analoger Anwendung der Bestimmungen des § 161 Abs 1 EO die erforderlichen Verfügungen zu treffen.« Einordnung: Betrifft die sinngemäße Anwendung im Konkurs; nicht modelliert.
* früher § 161 (heute § 193), OGH **RS0002556** (`ECLI:AT:OGH0002:1991:RS0002556`, 1Ob606/91; 1991-12-18): »Geht eine Zwangsverwaltung in eine Verwaltung zugunsten des Erstehers über, stehen die früher dem Zwangsverwalter zugestandenen Befugnisse dann dem allenfalls an seiner Stelle bestellten einstweiligen Verwalter zu (ZBl 1935/415).« Einordnung: Rechtssatz zu früherer Gliederung (früher § 161 = heute § 193; Fassung vom 30. 6. 2021 gelesen, `NOR40009533`, gleicher Wortlaut bis auf die Verweise ‚§§ 158 bis 160‘ und ‚§ 159 Z 1‘). Die Befugnisse des Zwangsverwalters gehen auf den an seiner Stelle bestellten Verwalter über; nicht eigens modelliert.
* früher § 161 (heute § 193), OGH **RS0002762** (`ECLI:AT:OGH0002:1986:RS0002762`, 3Ob52/86; 1986-04-30): »Die Zwangsverwaltung einer Liegenschaft wird durch deren Zwangsversteigerung nicht behindert; es kann auch nach Beginn der Zwangsversteigerung die Zwangsverwaltung eingeleitet werden.« Einordnung: Rechtssatz zu früherer Gliederung (früher § 161 = heute § 193; Fassung vom 30. 6. 2021 gelesen, `NOR40009533`, gleicher Wortlaut bis auf die Verweise ‚§§ 158 bis 160‘ und ‚§ 159 Z 1‘). Zwangsverwaltung auch nach Beginn der Zwangsversteigerung; steht neben Abs 1 Satz 1 (eine nach dem Termin eingeleitete Zwangsverwaltung: `uebergang193` ‚nicht geregelt‘).
* früher § 161 (heute § 193), OGH **RS0002907** (`ECLI:AT:OGH0002:1962:RS0002907`, 3Ob52/62; 1962-04-27): »Zuweisdung aus einer Zwangsverwaltung der später versteigerten Liegenschaft ist materiell nicht anders als eine sonstige Zahlung auf eine einverleibte Kredithöchstbetragshypothek zu beurteilen.« Einordnung: Betrifft die Zuweisung auf eine Höchstbetragshypothek; nicht modelliert.
* früher § 161 (heute § 193), OGH **RS0002905** (`ECLI:AT:OGH0002:1962:RS0002905`, 3Ob54/62; 1962-04-27): »Der Gläubiger, zu dessen Gunsten ein Pfandrecht bis zu einem Höchstbetrag einverleibt ist, braucht sich bei der Meistbotsverteilung vom Höchstbetrag nicht abziehen zu lassen, was er aus den Erträgnissen einer Zwangsverwaltung derselben Liegenschaft erhalten hat.« Einordnung: Betrifft die Höchstbetragshypothek bei der Meistbotsverteilung; nicht modelliert.
* früher § 161 (heute § 193), OGH **RS0002230** (`ECLI:AT:OGH0002:1936:RS0002230`, 1Ob1093/36; 1936-12-09): »Zu den nach §§ 122 bis 128 EO zu verteilenden Zwangsverwaltungserträgnissen, die auf die Zeit vor dem Tage des Zuschlages entfallen, gehören auch die noch nicht zu Geld gemachten, aber vom Zwangsverwalter gewonnenen Früchte der Liegenschaft. Gegen die Bewilligung einer abgesonderten Exekution auf diese Früchte steht dem Zwangsverwalter ein Rekursrecht zu. Ihm sind auch die Kosten des erfolgreichen Rekurses zuzusprechen.« Einordnung: Rechtssatz zu früherer Gliederung (früher § 161 = heute § 193; Fassung vom 30. 6. 2021 gelesen, `NOR40009533`, gleicher Wortlaut bis auf die Verweise ‚§§ 158 bis 160‘ und ‚§ 159 Z 1‘). Auch gewonnene, noch nicht zu Geld gemachte Früchte entfallen auf die Zeit vor dem Zuschlag. Spannung (siehe dort), gerechnet in `vorZuschlagNach193 .rechtsprechung`; der Rekurs des Zwangsverwalters ist nicht modelliert.
* § 194, OGH **RS0002793** (`ECLI:AT:OGH0002:1979:RS0002793`, 1Ob757/78; 1Ob772/83; 8Ob618/84; 2Ob558/90; 3Ob4/05t; 2005-04-27): »Die Versteigerungsbedingungen legen jene Bedingungen fest, unter denen der Verkauf des Versteigerungsobjektes erfolgt.« Einordnung: Rechtssatz zu früherer Fassung (Abs 3: Unterfertigung der Versteigerungsbedingungen durch den Meistbietenden, Fassung vom 1. 8. 1989 bis 30. 9. 2000 gelesen, `NOR12021117`; aufgehoben durch BGBl. I Nr. 59/2000 ab 1. 10. 2000); nicht einschlägig.
* § 194, OGH **RS0002908** (`ECLI:AT:OGH0002:1984:RS0002908`, 3Ob11/84; 1984-03-28): »Daß der Ersteher entgegen der Vorschrift des § 194 Abs 3 EO die Versteigerungsbedingungen nicht unterfertigt, ändert nichts daran, daß er an diese trotzdem gebunden ist.« Einordnung: Rechtssatz zu früherer Fassung (Abs 3 in der Fassung vom 1. 8. 1989 bis 30. 9. 2000, `NOR12021117`; aufgehoben durch BGBl. I Nr. 59/2000 ab 1. 10. 2000); nicht einschlägig.
* § 194, OGH **RS0002906** (`ECLI:AT:OGH0002:1967:RS0002906`, 1Ob133/67; 1967-06-29): »Die Unterfertigung der Versteigerungsbedingungen hat nur für das Exekutionsverfahren die in der EO vorgesehenen Wirkungen (SZ 14/39).« Einordnung: Rechtssatz zu früherer Fassung (Abs 3 in der Fassung vom 1. 8. 1989 bis 30. 9. 2000, `NOR12021117`; aufgehoben durch BGBl. I Nr. 59/2000 ab 1. 10. 2000); nicht einschlägig.

## Spannungen

### Gewonnene, noch nicht verwertete Früchte gehören zu den Erträgnissen vor dem Zuschlag
**Art:** Ergänzung

**Wortlaut:** § 193 Abs 2 EO: „Die Verteilung der Erträgnisse, die auf die Zeit vor dem Tag des Zuschlages entfallen, hat nach den Vorschriften der §§ 122 bis 128 zu geschehen; wenn das Versteigerungsverfahren vor seinem Abschluss eingestellt wird, erfolgt die Verteilung der Erträgnisse ohne Rücksicht auf eine dazwischenliegende Verwaltung zu Gunsten des Erstehers.“ (`NOR40237094`)

**Rechtsprechung:** OGH RS0002230, 1 Ob 1093/36, 9. 12. 1936: »Zu den nach §§ 122 bis 128 EO zu verteilenden Zwangsverwaltungserträgnissen, die auf die Zeit vor dem Tage des Zuschlages entfallen, gehören auch die noch nicht zu Geld gemachten, aber vom Zwangsverwalter gewonnenen Früchte der Liegenschaft.« Zum früheren § 161 Abs 2 (`NOR40009533`, gleich lautend).

**Modell:** `vorZuschlagNach193` rechnet beide Sichten: Ist ein Erträgnis vor dem Zuschlag gewonnen, aber erst ab ihm oder noch nicht verwertet, nach dem Wortlaut `offen` (‚entfallen‘ lässt die Anknüpfung offen), nach der Rechtsprechung vor dem Zuschlag. `verteilung193_sichten` zeigt den Unterschied.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚§ 190 Z 1‘ (§ 193 Abs 1 Satz 3, Verweis ins Leere):** § 190 hat keine Ziffern. Der frühere § 161 verwies auf ‚§ 159 Z 1‘, der heute § 191 Z 1 ist (Ersteher als Verwalter, sofern keine Bedenken); die Neugliederung hat ihn offenbar auf ‚§ 190‘ statt ‚§ 191‘ umgestellt (Folgerung; § 192 Satz 4 verweist für den neuen Ersteher richtig auf ‚§ 191 Z 1‘). Beide Lesarten gerechnet (`Lesart193`, `ernennung193_lesarten`); mit § 191 Z 1 gleich § 192 Satz 4 für alle Eingaben (`ernennung193_wie_192`).
* **‚vor dem Versteigerungstermin‘ (§ 193 Abs 1 Satz 1):** Eine am Tag des Termins oder später eingeleitete Zwangsverwaltung nennt Satz 1 nicht (‚nicht geregelt‘; zur Zulässigkeit RS0002762).
* **‚insbesondere‘ (§ 194 Abs 1 Satz 1):** Die Aufzählung ist nicht abschließend; zu anderen Angaben sagt Abs 1 nichts (`angabe194`).
* **Sicherheit der Bieter (§ 194 Abs 1 Z 3):** Seit 1. 10. 2000 (BGBl. I Nr. 59/2000) nur beim Ersteher (`bieterangabe194`); zu den übrigen Bietern sagt Z 3 nichts.

## Befunde

* **Übergang und Auslagen (`uebergang193_beispiele`, `berichtigung193_beispiel`):** Ab dem Tag des Zuschlags gelten für die Auslagen die Regeln der einstweiligen Verwaltung (§ 191 Z 4); vorher fällige Auslagen sind aus deren Erträgnissen nicht zu berichtigen.
* **Ersteher als Verwalter (`ernennung193_wie_192`, `ernennung193_lesarten`):** Nach der Lesart ‚§ 191 Z 1‘ gilt für alle Eingaben dasselbe wie für den neuen Ersteher nach § 192 Satz 4; die Lesart ‚§ 190‘ führt bei Säumnis, Bedenken und Übergabe zu anderen Ergebnissen.
* **Erträgnisse nach dem Zuschlag (`verteilung193_nach_zuschlag`):** Für alle Erträgnisse, die ab dem Zuschlag gewonnen sind, gilt die Verteilung nach §§ 122 ff genau dann, wenn das Verfahren vor seinem Abschluss eingestellt wird.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`); nach einem Beitritt kommt es auf den Antrag des führenden betreibenden Gläubigers an (§ 502 Abs 5). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung wie `EO.Termin177`: Pflicht, Befugnis oder Rechtsfolge = `besteht`; Norm schweigt = ‚nicht geregelt‘; ‚kann … unter … Voraussetzungen‘ und ‚insbesondere‘ ohne Umkehrschluss.
* Tage als `KalenderTag`; ein Erträgnis knüpft an den Tag der Gewinnung und den der Verwertung an (Eingaben).

## Mutationstest

`tools/mutiere.py`, 21. Dezember 2026, `-j 1`: 91 Mutanten, 73 gültig, 64 getötet, 9 überlebt, 18 ungültig (Fehler in einer Definition). Danach getötet mit einem neuen Glied von `verteilung193_sichten` (Verkauf am Tag des Zuschlags): ‚≤‘ statt ‚<‘ in `vorZuschlagNach193`; Nachlauf mit `--def vorZuschlagNach193`: 19 Mutanten, 17 gültig, 17 getötet, 0 überlebt, 2 ungültig. Die übrigen acht Überlebenden sind gleichwertig oder betreffen Beispieldaten: vertauschte Argumente von `beide5b` in `ernennung193` und `verteilung193` (symmetrisch); die Negation von Übergabe und Säumnis im Aufruf `ernennungNach193 .p191z1` (die Lesart liest sie nicht); vertauschte Wertungen der Unzweckmäßigkeit und des Nichtleidens im Aufruf von `Verteilung122.zeitpunkt122` (dort mit dem kommutativen Kleene-‚und‘ verknüpft); drei geänderte Wertungen in den Beispieldaten `eignungBsp193` (Beispieldaten; die Ausgänge der Beispiele ändern sich dadurch nicht).

## Nicht modelliert

Nicht abgebildet sind die Wirkungen des Übergangs auf Prozesse des Verwalters (RS0002633, RS0002556), die Verteilung nach §§ 123 bis 128 im Einzelnen (nur der Zeitpunkt nach § 122 ist gerechnet) und die Form des Protokolls über die Aufzählung hinaus.

* @nicht-modelliert p194/abs1/z6/satz2: ‚(Anm.: Z 7 aufgehoben durch BGBl. I Nr. 59/2000)‘, kein geltender Normtext.
* @nicht-modelliert p194/abs2/satz3: ‚(Anm.: Abs. 3 aufgehoben durch BGBl. I Nr. 59/2000)‘, kein geltender Normtext.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 193, 194 EO, OGH RS0002230 | `ernennung193_wie_192`, `ernennung193_lesarten`, `verteilung193_nach_zuschlag`, `verteilung193_sichten`, `fehlend194_beispiele`

namespace AustrianLawLean.EO.Protokoll193

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Zwangsverwaltung97 (Gegenstand97)
open AustrianLawLean.EO.Verwalter79 (Person80)
open AustrianLawLean.EO.Zwangsverwalter106 (Unternehmen106 Eignung106)
open AustrianLawLean.EO.Ertraege113 (Posten120)
open AustrianLawLean.EO.Verteilung122 (Zeitpunkt122)

/-! ## Übergang der Zwangsverwaltung (§ 193 Abs 1) -/

/-- **§ 193 Abs 1 Satz 1:** Ist die Zwangsverwaltung am Tag eine Verwaltung zugunsten des Erstehers (§§ 190 bis 192)? Eine ‚vor dem Versteigerungstermin‘ (Tag der Einleitung vor dem Tag des Termins) eingeleitete Zwangsverwaltung ‚geht mit dem Tage des Zuschlages ohne Unterbrechung‘ über (Zuschlag `none`: noch keiner): ab dem Tag des Zuschlags `besteht`. Vorher, ohne Zuschlag und bei einer später eingeleiteten Zwangsverwaltung sagt Satz 1 nichts (kein ‚nur‘). Ein Zuschlag vor dem Versteigerungstermin ist unmöglich: `none`.
    * @key p193/abs1/satz1 -/
def uebergang193 (einleitung termin : KalenderTag) (zuschlag : Option KalenderTag) (tag : KalenderTag) : Option Ausgang :=
  match zuschlag with
  | none => some .nichtGeregelt
  | some z =>
    if z.val.toTag < termin.val.toTag then none
    else if einleitung.val.toTag < termin.val.toTag && z.val.toTag ≤ tag.val.toTag then some .besteht
    else some .nichtGeregelt

/-- **§ 193 Abs 1 Satz 1 mit § 191 Z 4 (Verweis auf §§ 190 bis 192):** Ist die Auslage aus den Erträgnissen der übergegangenen Verwaltung zu berichtigen? Wie in der einstweiligen Verwaltung (`Verwaltung188.berichtigung191`), die mit dem Tag des Zuschlags beginnt (Ende: keines, sie läuft); `none` wie dort.
    * @key p193/abs1/satz1 -/
def berichtigung193 (zuschlag : KalenderTag) (ende : Option KalenderTag) (p : Posten120) : Option Ausgang :=
  Verwaltung188.berichtigung191 zuschlag ende p

/-- **§ 193 Abs 1 Satz 2:** Ist der Verwalter von der Erteilung des Zuschlags von Amts wegen zu verständigen? Besteht eine übergehende Zwangsverwaltung (Tatsache) und ist der Zuschlag erteilt (Tatsache): `besteht`; sonst sagt Satz 2 nichts.
    * @key p193/abs1/satz2 -/
def verstaendigung193 (uebergehend erteilt : Bool) : Ausgang :=
  if uebergehend && erteilt then .besteht else .nichtGeregelt

/-- Worauf ‚unter den im § 190 Z 1 angegebenen Voraussetzungen‘ (§ 193 Abs 1 Satz 3) verweist (Lesart, keine Voreinstellung): § 190 hat keine Ziffern; im früheren § 161 stand ‚§ 159 Z 1‘, und der frühere § 159 ist heute § 191. -/
inductive Lesart193 where
  /-- Auf § 190 (Abs 1): der Ersteher, wenn er mit dem Erlag des Meistbots nicht säumig ist und die Liegenschaft noch nicht übergeben wurde (`Verwaltung188.antrag190`). -/
  | p190
  /-- Auf § 191 Z 1 (Redaktionsversehen): keine Bedenken gegen den Ersteher (`Verwaltung188.ernennung191`). -/
  | p191z1
  deriving DecidableEq, Repr

/-- **§ 193 Abs 1 Satz 3 (je Lesart):** Kann der Ersteher an Stelle des Verwalters zum Verwalter ernannt werden? ‚auf Antrag‘ (Tatsache; ohne Antrag sagt Satz 3 nichts) ‚unter den im § 190 Z 1 angegebenen Voraussetzungen‘: nach `Lesart193.p190` wie der Antrag des Erstehers nach § 190 (`Verwaltung188.antrag190` mit dem erteilten Zuschlag, der Übergabe und der Säumnis, beide Sichten dort; `none` wie dort), nach `Lesart193.p191z1` wie die Ernennung nach § 191 Z 1 (`Verwaltung188.ernennung191`, beide Lesarten dort).
    * @key p193/abs1/satz3 -/
def ernennungNach193 (l : Lesart193) (antrag : Bool) (g : Gegenstand97) (uebergeben saeumig : Bool)
    (bedenkenPerson bedenkenAndere andersAngeordnet : Wertung) (p : Person80) (u : Unternehmen106) (e : Eignung106) :
    Option Ausgang :=
  if !antrag then some .nichtGeregelt
  else match l with
    | .p190 => Verwaltung188.antrag190 g .erteilt uebergeben (.ersteher saeumig)
    | .p191z1 => some (Verwaltung188.ernennung191 bedenkenPerson bedenkenAndere andersAngeordnet p u e)

/-- **§ 193 Abs 1 Satz 3 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`; `none` wie dort.
    * @key p193/abs1/satz3 -/
def ernennung193 (antrag : Bool) (g : Gegenstand97) (uebergeben saeumig : Bool) (bedenkenPerson bedenkenAndere andersAngeordnet : Wertung)
    (p : Person80) (u : Unternehmen106) (e : Eignung106) : Option Ausgang :=
  match ernennungNach193 .p190 antrag g uebergeben saeumig bedenkenPerson bedenkenAndere andersAngeordnet p u e,
    ernennungNach193 .p191z1 antrag g uebergeben saeumig bedenkenPerson bedenkenAndere andersAngeordnet p u e with
  | some x, some y => some (beide5b x y)
  | _, _ => none

/-! ## Erträgnisse vor dem Zuschlag (§ 193 Abs 2) -/

/-- Ein Erträgnis der Zwangsverwaltung (Tatsachen): der Tag, an dem es gewonnen wurde (bei Früchten die Ernte), und der Tag, an dem es zu Geld gemacht wurde (`none`: noch nicht). -/
structure Ertrag193 where
  /-- Tag der Gewinnung. -/
  gewonnen : KalenderTag
  /-- Tag der Verwertung. -/
  verwertet : Option KalenderTag
  deriving DecidableEq, Repr

/-- **§ 193 Abs 2 erster Halbsatz (je Sicht):** Entfällt das Erträgnis ‚auf die Zeit vor dem Tag des Zuschlages‘? Gewonnen und verwertet vor dem Zuschlag: `ja`; gewonnen ab dem Zuschlag: `nein`. Vor dem Zuschlag gewonnen, aber erst ab ihm oder noch nicht verwertet: nach dem **Wortlaut** `offen` (‚entfallen‘ sagt nicht, ob Gewinnung oder Verwertung zählt), nach der **Rechtsprechung** `ja` (OGH RS0002230: auch die noch nicht zu Geld gemachten, vom Zwangsverwalter gewonnenen Früchte). Verwertet vor der Gewinnung: unmöglich, `none`.
    * @key p193/abs2 -/
def vorZuschlagNach193 (s : Sicht5b) (zuschlag : KalenderTag) (e : Ertrag193) : Option Wertung :=
  let vor := decide (e.gewonnen.val.toTag < zuschlag.val.toTag)
  match e.verwertet with
  | some v =>
    if v.val.toTag < e.gewonnen.val.toTag then none
    else if !vor then some .nein
    else if v.val.toTag < zuschlag.val.toTag then some .ja
    else some (if s = .rechtsprechung then .ja else .offen)
  | none =>
    if !vor then some .nein
    else some (if s = .rechtsprechung then .ja else .offen)

/-- **§ 193 Abs 2 (je Sicht):** Ist das Erträgnis nach den Vorschriften der §§ 122 bis 128 zu verteilen? Entfällt es auf die Zeit vor dem Zuschlag (`vorZuschlagNach193`): `besteht`, offen `offen`. ‚wenn das Versteigerungsverfahren vor seinem Abschluss eingestellt wird‘ (Tatsache), ‚ohne Rücksicht auf eine dazwischenliegende Verwaltung zu Gunsten des Erstehers‘: auch ein späteres Erträgnis `besteht`. Sonst sagt Abs 2 nichts (es gilt die Verwaltung zugunsten des Erstehers, § 191 Z 4). `none` wie dort.
    * @key p193/abs2 -/
def verteilungNach193 (s : Sicht5b) (zuschlag : KalenderTag) (eingestellt : Bool) (e : Ertrag193) : Option Ausgang :=
  (vorZuschlagNach193 s zuschlag e).map fun w =>
    if eingestellt then .besteht else folgeWenn w

/-- **§ 193 Abs 2 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`; `none` wie dort.
    * @key p193/abs2 -/
def verteilung193 (zuschlag : KalenderTag) (eingestellt : Bool) (e : Ertrag193) : Option Ausgang :=
  match verteilungNach193 .wortlaut zuschlag eingestellt e, verteilungNach193 .rechtsprechung zuschlag eingestellt e with
  | some x, some y => some (beide5b x y)
  | _, _ => none

/-- **§ 193 Abs 2 mit § 122 (Verweis auf §§ 122 bis 128):** Darf die Verteilung des Erträgnisses zu diesem Zeitpunkt stattfinden? Ist es nach § 193 Abs 2 zu verteilen (`verteilung193` `besteht`), wie § 122 (`Verteilung122.zeitpunkt122` mit Antrag und Wertungen wie dort); ist das offen, `offen`; sonst sagt Abs 2 nichts. `none` wie `verteilung193`.
    * @key p193/abs2 -/
def zeitpunkt193 (zuschlag : KalenderTag) (eingestellt : Bool) (e : Ertrag193) (z : Zeitpunkt122) (antrag : Bool)
    (hinreichend feststehend unzweckmaessig leidenNicht : Wertung) : Option Ausgang :=
  (verteilung193 zuschlag eingestellt e).map fun a =>
    match a with
    | .besteht => Verteilung122.zeitpunkt122 z antrag hinreichend feststehend unzweckmaessig leidenNicht
    | .offen => .offen
    | _ => .nichtGeregelt

/-! ## Protokoll über den Versteigerungstermin (§ 194) -/

/-- Eine Angabe im Protokoll über den Versteigerungstermin (§ 194 Abs 1 Z 1 bis 6). -/
inductive Angabe194 where
  /-- Z 1: die Namen des Richters, des Schriftführers und der anwesenden zu verständigenden Personen. -/
  | namen
  /-- Z 2: die Zeit des Beginns, der Aufforderung zur Abgabe von Anboten und des Schlusses. -/
  | zeiten
  /-- Z 3: die Bieter mit Geburtsdatum, Adresse und Staatsangehörigkeit, beim Ersteher die geleistete Sicherheit. -/
  | bieter
  /-- Z 4: alle vorgekommenen, zugelassenen oder zurückgewiesenen Anbote. -/
  | anbote
  /-- Z 5: die im Termin verkündete Entscheidung über den Zuschlag. -/
  | zuschlag
  /-- Z 6: bei Widersprüchen gegen die Erteilung des Zuschlags die Widersprechenden, Gründe, Beweise und das Sachverhältnis. -/
  | widerspruch
  /-- Eine andere Angabe. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 194 Abs 1 Satz 1 und Z 1 bis 6:** Hat das Protokoll die Angabe zu enthalten? Z 1 bis 5: `besteht`; Z 6 ‚bei Erhebung von Widersprüchen gegen die Erteilung des Zuschlages‘ (Tatsache): `besteht`, sonst nicht genannt. ‚insbesondere‘: zu anderen Angaben sagt Abs 1 nichts (kein Umkehrschluss).
    * @key p194/abs1/satz1
    * @key p194/abs1/z1
    * @key p194/abs1/z2
    * @key p194/abs1/z4
    * @key p194/abs1/z5
    * @key p194/abs1/z6/satz1 -/
def angabe194 (widerspruch : Bool) : Angabe194 → Ausgang
  | .widerspruch => if widerspruch then .besteht else .nichtGeregelt
  | .andere => .nichtGeregelt
  | _ => .besteht

/-- **§ 194 Abs 1:** Welche gebotenen Angaben fehlen im Protokoll? Die Angaben mit Pflicht (`angabe194`), die nicht unter den gemachten sind, in der Reihenfolge der Ziffern.
    * @key p194/abs1/satz1 -/
def fehlend194 (widerspruch : Bool) (gemacht : List Angabe194) : List Angabe194 :=
  [Angabe194.namen, .zeiten, .bieter, .anbote, .zuschlag, .widerspruch].filter
    (fun a => angabe194 widerspruch a = .besteht && !gemacht.contains a)

/-- Eine Angabe zu einem Bieter (§ 194 Abs 1 Z 3). -/
inductive Bieterangabe194 where
  /-- Der Name. -/
  | name
  /-- Das Geburtsdatum. -/
  | geburtsdatum
  /-- Die Adresse. -/
  | adresse
  /-- Die Staatsangehörigkeit. -/
  | staatsangehoerigkeit
  /-- Die geleistete Sicherheit. -/
  | sicherheit
  deriving DecidableEq, Repr

/-- **§ 194 Abs 1 Z 3:** Ist die Angabe zum Bieter ins Protokoll aufzunehmen? Name, Geburtsdatum, Adresse und Staatsangehörigkeit jedes Bieters: `besteht`; die geleistete Sicherheit ‚beim Ersteher zusätzlich‘ (Tatsache: der Bieter ist Ersteher): `besteht`, bei anderen Bietern sagt Z 3 nichts (anders die Fassung bis 30. 9. 2000, `NOR12021117`: ‚die von jedem derselben geleistete Sicherheit‘).
    * @key p194/abs1/z3 -/
def bieterangabe194 (ersteher : Bool) : Bieterangabe194 → Ausgang
  | .sicherheit => if ersteher then .besteht else .nichtGeregelt
  | _ => .besteht

/-- Wer beim Versteigerungstermin mitgewirkt hat (§ 194 Abs 2). -/
inductive Person194 where
  /-- Ein Bieter. -/
  | bieter
  /-- Wer gegen den Zuschlag Widerspruch erhoben hat. -/
  | widersprechender
  /-- Jemand anderer. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 194 Abs 2 Satz 1:** Hat die Person das Protokoll zu unterschreiben? Wer als Bieter mitgewirkt oder gegen den Zuschlag Widerspruch erhoben hat: `besteht`; andere nennt Satz 1 nicht.
    * @key p194/abs2/satz1 -/
def unterschrift194 : Person194 → Ausgang
  | .sonstiger => .nichtGeregelt
  | _ => .besteht

/-- **§ 194 Abs 2 Satz 2:** Ist die Verweigerung der Unterschrift unter Angabe des geltend gemachten Grundes in einem Anhang zum Protokoll zu beurkunden? Hat eine zur Unterschrift verpflichtete Person (`unterschrift194`) sie verweigert (Tatsache): `besteht`; sonst sagt Satz 2 nichts.
    * @key p194/abs2/satz2 -/
def verweigerung194 (p : Person194) (verweigert : Bool) : Ausgang :=
  if verweigert && unterschrift194 p = .besteht then .besteht else .nichtGeregelt

/-! ## Sätze -/

/-- **§ 193 Abs 1 Satz 1, Beispiele:** Zwangsverwaltung eingeleitet am 1. 9. 2026, Versteigerungstermin und Zuschlag am 1. 12. 2026: ab dem 1. 12. Verwaltung zugunsten des Erstehers (schon am Tag der Verkündung, OGH RS0112554), am 30. 11. nicht geregelt. Eingeleitet erst am Tag des Termins: nicht geregelt. Ohne Zuschlag: nicht geregelt. Zuschlag vor dem Termin: `none`. -/
theorem uebergang193_beispiele :
    uebergang193 (kt 2026 9 1) (kt 2026 12 1) (some (kt 2026 12 1)) (kt 2026 12 1) = some .besteht ∧
    uebergang193 (kt 2026 9 1) (kt 2026 12 1) (some (kt 2026 12 1)) (kt 2026 11 30) = some .nichtGeregelt ∧
    uebergang193 (kt 2026 12 1) (kt 2026 12 1) (some (kt 2026 12 1)) (kt 2026 12 5) = some .nichtGeregelt ∧
    uebergang193 (kt 2026 11 30) (kt 2026 12 1) (some (kt 2026 12 1)) (kt 2026 12 5) = some .besteht ∧
    uebergang193 (kt 2026 9 1) (kt 2026 12 1) none (kt 2026 12 5) = some .nichtGeregelt ∧
    uebergang193 (kt 2026 9 1) (kt 2026 12 1) (some (kt 2026 11 30)) (kt 2026 12 5) = none := by
  decide +kernel

/-- **§ 193 Abs 1 Satz 1 mit § 191 Z 4 (Beispiel):** Zuschlag am 1. 12. 2026: Verwaltungskosten, fällig am 10. 12., sind aus den Erträgnissen der übergegangenen Verwaltung zu berichtigen; fällig am 30. 11., vor dem Zuschlag, nicht (sie gehören zur Zwangsverwaltung und zur Verteilung nach §§ 122 ff). -/
theorem berichtigung193_beispiel :
    berichtigung193 (kt 2026 12 1) none (Verwaltung188.posten191 .kosten (kt 2026 12 10)) = some .besteht ∧
    berichtigung193 (kt 2026 12 1) none (Verwaltung188.posten191 .kosten (kt 2026 11 30)) = some .ausgeschlossen := by
  decide +kernel

/-- **§ 193 Abs 1 Satz 2, Beispiele:** Bei übergehender Zwangsverwaltung und erteiltem Zuschlag ist der Verwalter zu verständigen; sonst sagt Satz 2 nichts. -/
theorem verstaendigung193_beispiele :
    verstaendigung193 true true = .besteht ∧ verstaendigung193 true false = .nichtGeregelt ∧
    verstaendigung193 false true = .nichtGeregelt := by decide

/-- **§ 193 Abs 1 Satz 3 und § 192 Satz 4 (für alle Eingaben):** Nach `Lesart193.p191z1` gelten für den Ersteher dieselben Voraussetzungen wie für den neuen Ersteher nach § 192 Satz 4, der ausdrücklich auf § 191 Z 1 verweist (`Verwaltung188.neuerErsteher192`). -/
theorem ernennung193_wie_192 (antrag : Bool) (g : Gegenstand97) (ue sa : Bool) (b1 b2 a : Wertung) (p : Person80) (u : Unternehmen106)
    (e : Eignung106) :
    ernennungNach193 .p191z1 antrag g ue sa b1 b2 a p u e = some (Verwaltung188.neuerErsteher192 antrag b1 b2 a p u e) := by
  cases antrag <;> simp [ernennungNach193, Verwaltung188.neuerErsteher192]

/-- Eine Eignung im Beispiel: Fachkenntnisse ja, sonst keine Bedenken (wie in `Verwaltung188.ernennung191_beispiele`). -/
def eignungBsp193 : Eignung106 := Zwangsverwalter106.eignung106 .ja .nein .nein .nein

/-- **§ 193 Abs 1 Satz 3, Lesarten:** Antrag des nicht säumigen Erstehers ohne Bedenken vor der Übergabe: nach beiden Lesarten ernennbar. Ist er säumig, nach § 190 offen (Wortlaut nicht geregelt, Rechtsprechung ausgeschlossen), nach § 191 Z 1 ernennbar: `offen`. Bedenken gegen seine Person: nach § 190 ernennbar, nach § 191 Z 1 nicht geregelt: `offen`. Liegenschaft schon übergeben: nach § 190 `ausgeschlossen`. Ohne Antrag: nicht geregelt. -/
theorem ernennung193_lesarten :
    ernennung193 true .liegenschaft false false .nein .nein .nein Zwangsverwalter106.person106 .keines eignungBsp193 = some .besteht ∧
    ernennungNach193 .p190 true .liegenschaft false true .nein .nein .nein Zwangsverwalter106.person106 .keines eignungBsp193 = some .offen ∧
    ernennung193 true .liegenschaft false true .nein .nein .nein Zwangsverwalter106.person106 .keines eignungBsp193 = some .offen ∧
    ernennung193 true .liegenschaft false false .ja .nein .nein Zwangsverwalter106.person106 .keines eignungBsp193 = some .offen ∧
    ernennungNach193 .p190 true .liegenschaft true false .nein .nein .nein Zwangsverwalter106.person106 .keines eignungBsp193 = some .ausgeschlossen ∧
    ernennung193 false .liegenschaft false false .nein .nein .nein Zwangsverwalter106.person106 .keines eignungBsp193 = some .nichtGeregelt := by
  decide

/-- **§ 193 Abs 2, Sichten:** Zuschlag am 1. 12. 2026. Früchte am 20. 11. geerntet und am 25. 11. verkauft: nach §§ 122 ff zu verteilen; am 20. 11. geerntet, aber erst am 1. 12. (dem Tag des Zuschlags), am 5. 12. oder noch nicht verkauft: nach dem Wortlaut offen, nach der Rechtsprechung zu verteilen (zusammen `offen`); am 2. 12. geerntet: Abs 2 sagt nichts, außer das Verfahren wird vor seinem Abschluss eingestellt. Verkauf vor der Ernte: `none`. -/
theorem verteilung193_sichten :
    verteilung193 (kt 2026 12 1) false ⟨kt 2026 11 20, some (kt 2026 11 25)⟩ = some .besteht ∧
    verteilungNach193 .wortlaut (kt 2026 12 1) false ⟨kt 2026 11 20, some (kt 2026 12 5)⟩ = some .offen ∧
    verteilungNach193 .rechtsprechung (kt 2026 12 1) false ⟨kt 2026 11 20, some (kt 2026 12 5)⟩ = some .besteht ∧
    verteilung193 (kt 2026 12 1) false ⟨kt 2026 11 20, some (kt 2026 12 5)⟩ = some .offen ∧
    verteilungNach193 .wortlaut (kt 2026 12 1) false ⟨kt 2026 11 20, some (kt 2026 12 1)⟩ = some .offen ∧
    verteilungNach193 .rechtsprechung (kt 2026 12 1) false ⟨kt 2026 11 20, none⟩ = some .besteht ∧
    verteilung193 (kt 2026 12 1) false ⟨kt 2026 11 20, none⟩ = some .offen ∧
    verteilung193 (kt 2026 12 1) false ⟨kt 2026 12 2, none⟩ = some .nichtGeregelt ∧
    verteilung193 (kt 2026 12 1) false ⟨kt 2026 12 1, some (kt 2026 12 1)⟩ = some .nichtGeregelt ∧
    verteilung193 (kt 2026 12 1) false ⟨kt 2026 11 30, some (kt 2026 11 30)⟩ = some .besteht ∧
    verteilung193 (kt 2026 12 1) true ⟨kt 2026 12 2, none⟩ = some .besteht ∧
    verteilung193 (kt 2026 12 1) false ⟨kt 2026 11 20, some (kt 2026 11 19)⟩ = none := by
  decide +kernel

/-- **§ 193 Abs 2 (für alle Eingaben):** Ein Erträgnis, das ab dem Tag des Zuschlags gewonnen ist, ist nach Abs 2 genau dann nach §§ 122 ff zu verteilen, wenn das Verfahren vor seinem Abschluss eingestellt wird; die Rechtsprechung ändert daran nichts. -/
theorem verteilung193_nach_zuschlag (z : KalenderTag) (eing : Bool) (e : Ertrag193) (h : z.val.toTag ≤ e.gewonnen.val.toTag)
    (hv : ∀ v, e.verwertet = some v → e.gewonnen.val.toTag ≤ v.val.toTag) :
    verteilung193 z eing e = some (if eing then .besteht else .nichtGeregelt) := by
  have hn : ¬ e.gewonnen.val.toTag < z.val.toTag := Nat.not_lt.mpr h
  unfold verteilung193 verteilungNach193 vorZuschlagNach193
  cases hve : e.verwertet with
  | none => cases eing <;> simp [hn, folgeWenn, beide5b]
  | some v =>
    have := hv v hve
    have hv' : ¬ v.val.toTag < e.gewonnen.val.toTag := Nat.not_lt.mpr this
    cases eing <;> simp [hn, hv', folgeWenn, beide5b]

/-- **§ 193 Abs 2 mit § 122 (Beispiele):** Ist das Erträgnis nach §§ 122 ff zu verteilen, gilt der Zeitpunkt nach § 122: nach der Verwaltungsrechnung stets; ist die Zuordnung offen, `offen`; ein Erträgnis nach dem Zuschlag ohne Einstellung: Abs 2 sagt nichts. -/
theorem zeitpunkt193_beispiele :
    zeitpunkt193 (kt 2026 12 1) false ⟨kt 2026 11 20, some (kt 2026 11 25)⟩ .nachRechnung false .nein .nein .nein .nein = some .besteht ∧
    zeitpunkt193 (kt 2026 12 1) false ⟨kt 2026 11 20, none⟩ .nachRechnung false .nein .nein .nein .nein = some .offen ∧
    zeitpunkt193 (kt 2026 12 1) false ⟨kt 2026 12 2, none⟩ .nachRechnung false .nein .nein .nein .nein = some .nichtGeregelt ∧
    zeitpunkt193 (kt 2026 12 1) true ⟨kt 2026 12 2, none⟩ .zwischenrechnung false .ja .ja .nein .nein =
      some (Verteilung122.zeitpunkt122 .zwischenrechnung false .ja .ja .nein .nein) := by
  decide +kernel

/-- **§ 194 Abs 1, Beispiele:** Ohne Widerspruch fehlen in einem Protokoll mit Namen, Zeiten, Bietern und Anboten nur die Entscheidung über den Zuschlag; mit Widerspruch auch dessen Angaben. Andere Angaben: nicht geregelt. -/
theorem fehlend194_beispiele :
    fehlend194 false [.namen, .zeiten, .bieter, .anbote] = [.zuschlag] ∧
    fehlend194 true [.namen, .zeiten, .bieter, .anbote] = [.zuschlag, .widerspruch] ∧
    fehlend194 true [.namen, .zeiten, .bieter, .anbote, .zuschlag, .widerspruch] = [] ∧
    fehlend194 false [] = [.namen, .zeiten, .bieter, .anbote, .zuschlag] ∧
    angabe194 false .widerspruch = .nichtGeregelt ∧ angabe194 true .andere = .nichtGeregelt := by decide

/-- **§ 194 Abs 1 Z 3 und Abs 2, Beispiele:** Sicherheit nur beim Ersteher; Bieter und Widersprechende unterschreiben; eine verweigerte Unterschrift eines Bieters ist im Anhang zu beurkunden, die eines anderen nennt Satz 2 nicht. -/
theorem unterschrift194_beispiele :
    bieterangabe194 true .sicherheit = .besteht ∧ bieterangabe194 false .sicherheit = .nichtGeregelt ∧
    bieterangabe194 false .staatsangehoerigkeit = .besteht ∧
    unterschrift194 .bieter = .besteht ∧ unterschrift194 .widersprechender = .besteht ∧
    unterschrift194 .sonstiger = .nichtGeregelt ∧
    verweigerung194 .bieter true = .besteht ∧ verweigerung194 .bieter false = .nichtGeregelt ∧
    verweigerung194 .sonstiger true = .nichtGeregelt := by decide


end AustrianLawLean.EO.Protokoll193
