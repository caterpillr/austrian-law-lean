import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.DatumZurueck

/-!
# Tiroler Jagdgesetz 2004: Jagdausübung, Jagdpachtvertrag und seine Auflösung (§§ 11, 18, 20, 21)

Fassung: RIS, Landesrecht Tirol, geltende Fassung am 25. Dezember 2026, Gesetzesnummer 10000088. Dokumentnummern: § 11
(`LTI40053950`, seit 1. 4. 2026), § 18 (`LTI40047300`, seit 1. 4. 2022), § 19 (`LTI40028239`, seit 1. 7. 2004, nur gelesen), § 20
(`LTI40053951`, seit 1. 4. 2026), § 21 (`LTI40028241`, seit 1. 7. 2004).

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 11 Abs 5 (Satz 1):** „Die Ausübung des Jagdrechtes darf, soweit im Abs. 6 nichts anderes bestimmt ist, nur an Personen verpachtet
  werden, die im Besitz einer gültigen Tiroler Jagdkarte sind.“
* **§ 18 Abs 3:** „Die Pachtdauer beträgt mindestens zehn Jahre. Die Verlängerung eines Pachtvertrages kann auch auf kürzere Zeit
  erfolgen. Der Pachtvertrag erlischt mit dem Tod des Einzelpächters. Bei Tod eines Mitpächters treten die anderen Mitpächter in die
  Rechte und Pflichten des Verstorbenen ein.“
* **§ 18 Abs 4 (Satz 1):** „Pachtverträge und deren Verlängerung, Änderung oder Ergänzung sind der Bezirksverwaltungsbehörde vom
  Verpächter binnen drei Wochen nach dem Vertragsschluss unter Vorlage einer schriftlichen Vertragsausfertigung anzuzeigen.“
* **§ 18 Abs 4 (letzter Satz, Auszug):** „Erfolgt bis zum Ablauf von vier Wochen nach dem Einlangen der Anzeige des Pachtvertrages bei
  der Bezirksverwaltungsbehörde keine Versagung, so gilt die Vorlage des Pachtvertrages als bestätigt“
* **§ 11 Abs 8 (Satz 1):** „Die Jagd darf auf Grundflächen bis 250 Hektar nur von zwei Personen, für je weitere begonnene 150 Hektar von je
  einer weiteren Person ausgeübt werden.“
* **§ 20 Abs 1 lit f und g:** „f) mit der Bezahlung des Pachtzinses trotz schriftlicher Mahnung länger als drei Monate in Verzug ist,
  g) mit dem Ersatz eines rechtskräftig festgestellten Wildschadens trotz schriftlicher Mahnung länger als drei Monate in Verzug ist“
* **§ 20 Abs 1 lit h (Auszug):** „in drei aufeinanderfolgenden Jagdjahren den Abschussplan für Schalenwild und Murmeltiere hinsichtlich der weiblichen
  Stücke sowie der Kälber bzw. der Kitze des Rot- bzw. des Rehwildes erheblich nicht erfüllt hat.“
* **§ 20 Abs 2 (Satz 1):** „Verwirklicht nur einer von mehreren Mitpächtern einen Auflösungsgrund nach Abs. 1, so hat die
  Bezirksverwaltungsbehörde den Jagdpachtvertrag nur gegenüber diesem aufzulösen.“
* **§ 21 Abs 1 (Satz 2):** „Der Kreis der Anbotsteller kann dabei auf a) die Mitglieder der Jagdgenossenschaft oder b) Personen, die seit
  einem Jahr den Hauptwohnsitz in der Gemeinde haben, beschränkt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 18 gilt in dieser Fassung seit 1. April 2022, §§ 11 und 20 seit 1. April 2026; frühere Fassungen sind nicht gelesen.
`pachtdauerZulaessig` und `anzeigeRechtzeitig` geben vor dem 1. April 2022 `none`, `aufloesungsgrund` für einen Sachverhalt vor dem
1. April 2026 `none`.

## Rechtsprechung

Abgefragt am 25. 12. 2026 (VwGH, Rechtssätze): „JagdG Tir 2004 §11“ (14 Treffer, zehn gezeigt), „§18“ (13, zehn gezeigt), „§20“ (1).
* **VwGH Ra 2019/03/0005** (20. 11. 2019, ECLI:AT:VWGH:2019:RA2019030005.L01): Der Verzug des § 20 Abs 1 lit f ist »nach den
  zivilrechtlichen Grundsätzen zu beurteilen«. Den Fälligkeitstag gibt der Aufrufer ein, schon nach den zivilrechtlichen Regeln
  bestimmt (etwa § 903 ABGB, wenn der vereinbarte Tag ein Feiertag ist).

