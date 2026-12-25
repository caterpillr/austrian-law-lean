import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Steiermärkisches Landes-Sicherheitsgesetz: Tiere, Hunde, gefährliche Tiere, Schipisten (§§ 3b, 3c, 3e, 4 Abs 6, 5a)

Fassung: RIS, Landesrecht Steiermark, Gesetzesnummer 20000211, Stand 25. Dezember 2026. § 3b `LST40033360` (seit 26.
November 2024; davor `LST40015656`), § 3c `LST40003192`, § 3e `LST40026865`, § 4 `LST40034594`, § 5a `LST40003199`. CC BY 4.0.

Zitate (Wortlaut im RIS):
* **§ 3b Abs 3:** „Hunde sind an öffentlich zugänglichen Orten, wie auf öffentlichen Straßen oder Plätzen, Gaststätten,
  Geschäftslokalen und dergleichen, entweder mit einem um den Fang geschlossenen Maulkorb zu versehen oder so an der Leine zu
  führen, dass eine jederzeitige Beherrschung des Tieres gewährleistet ist.“
* **§ 3b Abs 4:** „In öffentlichen Parkanlagen sind Hunde jedenfalls an der Leine zu führen. Ausgenommen sind Flächen, die als
  Hundewiesen gekennzeichnet und eingezäunt sind.“
* **§ 3b Abs 6** (Auszug): „Der Maulkorb- oder Leinenzwang gilt nicht für Hunde, die zu speziellen Zwecken gehalten werden und
  die Sicherung des Hundes mit Maulkorb oder Leine der bestimmungsgemäßen Verwendung entgegensteht.“
* **§ 3b Abs 7** (Auszug): „Haftpflichtversicherung über eine Mindestdeckungssumme in der Höhe von 725.000 Euro“.
* **§ 3b Abs 8** (Auszug): „innerhalb der letzten fünf Jahre“ […] „binnen eines Jahres ab Anschaffung eines Hundes die
  erforderliche Sachkunde durch einen Hundekundenachweis zu erbringen.“
* **§ 3c Abs 3** (Auszug): „Die Bewilligung gemäß Abs. 1 ist zu erteilen, wenn keine Gefährdung der Gesundheit oder des Lebens
  von Menschen, keine unzumutbare Belästigung von Menschen und keine Gefährdung des Eigentums dritter Personen zu erwarten ist.“
* **§ 3e Abs 1** (Auszug): „ab frühestens einer halben Stunde nach Betriebsschluss“ […] „frühestens jedoch ab 17:00 Uhr.“
* **§ 4 Abs 6** (Auszug): „Die Übertretung der §§ 3 b und 3 c ist zusätzlich mit dem Verfall der Tiere zu bestrafen, die
  Gegenstand der strafbaren Handlung waren, wenn zu erwarten ist, dass bei einer Rückgabe des Tieres an die Tierhalterin/den
  Tierhalter weiterhin Gefahr besteht.“
* **§ 5a:** „Das Halten gefährlicher Tiere, für die zum Zeitpunkt des Inkrafttretens der Novelle LGBl. Nr. 88/2005 bereits eine
  Meldung an die Gemeinde“ […] „erstattet wurde, gilt als bewilligt im Sinne dieses Gesetzes.“

## Geltungsbeginn

§ 3b Abs 1 bis 6 werden für Tage ab dem 1. Jänner 2014 gerechnet (Abs 6 nennt Assistenzhunde erst ab dem 26. November 2024;
davor war die Liste schon „insbesondere“), Abs 7a ab dem 26. November 2024, Abs 7 ab dem 1. Jänner 2013, § 3c ab dem 20.
September 2005, § 3e ab dem 6. November 2020 (§ 6a). Davor `none`.

## Befunde

* `park_braucht_leine`: In einer Parkanlage genügt der Maulkorb nicht; nur auf einer gekennzeichneten **und** eingezäunten
  Hundewiese entfällt die Leine.
* Von dem Hundekundenachweis kann die Verordnung Ausnahmen vorsehen: Ob jemand davon ausgenommen ist, ist eine Eingabe von
  `nachweisPflicht`; bei offener Ausnahme ist das Ergebnis offen.
