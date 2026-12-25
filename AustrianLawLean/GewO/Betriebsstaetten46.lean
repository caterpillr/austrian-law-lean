import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.GewO.Gewerbe
import AustrianLawLean.GewO.Geschaeftsfuehrer39
import AustrianLawLean.GewO.Ausnahmen3

/-!
# Gewerbeordnung: Weitere Betriebsstätten, Verlegung und Filialgeschäftsführer (§§ 46 bis 48 GewO 1994)

Eine ‚weitere Betriebsstätte‘ ist eine feste Einrichtung an einem anderen Ort als dem Standort der Gewerbeberechtigung, etwa eine Filiale. Wer eine eröffnet, schließt oder mit dem Betrieb
umzieht, muss das der Behörde rechtzeitig anzeigen. Für eine Filiale kann eine verantwortliche Person bestellt werden (‚Filialgeschäftsführer‘).

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 46 (`NOR40096314`) und § 47 (`NOR40096315`) seit 27. Februar 2008,
§ 48 (`NOR40032583`) seit 1. August 2002. Vor dem Beginn der jeweiligen Fassung gibt das Modul keine Antwort.

Zitate:
* **§ 46 GewO** (`NOR40096314`):
  * § 46 Abs 1: „Soweit in diesem Bundesgesetz nicht anderes bestimmt ist, berechtigt die Gewerbeberechtigung zur Ausübung des Gewerbes in weiteren Betriebsstätten entsprechend den Anzeigen gemäß Abs. 2.“
  * § 46 Abs 2 Satz 1: „Der Gewerbeinhaber hat folgende Vorgänge der Behörde anzuzeigen:“
  * § 46 Abs 2 Z 1: „den Beginn und die Einstellung der Ausübung des Gewerbes in einer weiteren Betriebsstätte,“
  * § 46 Abs 2 Z 2: „die Verlegung des Betriebes eines Gewerbes in einen anderen Standort und“
  * § 46 Abs 2 Z 3: „die Verlegung des Betriebes einer weiteren Betriebsstätte in einen anderen Standort.“
  * § 46 Abs 2 Schlussteil: „Die Anzeige ist so rechtzeitig zu erstatten, dass sie spätestens am Tag der Aufnahme oder Einstellung der Gewerbeausübung in der weiteren Betriebsstätte oder in den Fällen der Z 2 und 3 mit dem Tag der Aufnahme der Gewerbeausübung im neuen Standort bei der Behörde einlangt.“
  * § 46 Abs 3 Satz 1: „Die Anzeigepflicht gilt nicht für:“
  * § 46 Abs 3 Z 1: „die Ausübung des Gewerbes auf Messen und messeähnlichen Veranstaltungen im Rahmen der für die Messe oder messeähnliche Veranstaltung geltenden Bestimmungen und“
  * § 46 Abs 3 Z 2: „Räumlichkeiten, die nur der Aufbewahrung von Waren oder Betriebsmitteln dienen oder in denen in einem Standort des Gewerbes verkaufte Waren nur ausgefolgt werden.“
  * § 46 Abs 4 Satz 1: „Die Behörde hat folgende Bezirksverwaltungsbehörden zu verständigen:“
  * § 46 Abs 4 Z 1: „von den Anzeigen gemäß Abs. 2 Z 1 die für den Standort der Gewerbeberechtigung zuständige Bezirksverwaltungsbehörde,“
  * § 46 Abs 4 Z 2: „von den Anzeigen gemäß Abs. 2 Z 2 die für den letzten Standort zuständige Bezirksverwaltungsbehörde und“
  * § 46 Abs 4 Z 3: „von den Anzeigen gemäß Abs. 2 Z 3 die für den letzten Standort der weiteren Betriebsstätte und die für den Standort der Gewerbeberechtigung zuständige Bezirksverwaltungsbehörde.“
