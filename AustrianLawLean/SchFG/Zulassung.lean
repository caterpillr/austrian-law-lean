import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Zulassung von Fahrzeugen: Ausnahmen, Erlöschen, Rückstellung, Bescheinigung des Finanzamtes (Schifffahrtsgesetz 1997, §§ 101, 102 und 106 SchFG)

Fassung: RIS, Gesamtfassung des Schifffahrtsgesetzes (Gesetzesnummer `10012703`), Stand 25. Dezember 2026. § 101 (`NOR40208846`), § 102 (`NOR40208847`), § 106 (`NOR40208850`) (alle gültig ab 1. Dezember 2018). CC BY 4.0, Quelle:
Rechtsinformationssystem des Bundes (RIS).

Zitate (Wortlaut RIS):
* **§ 101 Abs 1 Z 3 bis 6:** „Ruderfahrzeuge mit einer Länge des Schiffskörpers bis zu 20 m, ausgenommen Fahrgastschiffe;“,
  „Segelfahrzeuge mit einer Länge des Schiffskörpers bis zu 10 m, ausgenommen Fahrgastschiffe;“, „Segelfahrzeuge ohne
  Aufbauten und Wohneinrichtungen mit einer Länge des Schiffskörpers bis zu 15 m, ausgenommen Fahrgastschiffe;“,
  „Motorfahrzeuge, die ausschließlich mit einem durch Akkumulatoren gespeisten elektrischen Maschinenantrieb mit einer
  Antriebsleistung von weniger als 4,4 kW ausgestattet sind, ausgenommen Fahrzeuge, die zur gewerbsmäßigen Personenbeförderung
  verwendet werden;“
* **§ 101 Abs 7:** „Die in Abs. 1 und 6 bezeichneten Fahrzeuge dürfen nur dann verwendet werden, wenn sie sich in einem
  fahrtauglichen Zustand gemäß § 107 befinden.“
* **§ 102 Abs 6 Z 1 und 2:** „die eine Länge von mehr als 7,5 m aufweisen und zur Personen- oder Güterbeförderung bestimmt sind“
  und „deren erste Inbetriebnahme im Zeitpunkt des Erwerbs nicht mehr als drei Monate zurückliegt oder die nicht mehr als 100
  Betriebsstunden auf dem Wasser zurückgelegt haben“
* **§ 106 Abs 3:** „ist im Falle des Erlöschens, ausgenommen im Fall des Erlöschens gemäß Abs. 1 Z 1, oder Widerrufes der
  Zulassung verpflichtet, binnen zwei Wochen die Zulassungsurkunde und gegebenenfalls das Gefahrgut-Zulassungszeugnis der
  Behörde zurückzustellen.“

## Geltungsbeginn

Die §§ 101, 102 und 106 in der Fassung ab 1. Dezember 2018 (BGBl. I Nr. 82/2018, § 158 Abs 14 nennt einzelne Änderungen). Für frühere
Zeiten sagt das Modell nichts.
**Örtlich:** vorausgesetzt ist ein Gewässer, auf dem der 6. Teil gilt (§ 99): nicht Bodensee und Rheinstrecken des § 1 Abs 4, und auf
sonstigen schiffbaren Privatgewässern nur gewerbsmäßige Schifffahrt, Vermietung oder andere gewerbliche Zwecke.

## Rechtsprechung

* VwGH 21. Juni 2017, Ra 2017/03/0058 (ECLI:AT:VWGH:2017:RA2017030058.L01, zur Schiffstechnikverordnung 2009 und zu § 106
  Abs 1 Z 1): Für die Verlängerung einer befristeten Zulassung genügt der bloße Antrag vor Ablauf nicht; die wiederkehrende
  Überprüfung muss vorher stattfinden. Die Verlängerung ist hier nicht modelliert.

Abgefragt am 25. Dezember 2026 (RIS, Rechtssätze zur Norm ‚SchFG‘): Justiz zu den §§ 6, 42, 76, 79, 85, 101, 106, 155 und 156 keine Treffer, zu § 117 ein Rechtssatz zu einer früheren Gliederung (RS0053060, § 117 Z 7, Frachtrecht); VwGH alle 16 Treffer angesehen. Entscheidungstexte und LVwG nicht abgefragt.

