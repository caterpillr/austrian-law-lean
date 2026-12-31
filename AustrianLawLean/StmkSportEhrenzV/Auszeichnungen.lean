import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkische Verordnung über die Sportehrenzeichen: Verleihungsvoraussetzungen (§§ 3, 4, 5 Abs 2 und 3, 7 Abs 2)

Keine Rechtsauskunft. Siehe README.

Fassung: § 3 (`LST40019911`), § 4 (`LST40019912`), § 5 (`LST40019913`), § 7 (`LST40019915`), Gesetzesnummer `20001302`
(Landesrecht Steiermark). Wortlaut aus dem RIS, Stand 2026-12-30; Inkrafttreten der Verordnung am 5. Mai 2016 (§ 11). Die
Fassung von § 6 Abs 5 und § 9 (LGBl. Nr. 67/2024) berührt dieses Modul nicht. Die Funktion `einladungRechtzeitigAm` gibt vor dem
5. Mai 2016 `none`; die frühere Verordnung über die Ehrung für sportliche Leistungen (LGBl. Nr. 76/2010) ist nicht geprüft.

Modelliert: Die Stufen der Leistungsauszeichnungen nach den Bewerben der Tabellen in § 3 Abs 1 bis 3 (jeder Bewerb mit seinem
höchsten Platz), die Zeitgrenzen der Verdienstauszeichnungen (§ 4 Abs 1 bis 3), der Landessportehrenring (höchste Auszeichnung)
(§ 4 Abs 5), der Kreis für Sportleistungsmedaillen (§ 5 Abs 2), die einmalige Verleihung je Verdienststufe (§ 5 Abs 3) und die
Frist der Einladung zu Vorschlägen (§ 7 Abs 2).

Nicht modelliert: § 4 Abs 4 (Ehrengabe: Art und Wert hängen vom Ermessen ab), § 5 Abs 1 (Ausnahme ohne Kriterium im Text; sie ist nicht gerechnet), § 7 Abs 1 und 3 (jährlicher Termin, Vorschlag des Landessportrates als Voraussetzung, beim Ehrenring einstimmig; Maßstab der Leistungen seit dem letzten Termin), § 10 (früher verliehene gleichrangige Auszeichnungen zählen, bei § 4 Abs 3 Z 3 und § 5 Abs 3), § 8 (Sportlerin, Trainer
und Mannschaft des Jahres: eine Kategorie; die Einladungsfrist des Abs 4 und die Höchstzahl des Abs 6 sind nicht gerechnet), § 6 (Aussehen: Beschreibung der Dekorationen, Katalog), § 9 (Trophäe).

## Lesarten (nicht im Wortlaut entschieden)

* **Jede Leistungsstufe nach ihrer eigenen Liste.** § 3 nennt für Bronze, Silber und Gold je eine Liste. Die Funktion
  `leistungsStufe?` ordnet jeden Bewerb nur seiner Stufe zu; dass ein Gold-Ergebnis auch Silber und Bronze „mitbringt“, sagt der
  Text nicht.
* **Zeiten werden nicht zusammengezählt, aber die Summe ist offen.** § 4 Abs 2 Z 1 bis 3 nennen drei getrennte Zeiten. Reicht eine
  allein, ist das Ergebnis `ja`; reicht keine allein, die Summe aber schon, ist es `offen`; sonst `nein`.
* **Verbands- und Bundeszeit bei Bronze.** Ob sie „Sportorganisation“ ist, sagt der Text nicht: Ohne Vereinszeit allein ist Bronze
  `offen`, wenn die Summe reicht.
* **Monate statt Jahre.** „10 Jahre“ sind 120 volle Monate; ein angefangener Monat zählt nicht. Das ist eine Zählweise,
  keine Auskunft des Wortlauts.
* **Medaillen-Kreis.** § 5 Abs 2 setzt „dessen Sportzweig … geführt ist“ an den Verein. Die Funktion liest die Bedingung nur
  bei der Tätigkeit im Verein, nicht bei der Mitgliedschaft im Fachverband.
* **Verdienstauszeichnung je Stufe.** § 5 Abs 3 sagt „jede Verdienstauszeichnung … nur jeweils einmal“. Gelesen wird je
  Stufe (Bronze, Silber, Gold); eine Bronze-Auszeichnung hindert also keine Silber-Auszeichnung.

