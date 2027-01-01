import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Magistrats-Bedienstetengesetz Salzburg: Abfertigung (§§ 200 bis 202)

Keine Rechtsauskunft. Siehe README.

Fassung: § 176 (`LSB40013944`), § 200 (`LSB40013968`), § 201 (`LSB40013969`), § 202 (`LSB40030055`), Gesetzesnummer `20000806` (Landesrecht Salzburg), geltende
Fassung, Abruf 31. Dezember 2026. Die früheren Fassungen des § 202 (`LSB40013970` vom 1. September 2012, `LSB40017912` vom
1. Jänner 2016) wurden am 1. Jänner 2027 verglichen: Sie sagen ‚Monatsentgelt‘ statt ‚Monatsbezug‘ bzw. ‚einverständlich‘ statt
‚einvernehmlich‘, die Fristen, Vervielfacher und Ausschlüsse sind gleich. Vor dem 1. September 2012 galt ein anderes Gesetz; dort
antworten die Funktionen `nichtGeregelt`.

Zitate (Auszug):
* § 176 Abs 1: „Soweit nicht Anderes bestimmt ist, verjährt der Anspruch auf Leistungen, wenn er nicht innerhalb von drei Jahren geltend
  gemacht wird, nachdem die anspruchsbegründende Leistung erbracht worden oder der anspruchsbegründende Aufwand entstanden ist.“
* § 176 Abs 4 Z 2: „die schriftliche Geltendmachung eines noch nicht verjährten Anspruches durch die oder den Vertragsbediensteten gegenüber
  dem Dienstgeber die Verjährung unterbricht.“
* § 176 Abs 5: „Bringt eine Vertragsbedienstete oder ein Vertragsbediensteter innerhalb von drei Monaten 1. nach Erhalt einer endgültigen
  abschlägigen Entscheidung oder 2. wenn die Stadt binnen zwölf Monaten keine endgültige Entscheidung trifft, nach Ablauf dieser Frist
  keine Klage ein, gilt die Unterbrechung (Abs 4 Z 2) als nicht eingetreten.“
* § 200 Abs 2: „Eine Abfertigung gebührt nicht, wenn“ (u. a.) „die Beamtin oder der Beamte freiwillig aus dem Dienstverhältnis austritt und
  nicht Abs 3 anzuwenden ist“.
* § 201 Abs 1: „bei Ausscheiden einer definitiven Beamtin oder eines definitiven Beamten und“ … „von mehr als fünf Jahren das 18-Fache des
  Monatsbezugs“.
* § 202 Abs 1: „deren bzw dessen Dienstverhältnis vor dem 1. Jänner 2003 begonnen hat, gebührt beim Enden des Dienstverhältnisses nach
  Maßgabe der folgenden Bestimmungen eine Abfertigung.“
* § 202 Abs 9: „Die Abfertigung beträgt nach einer Dauer des Dienstverhältnisses von 3 Jahren das Zweifache, 5 Jahren das Dreifache, 10
  Jahren das Vierfache, 15 Jahren das Sechsfache, 20 Jahren das Neunfache, 25 Jahren das Zwölffache“.
* § 202 Abs 13: „Wird das Dienstverhältnis durch den Tod der oder des Vertragsbediensteten gelöst, tritt an die Stelle der Abfertigung
  ein Sterbekostenbeitrag. Dieser beträgt die Hälfte der Abfertigung.“

## Geltungsbeginn

Gelesen: § 218 und §§ 219 bis 223 MBG (In-Kraft-Treten und Übergang). Für §§ 200 bis 202 enthalten sie keine Übergangsregel außer den
Fassungswechseln des § 202 (oben). Das Modell antwortet für Enden des Dienstverhältnisses ab dem 1. September 2012, davor
`nichtGeregelt` bzw. `none`.

## Rechtsprechung

Abgefragt am 1. Jänner 2027 (`ris.py judikatur`, Suchworte ‚Magistrats-Bedienstetengesetz‘ bei VwGH, OGH und Landesverwaltungsgericht,
auch in den Entscheidungstexten des OGH, und ‚Abfertigung Magistrats-Bedienstetengesetz Salzburg‘): keine Entscheidung zu den §§ 200 bis 202.
Die Modellierung folgt dem Wortlaut. Materialien nicht gelesen.

## Befunde

Beamtinnen und Beamte zählen bei einem Austritt wegen eines Kindes ab der Geburt (sechs Jahre, auch beim angenommenen oder
Pflegekind), Vertragsbedienstete ab der Annahme bzw. Übernahme (sechs Monate, Kind unter zwei Jahren): `kind_anker_verschieden`.
Für eine Dauer unter drei Jahren nennt der Tarif des § 201 Abs 2 und des § 202 Abs 9 keinen Vervielfacher (`none`, nicht null).

## Lesarten

* § 176 (nur Vertragsbedienstete; bei Beamtinnen und Beamten ist die Geltendmachung im Verwaltungsverfahren einer Klage gleich, Abs 4
  Z 1): Wurde rechtzeitig schriftlich geltend gemacht, gilt die Unterbrechung nur, wenn die Klage binnen drei Monaten kommt (ab der
  endgültigen Ablehnung, sonst zwölf Monate plus drei Monate ab der Geltendmachung). Eine rechtzeitige Klage wird als gehörig
  fortgesetzt gelesen (§ 1497 ABGB). Läuft die Klagefrist noch, ist nicht verjährt.
  Eine Klage innerhalb der drei Jahre unterbricht für sich, auch nach Ablauf der drei Monate. Hemmung nach §§ 1494, 1496 ABGB ist Eingabe.

* § 202 Abs 3 Z 3 und 4: Das Alter des Kindes (unter zwei Jahren) wird bei der Annahme oder Übernahme geprüft, nicht erst bei der
  Kündigung; der Satzbau lässt beides zu.
* Eine Dauer ‚von 3 Jahren‘ ist erreicht, wenn 36 Monate vollendet sind; dasselbe für die weiteren Stufen. ‚Bis zu drei Jahren‘
  schließt drei Jahre ein.
* ‚Innerhalb von‘ … ‚nach‘ der Eheschließung bzw. Geburt: Der letzte Tag ist derselbe Tag des Monats (§ 902 Abs 2 ABGB); fällt er auf
  einen Samstag, Sonntag oder Feiertag, rückt er nach Art 5 EuFrÜb bzw. § 903 ABGB hinaus (`Grundlagen.Fristende`, Regel des
  Zivilrechts; hängt es am Karfreitag, ist die Antwort zwischen den beiden Tagen `offen`).
* Beim Austritt der Beamtin (§ 19 Abs 2: wirksam mit Ablauf eines Monats) ist offen, ob die Erklärung oder das Wirksamwerden in der Frist
  liegen muss; Antwort `ja`, wenn beide darin liegen, `nein`, wenn keines, sonst `offen`.
* § 202 Abs 2 Z 7: Eine zustande gekommene Vereinbarung über die Abfertigung wird als Anspruch dem Grunde nach gelesen; ihre Höhe richtet
  sich nach der Vereinbarung und ist nicht gerechnet.

## Nicht modelliert

* § 201 Abs 3 (Anrechnung der im Ruhestand empfangenen Ruhegenüsse): ‚einzurechnen‘ lässt offen, wie; `hoehe` gibt dann `none`.
* § 202 Abs 6, zweite Variante: Fortsetzung mit vermindertem Arbeitszeitausmaß nach § 253c Abs 2 ASVG statt Kündigung (Anspruch
  mit der Herabsetzung). `Beendigung` kennt nur das Ende des Dienstverhältnisses.
* § 202 Abs 10 (Monatsbezug bei Teilzeit): Der maßgebliche Monatsbezug ist Eingabe.
* § 202 Abs 12 (Vordienstzeiten bei der Stadt in einem anderen Dienstverhältnis): wie Abs 11, Eingabe.
* Das Alter der Frauen in § 202 Abs 5 (60 Jahre) wird wörtlich übernommen, nicht beurteilt.
* § 1 Abs 3 (Theaterarbeit, Hausbesorger, Bauarbeiter, Lehrlinge, Praktikanten: das Gesetz gilt nicht).
* § 176 Abs 2 und 3 (Rückforderung, Verjährtes nicht zurückforderbar): in `rueckforderungOffen` nur die Abfertigung.
* § 203 (Betriebliche Mitarbeitervorsorge für ab 2003 begonnene Dienstverhältnisse): nur als Ausgang `mitarbeitervorsorge`.
* COVID-19-Fristenregeln 2020: Es sind Fristen des Dienstverhältnisses, keine Verfahrensfristen.
-/
-- Modultabelle: §§ 176, 200, 201, 202 MBG (Verjährung, Abfertigung, Sterbekostenbeitrag, Rückerstattung) | `kind_anker_verschieden`, `tarif_stufen`, `sterbekosten_halb`, `sbgMbg_verjaehrung_klagefrist`

