import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.VStG.Verjaehrung

/-!
# Saatgutgesetz 1997: Verwaltungsstrafen, Verfolgungsverjährung und Verfall (§§ 71, 72)

RIS, Saatgutgesetz 1997 (Gesetzesnummer `10011033`), geltende Fassung am 30. Dezember 2026.

## Geltungsbeginn

Das Gesetz tritt am 1. Juli 1997 in Kraft (§ 80 Abs 1). § 80 Abs 3 setzt § 71 Abs 1 Z 1 und Z 2 in der Fassung BGBl. I
Nr. 108/2001 mit 1. Jänner 2002 in Kraft.

Fassung: § 71 (`NOR40054026`), § 72 (`NOR12140892`), Saatgutgesetz 1997 (Gesetzesnummer `10011033`).

§ 71 gilt in dieser Fassung seit 16. Juli 2004; die Fassungen 2000 und 2002 sind gelesen, aber nicht modelliert: Z 1 lit l
und Z 2 lit f lauteten dort anders als heute. Die Stammfassung des § 71 wurde nicht gelesen. Für eine Tat vor dem 16. Juli
2004 gibt das Modell `none` aus. § 72 gilt seit 1. Juli 1997 unverändert.

## Verfolgungsverjährung (§ 71 Abs 3)

„Die Frist für die Verfolgungsverjährung beträgt zwei Jahre.“ Sie tritt an die Stelle der Jahresfrist des § 31 Abs 1 VStG;
Beginn und Ende rechnet das Modell wie dort (`VStG/Verjaehrung.lean`): ab Abschluss der strafbaren Tätigkeit oder dem
späteren Erfolg, mit Verschiebung nach § 33 Abs 2 AVG, wenn ein Kalender mitgegeben wird, und ohne die Zeit vom 22. März bis
30. April 2020 (§ 2 Abs 1 Z 3 COVID-19-VwBG). **Lesart:** § 71 Abs 3 sagt nichts zur Verschiebung des Fristendes; sie folgt
der Rechtsprechung zu § 31 VStG. Die Dreijahresfrist des § 31 Abs 2 VStG bleibt unberührt und ist nicht Teil dieses Moduls.

Die Beträge stehen im Gesetz selbst (14 530 €, 21 800 €, 3 630 €, 7 270 €). Die Anmerkungen des RIS zu § 71 nennen
keine Wertanpassung.

## Nicht modelliert

* Die Strafbarkeit des Versuchs (§ 71 Abs 2): ändert keinen Betrag; wann ein Versuch vorliegt, ist Tatfrage.
* Das Zusammentreffen mehrerer Tatbestände (Konsumtion, siehe ‚Rechtsprechung‘): Der Höchstbetrag gilt je Tat.
* Verwertung der verfallenen Gegenstände und Ausfolgung des Erlöses (§ 72 Abs 2): Vollzugsschritte der Behörde.
* Die Tatbestände sind nur als Gruppen eingegeben; ob eine Tat einen Tatbestand erfüllt, wird nicht geprüft.

## Befunde

* § 5 Abs 5 und Abs 6 liegen in verschiedenen Gruppen: Die Gruppe folgt dem Absatz (Beispiel `fuenf_abs5_und_abs6`).

## Rechtsprechung

