import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.DatumZurueck

/-!
# Rechtsanwaltsprüfungsgesetz: Zulassung, Termine, Verhinderung, Wiederholung und Ergebnis (§§ 2, 6, 9, 10, 16, 18, 19, 23 bis 25 RAPG)

Fassung: RIS, geltende Fassung am 29. Dezember 2026, Gesetzesnummer 10002683, CC BY 4.0. Dokumentnummern: § 2 `NOR40269722`, § 6 `NOR40095117`, § 9 `NOR40280238`, § 10 `NOR40280239`, § 16 `NOR40221893`, § 18 `NOR40280241`, § 19 `NOR40280242`, § 23 `NOR12033876`, § 24 `NOR40221895`, § 25 `NOR40221896`, § 29 `NOR40280244`, Art VII (BGBl. I Nr. 39/2016) `NOR40180960`.
Gelesene frühere Fassungen: § 2 `NOR40124544` (1. 7. 2011 bis 31. 12. 2016), `NOR40180959` (1. 1. 2017 bis 30. 6. 2025); § 9 `NOR12033862`, § 10 `NOR12033863`, § 19 `NOR12033872` (je bis 31. 7. 2026); § 18 `NOR12033871` (bis 31. 3. 2020), `NOR40221894` (bis 31. 7. 2026); § 25 `NOR40058261` (bis 31. 3. 2020).

## Geltungsbeginn

* **§ 2 Abs 1 (Zeit bei Gericht).** Fünf Monate bis 31. 12. 2016, sieben Monate vom 1. 1. 2017 bis 30. 6. 2025, seit 1. 7. 2025 wieder fünf. Wer bis 31. 12. 2016 die Zulassung zur Gerichtspraxis beantragt hat (mit allen Voraussetzungen), bleibt nach Art VII BGBl. I Nr. 39/2016 bei fünf Monaten; wer sie bis 30. 6. 2025 beantragt hat, bleibt nach § 29 Abs 3 bei der Fassung davor. `gerichtMindestMonate` nimmt den Tag der Prüfung und den Antrag auf Gerichtspraxis; Prüfungen vor dem 1. 1. 2017 sind `none`.
* **Ältere Studien (Art XVII § 6 BGBl. I Nr. 111/2007).** § 2 Abs 1 und § 7 RAPG in dieser Fassung sind erst auf rechtswissenschaftliche Studien anzuwenden, die nach dem 31. August 2009 begonnen werden. Für bis dahin begonnene Studien ist die frühere Fassung nicht gelesen: `voraussetzungen` gibt `none`; `gerichtMindestMonate` setzt ein später begonnenes Studium voraus.
* **§ 10 Abs 3 und 4 (BGBl. I Nr. 63/2026).** Die Absätze 3 und 4 (Verhinderung, Sperre, Abbruch) gibt es erst für Anträge auf Zulassung nach dem 31. Juli 2026 (§ 29 Abs 4). Die Fassung davor regelte sie nicht: Ergebnis `nichtGeregelt`.
* **§ 18 Abs 1 (Abstand).** Zwei Wochen für Anträge bis 31. 3. 2020, seither drei (§ 29 Abs 2). Die Fassung von 2026 hat die Zahl nicht geändert.
* **§§ 9 und 19.** Vier und zwei Wochen Vorlauf standen schon in der früheren Fassung; kein Stichtag nötig.
* **§ 25 Abs 1.** Für Prüfungen ab dem 1. 4. 2020 darf man erst nach der Wartefrist wieder antreten, davor durfte man erst danach die Zulassung beantragen (§ 29 Abs 2).

## Rechtsprechung

Abgefragt am 29. 12. 2026: `judikatur "RAPG"`. Die Trefferliste ist nicht gespeichert, die Rechtssätze wurden in der zweiten Prüfung nicht erneut abgerufen. Zu den modellierten Stellen:

* OGH (Berufungskommission), RS0071781 (ECLI:AT:OGH0002:1990:RS0071781), zu § 2 RAO in der Fassung des RAPG: eine Anrechnung verlangt eine hauptberufliche Verwendung, die keine andere Haupttätigkeit beeinträchtigt. Die Monate in `Verwendung` sind solche anrechenbaren Monate.
* RS0071970 (ECLI:AT:OGH0002:1989:RS0071970), zu § 6 Abs 1: die Kammer hat bei der Zulassung kein Veto (§ 6 Abs 1 ist nicht modelliert).
* RS0120473 (ECLI:AT:OGH0002:2005:RS0120473), zu § 23: schriftliche und mündliche Prüfung werden einheitlich beurteilt; `ergebnis` nimmt deshalb nur ein Gesamtergebnis.

Keiner der gelesenen Rechtssätze zu den modellierten Paragraphen entscheidet eine der unten genannten Lesarten. Der BVwG-Treffer (W296 2336331-1, 10. 7. 2026) ist nur auszugsweise gelesen; er betrifft die Anfechtung eines Prüfungsergebnisses.

