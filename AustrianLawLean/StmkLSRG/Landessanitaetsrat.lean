import AustrianLawLean.Grundlagen.Datum

/-!
# Steiermärkisches Landessanitätsratsgesetz: Amtsdauer, Vorsitz, Einberufung und Beschlüsse (§§ 2, 3, 5, 6, 7)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, geltende Fassung am 30. Dezember 2026 (Gesetzesnummer `20001466`; Inkrafttreten am
21. März 2019 nach § 10). Dokumentnummern je Bestimmung:
§ 3 `LST40023382`, § 5 `LST40023384`, § 6 `LST40023385`, § 7 `LST40023386`; alle vier seit 21. März 2019 unverändert
(im RIS keine frühere Fassung dieser Bestimmungen). Die Novelle LGBl. Nr. 68/2025 (Informationsfreiheit) hat § 4 und § 9a
geändert, nicht die hier modellierten Bestimmungen.

Zitate (wörtlich; Quelle aller Zitate: Rechtsinformationssystem des Bundes, RIS, CC BY 4.0):
* **§ 3 Abs 1 Satz 3** (`LST40023382`): „Nach Ablauf der Gesetzgebungsperiode üben die bisherigen Mitglieder ihre Funktion bis zur Bestellung der neuen Mitglieder weiter aus, längstens jedoch sechs Monate.“
* **§ 5 Satz 2 bis 4** (`LST40023384`): „Für die Wahl ist die Anwesenheit von mehr als der Hälfte der Mitglieder erforderlich. Gewählt ist, wer mehr als die Hälfte der Stimmen auf sich vereint. Über Verlangen von mindestens drei der anwesenden Mitglieder ist eine schriftliche geheime Wahl durchzuführen.“
* **§ 6 Abs 2** (`LST40023385`): „Die/Der Vorsitzende hat den Landessanitätsrat nach Bedarf einzuberufen, jedoch zumindest zweimal jährlich, und wenn die Landesregierung, die Landeshauptfrau/der Landeshauptmann oder zwei Mitglieder des Landessanitätsrates es verlangen.“
* **§ 6 Abs 3** (`LST40023385`): „Solange keine Vorsitzende/kein Vorsitzender gewählt ist, steht die Einberufung von Sitzungen der Leiterin/dem Leiter der für die Angelegenheiten der Landessanitätsdirektion zuständigen Organisationseinheit des Amtes der Landesregierung zu.“
* **§ 7 Abs 1** (`LST40023386`): „Der Landessanitätsrat ist beschlussfähig, wenn die Hälfte der Mitglieder anwesend ist, darunter jedenfalls die/der Vorsitzende oder deren/dessen Stellvertretung.“
* **§ 7 Abs 2 und 3** (`LST40023386`): „Ein Beschluss des Landessanitätsrates kommt zustande, wenn die einfache Mehrheit der Anwesenden dafür stimmt. Stimmenthaltung gilt als Ablehnung.“ – „Die/der Vorsitzende gibt die Stimme zuletzt ab; diese gibt bei Stimmengleichheit den Ausschlag.“
* **§ 7 Abs 4 und 5** (`LST40023386`): „Über Verlangen von zumindest drei der anwesenden Mitglieder ist eine schriftliche geheime Abstimmung durchzuführen.“ – „Ein Umlaufbeschluss kommt nur zustande, wenn alle Mitglieder ihre Stimme abgegeben haben.“

## Geltungsbeginn

Das Gesetz gilt seit 21. März 2019 (§ 10). Es ersetzt das Gesetz über den Landessanitätsrat, LGBl. Nr. 40/2002 (§ 11). Die
modellierten Bestimmungen gelten ohne Änderung seit diesem Tag; ein Sachverhalt vor dem 21. März 2019 ist mit diesem Modell nicht
zu beurteilen (das Gesetz von 2002 ist nicht modelliert). Die Übergangsregel des § 9 (Bestellung binnen drei Monaten; bisherige
Mitglieder bleiben längstens sechs Monate) ist im Modell nur als Grenze von § 3 Abs 1 Satz 3 enthalten.