Norm- und Wortsuche im RIS am 30. Dezember 2026: VwGH 16. 9. 1999, 99/07/0086 (ECLI:AT:VWGH:1999:1999070086.X00), hebt einen Bescheid auf, soweit er nach
§ 71 Abs 1 Z 2 lit c in Verbindung mit § 15 Abs 1 (Stammfassung) bestraft hat: Wer Senf, der von vornherein kein Saatgut
im Sinn des Gesetzes sein kann, als Saatgut in Verkehr bringt (Z 1 lit a), verletzt damit zwingend auch die
Kennzeichnungspflicht und ist dafür nicht zusätzlich zu bestrafen (Konsumtion). VwGH 15. 7. 1999, 99/07/0083 (ECLI:AT:VWGH:1999:1999070083.X00), nennt § 71
bei der Einordnung des Verfalls. Zu den Beträgen der geltenden Fassung wurde keine Entscheidung gefunden.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 71, 72 Saatgutgesetz 1997 (Geldstrafen je Gruppe, Wiederholungsfall, zwei Jahre Verfolgungsverjährung, Verfall) | `hoechststrafe_beispiele`, `fuenf_abs5_und_abs6`, `wiederholung_nie_niedriger`, `verfolgungsfrist_zwei_jahre`, `verfall_ausnahmen`

namespace AustrianLawLean.SaatG.Strafen

open AustrianLawLean.Grundlagen

/-- Beginn der Fassung von § 71 (16. Juli 2004). -/
def fassungBeginn : Datum := ⟨2004, 7, 16⟩

/-- Die beiden Gruppen des § 71 Abs 1: Z 1 mit bis zu 14 530 €, Z 2 mit bis zu 3 630 €. -/
inductive Gruppe where
  /-- § 71 Abs 1 Z 1: „Geldstrafe bis zu 14 530 €, im Wiederholungsfall bis zu 21 800 €“. -/
  | z1
  /-- § 71 Abs 1 Z 2: „Geldstrafe bis zu 3 630 €, im Wiederholungsfall bis zu 7 270 €“. -/
  | z2
  deriving DecidableEq, Repr

/-- Höchstbetrag der Geldstrafe in Euro je Gruppe; `wiederholt` ist die Tatsache, dass der Täter schon einmal
    bestraft wurde (Lesart des „Wiederholungsfalls“; Eingabe ohne Vorgabewert). -/
def Gruppe.hoechstbetrag : Gruppe → Bool → Nat
  | .z1, false => 14530
  | .z1, true => 21800
  | .z2, false => 3630
  | .z2, true => 7270

/-- Die Tatbestände des § 71 Abs 1, in der Reihenfolge der Buchstaben. Z 1 lit a bis l, Z 2 lit a bis l. -/
inductive Tatbestand where
  /-- Z 1 lit a: § 7 Z 1 bis 4 und Z 8, Saatgut in Verkehr bringen. -/
  | z1a
  /-- Z 1 lit b: § 32 Abs 1 und 2, Vermehrungssaatgut, Zertifiziertes Saatgut oder Standardsaatgut einführen. -/
  | z1b
  /-- Z 1 lit c: § 33 Abs 1, Handelssaatgut einführen. -/
  | z1c
  /-- Z 1 lit d: § 33 Abs 2, Behelfssaatgut einführen. -/
  | z1d
  /-- Z 1 lit e: § 33 Abs 3, Versuchssaatgut einführen. -/
  | z1e
  /-- Z 1 lit f: § 33 Abs 4, Saatgutmischungen einführen. -/
  | z1f
  /-- Z 1 lit g: § 34, Pflanzgut von Kartoffeln einführen. -/
  | z1g
  /-- Z 1 lit h: § 36 Abs 1, Saatgut einführen. -/
  | z1h
  /-- Z 1 lit i: § 43 Abs 2, vorläufig beschlagnahmtes Saatgut nicht im Betrieb belassen. -/
  | z1i
  /-- Z 1 lit j: § 43 Abs 4, über vorläufig beschlagnahmtes Saatgut verfügen. -/
  | z1j
  /-- Z 1 lit k: § 70 Abs 3, Erntegut in Verkehr bringen. -/
  | z1k
  /-- Z 1 lit l: § 5 Abs 6, genetisch verändertes Saatgut in Verkehr bringen. -/
  | z1l
  /-- Z 2 lit a: § 7 Z 5 und 6, Saatgut in Verkehr bringen. -/
  | z2a
  /-- Z 2 lit b: § 9, Melde- und Aufzeichnungspflichten nicht erfüllen. -/
  | z2b
  /-- Z 2 lit c: § 15 Abs 1, Saatgut kennzeichnen. -/
  | z2c
  /-- Z 2 lit d: § 15 Abs 2, Saatgut verpacken. -/
  | z2d
  /-- Z 2 lit e: § 15 Abs 3, Saatgut verschließen. -/
  | z2e
  /-- Z 2 lit f: § 14, Saatgut, das nicht den in den Methoden festgesetzten Anforderungen an die Beschaffenheit entspricht, in Verkehr bringen. -/
  | z2f
  /-- Z 2 lit g: § 31, Pflichten nicht erfüllen. -/
  | z2g
  /-- Z 2 lit h: § 44 Abs 1 und 2, Pflichten bei der Überwachung oder Saatgutverkehrskontrolle nicht erfüllen. -/
  | z2h
  /-- Z 2 lit i: § 70 Abs 1, für Saatgut und Sorten werben. -/
  | z2i
  /-- Z 2 lit j: § 70 Abs 2, über Saatgut irreführen. -/
  | z2j
  /-- Z 2 lit k: § 5 Abs 5, Saatgut in Verkehr bringen. -/
  | z2k
  /-- Z 2 lit l: § 40 Abs 4, Pflichten nicht erfüllen. -/
  | z2l
  deriving DecidableEq, Repr

