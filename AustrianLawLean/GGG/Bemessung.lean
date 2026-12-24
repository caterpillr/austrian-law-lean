import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.JN.Streitwert

/-!
# Bemessungsgrundlage im Zivilprozess (Art. 1 §§ 14, 15, 15a, 16, 17 und 29 GGG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0, GGG (Gesetzesnummer `10002667`): Art. 1 § 14 (`NOR12033550`), Art. 1 § 15 (`NOR40263864`), Art. 1 § 15a (`NOR40263868`), Art. 1 § 16 (`NOR40279821`), Art. 1 § 17 (`NOR40124862`), Art. 1 § 29 (`NOR40097941`). Übergang: Art. VI Z 71, 83 und 85. § 16 bis 29. Juli 2026: `NOR40229315`.

Zitate:
* **Art. 1 § 14 GGG:**
  * Art 1 § 14: „Bemessungsgrundlage ist, soweit nicht im folgenden etwas anderes bestimmt wird, der Wert des Streitgegenstandes nach den Bestimmungen der §§ 54 bis 60 JN.“
* **Art. 1 § 15 GGG:**
  * Art 1 § 15 Abs 1 Satz 1: „Als Wert einer unbeweglichen Sache ist das Dreifache des Einheitswerts anzusehen.“
  * Art 1 § 15 Abs 1 Satz 2: „Wird vom Zahlungspflichtigen nachgewiesen, dass der Verkehrswert der Sache geringer ist als das Dreifache des Einheitswerts, so ist der Verkehrswert maßgebend; Gleiches gilt, wenn für die Sache kein Einheitswert festgestellt ist.“
  * Art 1 § 15 Abs 2: „Mehrere in einem zivilgerichtlichen Verfahren von einer einzelnen Partei oder von Streitgenossen geltend gemachte Ansprüche sind zusammenzurechnen; die Summe der geltend gemachten Ansprüche bildet, soweit nicht im folgenden etwas anderes bestimmt wird, eine einheitliche Bemessungsgrundlage für das ganze Verfahren.“
  * Art 1 § 15 Abs 3: „Wird nur ein Teil einer Kapitalsforderung begehrt, so ist nur der eingeklagte Teil der Gebührenermittlung zugrunde zu legen.“
  * Art 1 § 15 Abs 3a: „Ist ein Geldbetrag in anderer Weise als in einem Leistungsbegehren, etwa durch ein Feststellungs- oder Unterlassungsbegehren, Gegenstand einer Klage, so bildet - ungeachtet einer Bewertung durch den Kläger nach § 56 Abs. 2 der Jurisdiktionsnorm – dieser Geldbetrag die Bemessungsgrundlage.“
  * Art 1 § 15 Abs 4: „Bei einstweiligen Verfügungen außerhalb eines Zivilprozesses dient der Wert des zu sichernden Anspruchs als Bemessungsgrundlage.“
  * Art 1 § 15 Abs 5 Satz 1: „Für Klagen auf künftige Leistung von Ehegattenunterhalt (einschließlich des nachehelichen Unterhalts) ist das Einfache der Jahresleistung als Bemessungsgrundlage anzunehmen.“
  * Art 1 § 15 Abs 5 Satz 2: „Wird der Anspruch aber auf eine kürzere Zeit als ein Jahr geltend gemacht, so dient der Gesamtbetrag der beanspruchten Leistungen als Bemessungsgrundlage.“
  * Art 1 § 15 Abs 5 Satz 3: „Bei gemeinsamer Geltendmachung von künftigem und bereits fällig gewordenem Unterhalt sind der sich nach den vorstehenden Regelungen ergebende Betrag für den künftigen Unterhalt und der für die Vergangenheit geforderte Betrag zusammenzurechnen.“
  * Art 1 § 15 Abs 6 Satz 1: „Für Klagen auf Aufhebung eines Schiedsspruchs (§ 611 ZPO, Artikel XXIII und XXV EGZPO) ist der Wert des Gegenstandes des im Schiedsspruch entschiedenen Streites maßgebend.“
  * Art 1 § 15 Abs 6 Satz 2: „Für eine nur teilweise Anfechtung eines Schiedsspruchs durch Aufhebungsklage und für die Erhebung von Aufhebungsklagen durch beide Seiten ist § 18 Abs. 2 Z 3 entsprechend anzuwenden.“
  * Art 1 § 15 Abs 6 Satz 3: „Betrifft eine Aufhebungsklage nur die Entscheidung des Schiedsgerichts über seine Zuständigkeit (§ 611 Abs. 1 zweiter Satz ZPO), so hat abweichend von der Regel des ersten Satzes der Kläger den Wert des Streitgegenstandes in der Aufhebungsklage anzugeben; unterlässt er eine Bewertung, so gilt der Betrag von 5 000 Euro als Streitwert.“
  * Art 1 § 15 Abs 6 Satz 4: „Für eine Klage auf Feststellung des Bestehens eines Schiedsspruchs (§ 612 ZPO) ist der Wert des Gegenstandes des im Schiedsspruch entschiedenen Streites maßgebend, für eine Klage auf Feststellung des Nichtbestehens eines Schiedsspruchs (§ 612 ZPO) der Wert des Streitgegenstandes, über den nach den Klagsbehauptungen kein Schiedsspruch ergangen ist.“
