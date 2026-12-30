import AustrianLawLean.Grundlagen.Datum

/-!
# Steiermärkisches Landessanitätsratsgesetz: Amtsdauer, Vorsitz, Einberufung und Beschlüsse (§§ 2, 3, 5, 6, 7)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, geltende Fassung am 30. Dezember 2026 (Gesetzesnummer `20001466`; Inkrafttreten am
21. März 2019 nach § 10). Dokumentnummern je Bestimmung: § 2 `LST40023381`, § 3 `LST40023382`, § 5 `LST40023384`,
§ 6 `LST40023385`, § 7 `LST40023386`; alle seit 21. März 2019 unverändert (im RIS keine frühere Fassung dieser Bestimmungen).
Die Novelle LGBl. Nr. 68/2025 (Informationsfreiheit) hat § 4 und § 9a geändert, nicht die hier modellierten Bestimmungen.

Zitate (wörtlich; Quelle aller Zitate: Rechtsinformationssystem des Bundes, RIS, CC BY 4.0):
* **§ 3 Abs 1 Satz 3** (`LST40023382`): „Nach Ablauf der Gesetzgebungsperiode üben die bisherigen Mitglieder ihre Funktion bis zur Bestellung der neuen Mitglieder weiter aus, längstens jedoch sechs Monate.“
* **§ 5 Satz 2 bis 4** (`LST40023384`): „Für die Wahl ist die Anwesenheit von mehr als der Hälfte der Mitglieder erforderlich. Gewählt ist, wer mehr als die Hälfte der Stimmen auf sich vereint. Über Verlangen von mindestens drei der anwesenden Mitglieder ist eine schriftliche geheime Wahl durchzuführen.“
* **§ 6 Abs 2** (`LST40023385`): „Die/Der Vorsitzende hat den Landessanitätsrat nach Bedarf einzuberufen, jedoch zumindest zweimal jährlich, und wenn die Landesregierung, die Landeshauptfrau/der Landeshauptmann oder zwei Mitglieder des Landessanitätsrates es verlangen.“
* **§ 6 Abs 3** (`LST40023385`): „Solange keine Vorsitzende/kein Vorsitzender gewählt ist, steht die Einberufung von Sitzungen der Leiterin/dem Leiter der für die Angelegenheiten der Landessanitätsdirektion zuständigen Organisationseinheit des Amtes der Landesregierung zu.“
* **§ 7 Abs 1** (`LST40023386`): „Der Landessanitätsrat ist beschlussfähig, wenn die Hälfte der Mitglieder anwesend ist, darunter jedenfalls die/der Vorsitzende oder deren/dessen Stellvertretung.“
* **§ 7 Abs 2 und 3** (`LST40023386`): „Ein Beschluss des Landessanitätsrates kommt zustande, wenn die einfache Mehrheit der Anwesenden dafür stimmt. Stimmenthaltung gilt als Ablehnung.“ – „Die/der Vorsitzende gibt die Stimme zuletzt ab; diese gibt bei Stimmengleichheit den Ausschlag.“
* **§ 7 Abs 4 und 5** (`LST40023386`): „Über Verlangen von zumindest drei der anwesenden Mitglieder ist eine schriftliche geheime Abstimmung durchzuführen.“ – „Ein Umlaufbeschluss kommt nur zustande, wenn alle Mitglieder ihre Stimme abgegeben haben.“

## Geltungsbeginn

Das Gesetz gilt seit 21. März 2019 (§ 10: der Tag nach der Kundmachung). Es ersetzt das Gesetz über den Landessanitätsrat,
LGBl. Nr. 40/2002 (§ 11), das nicht modelliert ist. Die Funktionen geben vor dem 21. März 2019 keine Antwort (`none`), für
Perioden, die schon vor diesem Tag endeten, ebenso. Die Übergangsregel des § 9 (Bestellung binnen drei Monaten; bisherige
Mitglieder bleiben längstens sechs Monate) ist nicht modelliert; im Modell steht nur die Grenze von § 3 Abs 1 Satz 3.