* `alte_meldung_gilt`: Ein vor dem 20. September 2005 gemeldetes gefährliches Tier gilt als bewilligt (§ 5a), solange die
  Bewilligung nicht widerrufen ist.
* Die Bewilligung eines gefährlichen Tieres verlangt hier nur, dass keine **unzumutbare** Belästigung zu erwarten ist; in
  Oberösterreich schadet jede (`OoePolStG.Tierhaltung.belaestigung_versagt_bewilligung`).

## Rechtsprechung

* VwGH 27. 1. 2016, Ro 2015/10/0041 (ECLI:AT:VWGH:2016:RO2015100041.J03): Die Aufsichtspflicht des § 3b Abs 1 gilt auch für
  Weidevieh eines zur Waldweide Berechtigten. Sie ist in `beaufsichtigungVerletzt` nicht auf bestimmte Tiere beschränkt.

## Nicht modelliert

* § 3b Abs 9 (Inhalt der Verordnung über den Nachweis; ob jemand nach Z 6 ausgenommen ist, ist Eingabe von
  `nachweisPflicht`); die Jahresfrist des Abs 8 ist nicht gerechnet. § 3c Abs 2 (Begriff der Gefährlichkeit: Eingabe), § 3d (Sofortmaßnahmen),
  § 3f. § 4 Abs 3 (die Übertretungen selbst; Rahmen: `StLSG.Strafen`), Abs 5 (Geld aus Bettelei:
  `Landespolizeistrafrecht.Tatbestaende.verfallStmk`).
* Ob ein Hund „zu speziellen Zwecken“ gehalten wird und die Sicherung entgegensteht (Eingaben); § 3b Abs 6 wird als Ausnahme von
  Abs 3 und 4 gelesen.
* Die Befristung und die Auflagen einer Bewilligung, der Widerruf außer über die Voraussetzungen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3b, 3c, 3e, 4 Abs 6, 5a StLSG: Hunde, gefährliche Tiere, Schipisten | `park_braucht_leine`, `alte_meldung_gilt`

namespace AustrianLawLean.StLSG.Tierhaltung

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

def seit {α : Type} (ab tat : Datum) (w : α) : Option α := if Datum.lt tat ab then none else some w

def giltAb2014 : Datum := ⟨2014, 1, 1⟩

/-- Ort, an dem ein Hund geführt wird. -/
inductive Ort where
  | nichtOeffentlich
  /-- Straßen, Plätze, Gaststätten, Geschäftslokale. -/
  | oeffentlich
  | parkanlage
  /-- Als Hundewiese gekennzeichnet **und** eingezäunt. -/
  | hundewiese
  deriving DecidableEq, Repr

/-- § 3b Abs 3 bis 6: Ist der Hund richtig gesichert? Für die Hundewiese nimmt Abs 4 nur die Leinenpflicht des Parks aus; ob
dort trotzdem Abs 3 (Maulkorb oder Leine) gilt, ist offen (`none`, wenn beides fehlt). `spezialzweck`: zu speziellen Zwecken gehalten und Maulkorb oder Leine
steht der Verwendung entgegen (Abs 6). `maulkorbWirksam` (Abs 5: kein Beißen, kein Abstreifen). `leineBeherrschbar`: an einer Leine, die
jederzeitige Beherrschung gewährleistet; `leineOhneBeherrschung`: an der Leine, aber ohne diese Gewähr. Im Park genügt das nur
zusammen mit dem Maulkorb (Abs 3 verlangt Maulkorb oder beherrschende Leine, Abs 4 die Führung an der Leine).

@key 20000211/p3b/abs3
@key 20000211/p3b/abs4
@key 20000211/p3b/abs5
@key 20000211/p3b/abs6 -/
def hundGesichert (tat : Datum) (o : Ort) (maulkorbWirksam leineBeherrschbar spezialzweck leineOhneBeherrschung : Bool) :
    Option Bool :=
  if Datum.lt tat giltAb2014 then none
  else if spezialzweck then some true
  else match o with
    | .nichtOeffentlich => some true
    | .hundewiese => if maulkorbWirksam || leineBeherrschbar then some true else none
    | .oeffentlich => some (maulkorbWirksam || leineBeherrschbar)
    | .parkanlage => some (leineBeherrschbar || (maulkorbWirksam && leineOhneBeherrschung))

