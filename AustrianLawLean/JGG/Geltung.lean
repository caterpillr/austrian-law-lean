import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Zeitliche Fassungen und maßgebendes Alter im JGG 1988 (§§ 1, 46a, 63 JGG 1988)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0, JGG 1988 (Gesetzesnummer `10002825`): § 1 (`NOR40221713`), § 46a (`NOR40254238`), § 63 (`NOR40281180`).

Zitate:
* § 1 Abs 1 Z 2 JGG 1988: „Jugendlicher: wer das vierzehnte, aber noch nicht das achtzehnte Lebensjahr vollendet hat;“
* § 1 Z 2 JGG 1988 (Stammfassung, `NOR12034426`): „Jugendlicher: wer das vierzehnte, aber noch nicht das neunzehnte Lebensjahr vollendet hat;“
* § 1 Abs 1 Z 3 JGG 1988: „Jugendstraftat: eine mit gerichtlicher Strafe bedrohte Handlung, die von einem Jugendlichen begangen wird;“
* § 1 Abs 2 JGG 1988: „Ist zweifelhaft, ob ein Beschuldigter zur Zeit der Tat oder im Zeitpunkt der Verfahrenshandlung das achtzehnte Lebensjahr vollendet hat, so sind die für Jugendliche geltenden Verfahrensbestimmungen anzuwenden.“
* § 46a Abs 2 JGG 1988: „Die §§ 31, 32 Abs. 1 bis 4, 35 Abs. 1 zweiter Satz und 1b, 35a, 36, 37 Abs. 2 und 3, 40, 42, 43 Abs. 1, 45, 46, § 48 Z 1 und 4, 49 sowie 50 gelten in allen Fällen, in denen die Tat vor Vollendung des einundzwanzigsten Lebensjahres begangen wurde beziehungsweise der Beschuldigte im Zeitpunkt der Verfahrenshandlung das einundzwanzigste Lebensjahr noch nicht vollendet hat, entsprechend.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **OGH RS0103987**: »Die Strafmündigkeit beginnt mit dem Ende jenes Tages, an dem das 14. Lebensjahr vollendet wird, also mit Ablauf des 14. Geburtstages.«
* **OGH RS0086923**: Die §§ 32 Abs 4 und 38 JGG setzen voraus, dass der Beschuldigte zur Zeit der Verfahrenshandlung Jugendlicher ist; die §§ 4 bis 13 JGG knüpfen an die Jugendstraftat an.

## Spannungen

* `alterJGG` zählt ein Lebensjahr erst mit Ablauf des Geburtstags. RS0103987 sagt das für das 14. Lebensjahr. Die Übertragung auf 16, 18 und 21 ist eine Analogie des Modells und im RIS-Text nicht ausgesprochen.
* § 46a Abs 2 verbindet Tatzeit und Verfahrenszeit mit „beziehungsweise“. Wer die Tat vor dem 21. Geburtstag begangen hat, aber bei der Verfahrenshandlung älter ist, fällt je nach Lesart darunter oder nicht: `verfahrensbestimmungFuerJunge` antwortet `.offen`.

## Nicht modelliert

* § 63 als Ganzes: Hier stehen nur die Stichtage, die Paket 1 braucht (§§ 5 bis 39). Die Übergangsbestimmungen der §§ 64 bis 66 und der Artikel gehören zu einem anderen Paket.
* Der Günstigkeitsvergleich nach § 61 StGB (etwa: die Tat vor dem 1. Juli 2001 mit 18, das Urteil danach); auch Art 4 Abs 2 BGBl I 19/2001, Art 6 BGBl I 93/2007 und Art 7 BGBl I 109/2007 selbst werden nicht gerechnet. Maßgebend ist in den Funktionen der angegebene Tag: bei Strafdrohungen und Strafbemessung das Urteil erster Instanz, sonst die Entscheidung oder die Verfahrenshandlung.
* § 46a Abs 3 (Vertrauensperson bei der Vernehmung junger Erwachsener auf Verlangen).
* § 46a im Übrigen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 46a, 63 JGG 1988, OGH RS0103987, RS0086923 | `jggFassung_vor_stammfassung`, `jggAlter_grenze_18`

namespace AustrianLawLean.JGG.Geltung

open Grundlagen Grundlagen.Wertung