* **Art. 1 § 15a GGG:**
  * Art 1 § 15a Abs 1 Satz 1: „In Verbandsklageverfahren auf Abhilfe gemäß §§ 623 ff. ZPO ist die Bewertung eines Zwischenfeststellungsantrags gemäß § 624 Abs. 2 ZPO durch die Qualifizierte Einrichtung gemäß § 7a Abs. 1 erster Satz RATG auch für die Zwecke der Gebührenbemessung maßgeblich.“
  * Art 1 § 15a Abs 1 Satz 2: „Unterlässt die Qualifizierte Einrichtung eine Bewertung, ist gemäß § 14 und § 15 Abs. 3a vorzugehen.“
  * Art 1 § 15a Abs 1 Satz 3: „Die Summe dieses Begehrens und der gleichzeitig geltend gemachten Begehren auf Abhilfe (§ 624 Abs. 1 ZPO) bildet eine einheitliche Bemessungsgrundlage für das gesamte Verbandsklageverfahren auf Abhilfe bis zur Entscheidung über den Zwischenfeststellungsantrag.“
  * Art 1 § 15a Abs 1 Satz 4: „Ein Beitritt gemäß § 628 ZPO bleibt für die Zwecke der Gebührenbemessung außer Betracht.“
  * Art 1 § 15a Abs 1 Satz 5: „Wenn über die mit Beitritt geltend gemachten Ansprüche ein gerichtlicher Vergleich geschlossen wird, der rechtswirksam wird, dann ist § 18 Abs. 2 Z 2 anzuwenden.“
  * Art 1 § 15a Abs 2: „Auf Antrag ist nach rechtskräftiger Entscheidung über den Zwischenfeststellungsantrag der Teil von den gemäß Abs. 1 entrichteten Gerichtsgebühren gemäß der Tarifpost 1 zurückzuzahlen, der auf Ansprüche entfällt, über die noch kein Endurteil ergangen ist.“
* **Art. 1 § 16 GGG:**
  * Art 1 § 16 Abs 1 Satz 1: „Die Bemessungsgrundlage beträgt:“
  * Art 1 § 16 Abs 1 Z 1 Satz 1: „750 Euro bei“
  * Art 1 § 16 Abs 1 Z 1 lit a: „Streitigkeiten über die Dienstbarkeit der Wohnung und über das Ausgedinge sowie bei arbeitsrechtlichen Streitigkeiten, soweit in diesen Fällen nicht ein Geldbetrag – sei es in einem Leistungs- oder in einem sonstigen Begehren, etwa einem Feststellungs- oder Unterlassungsbegehren – Gegenstand der Klage ist;“
  * Art 1 § 16 Abs 1 Z 1 lit b: „gerichtlichen Kündigungen von Bestandverträgen und Aufträgen zur Übergabe oder Übernahme von Bestandgegenständen;“
  * Art 1 § 16 Abs 1 Z 1 lit c: „Bestandstreitigkeiten, soweit nicht ein Geldbetrag - sei es in einem Leistungs- oder in einem sonstigen Begehren, etwa einem Feststellungs- oder Unterlassungsbegehren - Gegenstand der Klage ist, sowie Streitigkeiten über Räumungs- und Besitzstörungsklagen;“
  * Art 1 § 16 Abs 1 Z 1 lit d: „Streitigkeiten über Oppositions- (§ 35 EO), Impugnations- (§ 36 EO) und Exszindierungsklagen (§ 37 EO);“
  * Art 1 § 16 Abs 1 Z 1 lit e: „Mandatsverfahren nach § 549 ZPO;“
  * Art 1 § 16 Abs 1 Z 2: „2 500 Euro bei Streitigkeiten, die bloß die Rangordnung von Forderungen im Exekutionsverfahren und im Konkurs betreffen.“
  * Art 1 § 16 Abs 2 Satz 1: „Bei den in § 49 Abs. 2 Z 2a bis 2d JN angeführten Streitigkeiten bestimmt sich die Höhe der Pauschalgebühren“
  * Art 1 § 16 Abs 2 Z 1: „bei zivilgerichtlichen Verfahren erster Instanz nach der Anmerkung 9 zu Tarifpost 1,“
  * Art 1 § 16 Abs 2 Z 2: „bei zivilgerichtlichen Rechtsmittelverfahren zweiter Instanz nach der Anmerkung 6 zu Tarifpost 2,“
  * Art 1 § 16 Abs 2 Z 3: „bei zivilgerichtlichen Rechtsmittelverfahren dritter Instanz nach der Anmerkung 6 zu Tarifpost 3.“
* **Art. 1 § 17 GGG:**
  * Art 1 § 17 Satz 1: „Läßt sich die Bemessungsgrundlage nicht nach den Bestimmungen der §§ 14 bis 16 ermitteln, so ist folgender Wert zugrunde zu legen:“
  * Art 1 § 17 lit a: „bei bezirksgerichtlichen und arbeitsrechtlichen Streitigkeiten ein Betrag von 1 500 Euro;“
  * Art 1 § 17 lit b: „bei den zur Zuständigkeit der Gerichtshöfe gehörigen Streitigkeiten ein Betrag von 6 500 Euro.“
* **Art. 1 § 29 GGG:**
  * Art 1 § 29: „Die Gebühr für die Ermittlung der Entschädigung in Enteignungs- und enteignungsähnlichen Fällen sowie für die Ermittlung des Kostenersatzes nach § 31 Abs. 3 und 4 oder § 138 Abs. 3 und 4 WRG 1959 ist vom ermittelten Entschädigungs- bzw. Ersatzbetrag ohne Abzug der mit der Ermittlung der Entschädigung bzw. des Ersatzes verbundenen Kosten zu bemessen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 im RIS (VwGH, Rechtssätze mit „GGG §“ und Paragraphennummer, höchstens 50 Treffer angezeigt; Justiz ebenso; VfGH nur gezählt, BVwG nicht abgefragt). Treffer: § 14 186, § 15 76, § 16 53, § 17 7 (VwGH); § 14 1, § 15 3, § 16 3, § 17 1 (Justiz).