## Rechtsprechung

Abfrage am 30. Dezember 2026 beim RIS nach „Landessanitätsrat“ (Justiz, Vwgh, Vfgh, BVwG, Lvwg; Rechtssätze und Text):
unter den gelesenen Entscheidungen legt keine §§ 3, 5, 6 oder 7 dieses Gesetzes aus. Der OGH (12 Ob 197/97b) und der VwGH (2013/11/0263) erwähnen den
steirischen Landessanitätsrat nur als Gutachter im Krankenanstaltenrecht; der VfGH (G 178/2014, V 90/2014) betrifft Tirol. Nicht
gelesen sind die übrigen Treffer der VfGH- und VwGH-Listen sowie die Lvwg-Treffer. Das Modell stützt sich auf keine Entscheidung;
Lesarten sind unten als solche genannt.

## Annahmen

* **Zählwerte sind Eingaben.** Anwesende, Stimmen, Verlangende, Monate und die Tatsachen „Bestellung erfolgt“, ‚Beschlussfähigkeit
  gegeben‘ und „dringend und begründet“ sind Eingaben ohne Voreinstellung. Die Zahl der Mitglieder ist eine Eigenschaft des Gesetzes (§ 2 Abs 1).
* **Mitgliederzahl (§ 2 Abs 1) (Lesart):** Es zählen die Sitze: der Leiter der Organisationseinheit (Z 1), eine Person des
  Gesundheitsfonds (Z 2) und neun Mitglieder (Z 3), zusammen elf. Ersatzmitglieder (§ 3 Abs 7) zählen nicht mit. Ein unbesetzter
  Sitz verändert die Zahl nicht.
* **Weiterausüben (§ 3 Abs 1 Satz 3) nur für bestellte Mitglieder:** Satz 1 bezieht sich auf die Mitglieder nach § 2 Abs 1 Z 2
  und 3. Die Leitung nach Z 1 ist kraft Amtes Mitglied und fällt nicht unter die Frist; das Modell rechnet sie nicht.
* **Monatsrechnung (Lesart):** Sechs Monate ab dem letzten Tag der Periode mit `Datum.plusMonate`; fehlt der Tag im Zielmonat, gilt
  der letzte des Monats. Das Gesetz sagt dazu nichts.
* **„Stimmen“ bei der Wahl (§ 5 Satz 3) (Lesart):** Gezählt werden die abgegebenen Stimmen.
* **Vorsitz bei Abstimmung (§ 7 Abs 2 und 3) (Lesart):** Der Vorsitz zählt zu den Anwesenden und den Stimmen dafür. Bei Gleichstand
  entscheidet seine Stimme; gibt er sie dafür ab, ist der Antrag angenommen. Vertritt die Stellvertretung den Vorsitz, gilt die
  Regel für den Vorsitz nicht ausdrücklich; das Modell gibt beim Gleichstand `none`
  (`beschlossenUnterStellvertretung`).
* **Umlauf (§ 7 Abs 5) (Lesart):** Die Mehrheit wird wie in einer Sitzung über alle Mitglieder gerechnet. Dringlichkeit und ein
  begründeter Antrag sind Voraussetzungen, die das Modell als Eingabe nimmt, nicht prüft.
* **Einberufung (§ 6 Abs 2): Tagesordnung und Pflicht.** „Dem Verlangen … ist der Vorschlag einer Tagesordnung anzuschließen“ ist
  eine Ordnungsvorschrift ohne Rechtsfolge; kein Ausschlussgrund. Die Pflicht „zumindest zweimal jährlich“ ist nicht modelliert.
* **Frist für die Einberufung** nennt das Gesetz nicht. Die Geschäftsordnung (Verordnung 20000060 § 5 Abs 3) sagt
  ‚binnen angemessener Frist‘ und verlangt für dieses Verlangen drei Mitglieder; § 6 Abs 2 des Gesetzes lässt zwei genügen. Das Modell
  folgt dem Gesetz; der Widerspruch ist offen.