/-- Stichtage der Fassungen, nach denen Paket 1 unterscheidet (§§ 62, 63 JGG und die Novellen). -/
inductive Fassung where
  | stammfassung
  /-- BGBl 526/1993: § 35 Abs 3 (Höchstdauer der Untersuchungshaft). -/
  | bgbl526_1993
  /-- BGBl I 19/2001: Jugendliche bis 18, § 46a. -/
  | bgbl19_2001
  | bgbl93_2007
  | bgbl52_2009
  /-- BGBl I 71/2014: § 32 Abs 4 (Mandatsverfahren). -/
  | bgbl71_2014
  | bgbl154_2015
  | bgbl105_2019
  | bgbl20_2020
  | bgbl223_2022
  | massnahmen2023
  | bgbl34_2024
  | bgbl50_2025
  | bgbl91_2026
  /-- BGBl I 102/2006: § 55 Abs 5, § 56 Abs 1, § 57. -/
  | bgbl102_2006
  /-- BGBl I 142/2009: § 58 Abs 6. -/
  | bgbl142_2009
  /-- BGBl I 2/2013: § 58 Abs 7, § 60. -/
  | bgbl2_2013
  /-- BGBl I 154/2015, rückwirkend: § 46. -/
  | bgbl154_2015_para46
  /-- BGBl I 13/2015: § 55 Abs 5, § 56 Abs 1, § 57. -/
  | bgbl13_2015
  /-- BGBl I 157/2024: § 44 Abs 2 (§ 197c StPO). -/
  | bgbl157_2024
  /-- BGBl I 91/2026: § 52, § 58 Abs 9. -/
  | bgbl91_2026_november
  deriving DecidableEq, Repr

/-- Tag, ab dem die jeweilige Fassung gilt: 1. Jänner 1989 (§ 62), 1. Jänner 1994 (§ 35 Abs 3), 1. Juli 2001 (Altersgrenze 18), 1. Jänner 2008, 1. Juni 2009, 1. Jänner 2015, 1. Jänner 2016, 1. Jänner 2020 (§ 19 Abs 4), 1. Juni 2020, 1. Jänner 2023, 1. September 2023 (BGBl I 98/2023 und 223/2022), 18. April 2024, 1. September 2025 (§ 17c Abs 1), 30. Oktober 2026; dazu für die Abschnitte ab § 40: 1. Jänner 2007, 1. Jänner 2010, 1. Jänner 2013, 1. Juli 2012 (§ 46, rückwirkend), 1. Juli 2015, 1. Jänner 2025 und 1. November 2026. -/
def ab : Fassung → Datum
  | .stammfassung => ⟨1989, 1, 1⟩
  | .bgbl526_1993 => ⟨1994, 1, 1⟩
  | .bgbl19_2001 => ⟨2001, 7, 1⟩
  | .bgbl93_2007 => ⟨2008, 1, 1⟩
  | .bgbl52_2009 => ⟨2009, 6, 1⟩
  | .bgbl71_2014 => ⟨2015, 1, 1⟩
  | .bgbl154_2015 => ⟨2016, 1, 1⟩
  | .bgbl105_2019 => ⟨2020, 1, 1⟩
  | .bgbl20_2020 => ⟨2020, 6, 1⟩
  | .bgbl223_2022 => ⟨2023, 1, 1⟩
  | .massnahmen2023 => ⟨2023, 9, 1⟩
  | .bgbl34_2024 => ⟨2024, 4, 18⟩
  | .bgbl50_2025 => ⟨2025, 9, 1⟩
  | .bgbl91_2026 => ⟨2026, 10, 30⟩
  | .bgbl102_2006 => ⟨2007, 1, 1⟩
  | .bgbl142_2009 => ⟨2010, 1, 1⟩
  | .bgbl2_2013 => ⟨2013, 1, 1⟩
  | .bgbl154_2015_para46 => ⟨2012, 7, 1⟩
  | .bgbl13_2015 => ⟨2015, 7, 1⟩
  | .bgbl157_2024 => ⟨2025, 1, 1⟩
  | .bgbl91_2026_november => ⟨2026, 11, 1⟩

/-- Ist die Fassung am Tag schon in Kraft? -/
def gilt (f : Fassung) (tag : Datum) : Bool := Datum.le (ab f) tag

/-- **Satz:** Vor der Stammfassung gilt keine der Fassungen; an ihrem Tag gilt die Stammfassung, aber noch nicht die Novelle 2023. -/
theorem jggFassung_vor_stammfassung :
    gilt .stammfassung ⟨1988, 12, 31⟩ = false ∧ gilt .stammfassung ⟨1989, 1, 1⟩ = true ∧ gilt .massnahmen2023 ⟨1989, 1, 1⟩ = false ∧
    gilt .massnahmen2023 ⟨2023, 8, 31⟩ = false ∧ gilt .massnahmen2023 ⟨2023, 9, 1⟩ = true := by
  decide