## Befunde

* **Zehn Jahre sind das Minimum des ersten Vertrags, nicht der Verlängerung (`verlaengerung_kurz`).**
* **Die Frist zur Anzeige endet bei einem Sonntag erst am Montag oder später (`tir_anzeige_beispiel`); die Bestätigungsfiktion braucht
  volle vier Wochen (`fiktion_grenze`).**
* **Die Auflösung ist auch bei einem Grund nur eine Befugnis und muss verhältnismäßig sein (`aufloesung_nie_ja`).**

## Nicht modelliert

* § 18 Abs 1 (Teilverpachtung, Ausnahme bestimmter Wildarten), Abs 2 (Auskunft), Abs 4 (Versagungsgründe lit a bis d im Einzelnen),
  Abs 5; § 19 (gesamtschuldnerische Haftung der Mitpächter, Verbot der Unterverpachtung); § 20a (Wildabschussvertrag).
* § 20 Abs 1 lit a bis e als Tatbestände (als Wertung oder Tatsache eingegeben), der Antrag, der Bezirksjagdbeirat, § 21 Abs 2, § 23 (Vadium).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 11, 18, 20, 21 Tiroler Jagdgesetz 2004: Höchstzahl der Ausübenden, Pachtdauer mindestens zehn Jahre, Anzeige in drei Wochen, Bestätigung nach vier Wochen, Auflösungsgründe mit Dreimonatsverzug, Beschränkung der Pachtwerber | `verlaengerung_kurz`, `fiktion_grenze`, `tir_verzug_grenze`

namespace AustrianLawLean.TirJagdG.Pacht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- Fassung des § 18. -/
def giltAb18 : Datum := ⟨2022, 4, 1⟩

/-- Fassung der §§ 11 und 20. -/
def giltAb20 : Datum := ⟨2026, 4, 1⟩

/-- § 11 Abs 5 und 6: wer pachtet. -/
inductive Paechter where
  | einzelperson (gueltigeKarte : Bool)
  | mehrheitOderJuristisch (alleMitKarte : Bool)
  deriving DecidableEq, Repr

/-- § 11 Abs 5 und 6: Darf an diese Pächter verpachtet werden? Eine Einzelperson braucht die gültige Tiroler Jagdkarte. Ob bei
    Mehrheiten und juristischen Personen, die die Ausübung nach Abs 6 auf einen Jagdleiter übertragen müssen, auch ohne Karte aller
    verpachtet werden darf, sagt der Wortlaut nicht sicher (`offen`). -/
def verpachtbar : Paechter → Wertung
  | .einzelperson k => ofBool k
  | .mehrheitOderJuristisch a => if a then ja else offen

/-- § 18 Abs 3 Sätze 1 und 2: Pachtdauer in Jahren am Tag des Vertragsschlusses; ein erster Vertrag braucht mindestens zehn Jahre, eine
    Verlängerung auch weniger. -/
def pachtdauerZulaessig (am : Datum) (verlaengerung : Bool) (jahre : Nat) : Option Bool :=
  if Datum.lt am giltAb18 then none
  else some (if verlaengerung then decide (0 < jahre) else decide (10 ≤ jahre))

/-- § 18 Abs 3 Sätze 3 und 4: Folge des Todes eines Pächters. -/
inductive Todesfolge where
  | erlischt
  | ueberlebendeTretenEin
  deriving DecidableEq, Repr

/-- Der Pachtvertrag erlischt nur mit dem Tod des Einzelpächters; bei Mitpächtern treten die anderen ein. -/
def tod (einzelpaechter : Bool) : Todesfolge := if einzelpaechter then .erlischt else .ueberlebendeTretenEin

/-- § 18 Abs 4 Satz 1: Anzeige binnen drei Wochen nach Vertragsschluss; Verschiebung am freien Tag offen zwischen § 33 Abs 2 AVG und
    Art 5 EuFrÜb (Lesart, Anzeige an eine Behörde). -/
def anzeigeRechtzeitig (abschluss tag : Datum) : Option Wertung :=
  if Datum.lt abschluss giltAb18 then none
  else some (rechtzeitigAvgOderArt5 (abschluss.plusTage 21) tag)