## Befunde

* **Die Ausnahme von der Zulassung entbindet nicht von der Fahrtauglichkeit (§ 101 Abs 7).**
* **Die Längengrenzen der Segelfahrzeuge hängen an den Aufbauten:** Bis 10 m sind sie mit und ohne Aufbauten
  ausgenommen, darüber bis 15 m nur ohne Aufbauten und Wohneinrichtungen.
* **Beim Erlöschen durch Zeitablauf ist die Urkunde nicht zurückzustellen.**

**Annahmen und Lesarten:** (0) `.ruder` und `.segel` sind nur Fahrzeuge mit ausschließlich Muskel- bzw. Windantrieb (§ 2 Z 8 und 9); ein Segelboot mit
mitgeführtem Motor ist ein Motorfahrzeug (Z 7). (1) Die Länge ist die des § 2 Z 15, in Zentimetern; die Antriebsleistung in Watt (‚weniger als 4,4
kW‘: unter 4400). (2) ‚Nicht mehr als drei Monate‘ wird vom Tag der ersten Inbetriebnahme gerechnet (Jahrestag im Monat,
§ 902 Abs 2 ABGB, Lesart). (3) Die Zweiwochenfrist des § 106 Abs 3 rechnet ab dem Tag des Erlöschens oder des Wirksamwerdens des
Widerrufs; ob sie sich auf einen Werktag verschiebt, wählt der Aufrufer (`regel`). (4) Vor dem 1. Dezember 2018 sagt
das Modell nichts.

## Nicht modelliert

* Die ausländisch zugelassenen Fahrzeuge (§ 101 Abs 1 Z 1 und 2, Abs 2 und 3), Probekennzeichen und Erprobung (§ 101 Abs 6, § 104),
  die Zulassung auf Antrag nach Abs 5, die Befristung und Auflagen (§ 102 Abs 2 bis 5, 7 bis 9) und die Urkunden (§ 103). Die
  Änderungsanzeigen (§ 105) stehen in `SchFG.Untersuchung`.
* Die Untersuchung (§§ 107, 108 und 110 bis 112; § 109 in `SchFG.Untersuchung`) und die Zuständigkeit (§ 113).
* Die Fahrtauglichkeit selbst (§ 107, Eingabe).
* Übergangsrecht und frühere Fassungen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 101 Abs 1 Z 3 bis 10, Abs 7, 102 Abs 6, 106 SchFG | `finanzamt_grenzen`, `widerruf_gruende`

namespace AustrianLawLean.SchFG.Zulassung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende (Regel Ende Fristkalender)

/-- Ab hier gelten die zitierten Fassungen der §§ 101, 102 und 106. -/
def gueltigAb : Datum := ⟨2018, 12, 1⟩

/-- Die Art des Fahrzeugs, soweit § 101 Abs 1 Z 3 bis 6 sie unterscheidet. -/
inductive Antrieb where
  | ruder
  | segel
  /-- Motorfahrzeug mit ausschließlich durch Akkumulatoren gespeistem elektrischem Antrieb. -/
  | elektroAkku
  | andererMotor
  deriving DecidableEq, Repr

/-- Die Tatsachen zu einem Fahrzeug, die § 101 Abs 1 Z 3 bis 10 verlangen. -/
structure Fahrzeug where
  antrieb : Antrieb
  /-- Länge des Schiffskörpers in Zentimetern (§ 2 Z 15). -/
  laengeCm : Nat
  /-- Fahrzeug, das zur Beförderung von mehr als zwölf Fahrgästen zugelassen ist (§ 2 Z 2). -/
  fahrgastschiff : Bool
  /-- Nur für Segelfahrzeuge: ohne Aufbauten und Wohneinrichtungen. -/
  ohneAufbauten : Bool
  /-- Antriebsleistung in Watt. -/
  leistungW : Nat
  gewerblichePersonenbefoerderung : Bool
  /-- Rettungs- oder sonstiges Beiboot eines Fahrzeugs (Z 7). -/
  beiboot : Bool
  /-- Ausschließlich Rennsportzwecke und gerade in einer behördlich bewilligten Veranstaltung samt Übungszeiten (Z 8). -/
  rennsportInVeranstaltung : Bool
  /-- Fahrzeug der Schifffahrtsaufsicht, des öffentlichen Sicherheitsdienstes, der Zollverwaltung oder des Bundesheeres
  (Z 9 und 10). -/
  behoerde : Bool
  deriving DecidableEq, Repr