## Annahmen

* „Kann verliehen werden“ (§ 4) ist eine Befugnis: Die Funktionen sagen nur, ob eine Voraussetzung erfüllt ist, nie, dass die
  Landesregierung verleihen muss.
* Die Zeiten sind in vollen Monaten eingegeben; Funktionen mit einer Zahl nehmen an, dass die Zeit lückenlos war.

## Geltungsbeginn

Fassung ab 5. Mai 2016 (§ 11). Die `…Am`-Funktionen geben vor diesem Tag `none`; die übrigen Funktionen haben keinen Stichtag.

## Rechtsprechung

Keine Entscheidung im RIS gefunden: Die Suche nach dem Titel ‚Verordnung über die Sportehrenzeichen‘ ergab keinen Rechtssatz
(Vwgh, Lvwg, Vfgh; Abruf 2026-12-30). Die Auslegung ist daher nicht gerichtlich bestätigt.

## Befunde

* Die Leistungstabellen sind vollständig in Stufen gegliedert: Ein Platz führt zu höchstens einer Stufe, und zwar der des Bewerbs.
* Platz 0 erfüllt keinen Bewerb: `stmkSportVO_leistung_platz_null_reicht_nicht` gilt für alle Bewerbe.
* Die Einladungsfrist von acht Wochen ist eine Mindestfrist: Eine Einladung 55 Tage vor dem Termin ist nicht rechtzeitig; die
  Folge (Ausschluss oder Nachfrist) nennt die Verordnung nicht.
* Die Frist wird vom Termin rückwärts gezählt. Die Verordnung sagt nicht, ob der Tag, der 56 Tage vor dem Termin liegt, auf einen
  Werktag verschoben wird. Die Funktion zählt den Kalendertag und verschiebt nicht; ob eine Verschiebung gilt, ist offen.
  Keine Verfahrensfrist: die Hemmung der COVID-19-Gesetze 2020 betrifft Fristen vor Behörden und Gerichten und ist hier nicht
  angewendet.

## Stand der Suche

Abgesehen von der Rechtsprechung oben (ohne Treffer) ist für diese Verordnung keine Materialie gelesen worden.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 4, 5 Abs 2 und 3, 7 Abs 2 Sportehrenzeichen-VO Stmk | `stmkSportVO_leistung_platz_null_reicht_nicht`, `stmkSportVO_einladung_grenze_genau`

namespace AustrianLawLean.StmkSportEhrenzV.Auszeichnungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Beginn der Fassung (§ 11: Inkrafttreten am Tag nach der Kundmachung, 5. Mai 2016). -/
def fassungBeginn : Datum := ⟨2016, 5, 5⟩

/-- Gilt die Verordnung am Tag `stichtag`? Nicht gerechnet: @nicht-modelliert p4/abs4: Ehrengabe, Art und Wert nach dem
    Grundsatz der Sparsamkeit (Ermessen). @nicht-modelliert p5/abs1: Ausnahme ohne Kriterium im Text (besondere Leistungen oder
    Verdienste, Ermessen der Landesregierung). @nicht-modelliert p7/abs1: einmal im Kalenderjahr und Vorschlag des Landessportrates
    (Verfahrensschritt, keine Rechenregel). @nicht-modelliert p7/abs3: Maßstab der Leistungen seit dem letzten Termin (Beurteilung). -/
def inFassung (stichtag : Datum) : Bool := Datum.le fassungBeginn stichtag

/-- Die drei Stufen der Auszeichnungen (§ 2). -/
inductive Stufe where
  | bronze
  | silber
  | gold
  deriving DecidableEq, Repr

/-- Die Bewerbe, die § 3 nennt. Jeder Bewerb gehört zu genau einer Stufe. -/
inductive Bewerb where
  | jugendEuropameisterschaft
  | jugendEuropacupGesamt
  | seniorWeltmeisterschaft
  | seniorEuropameisterschaft
  | staatsmeisterschaft
  | jugendWeltmeisterschaft
  | jugendWeltcupGesamt
  | youthOlympicGames
  | olympiaUndParalympics
  | weltmeisterschaft
  | weltcupGesamt
  | worldGames
  | europameisterschaft
  | europacupGesamt
  | weltrangliste
  | europarangliste
  deriving DecidableEq, Repr