* **Drei-Tage-Frist des Umlaufs (§ 7 Abs 5):** nicht modelliert; kein Fristende gerechnet.
* **Unmögliche Eingaben** (mehr Stimmen als Anwesende, mehr Stimmen als abgegeben) ergeben `none`, nie eine Antwort.

## Befunde

* **Beschlussfähigkeit verlangt den Vorsitz oder seine Stellvertretung (`beschlussfaehig`)**: Mit elf Mitgliedern genügen sechs
  Anwesende, wenn darunter der Vorsitz oder die Stellvertretung ist (§ 7 Abs 1). Fünf genügen nicht, und ohne den Vorsitz oder seine
  Stellvertretung ist der Landessanitätsrat nicht beschlussfähig, auch bei voller Besetzung. Beschlüsse setzen die Beschlussfähigkeit
  voraus (`beschlossen`, `quorum`), Wahlen die Anwesenheit nach § 5 Satz 2 (`gewaehlt`).
* **„Die Hälfte“ und „mehr als die Hälfte“ fallen bei elf Mitgliedern zusammen (`halb_gleich_mehr_als_halb`)**: § 7 Abs 1 verlangt
  „die Hälfte“, § 5 Satz 2 „mehr als die Hälfte“. Bei elf Mitgliedern liegt die Schwelle bei sechs; bewiesen für die feste Zahl elf.
* **Wahl mit Anwesenheit und Mehrheit (`gewaehlt`, `wahlAnwesenheit`)**: Zur Wahl sind mehr als die Hälfte der Mitglieder anwesend
  (sechs von elf), und gewählt ist, wer mehr als die Hälfte der abgegebenen Stimmen hat (Lesart oben).
* **Geheime Abstimmung auf Verlangen von drei (`geheimVerlangt`)**: Die Schwelle ist für Wahl (§ 5) und Abstimmung (§ 7 Abs 4) je
  drei anwesende Mitglieder. Die Geschäftsordnung (Verordnung 20000060 § 7 Abs 3) nennt dagegen „mindestens vier“. Das Modell folgt
  dem Gesetz, weil es ranghöher ist; der Widerspruch zwischen Gesetz und Verordnung ist offen.
* **Stimmenthaltung zählt als Nein (`beschlossen`)**: Ein Antrag ist angenommen, wenn mehr als die Hälfte der Anwesenden dafür
  stimmt, bei Gleichstand entscheidet der Vorsitz, und nur bei erfüllter Beschlussfähigkeit (Lesart oben).
* **Umlauf nur mit allen Stimmen (`umlaufBeschlossen`)**: Auch eine klare Mehrheit der elf kommt nicht zustande, wenn eines der
  Mitglieder keine Stimme abgegeben hat (§ 7 Abs 5 Satz 3).
* **Einberufung auf Verlangen (`einberufungVerlangt`)**: Das Verlangen der Landesregierung, der Landeshauptfrau oder des
  Landeshauptmanns oder von zwei Mitgliedern verpflichtet den Vorsitz zur Einberufung, ohne Frist (§ 6 Abs 2). Die Pflicht zur
  Mindestzahl (zweimal jährlich) ist davon getrennt und nicht modelliert.
* **Wer beruft ein, solange kein Vorsitz gewählt ist (`einberufer`)**: Solange der Vorsitz fehlt, beruft die Leitung der
  Organisationseinheit ein (§ 6 Abs 3). Ob die Stellvertretung bei verhindertem Vorsitz einberuft, sagt § 6 nicht (nicht modelliert).
* **Weiterausüben nach der Gesetzgebungsperiode (`weiterAusuebungZulaessig`)**: Die bisherigen Mitglieder bleiben im Amt
  längstens sechs Monate nach Ende der Periode oder bis zur Bestellung der neuen, je nachdem, was früher eintritt (§ 3 Abs 1 Satz 3).

## Nicht modelliert