* **§ 47 GewO** (`NOR40096315`):
  * § 47 Abs 1: „Der Gewerbetreibende kann für die Ausübung des Gewerbes in einer weiteren Betriebsstätte eine Person bestellen, die der Behörde gegenüber für die Einhaltung der gewerberechtlichen Vorschriften in der weiteren Betriebsstätte verantwortlich ist (Filialgeschäftsführer).“
  * § 47 Abs 2 Satz 1: „Der Filialgeschäftsführer muß den für die Ausübung des Gewerbes vorgeschriebenen persönlichen Voraussetzungen entsprechen, seinen Wohnsitz im Inland haben und in der Lage sein, sich in der weiteren Betriebsstätte entsprechend zu betätigen, insbesondere dem Abs. 1 entsprechende, selbstverantwortliche Anordnungsbefugnis besitzen.“
  * § 47 Abs 2 Satz 2: „Er muß der Erteilung der Anordnungsbefugnis und seiner Bestellung nachweislich zugestimmt haben.“
  * § 47 Abs 2 Satz 3: „§ 39 Abs. 2a zweiter Satz gilt sinngemäß.“
  * § 47 Abs 3 Satz 1: „Der Gewerbetreibende hat die Bestellung und das Ausscheiden eines Filialgeschäftsführers für die Ausübung eines Gewerbes in einer weiteren Betriebsstätte der Behörde (§ 345 Abs. 2) anzuzeigen.“
  * § 47 Abs 3 Satz 2: „Die Behörde hat die Bezirksverwaltungsbehörde des Standortes von der Bestellung und dem Ausscheiden des Filialgeschäftsführers zu verständigen.“
  * § 47 Abs 4: „Der Gewerbetreibende ist von seiner Verantwortung für die Einhaltung der gewerberechtlichen Vorschriften in der Betriebsstätte, für die der Filialgeschäftsführer bestellt ist, im Rahmen des § 370 befreit, wenn er die Bestellung eines dem Abs. 2 entsprechenden Filialgeschäftsführers gemäß Abs. 3 angezeigt hat.“
* **§ 48 GewO** (`NOR40032583`):
  * § 48: „Das Recht zur Ausübung eines der im § 94 Z 18, 55, 65 und 80 genannten Gewerbe in einer weiteren Betriebsstätte erlischt mit dem Einlangen der Anzeige des Gewerbeinhabers über die Einstellung der Gewerbeausübung in der weiteren Betriebsstätte bei der Behörde.“

* **§ 52 GewO** (`NOR40194275`):
  * § 52 Abs 1 Satz 1: „Die Ausübung gewerblicher Tätigkeiten mittels Automaten, die für die Selbstbedienung durch Kunden bestimmt sind, unterliegt nicht dem § 46 Abs. 1 bis 3, jedoch haben die Gewerbetreibenden die Aufstellung derartiger Automaten außerhalb des Standortes und außerhalb einer gemäß § 46 Abs. 3 geführten Betriebsstätte der Bezirksverwaltungsbehörde vorher anzuzeigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS-Abfrage vom 25. Dezember 2026 nach den Normen ‚GewO 1994 § 46‘ (28 Treffer) und ‚§ 47‘ (4 Treffer), VwGH, Rechtssätze.

* **VwGH Ra 2018/04/0146** (Rechtssatz, 7. Mai 2020, weitere Betriebsstätte):
  Sie braucht eine standortgebundene Einrichtung: ECLI:AT:VWGH:2020:RA2018040146.L02 »zumindest das Vorliegen einer standortgebundenen Einrichtung«.
  Eine Teiltätigkeit reicht: ECLI:AT:VWGH:2020:RA2018040146.L04 »ob eine wirtschaftliche Notwendigkeit für diese Art der gewerblichen Tätigkeit besteht, ist unerheblich«.
* **VwGH Ra 2020/11/0077** (Rechtssatz, 5. Oktober 2021, Filialgeschäftsführer):
  Keine Aufteilung in Teilbereiche: ECLI:AT:VWGH:2021:RA2020110077.L06 »wobei es in sachlicher Hinsicht nicht möglich ist, lediglich Teilbereiche auf einen Filialgeschäftsführer zu übertragen«.
* **VwGH 2003/10/0131** (Rechtssatz, 16. Oktober 2006, Filialgeschäftsführer):
  Er trägt nur die strafrechtliche Verantwortung: ECLI:AT:VWGH:2006:2003100131.X01 »Der gewerberechtliche Filialgeschäftsführer hat nur die strafrechtliche Verantwortung«.

## Befunde

* **Die Anzeige muss spätestens am Tag der Aufnahme einlangen (`anzeige_am_tag`).** Am Vortag und am Tag selbst ist sie rechtzeitig, am Folgetag nicht mehr. Fällt der Tag auf ein Wochenende oder
  einen Feiertag, bleibt ein Zwischenraum offen.
