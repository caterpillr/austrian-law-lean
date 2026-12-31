import AustrianLawLean.Grundlagen.GrundverkehrFrist
import AustrianLawLean.Grundlagen.Datum
/-!
# Steiermärkisches Landtagsklubfinanzierungs-Verfassungsgesetz: Zuwendung an die Landtagsklubs

Frühjahr 2020: Die Vierjahresgrenze für Rücklagen (§ 4 Abs 2) ist keine Frist vor einer Behörde oder einem Gericht; die
COVID-19-Unterbrechung von Fristen ist deshalb nicht gerechnet (Lesart).

Keine Rechtsauskunft. Siehe README.

Fassung: § 2 (`LST40000276`), § 3 (`LST40035628`), § 4 (`LST40000278`); Gesetzesnummer `20000027`; geltende Fassung am 30. Dezember 2026.

## Geltungsbeginn

Das Gesetz gilt seit 1. Jänner 2013 (§ 8). § 3 Abs 1 bis 3 standen schon in der Fassung von 2013
(`LST40000277`, bis 31. Dezember 2025) wortgleich: 1,90 Euro je Wahlberechtigtem ist der Ausgangsbetrag, den
§ 3 Abs 3 ‚in den folgenden Jahren‘ nach dem VPI 2010 verändert. `jahresbetragCent` antwortet deshalb nur für
das Jahr 2013; für spätere Jahre, auch 2026, gibt es `none`, weil die Indexveränderung nicht gerechnet ist.
§ 3 Abs 4 letzter Satz trat nach § 8a mit 1. Jänner 2026 außer Kraft (LGBl. Nr. 3/2026). Es ist der Satz zum
Stichtag der Indexberechnung (der letzte Satz in `LST40000277`); er fehlt in der geltenden Fassung. Abs 4 ist
nicht modelliert.

## Rechtsprechung

Suche im RIS nach dem Titel ‚Steiermärkisches Landtagsklubfinanzierungs-Verfassungsgesetz‘ (Vwgh, Lvwg,
Vfgh, Justiz): keine Entscheidung. Die Suche nach einzelnen Paragraphen ist nicht gemacht.
Keine Rechtssatzaussage ist in dieses Modul übernommen.

## Befunde

* Der Anteil eines Landtagsklubs am Jahresbetrag ist der Jahresbetrag mal Klubmitglieder durch Sitze,
  auf volle Hundert Euro gerundet (§ 3 Abs 2). Mehr Mitglieder als Sitze oder kein Sitz sind unmöglich.
* Die Rundung nach § 3 Abs 2 Satz 3 ist die Lesart ‚zur nächsten Hundert-Euro-Stufe‘ und wird am exakten Bruch
  gerechnet (Zähler Jahresbetrag mal Mitglieder, Nenner Sitze). Liegt der Betrag genau in der Mitte, regelt das
  Gesetz nichts: das Ergebnis ist `offen`.
* Die Halbjahreszahlung im Jänner ist die Hälfte des Vorjahresbetrags (§ 2 Abs 4 Satz 2). Ist der
  Vorjahresbetrag ungerade in Cent, bleibt ein halber Cent: `offen`. Ein fehlender Vorjahresbetrag ist nicht
  dasselbe wie 0: § 2 Abs 4 Satz 3 verlangt dann eine Berechnung nach dem Gesetz, die hier nicht gemacht ist.
* Jeder gerundete Anteil ist ein ganzes Hundert-Euro-Vielfaches (`klubAnteil_teilbar`) und liegt weniger als
  50 Euro vom exakten Bruch entfernt (`klubAnteil_abstand`).

## Annahmen

* Die Zahl der Wahlberechtigten, die Klubmitglieder und die Sitze sind Eingaben. Nach § 3 Abs 2 Satz 2 wirken
  Änderungen der Mitgliederzahl während einer Periode erst in der Berechnung am Beginn des folgenden Jahres;
  die Funktion prüft diesen Zeitpunkt nicht, sie nimmt die Eingaben für das Jahr der Berechnung.
* Die Rundung rechnet exakt mit dem Bruch; Nachkommastellen eines Cents spielen nur bei der Mitte eine Rolle.
* Kein Index (§ 3 Abs 3, VPI 2010): gerechnet wird nur der Ausgangsbetrag von 2013.

