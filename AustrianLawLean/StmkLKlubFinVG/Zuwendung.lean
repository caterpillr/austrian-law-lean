/-!
# Steiermärkisches Landtagsklubfinanzierungs-Verfassungsgesetz: Zuwendung an die Landtagsklubs

Keine Rechtsauskunft. Siehe README.

Fassung: § 2 (`LST40000276`), § 3 (`LST40035628`), § 4 (`LST40000278`); Gesetzesnummer 20000027; geltende Fassung am 30. Dezember 2026.

## Geltungsbeginn

Das Gesetz gilt seit 1. Jänner 2013 (§ 8). Der Betragssatz des § 3 Abs 1 (1,90 Euro je Wahlberechtigtem)
steht in der Fassung ab 1. Jänner 2026 (`LST40035628`). Die Vorfassung (`LST40000277`, 2013 bis 2025) ist
nicht gelesen. `jahresbetragCent` antwortet nur für das Jahr 2026 (`stichtag = 2026`), für andere Jahre mit `none`.
§ 3 Abs 3 indexiert den Betrag in den folgenden Jahren nach dem VPI; der Betrag für 2027 und später ist daher
nicht gerechnet, auch wenn der Satz 2026 gilt.
§ 3 Abs 4 letzter Satz tritt nach § 8a mit 1. Jänner 2026 außer Kraft (LGBl. Nr. 3/2026). Ob der Satz, den das
RIS unter § 3 Abs 4 zeigt, dieser aufgehobene Satz ist, ist offen; der Abs 4 ist nicht modelliert.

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
* Jeder gerundete Anteil ist ein ganzes Hundert-Euro-Vielfaches (`klubAnteil_teilbar`).

## Annahmen

* Die Zahl der Wahlberechtigten, die Klubmitglieder und die Sitze sind Eingaben. Nach § 3 Abs 2 Satz 2 wirken
  Änderungen der Mitgliederzahl während einer Periode erst in der Berechnung am Beginn des folgenden Jahres;
  die Funktion prüft diesen Zeitpunkt nicht, sie nimmt die Eingaben für das Jahr der Berechnung.
* Die Rundung rechnet exakt mit dem Bruch; Nachkommastellen eines Cents spielen nur bei der Mitte eine Rolle.
* Kein Index (§ 3 Abs 3, VPI 2010): der Betrag ist der Satz der Fassung 2026 ohne Wertsicherung.

## Nicht modelliert

* § 2 Abs 1 (Antrag bis 31. Dezember für das Folgejahr; drei Monate nach einer Landtagswahl): Frist,
  Verschiebung und Zählweise nicht gerechnet, und der Anspruch hängt am rechtzeitigen Antrag.
* § 2 Abs 2 (erster und letzter Monat der Klubfinanzierung): nicht gerechnet, rein kalendarisch.
* § 2 Abs 4 Satz 3 (Juli-Zahlung mit der Wertsicherung für das ganze Jahr): hängt am VPI nach § 3 Abs 3,
  der nicht im Gesetz steht; nicht gerechnet.
* § 3 Abs 3 (Wertsicherung nach dem VPI 2010): Indexierung ist nicht gerechnet; für Jahre nach 2026 gibt es
  keine Antwort (`none`).
* § 3 Abs 4 (Halbjahresbetrag im Jahr der Landtagswahl, aliquot vor und nach der Wahl): steht in der Fassung
  mit einem Satz, der nach § 8a außer Kraft tritt; ohne Klärung nicht gerechnet (siehe ‚Geltungsbeginn‘).
* § 2 Abs 3 (Entscheidung durch Bescheid der Landesregierung), § 2 Abs 5 (Konto), § 4 Abs 1 (Prüfung
  durch zwei Wirtschaftsprüfer und Veröffentlichung): Verfahren und Pflichten ohne Betragsregel.
* § 5 (Budgetierung), § 6 (Verweise), § 7 (Übergangsbestimmungen 2013), § 8 und § 8a: ohne eigene
  Rechenregel für heutige Beträge.
