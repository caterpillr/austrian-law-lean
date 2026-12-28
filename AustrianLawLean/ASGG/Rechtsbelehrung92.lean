import AustrianLawLean.ASGG.Zustaendigkeit

/-!
# Rechtsbelehrung, Amtsbestätigung und Protokoll beim Arbeits- und Sozialgericht (§ 92 ASGG)

Manche Gesetze verlangen, dass Sie vor Gericht belehrt werden oder eine Bescheinigung bekommen, auch ohne Streit (etwa vor der
einvernehmlichen Auflösung, wenn eine minderjährige Dienstnehmerin unter Mutterschutz steht; dort genügt auch eine Bescheinigung der
Arbeiterkammer oder einer anderen gesetzlichen Interessenvertretung). Dafür ist jedes Landesgericht als Arbeits- und Sozialgericht zuständig, egal wo Sie
wohnen, und Sie zahlen dafür keine Gerichtsgebühren.

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0, ASGG (Gesetzesnummer `10000813`): § 92 (`NOR12014415`).

Zitate:
* **§ 92 Abs 1 ASGG** (`NOR12014415`): „außerhalb von Rechtsstreitigkeiten nach besonderen gesetzlichen Vorschriften vorgesehene Rechtsbelehrungen zu erteilen, Amtsbestätigungen auszustellen und Vereinbarungen zu protokollieren; jedes der genannten Gerichte ist hiefür örtlich zuständig.“
* **§ 92 Abs 2 ASGG** (`NOR12014415`): „gelten die allgemeinen Bestimmungen über das Verfahren außer Streitsachen; deren Durchführung obliegt dem Vorsitzenden.“
* **§ 92 Abs 3 ASGG** (`NOR12014415`): „sind die Schriften und Amtshandlungen von den Gerichts-, Justizverwaltungs- und Stempelgebühren befreit.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 (`ris.py judikatur "ASGG §92"`, Justiz, 0 Treffer). VwGH und VfGH nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 92 nennt nur die Landesgerichte als Arbeits- und Sozialgerichte und das Arbeits- und Sozialgericht Wien; ob ein besonderes Gesetz, das nur ‚ein Gericht‘ verlangt, auch ein anderes Gericht zulässt, sagt § 92 nicht.

## Befunde

* **Jedes dieser Gerichte ist örtlich zuständig (`asgg_jedes_gericht92`).** Der Wohnort spielt keine Rolle.
* **Keine Pflicht aus § 92 (`asgg_nur_wo_vorgesehen`).** Zuständig ist das Gericht nur, wo ein anderes Gesetz die Belehrung, Bestätigung oder Protokollierung vorsieht.

## Annahmen

* ‚Die genannten Gerichte‘ sind die Gerichte erster Instanz nach §§ 2 und 3 (`ASGG.Zustaendigkeit`).

## Nicht modelliert

* Welche Gesetze eine Belehrung oder Bestätigung verlangen; Beispiele: § 10 Abs 7 und § 16 MSchG (`MSchG.Aufloesung`, `MSchG.Dienstwohnung16`), die Auflösung von Lehrverhältnissen nach dem BAG (`BAG.Aufloesung`).
* Ob neben dem Gericht auch andere Stellen belehren dürfen (etwa die Arbeiterkammer nach § 10 Abs 7 MSchG): das regelt das jeweilige Gesetz.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 92 ASGG (Rechtsbelehrung, Amtsbestätigung, Protokoll außerhalb eines Streits) | `asgg_jedes_gericht92`, `asgg_nur_wo_vorgesehen`, `asgg_gebuehrenfrei92`

namespace AustrianLawLean.ASGG.Rechtsbelehrung92

open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- Die drei Aufgaben, die § 92 Abs 1 nennt. -/
inductive Aufgabe where
  | rechtsbelehrung | amtsbestaetigung | protokollierungVereinbarung
  deriving DecidableEq, Repr

/-- Das angerufene Gericht oder die Stelle. -/
inductive Stelle where
  | landesgerichtAlsArbeitsUndSozialgericht
  | arbeitsUndSozialgerichtWien
  | bezirksgericht
  /-- Etwa eine gesetzliche Interessenvertretung; über sie sagt § 92 nichts. -/
  | keinGericht
  deriving DecidableEq, Repr

