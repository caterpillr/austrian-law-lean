import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Landtagsklubs.Bausteine

/-!
# Oö. Landtagsklub-Finanzierungsgesetz: Antrag, Gesamtbetrag, Klubanteil, Frauenzuschlag, Zahlung, Veröffentlichung

Keine Rechtsauskunft. Siehe README.

Fassung: § 1 (`LOO40018133`), § 2 (`LOO40026628`), § 3 (`LOO40014560`), § 4 (`LOO12008256`), § 5 (`LOO12004470`);
Gesetzesnummer `10000338`; geltende Fassung am 1. Jänner 2027 (RIS-Abruf 31. Dezember 2026).
§ 2 steht in der Fassung seit 1. Jänner 2026 (Abs 4 durch LGBl. Nr. 99/2025); die Fassungen davor sind nicht modelliert.

## Geltungsbeginn

§ 2 gilt in dieser Fassung ab 1. Jänner 2026. **Änderung zum 1. Jänner 2027:** Das Landesgesetz LGBl. Nr. 122/2026
(kundgemacht 31. Dezember 2026, Artikel VIII) ersetzt in § 2 Abs 4 Satz 1 die Worte für das Jahr 2026 durch die Worte für die Jahre
2026 und 2027. Das RIS führt diese Änderung im Abruf vom 31. Dezember 2026 noch nicht; das Modell rechnet sie aus der
Kundmachung im Landesgesetzblatt und übernimmt sie ab 1. Jänner 2027. Die RIS-Dokumentnummer von § 2 ist die
Fassung bis dahin. Der Grundbetrag 2018 (§ 2 Abs 1 Satz 1) ist der Ausgang; die
Anpassung seither ist nach Indexzahlen zu rechnen, die das Gesetz nicht nennt. Das Modell nimmt sie als Eingabe.

## Rechtsprechung

Suche nach dem Gesetzestitel (Vwgh, Lvwg, Vfgh): keine Entscheidung. Nach einzelnen Paragraphen ist nicht gesucht.
Keine Rechtssatzaussage ist in dieses Modul übernommen.

## Befunde

* Der Klubanteil ist der Gesamtbetrag mal Klubmitglieder, geteilt durch alle Klubmitglieder (§ 2 Abs 2). Geht der Bruch
  nicht in Cent auf, regelt das Gesetz die Rundung nicht: das Modell gibt `none` aus.
* In den Jahren 2026 und 2027 findet keine Anpassung des Gesamtbetrags statt (§ 2 Abs 4 Satz 1 in der Fassung LGBl. Nr. 122/2026).
  Der Vorjahresbetrag bleibt, was immer der Index zeigt; erst 2028 beginnt die Anpassung wieder vom Betrag 2027 aus
  (`gesamtbetragCent?`).
* Der Zuschlag von 3 % gilt nur, wenn mehr als 40 % der Landtagsabgeordneten des Klubs Frauen sind; genau 40 % genügen nicht (§ 2 Abs 3).
  Gezählt werden dort nur die Mitglieder des Landtags, für die Aufteilung nach § 2 Abs 2 alle Mitglieder des Klubs.
* Die Neuberechnung nach einer Landtagswahl gilt vom Monatsersten nach der Veränderung an (§ 3 Abs 2).

## Annahmen

* Beträge in Cent (`Nat`). Der Grundbetrag 2018 ist 1.210.900 Euro.
* **Lesart** zur Anpassung (§ 2 Abs 1 Satz 2): Der Faktor ist Index neu durch Index vor einem Jahr; „der Index des zweiten
  Jahres vor dem Finanzierungsjahr“ ist der neue Index, der Vorjahreswert der des Jahres davor. Beide sind Eingaben, das Modell
  rechnet den Index nicht selbst.
* **Annahme** zu § 1 Abs 1 und 3 sowie § 2: Die Funktion `landesbeitragCent?` setzt voraus, dass der Klub rechtzeitig
  einen Antrag gestellt hat (§ 1 Abs 3). Ob das zutrifft, prüft das Modell nicht; `antragsfrist` gibt nur den Tag.