namespace AustrianLawLean.SbgMBG.Abfertigung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende Regel Fristfunktion argKalender)

/-- Beginn der Fassungen, die das Modell kennt (1. September 2012). -/
def inKraft : Datum := ⟨2012, 9, 1⟩

/-- Dienstverhältnisse der Vertragsbediensteten, die vor diesem Tag begonnen haben, fallen unter § 202, spätere unter § 203.
@key 20000806/p202/abs1 -/
def stichtagVorsorge : Datum := ⟨2003, 1, 1⟩

/-! ## Vervielfacher -/

/-- Der Tarif des § 201 Abs 2 (Beamtinnen und Beamte, Austritt nach § 200 Abs 3) und des § 202 Abs 9 (Vertragsbedienstete): Vielfaches
des Monatsbezugs nach der Dauer in vollendeten Monaten; `none` unter drei Jahren (kein Vervielfacher genannt).
@key 20000806/p202/abs9
@key 20000806/p201/abs2 -/
def tarif (monate : Nat) : Option Nat :=
  if 300 ≤ monate then some 12
  else if 240 ≤ monate then some 9
  else if 180 ≤ monate then some 6
  else if 120 ≤ monate then some 4
  else if 60 ≤ monate then some 3
  else if 36 ≤ monate then some 2
  else none

/-- Die Stufen des Tarifs auf den Monat genau. -/
theorem tarif_stufen :
    tarif 35 = none ∧ tarif 36 = some 2 ∧ tarif 59 = some 2 ∧ tarif 60 = some 3 ∧ tarif 119 = some 3 ∧ tarif 120 = some 4 ∧
    tarif 179 = some 4 ∧ tarif 180 = some 6 ∧ tarif 239 = some 6 ∧ tarif 240 = some 9 ∧ tarif 299 = some 9 ∧ tarif 300 = some 12 := by
  decide

/-- Wer länger gedient hat, bekommt nie weniger: Mehr Monate ergeben höchstens einen größeren Vervielfacher (`none` zählt als null). -/
theorem tarif_monoton (a b : Nat) (h : a ≤ b) : (tarif a).getD 0 ≤ (tarif b).getD 0 := by
  unfold tarif
  repeat' split
  all_goals simp only [Option.getD_some, Option.getD_none]
  all_goals omega

/-! ## Fristen nach einem Ereignis -/

/-- Liegt der Tag `d` ‚innerhalb von‘ `monate` Monaten nach dem Ereignis? Vor dem Ereignis `nein`; Ereignisse vor 2000 sind `offen`
(die Kalenderrechnung beginnt 2000, auch wenn die Frist offenkundig abgelaufen ist); am rechnerisch letzten Tag und davor
`ja`; bei freiem letzten Tag rückt er hinaus (Regel des Zivilrechts), und was vom Karfreitag abhängt, ist `offen`. -/
def binnenMonaten (ereignis : Datum) (monate : Nat) (d : Datum) : Wertung :=
  if Datum.lt d ereignis then .nein
  else if ereignis.jahr < 2000 then .offen
  else (Regel.ende Regel.zivilrecht (argKalender .offen) (Datum.toTag (ereignis.plusMonate monate))).rechtzeitig (Datum.toTag d)

/-- Beispiele: Eheschließung am 15. März 2025, Frist sechs Monate. Der 15. September 2025 (Montag) gilt noch, der 16. nicht mehr. Fällt
der letzte Tag auf einen Sonntag (Ereignis 14. März 2026, Ende 14. März 2027), ist der Montag noch rechtzeitig, der Dienstag nicht. -/
example :
    binnenMonaten ⟨2025, 3, 15⟩ 6 ⟨2025, 9, 15⟩ = .ja ∧ binnenMonaten ⟨2025, 3, 15⟩ 6 ⟨2025, 9, 16⟩ = .nein ∧
    binnenMonaten ⟨2026, 3, 14⟩ 12 ⟨2027, 3, 15⟩ = .ja ∧ binnenMonaten ⟨2026, 3, 14⟩ 12 ⟨2027, 3, 16⟩ = .nein ∧
    binnenMonaten ⟨2025, 3, 15⟩ 6 ⟨2025, 3, 14⟩ = .nein := by decide +kernel

/-! ## Vertragsbedienstete (§ 202) -/

/-- Wodurch das Dienstverhältnis endet. Die Felder sind Tatsachen, Wertungen haben die Voreinstellung `offen`. -/
inductive Beendigung where
  /-- Auf bestimmte Zeit (§ 23 Abs 1) und durch Zeitablauf geendet (Abs 2 Z 1). -/
  | zeitablaufBefristet
  /-- Kündigung durch die Stadt; `ausgeschlossen`: nach § 26 Abs 2 Z 1, 3 oder 6 (Abs 2 Z 2). -/
  | kuendigungStadt (ausgeschlossen : Bool)
  /-- Kündigung durch die Vertragsbedienstete oder den Vertragsbediensteten (Abs 2 Z 3; Ausnahmen in Abs 3, 5 und 6). -/
  | kuendigungBedienstete
  /-- Entlassung nach § 29 Abs 2; `verschulden`: es trifft die oder den Bediensteten ein Verschulden (Abs 2 Z 4). -/
  | entlassung (verschulden : Wertung)
  /-- Ende nach § 29 Abs 3 oder 4 (Amtsverlust durch Urteil, Verlust eines Aufnahmeerfordernisses; Abs 2 Z 5). -/
  | verlustDesAmts
  /-- Vorzeitiger Austritt; `wichtigerGrund` nach § 29 Abs 5 (Abs 2 Z 6). -/
  | austritt (wichtigerGrund : Wertung)
  /-- Einvernehmliche Lösung; `vereinbart`: über die Abfertigung ist eine Vereinbarung zustande gekommen (Abs 2 Z 7). -/
  | einvernehmlich (vereinbart : Bool)
  /-- § 24 Abs 1 Z 3, 4 oder 7: Übernahme in ein anderes Dienstverhältnis zur Stadt oder Richteramt (Abs 2 Z 8). -/
  | uebernahmeOderRichteramt
  /-- Ende durch Zeitablauf nach § 174 Abs 9 oder mit Ablauf des Jahres der Vollendung des 65. Lebensjahres (§ 24 Abs 1 Z 6 und 10); nicht in
  Abs 2 genannt. -/
  | sonstigesEnde
  /-- Tod (§ 24 Abs 1 Z 1; Abs 13). -/
  | tod
  deriving DecidableEq, Repr

/-- Ein Anlass nach § 202 Abs 3, der eine Kündigung durch die Bedienstete oder den Bediensteten doch abfertigungsberechtigt macht. -/
inductive Anlass where
  /-- Z 1: Eheschließung oder eingetragene Partnerschaft am Tag `am`. -/
  | ehe (am : Datum) (aufrecht : Bool)
  /-- Z 2: Geburt eines eigenen Kindes am Tag `geburt`. -/
  | geburt (geburt : Datum)
  /-- Z 3: Annahme an Kindes statt am Tag `am`, Kind geboren am `geburt`. -/
  | annahme (am geburt : Datum)
  /-- Z 4: Übernahme in unentgeltliche Pflege am Tag `am`, Kind geboren am `geburt`. -/
  | pflege (am geburt : Datum)
  /-- Z 5: Kündigung spätestens zwei Monate vor Ablauf einer Karenz nach MSchG oder VKG, die mit Ablauf des Tages `ende` endet. -/
  | karenz (ende : Datum)
  /-- Z 6: Kündigung während einer Teilzeitbeschäftigung nach §§ 15h, 15i MSchG oder §§ 8, 8a VKG. -/
  | teilzeit (waehrend : Bool)
  deriving DecidableEq, Repr

/-- Das Kind hat am Tag `am` das zweite Lebensjahr noch nicht vollendet (Abs 3 Z 3 und 4). -/
def unterZwei (am geburt : Datum) : Bool := Datum.lt am (Datum.geburtstag geburt 2)

