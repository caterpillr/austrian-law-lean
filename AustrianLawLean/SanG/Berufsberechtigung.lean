import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Sanitätergesetz: Befristung der Berufs- und Tätigkeitsberechtigung, Stichtag und Toleranzfrist

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Bundesrecht, Sanitätergesetz (SanG), Gesetzesnummer 20001744, Fassung vom 28. Dezember 2026
(BGBl. I Nr. 30/2002, zuletzt geändert durch BGBl. I Nr. 50/2021 laut Kopf des RIS-Textes, Abruf 28. 12. 2026).
Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Zitate mit Dokumentnummern (`NOR…`):

* **§ 14 Abs 2** (`NOR40221519`): „Die Berufs- und Tätigkeitsberechtigung ist mit jeweils zwei Jahren befristet. Zur Verlängerung der
  Berufs- und Tätigkeitsberechtigung bedarf es 1. der Absolvierung von Fortbildungen gemäß § 50 sowie 2. einer Rezertifizierung gemäß § 51.“
* **§ 15 Abs 1** (`NOR40027456`): „Der Lauf der Frist gemäß § 14 Abs. 2 beginnt jeweils mit dem der erstmaligen Erlangung einer
  Tätigkeitsberechtigung als Sanitäter folgenden Monatsersten (Stichtag).“
* **§ 15 Abs 2** (`NOR40027456`): „Die Erfüllung der Voraussetzungen gemäß § 14 Abs. 2 Z 1 und 2 kann – ohne Wirkung für den Lauf der Frist der
  Berufs- bzw. Tätigkeitsberechtigung – auch in der Zeit bis zum Ablauf des zwölften auf den Stichtag folgenden Kalendermonats erbracht werden
  (Toleranzfrist).“
* **§ 54 Abs 2** (`NOR40027495`, Übergangsbestimmung): „Für Personen gemäß Abs. 1 ist der Stichtag abweichend von § 15 der auf den Tag der
  letztmaligen erfolgreichen Rezertifizierung bzw. Erlangung der Berechtigung gemäß § 44a MTF-SHD-G folgende Monatserste.“

## Geltungsbeginn

Modelliert ist die Fassung vom 28. Dezember 2026. Abruf der Fassung vom 1. Jänner 2020 (RIS, `ris.py Sanitätergesetz § 14 --datum 2020-01-01`):
§ 14 Abs 2 lautet dort gleich, die Dokumentnummer ist eine andere (`NOR40027455`), weil § 14 Abs 4 (Pandemie) später kam und nicht
modelliert ist. § 15 (`NOR40027456`) hat dieselbe Dokumentnummer wie heute, also unverändert. § 54 Abs 2 (abweichender Stichtag für Übergangsfälle) ist im Modell nicht umgesetzt.
Das Gesetz trat am 1. Juli 2002 in Kraft (§ 64 Abs 1). Für eine Erlangung davor gibt `toleranzRechtzeitig` `offen`.

**§ 64 Abs 9 Satz 3** (`NOR40253491`, in Kraft seit 1. Juli 2023): In die Fristen zur Aufrechterhaltung der Berufs- und Tätigkeitsberechtigungen wird der
Zeitraum vom 22. März 2020 bis zum 21. März 2021 nicht eingerechnet. Die Verlängerung ist nicht berechnet: Bei einer Erlangung bis zum
21. März 2021 gibt die Funktion nach dem rechnerischen Ende `offen` statt `nein`.

## Lesarten

* **Stichtag (§ 15 Abs 1):** Der „folgende Monatserste“ ist der erste Tag des Kalendermonats nach dem Monat der Erlangung, auch dann,
  wenn die Erlangung schon am Ersten war (Lesart: „folgend“ heißt strikt später). Der Wortlaut sagt nicht ausdrücklich, ob der Erste
  des Erlangungsmonats mitzählt; die Lesart steht in `stichtag`.
* **Toleranzfrist (§ 15 Abs 2):** ‚der zwölfte auf den Stichtag folgende Kalendermonat‘ wird als der Kalendermonat gelesen, der
  zwölf Monate nach dem Monat des Stichtags liegt; die Frist endet an dessen letztem Tag (`toleranzEnde`). Die Gegenlesart, der
  Stichtagsmonat zähle mit, ergibt ein Ende einen Monat früher (`toleranzEndeStreng`; Beispiel: Stichtag 1. 1. 2027 ergibt 31. 12. 2027
  statt 31. 1. 2028). `ja` gibt das Modell nur bis zu diesem strengen Ende, danach `offen` bis zum Ende des 36. Monats nach dem Monat
  des ersten Stichtags (samt Verschiebung).
  Der Wortlaut „ohne Wirkung für den Lauf der Frist“ ist nicht eindeutig, ob die Nachfrist an diesem Stichtag oder an der
  nächsten Periode hängt; das Modell wählt den Stichtag.