/-- § 18 Abs 4 letzter Satz: Gilt die Vorlage als bestätigt? Ab dem Tag nach dem Ablauf von vier Wochen seit dem Einlangen, wenn bis
    dahin keine Versagung erging. Bei freiem letzten Tag der Frist (Behördenfrist) offen zwischen dem rechnerischen und dem verschobenen
    Ende (Lesart). `versagtAm` ist der Tag der Versagung (`none`: keine); eine Versagung nach Ablauf der Frist hindert die Bestätigung
    nicht. `none` für ein Einlangen vor der gelesenen Fassung des § 18. -/
def alsBestaetigt (einlangen am : Datum) (versagtAm : Option Datum) : Option Wertung :=
  if Datum.lt einlangen giltAb18 then none
  else
    let ende := einlangen.plusTage 28
    let versagtRechtzeitig := match versagtAm with
      | none => nein
      | some v => rechtzeitigMitOderOhneVerschiebung ende v
    some (und (nicht versagtRechtzeitig) (nicht (rechtzeitigMitOderOhneVerschiebung ende am)))

/-- § 11 Abs 8 Satz 1: wie viele Personen die Jagd auf `flaeche` Quadratmetern ausüben dürfen: zwei bis 250 ha, für je weitere begonnene
    150 ha eine weitere. Die nach Satz 2 nicht eingerechneten Personen zählt der Aufrufer nicht mit. `none` vor dem 1. April 2026. -/
def hoechstzahlAusuebende (am : Datum) (flaeche : Nat) : Option Nat :=
  if Datum.lt am giltAb20 then none else some (2 + (flaeche - 2500000 + 1499999) / 1500000)

/-- § 20 Abs 1: die Tatbestände. -/
structure Verstoss where
  /-- lit a: schwerwiegende oder wiederholte Übertretung oder beharrlich nicht weidgerechte Jagd (Wertung). -/
  uebertretung : Wertung
  /-- lit b: Vorschriften über Jagdleitung oder Jagdschutz trotz Aufforderung nicht befolgt. -/
  leitungTrotzAufforderung : Bool
  /-- lit c: wiederholt Gäste eingeladen, die Übertretungen begehen. -/
  wiederholtUebertretendeGaeste : Bool
  /-- lit d: Aufträge nach § 52 Abs 1 oder 2 nicht befolgt. -/
  auftragNichtBefolgt : Bool
  /-- lit e: wiederholt Jagdabgabe unter Pflichtverletzung nicht vollständig entrichtet. -/
  abgabeWiederholtVerkuerzt : Bool
  /-- lit f: Tag, an dem der Pachtzins fällig war, wenn schriftlich gemahnt wurde; `none` ohne Verzug oder Mahnung. -/
  pachtzinsFaellig : Option Datum
  /-- lit g: Fälligkeit des Ersatzes eines rechtskräftig festgestellten Wildschadens bei schriftlicher Mahnung; `none` sonst. -/
  wildschadenFaellig : Option Datum
  /-- lit h: aufeinanderfolgende Jagdjahre, in denen der Abschussplan für Schalenwild und Murmeltiere hinsichtlich weiblicher Stücke,
      Kälber und Kitze des Rot- und Rehwildes erheblich nicht erfüllt wurde. -/
  planJahreNichtErfuellt : Nat
  deriving DecidableEq, Repr

/-- „Länger als drei Monate“: der Stichtag liegt nach dem Tag drei Monate nach der Fälligkeit. -/
def laengerAlsDreiMonate (faellig : Option Datum) (stand : Datum) : Bool :=
  match faellig with
  | none => false
  | some f => Datum.lt (f.plusMonate 3) stand

/-- § 20 Abs 1 lit a bis h: Liegt am Tag `stand` des Sachverhalts ein Grund vor? `none` vor dem 1. April 2026. -/
def aufloesungsgrund (stand : Datum) (v : Verstoss) : Option Wertung :=
  if Datum.lt stand giltAb20 then none
  else some (oder v.uebertretung
    (ofBool (v.leitungTrotzAufforderung || v.wiederholtUebertretendeGaeste || v.auftragNichtBefolgt || v.abgabeWiederholtVerkuerzt ||
      laengerAlsDreiMonate v.pachtzinsFaellig stand || laengerAlsDreiMonate v.wildschadenFaellig stand ||
      decide (3 ≤ v.planJahreNichtErfuellt))))

/-- § 20 Abs 1 Einleitung und letzter Satz: Die Behörde **kann** auflösen, wenn ein Grund vorliegt und die Auflösung verhältnismäßig ist;
    das Ergebnis ist daher nie `ja`. -/
