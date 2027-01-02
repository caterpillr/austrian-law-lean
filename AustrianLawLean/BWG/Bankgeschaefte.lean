import AustrianLawLean.Grundlagen.Datum

/-!
# Bankgeschäfte und Konzessionspflicht (§§ 1, 4 BWG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Bankwesengesetz (BWG), Gesetzesnummer `10004827`:
§ 1 (`NOR40263584`, geltend bis 31. 12. 2027), § 4 (`NOR40281342`).

**Zwei Fassungen von § 1.** Die im RIS kundgemachte Fassung ab 1. Jänner 2028 (`NOR40280866`, BGBl. I Nr. 88/2026, Art 14 Z 1)
hebt § 1 Abs 1 Z 21 BWG (Betriebliches Vorsorgekassengeschäft) auf; alles andere im Katalog bleibt gleich (Abfrage mit
`--datum 2028-02-01`, Vergleich der beiden Texte). Das Modul rechnet beide (`Fassung.stand2026`, `Fassung.ab2028`). § 4 hat keine
spätere Fassung (Abfrage mit `--datum 2029-06-01`: `NOR40281342`).

Zitate:
* **§ 1 Abs 1 BWG (Einleitung, Fassung bis 31. 12. 2027):** „Ein Kreditinstitut ist, wer auf Grund der §§ 4 oder 103 Z 5 dieses
  Bundesgesetzes oder besonderer bundesgesetzlicher Regelungen berechtigt ist, Bankgeschäfte zu betreiben. Bankgeschäfte sind die
  folgenden Tätigkeiten, soweit sie gewerblich durchgeführt werden: 1. Die Entgegennahme fremder Gelder zur Verwaltung oder als
  Einlage (Einlagengeschäft); 2. die Durchführung des bargeldlosen Zahlungsverkehrs und des Abrechnungsverkehrs in laufender
  Rechnung für andere (Girogeschäft); 3. der Abschluß von Geldkreditverträgen und die Gewährung von Gelddarlehen (Kreditgeschäft);
  […] 5. die Verwahrung und Verwaltung von Wertpapieren für andere (Depotgeschäft); 6. die Ausgabe und Verwaltung von Zahlungsmitteln
  wie Kreditkarten, Bankschecks und Reiseschecks, wobei die Laufzeit der Kreditierung bei Kreditkarten nicht beschränkt ist; […] 21.
  die Hereinnahme und Veranlagung von Abfertigungsbeiträgen und Selbständigenvorsorgebeiträgen (Betriebliches Vorsorgekassengeschäft);
  22. der schaltermäßige Ankauf von ausländischen Zahlungsmitteln […] (Wechselstubengeschäft);“.
* **§ 1 Abs 1 Z 21 BWG, Fassung ab 1. 1. 2028 (`NOR40280866`):** „(Anm.: Z 21 aufgehoben durch Art. 14 Z 1, BGBl. I Nr. 88/2026)“.
* **§ 1 Abs 3 BWG (Auszug):** „Kreditinstitute, die eine Konzession gemäß Abs. 1 Z 1 und Z 3 oder gemäß Abs. 1 Z 2 haben, sind zur
  Durchführung der in § 1 Abs. 2 Z 1 bis 5, 7 und 8 ZaDiG 2018 genannten Zahlungsdienste berechtigt und Kreditinstitute, die eine
  Konzession gemäß Abs. 1 Z 6 haben, sind zur Durchführung der in § 1 Abs. 2 Z 5 ZaDiG 2018 genannten Zahlungsdienste berechtigt.
  Kreditinstitute, die eine Konzession gemäß Abs. 1 Z 1 und 3 oder gemäß Abs. 1 Z 2 oder Z 6 haben, sind zur Ausgabe von E-Geld gemäß
  § 1 Abs. 1 E-Geldgesetz 2010 berechtigt.“
* **§ 4 Abs 1 BWG:** „Der Betrieb der in § 1 Abs. 1 genannten Geschäfte bedarf der Konzession der Finanzmarktaufsichtsbehörde (FMA).
  Sofern der Betrieb dieser Geschäfte durch eine Konzession gemäß § 3 WAG 2018 abgedeckt wird, ist die Erteilung einer Konzession
  gemäß dem ersten Satz jedoch nicht zulässig, es sei denn, das Unternehmen erfüllt die Voraussetzungen gemäß Art. 4 Abs. 1 Nr. 1
  Buchstabe b der Verordnung (EU) Nr. 575/2013.“