* **VwGH Ra 2024/16/0023** (ECLI:AT:VWGH:2025:RA2024160023.L01): §§ 15 und 16 gehen den §§ 54 bis 60 JN vor; § 15 Abs 3a gilt auch für Gestaltungs- und Duldungsbegehren, wenn ein Geldbetrag mit eigener Bedeutung Gegenstand ist (L02, L03).
* **VwGH Ra 2017/16/0076** (ECLI:AT:VWGH:2018:RA2017160076.L02): formelle und materielle Streitgenossenschaft werden bei § 15 Abs 2 gleich behandelt.
* **VwGH 2001/16/0614 vom 24. 1. 2002** (Volltext): § 17 lit b ist nicht anzuwenden, wo sich der Streitwert nach § 14 GGG iVm §§ 56 Abs 2 und 59 JN ermitteln ließ; dort hatte der Kläger den Wert selbst angegeben.
* **VwGH 97/16/0360 vom 21. 12. 2000** (ECLI:AT:VWGH:2000:1997160360.X00, Volltext): »Wenn sich gemäß § 14 GGG in Verbindung mit den § 54 bis 60 JN die Bemessungsgrundlage ermitteln lässt, bleibt für die Anwendung des § 17 GGG kein Raum«.
* **VwGH 86/16/0186 vom 11. 2. 1988** (ECLI:AT:VWGH:1988:1986160186.X09, nur Rechtssätze im RIS): Bei einem Vergleich mit Leistungspflicht an einen Dritten ist »mangels Bewertung durch die Parteien der Zweifelsstreitwert des § 17 GGG heranzuziehen.«

## Spannungen

### § 17 nennt einen Auffangwert, ohne Bewertung des Klägers liefert vorher § 56 Abs 2 JN den Zweifelswert
**Art:** Höchstgericht

**Wortlaut:** § 17 GGG „Läßt sich die Bemessungsgrundlage nicht nach den Bestimmungen der §§ 14 bis 16 ermitteln, so ist folgender Wert zugrunde zu legen:“ (NOR40124862)

**Rechtsprechung:** VwGH 97/16/0360, 21. 12. 2000: »Wenn sich gemäß § 14 GGG in Verbindung mit den § 54 bis 60 JN die Bemessungsgrundlage ermitteln lässt, bleibt für die Anwendung des § 17 GGG kein Raum«. Ob § 17 dann gilt, wenn der Kläger die Bewertung unterlassen hat, obwohl er dazu in der Lage war, hat der VwGH dort offengelassen. VwGH 86/16/0186, 11. 2. 1988, zu einem Vergleich ohne Bewertung: »mangels Bewertung durch die Parteien der Zweifelsstreitwert des § 17 GGG heranzuziehen«.

