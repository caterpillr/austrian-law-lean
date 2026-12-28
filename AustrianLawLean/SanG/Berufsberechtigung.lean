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
Für einen Stichtag vor dem Inkrafttreten dieser Fassung gilt die Modellregel nicht ohne Prüfung.

## Lesarten

* **Stichtag (§ 15 Abs 1):** Der „folgende Monatserste“ ist der erste Tag des Kalendermonats nach dem Monat der Erlangung, auch dann,
  wenn die Erlangung schon am Ersten war (Lesart: „folgend“ heißt strikt später). Der Wortlaut sagt nicht ausdrücklich, ob der Erste
  des Erlangungsmonats mitzählt; die Lesart steht in `stichtag`.
* **Toleranzfrist (§ 15 Abs 2):** ‚der zwölfte auf den Stichtag folgende Kalendermonat‘ wird als der Kalendermonat gelesen, der
  zwölf Monate nach dem Monat des Stichtags liegt; die Frist endet an dessen letztem Tag (`toleranzEnde`). Die Gegenlesart, der
  Stichtagsmonat zähle mit, ergäbe ein Ende einen Monat früher (Beispiel: Stichtag 1. 1. 2027 gäbe 31. 12. 2027 statt 31. 1. 2028).
  Der Wortlaut „ohne Wirkung für den Lauf der Frist“ ist nicht eindeutig, ob die Nachfrist an diesem Stichtag oder an der
  nächsten Periode hängt; das Modell wählt den Stichtag.
* **Verschiebung des Endes:** Fällt das Ende der Toleranzfrist auf einen Samstag, Sonntag oder Feiertag, sagt der Wortlaut nicht, ob es auf
  den nächsten Werktag rückt (§ 903 ABGB, § 33 Abs 2 AVG oder keine Regel). Das Modell rechnet beide Enden (`toleranzRechtzeitig`, Baustein
  `Grundlagen.Fristende`): ein Nachweis bis zum rechnerischen Ende ist `ja`, einer nach dem verschobenen Ende `nein`, dazwischen `offen`.
  Beispiel: Erlangung im März 2027 gibt den Stichtag 1. April 2027 und das rechnerische Ende 30. April 2028, ein Sonntag; der 1. Mai 2028
  ist Feiertag, die Frist endete dann am 2. Mai 2028. Ein Nachweis am 1. und 2. Mai 2028 ist `offen`, am 3. Mai 2028 `nein`.
* **Nachweis vor dem Erlangen von Berufsrechten:** Ein Nachweis, der vor der Erlangung liegt, gilt nach der Funktion als rechtzeitig; der Wortlaut
  sagt dazu nichts (Lesart).
* **Gegenlesart zur Nachfrist (offen, siehe PR-Hinweise):** Nach der Lesart des Modells läuft die Nachfrist vom Stichtag der ersten Periode an.
  Beispiel: Erlangung 20. Dezember 2026, Nachweis 1. Februar 2028 ist `nein`, obwohl die Berechtigung noch läuft. Liest man »jeweils« so, dass die
  Nachfrist nach dem Ende jeder Periode liegt, wäre derselbe Nachweis rechtzeitig. Der Wortlaut entscheidet das nicht.
* **Zählung der Monate:** Der Monat wird als Index `Jahr·12 + (Monat − 1)` gerechnet; damit ist jede Monatsrechnung eine Addition
  und keine Schaltjahrsrechnung von Hand.

## Rechtsprechung

Abgefragt am 28. 12. 2026: `Sanitätergesetz` bei Vwgh und Lvwg, Rechtssätze und Entscheidungstexte: 0 Treffer. Die Befristung
nach § 14 Abs 2 und die Toleranzfrist nach § 15 Abs 2 sind aus dem Wortlaut modelliert.

## Befunde

* **Ein Nachweis nach dem Ende der Toleranzfrist ist nicht automatisch der Verlust der Berechtigung (`toleranzRechtzeitig`):** Die
  Funktion sagt nur, ob der Nachweis in die Toleranzfrist fällt; was danach gilt, regelt § 14 Abs 2 und ist nicht modelliert.
* **Die Toleranzfrist endet genau zwölf Kalendermonate nach dem Stichtagsmonat (`toleranzEnde_monatsindex`).** Das gilt für jeden
  Stichtag, auch am Jahreswechsel und in Schaltjahren (Beispiele: Ende 29. Februar 2028 bei Stichtag 1. Februar 2027).
* **Ein Stichtag ist stets ein Monatserster (`stichtag_erster_des_monats`).** Erlangung am 1. März ergibt nach der gewählten
  Lesart den 1. April, nicht den 1. März. Bei der anderen Lesart würde der Stichtag am 1. März liegen.

## Nicht modelliert

* **§ 14 Abs 2 Ende der Zweijahresfrist:** Der Wortlaut sagt nicht, auf welchen Tag des zweiten Jahres die Befristung endet;
  nicht modelliert, weil die Zählweise nicht eindeutig ist (eine Lesart wäre `Ende` zwischen zwei Tagen).