## Befunde

* Wer die Gerichtspraxis zwischen dem 1. 1. 2017 und dem 30. 6. 2025 beantragt hat, braucht sieben Monate bei Gericht, mit allen Voraussetzungen bei der Antragstellung, auch wenn die Prüfung nach dem 1. 7. 2025 abgelegt wird (`sieben_monate_bei_antrag_2017_bis_2025`).
* Verhinderung, Sperre und Abbruch sind erst für Anträge nach dem 31. 7. 2026 geregelt (`vor_2026_nicht_geregelt`).
* Zählt ein Antritt nicht, weil die mündliche Prüfung nicht binnen zwei Jahren folgte, bleibt die Höchstzahl drei unberührt (`nicht_abgeschlossen_zaehlt_nicht`).

## Annahmen und Lesarten

* **Tag der Frist (‚nicht vor Ablauf‘, ‚vor dessen Ablauf‘).** Am rechnerischen letzten Tag ist die Antwort offen, ebenso, wenn er auf einen Samstag, Sonntag oder Feiertag fällt, bis zum nächsten Werktag (`nachAblauf`).
* **Fristen rückwärts (§§ 9, 19).** Genau 28 (14) Tage vorher genügt. Fällt dieser Tag auf einen Sonntag oder Feiertag, ist offen, ob der vorige Werktag maßgeblich ist (`mindestensVorher`).
* **§ 6 Abs 2.** ‚Frühestens sechs Monate vor‘: Erfüllung höchstens sechs Kalendermonate nach dem Antrag (`Datum.plusMonate`); führt nur das Zurückzählen von der Erfüllung dazu (Monatsende), ist es offen.
* **§ 10 Abs 3 Satz 3.** Die zwei Jahre enden am selben Kalendertag; fällt er auf einen freien Tag, ist der Werktag danach offen.
* **§ 10 Abs 4 Satz 1.** ‚Frühestens sechs Monate nach‘: vor dem Tag, der sechs Kalendermonate nach dem Termin liegt, `nein`, danach `ja`, an diesem Tag selbst `offen`.
* **§ 18 Abs 1 für Anträge bis 31. 3. 2020.** Die Fassung seit 1. 8. 2026 hat keine eigene Antragsregel zu § 18; dass für alte Anträge weiter zwei Wochen gelten, ist eine Lesart.
* **§ 23.** Außergewöhnlich geht vor beträchtlich.
* **Wertungen:** ‚unvorhergesehen oder unabwendbar‘ (§ 10 Abs 3), ‚beträchtlich‘ und ‚außergewöhnlich‘ (§ 23).

## Nicht modelliert

* § 1 (Zweck), §§ 3 bis 5 (Kommissionen), § 6 Abs 1 (Entscheidung des Präses; Ablegung vor einer anderen Kommission auf begründeten Antrag), § 7 (Beilagen), § 8 (Beschwerde).
* § 9 Satz 2 (Bekanntgabe der Rechtsgebiete), § 10 Abs 1 und 2 (Befangenheit, Ersatzprüfer), § 11 bis § 15 (Senat, Aufgaben, Hilfsmittel), § 16 Abs 1 (Aufsicht), § 17.
* § 18 Abs 1 Satz 3, Abs 2 und 3 (Dauer, Videokonferenz), § 19 Satz 2, § 20 (Prüfungsbereiche, Katalog), § 22 (Abstimmung), §§ 26 bis 28 (Zeugnis, Akten, Gebühren nach Verordnung).
* Die Befreiung nach § 13 ABAG steht im Modul `ABAG.Anrechnung`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 6, 9, 10, 16, 18, 19, 23 bis 25 RAPG (Zulassung zur Rechtsanwaltsprüfung, Termine, Verhinderung, Wiederholung, Ergebnis) | `sieben_monate_bei_antrag_2017_bis_2025`, `vor_2026_nicht_geregelt`, `nach_wartefrist_ja`

namespace AustrianLawLean.RAPG.Pruefung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Fristbausteine -/

/-- ‚Nicht vor Ablauf‘ einer Frist, deren letzter Tag rechnerisch `ende` ist: `nein` vor diesem Tag, `ja` nach dem (auf den Werktag
    verschobenen) Ende, dazwischen `offen` (Lesart, siehe Kopf). -/
def nachAblauf (ende termin : Datum) : Wertung :=
  if Datum.lt termin ende then .nein
  else if Datum.lt (Fristende.fristendeAvg33 ende) termin then .ja
  else .offen

/-- ‚Mindestens `tage` Tage vorher‘: `ja`, wenn die Verständigung spätestens am letzten Werktag vor oder an `termin − tage` liegt,
    `nein`, wenn sie nach `termin − tage` liegt, dazwischen `offen`. -/
def mindestensVorher (tage : Nat) (bekanntgabe termin : Datum) : Wertung :=
  (Fristende.Fristfunktion.rueckwaerts.ende (Fristende.argKalender .offen) (termin.toTag - tage)).rechtzeitig bekanntgabe.toTag