/-- § 101 Abs 1 Z 3 bis 10 SchFG: Ist eine Zulassung wegen der Art des (inländischen) Fahrzeugs nicht erforderlich? `none` vor
dem 1. Dezember 2018. Die Ziffern 1 und 2 (ausländisch zugelassene Fahrzeuge) sind nicht erfasst. Geprüft sind nur Z 3 bis 10; die Z 1 und 2 nicht.
@key 10012703/p101/abs1/satz1
@key 10012703/p101/abs1/z3
@key 10012703/p101/abs1/z4
@key 10012703/p101/abs1/z5
@key 10012703/p101/abs1/z6
@key 10012703/p101/abs1/z7
@key 10012703/p101/abs1/z8
@key 10012703/p101/abs1/z9
@key 10012703/p101/abs1/z10 -/
def ausgenommen (stichtag : Datum) (f : Fahrzeug) : Option Bool :=
  if Datum.lt stichtag gueltigAb then none
  else some (
    (f.antrieb == .ruder && decide (f.laengeCm ≤ 2000) && !f.fahrgastschiff) ||
    (f.antrieb == .segel && decide (f.laengeCm ≤ 1000) && !f.fahrgastschiff) ||
    (f.antrieb == .segel && f.ohneAufbauten && decide (f.laengeCm ≤ 1500) && !f.fahrgastschiff) ||
    (f.antrieb == .elektroAkku && decide (f.leistungW < 4400) && !f.gewerblichePersonenbefoerderung) ||
    f.beiboot || f.rennsportInVeranstaltung || f.behoerde)

/-- Ein Fahrzeug ohne besonderes Merkmal. -/
def musterFahrzeug : Fahrzeug :=
  { antrieb := .andererMotor, laengeCm := 800, fahrgastschiff := false, ohneAufbauten := false, leistungW := 10000,
    gewerblichePersonenbefoerderung := false, beiboot := false, rennsportInVeranstaltung := false, behoerde := false }

/-- Beispiele zu den Grenzen der Ruderfahrzeuge (20 m) und des Elektroantriebs (unter 4,4 kW). -/
theorem ruder_elektro_grenzen :
    ausgenommen ⟨2026, 7, 1⟩ { musterFahrzeug with antrieb := .ruder, laengeCm := 2000 } = some true ∧
    ausgenommen ⟨2026, 7, 1⟩ { musterFahrzeug with antrieb := .ruder, laengeCm := 2001 } = some false ∧
    ausgenommen ⟨2026, 7, 1⟩ { musterFahrzeug with antrieb := .ruder, laengeCm := 500, fahrgastschiff := true } = some false ∧
    ausgenommen ⟨2026, 7, 1⟩ { musterFahrzeug with antrieb := .elektroAkku, leistungW := 4399 } = some true ∧
    ausgenommen ⟨2026, 7, 1⟩ { musterFahrzeug with antrieb := .elektroAkku, leistungW := 4400 } = some false ∧
    ausgenommen ⟨2026, 7, 1⟩
      { musterFahrzeug with antrieb := .elektroAkku, leistungW := 100, gewerblichePersonenbefoerderung := true } = some false ∧
    ausgenommen ⟨2026, 7, 1⟩ { musterFahrzeug with leistungW := 100 } = some false ∧
    ausgenommen ⟨2018, 11, 30⟩ { musterFahrzeug with behoerde := true } = none := by decide