## Rechtsprechung

Abfrage am 30. Dezember 2026 beim RIS nach „Landessanitätsrat“ (Justiz, Vwgh, Vfgh, BVwG, Lvwg; Rechtssätze und Text):
keine Entscheidung legt §§ 3, 5, 6 oder 7 dieses Gesetzes aus. Der OGH (12 Ob 197/97b) und der VwGH (2013/11/0263) erwähnen den
steirischen Landessanitätsrat nur als Gutachter im Krankenanstaltenrecht; der VfGH (G 178/2014, V 90/2014) betrifft Tirol. Nicht
gelesen sind die übrigen Treffer der VfGH- und VwGH-Listen sowie die Lvwg-Treffer. Das Modell stützt sich auf keine Entscheidung;
Lesarten sind unten als solche genannt.

## Annahmen

* **Zählwerte sind Eingaben.** Anwesende, Stimmen, Verlangende und Monate sind Eingaben ohne Voreinstellung. Die Zahl der
  Mitglieder ist eine Eigenschaft des Gesetzes (§ 2 Abs 1), siehe unten.
* **Zahl der Mitglieder (§ 2 Abs 1) (Lesart):** Es zählen die Sitze: der Leiter der Organisationseinheit (Z 1), eine Person des
  Gesundheitsfonds (Z 2) und neun Mitglieder (Z 3), zusammen elf. Ersatzmitglieder (§ 3 Abs 7) zählen nicht mit. Ein unbesetzter
  Sitz verändert die Zahl der Mitglieder im Gesetz nicht.
* **„Stimmen“ bei der Wahl (§ 5 Satz 3) (Lesart):** Gezählt werden die abgegebenen Stimmen; ein Mitglied, das keine Stimme abgibt,
  zählt für die Wahl nicht als Stimme. Das Gesetz sagt das nicht ausdrücklich.
* **Vorsitz bei Abstimmung (§ 7 Abs 2 und 3) (Lesart):** Der Vorsitz zählt zu den Anwesenden und gibt seine Stimme zuletzt ab.
  Bei Gleichstand der Stimmen (dafür gleich viele wie Ablehnung und Enthaltung) entscheidet seine Stimme; gibt er sie dafür ab,
  ist der Antrag angenommen.
* **Umlauf (§ 7 Abs 5) (Lesart):** Die Mehrheit wird wie in einer Sitzung über alle Mitglieder gerechnet. Das Gesetz nennt für den
  Umlauf keine eigene Mehrheit.
* **Einberufung (§ 6 Abs 2): Tagesordnung.** „Dem Verlangen … ist der Vorschlag einer Tagesordnung anzuschließen“ ist eine
  Ordnungsvorschrift ohne genannte Rechtsfolge. Ein Verlangen ohne Vorschlag ist deshalb nicht unwirksam; das Modell verlangt den
  Vorschlag nicht als Voraussetzung.
* **Frist für die Einberufung** nennt das Gesetz nicht (Satz „zumindest zweimal jährlich“ ist eine Pflicht ohne Frist). Ein Modell
  dafür gibt es nicht; eine Frist ergibt sich erst aus der Geschäftsordnung (Verordnung 20000060 § 5 Abs 3: „binnen angemessener Frist“).
* **Drei-Tage-Frist des Umlaufs (§ 7 Abs 5):** nicht modelliert. Ein Fristende nach § 903 ABGB oder Grundlagen/Fristende wird nicht
  gerechnet.

## Befunde