/-- Wer vor dem rechnerischen letzten Tag handelt, ist sicher zu früh. -/
theorem vor_ablauf_nein (ende termin : Datum) (h : Datum.lt termin ende = true) : nachAblauf ende termin = .nein := by
  simp [nachAblauf, h]

example : nachAblauf ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = .nein := vor_ablauf_nein _ _ (by decide)

/-! ## Zulassung (§§ 2, 6 RAPG) -/

/-- Der Antrag auf Zulassung zur Gerichtspraxis, soweit er die Fassung des § 2 Abs 1 bestimmt. -/
structure GpAntrag where
  /-- Tag des Antrags auf Zulassung zur Gerichtspraxis. -/
  tag : Datum
  /-- Alle Zulassungsvoraussetzungen nach § 1 Abs 1 und § 2 RPG waren bei der Antragstellung erfüllt. -/
  voraussetzungen : Bool
  deriving Repr

/-- Die nötigen Monate bei Gericht oder Staatsanwaltschaft (§ 2 Abs 1, § 29 Abs 3, Art VII BGBl. I Nr. 39/2016). § 2 Abs 1 regelt, wann
    die Prüfung abgelegt werden kann: `pruefungstag` ist der Tag der Ablegung. Die Übergangsregeln knüpfen an den Antrag auf
    Gerichtspraxis. `none` für Prüfungen vor 2017 (frühere Fassungen nicht erfasst). -/
def gerichtMindestMonate (pruefungstag : Datum) (gp : Option GpAntrag) : Option Nat :=
  if Datum.lt pruefungstag ⟨2017, 1, 1⟩ then none
  else
    let beantragtBis (bis : Datum) : Bool :=
      match gp with
      | some g => g.voraussetzungen && Datum.le g.tag bis
      | none => false
    if beantragtBis ⟨2016, 12, 31⟩ then some 5
    else if Datum.lt pruefungstag ⟨2025, 7, 1⟩ then some 7
    else if beantragtBis ⟨2025, 6, 30⟩ then some 7
    else some 5

/-- Die praktische Verwendung in Monaten samt den weiteren Voraussetzungen des § 2. -/
structure Verwendung where
  /-- Studium des österreichischen Rechts abgeschlossen (§ 3 RAO). -/
  studium : Bool
  /-- Teilnahme an den verbindlichen Ausbildungsveranstaltungen (§ 2 Abs 2). -/
  ausbildungsveranstaltungen : Bool
  /-- Praktische Verwendung insgesamt. -/
  gesamtMonate : Nat
  /-- Davon bei Gericht oder Staatsanwaltschaft. -/
  gerichtMonate : Nat
  /-- Davon bei einem Rechtsanwalt. -/
  anwaltMonate : Nat
  deriving Repr

/-- § 2 Abs 1 und 2 RAPG mit `gerichtMin` Monaten bei Gericht: drei Jahre, ‚hievon‘ die Teile bei Gericht und beim Rechtsanwalt
    (die Teile liegen also in der Gesamtzeit). Notwendige Bedingungen; über die Zulassung entscheidet der Präses (§ 6 Abs 1). -/
def verwendungErfuellt (gerichtMin : Nat) (v : Verwendung) : Bool :=
  v.studium && v.ausbildungsveranstaltungen && decide (36 ≤ v.gesamtMonate) && decide (gerichtMin ≤ v.gerichtMonate) &&
    decide (24 ≤ v.anwaltMonate) && decide (v.gerichtMonate + v.anwaltMonate ≤ v.gesamtMonate)

/-- § 2 Abs 1 und 2 in der Fassung, die für eine Prüfung an diesem Tag gilt; `none` für Prüfungen vor 2017 und für Studien, die bis
    31. 8. 2009 begonnen wurden (`studiumBisAugust2009`; Art XVII § 6 BGBl. I Nr. 111/2007, frühere Fassung nicht gelesen). -/
def voraussetzungen (pruefungstag : Datum) (gp : Option GpAntrag) (studiumBisAugust2009 : Bool) (v : Verwendung) : Option Bool :=
  if studiumBisAugust2009 then none
  else (gerichtMindestMonate pruefungstag gp).map (verwendungErfuellt · v)

/-- **§ 29 Abs 3:** Bei einem Antrag auf Gerichtspraxis zwischen dem 1. 1. 2017 und dem 30. 6. 2025 (mit allen Voraussetzungen) sind es
    für jeden Prüfungstag ab 2017 sieben Monate. -/
theorem sieben_monate_bei_antrag_2017_bis_2025 (p g : Datum) (hp : Datum.lt p ⟨2017, 1, 1⟩ = false)
    (h1 : Datum.le g ⟨2016, 12, 31⟩ = false) (h2 : Datum.le g ⟨2025, 6, 30⟩ = true) :
    gerichtMindestMonate p (some ⟨g, true⟩) = some 7 := by
  unfold gerichtMindestMonate
  cases h7 : Datum.lt p ⟨2025, 7, 1⟩ <;> simp [hp, h1, h2]

