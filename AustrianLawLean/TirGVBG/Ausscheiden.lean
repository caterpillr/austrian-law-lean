import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gemeinde-Vertragsbedienstetengesetz 2012 Tirol (G-VBG 2012): Auflösung, Ausbildungskosten, Folgebeschäftigung, Verjährung (§§ 69, 96 Abs 4, 97, 97a)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Tiroler Gemeinde-Vertragsbedienstetengesetz 2012 (Gesetzesnummer 20000488), Gesamtfassung vom
25. Dezember 2026. § 69 `LTI40032256`, § 97 `LTI40032284` (beide seit 1. Jänner 2012), § 96 `LTI40055649` (seit
1. September 2026), § 97a `LTI40036096` (seit 1. Jänner 2014). Frühere Fassung des § 96 (nur zum Vergleich gelesen):
`LTI40047860` (bis 31. August 2026, Abs 4 knüpfte an die Staatsangehörigkeit nach § 4 Abs 1 lit a).

**§ 69 G-VBG:** Abs 1 „Ein Anspruch auf Leistungen verjährt, wenn er nicht innerhalb von drei Jahren nach seiner Entstehung
geltend gemacht wird.“ Abs 2 „Das Recht auf Rückforderung zu Unrecht erbrachter Leistungen verjährt nach drei Jahren ab
ihrer Entrichtung.“

**§ 96 G-VBG:** Abs 4 lit a Verlust der österreichischen Staatsbürgerschaft in einer vorbehaltenen
Verwendung, „wenn hiervon nicht nach § 4 Abs. 3 abgesehen wurde“; lit b für andere bei Verlust der Staatsbürgerschaft,
„wenn kein unbeschränkter Zugang zum Arbeitsmarkt besteht“, oder bei „Verlustes des unbeschränkten Zugangs zum
Arbeitsmarkt.“

**§ 97 G-VBG:** Abs 1: Ersatz bei einvernehmlicher oder vorzeitiger Auflösung oder Kündigung, wenn die Ausbildung
verwertbare Spezialkenntnisse vermittelt und vorher schriftlich vereinbart wurde oder die Kosten „das Sechsfache des
Gehaltes eines Beamten der Allgemeinen Verwaltung der Dienstklasse V, Gehaltsstufe 2, zuzüglich allfälliger
Teuerungszulagen übersteigen.“ „Die Kosten einer Grundausbildung sind nicht zu ersetzen.“ Abs 2 „um ein Sechzigstel der
Ausbildungskosten.“ Abs 3 Entfall bei Ende „mehr als fünf Jahre nach der Beendigung der Ausbildung“ oder bei Kündigung
durch den Dienstgeber „aus einem der im § 94 Abs. 2 lit. b, e, g, h und i angeführten Gründe“ oder Austritt nach § 96
Abs 5.

**§ 97a G-VBG:** Abs 1 sechs Monate Verbot, wenn die dienstlichen Entscheidungen „im Zeitraum von zwölf Monaten vor der
Beendigung des Dienstverhältnisses maßgeblichen Einfluss“ hatten; „eine Konventionalstrafe in Höhe des Dreifachen des für
den letzten Monat des Dienstverhältnisses gebührenden Monatsentgelts“. Abs 2 lit b: nicht, wenn das Entgelt „das
Siebzehnfache der täglichen Höchstbeitragsgrundlage nach § 45 ASVG nicht übersteigt“; lit d: nicht bei Kündigung nach § 94
Abs 2 lit. b, d, e oder g oder Zeitablauf.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Gesucht am 25. Dezember 2026 in den Rechtssätzen (Norm) und in den Entscheidungstexten (Volltext ‚Gemeinde-Vertragsbedienstetengesetz‘
und Tirol) von Justiz, VwGH, VfGH und LVwG. OGH 9 ObA 38/18f (2018) gibt wieder, dass das Erstgericht § 69 angewandt hat; eine Auslegung der hier
modellierten Sätze der §§ 69, 96, 97 und 97a wurde nicht gefunden.

