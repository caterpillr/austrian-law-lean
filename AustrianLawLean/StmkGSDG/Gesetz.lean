import AustrianLawLean.Grundlagen.Datum

/-!
# Steiermärkisches Gemeindesanitätsdienstgesetz: Gemeindearzt, Vertrag, Entgeltersatz und Übergang

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Landesrecht Steiermark, Steiermärkisches Gemeindesanitätsdienstgesetz, Gesetzesnummer 20000059, in Kraft am Stichtag
2. Januar 2027. Dokumentnummern: § 1 `LST40000784`, § 2 `LST40000785`, § 3 `LST40034828` (seit 1. September 2025),
§ 4 `LST40000787`, § 6 `LST40000789`, § 6a `LST40034829` (seit 1. September 2025), § 7 `LST40000790`, § 7a `LST40034830`, § 8 `LST40000791`.
§ 5 ist nicht in Kraft (RIS: bis 31. August 2025 in einer früheren Fassung).

Fassung: Steiermärkisches Gemeindesanitätsdienstgesetz, Gesetzesnummer `20000059`, in Kraft am Stichtag 2. Januar 2027: § 1 (`LST40000784`), § 2 (`LST40000785`), § 3 (`LST40034828`), § 4 (`LST40000787`), § 6 (`LST40000789`), § 6a (`LST40034829`), § 7 (`LST40000790`), § 7a (`LST40034830`), § 8 (`LST40000791`).

Zitate (wörtlich; Quelle: Rechtsinformationssystem des Bundes, RIS, CC BY 4.0):
* **§ 1** (`LST40000784`): „Die Bestimmungen dieses Gesetzes gelten für alle Gemeinden außer der Stadt Graz.“
* **§ 3 Abs 3** (`LST40034828`): „Über die Erfüllung der Aufgaben nach Abs. 1 und 2 hat die Gemeinde einen Vertrag mit einem oder mehreren Ärzten abzuschließen.“
* **§ 3 Abs 4** (`LST40034828`): „Der Vertrag nach Abs. 3 zwischen der Gemeinde und dem Gemeindearzt hat jedenfalls zu enthalten:“ (lit a bis d: Art und Umfang der Aufgaben; Hinweis auf Befangenheit und Geheimhaltung; die Gründe für die Auflösung; die Regelung für die Bestellung eines Vertreters.)
* **§ 3 Abs 5 Satz 1** (`LST40034828`): „Das Entgelt für die von den Gemeindeärzten zu erbringenden Leistungen wird durch Verordnung der Landesregierung festgestetzt“
* **§ 6 Abs 1** (`LST40000789`): „Die §§ 1 bis 4 gelten für Gemeinden nur insoweit, als zur fachlichen Besorgung der im § 2 angeführten Aufgaben nicht ein Distriktsarzt … bestellt und im Aktivstand tätig ist.“
* **§ 6 Abs 4 Satz 1 und 2** (`LST40000789`): „Jene Gemeinden, für die Distriktsärzte tätig sind, haben dem Land 80% der Kosten für deren Aktivbezüge im Verhältnis ihrer nach dem Ergebnis der jeweils letzten Volkszählung ermittelten Einwohnerzahl zu ersetzen. Das Ergebnis jeder Volkszählung ist ab dem 1. Jänner des auf deren Veröffentlichung folgenden Jahres anzuwenden.“
* **§ 7** (`LST40000790`): „Dieses Gesetz tritt an dem auf die Kundmachung folgenden Tag, das ist der 7. August 2003, in Kraft.“

## Geltungsbeginn

Das Gesetz gilt seit 7. August 2003 (§ 7). Es hebt das Steiermärkische Landes- und Gemeindesanitätsdienstgesetz, LGBl. Nr. 58/1976, auf (§ 8),
die Regelungen des § 6 bleiben unberührt. Die Fassung von § 3 Abs 4 lit b (Hinweis auf das Informationsfreiheitsgesetz) gilt seit 1. September 2025
(§ 7a); davor gibt die Funktion `none`.