## Nicht modelliert

* § 2 Abs 2 (erster und letzter Monat der Klubfinanzierung): nicht gerechnet, rein kalendarisch.
* § 2 Abs 4 Satz 3 (Juli-Zahlung mit der Wertsicherung für das ganze Jahr): hängt am VPI nach § 3 Abs 3,
  der nicht im Gesetz steht; nicht gerechnet.
* § 3 Abs 3 (Wertsicherung nach dem VPI 2010): Indexierung ist nicht gerechnet; für Jahre nach 2013 gibt es
  keine Antwort (`none`).
* § 3 Abs 4 (Halbjahresbetrag im Jahr der Landtagswahl, aliquot vor und nach der Wahl): Aufteilung nach Tagen
  nicht gerechnet.
* § 2 Abs 3 (Entscheidung durch Bescheid der Landesregierung), § 2 Abs 5 (Konto), § 4 Abs 1 (Prüfung
  durch zwei Wirtschaftsprüfer und Veröffentlichung): Verfahren und Pflichten ohne Betragsregel.
* § 5 (Budgetierung), § 6 (Verweise), § 7 (Übergangsbestimmungen 2013), § 8 und § 8a: ohne eigene
  Rechenregel für heutige Beträge.
* § 4 Abs 2 (Rücklagen): ‚längstens vier Jahre‘ ist als Grenze gerechnet (`ruecklageInGrenze`); ob
  eine Rücklage tatsächlich gebildet werden darf, hängt von weiteren Regeln ab, die hier nicht geprüft sind.

@nicht-modelliert p2/abs2: nicht gerechnet, offen (siehe Bericht der Nacharbeit): erster und letzter Monat
@nicht-modelliert p2/abs3: Zuständigkeit der Landesregierung
@nicht-modelliert p2/abs4/satz3: nicht gerechnet, offen (siehe Bericht der Nacharbeit): Halbjahresbetrag ohne Vorjahreswert, hängt an § 3
@nicht-modelliert p2/abs4/satz4: Wertsicherung im Juli hängt am Verbraucherpreisindex, der nicht im Gesetz steht
@nicht-modelliert p2/abs5: Konto
@nicht-modelliert p3/abs2/satz2: die Eingabe `mitglieder` ist die Zahl am Jahresbeginn
@nicht-modelliert p3/abs3: Wertsicherung nach dem VPI 2010, der nicht im Gesetz steht
@nicht-modelliert p3/abs4: nicht gerechnet, offen (siehe Bericht der Nacharbeit): aliquote Aufteilung im Wahljahr
@nicht-modelliert p4/abs1: Aufzeichnungs- und Prüfpflichten ohne Betragsregel

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StmkLKlubFinVG

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (antragsfrist)

/-- § 3 Abs 1 (`LST40035628`): „1,90 Euro“ je Wahlberechtigtem bei der letzten Landtagswahl, in Cent. `stichtag`
ist das Jahr, für das gerechnet wird; der Betrag gilt unverändert nur 2013 (Fassung `LST40000277`), danach
verändert ihn § 3 Abs 3. Für andere Jahre ist die Antwort `none`.
    @key p3/abs1 -/
def jahresbetragCent (stichtag wahlberechtigte : Nat) : Option Nat :=
  if stichtag = 2013 then some (190 * wahlberechtigte) else none

/-- Ergebnis einer Geldrechnung nach dem Gesetz. -/
inductive Betrag where
  | cent (n : Nat)
  /-- Das Gesetz regelt den Fall nicht (genau 50 Euro bei der Rundung, ein halber Cent bei der Halbierung). -/
  | offen
  /-- Eingabe unmöglich (mehr Mitglieder als Sitze, kein Sitz). -/
  | unmoeglich
  deriving DecidableEq, Repr

/-- § 3 Abs 2 Satz 3 (`LST40035628`): „auf volle Hundert Euro-Beträge auf- bzw. abzurunden“. Lesart: auf
die nächste Hundert-Euro-Stufe (10 000 Cent). `zaehler / nenner` ist der exakte Bruch; genau in der Mitte
regelt das Gesetz nichts: `offen`. Nenner 0 ist unmöglich.
    @key p3/abs2/satz3 -/