## Geltungsbeginn

§§ 69 und 97 gelten im Modell ab 1. Jänner 2012 (die §-97-Funktionen nehmen kein Datum), § 96 ab 1. September 2026, § 97a ab 1. Jänner 2014. Bei § 69 ist die
COVID-Fristenhemmung (Ansprüche, die vor dem 1. Mai 2020 entstanden sind) nicht modelliert; `rechtzeitigGeltend` gibt
dort nach drei Jahren `offen`.

## Befunde

* **Der Ersatz steigt mit der Dienstzeit nicht und ist nach fünf Jahren null (`ersatz_faellt`):** Sechzig volle Monate tilgen die Kosten.
* **Das Verbot trifft nur über der Entgeltschwelle (`verbot_nur_ueber_schwelle`):** Bis zum Siebzehnfachen der täglichen
  Höchstbeitragsgrundlage gilt es nicht.

## Nicht modelliert

* § 96 Abs 1, 2 und 5: die wichtigen Gründe (Wertungen); Abs 3: Auflösung mit Rechtskraft eines Strafurteils, das den
  Amtsverlust bewirkt.
* § 97 Abs 4 und 5: nicht zu berücksichtigende Karenzzeiten und Kostenbestandteile (Eingabe in `monate` und `kostenCent`).
* § 69 Abs 3 bis 5 (keine Rückforderung des verjährt Geleisteten; Hemmung und Unterbrechung; Klagefrist von drei
  Monaten). `rechtzeitigGeltend` sagt nicht, ob eine Unterbrechung Bestand hat.
* § 97a Abs 2 lit a und c im Einzelnen (Wertungen `unbillig` und `verschulden`).
-/

-- Modultabelle: §§ 69 Abs 1 und 2, 96 Abs 4, 97, 97a G-VBG 2012 (Tirol) | `ersatz_faellt`, `verbot_nur_ueber_schwelle`, `verjaehrung_bis_ende`

namespace AustrianLawLean.TirGVBG.Ausscheiden

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristVerschiebungOffen)

/-! ## § 96 Abs 4: Auflösung von Gesetzes wegen -/

/-- § 96 Abs 4: Gilt das Dienstverhältnis mit dem Verlust als aufgelöst? `vorbehalten`: Verwendung, die österreichischen
Staatsbürgern vorbehalten ist (§ 15 Abs 1), `abgesehen`: davon wurde nach § 4 Abs 3 abgesehen; `verlustStaat`: Verlust der
österreichischen Staatsbürgerschaft; `zugang`: unbeschränkter Zugang zum Arbeitsmarkt besteht nach dem Verlust;
`verlustZugang`: Verlust dieses Zugangs. `none` vor dem 1. September 2026.
**Lesart**: Für die vorbehaltene Verwendung zählt nur lit a. -/
def aufgeloestDurchVerlust (stichtag : Datum) (vorbehalten abgesehen verlustStaat zugang verlustZugang : Bool) : Option Bool :=
  if Datum.lt stichtag ⟨2026, 9, 1⟩ then none
  else some (if vorbehalten then verlustStaat && !abgesehen
    else (verlustStaat && !zugang) || verlustZugang)

/-! ## § 97: Ausbildungskostenersatz -/

/-- § 97 Abs 1 und 3: Wie das Dienstverhältnis endete. -/
inductive Ende where
  | einvernehmlich
  /-- Vorzeitige Auflösung durch den Dienstgeber (Entlassung). -/
  | entlassung
  /-- Austritt aus einem Grund des § 96 Abs 5. -/
  | austrittAbs5
  | austrittSonst
  /-- Kündigung durch den Dienstgeber; `befreiend`: Grund nach § 94 Abs 2 lit b, e, g, h oder i. -/
  | kuendigungDg (befreiend : Bool)
  | kuendigungVb
  /-- Zeitablauf und Tod sind in Abs 1 nicht genannt. -/
  | zeitablauf
  | tod
  deriving DecidableEq, Repr