* Die Zahlungstermine „zum Jahresbeginn“ und „zum 1. Juli“ sind der 1. Jänner und der 1. Juli (§ 4 Abs 1).
* Der Antrag (§ 1 Abs 3) und die Veröffentlichung (§ 5 Abs 1) werden nicht verschoben: das Gesetz nennt keinen Rahmen
  für einen Tag auf Samstag, Sonntag oder Feiertag. Die Funktionen geben den Tag des Gesetzes aus; ob ein verschobener
  Tag gilt, ist offen.

## Nicht modelliert

* **§ 1 Abs 1 und Abs 2** (Landesbeiträge nur zur Erfüllung parlamentarischer Aufgaben): Zweckbindung ohne eigene Rechtsfolge.
* **§ 1 Abs 3** nur in der Frist; die Funktion `antragsfrist` gibt nur den letzten Tag; ein Anspruchsverlust wird nicht gerechnet, der Antrag selbst und seine Prüfung sind Eingaben.
* **§ 2 Abs 1 Satz 2, Abs 3 Satz 1 (Unterschied zwischen den Fassungen 2020 und 2026)**: Vorfassungen nicht gerechnet.
* **§ 3 Abs 2 Satz 1 („oder einzustellen“)**: ob eine Veränderung den Beitrag ganz entfallen lässt, ist eine Tatfrage der
  Landtagsdirektion; nicht gerechnet.
* **§ 4 Abs 3** (Rücklage für unvorhergesehene Ausgaben ist zulässig): kein Rechenschritt, nur eine Befugnis.
* **§ 5 Abs 1** (Aufzeichnungen, Prüfung durch Wirtschaftsprüfer, Veröffentlichung in der Amtlichen Linzer Zeitung):
  Pflichten ohne Betrag; nur die Veröffentlichungsfrist ist gerechnet.
* **§ 3 Abs 1** (Mitteilung der Höhe, Überprüfung binnen zwei Wochen, Entscheidung der Landtagspräsidentin oder des
  Landtagspräsidenten): die Frist von zwei Wochen ließe sich rechnen, doch der Rahmen ihrer Verschiebung ist im Gesetz nicht
  genannt (AVG oder Landesrecht offen); deshalb nicht gerechnet.
* **§ 4 Abs 2** (aliquoter Teil des Restbetrags am Ende einer Gesetzgebungsperiode): der Bruch ist nicht eindeutig
  (Monate oder Tage, Bezugsgröße des Restbetrags); nicht gerechnet.
* **§ 4 Abs 1 Satz 2** (früherer Abruf von Beiträgen aus der zweiten Rate auf begründetes Ersuchen): Ermessen, keine Pflicht.
* **§ 5 Abs 2** (Nachfrist, Wirtschaftsprüfer, Veröffentlichung des Ergebnisses): Ermessen und angemessene Frist, nicht gerechnet.
* **§ 6** (Vollziehung durch die Landtagsdirektion): Zuständigkeit ohne Rechtsfolge in der Berechnung.

## Stellen

@nicht-modelliert 10000338/p1/abs1: Anspruch auf Beiträge: wird nicht geprüft.
@nicht-modelliert 10000338/p1/abs2: Verwendungszweck: keine Rechtsfolge in der Berechnung.
@key 10000338/p1/abs3
@nicht-modelliert 10000338/p2/abs1/satz1: Grundbetrag 2018: Ausgangswert, die Funktionen nehmen den Vorjahresbetrag als Eingabe.
@key 10000338/p2/abs1/satz2
@nicht-modelliert 10000338/p2/abs1/satz3-4: Anmerkung ohne Regelung.
@key 10000338/p2/abs2
@key 10000338/p2/abs3/satz1
@nicht-modelliert 10000338/p2/abs3/satz2-3: Anmerkung ohne Regelung.
@key 10000338/p2/abs4/satz1
@nicht-modelliert 10000338/p2/abs4/satz2-3: Anmerkung ohne Regelung.
@nicht-modelliert 10000338/p3/abs1: Mitteilung der Höhe und Überprüfung auf Antrag binnen zwei Wochen ab Zustellung: keine Funktion rechnet diese Frist; wer sie braucht, muss sie selbst berechnen.
@nicht-modelliert 10000338/p3/abs2/satz1: Neuberechnung selbst: nur der Stichtag (Satz 2) ist gerechnet.
@key 10000338/p3/abs2/satz2
@key 10000338/p4/abs1/satz1
@nicht-modelliert 10000338/p4/abs1/satz2: Früherer Abruf auf Ersuchen: Ermessen.
@nicht-modelliert 10000338/p4/abs2: Aliquoter Restbetrag am Ende einer Gesetzgebungsperiode: Bruch nicht eindeutig; keine Funktion rechnet ihn.
@nicht-modelliert 10000338/p4/abs3: Rücklage: Befugnis ohne Rechenschritt.
@nicht-modelliert 10000338/p5/abs1/satz1-2: Aufzeichnungen und Prüfung durch Wirtschaftsprüfer: keine Frist.
@key 10000338/p5/abs1/satz3
@nicht-modelliert 10000338/p5/abs2: Nachfrist und Ersatzprüfung: Ermessen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 1, 2, 3, 4, 5 Oö LKFG | `antragsfrist`, `gesamtbetragAm`, `ohne_zuschlag`, `veroeffentlichungsfrist`