* **§ 4 Abs 1a BWG (Auszug):** „Die in Abs. 1 genannten Unternehmen gemäß Art. 4 Abs. 1 Nr. 1 Buchstabe b der Verordnung (EU)
  Nr. 575/2013 haben einen Antrag auf Konzessionierung als Kreditinstitut gemäß Abs. 1 erster Satz spätestens dann zu stellen, wenn 1.
  der über einen Zeitraum von zwölf aufeinanderfolgenden Monaten berechnete Monatsdurchschnitt der gesamten Vermögenswerte des
  Unternehmens 30 Milliarden Euro entspricht oder überschreitet oder 2. der über einen Zeitraum von zwölf aufeinanderfolgenden Monaten
  berechnete Monatsdurchschnitt der gesamten Vermögenswerte unter 30 Milliarden Euro liegt und das Unternehmen zu einer Gruppe gehört,
  in der der Gesamtwert der konsolidierten Bilanzsumme […] 30 Milliarden Euro entspricht oder überschreitet, […].“
* **§ 4 Abs 2 BWG (Satz 1 und 2):** „Die Konzession ist bei sonstiger Nichtigkeit schriftlich zu erteilen; sie kann mit entsprechenden
  Bedingungen und Auflagen versehen werden, auch nur auf einzelne oder mehrere der Geschäfte des § 1 Abs. 1 lauten und Teile von
  einzelnen Bankgeschäften aus dem Konzessionsumfang ausnehmen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "BWG §4" --gericht Vwgh --text` (13 Treffer, die ersten fünf Rechtssätze gelesen), `"BWG §1" --gericht Justiz` (15 Treffer, die
ersten drei gelesen: zu Stop-Loss-Aufträgen und Depotgeschäft, nicht zum Konzessionsumfang).
* **VwGH 2014/02/0004 (ECLI:AT:VWGH:2014:2014020004.X01):** »Bei dem Delikt der Übertretung der § 98 Abs 1 BWG 1993 iVm § 4 Abs 1 und § 1
  Abs 1 Z 1 BWG 1993 handelt es sich demnach um ein Dauerdelikt.« Die Strafbarkeit des Einlagengeschäfts ohne Konzession endet also
  nicht mit dem Eingang der Gelder; das Modell rechnet keine Strafbarkeit (`Lage.konzessionFehlt` nennt nur, dass die Konzession fehlt).

## Befunde

* **Konzession je Geschäft (`ohne_konzession_nicht_zulaessig`):** Wer ein Bankgeschäft gewerblich betreibt und dafür keine Konzession hat, bei dem
  fehlt die Konzession; nicht gewerbliche Tätigkeiten sind keine Bankgeschäfte im Sinne des § 1 (`nicht_gewerblich_kein_bankgeschaeft`).
  Eine Konzession kann sich auf einzelne Geschäfte beschränken (§ 4 Abs 2): Wer nur das Einlagengeschäft darf, darf nicht das Kreditgeschäft
  (`beispiel_konzessionsumfang`).
* **Girokonto und Zahlungsdienste (`zahlungsdienste_ohne_z2_braucht_z1_und_z3`, `egeld_wie_kartenzahlung`):** Zahlungsdienste (Überweisung, Lastschrift, Einzahlung
  und Auszahlung am Konto) darf ein Kreditinstitut mit Konzession für das Girogeschäft (Z 2) oder für Einlagen- und Kreditgeschäft zusammen (Z 1 und Z 3);
  nur Einlagen oder nur Kredit genügt nicht (`beispiel_zahlungsdienste`). Wer nur Zahlungsmittel ausgibt (Z 6), darf nur die Zahlungsdienste der Z 5 des
  § 1 Abs 2 ZaDiG 2018 erbringen. E-Geld darf ausgeben, wer diese Zahlungsdienste erbringen darf oder Z 6 hat.
* **Zwei Fassungen (`vorsorgekasse_fassungen_verschieden`, `andere_geschaefte_gleich`):** Bis 31. Dezember 2027 ist das Betriebliche Vorsorgekassengeschäft ein Bankgeschäft
  (Z 21); ab 1. Jänner 2028 steht es nicht mehr im Katalog. Das BWG regelt es dann nicht (`Lage.nichtImKatalog`), das heißt nicht „erlaubt“: Ob und
  wie es dann geregelt ist, sagt dieses Modul nicht. Alle anderen Bankgeschäfte sind in beiden Fassungen gleich.
* **Schwelle von 30 Milliarden Euro (`antrag_ab_30_milliarden`):** Wertpapierfirmen im Sinn des Art 4 Abs 1 Nr 1 Buchstabe b CRR müssen den Konzessionsantrag
  als Kreditinstitut stellen, wenn die Vermögenswerte im Zwölfmonatsdurchschnitt 30 Milliarden Euro erreichen oder überschreiten, oder wenn das
  Unternehmen unter der Schwelle liegt und zu einer Gruppe gehört, deren einschlägige Unternehmen (einzeln unter der Schwelle, mit Eigenhandel oder Übernahme von Emissionen) zusammen die Schwelle erreichen
  (im Modell: Zahl der Gruppe oder des Unternehmens reicht; wie die Gruppenzahl entsteht, gibt der Aufrufer an).
* **Ausgewiesen:** `ohne_konzession_nicht_zulaessig`, `nicht_gewerblich_kein_bankgeschaeft`, `vorsorgekasse_fassungen_verschieden`, `andere_geschaefte_gleich`, `vorsorgekasse_ab_2028` und `egeld_wie_kartenzahlung` entfalten die Definitionen `lage`, `imKatalog` und `eGeldBerechtigt`.

**Annahmen:** Beträge in Euro (Schwelle als Ganzzahl). Wer „gewerblich“ handelt, sagt der Aufrufer (§ 1 Abs 1 Satz 2). Der Katalog umfasst im Modell die Z 1 bis 13a, 15 bis 18, 21
und 22; die Z 7 und 18 haben Unterfälle, die das Modell nicht trennt.

## Nicht modelliert

* Die Unterfälle und Ausnahmen der Ziffern, die Ausnahme nach dem Satz nach Z 22, § 1 Abs 2, der Rest des Abs 3, Abs 5 und 6
  rechnet `Kreditinstitut`, die Ausnahmen des § 3 `Ausnahmen`.
* Berechtigungen zum Betrieb von Bankgeschäften ohne Konzession nach § 4 Abs 1 auf Grund „besonderer bundesgesetzlicher Regelungen“ oder § 103 Z 5 BWG (§ 1 Abs 1 Satz 1): `Lage.konzessionFehlt` heißt nur, dass im Konzessionsumfang des Aufrufers die Konzession fehlt.
* Die Konzessionsvoraussetzungen (§ 5), das Verfahren (§ 4 Abs 3 ff), Bedingungen und Auflagen, das Erlöschen der Konzession (§ 7), die Strafen (§ 98) und die
  Ausnahme nach § 4 Abs 1b bis 1d.
* Die ZaDiG-Seite der Berechtigung (siehe `ZaDiG.NichtAutorisiert`) und das Basiskonto (siehe `VZKG.Basiskonto`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 4 BWG (zwei Fassungen), VwGH 2014/02/0004 | `ohne_konzession_nicht_zulaessig`, `vorsorgekasse_fassungen_verschieden`, `zahlungsdienste_ohne_z2_braucht_z1_und_z3`, `antrag_ab_30_milliarden`

namespace AustrianLawLean.BWG.Bankgeschaefte

open Grundlagen

/-- Die Fassung des § 1 BWG: geltend bis 31. 12. 2027 oder ab 1. 1. 2028 (BGBl. I Nr. 88/2026, Art 14 Z 1). -/
inductive Fassung where
  /-- Geltende Fassung am 9. Dezember 2026 (bis 31. Dezember 2027). -/
  | stand2026
  /-- Kundgemachte Fassung ab 1. Jänner 2028. -/
  | ab2028
  deriving DecidableEq, Repr

/-- Die Bankgeschäfte des § 1 Abs 1 Z 1 bis 22 BWG (ohne die aufgehobenen Ziffern 14, 19, 20 und 23).
    @key p1/abs1/z2
    @key p1/abs1/z3
    @key p1/abs1/z4
    @key p1/abs1/z5
    @key p1/abs1/z6
    @key p1/abs1/z7/satz1
    @key p1/abs1/z7/lita
    @key p1/abs1/z7/litb
    @key p1/abs1/z7/litc
    @key p1/abs1/z7/litd
    @key p1/abs1/z7/lite
    @key p1/abs1/z7/litf
    @key p1/abs1/z9
    @key p1/abs1/z10
    @key p1/abs1/z12
    @key p1/abs1/z13
    @key p1/abs1/z13a
    @key p1/abs1/z15
    @key p1/abs1/z17
    @key p1/abs1/z18/satz1
    @key p1/abs1/z21 -/
inductive Bankgeschaeft where
  /-- Z 1: Einlagengeschäft. -/
  | einlagengeschaeft
  /-- Z 2: Girogeschäft. -/
  | girogeschaeft
  /-- Z 3: Kreditgeschäft. -/
  | kreditgeschaeft
  /-- Z 4: Diskontgeschäft. -/
  | diskontgeschaeft
  /-- Z 5: Depotgeschäft. -/
  | depotgeschaeft
  /-- Z 6: Ausgabe und Verwaltung von Zahlungsmitteln. -/
  | zahlungsmittel
  /-- Z 7: Handel mit Devisen, Geldmarktinstrumenten, Finanztermingeschäften und Wertpapieren. -/
  | handel
  /-- Z 7a: Handel mit Finanzinstrumenten nach WAG 2018. -/
  | handelFinanzinstrumente
  /-- Z 8: Garantiegeschäft. -/
  | garantiegeschaeft
  /-- Z 9: Wertpapieremissionsgeschäft (gedeckte Schuldverschreibungen). -/
  | wertpapieremission
  /-- Z 10: sonstiges Wertpapieremissionsgeschäft. -/
  | sonstigeEmission
  /-- Z 11: Loroemissionsgeschäft. -/
  | loroemission
  /-- Z 12: Bauspargeschäft. -/
  | bauspargeschaeft
  /-- Z 13: Investmentgeschäft. -/
  | investmentgeschaeft
  /-- Z 13a: Immobilienfondsgeschäft. -/
  | immobilienfondsgeschaeft
  /-- Z 15: Kapitalfinanzierungsgeschäft. -/
  | kapitalfinanzierung
  /-- Z 16: Factoringgeschäft. -/
  | factoring
  /-- Z 17: Geldmaklergeschäfte im Interbankenmarkt. -/
  | geldmakler
  /-- Z 18: Vermittlung von Geschäften. -/
  | vermittlung
  /-- Z 21: Betriebliches Vorsorgekassengeschäft (nur bis 31. 12. 2027). -/
  | vorsorgekassengeschaeft
  /-- Z 22: Wechselstubengeschäft. -/
  | wechselstube
  deriving DecidableEq, Repr

/-- Steht die Tätigkeit im Katalog des § 1 Abs 1 BWG der Fassung `f`? Die Z 21 (Vorsorgekassengeschäft) gibt es nur in der Fassung bis
    31. 12. 2027. -/
def imKatalog (f : Fassung) : Bankgeschaeft → Bool
  | .vorsorgekassengeschaeft => f == .stand2026
  | _ => true

/-- Die Lage eines Betriebs hinsichtlich der Konzession. Ehrlicher Ergebnistyp: „nicht im Katalog“ heißt nicht „erlaubt“. -/
inductive Lage where
  /-- Die Tätigkeit steht nicht im Katalog des § 1 Abs 1 (dieser Fassung): Das BWG regelt sie nicht; ob sie sonst geregelt ist, sagt das Modell nicht. -/
  | nichtImKatalog
  /-- Die Tätigkeit wird nicht gewerblich durchgeführt: kein Bankgeschäft im Sinn des § 1 Abs 1 Satz 2. -/
  | nichtGewerblich
  /-- Bankgeschäft, Konzession erforderlich und im Konzessionsumfang enthalten (§ 4 Abs 1 und 2). -/
  | konzessionVorhanden
  /-- Bankgeschäft, Konzession erforderlich, aber nicht im Konzessionsumfang enthalten (§ 4 Abs 1): Betrieb nicht zulässig. -/
  | konzessionFehlt
  deriving DecidableEq, Repr

/-- Lage nach § 1 Abs 1 und § 4 Abs 1 und 2 BWG: Die Tätigkeit `t` steht im Katalog der Fassung `f` (sonst `nichtImKatalog`); sie ist ein Bankgeschäft nur,
    soweit sie gewerblich durchgeführt wird (sonst `nichtGewerblich`); dann bedarf sie der Konzession der FMA, die auf einzelne Geschäfte lauten kann
    (`umfang`: die vom Konzessionsumfang umfassten Geschäfte). Die Ausnahmen der einzelnen Ziffern (Privatvermögen, Personen nach
    § 2 Abs 1 WAG, Kreditversicherung, Vermittlung) und der anderen Wege (§ 3, § 9, § 103 Z 5) rechnen `Kreditinstitut.istBankgeschaeft`
    und `Konzession.konzessionErforderlich`. -/
def lage (f : Fassung) (t : Bankgeschaeft) (gewerblich : Bool) (umfang : List Bankgeschaeft) : Lage :=
  if !imKatalog f t then .nichtImKatalog
  else if !gewerblich then .nichtGewerblich
  else if umfang.contains t then .konzessionVorhanden
  else .konzessionFehlt

/-- Berechtigung zu den Zahlungsdiensten des § 1 Abs 2 Z 1 bis 5, 7 und 8 ZaDiG 2018 nach § 1 Abs 3 BWG: Konzession für Z 1 und Z 3 (beide) oder für Z 2. -/
def zahlungsdienste (umfang : List Bankgeschaeft) : Bool :=
  (umfang.contains .einlagengeschaeft && umfang.contains .kreditgeschaeft) || umfang.contains .girogeschaeft

/-- Berechtigung zu den Zahlungsdiensten des § 1 Abs 2 Z 5 ZaDiG 2018 (Kartenzahlungen) nach § 1 Abs 3 BWG: wer die Zahlungsdienste der Z 1 bis 5 erbringen
    darf oder eine Konzession für Z 6 hat. -/
def zahlungsdienstKarte (umfang : List Bankgeschaeft) : Bool :=
  zahlungsdienste umfang || umfang.contains .zahlungsmittel

/-- Berechtigung zur Ausgabe von E-Geld nach § 1 Abs 3 BWG: Konzession für Z 1 und 3 oder für Z 2 oder Z 6. -/
def eGeldBerechtigt (umfang : List Bankgeschaeft) : Bool :=
  (umfang.contains .einlagengeschaeft && umfang.contains .kreditgeschaeft) || umfang.contains .girogeschaeft ||
    umfang.contains .zahlungsmittel

/-- Schwelle des § 4 Abs 1a Z 1 und 2 BWG: 30 Milliarden Euro. -/
def schwelleMilliardenEuro : Nat := 30000000000

/-- @key p4/abs1a/satz1
    @key p4/abs1a/z1
    @key p4/abs1a/z2

    Antragspflicht auf Konzessionierung als Kreditinstitut nach § 4 Abs 1a BWG: Der Zwölfmonatsdurchschnitt der Vermögenswerte des Unternehmens (Z 1) oder
    der Gesamtwert der Gruppe (Z 2) erreicht 30 Milliarden Euro oder überschreitet sie (in Euro). Das Modell beurteilt nur die Zahlen. Die Gruppenzahl `gruppeEuro` ist der Gesamtwert der konsolidierten Bilanzsumme der in der Union niedergelassenen
    Unternehmen der Gruppe, die einzeln unter 30 Milliarden Euro liegen und Eigenhandel oder Übernahme und Platzierung von Finanzinstrumenten betreiben; diese Eingrenzung prüft das Modell nicht. -/
def antragspflicht (unternehmenEuro gruppeEuro : Nat) : Bool :=
  decide (schwelleMilliardenEuro ≤ unternehmenEuro) || decide (schwelleMilliardenEuro ≤ gruppeEuro)

/-! ## Sätze -/

/-- Wer ein im Katalog stehendes Bankgeschäft gewerblich betreibt und es nicht im Konzessionsumfang hat, bei dem fehlt die Konzession (§ 4 Abs 1). -/
theorem ohne_konzession_nicht_zulaessig (f : Fassung) (t : Bankgeschaeft) (u : List Bankgeschaeft)
    (hk : imKatalog f t = true) (hu : u.contains t = false) :
    lage f t true u = .konzessionFehlt := by
  have hu' : ¬ t ∈ u := by simpa using hu
  simp [lage, hk, hu']

/-- Nicht gewerbliche Tätigkeiten sind keine Bankgeschäfte im Sinn des § 1 Abs 1 Satz 2. -/
theorem nicht_gewerblich_kein_bankgeschaeft (f : Fassung) (t : Bankgeschaeft) (u : List Bankgeschaeft)
    (hk : imKatalog f t = true) : lage f t false u = .nichtGewerblich := by
  simp [lage, hk]

/-- Das Betriebliche Vorsorgekassengeschäft steht nur bis 31. 12. 2027 im Katalog. -/
theorem vorsorgekasse_fassungen_verschieden :
    imKatalog .stand2026 .vorsorgekassengeschaeft = true ∧ imKatalog .ab2028 .vorsorgekassengeschaeft = false := by
  decide

/-- Alle anderen Bankgeschäfte stehen in beiden Fassungen im Katalog. -/
theorem andere_geschaefte_gleich (t : Bankgeschaeft) (h : t ≠ .vorsorgekassengeschaeft) :
    imKatalog .stand2026 t = imKatalog .ab2028 t := by
  cases t <;> simp_all [imKatalog]

/-- Ab 2028 ist das Vorsorgekassengeschäft für das BWG kein Bankgeschäft mehr, auch nicht mit Konzession: „nicht im Katalog“. -/
theorem vorsorgekasse_ab_2028 (g : Bool) (u : List Bankgeschaeft) :
    lage .ab2028 .vorsorgekassengeschaeft g u = .nichtImKatalog := by
  simp [lage, imKatalog]

/-- Wer nur das Einlagengeschäft betreiben darf (Konzession nach § 4 Abs 2 nur darauf), darf damit weder das Kreditgeschäft noch Zahlungsdienste:
    Das Kreditgeschäft fehlt im Konzessionsumfang. -/
theorem beispiel_konzessionsumfang :
    lage .stand2026 .einlagengeschaeft true [.einlagengeschaeft] = .konzessionVorhanden ∧
    lage .stand2026 .kreditgeschaeft true [.einlagengeschaeft] = .konzessionFehlt ∧
    lage .stand2026 .kreditgeschaeft false [.einlagengeschaeft] = .nichtGewerblich ∧
    lage .ab2028 .vorsorgekassengeschaeft true [.vorsorgekassengeschaeft] = .nichtImKatalog ∧
    lage .stand2026 .vorsorgekassengeschaeft true [.vorsorgekassengeschaeft] = .konzessionVorhanden := by
  decide

/-- Zahlungsdienste ohne Konzession für das Girogeschäft (Z 2) verlangen die Konzession für Einlagen- und Kreditgeschäft (Z 1 und Z 3) beide. -/
theorem zahlungsdienste_ohne_z2_braucht_z1_und_z3 (u : List Bankgeschaeft) (h : u.contains .girogeschaeft = false) :
    zahlungsdienste u = true ↔ (u.contains .einlagengeschaeft = true ∧ u.contains .kreditgeschaeft = true) := by
  have h' : ¬ Bankgeschaeft.girogeschaeft ∈ u := by simpa using h
  simp [zahlungsdienste, h']

/-- E-Geld darf ausgeben, wer die Karten-Zahlungsdienste erbringen darf (§ 1 Abs 3: dieselbe Menge der Konzessionen); ausgewiesen: Der Satz entfaltet beide Definitionen. -/
theorem egeld_wie_kartenzahlung (u : List Bankgeschaeft) : eGeldBerechtigt u = zahlungsdienstKarte u := by
  simp [eGeldBerechtigt, zahlungsdienstKarte, zahlungsdienste]

/-- Beispiele für die Berechtigung: Z 2 genügt; Z 1 und Z 3 genügen zusammen; Z 1 allein nicht; Z 6 allein nur für Kartenzahlungen und E-Geld. -/
theorem beispiel_zahlungsdienste :
    zahlungsdienste [.girogeschaeft] = true ∧
    zahlungsdienste [.einlagengeschaeft, .kreditgeschaeft] = true ∧
    zahlungsdienste [.einlagengeschaeft] = false ∧
    zahlungsdienste [.zahlungsmittel] = false ∧
    zahlungsdienstKarte [.zahlungsmittel] = true ∧
    eGeldBerechtigt [.zahlungsmittel] = true ∧
    eGeldBerechtigt [.kreditgeschaeft] = false := by
  decide

/-- Genau 30 Milliarden Euro lösen die Antragspflicht aus, eine Euro weniger nicht; eine Gruppe über der Schwelle genügt. -/
theorem antrag_ab_30_milliarden :
    antragspflicht 30000000000 0 = true ∧
    antragspflicht 29999999999 0 = false ∧
    antragspflicht 1000000000 30000000000 = true := by
  decide

end AustrianLawLean.BWG.Bankgeschaefte
