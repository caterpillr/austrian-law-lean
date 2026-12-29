import AustrianLawLean.BgldJagdG.Jagdkarte
import AustrianLawLean.Grundlagen.Fristende

/-!
# Burgenländisches Jagdgesetz 2017: Jagdprüfung (§ 63)

Fassung: RIS, Landesrecht Burgenland, Burgenländisches Jagdgesetz 2017, Gesetzesnummer 20001124, abgefragt am 29. Dezember 2026:
§ 63 (`LBG40026686`), § 64 (über `Jagdkarte`).

Zitate:
* **§ 63 Abs 1 Z 1:** „die das 16. Lebensjahr vollendet haben. Prüfungswerberinnen und Prüfungswerber vom vollendeten 16. bis zum
  vollendeten 18. Lebensjahr dürfen zur Prüfung nur zugelassen werden, wenn sie die Zustimmung der gesetzlichen Vertretung nachweisen;“
* **§ 63 Abs 1 Z 3:** „die eine Bestätigung über den Besuch eines Erste-Hilfe-Kurses vorlegen.“
* **§ 63 Abs 4:** „in einem 45 Minuten nicht übersteigenden mündlichen Teil der Prüfung“
* **§ 63 Abs 6:** „erst nach bestandenem mündlichen Teil der Prüfung“
* **§ 63 Abs 8:** „Die Wiederholung einer Prüfung ist frühestens nach drei Monaten und nur dreimal zulässig.“
* **§ 63 Abs 8:** „hat sich die Wiederholungsprüfung nur auf diesen Teil zu beschränken, wenn die Prüfung innerhalb eines Jahres
  wiederholt wird“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine Entscheidung zu § 63 gefunden (abgefragt am 29. Dezember 2026: VwGH und LVwG, Suche nach der Norm je 0 Treffer). Das
belegt nicht, dass es keine gibt.

## Befunde

* **Drei Wiederholungen (`nach_drei_wiederholungen_schluss`):** Eine vierte Wiederholung lässt Abs 8 nicht zu.
* **Nur der Schießteil:** Wer nur beim praktischen Teil durchgefallen ist, wiederholt bei Antritt innerhalb eines Jahres nur diesen.
  Für einen späteren Antritt sagt Abs 8 nichts Ausdrückliches; das Modell antwortet dort `offen`.
* **Fristenden:** Fällt der Tag drei Monate nach der letzten Prüfung auf ein Wochenende oder einen Feiertag, ist bis
  zum nächsten Werktag `offen`, ob § 33 Abs 2 AVG verschiebt.

## Lesarten

* § 63 Abs 1 Z 2 verweist auf die Verweigerungsgründe des § 64. Z 1 dieses Absatzes (es fehlen die Voraussetzungen des § 61) wird
  bei der Zulassung zur Prüfung nicht angewandt, weil § 61 die Prüfung selbst voraussetzt und erst für die Karte gilt.
* „frühestens nach drei Monaten“: Am Tag, der dem letzten Prüfungstag drei Monate später entspricht, läuft die Frist noch
  (Zählweise wie bei Monatsfristen), dort also `nein`.

## Geltungsbeginn

§ 63 gilt in der gerechneten Fassung seit 4. Juli 2024 (LGBl. Nr. 37/2024); die Fassung davor verlangte für die Zulassung auch die
waffenrechtliche Ausnahmebewilligung und wird nicht gerechnet. Eine Übergangsbestimmung für offene Ansuchen enthält § 171 nicht;
Prüfungen nach früheren Jagdgesetzen bleiben unberührt (§ 171 Abs 2). `zulassungAm` gibt für frühere Tage `none`.

## Nicht modelliert