namespace AustrianLawLean.OoeLKFG

open AustrianLawLean.Grundlagen AustrianLawLean.Landtagsklubs

/-- Der Antrag auf einen Landesbeitrag für das Jahr `jahr` ist bis 31. Dezember des Vorjahres zu stellen (§ 1 Abs 3,
bei sonstigem Anspruchsverlust). -/
def antragsfrist (jahr : Nat) : Datum := ⟨jahr - 1, 12, 31⟩

/-- Beispiel: Für 2027 ist der Antrag bis 31. Dezember 2026 zu stellen. -/
example : antragsfrist 2027 = ⟨2026, 12, 31⟩ := by decide

/-- Der Gesamtbetrag eines Jahres in Cent (§ 2 Abs 1 Satz 2, Abs 4 in der Fassung LGBl. Nr. 122/2026). In den Jahren 2026 und 2027
bleibt der Vorjahresbetrag; sonst wird er
mit dem Verhältnis `indexNeu / indexVorjahr` verändert. Die Indizes sind Eingaben (Tariflohnindex, Basis 2006 = 100): `indexNeu`
der Index des zweiten Jahres vor dem Finanzierungsjahr, `indexVorjahr` der Index ein Jahr davor (Lesart). `none`, wenn der Bruch
nicht aufgeht oder der Vorjahresindex 0 ist. -/
def gesamtbetragCent? (jahr vorjahrCent indexNeu indexVorjahr : Nat) : Option Nat :=
  if jahr = 2026 ∨ jahr = 2027 then some vorjahrCent
  else if indexVorjahr ≠ 0 ∧ (vorjahrCent * indexNeu) % indexVorjahr = 0 then
    some (vorjahrCent * indexNeu / indexVorjahr)
  else none

/-- Der Gesamtbetrag am Stichtag: die Fassung des § 2 gilt seit 1. Jänner 2026 (RIS); für Finanzierungsjahre davor ist die
Vorfassung nicht gerechnet: `none`. Die Aussetzung für 2027 gilt erst ab 1. Jänner 2027 (LGBl. Nr. 122/2026); für einen Stichtag
davor ist das Jahr 2027 nicht gerechnet: `none`. -/
def gesamtbetragAm (stichtag : Datum) (jahr vorjahrCent indexNeu indexVorjahr : Nat) : Option Nat :=
  if stichtag.jahr < 2026 ∨ jahr < 2026 ∨ (jahr = 2027 ∧ stichtag.jahr < 2027) then none else gesamtbetragCent? jahr vorjahrCent indexNeu indexVorjahr

/-- Beispiel: Am 31. Dezember 2025 gilt die neue Fassung des § 2 noch nicht. -/
example : gesamtbetragAm ⟨2025, 12, 31⟩ 2026 121090000 110 100 = none := by decide

/-- Beispiel: Für 2027 sagt das Modell an einem Stichtag im Jahr 2026 nichts. -/
example : gesamtbetragAm ⟨2026, 6, 1⟩ 2027 121090000 110 100 = none := by decide

