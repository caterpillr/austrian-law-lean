import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Wiener Wohn- und Pflegeheimgesetz (WWPG): Bewohnerrechte, Bewohnervertretung, Statistikbericht, Geschenkverbot (§§ 4, 5, 6, 17, 19, 27)

Fassung: RIS, Landesrecht Wien, Fassung vom 25. Dezember 2026 (CC BY 4.0). Gesetzesnummer `20000277`, StF LGBl Nr 15/2005.
Dokumentnummern: § 4 `LWI40005157`, § 5 `LWI40005158`, § 6 `LWI40005159`, § 17 `LWI40012846`, § 19 `LWI40005172`, § 27 `LWI40005180`.

Zitate (wörtlich nach dem RIS-Text):
* **§ 4 Abs 2 Z 19 WWPG:** „Recht auf Abhaltung von Bewohnerversammlungen und Wahlen von Bewohnervertretern (bei Heimen ab 50 Personen)“
* **§ 5 Abs 1 WWPG:** „Träger von Heimen für mehr als 50 Bewohner haben zur Sicherstellung der Rechte der Bewohner eine Bewohnerservicestelle einzurichten.“
* **§ 5 Abs 1 WWPG:** „Die mit der Wahrnehmung der Aufgaben der Direktion betraute Person und deren Stellvertreter dürfen der Bewohnerservicestelle nicht angehören.“
* **§ 5 Abs 3 WWPG:** „Die mit der Wahrnehmung der Aufgaben der Direktion betraute Person hat sich zumindest monatlich bei der Bewohnerservicestelle über die Anliegen der Bewohner zu informieren.“
* **§ 5 Abs 5 WWPG:** „in geheimer Wahl in einem Heim für jeweils 50 Bewohner eine Bewohnervertreterin oder ein Bewohnervertreter aus dem Kreis der Bewohner für zwei Jahre gewählt wird“
* **§ 6 WWPG:** „Kann sich eine Bewohnerin oder ein Bewohner bei Beendigung des Heimaufenthalts nicht selbst versorgen und ist auch keine andere Betreuung und Pflege sichergestellt, hat sich der Heimträger, nachdem er von der beabsichtigten Beendigung des Heimaufenthalts Kenntnis erlangt hat, umgehend an den nach § 34 Wiener Sozialhilfegesetz – WSHG zuständigen Sozialhilfeträger zu wenden“
* **§ 17 Abs 6 WWPG:** „Der Heimträger hat die Dokumentation über eine Bewohnerin oder einen Bewohner zehn Jahre nach Beendigung des Heimaufenthalts aufzubewahren.“
* **§ 19 Abs 1 WWPG:** „Der Heimträger hat dem Magistrat jährlich bis spätestens Ende Februar des Folgejahres einen Statistikbericht über das vorangegangene Betriebsjahr vorzulegen.“
* **§ 27 Abs 2 WWPG:** „Dies gilt nicht für Zuwendungen, die mittels gerichtlich oder notariell beglaubigter Dokumente für wohltätige oder gemeinnützige Zwecke gewährt werden und für Zuwendungen von geringem materiellen Wert.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Annahmen (Lesarten):
(1) ‚Für jeweils 50 Bewohner‘: Ob angebrochene Fünfziger einen Vertreter geben, sagt der Text nicht. Abgerundet und aufgerundet
    werden beide gerechnet; wo sie verschieden sind, ist die Zahl offen (`vertreterZahl`).
(2) ‚Ende Februar des Folgejahres‘ ist der letzte Februartag, in Schaltjahren der 29. Ob er sich an einem freien Tag
    verschiebt, sagt das Gesetz nicht; das Modell gibt nur den rechnerischen Tag.
(4) ‚Zumindest monatlich‘ (§ 5 Abs 3) heißt hier höchstens ein Monat Abstand zur letzten Information (Lesart; möglich wäre
    auch einmal je Kalendermonat).
(3) Der Wert ‚gering‘ ist eine Wertung.

## Geltungsbeginn