/-- Vollendete Lebensjahre am Tag, gezählt jeweils erst mit Ablauf des Geburtstags (RS0103987). -/
def alterJGG (geburt tag : Datum) : Nat := Datum.lebensalter geburt (Datum.vortag tag)

/-- Jugendlicher heute: das 14., aber noch nicht das 18. Lebensjahr vollendet (§ 1 Abs 1 Z 2 JGG). Für Tage vor dem 1. Juli 2001 siehe `istJugendlichAm`. -/
def istJugendlich (alter : Nat) : Bool := decide (14 ≤ alter ∧ alter < 18)

/-- Junger Erwachsener: das 18., aber noch nicht das 21. Lebensjahr vollendet (§ 1 Abs 1 Z 5 JGG). -/
def istJungerErwachsener (alter : Nat) : Bool := decide (18 ≤ alter ∧ alter < 21)

/-- **Satz (§ 1):** Der 18. Geburtstag selbst zählt noch zum Jugendalter, der Tag danach nicht; ebenso beim 21. Geburtstag. -/
theorem jggAlter_grenze_18 :
    istJugendlich (alterJGG ⟨2000, 5, 10⟩ ⟨2018, 5, 10⟩) = true ∧
    istJugendlich (alterJGG ⟨2000, 5, 10⟩ ⟨2018, 5, 11⟩) = false ∧
    istJungerErwachsener (alterJGG ⟨2000, 5, 10⟩ ⟨2021, 5, 10⟩) = true ∧
    istJungerErwachsener (alterJGG ⟨2000, 5, 10⟩ ⟨2021, 5, 11⟩) = false ∧
    istJugendlich (alterJGG ⟨2000, 5, 10⟩ ⟨2014, 5, 10⟩) = false ∧
    istJugendlich (alterJGG ⟨2000, 5, 10⟩ ⟨2014, 5, 11⟩) = true := by
  decide

/-- § 1 Z 2 JGG am Tag der Entscheidung oder Verfahrenshandlung: bis 30. Juni 2001 (Stammfassung) das 14., aber noch nicht das 19. Lebensjahr vollendet, seither das 18. Vor 1989 `false`; wer die Funktion nutzt, fragt die Fassung selbst ab. -/
def istJugendlichAm (tag : Datum) (alter : Nat) : Bool :=
  decide (14 ≤ alter ∧ alter < if gilt .bgbl19_2001 tag then 18 else 19)

/-- **Satz (§ 1 Z 2):** Die Grenze 19 gilt bis 30. Juni 2001, die Grenze 18 seit 1. Juli 2001. -/
theorem jggAltersgrenze_2001 :
    istJugendlichAm ⟨2001, 6, 30⟩ 18 = true ∧ istJugendlichAm ⟨2001, 7, 1⟩ 18 = false ∧
    istJugendlichAm ⟨2001, 6, 30⟩ 19 = false ∧ istJugendlichAm ⟨2001, 7, 1⟩ 17 = true ∧ istJugendlichAm ⟨2001, 6, 30⟩ 13 = false ∧
    istJugendlichAm ⟨2024, 1, 1⟩ 14 = true ∧ istJugendlichAm ⟨2024, 1, 1⟩ 13 = false := by
  decide

/-! ## Persönlicher Anwendungsbereich

Gemeinsame Eingaben aller Funktionen: das Alter bei der Tat (`alterBeiTat`) und, wo es darauf ankommt, das Alter bei der Verfahrenshandlung
(`alterBeiHandlung`, `none`: zweifelhaft, § 1 Abs 2). Ein Ergebnis `Jgg` trennt ‚nach dem JGG nicht geregelt‘ von `nein`. -/

/-- Ergebnis einer Bestimmung des JGG für eine Person: `geregelt`, wenn sie unter die Bestimmung fällt, `nichtGeregelt` sonst (dann entscheidet das JGG nicht, sondern die allgemeinen Vorschriften), `bereichOffen`, wenn schon offen ist, ob sie darunter fällt. -/
inductive Jgg (α : Type) where
  | geregelt (wert : α)
  | nichtGeregelt
  | bereichOffen
  deriving DecidableEq, Repr