example : gerichtMindestMonate ⟨2030, 1, 1⟩ (some ⟨⟨2020, 5, 5⟩, true⟩) = some 7 :=
  sieben_monate_bei_antrag_2017_bis_2025 _ _ (by decide) (by decide) (by decide)

/-- Ohne Antrag auf Gerichtspraxis, auf den eine Übergangsregel passt, sind es für Prüfungen vom 1. 1. 2017 bis 30. 6. 2025 sieben Monate,
    ab 1. 7. 2025 fünf. -/
theorem ohne_praxisantrag (a : Datum) (h : Datum.lt a ⟨2017, 1, 1⟩ = false) :
    gerichtMindestMonate a none = some (if Datum.lt a ⟨2025, 7, 1⟩ then 7 else 5) := by
  unfold gerichtMindestMonate
  cases h7 : Datum.lt a ⟨2025, 7, 1⟩ <;> simp [h]

example : gerichtMindestMonate ⟨2025, 7, 1⟩ none = some 5 ∧ gerichtMindestMonate ⟨2025, 6, 30⟩ none = some 7 ∧
    gerichtMindestMonate ⟨2016, 12, 31⟩ none = none := by decide

/-- **§ 29 Abs 3:** Wer die Gerichtspraxis zwischen 2017 und 30. 6. 2025 beantragt hat, braucht sieben Monate, auch bei einer
    Prüfung im Jahr 2027; wer sie bis 2016 beantragt hat, nur fünf (Art VII BGBl. I Nr. 39/2016). -/
theorem sieben_monate_fuer_alte_praxis :
    gerichtMindestMonate ⟨2027, 1, 15⟩ (some ⟨⟨2025, 6, 30⟩, true⟩) = some 7 ∧
      gerichtMindestMonate ⟨2027, 1, 15⟩ (some ⟨⟨2025, 7, 1⟩, true⟩) = some 5 ∧
      gerichtMindestMonate ⟨2027, 1, 15⟩ (some ⟨⟨2016, 12, 31⟩, true⟩) = some 5 ∧
      gerichtMindestMonate ⟨2027, 1, 15⟩ (some ⟨⟨2025, 6, 30⟩, false⟩) = some 5 := by decide

/-- Mehr Zeit beim Rechtsanwalt ersetzt die Zeit bei Gericht nie: fehlt Gerichtszeit, ist die Voraussetzung nicht erfüllt. -/
theorem anwalt_ersetzt_gericht_nicht (m : Nat) (v : Verwendung) (h : v.gerichtMonate < m) : verwendungErfuellt m v = false := by
  have : ¬ m ≤ v.gerichtMonate := by omega
  simp [verwendungErfuellt, this]

example : verwendungErfuellt 5 ⟨true, true, 60, 4, 56⟩ = false := anwalt_ersetzt_gericht_nicht 5 _ (by decide)
example : verwendungErfuellt 5 ⟨true, true, 36, 5, 24⟩ = true ∧ verwendungErfuellt 5 ⟨true, true, 35, 5, 24⟩ = false ∧
    verwendungErfuellt 5 ⟨true, true, 36, 5, 23⟩ = false ∧ verwendungErfuellt 5 ⟨true, true, 36, 32, 24⟩ = false ∧
    verwendungErfuellt 5 ⟨false, true, 36, 5, 24⟩ = false ∧ verwendungErfuellt 5 ⟨true, false, 36, 5, 24⟩ = false := by decide
example : voraussetzungen ⟨2027, 1, 15⟩ (some ⟨⟨2024, 1, 1⟩, true⟩) false ⟨true, true, 36, 6, 24⟩ = some false ∧
    voraussetzungen ⟨2027, 1, 15⟩ none false ⟨true, true, 36, 6, 24⟩ = some true ∧
    voraussetzungen ⟨2027, 1, 15⟩ none true ⟨true, true, 36, 6, 24⟩ = none := by decide

/-- § 6 Abs 2: der Antrag kann frühestens sechs Monate vor Erfüllung der zeitlichen Voraussetzungen gestellt werden. -/
def antragFruehGenug (antrag erfuellung : Datum) : Wertung :=
  if Datum.le erfuellung (Datum.plusMonate antrag 6) then .ja
  else if Datum.le (monateZurueck erfuellung 6) antrag then .offen
  else .nein

/-- Beispiele zu § 6 Abs 2: Zeiten schon erfüllt, genau sechs Monate voraus, ein Tag mehr, Monatsende. -/
example : antragFruehGenug ⟨2027, 1, 1⟩ ⟨2026, 12, 1⟩ = .ja ∧ antragFruehGenug ⟨2027, 1, 1⟩ ⟨2027, 7, 1⟩ = .ja ∧
    antragFruehGenug ⟨2027, 1, 1⟩ ⟨2027, 7, 2⟩ = .nein ∧ antragFruehGenug ⟨2027, 2, 28⟩ ⟨2027, 8, 31⟩ = .offen := by decide