/-- Im Park genügt der Maulkorb ohne Leine nicht. -/
theorem park_braucht_leine (tat : Datum) (m : Bool) (h : Datum.lt tat giltAb2014 = false) :
    hundGesichert tat .parkanlage m false false false = some false := by
  simp [hundGesichert, h]

/-- § 3b Abs 1 und 2: Dritte weder gefährdet noch unzumutbar belästigt; bei Hunden keine Verunreinigung stark frequentierter
öffentlicher Bereiche.

@key 20000211/p3b/abs1
@key 20000211/p3b/abs2 -/
def beaufsichtigungVerletzt (tat : Datum) (gefaehrdet unzumutbarBelaestigt : Wertung) (hund verunreinigt : Bool) :
    Option Wertung :=
  seit giltAb2014 tat (oder (oder gefaehrdet unzumutbarBelaestigt) (ofBool (hund && verunreinigt)))

/-- § 3b Abs 7: Haftpflichtversicherung mit mindestens 725 000 Euro (auch in einer Haushalts- oder Jagdversicherung).

@key 20000211/p3b/abs7 -/
def versicherungGenuegt (stichtag : Datum) (deckungEuro : Nat) : Option Bool :=
  seit ⟨2013, 1, 1⟩ stichtag (decide (725000 ≤ deckungEuro))

/-- § 3b Abs 7a: verboten sind die Schutzhundeausbildung und sonstige vergleichbare Ausbildungen, die ein gegen den Menschen
gerichtetes Angriffsverhalten beinhalten, außer für Diensthunde des Bundes. Ob der Zusatz vom Angriff auch die
Schutzhundeausbildung beschränkt, ist offen.

@key 20000211/p3b/abs7a -/
def ausbildungVerboten (stichtag : Datum) (schutzhundeausbildung vergleichbar angriffGegenMenschen diensthundDesBundes : Bool) :
    Option Wertung :=
  seit ⟨2024, 11, 26⟩ stichtag
    (if diensthundDesBundes then .nein
     else if (schutzhundeausbildung || vergleichbar) && angriffGegenMenschen then .ja
     else if schutzhundeausbildung then .offen
     else .nein)

/-- § 3b Abs 8: Wer in den letzten fünf Jahren keine Hundehaltung nachweisen kann, muss die Sachkunde binnen eines Jahres ab
Anschaffung nachweisen. Die fünf Jahre zählen „ausgehend vom Monat der Meldung“; die Eingabe `monateSeitLetzterHaltung`
rechnet sie in Monaten (*Lesart*: „innerhalb der letzten fünf Jahre“ heißt höchstens 60 Monate).

`verordnungAusnahme`: Ist die Person nach der Verordnung nach Abs 9 Z 6 vom Nachweis ausgenommen? Deren Inhalt ist
nicht gelesen, daher eine Eingabe.

@key 20000211/p3b/abs8
@key 20000211/p3b/abs9/z6

@nicht-modelliert 20000211/p3b/abs9/satz1: Auftrag an die Landesregierung, eine Verordnung zu erlassen; ohne eigene Rechtsfolge für Halter
@nicht-modelliert 20000211/p3b/abs9/satz2: Auftrag zum Mindestinhalt der Verordnung; gerechnet wird nur die Ausnahme nach Z 6
@nicht-modelliert 20000211/p3b/abs9/z1: Inhalt der Verordnung (Ausbildungsberechtigung)
@nicht-modelliert 20000211/p3b/abs9/z2: Inhalt der Verordnung (Dauer der Ausbildung)
@nicht-modelliert 20000211/p3b/abs9/z3: Inhalt der Verordnung (Ausbildungsinhalte)
@nicht-modelliert 20000211/p3b/abs9/z4: Inhalt der Verordnung (Kosten)
@nicht-modelliert 20000211/p3b/abs9/z5: Inhalt der Verordnung (Form und Inhalt des Nachweises)
@nicht-modelliert 20000211/p3b/abs10: im Abruf nur der Fassungsvermerk, keine Regel -/
def nachweisPflicht (stichtag : Datum) (monateSeitLetzterHaltung : Option Nat) (verordnungAusnahme : Wertung) : Option Wertung :=
  seit giltAb2014 stichtag (und (ofBool (match monateSeitLetzterHaltung with
    | none => true
    | some m => decide (60 < m))) (nicht verordnungAusnahme))