* **Abholen ist kein Verkauf (`abholstation_keine_anzeige`).** Ein Raum, in dem an anderer Stelle gekaufte Ware nur ausgefolgt wird, braucht keine Anzeige; lagert er daneben Ware, ist das nach
  dem Wortlaut offen.
* **Bei vier Gewerben endet das Recht mit dem Einlangen der Einstellungsanzeige (`erloschen_ab_einlangen`):** Pyrotechnik, Rauchfangkehrer, Sprengungen und Waffen. Wer die Anzeige vor dem
  Ende schickt, verliert das Recht schon mit dem Einlangen.
* **Die Ziffern des § 48 stehen alle noch in § 94 (`ziffern_p48_in_p94`).**
* **Wer einen geeigneten Filialgeschäftsführer angezeigt hat, ist im Rahmen des § 370 befreit (`befreiung_mit_eignung`).** Scheidet die Person aus, endet diese Befreiung.
* **Für Selbstbedienungsautomaten braucht es keine Anzeige nach § 46 (`automat_keine_anzeige`).** Eine eigene Anzeige kann § 52 verlangen (`GewO.AusserHaus50.automatAnzeigePflichtig`).

## Annahmen

* Ob eine Einrichtung eine weitere Betriebsstätte ist, ist Eingabe (vorausgesetzt).
* Die Ausnahme vom Inlandswohnsitz (§ 39 Abs 2a zweiter Satz, sinngemäß) rechnet `GewO.Geschaeftsfuehrer39.wohnsitzGenuegt`.
* `verstaendigen` hat kein Datum und rechnet die Regel der gelesenen Fassung.

## Nicht modelliert

* @nicht-modelliert 10007517/p47/abs1: Begriff und Befugnis (‚kann‘): keine Pflicht zur Bestellung; die Rechtsfolge steht in Abs 4.
* @nicht-modelliert 10007517/p47/abs3/satz2: Verständigungspflicht der Behörde ohne Frist.
* Bei den Gewerben des § 95 ist die Bestellung eines Filialgeschäftsführers genehmigungspflichtig (§ 95 Abs 2; Paket 4).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 46 bis 48 GewO | `anzeige_am_tag`, `abholstation_keine_anzeige`, `automat_keine_anzeige`, `erloschen_ab_einlangen`, `befreiung_mit_eignung`

namespace AustrianLawLean.GewO.Betriebsstaetten46

open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende

def fassung46 : Datum := ⟨2008, 2, 27⟩
def fassung47 : Datum := ⟨2008, 2, 27⟩
def fassung48 : Datum := ⟨2002, 8, 1⟩

/-! ## § 46 Abs 1: Berechtigung -/

/-- **§ 46 Abs 1:** Berechtigt die Gewerbeberechtigung zur Ausübung in einer weiteren Betriebsstätte? Entsprechend den Anzeigen, soweit nichts
    anderes bestimmt ist. Ohne Anzeige und bei einer abweichenden Regel sagt der Absatz nichts (`offen`).

    @key 10007517/p46/abs1 -/
def berechtigt46 (tag : Datum) (angezeigt andereRegel : Bool) : Option Wertung :=
  seit fassung46 tag (if andereRegel then .offen else if angezeigt then .ja else .offen)

/-! ## § 46 Abs 2: Anzeige -/

/-- Welcher Vorgang anzuzeigen ist. -/
inductive Vorgang where
  | beginnWeitere
  | einstellungWeitere
  /-- Z 2: Verlegung des Betriebes in einen anderen Standort. -/
  | verlegungStandort
  /-- Z 3: Verlegung einer weiteren Betriebsstätte. -/
  | verlegungWeitere
  deriving DecidableEq, Repr

/-- Die Tage des Vorgangs: Aufnahme (auch im neuen Standort) und Einstellung. -/
structure Tage where
  aufnahme : Datum
  einstellung : Datum
  deriving Repr

/-- **§ 46 Abs 2 Schlussteil:** Der maßgebende Tag: bei Beginn und Verlegung die Aufnahme (im neuen Standort), bei der Einstellung diese. -/
def massgeblicherTag (v : Vorgang) (t : Tage) : Datum :=
  match v with
  | .einstellungWeitere => t.einstellung
  | .beginnWeitere | .verlegungStandort | .verlegungWeitere => t.aufnahme