/-- Liegt die Kündigung vom Tag `k` im Anlass?
@key 20000806/p202/abs3 -/
def anlassErfuellt (k : Datum) : Anlass → Wertung
  | .ehe am aufrecht => if aufrecht then binnenMonaten am 6 k else .nein
  | .geburt g => binnenMonaten g 6 k
  | .annahme am g => if unterZwei am g then binnenMonaten am 6 k else .nein
  | .pflege am g => if unterZwei am g then binnenMonaten am 6 k else .nein
  | .karenz ende =>
      -- Zwei Lesarten der rückwärts gerechneten zwei Monate: Kündigung plus zwei Monate, oder Ende minus zwei Monate auf denselben Tag.
      -- Ist der letzte Tag der rückwärts gerechneten Frist ein Sonn- oder Feiertag, ist zudem offen, ob er auf den Werktag davor rückt.
      if ende.jahr ≤ 2000 then .offen
      else
        let letzter : Datum := if 2 < ende.monat then ⟨ende.jahr, ende.monat - 2, min ende.tag (Datum.tageImMonat ende.jahr (ende.monat - 2))⟩
          else ⟨ende.jahr - 1, ende.monat + 10, min ende.tag (Datum.tageImMonat (ende.jahr - 1) (ende.monat + 10))⟩
        let rueck := (Fristfunktion.rueckwaerts.ende (argKalender .offen) (Datum.toTag letzter)).rechtzeitig (Datum.toTag k)
        let vorwaerts := Datum.le (k.plusMonate 2) ende
        if vorwaerts && decide (rueck = .ja) then .ja else if !vorwaerts && decide (rueck = .nein) then .nein else .offen
  | .teilzeit w => Wertung.ofBool w

/-- Das Kind unter zwei Jahren: am Tag vor dem zweiten Geburtstag ja, am Geburtstag nicht mehr. -/
example : unterZwei ⟨2027, 5, 9⟩ ⟨2025, 5, 10⟩ = true ∧ unterZwei ⟨2027, 5, 10⟩ ⟨2025, 5, 10⟩ = false := by decide

/-- Karenzende 30. Juni 2027: die Kündigung vom 30. April gilt, die vom 1. Mai nicht. Bei einem Ende am 31. August ist der 1. Juli nach
beiden Lesarten zu spät, der 30. Juni gilt; ein Ende am 30. September lässt den 31. Juli offen. -/
example :
    anlassErfuellt ⟨2027, 4, 30⟩ (.karenz ⟨2027, 6, 30⟩) = .ja ∧ anlassErfuellt ⟨2027, 5, 1⟩ (.karenz ⟨2027, 6, 30⟩) = .nein ∧
    anlassErfuellt ⟨2027, 6, 30⟩ (.karenz ⟨2027, 8, 31⟩) = .ja ∧ anlassErfuellt ⟨2027, 7, 1⟩ (.karenz ⟨2027, 8, 31⟩) = .nein ∧
    anlassErfuellt ⟨2027, 7, 31⟩ (.karenz ⟨2027, 9, 30⟩) = .offen := by decide +kernel

/-- Die Kündigung wegen Alters, Pension oder Gleitpension (§ 202 Abs 5 und 6). Tatsachen. -/
structure Alter where
  /-- Geburtsdatum. -/
  geburt : Datum
  /-- Frau (für sie nennt Abs 5 das 60., für den Mann das 65. Lebensjahr). -/
  frau : Bool
  /-- Dauer des ununterbrochenen Dienstverhältnisses in vollendeten Monaten. -/
  monateUnunterbrochen : Nat
  /-- Kündigung wegen der vorzeitigen Alterspension bei langer Versicherungsdauer (Abs 5 Z 1 lit b). -/
  vorzeitigeLangeVersicherung : Bool
  /-- Kündigung wegen einer Pension aus geminderter Arbeitsfähigkeit oder vorzeitiger Alterspension wegen geminderter Arbeitsfähigkeit
  (Abs 5 Z 2). -/
  gemindert : Bool
  /-- Kündigung wegen einer Gleitpension (Abs 6). -/
  gleitpension : Bool
  deriving DecidableEq, Repr

/-- Berechtigt die Kündigung vom Tag `k` nach § 202 Abs 5 oder 6? Abs 5 Z 1 verlangt zehn Jahre und Alter bzw. lange Versicherung,
Abs 5 Z 2 (geminderte Arbeitsfähigkeit) keine Mindestdauer, Abs 6 (Gleitpension) zehn Jahre.
@key 20000806/p202/abs5
@key 20000806/p202/abs6 -/
def altersgrundErfuellt (k : Datum) (a : Alter) : Bool :=
  a.gemindert ||
  (decide (120 ≤ a.monateUnunterbrochen) &&
    (Datum.le (Datum.geburtstag a.geburt (if a.frau then 60 else 65)) k || a.vorzeitigeLangeVersicherung || a.gleitpension))

/-- Zehn Jahre und Alter: Der Mann am 65. Geburtstag ja, am Tag davor nein; die Frau am 60.; bei nur 119 Monaten zählt nur die geminderte
Arbeitsfähigkeit. -/
example :
    altersgrundErfuellt ⟨2027, 4, 10⟩ ⟨⟨1962, 4, 10⟩, false, 120, false, false, false⟩ = true ∧
    altersgrundErfuellt ⟨2027, 4, 9⟩ ⟨⟨1962, 4, 10⟩, false, 120, false, false, false⟩ = false ∧
    altersgrundErfuellt ⟨2027, 4, 10⟩ ⟨⟨1967, 4, 10⟩, true, 120, false, false, false⟩ = true ∧
    altersgrundErfuellt ⟨2027, 4, 10⟩ ⟨⟨1962, 4, 10⟩, false, 119, true, false, true⟩ = false ∧
    altersgrundErfuellt ⟨2027, 4, 10⟩ ⟨⟨1980, 4, 10⟩, false, 12, false, true, false⟩ = true := by decide

/-- Was beim Ende eines Vertragsbedienstetenverhältnisses gebührt. -/
inductive Anspruch where
  /-- Eine Abfertigung dem Grunde nach. -/
  | abfertigung
  /-- Ein Sterbekostenbeitrag (Abs 13). -/
  | sterbekostenbeitrag
  /-- Keine Abfertigung. -/
  | keine
  /-- Das Dienstverhältnis hat ab 2003 begonnen: Mitarbeitervorsorge nach § 203, nicht § 202. -/
  | mitarbeitervorsorge
  /-- Offen. -/
  | offen
  /-- Vor dem 1. September 2012: ein anderes Gesetz. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Ein Fall nach § 202. -/
structure Fall where
  /-- Beginn des Dienstverhältnisses. -/
  beginn : Datum
  /-- Tag des Endes (bei der Kündigung: Tag, an dem sie ausgesprochen wird). -/
  tag : Datum
  /-- Art der Beendigung. -/
  beendigung : Beendigung
  /-- Anlass nach Abs 3, falls einer geltend gemacht wird. -/
  anlass : Option Anlass
  /-- Alter und Pensionsgrund nach Abs 5 und 6, falls geltend gemacht. -/
  alter : Option Alter
  /-- Für dieselbe Eheschließung bzw. dasselbe Kind wurde die Abfertigung schon in Anspruch genommen (Abs 4). -/
  schonInAnspruchGenommen : Bool
  /-- Beim Ausscheiden besteht ein weiteres Dienstverhältnis zu einer inländischen Gebietskörperschaft (Abs 4 letzter Satz). -/
  weiteresDienstverhaeltnis : Bool
  /-- Der Anspruch einer anderen Person (Ehegatte, Elternteil im Dienst einer Gebietskörperschaft) geht nach Abs 4 vor (`gehtVor`). -/
  andererGehtVor : Bool

/-- Der Anspruch aus einer Kündigung durch die Bedienstete oder den Bediensteten: Alter oder Pension (Abs 5, 6) genügt; sonst ein Anlass
nach Abs 3, den Abs 4 ausschließen kann. -/
def kuendigungBedienstete (f : Fall) : Anspruch :=
  if f.alter.any (altersgrundErfuellt f.tag) then .abfertigung
  else match f.anlass with
    | none => .keine
    | some a =>
      if f.schonInAnspruchGenommen || f.weiteresDienstverhaeltnis || f.andererGehtVor then .keine
      else match anlassErfuellt f.tag a with
        | .ja => .abfertigung
        | .nein => .keine
        | .offen => .offen