/-- Die Stufe, in deren Liste ein Bewerb steht (§ 3 Abs 1: Bronze; Abs 2: Silber; Abs 3: Gold). -/
def Bewerb.stufe : Bewerb → Stufe
  | .jugendEuropameisterschaft => .bronze
  | .jugendEuropacupGesamt => .bronze
  | .seniorWeltmeisterschaft => .bronze
  | .seniorEuropameisterschaft => .bronze
  | .staatsmeisterschaft => .silber
  | .jugendWeltmeisterschaft => .silber
  | .jugendWeltcupGesamt => .silber
  | .youthOlympicGames => .silber
  | .olympiaUndParalympics => .gold
  | .weltmeisterschaft => .gold
  | .weltcupGesamt => .gold
  | .worldGames => .gold
  | .europameisterschaft => .gold
  | .europacupGesamt => .gold
  | .weltrangliste => .gold
  | .europarangliste => .gold

/-- Der beste Platz, den die Liste verlangt („1. Platz“ oder „1.–6. Platz“ und ähnlich). -/
def Bewerb.hoechsterPlatz : Bewerb → Nat
  | .jugendEuropameisterschaft => 1
  | .jugendEuropacupGesamt => 1
  | .seniorWeltmeisterschaft => 1
  | .seniorEuropameisterschaft => 1
  | .staatsmeisterschaft => 1
  | .jugendWeltmeisterschaft => 1
  | .jugendWeltcupGesamt => 1
  | .youthOlympicGames => 6
  | .olympiaUndParalympics => 6
  | .weltmeisterschaft => 6
  | .weltcupGesamt => 6
  | .worldGames => 3
  | .europameisterschaft => 3
  | .europacupGesamt => 3
  | .weltrangliste => 6
  | .europarangliste => 3

/-- Reicht der Platz `platz` bei dem Bewerb für eine Leistungsauszeichnung? (§ 3, „1. Platz“ bis „1.–6. Platz“.)
    Lesart: der Platz muss zwischen 1 und dem höchsten Platz der Liste liegen. @key p3/abs1 @key p3/abs2 @key p3/abs3 -/
def leistungReicht (b : Bewerb) (platz : Nat) : Bool :=
  decide (1 ≤ platz) && decide (platz ≤ b.hoechsterPlatz)

/-- Die Stufe der Leistungsauszeichnung, die ein einzelnes Ergebnis begründet (§ 3 Abs 1 bis 3, jeweils nach ihrer Liste). -/
def leistungsStufe? (b : Bewerb) (platz : Nat) : Option Stufe :=
  if leistungReicht b platz then some b.stufe else none

/-- § 5 Abs 2: Sportleistungsmedaillen nur an Mitglieder eines steirischen Fachverbandes oder an Personen, die bei einem
    steirischen Sportverein tätig sind, dessen Sportzweig bei der Bundessportorganisation als Fachverband oder als Anwärter
    oder vorgemerkter Verband geführt ist. Lesart: die Sportzweig-Bedingung gilt nur für die Tätigkeit im Verein.
    @key p5/abs2 -/
def medaillenKreis (mitgliedFachverband taetigBeiVerein sportzweigGefuehrt : Bool) : Bool :=
  mitgliedFachverband || (taetigBeiVerein && sportzweigGefuehrt)

/-- Zeiten einer Funktionärin oder eines Funktionärs in vollen Monaten (§ 4 Abs 1 bis 2). Jede Zeit zählt für sich. -/
structure Funktionszeit where
  /-- Zeit in einem Sportverein oder in einer Sportorganisation. -/
  verein : Nat
  /-- Zeit auf Verbands- (Dach- bzw. Fachverband) oder Landesebene. -/
  verbandLand : Nat
  /-- Zeit auf Bundesebene oder internationaler Ebene. -/
  bundIntl : Nat
  deriving Repr

/-- § 4 Abs 1: Sportverdienstzeichen in Bronze, mindestens 10 Jahre (120 Monate) Funktionärin oder Funktionär in einem
    Sportverein oder in einer Sportorganisation. Reicht allein die Vereinszeit, ist die Antwort `ja`. Reichen nur die
    Verbands- und Bundeszeiten zusammen mit der Vereinszeit, ist sie `offen`: ob Verbands- und Bundeszeit
    Sportorganisation sind und ob Zeiten zusammenzählen, sagt der Text nicht. @key p4/abs1 -/