/-- Aus dem Anwendungsbereich (`ja`, `nein`, `offen`) und dem Wert. -/
def Jgg.aus {α : Type} (bereich : Wertung) (wert : α) : Jgg α :=
  match bereich with
  | .ja => .geregelt wert
  | .nein => .nichtGeregelt
  | .offen => .bereichOffen

/-- § 1 Abs 2: Jugendliche zur Zeit der Verfahrenshandlung (RS0086923); bei Zweifel über das Alter ja. Wer noch nicht 14 ist, ist unmündig. -/
def jugendBeiHandlung (tag : Datum) (alterBeiHandlung : Option Nat) : Wertung :=
  match alterBeiHandlung with
  | none => .ja
  | some a => Wertung.ofBool (istJugendlichAm tag a)

/-- **Satz (§ 1 Abs 2):** Zweifel genügt; 17 ja, 18 und 13 nein. -/
theorem jggZweifel_faelle :
    jugendBeiHandlung ⟨2024, 1, 1⟩ none = .ja ∧ jugendBeiHandlung ⟨2024, 1, 1⟩ (some 17) = .ja ∧
    jugendBeiHandlung ⟨2024, 1, 1⟩ (some 18) = .nein ∧ jugendBeiHandlung ⟨2024, 1, 1⟩ (some 13) = .nein := by
  decide

/-- Bestimmungen der Aufzählung des § 46a Abs 2 (und § 37 Abs 1, das bis 2022 mit dem ganzen § 37 genannt war). -/
inductive Abs46a where
  | p32abs1bis4 | p35abs1satz2 | p35abs1b | p35a | p36 | p37abs1 | p37abs2und3
  | p31 | p40 | p42 | p43abs1 | p45 | p46 | p48z1und4 | p49 | p50
  deriving DecidableEq, Repr

/-- Nennt § 46a Abs 2 am Tag die Bestimmung? 2001 bis 2015: ganz §§ 32 und 37, ohne § 35 Abs 1b und § 35a; 2016 bis 2022: auch § 35 Abs 1b, § 35a und § 50, weiter ganz § 37; seit 2023 von § 37 nur die Abs 2 und 3; seit 1. September 2023 von § 32 nur die Abs 1 bis 4. Vor dem 1. Juli 2001 gibt es § 46a nicht. -/
def nennt46a (n : Abs46a) (tag : Datum) : Bool :=
  gilt .bgbl19_2001 tag && (match n with
    | .p32abs1bis4 | .p35abs1satz2 | .p36 | .p37abs2und3 => true
    | .p31 | .p40 | .p42 | .p43abs1 | .p45 | .p46 | .p48z1und4 | .p49 => true
    | .p35abs1b | .p35a | .p50 => gilt .bgbl154_2015 tag
    | .p37abs1 => !gilt .bgbl223_2022 tag)

/-- **Satz (§ 46a Abs 2):** Die Aufzählung wandert mit den Novellen. -/
theorem jggAbs46a_stichtage :
    nennt46a .p32abs1bis4 ⟨2001, 6, 30⟩ = false ∧ nennt46a .p32abs1bis4 ⟨2001, 7, 1⟩ = true ∧
    nennt46a .p35a ⟨2015, 12, 31⟩ = false ∧ nennt46a .p35a ⟨2016, 1, 1⟩ = true ∧
    nennt46a .p35abs1b ⟨2015, 12, 31⟩ = false ∧ nennt46a .p37abs1 ⟨2022, 12, 31⟩ = true ∧
    nennt46a .p37abs1 ⟨2023, 1, 1⟩ = false ∧ nennt46a .p37abs2und3 ⟨2023, 1, 1⟩ = true := by
  decide

/-- § 46a Abs 2 JGG: Gelten die genannten Bestimmungen für eine Person, die bei der Tat noch nicht 21 war? `alterBeiTat` in vollendeten Jahren. Bei der Verfahrenshandlung noch nicht 21: ja; bei der Handlung 21 oder älter: nach dem Wort „beziehungsweise“ offen. Tat ab 21: nein. `none`: vor dem 1. Juli 2001 (kein § 46a). -/
def verfahrensbestimmungFuerJunge (alterBeiTat alterBeiHandlung : Nat) (tag : Datum) : Option Wertung :=
  if !gilt .bgbl19_2001 tag then none
  else some (if 21 ≤ alterBeiTat then .nein
    else if alterBeiHandlung < 21 then .ja
    else .offen)