## Rechtsprechung

Suche nach dem Titel des Gesetzes (Vwgh, Lvwg, Vfgh): kein Rechtssatz und keine Entscheidung. Das Modell stützt sich auf keine Entscheidung.

## Annahmen

* **Bezugsgröße des Kostenersatzes (§ 6 Abs 4) (Lesart):** Der Text sagt „im Verhältnis ihrer … Einwohnerzahl“, nennt aber nicht die Zahl, auf die
  sich das Verhältnis bezieht. Das Modell nimmt Zähler und Nenner als Eingabe. Es rundet nicht, weil der Text nicht rundet.
* **Volkszählung (§ 6 Abs 4 Satz 2):** Das Ergebnis gilt ab 1. Jänner des Jahres nach der Veröffentlichung; das Modell rechnet mit dem Jahr der
  Veröffentlichung als Eingabe.
* **Entgelt (§ 3 Abs 5) nicht als Rechnung:** Die Höhe setzt die Landesregierung durch Verordnung fest; das Modell kennt die Verordnung nicht und rechnet kein Entgelt.
* **Pflichtinhalte ohne Rechtsfolge:** § 3 Abs 4 sagt „hat … jedenfalls zu enthalten“, nennt aber keine Rechtsfolge. Das Modell sagt nur, ob der
  Vertrag die Pflichtinhalte hat (`vertragVollstaendig`).
* **Übergang (§ 6 Abs 1):** Ob am Tag der Frage ein Distriktsarzt nach dem Gesetz von 1976 bestellt und im Aktivstand tätig ist, ist eine
  Eingabe. Der Text nennt keinen Stichtag; er sagt „bestellt und im Aktivstand tätig ist“.

## Befunde

* **Der Gemeindearzt braucht einen Vertrag mit vier Inhalten (`vertragVollstaendig`):** Fehlt ein Inhalt, etwa die Regelung für den Vertreter,
  ist der Vertrag nach § 3 Abs 4 nicht vollständig.
* **Der Kostenersatz ist 80 Prozent, exakt und ohne Rundung (`kostenersatz`):** Aus Aktivbezügen, Einwohnern und Bezugsgröße ergibt sich ein Bruch,
  und der Satz ‚höchstens so viel wie die Aktivbezüge‘ gilt, sobald die Einwohnerzahl die Bezugsgröße nicht übersteigt.
* **Die Volkszählung gilt erst im Jahr nach der Veröffentlichung (`volkszaehlungAnwendbar`):** Am 31. Dezember des Veröffentlichungsjahres noch
  nicht, am 1. Jänner des folgenden Jahres schon.
* **Übergang nur ohne Distriktsarzt im Aktivstand (`paragraphen1bis4GeltenFuerGemeinde`):** Solange ein Distriktsarzt bestellt und im Aktivstand
  tätig ist, gelten die §§ 1 bis 4 für diese Gemeinde nicht. Für die Stadt Graz gelten sie nie (§ 1).

## Nicht modelliert

* **§ 6 Abs 4 Satz 3 (Gemeinde ohne Distriktsarzt im ganzen Gebiet):** angemessene Berücksichtigung bei der Einwohnerzahl, keine Zahl.
* **§ 2 (Gemeindesanitätsdienst), § 4 (eigener Wirkungsbereich):** Ziel und Zuordnung ohne Rechnung.
* **§ 3 Abs 1 und 2 (Gemeindearzt, Gutachten, öffentlicher Sanitätsdienst):** Pflicht ohne Frist oder Zahl.
* **§ 3 Abs 5 (Entgelt durch Verordnung, Anhörung):** siehe Annahmen. Die Gemeindearzt-Entgeltverordnung (Steiermark, Gesetzesnummer 20000058) setzt die Höhe fest; sie ist nicht modelliert.
* **§ 3 Abs 6 (Kilometergeld nach dem Landesreisegebührengesetz):** Verweis auf ein Gesetz, das nicht modelliert ist.
* **§ 6 Abs 2 (Sanitätsdistrikte bleiben bestehen):** Bestand, keine Frist.
* **§ 6 Abs 3 (Dienst-, Besoldungs- und Pensionsrecht der Distriktsärzte, Pflichten):** Verweis auf ein Gesetz von 1976.
* **§ 6a (personenbezogene Bezeichnungen), § 7a (Fassung 2025 im Übrigen):** keine Rechnung.