* **Verschiebung des Endes:** Fällt das Ende der Toleranzfrist auf einen Samstag, Sonntag oder Feiertag, sagt der Wortlaut nicht, ob es auf
  den nächsten Werktag rückt (§ 903 ABGB, § 33 Abs 2 AVG oder keine Regel). `nein` gibt das Modell erst nach dem späteren Ende samt
  Verschiebung (`Grundlagen.Fristende`).
* **Nachweis vor dem Erlangen von Berufsrechten:** Ein Nachweis vor der Erlangung ist keine Verlängerung; der Wortlaut sagt dazu nichts
  (`offen`).
* **Nachfrist an welcher Periode (offen):** Die Befristung läuft »jeweils« zwei Jahre ab dem Stichtag. Am ersten Stichtag gelesen, liegt ihr
  Ende noch im ersten der beiden Jahre; liest man sie nach dem Ende der Periode, endet sie 36 Monate nach dem Monat des
  ersten Stichtags (`toleranzEndeNachPeriode`). Der Wortlaut entscheidet das nicht: bis zum strengen Ende `ja`, bis zum späten `offen`,
  danach `nein`. Beispiel: Erlangung 20. Dezember 2026, Nachweis 1. Februar 2028 ist `offen`, am 1. Februar 2030 `nein`.
* **Zählung der Monate:** Der Monat wird als Index `Jahr·12 + (Monat − 1)` gerechnet; damit ist jede Monatsrechnung eine Addition
  und keine Schaltjahrsrechnung von Hand.

## Rechtsprechung

Keine Entscheidung zu den hier modellierten Bestimmungen angeführt. Die Voraussetzung der Vertrauenswürdigkeit (§ 16) steht in
`SanG.Ruhen`. Abfragen am 28. 12. 2026 unter ‚SanG‘: VwGH 3 Rechtssätze, LVwG 12 Treffer, Justiz (§ 53) 0. Die Modelle sind aus dem
Wortlaut gebildet.

## Befunde

* **Zwischen dem strengen und dem späten Ende der Nachfrist legt der Text das Ergebnis nicht fest (`toleranz_grenze`).**

## Nicht modelliert

* **§ 14 Abs 2 Ende der Zweijahresfrist:** Der Wortlaut sagt nicht, auf welchen Tag des zweiten Jahres die Befristung endet;
  nicht modelliert, weil die Zählweise nicht eindeutig ist (eine Lesart wäre `Ende` zwischen zwei Tagen).
* **§ 14 Abs 1 (ehrenamtlich, berufsmäßig, Soldaten und andere Sonderfälle), § 14 Abs 3 und 4 (Berufsmodul; Pandemie):** nicht modelliert.
* **§ 15 Abs 3 (andere Stichtage durch die Einrichtung):** nicht modelliert, weil die Einvernehmensregel keine Zahl enthält. Ob der Stichtag
  nach § 15 Abs 1 gilt, ist eine Eingabe von `toleranzRechtzeitig`; sonst `offen`.
* **§ 54 Abs 2 und § 55 Abs 3 (abweichende Stichtage für Sanitätsgehilfen):** nicht modelliert; `stichtag` gilt für diese Personen
  nicht (sie haben einen eigenen Stichtag: Rezertifizierung bzw. In-Kraft-Treten).
* **§ 57 Abs 2 und § 58 Abs 3 (eigene Stichtage), §§ 55 bis 59 (Übergangsberechtigungen):** nicht modelliert; `stichtag` gilt für diese
  Personen nicht.
* **§ 16 (Voraussetzungen: Handlungsfähigkeit, Eignung, Sprache, Vertrauenswürdigkeit):** nicht hier, siehe `SanG.Ruhen`.
* **§ 54 Abs 1 (Sanitätsgehilfen mit Defibrillationsberechtigung):** nicht modelliert; nur der Stichtag des Absatzes 2 ist hier.
* **§ 17 (Qualifikationsnachweis, Inland):** nicht modelliert. §§ 18 und 18a siehe `SanG.Anerkennung`, §§ 19 bis 21 siehe
  `SanG.Nostrifikation`.
* **§ 25 und § 26 (Entziehung, Ruhen, Erlöschen):** nicht hier, siehe `SanG.Ruhen`. Ruhen nach § 26 Abs 1 Z 1 und 2 (Fortbildung oder
  Rezertifizierung nicht rechtzeitig) hängt an derselben Frist, wie die Toleranzfrist; die Module verbinden beides nicht.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.SanG.Berufsberechtigung

open AustrianLawLean.Grundlagen