/-- § 101 Abs 1 Z 4 und 5: Segelfahrzeuge bis 10 m sind ausgenommen, bis 15 m nur ohne Aufbauten und Wohneinrichtungen. (Ausgewiesen: folgt unmittelbar aus der Definition.) -/
theorem segel_grenzen :
    ausgenommen ⟨2026, 7, 1⟩ { musterFahrzeug with antrieb := .segel, laengeCm := 1000 } = some true ∧
    ausgenommen ⟨2026, 7, 1⟩ { musterFahrzeug with antrieb := .segel, laengeCm := 1001 } = some false ∧
    ausgenommen ⟨2026, 7, 1⟩ { musterFahrzeug with antrieb := .segel, laengeCm := 1001, ohneAufbauten := true } = some true ∧
    ausgenommen ⟨2026, 7, 1⟩ { musterFahrzeug with antrieb := .segel, laengeCm := 1500, ohneAufbauten := true } = some true ∧
    ausgenommen ⟨2026, 7, 1⟩ { musterFahrzeug with antrieb := .segel, laengeCm := 1501, ohneAufbauten := true } = some false := by
  decide

/-- § 101 Abs 7 (mit Abs 1): Darf ein nicht zulassungspflichtiges Fahrzeug verwendet werden? Nur, wenn es fahrtauglich ist;
der Text nennt damit eine notwendige Bedingung: ohne Fahrtauglichkeit `.nein`, mit ihr `.offen` (andere Regeln bleiben
unberührt). `none` vor dem 1. Dezember 2018 oder wenn das
Fahrzeug nach Z 3 bis 10 nicht ausgenommen ist.
@key 10012703/p101/abs7 -/
def ohneZulassungVerwendbar (stichtag : Datum) (f : Fahrzeug) (fahrtauglich : Bool) : Option Wertung :=
  match ausgenommen stichtag f with
  | some true => some (if fahrtauglich then .offen else .nein)
  | _ => none

/-- § 101 Abs 7: Ein ausgenommenes Fahrzeug, das nicht fahrtauglich ist, darf nicht verwendet werden. (Ausgewiesen: folgt
unmittelbar aus der Definition.) -/
theorem schfg_nicht_fahrtauglich_nein (s : Datum) (f : Fahrzeug) (h : ausgenommen s f = some true) :
    ohneZulassungVerwendbar s f false = some .nein := by
  simp [ohneZulassungVerwendbar, h]

/-- Beispiel zum Satz und der andere Ausgang. -/
example : ohneZulassungVerwendbar ⟨2026, 7, 1⟩ { musterFahrzeug with behoerde := true } false = some .nein :=
  schfg_nicht_fahrtauglich_nein _ _ (by decide)
example : ohneZulassungVerwendbar ⟨2026, 7, 1⟩ { musterFahrzeug with behoerde := true } true = some .offen ∧
    ohneZulassungVerwendbar ⟨2026, 7, 1⟩ musterFahrzeug true = none := by decide

/-- § 102 Abs 6 SchFG: Braucht die erstmalige Zulassung die Bescheinigung des Finanzamtes? Länge über 7,5 m und zur Personen- oder
Güterbeförderung bestimmt (Z 1), erste Inbetriebnahme beim Erwerb höchstens drei Monate alt oder höchstens 100 Betriebsstunden
(Z 2) und aus einem anderen EU-Mitgliedstaat erworben (Z 3). `none` vor dem 1. Dezember 2018.
@key 10012703/p102/abs6 -/
def finanzamtBescheinigungNoetig (antragstag : Datum) (laengeCm : Nat) (befoerderung : Bool) (inbetriebnahme erwerb : Datum)
    (betriebsstunden : Nat) (ausEuStaat : Bool) : Option Bool :=
  if Datum.lt antragstag gueltigAb then none
  else some (decide (750 < laengeCm) && befoerderung &&
    (Datum.le erwerb (inbetriebnahme.plusMonate 3) || decide (betriebsstunden ≤ 100)) && ausEuStaat)