def aufloesungMoeglich (stand : Datum) (v : Verstoss) (verhaeltnismaessig : Wertung) : Option Wertung :=
  (aufloesungsgrund stand v).map (fun g => und g (und verhaeltnismaessig offen))

/-- § 20 Abs 2: Trifft der Grund nur einen Mitpächter, wird nur ihm gegenüber aufgelöst und die anderen treten ein; trifft er alle, wird
    gegenüber allen aufgelöst. Gegenüber wie vielen Personen? Für mehrere, aber nicht alle Mitpächter sagt der Text nichts (`none`). -/
def aufzuloesenGegenueber (paechter betroffen : Nat) : Option Nat :=
  if betroffen = 0 ∨ paechter < betroffen then none
  else if betroffen = 1 ∨ betroffen = paechter then some betroffen
  else none

/-- § 21 Abs 1 Satz 2: Die Pachtwerber bei beschränkter Versteigerung. -/
inductive Beschraenkung where
  | keine
  | mitglieder
  /-- Hauptwohnsitz seit einem Jahr in der Gemeinde. -/
  | hauptwohnsitzGemeinde
  deriving DecidableEq, Repr

/-- § 21 Abs 1: Gehört die Person zum beschränkten Kreis (ohne Vadium und Ausschluss nach § 23)? `wohnsitzSeit` ist der Beginn des Hauptwohnsitzes in der Gemeinde. -/
def imBieterkreis (b : Beschraenkung) (am : Datum) (mitglied : Bool) (wohnsitzSeit : Option Datum) : Bool :=
  match b with
  | .keine => true
  | .mitglieder => mitglied
  | .hauptwohnsitzGemeinde =>
    match wohnsitzSeit with
    | none => false
    | some s => Datum.le (s.plusJahre 1) am

/-! ## Sätze -/

/-- § 11 Abs 5: ohne gültige Karte keine Verpachtung an eine Einzelperson; bei Mehrheiten ohne Karte aller offen. -/
theorem karte_erforderlich :
    verpachtbar (.einzelperson false) = nein ∧ verpachtbar (.einzelperson true) = ja ∧
    verpachtbar (.mehrheitOderJuristisch false) = offen ∧ verpachtbar (.mehrheitOderJuristisch true) = ja := by decide

/-- § 18 Abs 3: Ein erster Vertrag auf neun Jahre ist unzulässig, die Verlängerung um ein Jahr zulässig. -/
theorem verlaengerung_kurz :
    pachtdauerZulaessig ⟨2026, 4, 1⟩ false 9 = some false ∧ pachtdauerZulaessig ⟨2026, 4, 1⟩ false 10 = some true ∧
    pachtdauerZulaessig ⟨2026, 4, 1⟩ true 1 = some true ∧ pachtdauerZulaessig ⟨2022, 3, 31⟩ false 10 = none := by decide

/-- § 18 Abs 3: Stirbt nur ein Mitpächter, bleibt der Vertrag. -/
theorem mitpaechter_bleibt : tod false = .ueberlebendeTretenEin ∧ tod true = .erlischt := by decide

/-- § 18 Abs 4: Vertrag am 10. Mai 2026 (Sonntag): drei Wochen enden am Sonntag, dem 31. Mai, die Frist läuft bis Montag, 1. Juni. -/
theorem tir_anzeige_beispiel :
    anzeigeRechtzeitig ⟨2026, 5, 10⟩ ⟨2026, 6, 1⟩ = some ja ∧ anzeigeRechtzeitig ⟨2026, 5, 10⟩ ⟨2026, 6, 2⟩ = some nein ∧
    anzeigeRechtzeitig ⟨2022, 3, 31⟩ ⟨2022, 4, 5⟩ = none := by decide +kernel

/-- § 18 Abs 4: Einlangen am 3. März 2027 (Mittwoch): bis 31. März gilt nichts, ab 1. April gilt die Vorlage als bestätigt, außer bei
    Versagung. -/
theorem fiktion_grenze :
    alsBestaetigt ⟨2027, 3, 3⟩ ⟨2027, 3, 31⟩ none = some nein ∧ alsBestaetigt ⟨2027, 3, 3⟩ ⟨2027, 4, 1⟩ none = some ja ∧
    alsBestaetigt ⟨2027, 3, 3⟩ ⟨2027, 4, 1⟩ (some ⟨2027, 3, 31⟩) = some nein ∧
    alsBestaetigt ⟨2027, 3, 3⟩ ⟨2027, 6, 1⟩ (some ⟨2027, 5, 3⟩) = some ja ∧
    alsBestaetigt ⟨2000, 3, 3⟩ ⟨2000, 6, 1⟩ none = none := by decide +kernel