def verdienstBronze (f : Funktionszeit) : Wertung :=
  if decide (120 ≤ f.verein) then .ja
  else if decide (120 ≤ f.verein + f.verbandLand + f.bundIntl) then .offen
  else .nein

/-- § 4 Abs 2: Sportverdienstzeichen in Silber, eine der drei Zeiten: 15 Jahre im Verein (180 Monate) oder je 10 Jahre
    (120 Monate) auf Verbands- oder Landesebene oder auf Bundes- oder internationaler Ebene. Reicht keine davon allein, aber
    die Summe und gibt es neben der Vereinszeit Verbands- oder Bundeszeit, ist die Antwort `offen` (Zusammenzählen nicht im Wortlaut). @key p4/abs2 -/
def verdienstSilber (f : Funktionszeit) : Wertung :=
  if decide (180 ≤ f.verein) || decide (120 ≤ f.verbandLand) || decide (120 ≤ f.bundIntl) then .ja
  else if decide (0 < f.verbandLand + f.bundIntl) && decide (120 ≤ f.verein + f.verbandLand + f.bundIntl) then .offen
  else .nein

/-- § 4 Abs 3: Sportverdienstzeichen in Gold. Nach dem Wortlaut sind die Gründe Alternativen: Z 1 (dem Landessportrat oder
    Landessportfachrat mindestens zwei Perioden angehört), Z 2 (nachhaltige Förderung, eine Wertung), Z 3 (Silber erhalten),
    Z 4 (Vorschlag des Landessportrates). „oder“ steht nur zwischen Z 3 und Z 4; dass alle vier Alternativen sind, ist eine
    Lesart. Eine Periode allein reicht nicht; fehlt jeder andere Grund, ist die Antwort `nein`. @key p4/abs3 -/
def verdienstGold (perioden : Nat) (nachhaltig silberErhalten vorgeschlagen : Wertung) : Wertung :=
  Wertung.oder (if decide (2 ≤ perioden) then .ja else .nein)
    (Wertung.oder nachhaltig (Wertung.oder silberErhalten vorgeschlagen))

/-- § 4 Abs 5: Landessportehrenring („besonders herausragende Verdienste um den Sport in der Steiermark“, „höchste
    Auszeichnung“). Die Eingabe `wirkung` ist die Wertung, dass diese Verdienste und das Wirken vorliegen. Für Mitglieder des
    Landessportrates ist Voraussetzung, dass die Mitgliedschaft mindestens zwei Perioden dauerte; sonst entscheidet `wirkung`.
    @key p4/abs5 -/
def ringVoraussetzung (mitglied : Bool) (perioden : Nat) (wirkung : Wertung) : Wertung :=
  if mitglied then (if decide (2 ≤ perioden) then wirkung else .nein) else wirkung

/-- § 5 Abs 3: Eine Verdienstauszeichnung derselben Stufe kann an eine Person nur einmal verliehen werden. Für die Ehrengabe
    gilt das nicht (§ 5 Abs 3). Die Liste nennt die Stufen, die die Person schon hat. @key p5/abs3 -/
def neuVerleihungZulaessig (bisher : List Stufe) (stufe : Stufe) : Bool :=
  !bisher.contains stufe

/-- § 7 Abs 2: Die Stellen, die Vorschläge erstatten können, sind mindestens acht Wochen (56 Tage) vor dem Ehrungstermin
    einzuladen. Die Einladung ist rechtzeitig, wenn sie spätestens 56 Tage vor dem Termin liegt. @key p7/abs2 -/
def einladungRechtzeitig (einladung termin : Datum) : Bool :=
  Datum.le (einladung.plusTage 56) termin

/-- Dieselbe Prüfung, wenn die Verordnung am Tag der Einladung gilt; sonst `none`. -/
def einladungRechtzeitigAm (einladung termin : Datum) : Option Bool :=
  if inFassung einladung then some (einladungRechtzeitig einladung termin) else none

/-! ## Beispiele und Sätze -/

/-- Ein Platz 1 bei der Jugend-Europameisterschaft reicht für Bronze; ein Platz 2 bei der Staatsmeisterschaft nicht. -/
example : leistungsStufe? .jugendEuropameisterschaft 1 = some .bronze ∧
    leistungsStufe? .staatsmeisterschaft 2 = none := by decide