-- Modultabelle: §§ 1, 3, 6, 7 Steiermärkisches Gemeindesanitätsdienstgesetz | `vertragVollstaendig`, `kostenersatz`, `volkszaehlungAnwendbar`

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StmkGSDG.Gesetz

open AustrianLawLean.Grundlagen

/-- Geltungsbeginn nach § 7: der Tag nach der Kundmachung, 7. August 2003.
    @nicht-modelliert 20000059/p2: Gemeindesanitätsdienst, Ziel ohne Rechnung
    @nicht-modelliert 20000059/p3/abs1: Gemeindearzt, Zuordnung der Aufgaben ohne Frist oder Zahl
    @nicht-modelliert 20000059/p3/abs2: Gutachten und öffentlicher Sanitätsdienst ohne Rechtsfolge
    @nicht-modelliert 20000059/p3/abs5: Entgelt durch Verordnung der Landesregierung, nicht in diesem Gesetz
    @nicht-modelliert 20000059/p3/abs6: Kilometergeld nach dem Landesreisegebührengesetz, Verweis
    @nicht-modelliert 20000059/p4: eigener Wirkungsbereich, Zuordnung ohne Rechnung
    @nicht-modelliert 20000059/p6/abs2: Sanitätsdistrikte bleiben bestehen, Bestand ohne Frist
    @nicht-modelliert 20000059/p6/abs3: Dienst-, Besoldungs- und Pensionsrecht der Distriktsärzte, Verweis -/
def geltungsbeginn : Datum := { jahr := 2003, monat := 8, tag := 7 }

/-- Beginn der Fassung von § 3 Abs 4 lit b (§ 7a): 1. September 2025. Davor `none`: die frühere Fassung ist nicht modelliert. § 6a trägt die Anmerkung LGBl. Nr. 68/2025, ist aber nicht nach § 7a datiert. -/
def fassung2025Gilt (datum : Datum) : Option Bool :=
  if datum.lt { jahr := 2025, monat := 9, tag := 1 } then none else some true

/-- Geltung der §§ 1 bis 4 für eine Gemeinde: nicht für die Stadt Graz (§ 1) und nach § 6 Abs 1 nicht, solange ein Distriktsarzt
    bestellt und im Aktivstand tätig ist (`distriktsarztImDienst`, beurteilt am Tag der Frage).
    @key 20000059/p1
    @key 20000059/p6/abs1 -/
def paragraphen1bis4GeltenFuerGemeinde (stadtGraz distriktsarztImDienst : Bool) : Bool :=
  !stadtGraz && !distriktsarztImDienst

/-- Pflichtinhalte des Vertrags mit dem Gemeindearzt (§ 3 Abs 4 lit a bis d): Aufgaben, Hinweis auf Befangenheit und Geheimhaltung,
    Gründe für die Auflösung, Regelung für den Vertreter. Alle vier müssen drin sein (Eingaben). Ohne genannte Rechtsfolge, siehe Annahmen.
    @key 20000059/p3/abs4
    @nicht-modelliert 20000059/p3/abs3: Pflicht zum Vertrag mit einem oder mehreren Ärzten, Inhalt nach Abs 4 modelliert
-/
def vertragVollstaendig (aufgaben hinweis aufloesung vertreter : Bool) : Bool :=
  aufgaben && hinweis && aufloesung && vertreter