* **Beschlussfähigkeit verlangt den Vorsitz oder seine Stellvertretung (`beschlussfaehig`)**: Mit elf Mitgliedern genügt die Hälfte
  der Mitglieder, also sechs Anwesende, wenn darunter der Vorsitz oder die Stellvertretung ist (§ 7 Abs 1). Fünf genügen nicht,
  und ohne den Vorsitz oder seine Stellvertretung ist der Landessanitätsrat nicht beschlussfähig, auch wenn alle anwesend sind.
* **„Die Hälfte“ und „mehr als die Hälfte“ fallen bei elf Mitgliedern zusammen (`halb_gleich_mehr_als_halb`)**: § 7 Abs 1 verlangt
  „die Hälfte“, § 5 Satz 2 „mehr als die Hälfte“. Bei einer ungeraden Zahl wie elf ist beides dieselbe Schwelle: sechs (`omega`). Bei einer
  geraden Zahl (etwa zehn Mitglieder nach einem Wegfall) würden sie auseinandergehen; das Gesetz sagt dazu nichts.
* **Wahl mit Anwesenheit und Mehrheit (`gewaehlt`, `wahlAnwesenheit`)**: Zur Wahl sind mehr als die Hälfte der Mitglieder anwesend
  (sechs von elf), und gewählt ist, wer mehr als die Hälfte der abgegebenen Stimmen hat (Lesart oben).
* **Geheime Abstimmung auf Verlangen von drei (`geheimVerlangt`)**: Die Schwelle ist für Wahl (§ 5) und Abstimmung (§ 7 Abs 4) je
  drei anwesende Mitglieder. Die Geschäftsordnung (Verordnung 20000060 § 7 Abs 3) nennt dagegen „mindestens vier“. Das Modell folgt
  dem Gesetz, weil es ranghöher ist; der Widerspruch ist offen (siehe PR).
* **Stimmenthaltung zählt als Nein (`beschlossen`)**: Ein Antrag ist angenommen, wenn mehr als die Hälfte der Anwesenden dafür
  stimmt; bei Gleichstand entscheidet der Vorsitz (Lesart oben). Eine Enthaltung bringt keine Stimme dafür.
* **Umlauf nur mit allen Stimmen (`umlaufBeschlossen`)**: Auch eine klare Mehrheit der elf kommt nicht zustande, wenn eines der
  Mitglieder keine Stimme abgegeben hat (§ 7 Abs 5 Satz 3).
* **Einberufung auf Verlangen (`einberufungVerlangt`)**: Das Verlangen der Landesregierung, der Landeshauptfrau oder des
  Landeshauptmanns oder von zwei Mitgliedern verpflichtet den Vorsitz, ohne Frist (§ 6 Abs 2).
* **Wer beruft ein, solange kein Vorsitz gewählt ist (`einberufer`)**: Solange der Vorsitz fehlt, beruft die Leitung der
  Organisationseinheit der Landesregierung ein (§ 6 Abs 3). Eine Lücke gibt es nicht: die Befugnis hat immer genau einer.
* **Weiterausüben nach der Gesetzgebungsperiode (`weiterAusuebungZulaessig`)**: Die bisherigen Mitglieder bleiben im Amt
  längstens sechs Monate nach Ende der Gesetzgebungsperiode (§ 3 Abs 1 Satz 3); vor dem 21. März 2019 gibt es keine Antwort (`none`). Die Grenze wird in ganzen Monaten gerechnet
  (Lesart: Sechs Monate ab dem letzten Tag der Periode mit `Datum.plusMonate`; Monatsende-Klemme wie im Modul `Datum`).

## Nicht modelliert

* **§ 2 Abs 2 und 3 (Teilnahme ohne Stimmrecht, Beiziehung):** Verfahren ohne Zahl oder Frist.
* **§ 3 Abs 1 Satz 1 und 2, Abs 2 (Bestellung, Vorschlagsrechte):** Verfahren und Ermessen der Landesregierung, keine Rechnung.
* **§ 3 Abs 4 bis 7 (vorzeitiges Ausscheiden, Nachbestellung, Ersatzmitglieder):** Gründe, die eine Wertung verlangen (Pflichtverletzung,
  schwerwiegende Gründe); die Nachbestellung folgt Abs 2.