/-- Der Anspruch nach § 202 Abs 1 bis 6 und 13.
@key 20000806/p202/abs1
@key 20000806/p202/abs2
@key 20000806/p202/abs4
@key 20000806/p202/abs13
@nicht-modelliert 20000806/p202/abs7: Die Zeiten vor einer Gleitpensions-Abfertigung zählen nicht mehr; sie sind in der Dauer abzuziehen.
@nicht-modelliert 20000806/p202/abs10: Bemessung bei Teilzeit; der Monatsbezug ist Eingabe.
@nicht-modelliert 20000806/p202/abs12: wie Abs 11 für andere Dienstverhältnisse zur Stadt. -/
def anspruch (f : Fall) : Anspruch :=
  if Datum.lt f.tag inKraft then .nichtGeregelt
  else if Datum.lt f.tag f.beginn then .offen
  else if !Datum.lt f.beginn stichtagVorsorge then .mitarbeitervorsorge
  else match f.beendigung with
    | .zeitablaufBefristet => .keine
    | .kuendigungStadt aus => if aus then .keine else .abfertigung
    | .kuendigungBedienstete => kuendigungBedienstete f
    | .entlassung v =>
      match v with
      | .ja => .keine
      | .nein => .abfertigung
      | .offen => .offen
    | .verlustDesAmts => .keine
    | .austritt g =>
      match g with
      | .ja => .abfertigung
      | .nein =>
        -- Abs 14 nennt auch den ‚vorzeitigen Austritt‘ gemäß Abs 3, Abs 3 selbst nur die Kündigung: mit erfülltem Anlass offen.
        -- Die Ausschlüsse des Abs 4 gelten in jedem Fall.
        if f.schonInAnspruchGenommen || f.weiteresDienstverhaeltnis || f.andererGehtVor then .keine
        else if f.anlass.any (fun a => decide (anlassErfuellt f.tag a ≠ .nein)) then .offen else .keine
      | .offen => .offen
    | .einvernehmlich v => if v then .abfertigung else .keine
    | .uebernahmeOderRichteramt => .keine
    | .sonstigesEnde => .abfertigung
    | .tod => .sterbekostenbeitrag

/-- Ein Muster: Dienstbeginn 2000, Kündigung durch die Bedienstete am 1. Februar 2027 ohne weiteren Anlass. -/
def musterFall : Fall :=
  { beginn := ⟨2000, 1, 1⟩, tag := ⟨2027, 2, 1⟩, beendigung := .kuendigungBedienstete, anlass := none, alter := none,
    schonInAnspruchGenommen := false, weiteresDienstverhaeltnis := false, andererGehtVor := false }

/-- Vorzeitiger Austritt ohne wichtigen Grund: mit Geburt offen, mit weiterem Dienstverhältnis nichts (Abs 4). -/
example : anspruch { musterFall with beendigung := .austritt .nein, anlass := some (.geburt ⟨2026, 9, 1⟩) } = .offen ∧
    anspruch { musterFall with beendigung := .austritt .nein, anlass := some (.geburt ⟨2026, 9, 1⟩), weiteresDienstverhaeltnis := true } = .keine := by
  decide +kernel

/-- Alle Ausgänge: ohne Anlass nichts; mit Geburt binnen sechs Monaten die Abfertigung; Beginn 2003 die Vorsorge; Ende vor
September 2012 `nichtGeregelt`; Tod den Sterbekostenbeitrag; Verschulden offen. -/
example :
    anspruch musterFall = .keine ∧ anspruch { musterFall with anlass := some (.geburt ⟨2026, 9, 1⟩) } = .abfertigung ∧
    anspruch { musterFall with anlass := some (.geburt ⟨2026, 7, 1⟩) } = .keine ∧
    anspruch { musterFall with beginn := ⟨2002, 12, 31⟩, beendigung := .tod } = .sterbekostenbeitrag ∧
    anspruch { musterFall with beginn := ⟨2003, 1, 1⟩ } = .mitarbeitervorsorge ∧
    anspruch { musterFall with tag := ⟨2012, 8, 31⟩ } = .nichtGeregelt ∧
    anspruch { musterFall with beendigung := .entlassung .offen } = .offen ∧
    anspruch { musterFall with anlass := some (.geburt ⟨2026, 9, 1⟩), weiteresDienstverhaeltnis := true } = .keine ∧
    anspruch { musterFall with anlass := some (.geburt ⟨2026, 9, 1⟩), andererGehtVor := true } = .keine ∧
    anspruch { musterFall with anlass := some (.ehe ⟨2026, 9, 1⟩ false) } = .keine ∧
    anspruch { musterFall with anlass := some (.geburt ⟨2026, 9, 1⟩), beendigung := .austritt .nein } = .offen ∧
    anspruch { musterFall with beendigung := .austritt .nein } = .keine := by
  decide +kernel

/-- Bei einer Kündigung durch die Stadt aus einem nicht ausgeschlossenen Grund, bei unverschuldeter Entlassung, beim begründeten Austritt
und bei einvernehmlicher Lösung mit Vereinbarung gebührt die Abfertigung; ein Anlass oder Alter ändert daran nichts. -/
theorem ende_ohne_eigene_kuendigung (f : Fall) (h1 : Datum.lt f.tag inKraft = false) (h2 : Datum.lt f.beginn stichtagVorsorge = true)
    (h3 : Datum.lt f.tag f.beginn = false)
    (h : f.beendigung = .kuendigungStadt false ∨ f.beendigung = .entlassung .nein ∨ f.beendigung = .austritt .ja ∨
      f.beendigung = .einvernehmlich true) : anspruch f = .abfertigung := by
  unfold anspruch
  rcases h with h | h | h | h <;> simp [h1, h2, h3, h]

example : anspruch { musterFall with beendigung := .austritt .ja } = .abfertigung :=
  ende_ohne_eigene_kuendigung _ (by decide) (by decide) (by decide) (Or.inr (Or.inr (Or.inl rfl)))

/-- Der Vorrang, wenn zwei Eltern oder Ehegatten, beide im Dienst einer inländischen Gebietskörperschaft, aus demselben Anlass Anspruch
haben (Abs 4 Satz 3 und 4): Der früher entstandene Anspruch geht vor; bei gleichzeitigem Entstehen bei der Eheschließung die ältere Person,
beim Kind die Mutter. `ja`: die erste Person geht vor. -/
def gehtVor (entstandA entstandB geburtA geburtB : Datum) (ehe : Bool) (mutterA mutterB : Bool) : Wertung :=
  if Datum.lt entstandA entstandB then .ja
  else if Datum.lt entstandB entstandA then .nein
  else if ehe then
    if Datum.lt geburtA geburtB then .ja else if Datum.lt geburtB geburtA then .nein else .offen
  else if mutterA && !mutterB then .ja else if mutterB && !mutterA then .nein else .offen

/-- Früher entstanden schlägt Alter und Mutterschaft; gleichzeitig zählt beim Kind die Mutter, zwei Väter bleiben offen. -/
example :
    gehtVor ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ ⟨1990, 1, 1⟩ ⟨1970, 1, 1⟩ true false false = .ja ∧
    gehtVor ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨1970, 1, 1⟩ ⟨1990, 1, 1⟩ true false false = .ja ∧
    gehtVor ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨1970, 1, 1⟩ ⟨1990, 1, 1⟩ false false true = .nein ∧
    gehtVor ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨1970, 1, 1⟩ ⟨1990, 1, 1⟩ false false false = .offen := by decide

/-- Höhe der Abfertigung in Cent: das Vielfache der Summe aus dem Monatsbezug des letzten Monats und der Kinderzulage; `none` unter drei
Jahren.
@key 20000806/p202/abs9 -/
def hoehe (monate monatsbezug kinderzulage : Nat) : Option Nat :=
  (tarif monate).map (fun n => n * (monatsbezug + kinderzulage))

/-- 2 500 € Monatsbezug und 100 € Kinderzulage nach 12 Jahren: viermal 2 600 € = 10 400 €; unter drei Jahren kein Betrag. -/
example : hoehe 144 250000 10000 = some 1040000 ∧ hoehe 35 250000 10000 = none := by decide

/-- Nach einer Gleitpensions-Abfertigung (`bisher` Monatsbezüge) entsteht ein weiterer Anspruch nur, soweit beide zusammen das Höchstausmaß
von zwölf nicht übersteigen. Ergebnis: die Zahl der weiteren Monatsbezüge.
@key 20000806/p202/abs8 -/
def weitereMonatsbezuege (bisher monate : Nat) : Nat :=
  min ((tarif monate).getD 0) (12 - bisher)

/-- Die Summe aus erster und zweiter Abfertigung übersteigt das Höchstausmaß nie, sofern schon die erste es nicht überstieg. -/
theorem gleitpension_deckel (bisher monate : Nat) (h : bisher ≤ 12) : bisher + weitereMonatsbezuege bisher monate ≤ 12 := by
  unfold weitereMonatsbezuege
  omega