/-! ## Termine (§§ 9, 18, 19 RAPG) -/

/-- § 9: Verständigung mindestens vier Wochen vor der schriftlichen Prüfung. -/
def schriftlichRechtzeitigVerstaendigt (verstaendigung termin : Datum) : Wertung :=
  mindestensVorher 28 verstaendigung termin

/-- § 19: der Zeitpunkt der mündlichen Prüfung ist mindestens zwei Wochen vorher bekanntzugeben. -/
def muendlichRechtzeitigBekanntgegeben (bekanntgabe termin : Datum) : Wertung :=
  mindestensVorher 14 bekanntgabe termin

/-- § 18 Abs 1 Satz 1 mit § 29 Abs 2: die mündliche Prüfung findet nicht vor Ablauf von drei Wochen nach der schriftlichen statt,
    für Anträge bis 31. 3. 2020 zwei Wochen. -/
def muendlicherAbstand (antrag schriftlich muendlich : Datum) : Wertung :=
  nachAblauf (Datum.plusTage schriftlich (if Datum.le antrag ⟨2020, 3, 31⟩ then 14 else 21)) muendlich

/-- § 18 Abs 1 Satz 2: höchstens zwei Prüfungswerber gemeinsam. -/
def gemeinsamZulaessig (anzahl : Nat) : Bool := decide (anzahl ≤ 2)

example : gemeinsamZulaessig 2 = true ∧ gemeinsamZulaessig 3 = false := by decide
example : schriftlichRechtzeitigVerstaendigt ⟨2027, 3, 1⟩ ⟨2027, 3, 30⟩ = .ja ∧
    schriftlichRechtzeitigVerstaendigt ⟨2027, 3, 2⟩ ⟨2027, 3, 30⟩ = .ja ∧
    schriftlichRechtzeitigVerstaendigt ⟨2027, 3, 3⟩ ⟨2027, 3, 30⟩ = .nein := by decide +kernel
/-- Der 28. Tag vor dem 28. März 2027 ist der 28. Februar, ein Sonntag: die Verständigung an diesem Tag ist offen. -/
example : schriftlichRechtzeitigVerstaendigt ⟨2027, 2, 28⟩ ⟨2027, 3, 28⟩ = .offen ∧
    schriftlichRechtzeitigVerstaendigt ⟨2027, 2, 27⟩ ⟨2027, 3, 28⟩ = .ja := by decide +kernel
example : muendlichRechtzeitigBekanntgegeben ⟨2027, 3, 16⟩ ⟨2027, 3, 30⟩ = .ja ∧
    muendlichRechtzeitigBekanntgegeben ⟨2027, 3, 17⟩ ⟨2027, 3, 30⟩ = .nein := by decide +kernel
example : muendlicherAbstand ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 21⟩ = .nein ∧
    muendlicherAbstand ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ = .offen ∧
    muendlicherAbstand ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 23⟩ = .ja ∧
    muendlicherAbstand ⟨2020, 3, 31⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .ja := by decide +kernel

/-! ## Verhinderung, Sperre und Abbruch (§ 10 RAPG) -/

/-- Folge eines nicht wahrgenommenen oder abgebrochenen Prüfungstermins. -/
inductive Folge where
  /-- Die Prüfung ist neu zu terminisieren. -/
  | neuTerminisieren
  /-- Die Prüfung ist insgesamt ‚nicht bestanden‘. -/
  | nichtBestanden
  /-- Neuer Antritt frühestens sechs Monate nach dem Termin. -/
  | sechsMonateSperre
  /-- Für Anträge bis 31. 7. 2026 regelte § 10 diese Folge nicht. -/
  | nichtGeregelt
  /-- Offen: ob das Ereignis unvorhergesehen oder unabwendbar war, ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

instance : WertungSchnittstelle.Verfeinerbar Folge := WertungSchnittstelle.Verfeinerbar.flach Folge.offen

/-- § 29 Abs 4: § 10 in der neuen Fassung gilt für Anträge nach dem 31. Juli 2026. -/
def neueFassung10 (antrag : Datum) : Bool := Datum.lt ⟨2026, 7, 31⟩ antrag

/-- § 10 Abs 3 Satz 1 und Abs 4 Satz 1: nicht wahrgenommener Termin. `grund`: ein bescheinigtes unvorhergesehenes oder
    unabwendbares Ereignis. -/
def nichtWahrgenommen (antrag : Datum) (grund : Wertung) : Folge :=
  if neueFassung10 antrag then
    match grund with
    | .ja => .neuTerminisieren
    | .nein => .sechsMonateSperre
    | .offen => .offen
  else .nichtGeregelt

/-- § 10 Abs 4 Satz 2: Abbruch einer begonnenen Prüfung. Mit Grund nennt das Gesetz keine eigene Folge; das Modell terminisiert neu
    (Lesart, Abs 3 Satz 1). -/