/-- Persönlicher Bereich einer in § 46a Abs 2 genannten Bestimmung: Jugendliche bei der Verfahrenshandlung oder, soweit § 46a Abs 2 sie am Tag nennt, Tat vor dem 21. Geburtstag. Bei zweifelhaftem Alter (`none`) ja (§ 1 Abs 2). -/
def jugendOderJunge (n : Abs46a) (alterBeiTat : Nat) (alterBeiHandlung : Option Nat) (tag : Datum) : Wertung :=
  match jugendBeiHandlung tag alterBeiHandlung, alterBeiHandlung with
  | .nein, some h =>
    if nennt46a n tag then (verfahrensbestimmungFuerJunge alterBeiTat h tag).getD .nein else .nein
  | w, _ => w

/-- Für Verfahrensvorschriften der Jugendabschnitte, die keinen Personenkreis nennen und nicht in § 46a Abs 2 stehen: Jugendliche bei der Handlung ja; Jugendstraftat bei älterer Person offen; sonst nein. -/
def jugendVerfahrenOderOffen (alterBeiTat : Nat) (alterBeiHandlung : Option Nat) (tag : Datum) : Wertung :=
  match jugendBeiHandlung tag alterBeiHandlung with
  | .nein => if istJugendlichAm tag alterBeiTat then .offen else .nein
  | w => w

/-- **Satz (§ 46a Abs 2):** Grenzen an beiden Seiten. -/
theorem jggJunge_faelle :
    verfahrensbestimmungFuerJunge 20 20 ⟨2024, 1, 1⟩ = some .ja ∧ verfahrensbestimmungFuerJunge 20 21 ⟨2024, 1, 1⟩ = some .offen ∧
    verfahrensbestimmungFuerJunge 21 20 ⟨2024, 1, 1⟩ = some .nein ∧ verfahrensbestimmungFuerJunge 21 30 ⟨2024, 1, 1⟩ = some .nein ∧
    verfahrensbestimmungFuerJunge 20 20 ⟨2001, 6, 30⟩ = none ∧ verfahrensbestimmungFuerJunge 20 20 ⟨2001, 7, 1⟩ = some .ja := by
  decide

/-- **Sätze (§§ 1 Abs 2, 46a Abs 2):** Bereiche und das Ergebnis daraus. -/
theorem jggBereich_tabelle :
    jugendOderJunge .p36 19 (some 19) ⟨2024, 1, 1⟩ = .ja ∧ jugendOderJunge .p36 19 (some 19) ⟨2000, 1, 1⟩ = .nein ∧
    jugendOderJunge .p36 18 (some 18) ⟨2000, 1, 1⟩ = .ja ∧ jugendOderJunge .p36 17 (some 25) ⟨2024, 1, 1⟩ = .offen ∧
    jugendOderJunge .p36 25 (some 25) ⟨2024, 1, 1⟩ = .nein ∧ jugendOderJunge .p36 25 none ⟨2024, 1, 1⟩ = .ja ∧
    jugendOderJunge .p35a 19 (some 19) ⟨2010, 1, 1⟩ = .nein ∧ jugendOderJunge .p35a 19 (some 19) ⟨2016, 1, 1⟩ = .ja ∧
    jugendVerfahrenOderOffen 17 (some 19) ⟨2024, 1, 1⟩ = .offen ∧ jugendVerfahrenOderOffen 19 (some 19) ⟨2024, 1, 1⟩ = .nein ∧
    jugendVerfahrenOderOffen 17 (some 17) ⟨2024, 1, 1⟩ = .ja ∧
    (Jgg.aus .ja 1 : Jgg Nat) = .geregelt 1 ∧ (Jgg.aus .nein 1 : Jgg Nat) = .nichtGeregelt ∧ (Jgg.aus .offen 1 : Jgg Nat) = .bereichOffen := by
  decide

/-- **Satz (§ 46a Abs 2):** §§ 31, 40, 42, 43 Abs 1, 45, 46, § 48 Z 1 und 4 und § 49 sind seit 1. Juli 2001 genannt, § 50 erst seit 1. Jänner 2016. -/
theorem jggAbs46a_abschnitte :
    nennt46a .p40 ⟨2001, 7, 1⟩ = true ∧ nennt46a .p31 ⟨2001, 7, 1⟩ = true ∧ nennt46a .p42 ⟨2001, 6, 30⟩ = false ∧
    nennt46a .p43abs1 ⟨2024, 1, 1⟩ = true ∧ nennt46a .p45 ⟨2024, 1, 1⟩ = true ∧ nennt46a .p46 ⟨2024, 1, 1⟩ = true ∧
    nennt46a .p48z1und4 ⟨2024, 1, 1⟩ = true ∧ nennt46a .p49 ⟨2024, 1, 1⟩ = true ∧
    nennt46a .p50 ⟨2015, 12, 31⟩ = false ∧ nennt46a .p50 ⟨2016, 1, 1⟩ = true := by
  decide