/-- Beispiel: Am 1. Jänner 2026 gilt sie; das Jahr 2026 behält den Vorjahresbetrag. -/
example : gesamtbetragAm ⟨2026, 1, 1⟩ 2026 121090000 110 100 = some 121090000 := by decide

/-- In den Jahren 2026 und 2027 gilt der Vorjahresbetrag, welche Indizes auch vorliegen (§ 2 Abs 4 Satz 1). -/
theorem anpassung_2026_entfaellt (v a b : Nat) : gesamtbetragCent? 2026 v a b = some v := by
  unfold gesamtbetragCent?
  simp

theorem anpassung_2027_entfaellt (v a b : Nat) : gesamtbetragCent? 2027 v a b = some v := by
  unfold gesamtbetragCent?
  simp

/-- Beispiel: 2027 bleibt der Vorjahresbetrag, auch wenn der Index um 10 % steigt (LGBl. Nr. 122/2026). -/
example : gesamtbetragCent? 2027 121090000 110 100 = some 121090000 := by decide

/-- Beispiel: 2028 steigt der Betrag mit dem Index 110 gegen 100 auf 1.331.990,00 Euro aus 1.210.900 Euro. -/
example : gesamtbetragCent? 2028 121090000 110 100 = some 133199000 := by decide

/-- Beispiel: Ein Index, der nicht aufgeht, gibt `none` (Rundung nicht geregelt). -/
example : gesamtbetragCent? 2028 121090001 101 100 = none := by decide

/-- Mehr als 40 % der Mitglieder des Landtags, die dem Klub angehören, sind Frauen (§ 2 Abs 3): `2 * abgeordnete < 5 * frauen`,
also Frauen über 2/5. Klubmitglieder ohne Sitz im Landtag zählen in beiden Zahlen nicht. -/
def frauenanteilUeber40 (frauen abgeordnete : Nat) : Bool := 2 * abgeordnete < 5 * frauen

/-- Beispiel: Genau zwei von fünf Frauen sind 40 % und reichen nicht. -/
example : frauenanteilUeber40 2 5 = false := by decide

/-- Beispiel: Drei von sieben Abgeordneten sind über 40 % (42,9 %). -/
example : frauenanteilUeber40 3 7 = true := by decide

/-- Der Zuschlag von 3 % auf einen Betrag in Cent (§ 2 Abs 3). Geht er nicht in Cent auf, `none`. -/
def zuschlagCent? (betrag : Nat) : Option Nat :=
  if (betrag * 3) % 100 = 0 then some (betrag + betrag * 3 / 100) else none

/-- Beispiel: 100,00 Euro (10.000 Cent) mit Zuschlag: 103,00 Euro (10.300 Cent). -/
example : zuschlagCent? 10000 = some 10300 := by decide

/-- Der Landesbeitrag eines Klubs in Cent (§ 2 Abs 2 und 3): der Klubanteil, und wenn mehr als 40 % der Landtagsabgeordneten
des Klubs Frauen sind, mit dem Zuschlag. `mitglieder` sind alle Mitglieder des Klubs (Abs 2), `abgeordnete` die Mitglieder des Landtags
darunter und `frauen` die Frauen unter diesen (Abs 3). `none`, wenn eine Rundung nötig wäre oder die Zahlen unmöglich sind. -/
def landesbeitragCent? (gesamt mitglieder summe abgeordnete frauen : Nat) : Option Nat :=
  if frauen ≤ abgeordnete ∧ abgeordnete ≤ mitglieder then
    match anteilCent? gesamt mitglieder summe with
    | none => none
    | some a => if frauenanteilUeber40 frauen abgeordnete then zuschlagCent? a else some a
  else none

/-- Ohne den Frauenanteil über 40 % ist der Landesbeitrag der Klubanteil, sonst nichts dazu (bei möglichen Eingaben). -/
theorem ohne_zuschlag (g m s l f : Nat) (h : frauenanteilUeber40 f l = false) (hf : f ≤ l) (hl : l ≤ m) :
    landesbeitragCent? g m s l f = anteilCent? g m s := by
  unfold landesbeitragCent?
  simp only [hf, hl, and_self, ↓reduceIte]
  cases anteilCent? g m s with
  | none => rfl
  | some a => simp [h]