* **§ 2 Abs 2 und 3 (Teilnahme ohne Stimmrecht, Beiziehung):** Verfahren ohne Zahl oder Frist.
* **§ 3 Abs 1 Satz 1 und 2, Abs 2 (Bestellung, Vorschlagsrechte):** Verfahren und Ermessen der Landesregierung, keine Rechnung.
* **§ 3 Abs 4 bis 7 (vorzeitiges Ausscheiden, Nachbestellung, Ersatzmitglieder):** Gründe, die eine Wertung verlangen.
* **§ 4 (Pflichten, Geheimhaltung, Befangenheit nach § 7 AVG):** Wertungen; die Geheimhaltung ist 2025 geändert und nicht Teil dieses Moduls.
* **§ 5 Satz 1 (Wahl aus der Mitte):** keine Zahl.
* **§ 6 Abs 1 (Sitzungen als Form) und die Mindestzahl zweimal jährlich:** keine Rechnung (siehe Annahmen).
* **§ 7 Abs 3 Satz 1 (mündliche Stimmabgabe), Abs 5 Satz 1 und 2 (Dringlichkeit, drei Tage):** siehe Annahmen.
* **§ 8 (Geschäftsordnung durch Verordnung):** Die Verordnung 20000060 ist ein eigenes Vorhaben.
* **§ 9 (Übergang), § 9a (personenbezogene Bezeichnungen), § 10a (Inkrafttreten der Novelle 2025), § 11 (Außerkrafttreten):** siehe Geltungsbeginn.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 2, 3, 5, 6, 7 Landessanitätsratsgesetz Steiermark | `beschlussfaehig`, `beschlossen`, `umlaufBeschlossen`

namespace AustrianLawLean.StmkLSRG.Landessanitaetsrat

open AustrianLawLean.Grundlagen

/-- Zahl der Sitze nach § 2 Abs 1: der Leiter der Organisationseinheit (Z 1), eine Person des Gesundheitsfonds (Z 2) und neun Mitglieder
    (Z 3). Ersatzmitglieder zählen nicht (Lesart, siehe Annahmen). @key 20001466/p2/abs1
    @nicht-modelliert 20001466/p2/abs2: Teilnahme ohne Stimmrecht und Beiziehung, keine Zahl
    @nicht-modelliert 20001466/p2/abs3: Beiziehung weiterer Fachkundiger, keine Zahl -/
def mitgliederZahl : Nat := 1 + 1 + 9

theorem mitgliederZahl_elf : mitgliederZahl = 11 := rfl

/-- Geltungsbeginn des Gesetzes: der Tag nach der Kundmachung (§ 10), der 21. März 2019. -/
def geltungsbeginn : Datum := { jahr := 2019, monat := 3, tag := 21 }

/-- Weiterausüben nach dem Ende der Gesetzgebungsperiode (§ 3 Abs 1 Satz 3): längstens sechs Monate, und nicht mehr, sobald die neuen
    Mitglieder bestellt sind. `ende` ist der letzte Tag der Periode, `heute` der Tag der Frage, `neuBestellt` die Eingabe, ob die
    Nachfolger schon bestellt sind. Die Frist rechnet `Datum.plusMonate` (Lesart). Vor dem Geltungsbeginn, auch für eine Periode, die
    davor endete, `none`. @key 20001466/p3/abs1
    @nicht-modelliert 20001466/p3/abs2: Vorschlagsrechte, Bestellung durch die Landesregierung, keine Rechnung
    @nicht-modelliert 20001466/p3/abs3: Vorschlag des Gesundheitsfonds und der Körperschaften, Verfahren
    @nicht-modelliert 20001466/p3/abs4: Ausscheiden aus Gründen, die eine Wertung verlangen
    @nicht-modelliert 20001466/p3/abs5: Nachbestellung für die restliche Dauer, Verfahren nach Abs 2
    @nicht-modelliert 20001466/p3/abs6: Abberufung in derselben Weise, Verfahren
    @nicht-modelliert 20001466/p3/abs7: Ersatzmitglieder, Verweis auf Abs 1 bis 6 -/