/-- Die Gruppe eines Tatbestands. Die Unterscheidung innerhalb von § 5 geht durch die Absätze: Abs 5 in Z 2, Abs 6 in
    Z 1. -/
def gruppe : Tatbestand → Gruppe
  | .z1a | .z1b | .z1c | .z1d | .z1e | .z1f | .z1g | .z1h | .z1i | .z1j | .z1k | .z1l => .z1
  | .z2a | .z2b | .z2c | .z2d | .z2e | .z2f | .z2g | .z2h | .z2i | .z2j | .z2k | .z2l => .z2

/-- Höchstbetrag der Geldstrafe für eine Tat nach § 71 Abs 1, begangen am `stichtag` (Tag der Tat). Vor dem 16. Juli 2004 gibt es
    keinen geprüften Wortlaut: `none`.

    @key 10011033/p71/abs1/z1
    @key 10011033/p71/abs1/z2
    @nicht-modelliert 10011033/p71/abs2: Strafbarkeit des Versuchs; ändert keinen Betrag.
    @nicht-modelliert 10011033/p71/abs4: Übermittlung an die anzeigende Behörde; behördeninterne Pflicht. -/
def hoechststrafe (stichtag : Datum) (t : Tatbestand) (wiederholt : Bool) : Option Nat :=
  if Datum.lt stichtag fassungBeginn then none else some ((gruppe t).hoechstbetrag wiederholt)

/-- Der Vorrang nach § 71 Abs 1 Eingangssatz („Sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der
    Gerichte fallenden strafbaren Handlung bildet oder nach anderen Bestimmungen mit strengerer Strafe bedroht ist“).
    Eingaben: `gerichtlich` (die Tat bildet den Tatbestand einer gerichtlich strafbaren Handlung) und `andereStrengere`
    (eine andere Bestimmung droht strengere Strafe). `ja`: § 71 wird nicht verdrängt; der Tatbestand ist damit nicht
    festgestellt. `nein`: verdrängt, weil eine der beiden Fragen mit `ja` beantwortet ist. `offen`: keine ist `ja`, eine
    bleibt offen.

    @key 10011033/p71/abs1/satz1 -/
def subsidiaritaet (gerichtlich andereStrengere : Wertung.Wertung) : Wertung.Wertung :=
  Wertung.Wertung.nicht (Wertung.Wertung.oder gerichtlich andereStrengere)