/-- **Satz (§§ 62, 63):** Stichtage der Fassungen ab § 40, je mit dem Tag davor. -/
theorem jggStichtage_ab40 :
    (gilt .bgbl102_2006 ⟨2007, 1, 1⟩ && !gilt .bgbl102_2006 ⟨2006, 12, 31⟩ &&
     gilt .bgbl142_2009 ⟨2010, 1, 1⟩ && !gilt .bgbl142_2009 ⟨2009, 12, 31⟩ &&
     gilt .bgbl2_2013 ⟨2013, 1, 1⟩ && !gilt .bgbl2_2013 ⟨2012, 12, 31⟩ &&
     gilt .bgbl154_2015_para46 ⟨2012, 7, 1⟩ && !gilt .bgbl154_2015_para46 ⟨2012, 6, 30⟩ &&
     gilt .bgbl13_2015 ⟨2015, 7, 1⟩ && !gilt .bgbl13_2015 ⟨2015, 6, 30⟩ &&
     gilt .bgbl157_2024 ⟨2025, 1, 1⟩ && !gilt .bgbl157_2024 ⟨2024, 12, 31⟩ &&
     gilt .bgbl91_2026_november ⟨2026, 11, 1⟩ && !gilt .bgbl91_2026_november ⟨2026, 10, 31⟩) = true := by
  decide

/-! ## Weitere Randfälle -/

/-- **Satz (§ 63):** Jede Fassung gilt ab ihrem Stichtag und am Tag davor noch nicht. -/
theorem jggStichtage :
    (gilt .stammfassung ⟨1989, 1, 1⟩ && !gilt .stammfassung ⟨1988, 12, 31⟩ &&
     gilt .bgbl19_2001 ⟨2001, 7, 1⟩ && !gilt .bgbl19_2001 ⟨2001, 6, 30⟩ &&
     gilt .bgbl93_2007 ⟨2008, 1, 1⟩ && !gilt .bgbl93_2007 ⟨2007, 12, 31⟩ &&
     gilt .bgbl52_2009 ⟨2009, 6, 1⟩ && !gilt .bgbl52_2009 ⟨2009, 5, 31⟩ &&
     gilt .bgbl154_2015 ⟨2016, 1, 1⟩ && !gilt .bgbl154_2015 ⟨2015, 12, 31⟩ &&
     gilt .bgbl105_2019 ⟨2020, 1, 1⟩ && !gilt .bgbl105_2019 ⟨2019, 12, 31⟩ &&
     gilt .bgbl20_2020 ⟨2020, 6, 1⟩ && !gilt .bgbl20_2020 ⟨2020, 5, 31⟩ &&
     gilt .bgbl223_2022 ⟨2023, 1, 1⟩ && !gilt .bgbl223_2022 ⟨2022, 12, 31⟩ &&
     gilt .massnahmen2023 ⟨2023, 9, 1⟩ && !gilt .massnahmen2023 ⟨2023, 8, 31⟩ &&
     gilt .bgbl34_2024 ⟨2024, 4, 18⟩ && !gilt .bgbl34_2024 ⟨2024, 4, 17⟩ &&
     gilt .bgbl526_1993 ⟨1994, 1, 1⟩ && !gilt .bgbl526_1993 ⟨1993, 12, 31⟩ &&
     gilt .bgbl71_2014 ⟨2015, 1, 1⟩ && !gilt .bgbl71_2014 ⟨2014, 12, 31⟩ &&
     gilt .bgbl50_2025 ⟨2025, 9, 1⟩ && !gilt .bgbl50_2025 ⟨2025, 8, 31⟩ &&
     gilt .bgbl91_2026 ⟨2026, 10, 30⟩ && !gilt .bgbl91_2026 ⟨2026, 10, 29⟩) = true := by
  decide

/-- **Satz (§ 1 Abs 1 Z 5):** 17 ist nicht, 18 bis 20 sind, 21 ist kein junger Erwachsener. -/
theorem jggJungerErwachsener_grenzen :
    istJungerErwachsener 17 = false ∧ istJungerErwachsener 18 = true ∧ istJungerErwachsener 20 = true ∧ istJungerErwachsener 21 = false := by
  decide

end AustrianLawLean.JGG.Geltung