/-- Monatsindex: `Jahr · 12 + (Monat − 1)`. Zwei Daten im selben Monat haben denselben Index. -/
def monatsIndex (d : Datum) : Nat := d.jahr * 12 + (d.monat - 1)

/-- Erster Tag des Monats mit dem Index `n`. -/
def monatserster (n : Nat) : Datum :=
  { jahr := n / 12, monat := n % 12 + 1, tag := 1 }

/-- Letzter Tag des Monats mit dem Index `n` (Schaltjahr nach `Datum.tageImMonat`). -/
def monatsletzter (n : Nat) : Datum :=
  { jahr := n / 12, monat := n % 12 + 1, tag := Datum.tageImMonat (n / 12) (n % 12 + 1) }

/-- § 15 Abs 1: Stichtag ist der Monatserste, der auf die erstmalige Erlangung folgt (Lesart: strikt später). -/
def stichtag (erlangt : Datum) : Datum :=
  monatserster (monatsIndex erlangt + 1)

/-- § 15 Abs 2 (Lesart): letzter Tag des zwölften Kalendermonats nach dem Monat des Stichtags. Gegenlesart (nicht gewählt):
der Monat des Stichtags zählt als erster Monat, dann endet die Frist einen Monat früher (`toleranzEndeStreng`). -/
def toleranzEnde (sticht : Datum) : Datum :=
  monatsletzter (monatsIndex sticht + 12)

/-- § 15 Abs 2, strengste Lesart: Der Monat des Stichtags zählt als erster der zwölf Kalendermonate. -/
def toleranzEndeStreng (sticht : Datum) : Datum :=
  monatsletzter (monatsIndex sticht + 11)

/-- § 15 Abs 2, Gegenlesart: Die Nachfrist liegt nach dem Ende der ersten Zweijahresperiode, also bis zum Ende des zwölften
Kalendermonats nach dem nächsten Stichtag (24 + 12 Monate nach dem Monat des ersten Stichtags). -/
def toleranzEndeNachPeriode (sticht : Datum) : Datum :=
  monatsletzter (monatsIndex sticht + 36)

/-- § 15 Abs 2: fällt ein Nachweis nach § 14 Abs 2 Z 1 und 2 am Tag `t` in die erste Toleranzfrist? `stichtagNachAbs1` bestätigt, dass
kein anderer Stichtag gilt (§ 15 Abs 3, § 54 Abs 2, § 55 Abs 3, § 57 Abs 2, § 58 Abs 3). `offen` ohne diese Bestätigung, bei Erlangung
vor dem 1. Juli 2002 (§ 64 Abs 1) und bei einem Nachweis vor der Erlangung. Sonst `ja` bis zum strengen Ende (`toleranzEndeStreng`); danach
`offen`, wenn die Erlangung bis zum 21. März 2021 liegt (§ 64 Abs 9 Satz 3, nicht berechnet) oder das späte Ende der Gegenlesart samt
Verschiebung noch nicht vorbei ist; erst dann `nein`. `nein` sagt nichts über die Folge (§ 26: Ruhen, siehe `SanG.Ruhen`). -/
def toleranzRechtzeitig (stichtagNachAbs1 : Bool) (erlangt t : Datum) : Wertung.Wertung :=
  if !stichtagNachAbs1 || Datum.lt erlangt ⟨2002, 7, 1⟩ || Datum.lt t erlangt then .offen
  else if Datum.le t (toleranzEndeStreng (stichtag erlangt)) then .ja
  else if Datum.le erlangt ⟨2021, 3, 21⟩ then .offen
  else match Fristende.rechtzeitigMitOderOhneVerschiebung (toleranzEndeNachPeriode (stichtag erlangt)) t with
    | .nein => .nein
    | _ => .offen

/-! ## Beispiele und Grenzen -/

/-- Erlangung am 15. März 2027: Stichtag 1. April 2027. -/
example : stichtag ⟨2027, 3, 15⟩ = ⟨2027, 4, 1⟩ := by decide

/-- Erlangung am 1. März 2027: der Stichtag ist der 1. April (Lesart strikt später). -/
example : stichtag ⟨2027, 3, 1⟩ = ⟨2027, 4, 1⟩ := by decide

/-- Erlangung am 20. Dezember 2026: der Jahreswechsel, Stichtag 1. Jänner 2027. -/
example : stichtag ⟨2026, 12, 20⟩ = ⟨2027, 1, 1⟩ := by decide

/-- Stichtag 1. Jänner 2027: die Toleranzfrist endet am 31. Jänner 2028 (zwölf Monate später). -/
example : toleranzEnde ⟨2027, 1, 1⟩ = ⟨2028, 1, 31⟩ := by decide