**Modell:** Bei der unbewerteten vermögensrechtlichen Klage ergibt der letzte Satz des § 56 Abs 2 JN eine Grundlage (5 000 Euro), § 17 greift dann nach dem Wortlaut nicht (`ggg14_reihenfolge`); beim Vergleich ohne Bewertung, für den § 56 Abs 2 JN nicht gilt, greift § 17 (`ggg14_vergleich`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 15 Abs 2 rechnet alle Ansprüche einer Partei oder der Streitgenossen zusammen, § 55 JN für die Zuständigkeit nur bei Zusammenhang; § 15 Abs 3 nimmt bei Teilforderungen den eingeklagten Teil, § 55 Abs 3 JN das Ganze (`ggg15_teil_gegen_jn`).

## Befunde

* **Haus und Grund zählen mit dem Dreifachen des Einheitswerts, außer man weist einen niedrigeren Verkehrswert nach** (`ggg15_liegenschaft`).
* **Wer bei einer Klage auf eine Sache keinen Wert angibt, zahlt nach 5 000 Euro**, nicht nach dem Auffangwert von 1 500 oder 6 500 Euro (`ggg14_reihenfolge`). So nach dem Wortlaut; der VwGH hat die Frage offengelassen (siehe Spannungen).

**Annahmen:** Einheitswert, Verkehrswert, Bewertung, Geldbetrag, ob der Gegenstand ein Vergleich ist und die Einordnung in den Katalog des § 16 sind Eingaben. Beträge in Cent.

## Nicht modelliert

* § 15a Abs 1 Satz 5 (Verweis auf § 18 Abs 2 Z 2); § 16 Abs 2 in der Fassung vor dem 30. Juli 2026 (`NOR40229315`, nur Z 2a und 2b des § 49 Abs 2 JN).
* § 14 bei Geldforderungen: dafür gelten die §§ 54 bis 60 JN (Modul `JN.Streitwert`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 14–17 und 29 GGG, VwGH Ra 2024/16/0023 | `ggg15_teil_gegen_jn`, `ggg14_reihenfolge`

namespace AustrianLawLean.GGG.Bemessung

open AustrianLawLean.Grundlagen (Datum)

/-- Die §§ 15a und 15 Abs 6 sind idF BGBl. I Nr. 85/2024 gelesen (seit dem 18. Juli 2024; keine Übergangsregel dazu). -/
def vrunAb : Datum := ⟨2024, 7, 18⟩
def lesestand15 : Datum := ⟨2024, 7, 18⟩
/-- § 16 Abs 1 idF BGBl. I Nr. 148/2020. -/
def lesestand16 : Datum := ⟨2021, 1, 1⟩
/-- § 16 Abs 2 in der Fassung mit § 49 Abs 2 Z 2a bis 2d JN gilt seit dem 30. Juli 2026. Die frühere Fassung (`NOR40229315`) erfasste schon die
    Z 2a und 2b; sie ist hier nicht modelliert (`none`). -/
def abs2Ab : Datum := ⟨2026, 7, 30⟩
def lesestand17 : Datum := ⟨2011, 1, 1⟩
def lesestand29 : Datum := ⟨2009, 1, 1⟩

/-! ## § 15 Abs 1: Unbewegliche Sachen -/

/-- § 15 Abs 1: Das Dreifache des Einheitswerts; ist der nachgewiesene Verkehrswert geringer, dieser; ohne Einheitswert der
    Verkehrswert. `none`: weder Einheitswert noch Verkehrswert, oder vor der gelesenen Fassung.
    @key 10002667/art1p15/abs1/satz1
    @key 10002667/art1p15/abs1/satz2 -/
def wertUnbeweglich (einheitswert verkehrswertNachgewiesen : Option Nat) (tag : Datum) : Option Nat :=
  if Datum.lt tag lesestand15 then none
  else match einheitswert, verkehrswertNachgewiesen with
    | some e, some v => some (min (3 * e) v)
    | some e, none => some (3 * e)
    | none, v => v

/-! ## § 15 Abs 2, 3, 3a, 4, 5 -/

/-- § 15 Abs 2: Mehrere Ansprüche einer Partei oder von Streitgenossen im selben Verfahren sind zusammenzurechnen; formelle und
    materielle Streitgenossenschaft gleich (VwGH Ra 2017/16/0076). Die Sonderregel geht § 55 JN vor.
    @key 10002667/art1p15/abs2 -/
def summe (ansprueche : List Nat) (tag : Datum) : Option Nat :=
  if Datum.lt tag lesestand15 then none else some ansprueche.sum

/-- § 15 Abs 3: Wird nur ein Teil einer Kapitalsforderung begehrt, zählt nur der eingeklagte Teil. `none`, wenn mehr begehrt ist
    als die Forderung.
    @key 10002667/art1p15/abs3 -/
def teilforderung (eingeklagt forderung : Nat) (tag : Datum) : Option Nat :=
  if Datum.lt tag lesestand15 then none else if eingeklagt ≤ forderung then some eingeklagt else none

/-- § 15 Abs 3a: Ist ein Geldbetrag in anderer Weise als im Leistungsbegehren Gegenstand der Klage, bildet er die
    Bemessungsgrundlage, ungeachtet einer Bewertung; die Aufzählung Feststellungs- und Unterlassungsbegehren ist Beispiel (VwGH
    Ra 2024/16/0023). `none`: Leistungsbegehren (dort gilt Abs 3a nicht) oder kein Geldbetrag Gegenstand.
    @key 10002667/art1p15/abs3a -/
def geldbetragBegehrt (geldbetrag : Option Nat) (andersAlsLeistungsbegehren : Bool) (_bewertungDesKlaegers : Option Nat)
    (tag : Datum) : Option Nat :=
  if Datum.lt tag lesestand15 then none else if andersAlsLeistungsbegehren then geldbetrag else none

/-- § 15 Abs 4: Bei einstweiligen Verfügungen außerhalb eines Zivilprozesses zählt der Wert des zu sichernden Anspruchs.
    @key 10002667/art1p15/abs4 -/
def verfuegungAusserhalbProzess (ausserhalbEinesZivilprozesses : Bool) (wertDesGesichertenAnspruchs : Nat) (tag : Datum) :
    Option Nat :=
  if Datum.lt tag lesestand15 then none
  else if ausserhalbEinesZivilprozesses then some wertDesGesichertenAnspruchs else none

/-- § 15 Abs 5: Klage auf künftigen Ehegattenunterhalt: die einfache Jahresleistung; für kürzere Zeit als ein Jahr der
    Gesamtbetrag; bereits fällige Beträge kommen dazu. Kindesunterhalt im Außerstreitverfahren fällt nicht darunter.
    `kuerzereZeit`: Gesamtbetrag der beanspruchten Leistungen, wenn weniger als ein Jahr.
    @key 10002667/art1p15/abs5/satz1
    @key 10002667/art1p15/abs5/satz2
    @key 10002667/art1p15/abs5/satz3 -/
def ehegattenunterhalt (jahresleistung : Nat) (kuerzereZeit : Option Nat) (rueckstand : Nat) (tag : Datum) : Option Nat :=
  if Datum.lt tag lesestand15 then none
  else some ((match kuerzereZeit with | some g => g | none => jahresleistung) + rueckstand)

/-! ## § 15 Abs 6: Schiedsspruch -/

inductive Schiedsklage where
  | aufhebungGanz
  /-- Teilanfechtung (auch je Seite bei Klagen beider Seiten): der angefochtene Teil ist nur ein Geldanspruch (`geldanspruch`),
      sonst die Bewertung der anfechtenden Seite. -/
  | aufhebungTeil (geldanspruch : Option Nat) (bewertung : Option Nat)
  | nurZustaendigkeit (bewertung : Option Nat)
  | feststellungBestehen
  | feststellungNichtbestehen
  deriving DecidableEq, Repr

/-- § 15 Abs 6: Wert des Gegenstands des entschiedenen Streits (Aufhebung, Feststellung des Bestehens), bei der Klage nur über die
    Zuständigkeit die Bewertung oder 5 000 Euro, bei der Feststellung des Nichtbestehens der Wert des Gegenstands, über den
    nach den Klagsbehauptungen nicht entschieden ist. Bei Teilanfechtung und Klagen beider Seiten gilt § 18 Abs 2 Z 3
    entsprechend: „nur der Wert dieses Teiles“, je Seite gesondert (ein Aufruf je Seite); ist der Teil nicht nur ein Geldanspruch,
    zählt die Bewertung, ohne Bewertung „der ganze Wert des ursprünglichen Streitgegenstandes“.
    @key 10002667/art1p15/abs6/satz1
    @key 10002667/art1p15/abs6/satz2
    @key 10002667/art1p15/abs6/satz3
    @key 10002667/art1p15/abs6/satz4 -/
def schiedsspruch (k : Schiedsklage) (wertEntschiedenerStreit wertNichtEntschiedenerStreit : Nat) (tag : Datum) : Option Nat :=
  if Datum.lt tag vrunAb then none
  else match k with
    | .aufhebungGanz => some wertEntschiedenerStreit
    | .aufhebungTeil geld b => some (match geld with | some g => g | none => b.getD wertEntschiedenerStreit)
    | .nurZustaendigkeit b => some (b.getD 500000)
    | .feststellungBestehen => some wertEntschiedenerStreit
    | .feststellungNichtbestehen => some wertNichtEntschiedenerStreit

/-! ## § 15a: Verbandsklage auf Abhilfe -/

/-- § 15a Abs 1 Satz 1 bis 4: Bewertung des Zwischenfeststellungsantrags durch die Einrichtung (§ 7a Abs 1 RATG) maßgeblich,
    sonst nach § 14 und § 15 Abs 3a (`ersatzwert`); Summe mit den Abhilfebegehren; ein Beitritt bleibt außer Betracht.
    @key 10002667/art1p15a/abs1/satz1
    @key 10002667/art1p15a/abs1/satz2
    @key 10002667/art1p15a/abs1/satz3
    @key 10002667/art1p15a/abs1/satz4
    @nicht-modelliert 10002667/art1p15a/abs1/satz5: Verweis auf § 18 Abs 2 Z 2 (Modul `Pauschalgebuehr`: Erweiterung) -/
def verbandsklage (bewertungZFA : Option Nat) (ersatzwert : Option Nat) (abhilfebegehren : Nat) (_beigetreteneAnsprueche : Nat)
    (tag : Datum) : Option Nat :=
  if Datum.lt tag vrunAb then none
  else match bewertungZFA.orElse (fun _ => ersatzwert) with
    | some z => some (z + abhilfebegehren)
    | none => none

/-- § 15a Abs 2: Auf Antrag ist nach rechtskräftiger Entscheidung über den Zwischenfeststellungsantrag der Teil der Gebühren
    zurückzuzahlen, der auf Ansprüche ohne Endurteil entfällt (Teilbetrag als Eingabe). `none`: kein Antrag oder noch nicht
    rechtskräftig.
    @key 10002667/art1p15a/abs2 -/
def rueckzahlungZFA (antrag rechtskraeftig : Bool) (anteilOhneEndurteil : Nat) (tag : Datum) : Option Nat :=
  if Datum.lt tag vrunAb then none
  else if antrag && rechtskraeftig then some anteilOhneEndurteil else none

/-! ## § 16: Feste Werte -/

inductive Katalog16 where
  /-- lit a: Dienstbarkeit der Wohnung, Ausgedinge, arbeitsrechtliche Streitigkeiten. -/
  | wohnungDienstbarkeitAusgedingeArbeitsrecht
  /-- lit b: gerichtliche Kündigungen von Bestandverträgen, Übergabe- und Übernahmeaufträge. -/
  | kuendigungUebergabeauftrag
  /-- lit c: Bestandstreitigkeiten. -/
  | bestandstreit
  /-- lit c: Räumungs- und Besitzstörungsklagen. -/
  | raeumungOderBesitzstoerung
  /-- lit d: Oppositions-, Impugnations- und Exszindierungsklagen. -/
  | oppositionImpugnationExszindierung
  /-- lit e: Mandatsverfahren nach § 549 ZPO. -/
  | mandat549
  /-- Z 2: nur die Rangordnung im Exekutionsverfahren und Konkurs. -/
  | rangordnung
  deriving DecidableEq, Repr

/-- § 16 Abs 1: 750 oder 2 500 Euro (in Cent). In lit a und c geht ein begehrter Geldbetrag vor („soweit … nicht ein
    Geldbetrag“): dann `none`, der Geldbetrag zählt nach §§ 14, 15.
    @key 10002667/art1p16/abs1/satz1
    @key 10002667/art1p16/abs1/z1/satz1
    @key 10002667/art1p16/abs1/z1/lita
    @key 10002667/art1p16/abs1/z1/litb
    @key 10002667/art1p16/abs1/z1/litc
    @key 10002667/art1p16/abs1/z1/litd
    @key 10002667/art1p16/abs1/z1/lite
    @key 10002667/art1p16/abs1/z2 -/
def fest16 (k : Katalog16) (geldbetragBegehrt : Bool) (tag : Datum) : Option Nat :=
  if Datum.lt tag lesestand16 then none
  else match k with
    | .wohnungDienstbarkeitAusgedingeArbeitsrecht | .bestandstreit => if geldbetragBegehrt then none else some 75000
    | .kuendigungUebergabeauftrag | .raeumungOderBesitzstoerung | .oppositionImpugnationExszindierung | .mandat549 => some 75000
    | .rangordnung => some 250000

/-- Instanz und Anmerkung bei den Ehe- und Partnerschaftssachen. -/
inductive Anmerkung where
  | anm9zuTP1
  | anm6zuTP2
  | anm6zuTP3
  deriving DecidableEq, Repr

/-- § 16 Abs 2: Bei den Streitigkeiten nach § 49 Abs 2 Z 2a bis 2d JN richtet sich die Höhe der Pauschalgebühr nach der
    Anmerkung zur Instanz. `none`: vor dem 30. Juli 2026 (2c und 2d) oder Instanz außerhalb 1 bis 3.
    @key 10002667/art1p16/abs2/satz1
    @key 10002667/art1p16/abs2/z1
    @key 10002667/art1p16/abs2/z2
    @key 10002667/art1p16/abs2/z3 -/
def ehesacheAnmerkung (instanz : Nat) (tag : Datum) : Option Anmerkung :=
  if Datum.lt tag abs2Ab then none
  else match instanz with
    | 1 => some .anm9zuTP1
    | 2 => some .anm6zuTP2
    | 3 => some .anm6zuTP3
    | _ => none

/-! ## § 17 und § 29 -/

/-- § 17: Auffangwert, wenn sich die Bemessungsgrundlage nicht nach §§ 14 bis 16 ermitteln lässt: bezirksgerichtliche und
    arbeitsrechtliche Streitigkeiten 1 500, Gerichtshof 6 500 Euro.
    @key 10002667/art1p17/t1/satz1
    @key 10002667/art1p17/lita
    @key 10002667/art1p17/litb -/
def auffangwert (bezirksgerichtlichOderArbeitsrecht : Bool) (tag : Datum) : Option Nat :=
  if Datum.lt tag lesestand17 then none
  else some (if bezirksgerichtlichOderArbeitsrecht then 150000 else 650000)

/-- § 29: Bei Entschädigung und Kostenersatz ist der ermittelte Betrag ohne Abzug der Ermittlungskosten zu bemessen; Eingabe
    ist der Betrag nach Abzug und die abgezogenen Kosten.
    @key 10002667/art1p29/t1 -/
def bemessung29 (betragNachAbzug abgezogeneKosten : Nat) (tag : Datum) : Option Nat :=
  if Datum.lt tag lesestand29 then none else some (betragNachAbzug + abgezogeneKosten)

/-! ## § 14: Die Reihenfolge -/

/-- §§ 14 und 17 für Streitigkeiten ohne Geldbetrag: zuerst ein fester Wert des § 16, sonst der Wert nach § 56 Abs 2 JN
    (Bewertung, bei einer vermögensrechtlichen Klage ohne Bewertung der Zweifelswert), und nur wo sich daraus nichts ergibt, der
    Auffangwert des § 17: beim nicht vermögensrechtlichen Gegenstand und beim Vergleich ohne Bewertung (VwGH 86/16/0186; der
    letzte Satz des § 56 Abs 2 JN nennt nur die Klage). Vorrang der JN vor § 17: VwGH 97/16/0360. `none`: nicht gelesen oder
    nicht gerechnet (Auffangwert vor 2011, Zweifelswert vor 2002).
    @key 10002667/art1p14/t1 -/
def grundlage (fest bewertung : Option Nat) (vermoegensrechtlich vergleich bezirksgerichtlichOderArbeitsrecht : Bool)
    (klageAm : Datum) : Option Nat :=
  match fest with
  | some f => some f
  | none =>
    let ausAuffang := bewertung.orElse (fun _ => auffangwert bezirksgerichtlichOderArbeitsrecht klageAm)
    if vergleich then ausAuffang
    else if vermoegensrechtlich then AustrianLawLean.JN.Streitwert.wertOhneGeldbetrag klageAm none bewertung true false
    else auffangwert bezirksgerichtlichOderArbeitsrecht klageAm

/-! ## Sätze -/

theorem ggg15_liegenschaft :
    wertUnbeweglich (some 2000000) none ⟨2026, 1, 2⟩ = some 6000000 ∧
      wertUnbeweglich (some 2000000) (some 5000000) ⟨2026, 1, 2⟩ = some 5000000 ∧
      wertUnbeweglich (some 2000000) (some 6000000) ⟨2026, 1, 2⟩ = some 6000000 ∧
      wertUnbeweglich (some 2000000) (some 7000000) ⟨2026, 1, 2⟩ = some 6000000 ∧
      wertUnbeweglich none (some 5000000) ⟨2026, 1, 2⟩ = some 5000000 ∧
      wertUnbeweglich none none ⟨2026, 1, 2⟩ = none ∧ wertUnbeweglich (some 1) none ⟨2024, 7, 17⟩ = none := by decide

/-- Zusammenrechnung nach § 15 Abs 2: dieselbe Summe, gleich wie viele Parteien; die Sonderregel weicht von § 55 JN ab, das ohne
    Zusammenhang getrennt rechnet. -/
theorem ggg15_zusammenrechnung :
    summe [700000, 900000] ⟨2026, 1, 2⟩ = some 1600000 ∧
      AustrianLawLean.JN.Streitwert.werte (.einzelnGegenEinzeln .nein)
        [⟨1, 700000, false⟩, ⟨2, 900000, false⟩] = [700000, 900000] := by decide

/-- § 15 Abs 3 gegen § 55 Abs 3 JN: Für die Gebühr zählt der eingeklagte Teil, für die Zuständigkeit das Ganze. -/
theorem ggg15_teil_gegen_jn :
    teilforderung 500000 2000000 ⟨2026, 1, 2⟩ = some 500000 ∧
      AustrianLawLean.JN.Streitwert.wertBeiTeilforderung .zustaendigkeit 500000 2000000 = some 2000000 ∧
      teilforderung 2000001 2000000 ⟨2026, 1, 2⟩ = none ∧ teilforderung 2000000 2000000 ⟨2026, 1, 2⟩ = some 2000000 := by decide

/-- Der Geldbetrag geht jeder Bewertung vor. -/
theorem ggg15_geldbetrag_vor_bewertung (g : Nat) (a : Bool) (b b' : Option Nat) (t : Datum) :
    geldbetragBegehrt (some g) a b t = geldbetragBegehrt (some g) a b' t := by rfl

/-- § 15a Abs 1 Satz 4: Die mit Beitritt geltend gemachten Ansprüche ändern die Bemessungsgrundlage nicht. -/
theorem ggg15a_beitritt_aendert_nichts (b e : Option Nat) (a n n' : Nat) (t : Datum) :
    verbandsklage b e a n t = verbandsklage b e a n' t := by rfl

theorem ggg15_geld_und_verfuegung :
    geldbetragBegehrt (some 2000000) true (some 500000) ⟨2026, 1, 2⟩ = some 2000000 ∧
      geldbetragBegehrt none true (some 500000) ⟨2026, 1, 2⟩ = none ∧
      geldbetragBegehrt (some 2000000) false (some 500000) ⟨2026, 1, 2⟩ = none ∧
      verfuegungAusserhalbProzess true 1000000 ⟨2026, 1, 2⟩ = some 1000000 ∧
      verfuegungAusserhalbProzess false 1000000 ⟨2026, 1, 2⟩ = none := by decide

/-- Unterhalt: 12 000 Euro im Jahr und 3 000 Euro Rückstand ergeben 15 000 Euro; für vier Monate zählt der Gesamtbetrag. -/
theorem ggg15_unterhalt :
    ehegattenunterhalt 1200000 none 300000 ⟨2026, 1, 2⟩ = some 1500000 ∧
      ehegattenunterhalt 1200000 (some 400000) 0 ⟨2026, 1, 2⟩ = some 400000 ∧
      ehegattenunterhalt 1200000 (some 400000) 300000 ⟨2026, 1, 2⟩ = some 700000 ∧
      ehegattenunterhalt 1200000 none 0 ⟨2024, 7, 17⟩ = none := by decide

theorem ggg15_schiedsspruch :
    schiedsspruch .aufhebungGanz 5 7 ⟨2026, 1, 2⟩ = some 5 ∧ schiedsspruch .feststellungBestehen 5 7 ⟨2026, 1, 2⟩ = some 5 ∧
      schiedsspruch .feststellungNichtbestehen 5 7 ⟨2026, 1, 2⟩ = some 7 ∧
      schiedsspruch (.nurZustaendigkeit none) 5 7 ⟨2026, 1, 2⟩ = some 500000 ∧
      schiedsspruch (.nurZustaendigkeit (some 100)) 5 7 ⟨2026, 1, 2⟩ = some 100 ∧
      schiedsspruch (.aufhebungTeil (some 3) (some 4)) 5 7 ⟨2026, 1, 2⟩ = some 3 ∧
      schiedsspruch (.aufhebungTeil none (some 4)) 5 7 ⟨2026, 1, 2⟩ = some 4 ∧
      schiedsspruch (.aufhebungTeil none none) 5 7 ⟨2026, 1, 2⟩ = some 5 ∧
      schiedsspruch .aufhebungGanz 5 7 ⟨2024, 7, 17⟩ = none ∧ schiedsspruch .aufhebungGanz 5 7 ⟨2024, 7, 18⟩ = some 5 := by decide

theorem ggg15a_verbandsklage :
    verbandsklage (some 100) (some 999) 1000 50 ⟨2026, 1, 2⟩ = some 1100 ∧
      verbandsklage none (some 999) 1000 50 ⟨2026, 1, 2⟩ = some 1999 ∧
      verbandsklage none none 1000 50 ⟨2026, 1, 2⟩ = none ∧
      verbandsklage (some 100) none 1000 50 ⟨2024, 7, 17⟩ = none ∧
      rueckzahlungZFA true true 500 ⟨2026, 1, 2⟩ = some 500 ∧ rueckzahlungZFA false true 500 ⟨2026, 1, 2⟩ = none ∧
      rueckzahlungZFA true false 500 ⟨2026, 1, 2⟩ = none := by decide

theorem ggg16_fest :
    fest16 .wohnungDienstbarkeitAusgedingeArbeitsrecht false ⟨2026, 1, 2⟩ = some 75000 ∧
      fest16 .wohnungDienstbarkeitAusgedingeArbeitsrecht true ⟨2026, 1, 2⟩ = none ∧
      fest16 .bestandstreit false ⟨2026, 1, 2⟩ = some 75000 ∧ fest16 .bestandstreit true ⟨2026, 1, 2⟩ = none ∧
      fest16 .kuendigungUebergabeauftrag true ⟨2026, 1, 2⟩ = some 75000 ∧
      fest16 .raeumungOderBesitzstoerung true ⟨2026, 1, 2⟩ = some 75000 ∧
      fest16 .oppositionImpugnationExszindierung true ⟨2026, 1, 2⟩ = some 75000 ∧
      fest16 .mandat549 true ⟨2026, 1, 2⟩ = some 75000 ∧ fest16 .rangordnung false ⟨2026, 1, 2⟩ = some 250000 ∧
      fest16 .rangordnung false ⟨2020, 12, 31⟩ = none ∧
      ehesacheAnmerkung 1 ⟨2026, 7, 30⟩ = some .anm9zuTP1 ∧ ehesacheAnmerkung 2 ⟨2026, 7, 30⟩ = some .anm6zuTP2 ∧
      ehesacheAnmerkung 3 ⟨2026, 7, 30⟩ = some .anm6zuTP3 ∧ ehesacheAnmerkung 4 ⟨2026, 7, 30⟩ = none ∧
      ehesacheAnmerkung 1 ⟨2026, 7, 29⟩ = none := by decide

theorem ggg17_und_29 :
    auffangwert true ⟨2026, 1, 2⟩ = some 150000 ∧ auffangwert false ⟨2026, 1, 2⟩ = some 650000 ∧
      auffangwert true ⟨2010, 12, 31⟩ = none ∧ bemessung29 9000000 100000 ⟨2026, 1, 2⟩ = some 9100000 ∧
      bemessung29 9000000 100000 ⟨2008, 12, 31⟩ = none := by decide

/-- § 14 in der Reihenfolge: fester Wert, dann die Bewertung, ohne Bewertung der vermögensrechtlichen Klage der Zweifelswert des
    § 56 Abs 2 JN (seit dem 1. Juli 2009 5 000 Euro); nicht vermögensrechtlich ohne Bewertungsregel der Auffangwert. -/
theorem ggg14_reihenfolge :
    grundlage (some 75000) (some 900000) true false true ⟨2026, 1, 2⟩ = some 75000 ∧
      grundlage none (some 900000) true false false ⟨2026, 1, 2⟩ = some 900000 ∧
      grundlage none none true false false ⟨2026, 1, 2⟩ = some 500000 ∧
      grundlage none none true false true ⟨2026, 1, 2⟩ = some 500000 ∧
      grundlage none none false false true ⟨2026, 1, 2⟩ = some 150000 ∧
      grundlage none (some 100) false false false ⟨2026, 1, 2⟩ = some 650000 ∧
      grundlage none none true false true ⟨2010, 1, 1⟩ = some 500000 ∧
      grundlage none (some 100) true false true ⟨2001, 12, 31⟩ = some 100 ∧
      grundlage none none true false true ⟨2001, 12, 31⟩ = none ∧
      grundlage none none false false true ⟨2010, 12, 31⟩ = none ∧
      grundlage none none false false true ⟨2011, 1, 1⟩ = some 150000 := by decide

/-- Beim Vergleich ohne Bewertung greift § 17, mit Bewertung der angegebene Wert. -/
theorem ggg14_vergleich :
    grundlage none none true true true ⟨2026, 1, 2⟩ = some 150000 ∧
      grundlage none none true true false ⟨2026, 1, 2⟩ = some 650000 ∧
      grundlage none (some 900000) true true false ⟨2026, 1, 2⟩ = some 900000 ∧
      grundlage none none true true true ⟨2010, 12, 31⟩ = none ∧
      grundlage none (some 100) true true true ⟨2010, 12, 31⟩ = some 100 := by decide

/-- Stichtage: an dem Tag, ab dem die gelesene Fassung gilt, antwortet jede Funktion, am Tag davor nicht. -/
theorem ggg15_stichtage :
    wertUnbeweglich (some 1) none ⟨2024, 7, 18⟩ = some 3 ∧
      summe [1, 2] ⟨2024, 7, 18⟩ = some 3 ∧ summe [1, 2] ⟨2024, 7, 17⟩ = none ∧
      teilforderung 1 2 ⟨2024, 7, 18⟩ = some 1 ∧ teilforderung 1 2 ⟨2024, 7, 17⟩ = none ∧
      geldbetragBegehrt (some 1) true none ⟨2024, 7, 18⟩ = some 1 ∧ geldbetragBegehrt (some 1) true none ⟨2024, 7, 17⟩ = none ∧
      verfuegungAusserhalbProzess true 1 ⟨2024, 7, 18⟩ = some 1 ∧ verfuegungAusserhalbProzess true 1 ⟨2024, 7, 17⟩ = none ∧
      ehegattenunterhalt 1 none 0 ⟨2024, 7, 18⟩ = some 1 ∧
      verbandsklage (some 1) none 1 0 ⟨2024, 7, 18⟩ = some 2 ∧ rueckzahlungZFA true true 1 ⟨2024, 7, 18⟩ = some 1 := by decide

theorem ggg16_stichtage :
    fest16 .mandat549 false ⟨2021, 1, 1⟩ = some 75000 ∧ fest16 .mandat549 false ⟨2020, 12, 31⟩ = none ∧
      auffangwert true ⟨2011, 1, 1⟩ = some 150000 ∧ bemessung29 1 1 ⟨2009, 1, 1⟩ = some 2 := by decide

end AustrianLawLean.GGG.Bemessung