/-- **§ 46 Abs 2 Schlussteil:** Ist die Anzeige, die am Tag `einlangen` bei der Behörde eintrifft, rechtzeitig? Bis zum maßgebenden Tag ja. Ist
    er ein freier Tag, ist bis zum nächsten Werktag offen, ob die Frist rückt.

    @key 10007517/p46/abs2/satz1
    @key 10007517/p46/abs2/z1
    @key 10007517/p46/abs2/z2
    @key 10007517/p46/abs2/z3
    @key 10007517/p46/abs2/s1 -/
def anzeigeRechtzeitig (tag : Datum) (v : Vorgang) (t : Tage) (einlangen : Datum) : Option Wertung :=
  seit fassung46 tag (rechtzeitigMitOderOhneVerschiebung (massgeblicherTag v t) einlangen)

/-- Der Stand der Anzeigepflicht an einem Tag. -/
inductive Anzeigestand where
  /-- Noch keine Anzeige, die Frist läuft. -/
  | nochZeit
  | rechtzeitig
  | verspaetet
  /-- Keine Anzeige und die Frist ist vorbei. -/
  | versaeumt
  | offen
  deriving DecidableEq, Repr

private def ausWertung (w : Wertung) (ja nein : Anzeigestand) : Anzeigestand :=
  match w with | .ja => ja | .nein => nein | .offen => .offen

/-- Der Stand der Anzeigepflicht am Tag `tag`; `einlangen`, falls schon eingelangt. -/
def anzeigestand (tag : Datum) (v : Vorgang) (t : Tage) (einlangen : Option Datum) : Option Anzeigestand :=
  seit fassung46 tag (
    match einlangen with
    | some e => ausWertung (rechtzeitigMitOderOhneVerschiebung (massgeblicherTag v t) e) .rechtzeitig .verspaetet
    | none => ausWertung (rechtzeitigMitOderOhneVerschiebung (massgeblicherTag v t) tag) .nochZeit .versaeumt)

/-! ## § 46 Abs 3: Ausnahmen -/

/-- Wozu eine Räumlichkeit dient. -/
inductive Nutzung where
  | nurAufbewahrung
  /-- In einem Standort des Gewerbes verkaufte Waren werden dort nur ausgefolgt. -/
  | nurAusfolgung
  | aufbewahrungUndAusfolgung
  /-- Auch anderes, etwa Verkauf an der Theke. -/
  | auchAnderes
  deriving DecidableEq, Repr

/-- Der Ort der weiteren Betriebsstätte. -/
inductive Ort46 where
  /-- Messe oder messeähnliche Veranstaltung; `imRahmen`: im Rahmen ihrer Bestimmungen. -/
  | messe (imRahmen : Wertung)
  | raum (n : Nutzung)
  /-- Automat, der für die Selbstbedienung durch Kunden bestimmt ist (§ 52 Abs 1 Satz 1). -/
  | selbstbedienungsautomat
  | sonstiger
  deriving Repr

/-- **§ 46 Abs 3:** Ist die Ausübung an diesem Ort anzuzeigen (`ja`) oder ausgenommen (`nein`)? Lagerung und Ausfolgung zusammen sind nach dem
    Wortlaut („nur … oder … nur“) offen. Selbstbedienungsautomaten unterliegen nach § 52 Abs 1 Satz 1 nicht dem § 46 Abs 1 bis 3.

    @key 10007517/p46/abs3/satz1
    @key 10007517/p46/abs3/z1
    @key 10007517/p46/abs3/z2 -/
def anzeigepflichtig (tag : Datum) (o : Ort46) : Option Wertung :=
  seit fassung46 tag (match o with
    | .messe w => Wertung.nicht w
    | .raum .nurAufbewahrung => .nein
    | .raum .nurAusfolgung => .nein
    | .raum .aufbewahrungUndAusfolgung => .offen
    | .raum .auchAnderes => .ja
    | .selbstbedienungsautomat => .nein
    | .sonstiger => .ja)

/-! ## § 46 Abs 4: Verständigung -/