def weiterAusuebungZulaessig (ende heute : Datum) (neuBestellt : Bool) : Option Bool :=
  if Datum.lt ende geltungsbeginn || Datum.lt heute geltungsbeginn then none
  else some (!neuBestellt && Datum.le heute (Datum.plusMonate ende 6))

theorem weiterAusuebung_grenze :
    weiterAusuebungZulaessig { jahr := 2026, monat := 6, tag := 30 } { jahr := 2026, monat := 12, tag := 30 } false = some true ∧
    weiterAusuebungZulaessig { jahr := 2026, monat := 6, tag := 30 } { jahr := 2026, monat := 12, tag := 31 } false = some false := by
  decide

/-- Sobald die Nachfolger bestellt sind, endet die Weiterausübung, auch innerhalb der sechs Monate. -/
theorem weiterAusuebung_neu_bestellt :
    weiterAusuebungZulaessig { jahr := 2026, monat := 6, tag := 30 } { jahr := 2026, monat := 10, tag := 1 } true = some false := by
  decide

/-- Monatsende-Klemme (Lesart): Ende 31. August 2026 plus sechs Monate ist der 28. Februar 2027. -/
theorem weiterAusuebung_monatsende :
    weiterAusuebungZulaessig { jahr := 2026, monat := 8, tag := 31 } { jahr := 2027, monat := 2, tag := 28 } false = some true ∧
    weiterAusuebungZulaessig { jahr := 2026, monat := 8, tag := 31 } { jahr := 2027, monat := 3, tag := 1 } false = some false := by
  decide

/-- Geltungsbeginn: am 21. März 2019 gilt die Regel, am Tag davor und für eine davor beendete Periode gibt es keine Antwort. -/
theorem weiterAusuebung_geltungsbeginn :
    weiterAusuebungZulaessig { jahr := 2019, monat := 3, tag := 21 } { jahr := 2019, monat := 3, tag := 21 } false = some true ∧
    weiterAusuebungZulaessig { jahr := 2019, monat := 3, tag := 21 } { jahr := 2019, monat := 3, tag := 20 } false = none ∧
    weiterAusuebungZulaessig { jahr := 2019, monat := 2, tag := 28 } { jahr := 2019, monat := 3, tag := 21 } false = none := by
  decide

/-- Wahl des Vorsitzes: mehr als die Hälfte der Mitglieder muss anwesend sein (§ 5 Satz 2). @key 20001466/p5 -/
def wahlAnwesenheit (anwesend : Nat) : Bool :=
  decide (mitgliederZahl < 2 * anwesend)

/-- Gewählt ist, wer mehr als die Hälfte der abgegebenen Stimmen erhält (§ 5 Satz 3; Lesart: abgegebene Stimmen). Die Anwesenheit
    nach § 5 Satz 2 ist Eingabe, `wahlAnwesenheit` liefert sie. Mehr Stimmen für jemanden als abgegeben: `none`. @key 20001466/p5 -/
def gewaehlt (anwesenheit : Bool) (stimmen abgegeben : Nat) : Option Bool :=
  if stimmen ≤ abgegeben then some (anwesenheit && decide (abgegeben < 2 * stimmen)) else none

/-- Geheime Wahl oder Abstimmung auf Verlangen von mindestens drei anwesenden Mitgliedern (§ 5 Satz 4 und § 7 Abs 4).
    @key 20001466/p7/abs4 -/
def geheimVerlangt (anwesendeVerlangende : Nat) : Bool :=
  decide (3 ≤ anwesendeVerlangende)

/-- Beschlussfähigkeit (§ 7 Abs 1): die Hälfte der Mitglieder anwesend, darunter der Vorsitz oder seine Stellvertretung.
    Die Hälfte wird als mindestens die Hälfte gelesen (`mitgliederZahl ≤ 2 · anwesend`). @key 20001466/p7/abs1 -/
def beschlussfaehig (anwesend : Nat) (vorsitzOderStellvertretung : Bool) : Bool :=
  vorsitzOderStellvertretung && decide (mitgliederZahl ≤ 2 * anwesend)