/-- Wer schon zwölf Monatsbezüge hatte, erwirbt nichts mehr. -/
theorem gleitpension_voll (monate : Nat) : weitereMonatsbezuege 12 monate = 0 := by
  simp [weitereMonatsbezuege]

example : weitereMonatsbezuege 9 300 = 3 ∧ weitereMonatsbezuege 4 60 = 3 ∧ weitereMonatsbezuege 12 300 = 0 := by decide

/-- Der Sterbekostenbeitrag (Abs 13): unter drei Jahren das Einfache des Monatsbezugs samt Kinderzulage, sonst die Hälfte der Abfertigung;
`none`, wenn die Hälfte keinen ganzen Cent ergibt (keine Rundungsregel).
@key 20000806/p202/abs13 -/
def sterbekostenbeitrag (monate monatsbezug kinderzulage : Nat) : Option Nat :=
  match hoehe monate monatsbezug kinderzulage with
  | none => some (monatsbezug + kinderzulage)
  | some h => if h % 2 = 0 then some (h / 2) else none

/-- Ab drei Jahren ist der Sterbekostenbeitrag genau die halbe Abfertigung, wenn er ein ganzer Cent-Betrag ist. -/
theorem sterbekosten_halb (monate bezug kz s : Nat) (h : 36 ≤ monate) (hs : sterbekostenbeitrag monate bezug kz = some s) :
    hoehe monate bezug kz = some (2 * s) := by
  have ht : ∃ n, tarif monate = some n := by
    unfold tarif
    repeat' split
    all_goals first
      | exact ⟨_, rfl⟩
      | omega
  obtain ⟨n, hn⟩ := ht
  simp only [sterbekostenbeitrag, hoehe, hn, Option.map_some] at hs ⊢
  split at hs
  · simp only [Option.some.injEq] at hs ⊢
    omega
  · exact absurd hs (by simp)

example : sterbekostenbeitrag 144 250000 10000 = some 520000 ∧ sterbekostenbeitrag 35 250000 10000 = some 260000 ∧
    sterbekostenbeitrag 60 250001 10000 = none := by decide

/-- Wem der Sterbekostenbeitrag zukommt (Abs 13 Satz 4 und 5). -/
inductive Empfaenger where
  /-- Den unterhaltsberechtigten gesetzlichen Erben (er gebührt). -/
  | erben
  /-- Er kann ganz oder zum Teil gewährt werden (Begräbniskosten oder Pflege). -/
  | kannGewaehrtWerden
  /-- Nicht vorgesehen. -/
  | nichtVorgesehen
  deriving DecidableEq, Repr

/-- `istSolcherErbe`: gesetzlicher Erbe, zu dessen Unterhalt der Erblasser verpflichtet war; `andereSolcheErben`: es gibt (andere) solche
Erben; `kostenOderPflege`: die Person hat erwiesen die
Begräbniskosten aus eigenen Mitteln bestritten oder in der letzten Krankheit gepflegt.
@key 20000806/p202/abs13 -/
def empfaenger (istSolcherErbe andereSolcheErben kostenOderPflege : Bool) : Empfaenger :=
  if istSolcherErbe then .erben
  else if !andereSolcheErben && kostenOderPflege then .kannGewaehrtWerden
  else .nichtVorgesehen

example : empfaenger true false false = .erben ∧ empfaenger false false true = .kannGewaehrtWerden ∧
    empfaenger false true true = .nichtVorgesehen ∧ empfaenger false false false = .nichtVorgesehen := by decide

/-! ## Vordienstzeiten (§ 202 Abs 11) -/

/-- Eine Dienstzeit bei einer inländischen Gebietskörperschaft und das, was Abs 11 an ihr prüft. Beträge in Cent. -/
structure Vordienstzeit where
  /-- Dauer in Monaten. -/
  monate : Nat
  /-- Monate, die in einem anderen Dienstverhältnis für den Ruhegenuss angerechnet wurden, wenn daraus Anwartschaft oder Anspruch besteht
  (Z 1: ‚soweit‘); sonst 0. -/
  ruhegenussAngerechnet : Nat
  /-- Das Dienstverhältnis dauert noch an (Z 2 lit a). -/
  dauertAn : Bool
  /-- So beendet, dass ein Abfertigungsanspruch erloschen ist oder (Abs 2 angewandt) erloschen wäre (Z 2 lit b). -/
  anspruchErloschen : Bool
  /-- Einvernehmlich beendet ausschließlich, um in ein unmittelbar anschließendes Dienstverhältnis zur Stadt einzutreten (Schlussteil zu
  Z 2 lit b). -/
  nurZumEintrittBeiDerStadt : Bool
  /-- Erhaltene Abfertigung (0: keine). -/
  abfertigungErhalten : Nat
  /-- Davon rückerstattet. -/
  rueckerstattet : Nat

/-- Die zuzurechnenden Monate nach Abs 11; `none`, wenn das Teilausmaß bei teilweiser Rückerstattung nicht in ganzen Monaten aufgeht.
@key 20000806/p202/abs11 -/
def zurechnung (v : Vordienstzeit) : Option Nat :=
  let rest := v.monate - v.ruhegenussAngerechnet
  if v.dauertAn || (v.anspruchErloschen && !v.nurZumEintrittBeiDerStadt) then some 0
  else if v.abfertigungErhalten = 0 || v.abfertigungErhalten ≤ v.rueckerstattet then some rest
  else if rest * v.rueckerstattet % v.abfertigungErhalten = 0 then some (rest * v.rueckerstattet / v.abfertigungErhalten)
  else none

/-- Ohne Abfertigung zählt die ganze Zeit; nicht rückerstattet zählt nichts; halb rückerstattet die Hälfte. -/
example :
    zurechnung ⟨24, 0, false, false, false, 0, 0⟩ = some 24 ∧ zurechnung ⟨24, 0, false, false, false, 100, 0⟩ = some 0 ∧
    zurechnung ⟨24, 0, false, false, false, 100, 50⟩ = some 12 ∧ zurechnung ⟨25, 0, false, false, false, 100, 50⟩ = none ∧
    zurechnung ⟨24, 0, false, true, false, 0, 0⟩ = some 0 ∧ zurechnung ⟨24, 0, false, true, true, 0, 0⟩ = some 24 ∧
    zurechnung ⟨24, 24, false, false, false, 0, 0⟩ = some 0 ∧ zurechnung ⟨24, 10, false, false, false, 0, 0⟩ = some 14 := by decide

/-- Eine Rückerstattung verbessert die Zurechnung nie über die Dienstzeit hinaus. -/
theorem zurechnung_hoechstens (v : Vordienstzeit) (n : Nat) (h : zurechnung v = some n) : n ≤ v.monate := by
  have key : n ≤ v.monate - v.ruhegenussAngerechnet := by
    unfold zurechnung at h
    simp only at h
    split at h
    · simp only [Option.some.injEq] at h; omega
    · split at h
      · simp only [Option.some.injEq] at h; omega
      · rename_i h2
        simp only [Bool.or_eq_true, decide_eq_true_eq, not_or, Nat.not_le] at h2
        split at h
        · simp only [Option.some.injEq] at h
          have h3 := Nat.mul_le_mul_left (v.monate - v.ruhegenussAngerechnet) (Nat.le_of_lt h2.2)
          have h4 := Nat.div_le_div_right (c := v.abfertigungErhalten) h3
          rw [Nat.mul_div_cancel _ (by omega)] at h4
          omega
        · simp at h
  omega

example : zurechnung ⟨24, 0, false, false, false, 100, 50⟩ = some 12 ∧ (12 : Nat) ≤ 24 := by decide

/-! ## Beamtinnen und Beamte (§§ 200, 201) -/

/-- Wie die Beamtin oder der Beamte ausscheidet. -/
inductive Ausscheiden where
  /-- Freiwilliger Austritt (§ 19). -/
  | austritt
  /-- Entlassung durch Disziplinarerkenntnis. -/
  | disziplinarEntlassung
  /-- Kraft Gesetzes oder durch Tod. -/
  | kraftGesetzesOderTod
  /-- Sonst, etwa Entlassung wegen mangelnden Arbeitserfolgs (§ 20). -/
  | sonst
  deriving DecidableEq, Repr