/-- Eine Bezirksverwaltungsbehörde, nach ihrem Anknüpfungsort. -/
inductive Behoerde where
  | standortDerGewerbeberechtigung
  | letzterStandort
  | letzterStandortDerWeiterenBetriebsstaette
  deriving DecidableEq, Repr

/-- **§ 46 Abs 4:** Welche Bezirksverwaltungsbehörden zu verständigen sind.

    @key 10007517/p46/abs4/satz1
    @key 10007517/p46/abs4/z1
    @key 10007517/p46/abs4/z2
    @key 10007517/p46/abs4/z3 -/
def verstaendigen (v : Vorgang) : List Behoerde :=
  match v with
  | .beginnWeitere | .einstellungWeitere => [.standortDerGewerbeberechtigung]
  | .verlegungStandort => [.letzterStandort]
  | .verlegungWeitere => [.letzterStandortDerWeiterenBetriebsstaette, .standortDerGewerbeberechtigung]

/-! ## § 47: Filialgeschäftsführer -/

/-- Die Eingaben zur Person. -/
structure Filialleiter where
  persoenlicheVoraussetzungen : Wertung
  /-- Kann sich in der Betriebsstätte entsprechend betätigen. -/
  betaetigungMoeglich : Wertung
  /-- Selbstverantwortliche Anordnungsbefugnis. -/
  anordnungsbefugnis : Wertung
  /-- Staatsverträge (Übereinkommen), Staatsangehörigkeit und Wohnsitz nach § 39 Abs 2a zweiter Satz. -/
  uebereinkommen : Bool
  buergerschaft : Geschaeftsfuehrer39.Buergerschaft
  wohnsitz : Geschaeftsfuehrer39.Wohnsitz
  /-- Der Befugnis und der Bestellung nachweislich zugestimmt. -/
  nachweislichZugestimmt : Bool
  deriving Repr

/-- **§ 47 Abs 2:** Entspricht die Person den Voraussetzungen?

    @key 10007517/p47/abs2/satz1
    @key 10007517/p47/abs2/satz2
    @key 10007517/p47/abs2/satz3 -/
def entspricht47 (tag : Datum) (p : Filialleiter) : Option Wertung :=
  seit fassung47 tag (
    if p.nachweislichZugestimmt = false then .nein
    else
      Wertung.und p.persoenlicheVoraussetzungen
        (Wertung.und p.betaetigungMoeglich
          (Wertung.und p.anordnungsbefugnis
            (Wertung.ofBool (Geschaeftsfuehrer39.wohnsitzGenuegt p.uebereinkommen p.buergerschaft p.wohnsitz)))))

/-- Die Folge für die Verantwortung des Gewerbetreibenden. -/
inductive Befreiung47 where
  /-- Befreit im Rahmen des § 370. -/
  | befreitImRahmenDes370
  /-- § 47 Abs 4 befreit nicht. -/
  | nichtNachAbs4
  | offen
  deriving DecidableEq, Repr

/-- Ein Vorgang, den der Gewerbetreibende anzuzeigen hat. -/
inductive Ereignis47 where
  | bestellung
  | ausscheiden
  deriving DecidableEq, Repr

/-- **§ 47 Abs 3 Satz 1:** Welche Anzeigen stehen aus? Bestellung und Ausscheiden sind anzuzeigen; eine Frist nennt der Satz nicht.

    @key 10007517/p47/abs3/satz1 -/
def ausstehendeAnzeigen47 (tag : Datum) (bestellt bestellungAngezeigt ausgeschieden ausscheidenAngezeigt : Bool) : Option (List Ereignis47) :=
  seit fassung47 tag (
    (if bestellt && !bestellungAngezeigt then [.bestellung] else []) ++ (if ausgeschieden && !ausscheidenAngezeigt then [.ausscheiden] else []))

/-- **§ 47 Abs 4:** Befreit, wenn die Bestellung eines dem Abs 2 entsprechenden Filialgeschäftsführers angezeigt ist, für die Betriebsstätte, für die
    er bestellt ist; nach seinem Ausscheiden nicht mehr.

    @key 10007517/p47/abs4 -/
def befreiung47 (tag : Datum) (angezeigt ausgeschieden : Bool) (p : Filialleiter) : Option Befreiung47 :=
  (entspricht47 tag p).map fun w =>
    if angezeigt = false ∨ ausgeschieden = true then .nichtNachAbs4
    else match w with | .ja => .befreitImRahmenDes370 | .nein => .nichtNachAbs4 | .offen => .offen