/-- Stichtag 1. Februar 2027: Ende am 29. Februar 2028 (Schaltjahr). -/
example : toleranzEnde ⟨2027, 2, 1⟩ = ⟨2028, 2, 29⟩ := by decide

/-- Stichtag 1. Februar 2028: Ende am 28. Februar 2029 (kein Schaltjahr). -/
example : toleranzEnde ⟨2028, 2, 1⟩ = ⟨2029, 2, 28⟩ := by decide

/-- Grenzen: Erlangung 20. Dezember 2026. Am 31. Dezember 2027 `ja`, am 1. und am 31. Jänner 2028 (Zählung der Monate), am
1. Februar 2028 und am 31. Jänner 2030 (Periode) `offen`, am 1. Februar 2030 `nein`. -/
theorem toleranz_grenze :
    toleranzRechtzeitig true ⟨2026, 12, 20⟩ ⟨2027, 12, 31⟩ = .ja ∧
      toleranzRechtzeitig true ⟨2026, 12, 20⟩ ⟨2028, 1, 1⟩ = .offen ∧
      toleranzRechtzeitig true ⟨2026, 12, 20⟩ ⟨2028, 1, 31⟩ = .offen ∧
      toleranzRechtzeitig true ⟨2026, 12, 20⟩ ⟨2028, 2, 1⟩ = .offen ∧
      toleranzRechtzeitig true ⟨2026, 12, 20⟩ ⟨2030, 1, 31⟩ = .offen ∧
      toleranzRechtzeitig true ⟨2026, 12, 20⟩ ⟨2030, 2, 1⟩ = .nein := by
  decide

/-- Ein Nachweis am Tag der Erlangung ist rechtzeitig (kein Mindestabstand). -/
example : toleranzRechtzeitig true ⟨2026, 12, 20⟩ ⟨2026, 12, 20⟩ = .ja := by decide

/-- § 64 Abs 9: Erlangung 15. Juni 2019, Nachweis 15. Jänner 2021 ist `offen`, nicht `nein`. -/
example : toleranzRechtzeitig true ⟨2019, 6, 15⟩ ⟨2021, 1, 15⟩ = .offen := by decide

/-- Grenze des § 64 Abs 9: Erlangung 21. März 2021 `offen`, 22. März 2021 schon `nein` (Jahre später). -/
example : toleranzRechtzeitig true ⟨2021, 3, 21⟩ ⟨2026, 1, 1⟩ = .offen := by decide
example : toleranzRechtzeitig true ⟨2021, 3, 22⟩ ⟨2026, 1, 1⟩ = .nein := by decide

/-- Vor dem Inkrafttreten erlangt: `offen`. -/
example : toleranzRechtzeitig true ⟨2002, 6, 30⟩ ⟨2002, 7, 1⟩ = .offen := by decide
example : toleranzRechtzeitig true ⟨2002, 7, 1⟩ ⟨2002, 8, 1⟩ = .ja := by decide

/-- Ein Nachweis vor der Erlangung: `offen`; am Tag davor ebenso. -/
example : toleranzRechtzeitig true ⟨2026, 12, 20⟩ ⟨2020, 1, 1⟩ = .offen := by decide
example : toleranzRechtzeitig true ⟨2026, 12, 20⟩ ⟨2026, 12, 19⟩ = .offen := by decide

/-- Anderer Stichtag: keine Antwort, auch nicht innerhalb oder nach den Enden des § 15 Abs 1. -/
example : toleranzRechtzeitig false ⟨2026, 12, 20⟩ ⟨2027, 12, 31⟩ = .offen := by decide
example : toleranzRechtzeitig false ⟨2026, 12, 20⟩ ⟨2030, 2, 1⟩ = .offen := by decide

/-! ## Sätze -/

/-- Ausgewiesen (entfaltet die Definition): das frühe Ende liegt zwölf Kalendermonate nach dem Monat des Stichtags. -/
theorem toleranzEnde_monatsindex (s : Datum) : monatsIndex (toleranzEnde s) = monatsIndex s + 12 := by
  simp only [toleranzEnde, monatsletzter, monatsIndex]
  omega

/-- Ausgewiesen (entfaltet die Definition): der Stichtag liegt im Monat nach der Erlangung. -/
theorem stichtag_monatsindex (e : Datum) : monatsIndex (stichtag e) = monatsIndex e + 1 := by
  simp only [stichtag, monatserster, monatsIndex]
  omega

/-- Ausgewiesen (entfaltet die Definition): ein Stichtag ist ein Monatserster. -/
theorem stichtag_erster_des_monats (e : Datum) : (stichtag e).tag = 1 := by
  simp [stichtag, monatserster]

end AustrianLawLean.SanG.Berufsberechtigung