Das Gesetz (LGBl Nr 15/2005) trat drei Monate nach der Kundmachung in Kraft (§ 33 Abs 1); die Dokumente der zitierten §§ führt
das RIS ab dem 1. Jänner 2014. Frühere Fassungen sind nicht geprüft; die Funktionen mit Datum antworten davor nicht.

## Rechtsprechung

Abfrage (RIS, 25. 12. 2026): ‚Wiener Wohn- und Pflegeheimgesetz‘ und ‚WWPG‘, VwGH (Entscheidungstexte, drei Treffer) und
LVwG (ein Treffer, zum Apothekengesetz). Einschlägig:
VwGH 27. Juni 2017, Ra 2015/10/0118 (ECLI:AT:VWGH:2017:RA2015100118.L00), zu § 4 Abs 1, Abs 2 Z 1 und § 31 Abs 2 Z 5 WWPG,
tragend: Wird das Recht einer Bewohnerin auf fachgerechte Pflege im Einzelfall nicht beachtet, folgt daraus allein noch nicht,
dass der Heimträger seine Pflicht zur organisatorischen Vorsorge nach § 4 Abs 1 verletzt hat.
Die Entscheidung betrifft die Strafe (siehe `WrWWPG.Strafen`); zu den übrigen hier gerechneten Bestimmungen gab die Abfrage
keine Entscheidung.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 4 Abs 2 Z 19 gibt das Recht auf Versammlungen und Wahlen ‚bei Heimen ab 50 Personen‘; § 5 Abs 1 richtet die
  Bewohnerservicestelle für Heime ‚für mehr als 50 Bewohner‘ ein, und § 5 Abs 5 nennt für die Wahl keine Untergrenze. Bei genau
  50 Personen gibt es nach Z 19 das Versammlungsrecht, aber keine Servicestelle (`genau_fuenfzig`).

## Befunde

* **Genau 50 Plätze (`genau_fuenfzig`):** Versammlungsrecht ja, Servicestelle nein.
* **Bewohnervertreter:** Bei vollen Fünfzigern ist die Zahl bestimmt, dazwischen offen (`vertreter_zwischen_offen`, an Beispielen).
* **Ende Februar (`statistik_schaltjahr`):** 2028 endet die Frist am 29. Februar.

## Nicht modelliert

Die einzelnen Rechte des § 4 Abs 2 (Katalog von Ansprüchen ohne Zahl), § 4 Abs 1, 3 und 4, § 5 Abs 2, 4, 6 und 7, § 17 außer
Abs 6 und § 30. Die Anzeigen stehen in `WrWWPG.Anzeige`, die Strafen in `WrWWPG.Strafen`, §§ 7 bis 15 in
`WrWWPG.Konzepte` und `WrWWPG.Personal`, §§ 21, 25 und 26 in `WrWWPG.Betriebspflichten`, §§ 24, 28
und 29 in `WrWWPG.Aufsicht`; § 16 (bauliche Grundsätze, darunter bis zu
Vierbettzimmer), § 18 (Qualitätsarbeit ohne Zahl) und § 20 (Fortbildung, Supervision) sind nicht gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4 Abs 2 Z 19, 5, 6, 17 Abs 6, 19 Abs 1, 27 WWPG (Landesrecht Wien) | `genau_fuenfzig`, `vertreter_zwischen_offen`, `statistik_schaltjahr`, `vermoegen_annahme_ausnahmen`

namespace AustrianLawLean.WrWWPG.Bewohner

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder ofBool)

/-! ## Geltungsbeginn -/

/-- Ab diesem Tag führt das RIS die Dokumente; frühere Fassungen sind nicht geprüft. -/
def giltAb : Datum := ⟨2014, 1, 1⟩

/-! ## Servicestelle und Versammlung (§ 4 Abs 2 Z 19, § 5 Abs 1) -/

/-- § 5 Abs 1: Heime für mehr als 50 Bewohner richten eine Bewohnerservicestelle ein. -/
def servicestelleSchwelle (bewohner : Nat) : Bool := decide (50 < bewohner)