* § 63 Abs 2 (Zuständigkeit), Abs 3 und 5 (Kommission, Einzelprüfungen), Abs 4 die Prüfungsgegenstände, Abs 10 (Verordnung: Gebühr,
  Unterlagen). Ob ein Verweigerungsgrund nach § 64 vorliegt, rechnet `Jagdkarte.verweigert`; § 171 (alte Prüfungen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 63 Burgenländisches Jagdgesetz 2017: Jagdprüfung: Zulassung ab 16, Erste Hilfe, Schießen erst nach dem mündlichen Teil, Wiederholung nach drei Monaten, höchstens dreimal | `nach_drei_wiederholungen_schluss`, `zulassung_unter_sechzehn_nein`

namespace AustrianLawLean.BgldJagdG.Jagdpruefung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.BgldJagdG.Jagdkarte (Bewerber verweigert)

/-- Tag, seit dem die hier gerechnete Regel gilt. -/
def geltungAb : Datum := ⟨2024, 7, 4⟩

/-- Gibt das Ergebnis nur für Tage ab `geltungAb` weiter; für frühere Tage `none`. -/
def amStichtag {α : Type} (stichtag : Datum) (x : α) : Option α := if Datum.le geltungAb stichtag then some x else none

/-- § 63 Abs 1 Z 3 und 4: die Nachweise, die zu den persönlichen Gründen dazukommen. -/
structure Nachweise where
  ersteHilfeKurs : Bool
  /-- Ausreichende Erste-Hilfe-Kenntnisse aus beruflicher Ausbildung nachgewiesen. -/
  ersteHilfeAusBeruf : Bool
  gebuehrEntrichtet : Bool

/-- § 63 Abs 1: Zulassung zur Jagdprüfung. Alter, Zustimmung und die Gründe des § 64 stehen in `b` (`Jagdkarte.verweigert`, ohne
    die Voraussetzungen des § 61, die erst für die Karte gelten). -/
def zulassung (b : Bewerber) (n : Nachweise) : Wertung :=
  Wertung.und (Wertung.ofBool ((n.ersteHilfeKurs || n.ersteHilfeAusBeruf) && n.gebuehrEntrichtet))
    (Wertung.nicht (verweigert b))

/-- `zulassung` zum Tag der Entscheidung über das Ansuchen. -/
def zulassungAm (tag : Datum) (b : Bewerber) (n : Nachweise) : Option Wertung := amStichtag tag (zulassung b n)

/-- § 63 Abs 4: Höchstdauer des mündlichen Teils in Minuten. -/
def muendlichHoechstensMinuten : Nat := 45

/-- § 63 Abs 6: Die Schießprüfung erst nach bestandenem mündlichen Teil und auf einer genehmigten Schießstätte. -/
def schiessenZulaessig (muendlichBestanden genehmigteStaette : Bool) : Bool := muendlichBestanden && genehmigteStaette

/-- § 63 Abs 7: „geeignet“ nur bei positiver Ablegung aller Teile. -/
def geeignet (muendlichAllePositiv praktischPositiv : Bool) : Bool := muendlichAllePositiv && praktischPositiv

/-- Die letzte nicht bestandene Prüfung. -/
structure Vorpruefung where
  tag : Datum
  /-- Bisher abgelegte Wiederholungen. -/
  wiederholungen : Nat
  /-- Nur im praktischen Teil nicht entsprochen. -/
  nurPraktisch : Bool
  /-- Ende einer von der Bezirksverwaltungsbehörde verlängerten Jahresfrist. -/
  verlaengertBis : Option Datum

/-- Die Tageszählung wird nur für Daten ab dem Jahr 2000 verwendet. -/
def zaehlbar (d : Datum) : Bool := decide (2000 ≤ d.jahr)

/-- Rechnerisches und nach § 33 Abs 2 AVG verschobenes Ende `n` Monate nach dem Tag. -/
def fristEnde (k : Fristkalender) (d : Datum) (n : Nat) : Datum × Ende :=
  let t := if zaehlbar d then Datum.plusMonate d n else d
  (t, Regel.avg33.ende k t.toTag)

/-- § 63 Abs 8 letzter Satz: Ist eine Wiederholung am Tag `termin` zulässig (höchstens dreimal, frühestens nach drei Monaten)?
    `none`: kein Kalendertag, ein Termin vor `geltungAb` oder nicht nach der letzten Prüfung; `offen`: Prüfung vor dem Jahr 2000. -/
def wiederholung (k : Fristkalender) (v : Vorpruefung) (termin : Datum) : Option Wertung :=
  if !termin.gueltig || !v.tag.gueltig || !Datum.le geltungAb termin || Datum.le termin v.tag then none
  else if 3 ≤ v.wiederholungen then some .nein
  else if !zaehlbar v.tag then some .offen
  else
    let (t, e) := fristEnde k v.tag 3
    if Datum.le termin t then some .nein
    else some (if e.spaet < termin.toTag then .ja else .offen)

/-- § 63 Abs 8: Beschränkt sich die Wiederholung auf den praktischen Teil? `ja` innerhalb eines Jahres oder der verlängerten
    Frist, wenn nur dieser Teil nicht entsprochen hat; danach `offen` (der Text schweigt); `nein`, wenn der mündliche Teil nicht
    entsprochen hat (voller Stoff). -/
def nurPraktischerTeil (v : Vorpruefung) (termin : Datum) : Option Wertung :=
  if !termin.gueltig || !v.tag.gueltig || !Datum.le geltungAb termin || Datum.le termin v.tag then none
  else if !v.nurPraktisch then some .nein
  else if Datum.le termin (Datum.plusMonate v.tag 12) ||
      (match v.verlaengertBis with | some b => Datum.le termin b | none => false) then some .ja
  else some .offen

/-- § 63 Abs 8: Nach drei Wiederholungen ist keine weitere zulässig. -/
theorem nach_drei_wiederholungen_schluss (k : Fristkalender) (v : Vorpruefung) (termin : Datum) (h : 3 ≤ v.wiederholungen)
    (w : Wertung) (hw : wiederholung k v termin = some w) : w = .nein := by
  unfold wiederholung at hw
  split at hw
  · cases hw
  · simp at hw; exact hw.symm

/-- § 63 Abs 1 Z 1: Unter 16 wird niemand zugelassen. -/
theorem zulassung_unter_sechzehn_nein (b : Bewerber) (n : Nachweise) (h : b.lebensjahre < 16) : zulassung b n = .nein := by
  have ha : Jagdkarte.altersgrund b = true := by
    unfold Jagdkarte.altersgrund Jagdkarte.altersgrenzeNie
    simp [h]
  have hv : verweigert b = .ja := by
    unfold verweigert
    simp [ha, Wertung.ofBool, Wertung.oder]
  unfold zulassung
  rw [hv]
  cases (n.ersteHilfeKurs || n.ersteHilfeAusBeruf) && n.gebuehrEntrichtet <;> rfl

/-- Muster: alle Nachweise. -/
def musterNachweise : Nachweise := ⟨true, false, true⟩

example : zulassung (Jagdkarte.beispiel 30) musterNachweise = .ja ∧
    zulassung (Jagdkarte.beispiel 16) musterNachweise = .nein ∧
    zulassung { Jagdkarte.beispiel 16 with zustimmungVertretung := true } musterNachweise = .ja ∧
    zulassung (Jagdkarte.beispiel 15) musterNachweise = .nein ∧
    zulassung (Jagdkarte.beispiel 30) ⟨false, false, true⟩ = .nein ∧
    zulassung (Jagdkarte.beispiel 30) ⟨false, true, true⟩ = .ja ∧
    zulassung (Jagdkarte.beispiel 30) ⟨true, false, false⟩ = .nein ∧
    zulassung { Jagdkarte.beispiel 30 with psychischKrank := .offen } musterNachweise = .offen := by decide

example : schiessenZulaessig true true = true ∧ schiessenZulaessig false true = false ∧ schiessenZulaessig true false = false ∧
    geeignet true true = true ∧ geeignet true false = false ∧ geeignet false true = false := by decide

/-- Muster: Prüfung am 15. März 2027 (Montag), noch keine Wiederholung, nur Schießteil. -/
def musterVorpruefung : Vorpruefung := ⟨⟨2027, 3, 15⟩, 0, true, none⟩

example : wiederholung argKalender musterVorpruefung ⟨2027, 6, 15⟩ = some .nein ∧
    wiederholung argKalender musterVorpruefung ⟨2027, 6, 16⟩ = some .ja ∧
    wiederholung argKalender musterVorpruefung ⟨2027, 3, 15⟩ = none ∧
    wiederholung argKalender { musterVorpruefung with wiederholungen := 2 } ⟨2027, 9, 1⟩ = some .ja ∧
    wiederholung argKalender { musterVorpruefung with wiederholungen := 3 } ⟨2027, 9, 1⟩ = some .nein := by decide +kernel

-- Der 13. Juni 2027 (drei Monate nach dem 13. März) ist ein Sonntag: Am 14. Juni ist offen, ab 15. Juni ja.
example : wiederholung argKalender { musterVorpruefung with tag := ⟨2027, 3, 13⟩ } ⟨2027, 6, 14⟩ = some .offen ∧
    wiederholung argKalender { musterVorpruefung with tag := ⟨2027, 3, 13⟩ } ⟨2027, 6, 15⟩ = some .ja := by decide +kernel

example : nurPraktischerTeil musterVorpruefung ⟨2028, 3, 15⟩ = some .ja ∧
    nurPraktischerTeil musterVorpruefung ⟨2028, 3, 16⟩ = some .offen ∧
    nurPraktischerTeil { musterVorpruefung with verlaengertBis := some ⟨2028, 6, 1⟩ } ⟨2028, 6, 1⟩ = some .ja ∧
    nurPraktischerTeil { musterVorpruefung with nurPraktisch := false } ⟨2027, 9, 1⟩ = some .nein := by decide +kernel

example : wiederholung argKalender ⟨⟨2019, 1, 10⟩, 0, true, none⟩ ⟨2019, 9, 1⟩ = none ∧
    nurPraktischerTeil ⟨⟨2019, 1, 10⟩, 0, true, some ⟨2020, 6, 1⟩⟩ ⟨2019, 9, 1⟩ = none ∧
    wiederholung argKalender musterVorpruefung ⟨2027, 13, 1⟩ = none := by decide +kernel

example : zulassungAm ⟨2024, 7, 3⟩ (Jagdkarte.beispiel 30) musterNachweise = none ∧
    zulassungAm ⟨2024, 7, 4⟩ (Jagdkarte.beispiel 30) musterNachweise = some .ja := by decide

end AustrianLawLean.BgldJagdG.Jagdpruefung