/-- § 97 Abs 1: Endet das Dienstverhältnis auf eine Art, die Abs 1 nennt? -/
def Ende.erfasst : Ende → Bool
  | .zeitablauf => false
  | .tod => false
  | _ => true

/-- § 97 Abs 3 lit b: Befreiende Beendigung. -/
def Ende.befreit : Ende → Bool
  | .kuendigungDg b => b
  | .austrittAbs5 => true
  | _ => false

/-- § 97 Abs 1: Voraussetzungen dem Grunde nach. `spezial`: verwertbare Spezialkenntnisse; `grund`: Grundausbildung;
`vereinbart`: schriftlich vor Beginn; `kostenCent`, `gehaltV2Cent`: Gehalt V/2 samt Teuerungszulagen. -/
def demGrunde (spezial grund vereinbart : Bool) (kostenCent gehaltV2Cent : Nat) : Bool :=
  spezial && !grund && (vereinbart || decide (6 * gehaltV2Cent < kostenCent))

/-- § 97 Abs 2 und 3: Ersatz in Sechzigstel-Cent (durch 60 ergibt Cent; das Gesetz sagt nichts zur Rundung). `monate`:
volle Monate seit Ende der Ausbildung (ohne Karenzzeiten des Abs 4); `ueber5Jahre`: Ende mehr als fünf Jahre nach der
Ausbildung (auch ohne die Karenzzeiten des Abs 4). -/
def ersatzSechzigstel (e : Ende) (grunde : Bool) (kostenCent monate : Nat) (ueber5Jahre : Bool) : Nat :=
  if !grunde || !e.erfasst || e.befreit || ueber5Jahre then 0 else kostenCent * (60 - monate)

/-! ## § 97a: Folgebeschäftigung -/

/-- § 97a Abs 2 lit d: Beendigung, die das Verbot entfallen lässt: Kündigung durch den Dienstgeber nach § 94 Abs 2 lit b, d,
e oder g (`dgKuendigungBDEG`) oder Zeitablauf. -/
def befreitVomVerbot (dgKuendigungBDEG zeitablauf : Bool) : Bool := dgKuendigungBDEG || zeitablauf

/-- § 97a: Ist die Tätigkeit in den sechs Monaten untersagt? `tag`: Tag der Tätigkeit, `ende`: Ende des Dienstverhältnisses;
`rhKontrolle`: der Rechtsträger unterliegt der Kontrolle des Rechnungshofes, eines Landesrechnungshofes oder einer
vergleichbaren internationalen oder ausländischen Einrichtung; `einfluss`: maßgeblicher Einfluss in den zwölf Monaten
davor; `vertrauen`: geeignet, das Vertrauen zu beeinträchtigen (Wertung); `unbillig`: Abs 2 lit a, `verschulden`: Abs 2 lit c (Wertungen);
`entgeltCent`: Entgelt für den letzten Monat, `hbgTagCent`: tägliche Höchstbeitragsgrundlage; `befreit`: Abs 2 lit d. `none` vor dem 1. Jänner 2014.
**Lesart**: Die sechs Monate enden mit dem Tag, der durch seine Zahl dem Ende entspricht. -/
def verbot (tag ende : Datum) (rhKontrolle einfluss : Bool) (vertrauen unbillig verschulden : Wertung) (entgeltCent hbgTagCent : Nat)
    (befreit : Bool) : Option Wertung :=
  if Datum.lt ende ⟨2014, 1, 1⟩ then none
  else some (Wertung.und (Wertung.ofBool (Datum.lt ende tag && Datum.le tag (Datum.plusMonate ende 6) && !rhKontrolle && einfluss
      && decide (17 * hbgTagCent < entgeltCent) && !befreit))
    (Wertung.und vertrauen (Wertung.und (Wertung.nicht unbillig) (Wertung.nicht verschulden))))

/-- § 97a Abs 1: Konventionalstrafe, das Dreifache des letzten Monatsentgelts. -/
def konventionalstrafe (letztesMonatsentgeltCent : Nat) : Nat := 3 * letztesMonatsentgeltCent