example : versicherungGenuegt ⟨2026, 1, 2⟩ 725000 = some true ∧ versicherungGenuegt ⟨2026, 1, 2⟩ 724999 = some false ∧
    versicherungGenuegt ⟨2012, 12, 31⟩ 725000 = none ∧ ausbildungVerboten ⟨2026, 1, 2⟩ true false true false = some .ja ∧
    ausbildungVerboten ⟨2026, 1, 2⟩ true false false false = some .offen ∧
    ausbildungVerboten ⟨2026, 1, 2⟩ false true false false = some .nein ∧
    ausbildungVerboten ⟨2026, 1, 2⟩ true false true true = some .nein ∧
    ausbildungVerboten ⟨2024, 11, 25⟩ true false true false = none ∧
    nachweisPflicht ⟨2026, 1, 2⟩ none .nein = some .ja ∧ nachweisPflicht ⟨2026, 1, 2⟩ (some 60) .nein = some .nein ∧
    nachweisPflicht ⟨2026, 1, 2⟩ (some 61) .nein = some .ja ∧ nachweisPflicht ⟨2026, 1, 2⟩ none .ja = some .nein ∧
    nachweisPflicht ⟨2026, 1, 2⟩ (some 61) .offen = some .offen ∧ nachweisPflicht ⟨2026, 1, 2⟩ (some 60) .offen = some .nein ∧
    nachweisPflicht ⟨2013, 12, 31⟩ none .nein = none := by decide +kernel

example : hundGesichert ⟨2026, 1, 2⟩ .oeffentlich true false false false = some true ∧
    hundGesichert ⟨2026, 1, 2⟩ .oeffentlich false false false false = some false ∧
    hundGesichert ⟨2026, 1, 2⟩ .hundewiese false false false false = none ∧
    hundGesichert ⟨2026, 1, 2⟩ .hundewiese true false false false = some true ∧
    hundGesichert ⟨2026, 1, 2⟩ .parkanlage false false true false = some true ∧
    hundGesichert ⟨2026, 1, 2⟩ .parkanlage true false false true = some true ∧
    hundGesichert ⟨2026, 1, 2⟩ .parkanlage false false false true = some false ∧
    beaufsichtigungVerletzt ⟨2026, 1, 2⟩ .nein .nein true true = some .ja ∧
    beaufsichtigungVerletzt ⟨2026, 1, 2⟩ .nein .offen false true = some .offen := by decide +kernel

/-- § 3c Abs 3: Die Bewilligung ist zu erteilen, wenn keine Gefährdung von Menschen oder Eigentum und keine unzumutbare
Belästigung zu erwarten ist.

@key 20000211/p3c/abs3

@nicht-modelliert 20000211/p3c/abs2: der Begriff des gefährlichen Tieres ist die Eingabe gefaehrlich -/
def bewilligungZuErteilen (gefaehrdungMenschen unzumutbareBelaestigung gefaehrdungEigentum : Wertung) : Wertung :=
  und (nicht gefaehrdungMenschen) (und (nicht unzumutbareBelaestigung) (nicht gefaehrdungEigentum))

/-- § 3c Abs 1, § 4 Abs 3 Z 2 und § 5a: Halten eines gefährlichen Tieres ohne Bewilligung. `gemeldet` ist der Tag der Meldung
an die Gemeinde nach dem Tierschutz- und Tierhaltegesetz 2002. Eine widerrufene Bewilligung (§ 3c Abs 4, `widerrufen`) deckt
das Halten nicht mehr, auch wenn sie nach § 5a als erteilt galt (*Lesart*: § 5a setzt die alte Meldung nur der Bewilligung
gleich).

@key 20000211/p3c/abs1
@key 20000211/p5a