def abbruch (antrag : Datum) (grund : Wertung) : Folge :=
  if neueFassung10 antrag then
    match grund with
    | .ja => .neuTerminisieren
    | .nein => .nichtBestanden
    | .offen => .offen
  else .nichtGeregelt

/-- Für Anträge bis 31. 7. 2026 regelt § 10 weder Sperre noch Abbruch. -/
theorem vor_2026_nicht_geregelt (a : Datum) (g : Wertung) (h : neueFassung10 a = false) :
    nichtWahrgenommen a g = .nichtGeregelt ∧ abbruch a g = .nichtGeregelt := by
  simp [nichtWahrgenommen, abbruch, h]

example : nichtWahrgenommen ⟨2026, 7, 31⟩ .nein = .nichtGeregelt ∧ abbruch ⟨2026, 7, 31⟩ .nein = .nichtGeregelt :=
  vor_2026_nicht_geregelt _ _ (by decide)
example : nichtWahrgenommen ⟨2026, 8, 1⟩ .nein = .sechsMonateSperre ∧ abbruch ⟨2026, 8, 1⟩ .nein = .nichtBestanden ∧
    nichtWahrgenommen ⟨2026, 8, 1⟩ .ja = .neuTerminisieren ∧ abbruch ⟨2026, 8, 1⟩ .offen = .offen ∧
    abbruch ⟨2026, 8, 1⟩ .ja = .neuTerminisieren := by decide

/-- Die Folge eines nicht wahrgenommenen Termins ist in der Wertung monoton. -/
theorem nichtWahrgenommen_monoton (a : Datum) : WertungSchnittstelle.Monoton (nichtWahrgenommen a) := by
  intro x y h
  rcases h with h | h
  · subst h
    unfold nichtWahrgenommen
    by_cases hn : neueFassung10 a = true
    · simp only [hn, ite_true]; exact Or.inl rfl
    · simp only [hn]; exact Or.inr rfl
  · subst h; exact Or.inr rfl

/-- Die Folge eines Abbruchs ist in der Wertung monoton. -/
theorem abbruch_monoton (a : Datum) : WertungSchnittstelle.Monoton (abbruch a) := by
  intro x y h
  rcases h with h | h
  · subst h
    unfold abbruch
    by_cases hn : neueFassung10 a = true
    · simp only [hn, ite_true]; exact Or.inl rfl
    · simp only [hn]; exact Or.inr rfl
  · subst h; exact Or.inr rfl

/-- § 10 Abs 4 Satz 1: neuer Antritt frühestens sechs Monate nach dem unbesucht gebliebenen Termin. Am Tag sechs Monate danach
    selbst `offen` (Lesart, siehe Kopf). Nur für Anträge nach dem 31. 7. 2026, sonst `none`. -/
def antrittNachSperre (antrag termin antritt : Datum) : Option Wertung :=
  if neueFassung10 antrag then
    some (if Datum.lt antritt (Datum.plusMonate termin 6) then .nein
      else if antritt = Datum.plusMonate termin 6 then .offen else .ja)
  else none

example : antrittNachSperre ⟨2026, 8, 1⟩ ⟨2027, 3, 15⟩ ⟨2027, 9, 14⟩ = some .nein ∧
    antrittNachSperre ⟨2026, 8, 1⟩ ⟨2027, 3, 15⟩ ⟨2027, 9, 15⟩ = some .offen ∧
    antrittNachSperre ⟨2026, 8, 1⟩ ⟨2027, 3, 15⟩ ⟨2027, 9, 16⟩ = some .ja ∧
    antrittNachSperre ⟨2026, 7, 31⟩ ⟨2027, 3, 15⟩ ⟨2027, 9, 14⟩ = none := by decide

/-- § 10 Abs 3 Satz 2: Verneint der Präses das Ereignis, ist über Antrag des Prüfungswerbers mit Bescheid zu entscheiden. -/
def bescheidNoetig (antrag : Datum) (praesesVerneint antragDesWerbers : Bool) : Option Bool :=
  if neueFassung10 antrag then some (praesesVerneint && antragDesWerbers) else none

example : bescheidNoetig ⟨2026, 8, 1⟩ true true = some true ∧ bescheidNoetig ⟨2026, 8, 1⟩ true false = some false ∧
    bescheidNoetig ⟨2026, 8, 1⟩ false true = some false ∧ bescheidNoetig ⟨2026, 7, 31⟩ true true = none := by decide

/-- § 10 Abs 3 Satz 3: Nach einer Verhinderung zwischen schriftlich und mündlich ist die mündliche bis längstens zwei Jahre nach
    dem letzten schriftlichen Termin abzulegen, sonst auch die schriftliche neu. Am freien letzten Tag offen. -/
def muendlichNachVerhinderung (antrag letzteSchriftliche muendlich : Datum) : Option Wertung :=
  if neueFassung10 antrag then
    some (Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre letzteSchriftliche 2) muendlich)
  else none