def aufHundertEuroBruch (zaehler nenner : Nat) : Betrag :=
  if nenner = 0 then .unmoeglich
  else if 2 * (zaehler - zaehler / (10000 * nenner) * (10000 * nenner)) < 10000 * nenner then
    .cent (zaehler / (10000 * nenner) * 10000)
  else if 10000 * nenner < 2 * (zaehler - zaehler / (10000 * nenner) * (10000 * nenner)) then
    .cent (zaehler / (10000 * nenner) * 10000 + 10000)
  else .offen

/-- § 3 Abs 2 Satz 1 (`LST40035628`): „der dem Verhältnis der Anzahl seiner dem Landtag angehörenden Mitglieder
zur Anzahl sämtlicher Landtagssitze entspricht“. Gerechnet wird Jahresbetrag · Mitglieder / Sitze, dann die
Rundung nach Satz 3 am exakten Bruch. Mehr Mitglieder als Sitze oder kein Sitz sind unmöglich.
    @key p3/abs2/satz1 -/
def klubAnteil (gesamtbetrag mitglieder sitze : Nat) : Betrag :=
  if sitze = 0 ∨ sitze < mitglieder then .unmoeglich
  else aufHundertEuroBruch (gesamtbetrag * mitglieder) sitze

/-- § 2 Abs 4 Satz 2 (`LST40000276`): „Dabei kommt im Jänner jeweils die Hälfte des Betrages des Vorjahres
zur Auszahlung.“ Ist der Vorjahresbetrag nicht durch zwei teilbar, bleibt ein halber Cent: `offen`.
    @key p2/abs4/satz2 -/
def januarBetrag (vorjahresbetrag : Nat) : Betrag :=
  if vorjahresbetrag % 2 = 0 then .cent (vorjahresbetrag / 2) else .offen

/-- § 2 Abs 1: Ist der Antrag auf Klubfinanzierung für das Jahr `jahr` am Tag `antrag` rechtzeitig? Sonst verfällt der Anspruch.
`wahltag = none`: keine Landtagswahl in `jahr`, Frist bis 31. Dezember des Vorjahres; sonst drei Monate ab dem Wahltag (Satz 2).
    @key p2/abs1 -/
def antragKlubRechtzeitig (jahr : Nat) (wahltag : Option Datum) (antrag : Datum) : Wertung :=
  match wahltag with
  | none => antragsfrist ⟨jahr - 1, 1, 1⟩ ⟨jahr - 1, 12, 31⟩ antrag
  | some w => antragsfrist w (Datum.plusMonate w 3) antrag

/-- § 2 Abs 4 Satz 1: Fälligkeit der Halbjahresbeträge.
    @key p2/abs4/satz1 -/
def faelligkeiten (jahr : Nat) : List Datum := [⟨jahr, 1, 31⟩, ⟨jahr, 7, 31⟩]

/-- Der Antrag für 2027 ist am 31. 12. 2026 (Donnerstag) noch rechtzeitig, am 5. 1. 2027 nicht; nach einer Wahl am 1. 3. 2026
drei Monate. -/
theorem stmk_klub_antragsfrist :
    antragKlubRechtzeitig 2027 none ⟨2026, 12, 31⟩ = .ja ∧ antragKlubRechtzeitig 2027 none ⟨2027, 1, 5⟩ = .nein ∧ antragKlubRechtzeitig 2027 none ⟨2027, 1, 1⟩ = .nein ∧
    antragKlubRechtzeitig 2026 (some ⟨2026, 3, 1⟩) ⟨2026, 6, 1⟩ = .ja ∧
    antragKlubRechtzeitig 2026 (some ⟨2026, 3, 1⟩) ⟨2026, 6, 3⟩ = .nein ∧
    faelligkeiten 2027 = [⟨2027, 1, 31⟩, ⟨2027, 7, 31⟩] := by decide +kernel

/-- § 4 Abs 2 (`LST40000278`): „längstens vier Jahren“, vom Tag der Bildung bis zum Tag der Verwendung. Die Grenze ist ausdrücklich; eine Rücklage über
vier Jahre hinaus ist nach dem Wortlaut nicht zulässig (Lesart: Grenze, keine weitere Bedingung).
    @key p4/abs2 -/