/-- Kostenersatz der Gemeinde an das Land nach § 6 Abs 4: 80 Prozent der Aktivbezüge (in Cent), multipliziert mit dem Anteil der
    Einwohnerzahl `einwohner` an der Bezugsgröße `bezug` (Lesart, siehe Annahmen). Ergebnis als Bruch (Zähler, Nenner), ohne Rundung.
    `none` bei unmöglichen Eingaben (Bezugsgröße 0 oder kleiner als die Einwohnerzahl).
    @key 20000059/p6/abs4 -/
def kostenersatz (aktivbezugeCent einwohner bezug : Nat) : Option (Nat × Nat) :=
  if bezug = 0 ∨ bezug < einwohner then none else some (80 * aktivbezugeCent * einwohner, 100 * bezug)

/-- Ein Kostenersatz übersteigt die Aktivbezüge nie, solange die Einwohnerzahl die Bezugsgröße nicht übersteigt (Zähler ≤ Aktivbezüge mal
    Nenner). @key 20000059/p6/abs4 -/
theorem kostenersatz_nicht_mehr_als_aktivbezuege (a e n : Nat) (p : Nat × Nat) (hp : kostenersatz a e n = some p) :
    p.1 ≤ a * p.2 := by
  unfold kostenersatz at hp
  split at hp
  · cases hp
  rename_i hn
  have h : e ≤ n := by omega
  cases hp
  show 80 * a * e ≤ a * (100 * n)
  calc 80 * a * e ≤ 80 * a * n := Nat.mul_le_mul_left _ h
    _ = a * (80 * n) := by rw [Nat.mul_assoc, Nat.mul_left_comm]
    _ ≤ a * (100 * n) := Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ (by decide))

/-- Ab dem 1. Jänner des Jahres nach der Veröffentlichung des Volkszählungsergebnisses anzuwenden (§ 6 Abs 4 Satz 2). `veroeffentlichtJahr` ist
    das Jahr der Veröffentlichung, `datum` der Tag der Frage. @key 20000059/p6/abs4 -/
def volkszaehlungAnwendbar (veroeffentlichtJahr : Nat) (datum : Datum) : Bool :=
  decide (veroeffentlichtJahr < datum.jahr)

theorem volkszaehlung_ab_erstem_jaenner (j : Nat) :
    volkszaehlungAnwendbar j { jahr := j + 1, monat := 1, tag := 1 } = true := by
  simp [volkszaehlungAnwendbar]

theorem volkszaehlung_vor_erstem_jaenner (j : Nat) :
    volkszaehlungAnwendbar j { jahr := j, monat := 12, tag := 31 } = false := by
  simp [volkszaehlungAnwendbar]

/-! ## Beispiele und Sätze -/

example : geltungsbeginn = { jahr := 2003, monat := 8, tag := 7 } := by decide
example : fassung2025Gilt { jahr := 2025, monat := 8, tag := 31 } = none := by decide
example : fassung2025Gilt { jahr := 2025, monat := 9, tag := 1 } = some true := by decide

example : paragraphen1bis4GeltenFuerGemeinde false false = true := by decide
example : paragraphen1bis4GeltenFuerGemeinde false true = false := by decide
example : paragraphen1bis4GeltenFuerGemeinde true false = false := by decide

example : vertragVollstaendig true true true true = true := by decide
example : vertragVollstaendig true true true false = false := by decide

example : kostenersatz 1000000 600 1000 = some (48000000000, 100000) := by decide
example : (48000000000 : Nat) ≤ 1000000 * 100000 :=
  kostenersatz_nicht_mehr_als_aktivbezuege 1000000 600 1000 (48000000000, 100000) (by decide)
example : kostenersatz 1000000 1001 1000 = none ∧ kostenersatz 1000000 0 0 = none := by decide

example : volkszaehlungAnwendbar 2021 { jahr := 2021, monat := 12, tag := 31 } = false := by decide
example : volkszaehlungAnwendbar 2021 { jahr := 2022, monat := 1, tag := 1 } = true := by decide

end AustrianLawLean.StmkGSDG.Gesetz