/-! ## § 48: Vier Gewerbe -/

/-- Die vier Ziffern des § 94, die § 48 nennt. -/
def ziffern48 : List Nat := [18, 55, 65, 80]

/-- Ob das Recht in der weiteren Betriebsstätte erloschen ist. -/
inductive Recht48 where
  | besteht
  | erloschen
  /-- § 48 gilt für dieses Gewerbe nicht. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- **§ 48:** Bei den Gewerben der Z 18, 55, 65, 80 erlischt das Recht in der weiteren Betriebsstätte mit dem Einlangen der Einstellungsanzeige.

    @key 10007517/p48/t1 -/
def recht48 (tag : Datum) (ziffer : Nat) (einstellungsanzeigeEingelangt : Option Datum) : Option Recht48 :=
  seit fassung48 tag (
    if ziffer ∈ ziffern48 then
      match einstellungsanzeigeEingelangt with
      | some e => if Datum.le e tag then .erloschen else .besteht
      | none => .besteht
    else .nichtErfasst)

/-! ## Sätze und Beispiele -/

/-- Aufnahme am Mittwoch, 7. Oktober 2026. -/
def beispielTage : Tage := { aufnahme := ⟨2026, 10, 7⟩, einstellung := ⟨2026, 10, 30⟩ }

theorem berechtigung_nach_anzeige :
    berechtigt46 ⟨2026, 1, 1⟩ true false = some .ja ∧ berechtigt46 ⟨2026, 1, 1⟩ false false = some .offen ∧
    berechtigt46 ⟨2026, 1, 1⟩ true true = some .offen ∧ berechtigt46 ⟨2008, 2, 26⟩ true false = none := by decide +kernel

theorem anzeige_am_tag :
    anzeigeRechtzeitig ⟨2026, 10, 1⟩ .beginnWeitere beispielTage ⟨2026, 10, 6⟩ = some .ja ∧
    anzeigeRechtzeitig ⟨2026, 10, 1⟩ .beginnWeitere beispielTage ⟨2026, 10, 7⟩ = some .ja ∧
    anzeigeRechtzeitig ⟨2026, 10, 1⟩ .beginnWeitere beispielTage ⟨2026, 10, 8⟩ = some .nein ∧
    anzeigeRechtzeitig ⟨2026, 10, 1⟩ .einstellungWeitere beispielTage ⟨2026, 10, 30⟩ = some .ja ∧
    anzeigeRechtzeitig ⟨2026, 10, 1⟩ .einstellungWeitere beispielTage ⟨2026, 11, 3⟩ = some .nein ∧
    anzeigeRechtzeitig ⟨2026, 10, 1⟩ .verlegungStandort beispielTage ⟨2026, 10, 8⟩ = some .nein ∧
    anzeigeRechtzeitig ⟨2026, 10, 1⟩ .verlegungWeitere beispielTage ⟨2026, 10, 7⟩ = some .ja ∧
    anzeigeRechtzeitig ⟨2008, 2, 26⟩ .beginnWeitere beispielTage ⟨2008, 2, 26⟩ = none := by decide +kernel

/-- Aufnahme am Samstag, 3. Oktober 2026: Am Montag, 5. Oktober, ist offen, am Dienstag verspätet. -/
theorem anzeige_betriebsstaette_wochenende :
    let t : Tage := { aufnahme := ⟨2026, 10, 3⟩, einstellung := ⟨2026, 10, 30⟩ }
    anzeigeRechtzeitig ⟨2026, 10, 1⟩ .beginnWeitere t ⟨2026, 10, 3⟩ = some .ja ∧
    anzeigeRechtzeitig ⟨2026, 10, 1⟩ .beginnWeitere t ⟨2026, 10, 5⟩ = some .offen ∧
    anzeigeRechtzeitig ⟨2026, 10, 1⟩ .beginnWeitere t ⟨2026, 10, 6⟩ = some .nein := by decide +kernel