def ruecklageInGrenze (gebildet verwendet : Datum) : Bool := Datum.le verwendet (Datum.plusJahre gebildet 4)

/-- Jeder gerundete Betrag ist ein ganzes Hundert-Euro-Vielfaches (10 000 Cent). -/
theorem aufHundertEuroBruch_teilbar (z m n : Nat) (h : aufHundertEuroBruch z m = .cent n) :
    n % 10000 = 0 := by
  unfold aufHundertEuroBruch at h
  split at h
  · contradiction
  · split at h
    · injection h with hn
      subst hn
      generalize z / (10000 * m) = q
      omega
    · split at h
      · injection h with hn
        subst hn
        generalize z / (10000 * m) = q
        omega
      · contradiction

/-- Der gerundete Anteil eines Klubs ist ein ganzes Hundert-Euro-Vielfaches. -/
theorem klubAnteil_teilbar (j m s n : Nat) (h : klubAnteil j m s = .cent n) :
    n % 10000 = 0 := by
  unfold klubAnteil at h
  split at h
  · contradiction
  · exact aufHundertEuroBruch_teilbar _ _ _ h

/-- Ein gerundeter Betrag liegt weniger als 50 Euro vom exakten Bruch `z / m` ab (beide Seiten mit `2 * m`
multipliziert); genau in der Mitte gibt es keinen Betrag. -/
theorem aufHundertEuroBruch_abstand (z m n : Nat) (h : aufHundertEuroBruch z m = .cent n) :
    2 * (n * m) < 2 * z + 10000 * m ∧ 2 * z < 2 * (n * m) + 10000 * m := by
  unfold aufHundertEuroBruch at h
  split at h
  · contradiction
  · rename_i hm
    have hD : 0 < 10000 * m := by omega
    have h1 := Nat.div_add_mod z (10000 * m)
    have h2 := Nat.mod_lt z hD
    have h3 : z - z / (10000 * m) * (10000 * m) = z % (10000 * m) := by
      rw [Nat.mul_comm (z / (10000 * m))]; omega
    have h4 : z / (10000 * m) * 10000 * m = 10000 * m * (z / (10000 * m)) := by
      rw [Nat.mul_assoc, Nat.mul_comm]
    rw [h3] at h
    split at h
    · injection h with hn
      subst hn
      omega
    · split at h
      · injection h with hn
        subst hn
        rw [Nat.add_mul]
        omega
      · contradiction

/-- Der gerundete Anteil eines Klubs liegt weniger als 50 Euro vom exakten Anteil ab. -/
theorem klubAnteil_abstand (j k s n : Nat) (h : klubAnteil j k s = .cent n) :
    2 * (n * s) < 2 * (j * k) + 10000 * s ∧ 2 * (j * k) < 2 * (n * s) + 10000 * s := by
  unfold klubAnteil at h
  split at h
  · contradiction
  · exact aufHundertEuroBruch_abstand _ _ _ h

example : jahresbetragCent 2013 100000 = some 19000000 := by decide
example : jahresbetragCent 2012 100000 = none := by decide
example : jahresbetragCent 2014 100000 = none := by decide
example : jahresbetragCent 2026 100000 = none := by decide
example : klubAnteil 19000000 2 10 = .cent 3800000 := by decide
example : klubAnteil 1000000 1 3 = .cent 330000 := by decide
example : klubAnteil 97200010 1 48 = .cent 2030000 := by decide
example : klubAnteil 5000 1 1 = .offen := by decide
example : klubAnteil 100 2 1 = .unmoeglich := by decide
example : klubAnteil 100 1 0 = .unmoeglich := by decide
example : januarBetrag 3800000 = .cent 1900000 := by decide
example : januarBetrag 3 = .offen := by decide
example : ruecklageInGrenze ⟨2022, 3, 15⟩ ⟨2026, 3, 15⟩ = true := by decide
example : ruecklageInGrenze ⟨2022, 3, 15⟩ ⟨2026, 3, 16⟩ = false := by decide

end AustrianLawLean.StmkLKlubFinVG