/-- Anlass nach § 200 Abs 3. -/
inductive BeamtenAnlass where
  /-- Z 1: Eheschließung oder eingetragene Partnerschaft am Tag `am` (zwei Jahre). -/
  | ehe (am : Datum) (aufrecht : Bool)
  /-- Z 2: ein Kind (eigenes, angenommenes oder Pflegekind), geboren am `geburt`, das beim Ausscheiden noch lebt (sechs Jahre ab Geburt). -/
  | kind (geburt : Datum) (lebt : Bool)
  deriving DecidableEq, Repr

/-- Ein Fall nach § 200. -/
structure BeamtenFall where
  /-- Tag der Austrittserklärung bzw. des Ausscheidens. -/
  erklaert : Datum
  /-- Tag, mit dessen Ablauf das Ausscheiden wirksam wird (bei anderen Fällen als dem Austritt gleich `erklaert`). -/
  wirksam : Datum
  /-- Anspruch auf einen laufenden Ruhegenuss. -/
  ruhegenuss : Bool
  /-- Während der Probezeit gelöst (Abs 2 Z 1). -/
  probezeit : Bool
  /-- Art des Ausscheidens. -/
  art : Ausscheiden
  /-- Anlass nach Abs 3. -/
  anlass : Option BeamtenAnlass
  /-- Für denselben Anlass schon in Anspruch genommen (Abs 3 Schlussteil). -/
  schonInAnspruchGenommen : Bool
  /-- Beim Austritt besteht ein weiteres Dienstverhältnis zu einer inländischen Gebietskörperschaft. -/
  weiteresDienstverhaeltnis : Bool
  /-- Der Anspruch einer anderen Person geht nach dem Schlussteil des Abs 3 vor (`gehtVor`). -/
  andererGehtVor : Bool

/-- Erklärung und Wirksamkeit in der Frist von `monate` nach dem Ereignis: beide `ja`, keine `nein`, sonst `offen`. -/
def beide (ereignis : Datum) (monate : Nat) (f : BeamtenFall) : Wertung :=
  match binnenMonaten ereignis monate f.erklaert, binnenMonaten ereignis monate f.wirksam with
  | .ja, .ja => .ja
  | .nein, .nein => .nein
  | _, _ => .offen

/-- Ist der Anlass nach § 200 Abs 3 erfüllt?
@key 20000806/p200/abs3 -/
def beamtenAnlassErfuellt (f : BeamtenFall) : Wertung :=
  match f.anlass with
  | none => .nein
  | some a =>
    if f.schonInAnspruchGenommen || f.weiteresDienstverhaeltnis || f.andererGehtVor then .nein
    else match a with
      | .ehe am aufrecht => if aufrecht then beide am 24 f else .nein
      | .kind g lebt => if lebt then beide g 72 f else .nein

/-- Die Abfertigung dem Grunde nach (§ 200 Abs 1 bis 3): `ja`, `nein` oder `offen`; vor September 2012 `none`.
@key 20000806/p200/abs1
@key 20000806/p200/abs2 -/
def beamtenAnspruch (f : BeamtenFall) : Option Wertung :=
  if Datum.lt f.wirksam inKraft then none
  else if f.ruhegenuss then some .nein
  else if f.probezeit then some .nein
  else match f.art with
    | .disziplinarEntlassung => some .nein
    | .kraftGesetzesOderTod => some .nein
    | .sonst => some .ja
    | .austritt => some (beamtenAnlassErfuellt f)

/-- Ein Muster: freiwilliger Austritt am 10. Februar 2027 mit Wirkung Ende Februar, ohne Anlass. -/
def musterBeamtenFall : BeamtenFall :=
  { erklaert := ⟨2027, 2, 10⟩, wirksam := ⟨2027, 2, 28⟩, ruhegenuss := false, probezeit := false, art := .austritt,
    anlass := none, schonInAnspruchGenommen := false, weiteresDienstverhaeltnis := false, andererGehtVor := false }

/-- Ohne Anlass nichts; Ehe vor einem Jahr: ja; Erklärung in der Frist, Wirksamkeit danach: offen; Kind sechs Jahre nach der Geburt: nein;
totes Kind: nein; Disziplinarstrafe nichts; Entlassung wegen Arbeitserfolgs ja. -/
example :
    beamtenAnspruch musterBeamtenFall = some .nein ∧
    beamtenAnspruch { musterBeamtenFall with anlass := some (.ehe ⟨2026, 2, 1⟩ true) } = some .ja ∧
    beamtenAnspruch { musterBeamtenFall with anlass := some (.ehe ⟨2025, 2, 15⟩ true) } = some .offen ∧
    beamtenAnspruch { musterBeamtenFall with anlass := some (.ehe ⟨2026, 2, 1⟩ false) } = some .nein ∧
    beamtenAnspruch { musterBeamtenFall with anlass := some (.kind ⟨2020, 12, 1⟩ true) } = some .nein ∧
    beamtenAnspruch { musterBeamtenFall with anlass := some (.kind ⟨2024, 12, 1⟩ false) } = some .nein ∧
    beamtenAnspruch { musterBeamtenFall with art := .disziplinarEntlassung } = some .nein ∧
    beamtenAnspruch { musterBeamtenFall with art := .sonst } = some .ja ∧
    beamtenAnspruch { musterBeamtenFall with wirksam := ⟨2012, 8, 31⟩ } = none := by decide +kernel

/-- Der Anker ist verschieden: Für ein am 1. Juni 2022 geborenes, am 5. Jänner 2023 angenommenes Kind und eine Erklärung am 10. Februar 2027
ist die Beamtin noch in der Frist (sechs Jahre ab der Geburt), der Vertragsbedienstete nicht mehr (sechs Monate ab der Annahme). -/
theorem kind_anker_verschieden :
    beamtenAnlassErfuellt { musterBeamtenFall with anlass := some (.kind ⟨2022, 6, 1⟩ true) } = .ja ∧
    anlassErfuellt ⟨2027, 2, 10⟩ (.annahme ⟨2023, 1, 5⟩ ⟨2022, 6, 1⟩) = .nein := by decide +kernel

/-- Höhe der Abfertigung nach § 201 Abs 1 als Vielfaches des Monatsbezugs: provisorisch bis drei Jahre das Einfache, darüber das Doppelte;
definitiv bis fünf Jahre das Neunfache, darüber das 18-Fache. Dienstzeit in vollendeten Monaten; `mehrTage`: darüber hinaus noch
mindestens ein Tag.
@key 20000806/p201/abs1 -/
def vielfachesBeamte (definitiv : Bool) (monate : Nat) (mehrTage : Bool) : Nat :=
  let bis (grenze : Nat) : Bool := decide (monate < grenze) || (decide (monate = grenze) && !mehrTage)
  if definitiv then (if bis 60 then 9 else 18) else (if bis 36 then 1 else 2)

/-- Höhe der Abfertigung in Cent: beim Austritt nach § 200 Abs 3 der Tarif des § 201 Abs 2, sonst § 201 Abs 1; `none` beim Wiederaustritt
aus einem Ruhestand (Abs 3) und unter drei Jahren im Tarif.
@key 20000806/p201/abs1
@key 20000806/p201/abs2
@nicht-modelliert 20000806/p201/abs3: Wie die Ruhegenüsse aus dem Ruhestand einzurechnen sind, sagt der Text nicht; dann `none`. -/
def beamtenHoehe (austrittNachAbs3 warImRuhestand definitiv : Bool) (monate : Nat) (mehrTage : Bool) (monatsbezug : Nat) : Option Nat :=
  if austrittNachAbs3 then
    if warImRuhestand then none else (tarif monate).map (· * monatsbezug)
  else some (vielfachesBeamte definitiv monate mehrTage * monatsbezug)

/-- 3 000 € Monatsbezug: provisorisch nach drei Jahren 3 000 €, nach drei Jahren und einem Monat 6 000 €; definitiv nach fünf Jahren
27 000 €, danach 54 000 €. -/
example :
    beamtenHoehe false false false 36 false 300000 = some 300000 ∧ beamtenHoehe false false false 36 true 300000 = some 600000 ∧
    beamtenHoehe false false true 60 false 300000 = some 2700000 ∧ beamtenHoehe false false true 60 true 300000 = some 5400000 ∧
    beamtenHoehe true false true 61 false 300000 = some 900000 ∧ beamtenHoehe true false true 35 true 300000 = none ∧
    beamtenHoehe true true true 61 false 300000 = none := by decide