/-- § 92 Abs 1: Ist die Stelle nach § 92 dafür zuständig? Ja für die Gerichte erster Instanz in Arbeits- und Sozialrechtssachen,
    wenn die Aufgabe außerhalb eines Rechtsstreits liegt und ein besonderes Gesetz sie vorsieht; welches der Gerichte es ist, ist
    gleich. Sonst sagt § 92 nichts.
    * @key 10000813/p92/abs1 -/
def zustaendig92 (vorgesehenInBesonderemGesetz ausserhalbEinesStreits : Bool) (s : Stelle) : Ausgang :=
  if vorgesehenInBesonderemGesetz && ausserhalbEinesStreits &&
      (s = .landesgerichtAlsArbeitsUndSozialgericht || s = .arbeitsUndSozialgerichtWien) then .besteht
  else .nichtGeregelt

/-- § 92 Abs 2: Welches Verfahren gilt? Das außerstreitige, durchgeführt vom Vorsitzenden. -/
inductive Verfahren where
  | ausserStreitsachenDurchVorsitzenden
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 92 Abs 2: Verfahren in den Angelegenheiten des Abs 1.
    * @key 10000813/p92/abs2 -/
def verfahren92 (vorgesehenInBesonderemGesetz ausserhalbEinesStreits : Bool) (s : Stelle) : Verfahren :=
  if zustaendig92 vorgesehenInBesonderemGesetz ausserhalbEinesStreits s = .besteht then .ausserStreitsachenDurchVorsitzenden
  else .nichtGeregelt

/-- Gebührenarten. -/
inductive Gebuehr where
  | gerichtsgebuehr | justizverwaltungsgebuehr | stempelgebuehr | anwaltshonorar
  deriving DecidableEq, Repr

/-- § 92 Abs 3: Ist die Schrift oder Amtshandlung von der Gebühr befreit? Ja für Gerichts-, Justizverwaltungs- und Stempelgebühren;
    über andere Kosten sagt der Absatz nichts.
    * @key 10000813/p92/abs3 -/
def befreit92 (vorgesehenInBesonderemGesetz ausserhalbEinesStreits : Bool) (s : Stelle) (g : Gebuehr) : Ausgang :=
  if zustaendig92 vorgesehenInBesonderemGesetz ausserhalbEinesStreits s = .besteht && g ≠ .anwaltshonorar then .besteht
  else .nichtGeregelt

/-! ## Sätze und Beispiele -/

/-- **Satz (jedes Gericht):** Beide Gerichtstypen sind zuständig, das Bezirksgericht und andere Stellen nach § 92 nicht. -/
theorem asgg_jedes_gericht92 :
    [Stelle.landesgerichtAlsArbeitsUndSozialgericht, .arbeitsUndSozialgerichtWien, .bezirksgericht, .keinGericht].map
      (zustaendig92 true true) = [.besteht, .besteht, .nichtGeregelt, .nichtGeregelt] := by decide

/-- **Satz (nur wo vorgesehen):** Ohne besonderes Gesetz und im Streit sagt § 92 nichts. -/
theorem asgg_nur_wo_vorgesehen (s : Stelle) :
    zustaendig92 false true s = .nichtGeregelt ∧ zustaendig92 true false s = .nichtGeregelt ∧
    verfahren92 true false s = .nichtGeregelt ∧ verfahren92 false true s = .nichtGeregelt := by
  cases s <;> decide

/-- **Satz (Verfahren):** Außerstreitverfahren durch den Vorsitzenden. -/
theorem asgg_verfahren92 :
    verfahren92 true true .arbeitsUndSozialgerichtWien = .ausserStreitsachenDurchVorsitzenden ∧
    verfahren92 true true .bezirksgericht = .nichtGeregelt := by decide

/-- **Satz (Gebühren):** Gerichts-, Justizverwaltungs- und Stempelgebühren entfallen, Anwaltskosten sind nicht erfasst. -/
theorem asgg_gebuehrenfrei92 :
    [Gebuehr.gerichtsgebuehr, .justizverwaltungsgebuehr, .stempelgebuehr, .anwaltshonorar].map
      (befreit92 true true .landesgerichtAlsArbeitsUndSozialgericht) = [.besteht, .besteht, .besteht, .nichtGeregelt] ∧
    befreit92 false true .landesgerichtAlsArbeitsUndSozialgericht .gerichtsgebuehr = .nichtGeregelt := by decide

end AustrianLawLean.ASGG.Rechtsbelehrung92