/-! ## § 69: Verjährung -/

/-- § 69 Abs 1 und 2: Ist die Geltendmachung am Tag `tag` rechtzeitig, wenn der Anspruch am Tag `entstehung` entstand (bei
der Rückforderung: Tag der Entrichtung)? Drei Jahre; ein Ende am freien Tag ist offen (`inFristVerschiebungOffen`).
Vor dem 1. Mai 2020 entstandene Ansprüche: innerhalb der drei Jahre `ja`, danach `offen` (COVID-Hemmung). `hemmung`: eine Hemmung oder Unterbrechung nach Abs 4
kommt in Betracht; dann wird aus `nein` ein `offen`. `none` vor dem 1. Jänner 2012. -/
def rechtzeitigGeltend (entstehung tag : Datum) (hemmung : Bool) : Option Wertung :=
  if Datum.lt entstehung ⟨2012, 1, 1⟩ then none
  else if Datum.lt entstehung ⟨2020, 5, 1⟩ then
    some (if Datum.le tag (Datum.plusJahre entstehung 3) then .ja else .offen)
  else
    let r := inFristVerschiebungOffen (argKalender .offen) (Datum.plusJahre entstehung 3) tag
    some (if hemmung ∧ r = .nein then .offen else r)

/-! ## Sätze -/

/-- § 97 Abs 2: Jeder volle Monat mehr erhöht den Ersatz nie, und nach sechzig Monaten ist er null. -/
theorem ersatz_faellt (e : Ende) (g : Bool) (k m n : Nat) (h : m ≤ n) :
    ersatzSechzigstel e g k n false ≤ ersatzSechzigstel e g k m false ∧ ersatzSechzigstel e g k (60 + m) false = 0 := by
  unfold ersatzSechzigstel
  refine ⟨?_, ?_⟩
  · split
    · exact Nat.le_refl 0
    · exact Nat.mul_le_mul_left k (by omega)
  · split
    · rfl
    · have : 60 - (60 + m) = 0 := by omega
      simp [this]

example : ersatzSechzigstel .kuendigungVb true 600000 24 false ≤ ersatzSechzigstel .kuendigungVb true 600000 12 false :=
  (ersatz_faellt .kuendigungVb true 600000 12 24 (by decide)).1

example : ersatzSechzigstel .kuendigungVb true 600000 0 false = 36000000 ∧
    ersatzSechzigstel .kuendigungVb true 600000 59 false = 600000 ∧ ersatzSechzigstel .zeitablauf true 600000 0 false = 0 ∧
    ersatzSechzigstel (.kuendigungDg true) true 600000 0 false = 0 ∧ ersatzSechzigstel .austrittAbs5 true 600000 0 false = 0 ∧
    ersatzSechzigstel .entlassung true 600000 0 false = 36000000 ∧ ersatzSechzigstel .kuendigungVb true 600000 0 true = 0 := by
  decide

/-- § 97 Abs 1: Ohne Vereinbarung muss das Sechsfache überschritten sein; Grundausbildung nie. -/
theorem dem_grunde_grenze :
    demGrunde true false false 1800000 300000 = false ∧ demGrunde true false false 1800001 300000 = true ∧
      demGrunde true false true 1 300000 = true ∧ demGrunde true true true 9000000 300000 = false ∧
      demGrunde false false true 9000000 300000 = false := by decide

/-- § 96 Abs 4: Wer das Arbeitsmarktrecht behält, verliert beim Verlust der Staatsbürgerschaft nichts. -/
theorem verlust_grenzen :
    aufgeloestDurchVerlust ⟨2026, 9, 1⟩ false false true true false = some false ∧
      aufgeloestDurchVerlust ⟨2026, 9, 1⟩ false false true false false = some true ∧
      aufgeloestDurchVerlust ⟨2026, 9, 1⟩ false false false true true = some true ∧
      aufgeloestDurchVerlust ⟨2026, 9, 1⟩ true false true true false = some true ∧
      aufgeloestDurchVerlust ⟨2026, 9, 1⟩ true true true true false = some false ∧
      aufgeloestDurchVerlust ⟨2026, 8, 31⟩ false false true false false = none := by decide