* **§ 14 Abs 1 (ehrenamtlich, berufsmäßig, Soldaten und andere Sonderfälle), § 14 Abs 3 und 4 (Berufsmodul; Pandemie):** nicht modelliert.
* **§ 15 Abs 3 (andere Stichtage durch die Einrichtung):** nicht modelliert, weil die Einvernehmensregel keine Zahl enthält.
* **§ 54 Abs 2 und § 55 Abs 3 (abweichende Stichtage für Sanitätsgehilfen):** nicht modelliert; `stichtag` gilt für diese Personen
  nicht (sie haben einen eigenen Stichtag: Rezertifizierung bzw. In-Kraft-Treten).
* **§ 16 (Voraussetzungen: Handlungsfähigkeit, Eignung, Sprache, Vertrauenswürdigkeit):** nicht modelliert; die Tatsachen sind
  Wertungen, die dem Aufrufer obliegen.
* **§ 54 Abs 1 (Sanitätsgehilfen mit Defibrillationsberechtigung):** nicht modelliert; nur der Stichtag des Absatzes 2 ist hier.
* **§§ 17 bis 21 (Qualifikationsnachweis, EWR, Nostrifikation):** nicht modelliert.
* **§ 25 und § 26 (Entziehung, Ruhen, Erlöschen):** nicht modelliert. Ruhen nach § 26 Abs 1 Z 1 und 2 (Fortbildung oder
  Rezertifizierung nicht rechtzeitig) hängt an derselben Frist, wie die Toleranzfrist; das Modell verbindet beides nicht.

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
der Monat des Stichtags zählt als erster Monat, dann endet die Frist einen Monat früher (`monatsletzter (monatsIndex sticht + 11)`). -/
def toleranzEnde (sticht : Datum) : Datum :=
  monatsletzter (monatsIndex sticht + 12)

/-- § 15 Abs 2: ist der Nachweis nach § 14 Abs 2 Z 1 und 2 am Tag `t` noch in der Toleranzfrist? `ja` bis zum rechnerischen Ende,
`nein` nach dem Ende, das nach § 33 Abs 2 AVG auf einen Werktag rückt (`Grundlagen.Fristende`), dazwischen `offen`. `nein` heißt nur:
der Nachweis ist nicht mehr in der Toleranzfrist; die Befristung des § 14 Abs 2 und ihr Lauf nach § 15 Abs 1 bleiben davon unberührt,
die Funktion sagt nichts über das Erlöschen. -/
def toleranzRechtzeitig (erlangt t : Datum) : Wertung.Wertung :=
  Fristende.rechtzeitigMitOderOhneVerschiebung (toleranzEnde (stichtag erlangt)) t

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

/-- Grenze beidseitig: Am letzten Tag der Toleranzfrist rechtzeitig, am ersten Tag danach nicht mehr (31. Januar 2028 ist ein Montag). -/
theorem toleranz_grenze :
    toleranzRechtzeitig ⟨2026, 12, 20⟩ ⟨2028, 1, 31⟩ = .ja ∧
      toleranzRechtzeitig ⟨2026, 12, 20⟩ ⟨2028, 2, 1⟩ = .nein := by
  decide

/-- Ein Nachweis am Tag der Erlangung ist rechtzeitig (kein Mindestabstand). -/
example : toleranzRechtzeitig ⟨2026, 12, 20⟩ ⟨2026, 12, 20⟩ = .ja := by decide

/-- Ein Nachweis im Juni 2027, innerhalb der Toleranzfrist, ist rechtzeitig. -/
example : toleranzRechtzeitig ⟨2026, 12, 20⟩ ⟨2027, 6, 15⟩ = .ja := by decide

/-- Verschobenes Ende: Erlangung im März 2027, Stichtag 1. April 2027, Ende 30. April 2028 (Sonntag). Der 1. Mai 2028 ist Feiertag,
also endet die Frist am 2. Mai 2028: am 1. und 2. Mai `offen`, am 3. Mai `nein`. -/
example : toleranzRechtzeitig ⟨2027, 3, 15⟩ ⟨2028, 4, 30⟩ = .ja := by decide
example : toleranzRechtzeitig ⟨2027, 3, 15⟩ ⟨2028, 5, 1⟩ = .offen := by decide
example : toleranzRechtzeitig ⟨2027, 3, 15⟩ ⟨2028, 5, 2⟩ = .offen := by decide
example : toleranzRechtzeitig ⟨2027, 3, 15⟩ ⟨2028, 5, 3⟩ = .nein := by decide

/-! ## Sätze -/

/-- Die Toleranzfrist endet genau zwölf Kalendermonate nach dem Monat des Stichtags (§ 15 Abs 2, Lesart). -/
theorem toleranzEnde_monatsindex (s : Datum) : monatsIndex (toleranzEnde s) = monatsIndex s + 12 := by
  simp only [toleranzEnde, monatsletzter, monatsIndex]
  omega

/-- Der Stichtag liegt nach dem Erlangungsmonat, nie im selben Monat (§ 15 Abs 1, Lesart). -/
theorem stichtag_monatsindex (e : Datum) : monatsIndex (stichtag e) = monatsIndex e + 1 := by
  simp only [stichtag, monatserster, monatsIndex]
  omega

/-- Ein Stichtag ist immer der Erste eines Monats (§ 15 Abs 1). -/
theorem stichtag_erster_des_monats (e : Datum) : (stichtag e).tag = 1 := by
  simp [stichtag, monatserster]

end AustrianLawLean.SanG.Berufsberechtigung