/-- § 11 Abs 8: 250 ha tragen zwei Personen, ein Quadratmeter mehr drei, ab 400 ha und einem Quadratmeter vier. -/
theorem ausuebende_grenzen :
    hoechstzahlAusuebende ⟨2026, 4, 1⟩ 2500000 = some 2 ∧ hoechstzahlAusuebende ⟨2026, 4, 1⟩ 2500001 = some 3 ∧
    hoechstzahlAusuebende ⟨2026, 4, 1⟩ 4000000 = some 3 ∧ hoechstzahlAusuebende ⟨2026, 4, 1⟩ 4000001 = some 4 ∧
    hoechstzahlAusuebende ⟨2026, 4, 1⟩ 1150000 = some 2 ∧ hoechstzahlAusuebende ⟨2026, 3, 31⟩ 2500000 = none := by decide

/-- Ein Pächter ohne jeden Verstoß. -/
def beispielRein : Verstoss := ⟨nein, false, false, false, false, none, none, 0⟩

/-- § 20 Abs 1 lit f und g: Fälligkeit am 1. Juni 2026: am 1. September noch nicht „länger als drei Monate“, am 2. September schon. -/
theorem tir_verzug_grenze :
    aufloesungsgrund ⟨2026, 9, 1⟩ { beispielRein with pachtzinsFaellig := some ⟨2026, 6, 1⟩ } = some nein ∧
    aufloesungsgrund ⟨2026, 9, 2⟩ { beispielRein with pachtzinsFaellig := some ⟨2026, 6, 1⟩ } = some ja ∧
    aufloesungsgrund ⟨2026, 9, 2⟩ { beispielRein with wildschadenFaellig := some ⟨2026, 6, 1⟩ } = some ja := by
  decide

/-- § 20 Abs 1 lit h: zwei Jagdjahre genügen nicht, drei schon; vor dem 1. April 2026 gibt das Modell keine Antwort. -/
theorem tir_plan_grenze :
    aufloesungsgrund ⟨2026, 12, 25⟩ { beispielRein with planJahreNichtErfuellt := 2 } = some nein ∧
    aufloesungsgrund ⟨2026, 12, 25⟩ { beispielRein with planJahreNichtErfuellt := 3 } = some ja ∧
    aufloesungsgrund ⟨2026, 3, 31⟩ { beispielRein with planJahreNichtErfuellt := 3 } = none := by decide

/-- § 20 Abs 1: Die Behörde muss nie auflösen: Das Ergebnis ist nie `some ja`. -/
theorem aufloesung_nie_ja (stand : Datum) (v : Verstoss) (w : Wertung) : aufloesungMoeglich stand v w ≠ some ja := by
  unfold aufloesungMoeglich
  cases h : aufloesungsgrund stand v with
  | none => simp
  | some g => cases g <;> cases w <;> simp [und]

/-- § 20 Abs 1 letzter Satz: Eine feststehend unverhältnismäßige Auflösung ist unzulässig. -/
theorem unverhaeltnismaessig_nein :
    aufloesungMoeglich ⟨2026, 12, 25⟩ { beispielRein with uebertretung := ja } nein = some nein := by decide

/-- § 20 Abs 2: Trifft der Grund einen von drei Mitpächtern, wird nur gegenüber einem aufgelöst. -/
theorem nur_gegen_einen : aufzuloesenGegenueber 3 1 = some 1 ∧ aufzuloesenGegenueber 1 1 = some 1 ∧ aufzuloesenGegenueber 3 3 = some 3 ∧
    aufzuloesenGegenueber 3 2 = none := by decide

/-- § 21 Abs 1: genau ein Jahr Hauptwohnsitz genügt, ein Tag weniger nicht. -/
theorem wohnsitz_grenze :
    imBieterkreis .hauptwohnsitzGemeinde ⟨2027, 1, 15⟩ false (some ⟨2026, 1, 15⟩) = true ∧
    imBieterkreis .hauptwohnsitzGemeinde ⟨2027, 1, 15⟩ false (some ⟨2026, 1, 16⟩) = false ∧
    imBieterkreis .mitglieder ⟨2027, 1, 15⟩ false (some ⟨2020, 1, 1⟩) = false := by decide

end AustrianLawLean.TirJagdG.Pacht