/-- Ein Austritt nach § 200 Abs 3 bringt nie mehr als die Abfertigung eines definitiven Beamten nach Abs 1 für dieselbe Dienstzeit. -/
theorem abs3_nie_mehr_als_abs1 (monate bezug h : Nat) (t : Bool) (hh : beamtenHoehe true false true monate t bezug = some h) :
    h ≤ vielfachesBeamte true monate t * bezug := by
  simp only [beamtenHoehe, Bool.false_eq_true, ite_true, ite_false, Option.map_eq_some_iff] at hh
  obtain ⟨n, hn, rfl⟩ := hh
  have h12 : n ≤ 12 := by
    unfold tarif at hn
    repeat' split at hn
    all_goals first
      | (simp only [Option.some.injEq] at hn; omega)
      | simp at hn
  have h60 : 60 < monate → vielfachesBeamte true monate t = 18 := by
    intro hm
    have h1 : ¬ monate < 60 := by omega
    have h2 : monate ≠ 60 := by omega
    simp [vielfachesBeamte, h1, h2]
  have : n ≤ vielfachesBeamte true monate t := by
    by_cases hm : 60 < monate
    · rw [h60 hm]; omega
    · have h9 : 9 ≤ vielfachesBeamte true monate t := by
        simp only [vielfachesBeamte, ite_true]; split <;> omega
      have : n ≤ 3 := by
        unfold tarif at hn
        repeat' split at hn
        all_goals first
          | (simp only [Option.some.injEq] at hn; omega)
          | simp at hn
      omega
  exact Nat.mul_le_mul_right _ this

example : beamtenHoehe true false true 300 false 300000 = some 3600000 ∧ 3600000 ≤ vielfachesBeamte true 300 false * 300000 := by decide

/-! ## Rückerstattung (§ 201 Abs 4 und 5, § 202 Abs 14) -/

/-- Wird wer nach § 200 Abs 3 (Beamte) bzw. § 202 Abs 3 durch Kündigung oder Austritt mit Abfertigung ging, binnen sechs Monaten nach Ende
des Dienstverhältnisses in ein öffentlich-rechtliches Dienstverhältnis zu einer inländischen Gebietskörperschaft aufgenommen, ist die
Abfertigung zurückzuzahlen. Der Aufnahmetag wird nicht verschoben (bloßer Zeitablauf).
@key 20000806/p201/abs4
@key 20000806/p202/abs14 -/
def rueckerstattung (anlassAbs3 oeffentlichRechtlich : Bool) (ende aufnahme : Datum) : Bool :=
  anlassAbs3 && oeffentlichRechtlich && Datum.le ende aufnahme && Datum.le aufnahme (ende.plusMonate 6)

example :
    rueckerstattung true true ⟨2027, 3, 31⟩ ⟨2027, 9, 30⟩ = true ∧ rueckerstattung true true ⟨2027, 3, 31⟩ ⟨2027, 10, 1⟩ = false ∧
    rueckerstattung false true ⟨2027, 3, 31⟩ ⟨2027, 4, 1⟩ = false ∧ rueckerstattung true false ⟨2027, 3, 31⟩ ⟨2027, 4, 1⟩ = false := by
  decide

/-- Der Rückzahlungsanspruch gegen Beamtinnen und Beamte verjährt drei Jahre ab der Aufnahme (§ 201 Abs 5); `ja`: am Tag `d` noch nicht
verjährt. `unterbrochen`: eine Hemmung oder Unterbrechung (§ 175 Abs 2, § 176 Abs 4 sinngemäß); ist sie nicht ausgeschlossen, kann nach
Fristablauf nur `offen` gesagt werden.
@key 20000806/p201/abs5 -/
def rueckforderungOffen (aufnahme d : Datum) (unterbrochen : Wertung := .offen) : Wertung :=
  if aufnahme.jahr < 2000 then .offen
  else match (Regel.ende Regel.zivilrecht (argKalender .offen) (Datum.toTag (aufnahme.plusJahre 3))).rechtzeitig (Datum.toTag d) with
    | .ja => .ja
    | .nein => if unterbrochen = .nein then .nein else .offen
    | .offen => .offen

/-- Aufnahme am 1. März 2025: der 1. März 2028 gilt noch (Mittwoch), der 2. März nicht mehr. -/
example : rueckforderungOffen ⟨2025, 3, 1⟩ ⟨2028, 3, 1⟩ = .ja ∧ rueckforderungOffen ⟨2025, 3, 1⟩ ⟨2028, 3, 2⟩ .nein = .nein ∧
    rueckforderungOffen ⟨2025, 3, 1⟩ ⟨2028, 3, 2⟩ = .offen := by
  decide +kernel

/-! ## Verjährung der Ansprüche auf Leistungen (§ 176) -/

/-- Ist ein Anspruch einer oder eines Vertragsbediensteten auf eine Leistung am `stichtag` verjährt (§ 176 Abs 1, 4 und 5)?
    `anker`: Tag, an dem die anspruchsbegründende Leistung erbracht oder der Aufwand entstanden ist. `geltendAm`: Tag der
    schriftlichen Geltendmachung gegenüber der Stadt. `ablehnungAm`: Tag, an dem die endgültige abschlägige Entscheidung zugegangen ist.
    `klageAm`: Tag der Klage. `gehemmt`: Hemmung nach §§ 1494, 1496 ABGB (`nein` schließt sie aus). `ja`: verjährt.
    @key 20000806/p176/abs1
    @key 20000806/p176/abs4/z2
    @key 20000806/p176/abs5
    @nicht-modelliert 20000806/p176/abs4/z1: Beamtinnen und Beamte: Geltendmachung im Verwaltungsverfahren gleich der Klage; anderer Weg.
    @nicht-modelliert 20000806/p176/abs2: Rückforderung zu Unrecht erbrachter Leistungen durch die Stadt verjährt eigens nach drei Jahren; nicht berechnet.
    @nicht-modelliert 20000806/p176/abs3: was trotz Verjährung bezahlt wurde, bleibt bei Ihnen; keine Rechnung.
    @nicht-modelliert 20000806/p176/abs4/satz1: Hemmung und Unterbrechung nach ABGB sind als Eingabe anzugeben; sie können die Verjährung verhindern. -/
def sbgMbg_verjaehrt (anker : Datum) (geltendAm ablehnungAm klageAm : Option Datum) (gehemmt : Wertung) (stichtag : Datum) : Wertung :=
  if anker.jahr < 2000 || Datum.lt stichtag anker then .offen
  else
    let ende := Datum.plusJahre anker 3
    let spaet := (Regel.ende Regel.zivilrecht (argKalender .offen) (Datum.toTag ende)).spaet
    let dreiJahre := (Ende.aus (Datum.toTag ende) spaet).rechtzeitig (Datum.toTag stichtag)
    let ohneUnterbrechung : Wertung := match dreiJahre with
      | .ja => .nein
      | .nein => if gehemmt = .nein then .ja else .offen
      | .offen => .offen
    let mitGeltendmachung : Wertung := match geltendAm with
      | none => ohneUnterbrechung
      | some g =>
        if Datum.lt g anker || Datum.lt stichtag g then .offen
        else match (Ende.aus (Datum.toTag ende) spaet).rechtzeitig (Datum.toTag g) with
          | .nein => ohneUnterbrechung
          | .offen => .offen
          | .ja =>
            -- Klagefrist: drei Monate nach der Ablehnung, wenn sie binnen zwölf Monaten kommt, sonst fünfzehn Monate nach der Geltendmachung.
            let rechnerisch := match ablehnungAm with
              | some a => if Datum.le a (g.plusMonate 12) then a.plusMonate 3 else g.plusMonate 15
              | none => g.plusMonate 15
            let klageEnde := Regel.ende Regel.zivilrecht (argKalender .offen) (Datum.toTag rechnerisch)
            match klageAm with
            | some k => match klageEnde.rechtzeitig (Datum.toTag k) with
              | .ja => .nein
              | .nein => ohneUnterbrechung
              | .offen => .offen
            | none => match klageEnde.rechtzeitig (Datum.toTag stichtag) with
              | .ja => .nein
              | .nein => ohneUnterbrechung
              | .offen => .offen
    -- Eine Klage in den drei Jahren unterbricht für sich (Abs 4 mit § 1497 ABGB), auch ohne oder nach einer Geltendmachung.
    match klageAm with
    | none => mitGeltendmachung
    | some k =>
      if Datum.lt k anker || Datum.lt stichtag k then .offen
      else match (Ende.aus (Datum.toTag ende) spaet).rechtzeitig (Datum.toTag k) with
        | .ja => .nein
        | .nein => mitGeltendmachung
        | .offen => if mitGeltendmachung = .nein then .nein else .offen