* § 4 Abs 2 (Rücklagen): ‚längstens vier Jahre‘ ist als Grenze gerechnet (`ruecklageInGrenze`); ob
  eine Rücklage tatsächlich gebildet werden darf, hängt von weiteren Regeln ab, die hier nicht geprüft sind.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StmkLKlubFinVG

/-- § 3 Abs 1 (`LST40035628`): „1,90 Euro“ je Wahlberechtigtem bei der letzten Landtagswahl, in Cent,
Fassung ab 1. Jänner 2026. `stichtag` ist das Jahr, für das gerechnet wird; nur 2026 hat den Satz dieser
Fassung, für andere Jahre ist die Antwort `none` (Vorfassung nicht gelesen, Indexierung nach § 3 Abs 3 nicht gerechnet). -/
def jahresbetragCent (stichtag wahlberechtigte : Nat) : Option Nat :=
  if stichtag = 2026 then some (190 * wahlberechtigte) else none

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
regelt das Gesetz nichts: `offen`. Nenner 0 ist unmöglich. -/
def aufHundertEuroBruch (zaehler nenner : Nat) : Betrag :=
  if nenner = 0 then .unmoeglich
  else if 2 * (zaehler - zaehler / (10000 * nenner) * (10000 * nenner)) < 10000 * nenner then
    .cent (zaehler / (10000 * nenner) * 10000)
  else if 10000 * nenner < 2 * (zaehler - zaehler / (10000 * nenner) * (10000 * nenner)) then
    .cent (zaehler / (10000 * nenner) * 10000 + 10000)
  else .offen

/-- § 3 Abs 2 Satz 1 (`LST40035628`): „der dem Verhältnis der Anzahl seiner dem Landtag angehörenden Mitglieder
zur Anzahl sämtlicher Landtagssitze entspricht“. Gerechnet wird Jahresbetrag · Mitglieder / Sitze, dann die
Rundung nach Satz 3 am exakten Bruch. Mehr Mitglieder als Sitze oder kein Sitz sind unmöglich. -/
def klubAnteil (gesamtbetrag mitglieder sitze : Nat) : Betrag :=
  if sitze = 0 ∨ sitze < mitglieder then .unmoeglich
  else aufHundertEuroBruch (gesamtbetrag * mitglieder) sitze

/-- § 2 Abs 4 Satz 2 (`LST40000276`): „Dabei kommt im Jänner jeweils die Hälfte des Betrages des Vorjahres
zur Auszahlung.“ Ist der Vorjahresbetrag nicht durch zwei teilbar, bleibt ein halber Cent: `offen`. -/
def januarBetrag (vorjahresbetrag : Nat) : Betrag :=
  if vorjahresbetrag % 2 = 0 then .cent (vorjahresbetrag / 2) else .offen

/-- § 4 Abs 2 (`LST40000278`): „längstens vier Jahren“. Die Grenze ist ausdrücklich; eine Rücklage über
vier Jahre hinaus ist nach dem Wortlaut nicht zulässig (Lesart: Grenze, keine weitere Bedingung). -/
def ruecklageInGrenze (zeitraum : Nat) : Bool := decide (zeitraum ≤ 4)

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

example : jahresbetragCent 2026 100000 = some 19000000 := by decide
example : jahresbetragCent 2025 100000 = none := by decide
example : jahresbetragCent 2027 100000 = none := by decide
example : klubAnteil 19000000 2 10 = .cent 3800000 := by decide
example : klubAnteil 1000000 1 3 = .cent 330000 := by decide
example : klubAnteil 97200010 1 48 = .cent 2030000 := by decide
example : klubAnteil 5000 1 1 = .offen := by decide
example : klubAnteil 100 2 1 = .unmoeglich := by decide
example : klubAnteil 100 1 0 = .unmoeglich := by decide
example : januarBetrag 3800000 = .cent 1900000 := by decide
example : januarBetrag 3 = .offen := by decide
example : ruecklageInGrenze 4 = true := by decide
example : ruecklageInGrenze 5 = false := by decide

end AustrianLawLean.StmkLKlubFinVG