/-- Beispiele zu den Grenzen 7,5 m, drei Monate und 100 Betriebsstunden. -/
theorem finanzamt_grenzen :
    finanzamtBescheinigungNoetig ⟨2026, 7, 1⟩ 751 true ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ 200 true = some true ∧
    finanzamtBescheinigungNoetig ⟨2026, 7, 1⟩ 750 true ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ 200 true = some false ∧
    finanzamtBescheinigungNoetig ⟨2026, 7, 1⟩ 751 true ⟨2026, 3, 1⟩ ⟨2026, 6, 2⟩ 200 true = some false ∧
    finanzamtBescheinigungNoetig ⟨2026, 7, 1⟩ 751 true ⟨2025, 1, 1⟩ ⟨2026, 6, 2⟩ 100 true = some true ∧
    finanzamtBescheinigungNoetig ⟨2026, 7, 1⟩ 751 true ⟨2025, 1, 1⟩ ⟨2026, 6, 2⟩ 101 true = some false ∧
    finanzamtBescheinigungNoetig ⟨2026, 7, 1⟩ 751 false ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ 0 true = some false ∧
    finanzamtBescheinigungNoetig ⟨2026, 7, 1⟩ 751 true ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ 0 false = some false ∧
    finanzamtBescheinigungNoetig ⟨2018, 11, 30⟩ 751 true ⟨2018, 3, 1⟩ ⟨2018, 6, 1⟩ 0 true = none := by decide

/-- Die Gründe des Erlöschens nach § 106 Abs 1 und des Widerrufs nach Abs 2. -/
inductive Ende106 where
  /-- § 106 Abs 1 Z 1. -/
  | zeitablauf
  /-- Z 2. -/
  | zuruecklegung
  /-- Z 3. -/
  | verlustVerfuegung
  /-- Z 4 (rechtskräftige Beendigung des Verlassenschaftsverfahrens). -/
  | tod
  /-- Z 5. -/
  | erloeschenRechtspersoenlichkeit
  /-- Z 6 (Unionszeugnis eines anderen Staates oder andere anerkannte Zulassung). -/
  | neueZulassung
  /-- Widerruf mit Bescheid nach Abs 2 Z 1 bis 4. -/
  | widerruf
  deriving DecidableEq, Repr

/-- § 106 Abs 2 SchFG: Die vier Gründe, aus denen die Zulassung zu widerrufen ist. -/
structure Widerrufsgruende where
  /-- Z 1: wiederholte Nichteinhaltung der Vorschreibungen nach § 102 Abs 4. -/
  wiederholtVorschreibungen102 : Bool
  /-- Z 2: Nichteinhaltung der Vorschreibungen nach § 109 Abs 4. -/
  vorschreibungen109 : Bool
  /-- Z 3: dauernde Fahruntauglichkeit (§ 109 Abs 5). -/
  dauerndUntauglich : Bool
  /-- Z 4: wiederholt der Aufforderung zur Vorführung zu einer Untersuchung von Amts wegen nicht gefolgt. -/
  wiederholtNichtVorgefuehrt : Bool
  deriving DecidableEq, Repr

/-- § 106 Abs 2: Ist zu widerrufen? Jeder der vier Gründe genügt („ist mit Bescheid zu widerrufen“). `none` vor dem 1. Dezember
2018.
@key 10012703/p106/abs2 -/
def zuWiderrufen (tag : Datum) (g : Widerrufsgruende) : Option Bool :=
  if Datum.lt tag gueltigAb then none
  else some (g.wiederholtVorschreibungen102 || g.vorschreibungen109 || g.dauerndUntauglich || g.wiederholtNichtVorgefuehrt)

/-- Beispiele: jeder Grund allein genügt, ohne Grund nicht. -/
theorem widerruf_gruende :
    zuWiderrufen ⟨2026, 7, 1⟩ ⟨true, false, false, false⟩ = some true ∧
    zuWiderrufen ⟨2026, 7, 1⟩ ⟨false, true, false, false⟩ = some true ∧
    zuWiderrufen ⟨2026, 7, 1⟩ ⟨false, false, true, false⟩ = some true ∧
    zuWiderrufen ⟨2026, 7, 1⟩ ⟨false, false, false, true⟩ = some true ∧
    zuWiderrufen ⟨2026, 7, 1⟩ ⟨false, false, false, false⟩ = some false ∧
    zuWiderrufen ⟨2018, 11, 30⟩ ⟨true, true, true, true⟩ = none := by decide