/-- Leistung am 1. März 2027: ohne Geltendmachung nach dem 1. März 2030 verjährt. Geltend gemacht am 1. Juni
    2029 und Ablehnung am 11. Dezember 2029: Klage bis 11. März 2030 wahrt den Anspruch, am 12. März ist er verjährt. Eine Klage in den drei Jahren
    wahrt ihn immer, auch wenn die drei Monate nach der Ablehnung vorbei sind. -/
theorem sbgMbg_verjaehrung_klagefrist :
    sbgMbg_verjaehrt ⟨2027, 3, 1⟩ none none none .nein ⟨2030, 3, 1⟩ = .nein ∧
    sbgMbg_verjaehrt ⟨2027, 3, 1⟩ none none none .nein ⟨2030, 3, 5⟩ = .ja ∧
    sbgMbg_verjaehrt ⟨2027, 3, 1⟩ (some ⟨2029, 6, 1⟩) (some ⟨2029, 12, 11⟩) (some ⟨2030, 3, 11⟩) .nein ⟨2031, 1, 1⟩ = .nein ∧
    sbgMbg_verjaehrt ⟨2027, 3, 1⟩ (some ⟨2029, 6, 1⟩) (some ⟨2029, 12, 11⟩) (some ⟨2030, 3, 12⟩) .nein ⟨2031, 1, 1⟩ = .ja ∧
    sbgMbg_verjaehrt ⟨2027, 3, 1⟩ (some ⟨2028, 1, 10⟩) (some ⟨2028, 6, 1⟩) (some ⟨2028, 9, 5⟩) .nein ⟨2031, 1, 1⟩ = .nein ∧
    sbgMbg_verjaehrt ⟨2027, 3, 1⟩ none none (some ⟨2030, 3, 1⟩) .nein ⟨2031, 1, 1⟩ = .nein ∧
    sbgMbg_verjaehrt ⟨2027, 3, 1⟩ none none (some ⟨2030, 3, 5⟩) .nein ⟨2031, 1, 1⟩ = .ja ∧
    sbgMbg_verjaehrt ⟨2027, 3, 1⟩ (some ⟨2028, 1, 10⟩) none none .nein ⟨2031, 1, 1⟩ = .ja ∧
    sbgMbg_verjaehrt ⟨2027, 3, 1⟩ (some ⟨2028, 1, 10⟩) none none .nein ⟨2029, 4, 10⟩ = .nein ∧
    sbgMbg_verjaehrt ⟨2027, 3, 1⟩ (some ⟨2030, 4, 10⟩) none none .nein ⟨2031, 1, 1⟩ = .ja := by decide +kernel

/-! ## Grenzfälle -/

example : anspruch { musterFall with beendigung := .zeitablaufBefristet } = .keine ∧
    anspruch { musterFall with beendigung := .kuendigungStadt true } = .keine ∧
    anspruch { musterFall with beendigung := .entlassung .ja } = .keine ∧
    anspruch { musterFall with beendigung := .verlustDesAmts } = .keine ∧
    anspruch { musterFall with beendigung := .einvernehmlich false } = .keine ∧
    anspruch { musterFall with beendigung := .uebernahmeOderRichteramt } = .keine ∧
    anspruch { musterFall with beendigung := .sonstigesEnde } = .abfertigung ∧
    anspruch { musterFall with beendigung := .austritt .nein, anlass := some (.ehe ⟨2026, 9, 1⟩ false) } = .keine := by
  decide +kernel

-- Ränder der Verjährung: Geltungsbeginn, freie Fristenden, Geltendmachung und Klagefrist
example : sbgMbg_verjaehrt ⟨2000, 1, 3⟩ none none none .nein ⟨2000, 6, 1⟩ = .nein ∧
    sbgMbg_verjaehrt ⟨1999, 1, 4⟩ none none none .nein ⟨1999, 6, 1⟩ = .offen ∧
    sbgMbg_verjaehrt ⟨2027, 3, 1⟩ none none none .nein ⟨2027, 2, 1⟩ = .offen ∧
    sbgMbg_verjaehrt ⟨2027, 3, 1⟩ none none none .nein ⟨2027, 3, 1⟩ = .nein ∧
    sbgMbg_verjaehrt ⟨2027, 3, 2⟩ none none none .nein ⟨2030, 3, 4⟩ = .offen ∧
    sbgMbg_verjaehrt ⟨2027, 3, 1⟩ none none none .offen ⟨2030, 3, 5⟩ = .offen ∧
    sbgMbg_verjaehrt ⟨2027, 3, 1⟩ (some ⟨2027, 2, 1⟩) none none .nein ⟨2029, 1, 1⟩ = .offen ∧
    sbgMbg_verjaehrt ⟨2027, 3, 1⟩ (some ⟨2029, 2, 1⟩) none none .nein ⟨2029, 1, 1⟩ = .offen ∧
    sbgMbg_verjaehrt ⟨2027, 3, 1⟩ (some ⟨2027, 3, 1⟩) none none .nein ⟨2027, 3, 1⟩ = .nein ∧
    sbgMbg_verjaehrt ⟨2027, 3, 2⟩ (some ⟨2030, 3, 4⟩) none none .nein ⟨2031, 1, 1⟩ = .offen := by decide +kernel

example : sbgMbg_verjaehrt ⟨2026, 3, 2⟩ (some ⟨2028, 1, 10⟩) (some ⟨2029, 1, 11⟩) (some ⟨2029, 4, 11⟩) .nein ⟨2031, 1, 1⟩ = .ja ∧
    sbgMbg_verjaehrt ⟨2026, 3, 2⟩ (some ⟨2028, 1, 10⟩) (some ⟨2029, 1, 5⟩) (some ⟨2029, 4, 10⟩) .nein ⟨2031, 1, 1⟩ = .ja ∧
    sbgMbg_verjaehrt ⟨2026, 3, 2⟩ (some ⟨2028, 1, 10⟩) (some ⟨2029, 2, 1⟩) (some ⟨2029, 4, 10⟩) .nein ⟨2031, 1, 1⟩ = .nein ∧
    sbgMbg_verjaehrt ⟨2026, 3, 2⟩ (some ⟨2028, 1, 10⟩) (some ⟨2029, 2, 1⟩) (some ⟨2029, 4, 11⟩) .nein ⟨2031, 1, 1⟩ = .ja ∧
    sbgMbg_verjaehrt ⟨2026, 3, 2⟩ (some ⟨2028, 1, 10⟩) none (some ⟨2029, 4, 10⟩) .nein ⟨2031, 1, 1⟩ = .nein ∧
    sbgMbg_verjaehrt ⟨2026, 3, 2⟩ (some ⟨2028, 1, 10⟩) none (some ⟨2029, 4, 11⟩) .nein ⟨2031, 1, 1⟩ = .ja ∧
    sbgMbg_verjaehrt ⟨2026, 3, 2⟩ (some ⟨2027, 12, 30⟩) none (some ⟨2029, 4, 3⟩) .nein ⟨2031, 1, 1⟩ = .offen ∧
    sbgMbg_verjaehrt ⟨2026, 3, 2⟩ (some ⟨2027, 12, 30⟩) none none .nein ⟨2029, 4, 3⟩ = .offen := by decide +kernel

-- Ränder der Klage: vor der Leistung, nach dem Stichtag, am freien Ende der drei Jahre
example : sbgMbg_verjaehrt ⟨2027, 3, 1⟩ none none (some ⟨2027, 2, 1⟩) .nein ⟨2031, 1, 1⟩ = .offen ∧
    sbgMbg_verjaehrt ⟨2027, 3, 1⟩ none none (some ⟨2027, 3, 1⟩) .nein ⟨2031, 1, 1⟩ = .nein ∧
    sbgMbg_verjaehrt ⟨2027, 3, 1⟩ none none (some ⟨2029, 3, 1⟩) .nein ⟨2029, 2, 1⟩ = .offen ∧
    sbgMbg_verjaehrt ⟨2027, 3, 1⟩ none none (some ⟨2029, 3, 1⟩) .nein ⟨2029, 3, 1⟩ = .nein ∧
    sbgMbg_verjaehrt ⟨2027, 3, 2⟩ none none (some ⟨2030, 3, 4⟩) .nein ⟨2031, 1, 1⟩ = .offen ∧
    sbgMbg_verjaehrt ⟨2027, 3, 2⟩ (some ⟨2029, 6, 1⟩) none (some ⟨2030, 3, 4⟩) .nein ⟨2031, 1, 1⟩ = .nein := by decide +kernel

end AustrianLawLean.SbgMBG.Abfertigung