theorem anzeigestand_verlauf :
    anzeigestand ⟨2026, 10, 6⟩ .beginnWeitere beispielTage none = some .nochZeit ∧
    anzeigestand ⟨2026, 10, 7⟩ .beginnWeitere beispielTage none = some .nochZeit ∧
    anzeigestand ⟨2026, 10, 8⟩ .beginnWeitere beispielTage none = some .versaeumt ∧
    anzeigestand ⟨2026, 10, 8⟩ .beginnWeitere beispielTage (some ⟨2026, 10, 7⟩) = some .rechtzeitig ∧
    anzeigestand ⟨2026, 10, 8⟩ .beginnWeitere beispielTage (some ⟨2026, 10, 8⟩) = some .verspaetet ∧
    anzeigestand ⟨2026, 10, 5⟩ .beginnWeitere { aufnahme := ⟨2026, 10, 3⟩, einstellung := ⟨2026, 10, 30⟩ } none = some .offen ∧
    anzeigestand ⟨2008, 2, 26⟩ .beginnWeitere beispielTage none = none := by decide +kernel

theorem abholstation_keine_anzeige :
    anzeigepflichtig ⟨2026, 1, 1⟩ (.raum .nurAusfolgung) = some .nein ∧
    anzeigepflichtig ⟨2026, 1, 1⟩ (.raum .nurAufbewahrung) = some .nein ∧
    anzeigepflichtig ⟨2026, 1, 1⟩ (.raum .aufbewahrungUndAusfolgung) = some .offen ∧
    anzeigepflichtig ⟨2026, 1, 1⟩ (.raum .auchAnderes) = some .ja ∧
    anzeigepflichtig ⟨2026, 1, 1⟩ (.messe .ja) = some .nein ∧
    anzeigepflichtig ⟨2026, 1, 1⟩ (.messe .nein) = some .ja ∧
    anzeigepflichtig ⟨2026, 1, 1⟩ (.messe .offen) = some .offen ∧
    anzeigepflichtig ⟨2026, 1, 1⟩ .sonstiger = some .ja ∧
    anzeigepflichtig ⟨2008, 2, 26⟩ .sonstiger = none := by decide +kernel

theorem automat_keine_anzeige : anzeigepflichtig ⟨2026, 1, 1⟩ .selbstbedienungsautomat = some .nein := by decide +kernel

theorem verstaendigung_je_fall :
    verstaendigen .beginnWeitere = [.standortDerGewerbeberechtigung] ∧
    verstaendigen .einstellungWeitere = [.standortDerGewerbeberechtigung] ∧
    verstaendigen .verlegungStandort = [.letzterStandort] ∧
    verstaendigen .verlegungWeitere = [.letzterStandortDerWeiterenBetriebsstaette, .standortDerGewerbeberechtigung] := by decide

def beispielLeiter : Filialleiter :=
  { persoenlicheVoraussetzungen := .ja, betaetigungMoeglich := .ja, anordnungsbefugnis := .ja, uebereinkommen := false,
    buergerschaft := .drittstaat false, wohnsitz := .inland, nachweislichZugestimmt := true }

theorem eignung_alle_merkmale :
    entspricht47 ⟨2026, 1, 1⟩ beispielLeiter = some .ja ∧
    entspricht47 ⟨2026, 1, 1⟩ { beispielLeiter with persoenlicheVoraussetzungen := .nein } = some .nein ∧
    entspricht47 ⟨2026, 1, 1⟩ { beispielLeiter with betaetigungMoeglich := .offen } = some .offen ∧
    entspricht47 ⟨2026, 1, 1⟩ { beispielLeiter with anordnungsbefugnis := .nein } = some .nein ∧
    entspricht47 ⟨2026, 1, 1⟩ { beispielLeiter with nachweislichZugestimmt := false } = some .nein ∧
    entspricht47 ⟨2026, 1, 1⟩ { beispielLeiter with wohnsitz := .ewr } = some .nein ∧
    entspricht47 ⟨2026, 1, 1⟩ { beispielLeiter with wohnsitz := .ewr, buergerschaft := .ewr } = some .ja ∧
    entspricht47 ⟨2026, 1, 1⟩ { beispielLeiter with wohnsitz := .anderswo, uebereinkommen := true } = some .ja ∧
    entspricht47 ⟨2008, 2, 26⟩ beispielLeiter = none := by decide +kernel