example : muendlichNachVerhinderung ⟨2026, 8, 1⟩ ⟨2027, 4, 2⟩ ⟨2029, 4, 3⟩ = some .offen ∧
    muendlichNachVerhinderung ⟨2026, 8, 1⟩ ⟨2027, 4, 2⟩ ⟨2029, 4, 1⟩ = some .ja ∧
    muendlichNachVerhinderung ⟨2026, 8, 1⟩ ⟨2027, 4, 2⟩ ⟨2029, 4, 4⟩ = some .nein ∧
    muendlichNachVerhinderung ⟨2023, 1, 1⟩ ⟨2024, 4, 2⟩ ⟨2026, 5, 4⟩ = none := by decide +kernel

/-! ## Wiederholung (§§ 16, 25 RAPG) -/

/-- Wie ein Antritt ausgegangen ist, soweit es für die Zählung darauf ankommt. -/
inductive Antritt where
  /-- Beurteilt (bestanden oder nicht). -/
  | beurteilt
  /-- Nicht beurteilt oder für ungültig erklärt (unerlaubte Hilfsmittel, fremde Person, vorgetäuschte Leistung; § 16 Abs 2). -/
  | taeuschung
  /-- Nicht abgeschlossen, weil die mündliche nicht binnen zwei Jahren folgte (§ 10 Abs 3 Satz 3). -/
  | nichtAbgeschlossen
  deriving DecidableEq, Repr

/-- Ob ein Antritt auf die Gesamtzahl angerechnet wird (§ 16 Abs 2 Satz 2, § 10 Abs 3 Satz 3). -/
def Antritt.zaehlt : Antritt → Bool
  | .beurteilt => true
  | .taeuschung => true
  | .nichtAbgeschlossen => false

/-- Ob noch ein Antritt möglich ist, wenn höchstens `hoechstens` angerechnete Antritte erlaubt sind. -/
def nochEinAntritt (hoechstens : Nat) (bisher : List Antritt) : Bool :=
  decide ((bisher.filter Antritt.zaehlt).length < hoechstens)

/-- § 25 Abs 2: die Prüfung darf zweimal wiederholt werden, also höchstens drei angerechnete Antritte. `none`, wenn ein Antritt als
    nicht abgeschlossen nach § 10 Abs 3 Satz 3 angegeben ist, der Antrag aber unter die frühere Fassung fällt. -/
def weitererAntritt (antrag : Datum) (bisher : List Antritt) : Option Bool :=
  if !neueFassung10 antrag && bisher.contains .nichtAbgeschlossen then none else some (nochEinAntritt 3 bisher)

/-- Ein nicht abgeschlossener Antritt (zwei Jahre verstrichen) zählt nie mit. -/
theorem nicht_abgeschlossen_zaehlt_nicht (n : Nat) (bisher : List Antritt) :
    nochEinAntritt n (.nichtAbgeschlossen :: bisher) = nochEinAntritt n bisher := by
  simp [nochEinAntritt, Antritt.zaehlt]

example : nochEinAntritt 3 (.nichtAbgeschlossen :: [.beurteilt, .beurteilt]) = true := by
  rw [nicht_abgeschlossen_zaehlt_nicht]; decide
example : weitererAntritt ⟨2023, 1, 1⟩ [.beurteilt, .taeuschung] = some true ∧
    weitererAntritt ⟨2023, 1, 1⟩ [.beurteilt, .beurteilt, .taeuschung] = some false ∧
    weitererAntritt ⟨2026, 8, 1⟩ [.beurteilt, .beurteilt, .nichtAbgeschlossen] = some true ∧
    weitererAntritt ⟨2023, 1, 1⟩ [.beurteilt, .nichtAbgeschlossen] = none := by decide

/-- § 25 Abs 1: die Wartefrist, die der Senat bei Nichtbestehen zu bestimmen hat: wenigstens drei, höchstens zwölf Monate. -/
def wartefristZulaessig (monate : Nat) : Bool := decide (3 ≤ monate) && decide (monate ≤ 12)

example : wartefristZulaessig 3 = true ∧ wartefristZulaessig 12 = true ∧ wartefristZulaessig 2 = false ∧
    wartefristZulaessig 13 = false := by decide

/-- § 25 Abs 1 mit § 29 Abs 2: ob der Prüfungswerber nach einer am `pruefung` nicht bestandenen Prüfung mit `monate` Wartefrist wieder
    dran ist. Für Prüfungen ab 1. 4. 2020 zählt der Tag des Antritts, davor der Tag des Antrags auf Zulassung. -/
def wiederholungNachWartefrist (pruefung : Datum) (monate : Nat) (antrag antritt : Datum) : Wertung :=
  nachAblauf (Datum.plusMonate pruefung monate) (if Datum.lt ⟨2020, 3, 31⟩ pruefung then antritt else antrag)