/-- § 71 Abs 3 mit § 31 Abs 1 VStG: letzter Tag der Verfolgungsfrist von zwei Jahren. `some k`: mit Verschiebung nach § 33
    Abs 2 AVG (Lesart, siehe Kopf); `none`: ohne.

    @key 10011033/p71/abs3 -/
def verfolgungsfristEnde (kalender : Option AVG.Fristen.Kalender) (t : VStG.Verjaehrung.Tat) : AVG.Fristen.Tag :=
  let roh := (AVG.Fristen.plusJahre t.beginn 2).toTag
  let e := roh + VStG.Verjaehrung.covidTage t.beginn roh
  match kalender with
  | none => e
  | some k => AVG.Fristen.verschiebe k AVG.Fristen.maxVerschiebung e

/-- Wurde binnen zwei Jahren eine Verfolgungshandlung gesetzt? `handlungen` sind die Tage der Verfolgungshandlungen gegen
    den Beschuldigten. `none`, wenn die Tätigkeit vor dem 16. Juli 2004 abgeschlossen war (frühere Fassung nicht geprüft). -/
def verfolgungszeitig (kalender : Option AVG.Fristen.Kalender) (t : VStG.Verjaehrung.Tat)
    (handlungen : List AVG.Fristen.Tag) : Option Bool :=
  if Datum.lt t.beginn fassungBeginn then none
  else some (handlungen.any fun h => decide (t.beginn.toTag ≤ h) && decide (h ≤ verfolgungsfristEnde kalender t))

/-- § 72 Abs 1: Das beschlagnahmte Saatgut samt Behältnissen und Werbematerial ist für verfallen zu erklären, außer der
    Verfügungsberechtigte gewährleistet Gesetzeskonformität nach der Freigabe (`gewaehrleistet`, Z 1) oder Wert und Folgen
    stehen außer Verhältnis zur Tat oder zum Vorwurf (`unverhaeltnismaessig`, Z 2). `ja`: zu erklären; `nein`: eine
    Ausnahme greift; `offen`: nicht feststellbar. Für nicht beschlagnahmtes Saatgut regelt der Absatz nichts: `offen`.

    @key 10011033/p72/abs1
    @nicht-modelliert 10011033/p72/abs2: Verwertung, Vernichtung, Erlös; Vollzugsschritte der Behörde. -/
def verfall (beschlagnahmt : Bool) (gewaehrleistet unverhaeltnismaessig : Wertung.Wertung) : Wertung.Wertung :=
  if !beschlagnahmt then .offen
  else Wertung.Wertung.nicht (Wertung.Wertung.oder gewaehrleistet unverhaeltnismaessig)

/-- § 72 Abs 1: Mit beschlagnahmtem Saatgut ohne Ausnahme ist zu verfallen; jede der beiden Ausnahmen schließt es aus; ist
    eine offen und keine erfüllt, bleibt es offen. -/
theorem verfall_ausnahmen :
    verfall true .nein .nein = .ja ∧ verfall true .ja .nein = .nein ∧ verfall true .nein .ja = .nein ∧
    verfall true .offen .nein = .offen ∧ verfall false .nein .nein = .offen := by
  decide

/-- § 71 Abs 3: Für eine am 10. März 2026 abgeschlossene Tat endet die Frist am 10. März 2028; eine Verfolgungshandlung
    an diesem Tag ist rechtzeitig, am 11. nicht. Für eine Tat am 14. März 2025 ist das Ende Sonntag, 14. März 2027, und
    läuft mit Kalender (Lesart) bis Montag, 15. März 2027. Vor dem 16. Juli 2004 `none`; eine Tat vom 10. Jänner 2019 hat
    durch die 40 Tage im Frühjahr 2020 ihr Ende am 19. Februar 2021. -/