/-- Beispiel: Ein Klub mit 5 von 20 Mitgliedern, davon 1 Frau (20 %), bekommt den Klubanteil ohne Zuschlag. -/
example : landesbeitragCent? 12000000 5 20 5 1 = some 3000000 := by decide

/-- Beispiel: Ein Klub mit 5 von 20 Mitgliedern, davon 3 Frauen (60 %), bekommt den Klubanteil mit 3 % Zuschlag. -/
example : landesbeitragCent? 12000000 5 20 5 3 = some 3090000 := by decide

/-- Beispiel: 2 Frauen unter 4 Abgeordneten (50 %) genügen, auch wenn der Klub mit einem Regierungsmitglied 5 Mitglieder hat
(2 von 5 wären nur 40 %). -/
example : landesbeitragCent? 12000000 5 20 4 2 = some 3090000 := by decide

/-- Die Halbjahresrate in Cent (§ 4 Abs 1): zwei gleiche Raten; geht der Betrag nicht in zwei gleiche Cent-Teile auf, `none`.
Gilt für Jahre ohne Ende einer Gesetzgebungsperiode; die Aufteilung nach § 4 Abs 2 ist nicht gerechnet. -/
def halbjahresrateCent? (jahresbetragCent : Nat) : Option Nat :=
  if jahresbetragCent % 2 = 0 then some (jahresbetragCent / 2) else none

/-- Zahlungstermine nach § 4 Abs 1: die erste Halbjahresrate am Jahresbeginn, die zweite am 1. Juli. -/
def zahlungstermine (j : Nat) : List Datum := [⟨j, 1, 1⟩, ⟨j, 7, 1⟩]

/-- Beispiel: Für 2027 sind es der 1. Jänner und der 1. Juli 2027. -/
example : zahlungstermine 2027 = [⟨2027, 1, 1⟩, ⟨2027, 7, 1⟩] := by decide

/-- Die Veröffentlichung des Prüfberichts ist bis 31. März des Folgejahres fällig (§ 5 Abs 1 Satz 2). -/
def veroeffentlichungsfrist (jahr : Nat) : Datum := ⟨jahr + 1, 3, 31⟩

/-- Beispiel: Der Bericht für 2026 ist bis 31. März 2027 zu veröffentlichen. -/
example : veroeffentlichungsfrist 2026 = ⟨2027, 3, 31⟩ := by decide

/-- Die Neuberechnung nach einer Landtagswahl gilt vom Monatsersten nach der Veränderung (§ 3 Abs 2). -/
example : monatserstesNach ⟨2027, 12, 1⟩ = ⟨2028, 1, 1⟩ := by decide

/-- Grenzfall: Der Vorjahresindex 1 ist ein gültiger Nenner. -/
example : gesamtbetragCent? 2028 121090000 110 1 = some 13319900000 := by decide

/-- Grenzfall: Am 1. Jänner 2027 gilt die Fassung LGBl. Nr. 122/2026, für das Jahr 2027 bleibt der Vorjahresbetrag. -/
example : gesamtbetragAm ⟨2027, 1, 1⟩ 2027 121090000 110 100 = some 121090000 := by decide

/-- Grenzfall: Am 1. Jänner 2026 gilt die Fassung, aber für das Jahr 2025 ist sie nicht gerechnet. -/
example : gesamtbetragAm ⟨2026, 1, 1⟩ 2025 121090000 110 100 = none := by decide

/-- Grenzfall: Ein Zuschlag von 3 % auf 50 Cent sind 1,5 Cent; das geht nicht in ganze Cent auf. -/
example : zuschlagCent? 50 = none := by decide

/-- Grenzfall: Auch 25 Cent ergeben keine ganzen Cent mit 3 %. -/
example : zuschlagCent? 25 = none := by decide

/-- Grenzfall: 9 Cent lassen sich nicht in zwei gleiche Raten teilen. -/
example : halbjahresrateCent? 9 = none := by decide

/-- Grenzfall: 10 Cent ergeben zwei Raten zu 5 Cent. -/
example : halbjahresrateCent? 10 = some 5 := by decide

end AustrianLawLean.OoeLKFG