/-- Für Prüfungen ab dem 1. 4. 2020: nach Ablauf der Wartefrist (und des freien Tages danach) steht sie dem Antritt nicht mehr entgegen. -/
theorem nach_wartefrist_ja (p : Datum) (m : Nat) (antrag antritt : Datum) (h1 : Datum.lt ⟨2020, 3, 31⟩ p = true)
    (h2 : Datum.lt antritt (Datum.plusMonate p m) = false)
    (h3 : Datum.lt (Fristende.fristendeAvg33 (Datum.plusMonate p m)) antritt = true) :
    wiederholungNachWartefrist p m antrag antritt = .ja := by
  simp [wiederholungNachWartefrist, h1, nachAblauf, h2, h3]

example : wiederholungNachWartefrist ⟨2027, 3, 1⟩ 3 ⟨2027, 3, 2⟩ ⟨2027, 7, 1⟩ = .ja :=
  nach_wartefrist_ja _ _ _ _ (by decide) (by decide) (by decide +kernel)
example : wiederholungNachWartefrist ⟨2027, 3, 1⟩ 3 ⟨2027, 3, 2⟩ ⟨2027, 5, 31⟩ = .nein ∧
    wiederholungNachWartefrist ⟨2027, 3, 1⟩ 3 ⟨2027, 3, 2⟩ ⟨2027, 6, 1⟩ = .offen ∧
    wiederholungNachWartefrist ⟨2020, 3, 31⟩ 3 ⟨2020, 6, 1⟩ ⟨2020, 8, 1⟩ = .nein ∧
    wiederholungNachWartefrist ⟨2020, 4, 1⟩ 3 ⟨2020, 6, 1⟩ ⟨2020, 8, 1⟩ = .ja := by decide +kernel

/-! ## Ergebnis und Abstimmung (§§ 23, 24 RAPG) -/

/-- Das Ergebnis der Prüfung (§ 23). -/
inductive Ergebnis where
  /-- Nicht bestanden. -/
  | nichtBestanden
  /-- Bestanden. -/
  | bestanden
  /-- Mit ‚sehr gut‘ (beträchtlich über dem Zweck). -/
  | sehrGut
  /-- Mit ‚ausgezeichnet‘ (außergewöhnlich über dem Zweck). -/
  | ausgezeichnet
  /-- Die Bewertung ist noch nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 23: ‚bestanden‘ oder ‚nicht bestanden‘, bei beträchtlich oder außergewöhnlich übersteigenden Kenntnissen ‚sehr gut‘ oder
    ‚ausgezeichnet‘ (außergewöhnlich geht vor, Lesart). -/
def ergebnis (bestanden : Bool) (betraechtlich aussergewoehnlich : Wertung) : Ergebnis :=
  if !bestanden then .nichtBestanden
  else match aussergewoehnlich with
    | .ja => .ausgezeichnet
    | .offen => .offen
    | .nein => match betraechtlich with
      | .ja => .sehrGut
      | .offen => .offen
      | .nein => .bestanden

instance : WertungSchnittstelle.Verfeinerbar Ergebnis := WertungSchnittstelle.Verfeinerbar.flach Ergebnis.offen

/-- Das Ergebnis ist in den beiden Wertungen monoton. -/
theorem ergebnis_monoton_rapg (b : Bool) :
    WertungSchnittstelle.Monoton (fun w : Wertung × Wertung => ergebnis b w.1 w.2) := by
  intro ⟨x1, x2⟩ ⟨y1, y2⟩ ⟨h1, h2⟩
  change Wertung.Verfeinert x1 y1 at h1
  change Wertung.Verfeinert x2 y2 at h2
  show ergebnis b x1 x2 = .offen ∨ ergebnis b x1 x2 = ergebnis b y1 y2
  rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2 <;> subst h1 <;> subst h2 <;>
    cases b <;> (first | exact Or.inr rfl | skip) <;>
    (try cases x2) <;> (try cases x1) <;> simp [ergebnis]

/-- Ausgewiesen (Entfaltung von `ergebnis`): ohne Bestehen gibt es keine höhere Bewertung. -/
theorem hoehere_bewertung_setzt_bestehen (b a : Wertung) : ergebnis false b a = .nichtBestanden := by
  simp [ergebnis]

example : ergebnis false .ja .ja = .nichtBestanden := hoehere_bewertung_setzt_bestehen _ _
example : ergebnis true .ja .nein = .sehrGut ∧ ergebnis true .nein .ja = .ausgezeichnet ∧ ergebnis true .nein .nein = .bestanden ∧
    ergebnis true .ja .offen = .offen ∧ ergebnis true .offen .nein = .offen := by decide

/-- § 24: Stimmenmehrheit, bei Gleichstand gibt die Stimme des Vorsitzenden den Ausschlag. -/
def senatBesteht (ja nein : Nat) (vorsitzJa : Bool) : Bool :=
  if nein < ja then true else if ja < nein then false else vorsitzJa

example : senatBesteht 2 2 true = true ∧ senatBesteht 2 2 false = false ∧ senatBesteht 3 1 false = true ∧
    senatBesteht 1 3 true = false := by decide

end AustrianLawLean.RAPG.Pruefung