theorem verfolgungsfrist_zwei_jahre :
    verfolgungszeitig none { abgeschlossen := ⟨2026, 3, 10⟩ } [AVG.Fristen.tagNr 2028 3 10] = some true ∧
    verfolgungszeitig none { abgeschlossen := ⟨2026, 3, 10⟩ } [AVG.Fristen.tagNr 2028 3 11] = some false ∧
    verfolgungszeitig none { abgeschlossen := ⟨2026, 3, 10⟩ } [AVG.Fristen.tagNr 2026 3 10] = some true ∧
    verfolgungszeitig none { abgeschlossen := ⟨2026, 3, 10⟩ } [AVG.Fristen.tagNr 2027 3 9] = some true ∧
    verfolgungszeitig (some AVG.Fristen.kalender2026) { abgeschlossen := ⟨2025, 3, 14⟩ } [AVG.Fristen.tagNr 2027 3 15] = some true ∧
    verfolgungszeitig none { abgeschlossen := ⟨2025, 3, 14⟩ } [AVG.Fristen.tagNr 2027 3 15] = some false ∧
    verfolgungszeitig none { abgeschlossen := ⟨2004, 7, 15⟩ } [] = none ∧
    verfolgungszeitig none { abgeschlossen := ⟨2004, 7, 16⟩ } [] = some false ∧
    verfolgungsfristEnde none { abgeschlossen := ⟨2019, 1, 10⟩ } = AVG.Fristen.tagNr 2021 2 19 := by
  decide +kernel

/-- Beispiel zur Definition: § 5 Abs 5 und Abs 6 liegen in verschiedenen Gruppen: Abs 6 (genetisch verändertes Saatgut) mit 14 530 €, Abs 5 mit
    3 630 €. -/
theorem fuenf_abs5_und_abs6 :
    gruppe .z1l = .z1 ∧ gruppe .z2k = .z2 ∧
    hoechststrafe ⟨2026, 5, 1⟩ .z1l false = some 14530 ∧
    hoechststrafe ⟨2026, 5, 1⟩ .z2k false = some 3630 := by
  decide

/-- Beispiele zur Definition: Ein Verstoß nach § 71 Abs 1 Z 1 im Mai 2026 kostet höchstens 14 530 €, beim zweiten
    Mal höchstens 21 800 €. Eine Z 2-Tat (zum Beispiel Kennzeichnung, § 15 Abs 1) höchstens 3 630 € und beim zweiten
    Mal 7 270 €. Vor dem 16. Juli 2004 nennt das Modell keinen Betrag. -/
theorem hoechststrafe_beispiele :
    hoechststrafe ⟨2026, 5, 1⟩ .z1a false = some 14530 ∧
    hoechststrafe ⟨2026, 5, 1⟩ .z1a true = some 21800 ∧
    hoechststrafe ⟨2026, 5, 1⟩ .z2c false = some 3630 ∧
    hoechststrafe ⟨2026, 5, 1⟩ .z2c true = some 7270 ∧
    hoechststrafe ⟨2004, 7, 15⟩ .z1a false = none ∧
    hoechststrafe ⟨2004, 7, 16⟩ .z1a false = some 14530 := by
  decide

/-- Allgemein: Der Wiederholungsfall senkt den Höchstbetrag nie (er hebt ihn an oder lässt ihn gleich). -/
theorem wiederholung_nie_niedriger (g : Gruppe) : g.hoechstbetrag false ≤ g.hoechstbetrag true := by
  cases g <;> decide

/-- Vorrang: Gibt es eine strengere andere Vorschrift, greift § 71 nicht; fehlt die Feststellung, bleibt es offen.
    Beispiel: Eine gerichtlich strafbare Tat (`ja`) schließt § 71 aus; eine ungeklärte Frage (`offen`) lässt es offen. -/
theorem subsidiaritaet_beispiele :
    subsidiaritaet .ja .nein = .nein ∧ subsidiaritaet .nein .nein = .ja ∧ subsidiaritaet .nein .ja = .nein ∧
    subsidiaritaet .offen .nein = .offen := by
  decide

end AustrianLawLean.SaatG.Strafen