/-- § 4 Abs 2 Z 19: Recht auf Versammlungen und Wahlen in Heimen ab 50 Personen. -/
def versammlungsSchwelle (personen : Nat) : Bool := decide (50 ≤ personen)

/-- § 5 Abs 1 am `stichtag`: `none` vor 2014. -/
def servicestelleNoetig (stichtag : Datum) (bewohner : Nat) : Option Bool :=
  if Datum.lt stichtag giltAb then none else some (servicestelleSchwelle bewohner)

/-- § 4 Abs 2 Z 19 am `stichtag`: ab 50 Personen ja; darunter offen, weil Abs 2 „insbesondere“ aufzählt und § 5 Abs 5 keine
    Untergrenze nennt. `none` vor 2014. -/
def versammlungsrecht (stichtag : Datum) (personen : Nat) : Option Wertung :=
  if Datum.lt stichtag giltAb then none else some (if versammlungsSchwelle personen then .ja else .offen)

example : servicestelleNoetig ⟨2013, 12, 31⟩ 80 = none ∧ servicestelleNoetig ⟨2014, 1, 1⟩ 80 = some true ∧
    versammlungsrecht ⟨2026, 1, 1⟩ 50 = some .ja ∧ versammlungsrecht ⟨2026, 1, 1⟩ 49 = some .offen := by decide +kernel

/-- **Die Schwellen laufen auseinander:** Bei genau 50 gibt es das Versammlungsrecht, aber keine Servicestelle; bei 49 nichts, ab 51
    beides. -/
theorem genau_fuenfzig :
    (versammlungsSchwelle 50, servicestelleSchwelle 50) = (true, false) ∧
      (versammlungsSchwelle 49, servicestelleSchwelle 49) = (false, false) ∧
      (versammlungsSchwelle 51, servicestelleSchwelle 51) = (true, true) := by decide

/-- § 5 Abs 1 Satz 4: Darf eine Person der Bewohnerservicestelle angehören? Wer die Direktion innehat oder diese vertritt, nicht. -/
def darfServicestelleAngehoeren (direktionOderVertretung : Bool) : Bool := !direktionOderVertretung

example : darfServicestelleAngehoeren true = false ∧ darfServicestelleAngehoeren false = true := by decide

/-- § 5 Abs 3: Die Direktion informiert sich mindestens monatlich: Liegt `heute` höchstens einen Monat nach der letzten
    Information `letzte`? -/
def informationGenuegt (letzte heute : Datum) : Bool := Datum.le heute (letzte.plusMonate 1)

example : informationGenuegt ⟨2026, 3, 10⟩ ⟨2026, 4, 10⟩ = true ∧ informationGenuegt ⟨2026, 3, 10⟩ ⟨2026, 4, 11⟩ = false := by
  decide +kernel

/-! ## Bewohnervertreter (§ 5 Abs 5) -/

/-- § 5 Abs 5 (Annahme 1): Zahl der Bewohnervertreter, wo beide Lesarten übereinstimmen, sonst `none`. -/
def vertreterZahl (bewohner : Nat) : Option Nat :=
  if bewohner % 50 = 0 then some (bewohner / 50) else none

/-- **Zwischenwerte offen:** 75 Bewohner geben nach der einen Lesart einen, nach der anderen zwei Vertreter. -/
theorem vertreter_zwischen_offen :
    vertreterZahl 50 = some 1 ∧ vertreterZahl 100 = some 2 ∧ vertreterZahl 75 = none ∧ vertreterZahl 49 = none ∧
      vertreterZahl 0 = some 0 := by decide

/-- § 5 Abs 5: Die Amtsdauer ist zwei Jahre. -/
def vertreterAmtsEnde (wahl : Datum) : Datum := wahl.plusJahre 2

example : vertreterAmtsEnde ⟨2026, 3, 1⟩ = ⟨2028, 3, 1⟩ := by decide +kernel

/-! ## Beendigung des Heimaufenthalts (§ 6) -/

/-- § 6: Der Heimträger muss sich an den Sozialhilfeträger wenden, wenn die Person sich nicht selbst versorgen kann, keine andere
    Betreuung sichergestellt ist und er von der beabsichtigten Beendigung weiß. -/