* **§ 4 (Pflichten, Geheimhaltung, Befangenheit nach § 7 AVG):** Wertungen; die Geheimhaltung wird in der Fassung 2025 geändert und ist nicht
  Teil dieses Moduls.
* **§ 6 Abs 1 (Sitzungen als Form) und die Fristen zum Einberufen:** keine Rechnung (siehe Annahmen).
* **§ 8 (Geschäftsordnung durch Verordnung):** Die Verordnung 20000060 ist ein eigenes Vorhaben.
* **§ 9 (Übergang), § 9a (personenbezogene Bezeichnungen), § 10a (Inkrafttreten der Novelle 2025), § 11 (Außerkrafttreten):** siehe
  Geltungsbeginn.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 3, 5, 6, 7 Landessanitätsratsgesetz Steiermark | `beschlussfaehig`, `beschlossen`, `umlaufBeschlossen`

namespace AustrianLawLean.StmkLSRG.Landessanitaetsrat

open AustrianLawLean.Grundlagen

/-- Zahl der Sitze nach § 2 Abs 1: der Leiter der Organisationseinheit (Z 1), eine Person des Gesundheitsfonds (Z 2) und neun Mitglieder
    (Z 3). Ersatzmitglieder zählen nicht (Lesart, siehe Annahmen). @key 20001466/p2/abs1 -/
def mitgliederZahl : Nat := 1 + 1 + 9

theorem mitgliederZahl_elf : mitgliederZahl = 11 := rfl

/-- Geltungsbeginn des Gesetzes: der Tag nach der Kundmachung (§ 10), der 21. März 2019. Vor diesem Tag gibt es das Gesetz nicht. -/
def geltungsbeginn : Datum := { jahr := 2019, monat := 3, tag := 21 }

/-- Weiterausüben nach dem Ende der Gesetzgebungsperiode, längstens sechs Monate (§ 3 Abs 1 Satz 3). `ende` ist der letzte Tag der
    Gesetzgebungsperiode, `heute` der Tag der Frage (beide Eingaben). Die Frist rechnet `Datum.plusMonate` (fehlt der Tag im Zielmonat,
    gilt der letzte des Monats; Lesart, das Gesetz sagt dazu nichts). Vor dem Geltungsbeginn `none`. @key 20001466/p3/abs1
    @nicht-modelliert 20001466/p3/abs2: Vorschlagsrechte, Bestellung durch die Landesregierung, keine Rechnung
    @nicht-modelliert 20001466/p3/abs4: Ausscheiden aus Gründen, die eine Wertung verlangen -/
def weiterAusuebungZulaessig (ende heute : Datum) : Option Bool :=
  if Datum.lt heute geltungsbeginn then none
  else some (Datum.le heute (Datum.plusMonate ende 6))

theorem weiterAusuebung_grenze :
    weiterAusuebungZulaessig { jahr := 2026, monat := 6, tag := 30 } { jahr := 2026, monat := 12, tag := 30 } = some true ∧
    weiterAusuebungZulaessig { jahr := 2026, monat := 6, tag := 30 } { jahr := 2026, monat := 12, tag := 31 } = some false := by
  decide

/-- Monatsende-Klemme: Ende 31. August 2026 plus sechs Monate ist der 28. Februar 2027 (Lesart, siehe Annahmen). -/
theorem weiterAusuebung_monatsende :
    weiterAusuebungZulaessig { jahr := 2026, monat := 8, tag := 31 } { jahr := 2027, monat := 2, tag := 28 } = some true ∧
    weiterAusuebungZulaessig { jahr := 2026, monat := 8, tag := 31 } { jahr := 2027, monat := 3, tag := 1 } = some false := by
  decide