theorem befreiung_mit_eignung :
    befreiung47 ⟨2026, 1, 1⟩ true false beispielLeiter = some .befreitImRahmenDes370 ∧
    befreiung47 ⟨2026, 1, 1⟩ false false beispielLeiter = some .nichtNachAbs4 ∧
    befreiung47 ⟨2026, 1, 1⟩ true true beispielLeiter = some .nichtNachAbs4 ∧
    befreiung47 ⟨2026, 1, 1⟩ true false { beispielLeiter with persoenlicheVoraussetzungen := .nein } = some .nichtNachAbs4 ∧
    befreiung47 ⟨2026, 1, 1⟩ true false { beispielLeiter with persoenlicheVoraussetzungen := .offen } = some .offen := by decide +kernel

theorem anzeigen_ausstehend :
    ausstehendeAnzeigen47 ⟨2026, 1, 1⟩ true false false false = some [.bestellung] ∧
    ausstehendeAnzeigen47 ⟨2026, 1, 1⟩ true true true false = some [.ausscheiden] ∧
    ausstehendeAnzeigen47 ⟨2026, 1, 1⟩ true false true false = some [.bestellung, .ausscheiden] ∧
    ausstehendeAnzeigen47 ⟨2026, 1, 1⟩ true true true true = some [] ∧
    ausstehendeAnzeigen47 ⟨2026, 1, 1⟩ false false false false = some [] ∧
    ausstehendeAnzeigen47 ⟨2008, 2, 26⟩ true false false false = none := by decide +kernel

theorem erloschen_ab_einlangen :
    recht48 ⟨2026, 3, 2⟩ 80 (some ⟨2026, 3, 2⟩) = some .erloschen ∧
    recht48 ⟨2026, 3, 1⟩ 80 (some ⟨2026, 3, 2⟩) = some .besteht ∧
    recht48 ⟨2026, 3, 1⟩ 18 none = some .besteht ∧
    recht48 ⟨2026, 3, 2⟩ 55 (some ⟨2026, 3, 1⟩) = some .erloschen ∧
    recht48 ⟨2026, 3, 2⟩ 65 (some ⟨2026, 3, 1⟩) = some .erloschen ∧
    recht48 ⟨2026, 3, 2⟩ 26 (some ⟨2026, 3, 1⟩) = some .nichtErfasst ∧
    recht48 ⟨2002, 7, 31⟩ 80 none = none := by decide +kernel

theorem ziffern_p48_in_p94 : ziffern48.all (fun z => AustrianLawLean.GewO.Gewerbe.reglementiertZiffern.contains z) = true := by decide

/-- Jede Funktion antwortet ab dem ersten Tag ihrer Fassung und nicht davor. -/
theorem fassungsgrenzen46 :
    (berechtigt46 ⟨2008, 2, 27⟩ true false).isSome = true ∧
    (berechtigt46 ⟨2008, 2, 26⟩ true false).isSome = false ∧
    (anzeigeRechtzeitig ⟨2008, 2, 27⟩ .beginnWeitere beispielTage beispielTage.aufnahme).isSome = true ∧
    (anzeigeRechtzeitig ⟨2008, 2, 26⟩ .beginnWeitere beispielTage beispielTage.aufnahme).isSome = false ∧
    (anzeigestand ⟨2008, 2, 27⟩ .beginnWeitere beispielTage none).isSome = true ∧
    (anzeigestand ⟨2008, 2, 26⟩ .beginnWeitere beispielTage none).isSome = false ∧
    (berechtigt46 ⟨2008, 2, 27⟩ false true).isSome = true ∧
    (berechtigt46 ⟨2008, 2, 26⟩ false true).isSome = false ∧
    (entspricht47 ⟨2008, 2, 27⟩ beispielLeiter).isSome = true ∧
    (entspricht47 ⟨2008, 2, 26⟩ beispielLeiter).isSome = false ∧
    (befreiung47 ⟨2008, 2, 27⟩ true false beispielLeiter).isSome = true ∧
    (befreiung47 ⟨2008, 2, 26⟩ true false beispielLeiter).isSome = false ∧
    (recht48 ⟨2002, 8, 1⟩ 18 none).isSome = true ∧
    (recht48 ⟨2002, 7, 31⟩ 18 none).isSome = false := by decide +kernel

end AustrianLawLean.GewO.Betriebsstaetten46