@nicht-modelliert 20000211/p4/abs3: die Ziffern werden nicht zu einer Entscheidung zusammengesetzt; die Verbote der §§ 3b und 3c stehen in diesem Modul, die Ziffern 4 bis 6 (Zutritt, Schipisten, Zelte) sind nicht gerechnet -/
def ohneBewilligung (tat : Datum) (gefaehrlich : Wertung) (bewilligt : Bool) (gemeldet : Option Datum) (widerrufen : Bool) :
    Option Wertung :=
  seit ⟨2005, 9, 20⟩ tat
    (if (bewilligt || gemeldet.any (fun m => Datum.lt m ⟨2005, 9, 20⟩)) && !widerrufen then .nein else gefaehrlich)

theorem alte_meldung_gilt (tat m : Datum) (g : Wertung) (b : Bool) (h : Datum.lt tat ⟨2005, 9, 20⟩ = false)
    (hm : Datum.lt m ⟨2005, 9, 20⟩ = true) : ohneBewilligung tat g b (some m) false = some .nein := by
  simp [ohneBewilligung, seit, h, hm]

/-- § 3c Abs 4: Widerruf, wenn eine Voraussetzung weggefallen ist.

@key 20000211/p3c/abs4 -/
def widerruf (gefaehrdung belaestigung eigentum : Wertung) : Wertung :=
  nicht (bewilligungZuErteilen gefaehrdung belaestigung eigentum)

/-- Am Tag der Novelle gemeldet zählt nicht mehr (*Lesart*: „bereits“ heißt vor dem Inkrafttreten). -/
example : ohneBewilligung ⟨2026, 1, 2⟩ .ja false (some ⟨2005, 9, 19⟩) false = some .nein ∧
    ohneBewilligung ⟨2026, 1, 2⟩ .ja false (some ⟨2005, 9, 20⟩) false = some .ja ∧
    ohneBewilligung ⟨2026, 1, 2⟩ .ja false (some ⟨2005, 9, 19⟩) true = some .ja ∧
    ohneBewilligung ⟨2026, 1, 2⟩ .ja false none false = some .ja ∧ ohneBewilligung ⟨2005, 9, 19⟩ .ja false none false = none ∧
    bewilligungZuErteilen .nein .nein .nein = .ja ∧ bewilligungZuErteilen .nein .offen .nein = .offen ∧
    widerruf .nein .nein .ja = .ja := by decide +kernel

/-- § 3e Abs 1: frühester Beginn eines Verbots, eine gesperrte Piste zu befahren oder zu begehen, in Minuten ab Mitternacht:
eine halbe Stunde nach Betriebsschluss, nicht vor 17:00 Uhr.

@key 20000211/p3e/abs1

@nicht-modelliert 20000211/p3e/abs2: Zuständigkeit der Bezirksverwaltungsbehörde bei mehreren Gemeinden
@nicht-modelliert 20000211/p3e/abs3: Kundmachung der Verordnung durch Tafeln; die Verordnung ist nicht modelliert -/
def fruehesterVerbotsbeginn (stichtag : Datum) (betriebsschlussMinuten : Nat) : Option Nat :=
  seit ⟨2020, 11, 6⟩ stichtag (max (betriebsschlussMinuten + 30) (17 * 60))

/-- Betriebsschluss 16:00 oder 16:30: 17:00; 16:31: 17:01. -/
example : fruehesterVerbotsbeginn ⟨2026, 1, 2⟩ 960 = some 1020 ∧ fruehesterVerbotsbeginn ⟨2026, 1, 2⟩ 990 = some 1020 ∧
    fruehesterVerbotsbeginn ⟨2026, 1, 2⟩ 991 = some 1021 ∧ fruehesterVerbotsbeginn ⟨2020, 11, 5⟩ 960 = none := by decide

/-- § 4 Abs 6: Verfall der Tiere zusätzlich zur Strafe, wenn bei Rückgabe weiterhin Gefahr zu erwarten ist (zwingend).

@key 20000211/p4/abs6 -/
def tierVerfall (uebertretung3bOder3c : Bool) (weiterhinGefahr : Wertung) : Wertung :=
  und (ofBool uebertretung3bOder3c) weiterhinGefahr

example : tierVerfall true .ja = .ja ∧ tierVerfall false .ja = .nein ∧ tierVerfall true .offen = .offen := by decide

end AustrianLawLean.StLSG.Tierhaltung