/-- Am ersten Tag des Gesetzes gilt die Regel schon; am Tag davor gibt es keine Antwort. -/
theorem weiterAusuebung_geltungsbeginn_tag :
    weiterAusuebungZulaessig { jahr := 2019, monat := 3, tag := 1 } { jahr := 2019, monat := 3, tag := 21 } = some true ∧
    weiterAusuebungZulaessig { jahr := 2019, monat := 3, tag := 1 } { jahr := 2019, monat := 3, tag := 20 } = none := by
  decide

theorem weiterAusuebung_vor_geltungsbeginn :
    weiterAusuebungZulaessig { jahr := 2019, monat := 3, tag := 1 } { jahr := 2019, monat := 3, tag := 20 } = none := by
  decide

/-- Wahl des Vorsitzes: mehr als die Hälfte der Mitglieder muss anwesend sein (§ 5 Satz 2). @key 20001466/p5 -/
def wahlAnwesenheit (anwesend : Nat) : Bool :=
  decide (mitgliederZahl < 2 * anwesend)

/-- Gewählt ist, wer mehr als die Hälfte der abgegebenen Stimmen erhält (§ 5 Satz 3; Lesart: abgegebene Stimmen, siehe Annahmen). @key 20001466/p5 -/
def gewaehlt (stimmen abgegeben : Nat) : Bool :=
  decide (abgegeben < 2 * stimmen)

/-- Geheime Wahl oder Abstimmung auf Verlangen von mindestens drei anwesenden Mitgliedern (§ 5 Satz 4 und § 7 Abs 4).
    @key 20001466/p7/abs4 -/
def geheimVerlangt (anwesendeVerlangende : Nat) : Bool :=
  decide (3 ≤ anwesendeVerlangende)

/-- Beschlussfähigkeit (§ 7 Abs 1): die Hälfte der Mitglieder anwesend, darunter der Vorsitz oder seine Stellvertretung.
    Die Hälfte wird als mindestens die Hälfte gelesen (`mitgliederZahl ≤ 2 · anwesend`). @key 20001466/p7/abs1 -/
def beschlussfaehig (anwesend : Nat) (vorsitzOderStellvertretung : Bool) : Bool :=
  vorsitzOderStellvertretung && decide (mitgliederZahl ≤ 2 * anwesend)

/-- Beschluss (§ 7 Abs 2 und 3): mehr als die Hälfte der Anwesenden stimmt dafür; bei Gleichstand entscheidet der Vorsitz, der zuletzt
    stimmt (Lesart: der Vorsitz zählt zu den Anwesenden, Stimmenthaltung ist Ablehnung). `dafuer` zählt die Stimmen dafür, einschließlich
    der des Vorsitzes. @key 20001466/p7/abs2 -/
def beschlossen (anwesend dafuer : Nat) (vorsitzDafuer : Bool) : Bool :=
  decide (anwesend < 2 * dafuer) || (decide (2 * dafuer = anwesend) && vorsitzDafuer)

/-- Umlaufbeschluss (§ 7 Abs 5): nur wenn alle Mitglieder ihre Stimme abgegeben haben; die Mehrheit wird über alle Mitglieder gerechnet
    (Lesart). @key 20001466/p7/abs5 -/
def umlaufBeschlossen (abgegeben dafuer : Nat) (vorsitzDafuer : Bool) : Bool :=
  decide (abgegeben = mitgliederZahl) && beschlossen mitgliederZahl dafuer vorsitzDafuer

/-- Befugt zur Einberufung nach § 6 Abs 3. -/
inductive Einberufer where
  | vorsitz
  | leiterOrganisation
  deriving DecidableEq, Repr

/-- Einberufungsbefugnis (§ 6 Abs 2 und 3): solange kein Vorsitz gewählt ist, beruft die Leitung der Organisationseinheit ein.
    @key 20001466/p6/abs3 -/
def einberufer (vorsitzGewaehlt : Bool) : Einberufer :=
  if vorsitzGewaehlt then .vorsitz else .leiterOrganisation