/-- Beschluss (§ 7 Abs 2 und 3): mehr als die Hälfte der Anwesenden stimmt dafür; bei Gleichstand entscheidet der Vorsitz, der zuletzt
    stimmt (Lesart: der Vorsitz zählt zu den Anwesenden und zu den Stimmen dafür). Ohne Beschlussfähigkeit (`quorum`, Eingabe) kein
    Beschluss. Mehr Stimmen dafür als Anwesende: `none`. @key 20001466/p7/abs2
    Die Reihenfolge der Stimmabgabe (§ 7 Abs 3 Satz 2) ist mit dem Vorsitz als letzter Stimme modelliert.
    @key 20001466/p7/abs3 -/
def beschlossen (quorum : Bool) (anwesend dafuer : Nat) (vorsitzDafuer : Bool) : Option Bool :=
  if dafuer ≤ anwesend then
    some (quorum && (decide (anwesend < 2 * dafuer) || (decide (2 * dafuer = anwesend) && vorsitzDafuer)))
  else none

/-- Führt die Stellvertretung den Vorsitz, sagt der Text nicht, ob ihre Stimme den Gleichstand entscheidet: beim Gleichstand `none`,
    sonst wie `beschlossen`. -/
def beschlossenUnterStellvertretung (quorum : Bool) (anwesend dafuer : Nat) : Option Bool :=
  if quorum && decide (2 * dafuer = anwesend) then none else beschlossen quorum anwesend dafuer false

example : beschlossenUnterStellvertretung true 8 4 = none ∧ beschlossenUnterStellvertretung true 8 5 = some true ∧
    beschlossenUnterStellvertretung true 8 3 = some false := by decide

/-- Umlaufbeschluss (§ 7 Abs 5): nur wenn alle Mitglieder ihre Stimme abgegeben haben; die Mehrheit wird über alle Mitglieder gerechnet
    (Lesart). Dringlichkeit und begründeter Antrag sind Eingaben. @key 20001466/p7/abs5 -/
def umlaufBeschlossen (dringlichBegruendet : Bool) (abgegeben dafuer : Nat) (vorsitzDafuer : Bool) : Option Bool :=
  if abgegeben ≤ mitgliederZahl ∧ dafuer ≤ abgegeben then
    match beschlossen true mitgliederZahl dafuer vorsitzDafuer with
    | none => none
    | some b => some (dringlichBegruendet && decide (abgegeben = mitgliederZahl) && b)
  else none

/-- Befugt zur Einberufung nach § 6 Abs 3. -/
inductive Einberufer where
  | vorsitz
  | leiterOrganisation
  deriving DecidableEq, Repr

/-- Einberufungsbefugnis (§ 6 Abs 3): solange kein Vorsitz gewählt ist, beruft die Leitung der Organisationseinheit ein.
    @key 20001466/p6/abs3
    @nicht-modelliert 20001466/p6/abs1: Sitzungen als Form, keine Rechnung -/
def einberufer (vorsitzGewaehlt : Bool) : Einberufer :=
  if vorsitzGewaehlt then .vorsitz else .leiterOrganisation

/-- Einberufung auf Verlangen (§ 6 Abs 2): Die Landesregierung, die Landeshauptfrau oder der Landeshauptmann oder zwei Mitglieder
    verpflichten den Vorsitz; eine Frist nennt das Gesetz nicht. Die Tagesordnung ist eine Ordnungsvorschrift (siehe Annahmen).
    @key 20001466/p6/abs2 -/
def einberufungVerlangt (regierungOderLandeshauptmann : Bool) (zweiMitglieder : Nat) : Bool :=
  regierungOderLandeshauptmann || decide (2 ≤ zweiMitglieder)

/-! ## Beispiele und Sätze -/

example : beschlussfaehig 6 true = true ∧ beschlussfaehig 5 true = false ∧ beschlussfaehig 11 false = false := by
  decide

example : wahlAnwesenheit 6 = true ∧ wahlAnwesenheit 5 = false := by decide

example : gewaehlt true 4 7 = some true ∧ gewaehlt true 3 6 = some false ∧ gewaehlt false 4 7 = some false ∧
    gewaehlt true 5 4 = none := by
  decide