/-- § 97a Abs 2 lit b: Bis zum Siebzehnfachen der Höchstbeitragsgrundlage gibt es das Verbot nicht. -/
theorem verbot_nur_ueber_schwelle (tag ende : Datum) (rh e : Bool) (v u d : Wertung) (m h : Nat) (b : Bool)
    (hm : m ≤ 17 * h) (w : Wertung) (hw : verbot tag ende rh e v u d m h b = some w) : w = .nein := by
  unfold verbot at hw
  split at hw
  · simp at hw
  · injection hw with hw
    have : decide (17 * h < m) = false := by simp; omega
    simp [this, Wertung.ofBool, Wertung.und] at hw
    exact hw.symm

example : (Wertung.nein : Wertung) = .nein :=
  verbot_nur_ueber_schwelle ⟨2026, 3, 1⟩ ⟨2026, 1, 1⟩ false true .ja .nein .nein 100 10 false (by decide) .nein (by decide)

/-- § 97a: Das Verbot läuft sechs Monate und endet am entsprechenden Tag. -/
theorem verbot_dauer :
    verbot ⟨2026, 7, 1⟩ ⟨2026, 1, 1⟩ false true .ja .nein .nein 500000 20000 false = some .ja ∧
      verbot ⟨2026, 7, 2⟩ ⟨2026, 1, 1⟩ false true .ja .nein .nein 500000 20000 false = some .nein ∧
      verbot ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ false true .ja .nein .nein 500000 20000 false = some .nein ∧
      verbot ⟨2026, 3, 1⟩ ⟨2026, 1, 1⟩ false true .offen .nein .nein 500000 20000 false = some .offen ∧
      verbot ⟨2026, 3, 1⟩ ⟨2026, 1, 1⟩ false true .ja .ja .nein 500000 20000 false = some .nein ∧
      verbot ⟨2026, 3, 1⟩ ⟨2026, 1, 1⟩ false true .ja .nein .ja 500000 20000 false = some .nein ∧
      verbot ⟨2026, 3, 1⟩ ⟨2026, 1, 1⟩ false true .ja .nein .nein 500000 20000 true = some .nein := by decide

example : konventionalstrafe 350000 = 1050000 ∧ befreitVomVerbot false true = true ∧
    befreitVomVerbot false false = false := by decide

/-- § 69: Bis zum dritten Jahrestag der Entstehung ist die Geltendmachung rechtzeitig. -/
theorem verjaehrung_bis_ende (e t : Datum) (h1 : Datum.lt e ⟨2012, 1, 1⟩ = false) (h2 : Datum.lt e ⟨2020, 5, 1⟩ = false)
    (h : Datum.le t (Datum.plusJahre e 3) = true) (b : Bool) : rechtzeitigGeltend e t b = some .ja := by
  simp [rechtzeitigGeltend, h1, h2, inFristVerschiebungOffen, h]

example : rechtzeitigGeltend ⟨2023, 5, 4⟩ ⟨2026, 5, 4⟩ false = some .ja :=
  verjaehrung_bis_ende _ _ (by decide) (by decide) (by decide) _

example : rechtzeitigGeltend ⟨2023, 3, 2⟩ ⟨2026, 3, 3⟩ false = some .nein ∧
    rechtzeitigGeltend ⟨2023, 3, 2⟩ ⟨2026, 3, 3⟩ true = some .offen ∧
    rechtzeitigGeltend ⟨2020, 4, 30⟩ ⟨2023, 1, 1⟩ false = some .ja ∧
    rechtzeitigGeltend ⟨2020, 4, 30⟩ ⟨2023, 5, 2⟩ false = some .offen ∧
    rechtzeitigGeltend ⟨2011, 12, 31⟩ ⟨2012, 1, 1⟩ false = none := by decide

end AustrianLawLean.TirGVBG.Ausscheiden