/-- § 106 Abs 3 SchFG: letzter Tag der Rückstellung der Zulassungsurkunde; `some none`: keine Rückstellungspflicht (Zeitablauf);
`none` vor dem 1. Dezember 2018.
@key 10012703/p106/abs3 -/
def rueckstellungBis (ereignis : Datum) (grund : Ende106) (regel : Regel) (kalender : Fristkalender) : Option (Option Ende) :=
  if Datum.lt ereignis gueltigAb then none
  else if grund = .zeitablauf then some none
  else some (some (regel.ende kalender (Datum.plusTage ereignis 14).toTag))

/-- Beim Erlöschen durch Zeitablauf besteht keine Rückstellungspflicht, bei jedem anderen Ende schon. (Ausgewiesen: folgt unmittelbar aus der Definition.) -/
theorem zeitablauf_keine_rueckgabe (e : Datum) (g : Ende106) (r : Regel) (k : Fristkalender)
    (he : Datum.lt e gueltigAb = false) : rueckstellungBis e g r k = some none ↔ g = .zeitablauf := by
  unfold rueckstellungBis
  rw [he]
  cases g <;> simp

/-- Beispiel zum Satz. -/
example := zeitablauf_keine_rueckgabe ⟨2026, 7, 4⟩ .widerruf .keine {} (by decide)

/-- Beispiele: ohne Verschiebung der vierzehnte Tag, mit Art 5 EuFrÜb der Montag nach einem Samstag; Zeitablauf; Tag vor der
Fassung. -/
theorem rueckstellung_ende :
    rueckstellungBis ⟨2026, 7, 4⟩ .widerruf .keine {} = some (some (.am (Datum.toTag ⟨2026, 7, 18⟩))) ∧
    rueckstellungBis ⟨2026, 7, 4⟩ .zuruecklegung .art5 {} = some (some (.am (Datum.toTag ⟨2026, 7, 20⟩))) ∧
    rueckstellungBis ⟨2026, 7, 4⟩ .zeitablauf .keine {} = some none ∧
    rueckstellungBis ⟨2018, 11, 30⟩ .widerruf .keine {} = none := by decide

/-! ### Bewusst offen gelassene Stellen

* @nicht-modelliert p101/abs1/z1: im Ausland zugelassene Fahrzeuge; die Voraussetzungen (Abs 2) sind nicht modelliert.
* @nicht-modelliert p101/abs1/z2: im Ausland zugelassene Sportfahrzeuge; die Voraussetzungen (Abs 3) sind nicht modelliert.
* @nicht-modelliert p101/abs2: Offene Lücke: Zusatzvoraussetzungen für im Ausland zugelassene Fahrzeuge nach Abs 1 Z 1
* @nicht-modelliert p101/abs3: Offene Lücke: Zusatzvoraussetzungen für ausländische Sportfahrzeuge nach Abs 1 Z 2, mit der Frist von drei Monaten
* @nicht-modelliert p101/abs5: Offene Lücke: Zulassung auf Antrag trotz Ausnahme, Waterbikes
* @nicht-modelliert p101/abs6: Offene Lücke: Verwendung zur Erprobung oder Überstellung mit Probekennzeichen
* @nicht-modelliert p102/abs1: Antrag und Bindung an Person und Fahrzeug, Verfahren
* @nicht-modelliert p102/abs2: Offene Lücke: Nachweis der Fahrtauglichkeit als Voraussetzung
* @nicht-modelliert p102/abs3: Offene Lücke: Befristung und Verlängerung
* @nicht-modelliert p102/abs4: Ermessen der Behörde zu Auflagen und Einschränkungen
* @nicht-modelliert p102/abs5: Verordnungsermächtigung
* @nicht-modelliert p102/abs7: Offene Lücke: bevollmächtigter Vertreter im Inland, Ausnahme für Sportfahrzeuge unter 20 m
* @nicht-modelliert p102/abs8: Offene Lücke: Verbot der Doppelzulassung
* @nicht-modelliert p102/abs9: Offene Lücke: Nachweis der Antragsberechtigung
* @nicht-modelliert p106/abs1: Offene Lücke: Erlöschensgründe; das Modell nimmt den Grund als Eingabe nur für die Rückstellung nach Abs 3
-/

end AustrianLawLean.SchFG.Zulassung