/-- Einberufung auf Verlangen (§ 6 Abs 2): Die Landesregierung, die Landeshauptfrau oder der Landeshauptmann oder zwei Mitglieder verpflichten
    den Vorsitz; eine Frist nennt das Gesetz nicht. Die Tagesordnung ist eine Ordnungsvorschrift (siehe Annahmen). @key 20001466/p6/abs2 -/
def einberufungVerlangt (regierungOderLandeshauptmann : Bool) (zweiMitglieder : Nat) : Bool :=
  regierungOderLandeshauptmann || decide (2 ≤ zweiMitglieder)

/-! ## Beispiele und Sätze -/

example : beschlussfaehig 6 true = true ∧ beschlussfaehig 5 true = false ∧ beschlussfaehig 11 false = false := by
  decide

example : wahlAnwesenheit 6 = true ∧ wahlAnwesenheit 5 = false := by decide

example : gewaehlt 4 7 = true ∧ gewaehlt 3 6 = false := by decide

example : geheimVerlangt 3 = true ∧ geheimVerlangt 2 = false := by decide

example : beschlossen 8 5 false = true ∧ beschlossen 8 4 true = true ∧ beschlossen 8 4 false = false ∧ beschlossen 8 3 true = false := by
  decide

example : umlaufBeschlossen 11 6 false = true ∧ umlaufBeschlossen 10 10 true = false := by decide

example : einberufer true = .vorsitz ∧ einberufer false = .leiterOrganisation := ⟨rfl, rfl⟩

example : einberufungVerlangt true 0 = true ∧ einberufungVerlangt false 1 = false ∧ einberufungVerlangt false 2 = true := by decide


/-- Die Hälfte der Mitglieder (`≤`) und mehr als die Hälfte (`<`) fallen bei elf Mitgliedern zusammen: beide Schwellen sind sechs. -/
theorem halb_gleich_mehr_als_halb (a : Nat) : mitgliederZahl ≤ 2 * a ↔ mitgliederZahl < 2 * a := by
  simp only [mitgliederZahl]
  omega

/-- Ohne den Vorsitz oder seine Stellvertretung ist der Landessanitätsrat nicht beschlussfähig, auch bei voller Besetzung. -/
theorem stmk_beschlussfaehig_ohne_vorsitz (a : Nat) : beschlussfaehig a false = false := by
  simp [beschlussfaehig]

/-- Stimmenthaltung zählt als Ablehnung: Stimmen dafür, die nicht die Mehrheit erreichen, genügen nicht, auch bei Enthaltungen. -/
theorem beschlossen_mehrheit (anwesend dafuer : Nat) (vorsitz : Bool) (h : anwesend < 2 * dafuer) :
    beschlossen anwesend dafuer vorsitz = true := by
  simp [beschlossen, h]

/-- Der Vorsitz entscheidet einen Gleichstand; ein Gleichstand ohne Ja-Stimme des Vorsitzes ist abgelehnt. -/
theorem beschlossen_gleichstand (anwesend dafuer : Nat) (h : 2 * dafuer = anwesend) :
    beschlossen anwesend dafuer true = true ∧ beschlossen anwesend dafuer false = false := by
  constructor <;> simp [beschlossen, h]

/-- Ein Umlauf ohne die Stimme eines Mitglieds kommt nicht zustande, auch bei klarer Mehrheit (§ 7 Abs 5 Satz 3). -/
theorem umlauf_ohne_alle_stimmen (dafuer : Nat) (v : Bool) : umlaufBeschlossen (mitgliederZahl - 1) dafuer v = false := by
  have h : mitgliederZahl - 1 ≠ mitgliederZahl := by
    simp only [mitgliederZahl]
    omega
  simp [umlaufBeschlossen, h]

end AustrianLawLean.StmkLSRG.Landessanitaetsrat