def meldungAnSozialhilfe (kannSichVersorgen andereBetreuung kenntnis : Wertung) : Wertung :=
  und (Wertung.nicht kannSichVersorgen) (und (Wertung.nicht andereBetreuung) kenntnis)

/-- **Nur wenn alles zusammenkommt:** Wer sich selbst versorgt oder anders betreut wird, löst nichts aus. -/
theorem meldung_nur_ohne_versorgung (a k : Wertung) : meldungAnSozialhilfe .ja a k = .nein := by
  cases a <;> cases k <;> rfl

example : meldungAnSozialhilfe .nein .nein .ja = .ja ∧ meldungAnSozialhilfe .nein .ja .ja = .nein ∧
    meldungAnSozialhilfe .nein .nein .nein = .nein ∧ meldungAnSozialhilfe .offen .nein .ja = .offen := by decide

/-! ## Statistikbericht (§ 19 Abs 1) -/

/-- § 19 Abs 1: Letzter Tag der Frist für den Bericht über das Betriebsjahr `jahr` (Annahme 2). -/
def statistikEnde (jahr : Nat) : Datum := ⟨jahr + 1, 2, if Datum.schaltjahr (jahr + 1) then 29 else 28⟩

/-- **Schaltjahr:** Der Bericht über 2027 ist bis 29. Februar 2028 vorzulegen, der über 2026 bis 28. Februar 2027. -/
theorem statistik_schaltjahr :
    statistikEnde 2027 = ⟨2028, 2, 29⟩ ∧ statistikEnde 2026 = ⟨2027, 2, 28⟩ ∧ statistikEnde 2099 = ⟨2100, 2, 28⟩ := by
  decide +kernel

/-! ## Dokumentation (§ 17 Abs 6) -/

/-- § 17 Abs 6: Ist die Dokumentation am `tag` noch aufzubewahren? Zehn Jahre nach Beendigung des Heimaufenthalts `ende`, der
    zehnte Jahrestag eingeschlossen (Lesart). `none` für ein Ende vor 2014. -/
def dokumentationAufzubewahren (ende tag : Datum) : Option Bool :=
  if Datum.lt ende giltAb then none else some (Datum.le tag (ende.plusJahre 10))

/-- **Zehn Jahre:** Nach einem Ende am 1. März 2026 noch am 1. März 2036, am 2. März nicht mehr. -/
theorem dokumentation_zehn_jahre :
    dokumentationAufzubewahren ⟨2026, 3, 1⟩ ⟨2036, 3, 1⟩ = some true ∧
      dokumentationAufzubewahren ⟨2026, 3, 1⟩ ⟨2036, 3, 2⟩ = some false ∧
      dokumentationAufzubewahren ⟨2013, 3, 1⟩ ⟨2020, 1, 1⟩ = none := by decide +kernel

/-! ## Vermögen (§ 27) -/

/-- § 27 Abs 1 und 2: Darf der Heimträger oder eine im Heim tätige Person etwas über das Entgelt hinaus annehmen? Ja bei geringem
    Wert (`gering`, Wertung) oder bei beglaubigten Dokumenten (`beglaubigt`, gerichtlich oder notariell) für wohltätige oder
    gemeinnützige Zwecke (`zweck`). Sonst nein (§ 27 Abs 1). -/
def vermoegenAnnehmen (gering : Wertung) (beglaubigt : Bool) (zweck : Wertung) : Wertung :=
  oder gering (und (ofBool beglaubigt) zweck)

/-- **Die Ausnahmen sind zwei:** geringer Wert, oder Form und Zweck zusammen. -/
theorem vermoegen_annahme_ausnahmen :
    vermoegenAnnehmen .ja false .nein = .ja ∧ vermoegenAnnehmen .nein true .ja = .ja ∧
      vermoegenAnnehmen .nein true .nein = .nein ∧ vermoegenAnnehmen .nein false .ja = .nein := by decide

end AustrianLawLean.WrWWPG.Bewohner