theorem stmkSportVO_leistung_platz_null_reicht_nicht (b : Bewerb) :
    leistungReicht b 0 = false := by
  cases b <;> decide

/-- Olympische Spiele: Platz 6 reicht für Gold, Platz 7 nicht. -/
example : leistungsStufe? .olympiaUndParalympics 6 = some .gold ∧
    leistungsStufe? .olympiaUndParalympics 7 = none := by decide

/-- Die Youth Olympic Games stehen in Silber (§ 3 Abs 2 Z 3), obwohl der Platz 1 bis 6 ist. -/
example : leistungsStufe? .youthOlympicGames 6 = some .silber := by decide

/-- Zwölf Jahre Funktionärin im Verein: Bronze ja; Silber nein, denn auf die 15 Jahre im Verein fehlen drei, und
    andere Zeiten, die man dazuzählen könnte, gibt es nicht (§ 4 Abs 2). -/
example : verdienstBronze ⟨144, 0, 0⟩ = .ja ∧ verdienstSilber ⟨144, 0, 0⟩ = .nein := ⟨rfl, rfl⟩

/-- Genau 120 Monate im Verein reichen für Bronze; 119 allein sind nein. -/
example : verdienstBronze ⟨120, 0, 0⟩ = .ja ∧ verdienstBronze ⟨119, 0, 0⟩ = .nein := ⟨rfl, rfl⟩

/-- Zehn Jahre auf Bundesebene reichen für Silber, ohne Vereinszeit. -/
example : verdienstSilber ⟨0, 0, 120⟩ = .ja := rfl

/-- Gold mit einer Periode im Landessportrat und sonst nichts: nein; mit einer offenen Wirkung: offen. -/
example : verdienstGold 1 .offen .nein .nein = .offen ∧ verdienstGold 1 .nein .nein .nein = .nein := ⟨rfl, rfl⟩

/-- Gold: Eine Silber-Auszeichnung oder ein Vorschlag des Landessportrates reichen. -/
example : verdienstGold 0 .nein .ja .nein = .ja ∧ verdienstGold 0 .nein .nein .ja = .ja := ⟨rfl, rfl⟩

/-- Mitglied des Landessportrates mit einer Periode erfüllt die Voraussetzung des Rings nicht, auch bei gutem Wirken. -/
example : ringVoraussetzung true 1 .ja = .nein ∧ ringVoraussetzung true 2 .ja = .ja := ⟨rfl, rfl⟩

/-- Ohne Mitgliedschaft entscheidet nur das Wirken. -/
example : ringVoraussetzung false 0 .offen = .offen := rfl

/-- Notwendige Bedingung: Wer nur im Verein tätig ist, braucht einen registrierten Sportzweig; wer im Fachverband ist, erfüllt den Kreis. -/
example : medaillenKreis true false false = true ∧ medaillenKreis false true false = false
    ∧ medaillenKreis false true true = true := by decide

/-- Wer schon eine Bronze-Auszeichnung hat, bekommt keine zweite Bronze-Auszeichnung, wohl aber eine in Silber. -/
example : neuVerleihungZulaessig [.bronze] .bronze = false ∧ neuVerleihungZulaessig [.bronze] .silber = true := by decide

/-- Einladung am 1. Jänner 2026: die Grenze ist der 26. Februar 2026 (56 Tage). -/
example : einladungRechtzeitig ⟨2026, 1, 1⟩ ⟨2026, 2, 26⟩ = true ∧
    einladungRechtzeitig ⟨2026, 1, 1⟩ ⟨2026, 2, 25⟩ = false := by decide +kernel

/-- Vor dem 5. Mai 2016 gilt diese Verordnung nicht; die Prüfung gibt dann `none`. -/
example : einladungRechtzeitigAm ⟨2016, 4, 1⟩ ⟨2016, 6, 1⟩ = none := by decide +kernel

/-- Satz: Eine Einladung ist rechtzeitig, wenn der Termin genau 56 Tage nach ihr liegt (Grenze eingeschlossen). -/
theorem stmkSportVO_einladung_grenze_genau :
    einladungRechtzeitig ⟨2026, 3, 1⟩ (Datum.plusTage ⟨2026, 3, 1⟩ 56) = true := by
  decide +kernel

end AustrianLawLean.StmkSportEhrenzV.Auszeichnungen