example : geheimVerlangt 3 = true ∧ geheimVerlangt 2 = false := by decide

example : beschlossen true 8 5 false = some true ∧ beschlossen true 8 4 true = some true ∧
    beschlossen true 8 4 false = some false ∧ beschlossen true 8 3 true = some false ∧
    beschlossen false 8 5 false = some false ∧ beschlossen true 8 9 false = none := by
  decide

example : umlaufBeschlossen true 11 6 false = some true ∧ umlaufBeschlossen true 10 10 true = some false ∧
    umlaufBeschlossen false 11 6 false = some false ∧ umlaufBeschlossen true 12 6 false = none := by
  decide

example : einberufer true = .vorsitz ∧ einberufer false = .leiterOrganisation := ⟨rfl, rfl⟩

example : einberufungVerlangt true 0 = true ∧ einberufungVerlangt false 1 = false ∧ einberufungVerlangt false 2 = true := by decide

/-- Die Hälfte der Mitglieder (`≤`) und mehr als die Hälfte (`<`) fallen bei elf Mitgliedern zusammen: beide Schwellen sind sechs. -/
theorem halb_gleich_mehr_als_halb (a : Nat) : mitgliederZahl ≤ 2 * a ↔ mitgliederZahl < 2 * a := by
  simp only [mitgliederZahl]
  omega

/-- Ohne den Vorsitz oder seine Stellvertretung ist der Landessanitätsrat nicht beschlussfähig, auch bei voller Besetzung. -/
theorem stmk_beschlussfaehig_ohne_vorsitz (a : Nat) : beschlussfaehig a false = false := by
  simp [beschlussfaehig]

/-- Stimmenthaltung zählt als Ablehnung: mehr als die Hälfte dafür genügt, bei erfüllter Beschlussfähigkeit. -/
theorem beschlossen_mehrheit (anwesend dafuer : Nat) (vorsitz : Bool) (h : anwesend < 2 * dafuer) (hd : dafuer ≤ anwesend) :
    beschlossen true anwesend dafuer vorsitz = some true := by
  simp [beschlossen, h, hd]

/-- Der Vorsitz entscheidet einen Gleichstand; ein Gleichstand ohne Ja-Stimme des Vorsitzes ist abgelehnt. -/
theorem beschlossen_gleichstand (anwesend dafuer : Nat) (h : 2 * dafuer = anwesend) (hd : dafuer ≤ anwesend) :
    beschlossen true anwesend dafuer true = some true ∧ beschlossen true anwesend dafuer false = some false := by
  constructor <;> simp [beschlossen, h, hd]

/-- Ohne Beschlussfähigkeit gibt es keinen Beschluss, auch bei klarer Mehrheit. -/
theorem beschlossen_ohne_quorum (anwesend dafuer : Nat) (v : Bool) (hd : dafuer ≤ anwesend) :
    beschlossen false anwesend dafuer v = some false := by
  simp [beschlossen, hd]

/-- Ein Umlauf ohne die Stimme eines Mitglieds kommt nicht zustande, auch bei klarer Mehrheit (§ 7 Abs 5 Satz 3). -/
theorem umlauf_ohne_alle_stimmen (dafuer : Nat) (v : Bool) (hd : dafuer ≤ mitgliederZahl - 1) :
    umlaufBeschlossen true (mitgliederZahl - 1) dafuer v = some false := by
  have h : mitgliederZahl - 1 ≠ mitgliederZahl := by
    simp only [mitgliederZahl]
    omega
  have hle : mitgliederZahl - 1 ≤ mitgliederZahl := by omega
  have hd' : dafuer ≤ mitgliederZahl := by omega
  unfold umlaufBeschlossen
  simp only [hle, hd, and_self, ite_true]
  cases hb : beschlossen true mitgliederZahl dafuer v with
  | none => simp [beschlossen, hd'] at hb
  | some b => simp [h]

end AustrianLawLean.StmkLSRG.Landessanitaetsrat
