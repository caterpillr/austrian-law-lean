import AustrianLawLean.KSchG.Ruecktritt
import AustrianLawLean.Grundlagen.Fristende

/-!
# Rücktritt nach §§ 3, 3a KSchG: das Fristende mit Kalender

Fassung: RIS, § 3 (`NOR40204682`) und § 3a (`NOR40204683`) KSchG (Gesetzesnummer `10002462`); Wortlaut im Kopf von
`KSchG/Ruecktritt.lean`, dazu § 3a Abs 5: „Für die Rücktrittserklärung gilt § 3 Abs. 4 sinngemäß.“ § 41a Abs 33 KSchG
(`NOR40280301`, abgerufen am 24. Dezember 2026): „§ 3 Abs. 1 und 3, § 3a Abs. 3 und 4 in der Fassung des Bundesgesetzes
BGBl. I Nr. 51/2018 treten mit 1. Jänner 2019 in Kraft und sind auf Verträge anzuwenden, die nach dem 31. Dezember 2018
geschlossen werden.“ Art 5 EuFrÜb und § 903 ABGB samt Rechtsprechung: `Grundlagen/Fristende.lean`.

`KSchG.Ruecktritt` rechnet Fristen in Tageszahlen ohne Wochentage. Dieses Modul rechnet sie mit Datum und Kalender: Die
Rücktrittserklärung ist vor Ablauf der Frist vorzunehmen (§ 3 Abs 4: „innerhalb der Frist abgesendet“), darum rückt ein Ende am
Samstag, Sonntag oder Feiertag auf den nächsten Werktag (`Regel.zivilrecht`, Art 5 EuFrÜb). Das ist eine **Anwendung** der
Rechtsprechung zu materiellrechtlichen Fristen des Privatrechts (OGH 7 Ob 157/07z, 1 Ob 55/13i; den Samstag nennt der OGH nur im
Grundsatz); eine Entscheidung zu §§ 3 oder 3a KSchG wurde nicht gefunden (RIS, OGH, 24. Dezember 2026, Abfragen nur der
Rechtssätze: Norm ‚KSchG §3‘ mit den Suchworten ‚Sonntag‘ und ‚Samstag‘ und Norm ‚KSchG §3a‘ mit dem Suchwort ‚Frist‘, je
0 Treffer). Am Karfreitag bleibt das Ende offen (Notifikation, siehe `Grundlagen/Fristende.lean`).

## Geltungsbeginn

Die Funktionen rechnen die Fassung BGBl. I Nr. 51/2018, also Verträge ab dem 1. Jänner 2019 (§ 41a Abs 33). Für frühere
Verträge geben sie `none`: Für sie galten andere Fassungen (bis 12. Juni 2014 etwa eine Woche statt 14 Tage), die hier nicht
gerechnet werden.

## Befunde

* **Ein Ende am Wochenende rückt (`samstag_ende`):** Urkunde am Samstag, 10. Juli 2027: Der 14. Tag ist Samstag, der 24. Juli.
  Wer die Erklärung am Montag, dem 26. Juli absendet, ist rechtzeitig, am Dienstag nicht.
* **Wer bis zum rechnerischen Ende beider Lesarten absendet, bleibt rechtzeitig (`rechnerisch_rechtzeitig`):** für jeden Kalender.
* **Die Fristen des § 3 und beide Fristen des § 3a rücken:** Bis zum Ende ist eine Handlung vorzunehmen (Art 5 EuFrÜb:
  „vor deren Ablauf eine Handlung vorzunehmen ist“ (`NOR12010626`), auch für den Samstag, den § 903 ABGB nicht nennt). Das gilt im Modell auch
  für die Grenze „spätestens einen Monat“: Das Erlöschen nach § 3a Abs 3 Satz 3 ist kein bloßer Zeitablauf, so wie bei
  § 5c Abs 5 VersVG in `VersVG/Beendigung.lean`. Auch das ist eine Anwendung.
* **„Innerhalb von zwölf Monaten“ (`nachholung_am_feiertag`):** Endet dieser Zeitraum an einem freien Tag, ordnet weder der
  Text noch eine gefundene Entscheidung an, ob die Urkunde am nächsten Werktag noch rechtzeitig nachgeholt ist; wo es darauf
  ankommt, ist das Ergebnis `offen`.
* **Reihenfolge ‚zwölf Monate und 14 Tage‘:** Das Modell entscheidet die Frage nicht (`Ruecktritt.LesartReihenfolge`): Gehen die
  beiden Lesarten auseinander, ist das Ergebnis offen. Das Wochenende kann den Unterschied aufheben (`lesarten_im_wochenende_gleich`)
  oder bestehen lassen (`lesarten_bleiben_verschieden`).
* **§ 3a: die Grenze „spätestens einen Monat“ am freien Tag (`monatsgrenze_am_wochenende`):** Endet der Monat am Sonntag,
  28. Februar 2027, genügt das Absenden am Montag, 1. März; am Dienstag ist es zu spät.
* **§ 3a: „einen Monat“ als Kalendermonat (`monat_ist_kalendermonat`):** Gezählt wird nach § 902 Abs 2 ABGB, nicht mit 30
  Tagen. Bei Erfüllung am 15. Jänner 2027 endet der Monat am 15. Februar, bei Erfüllung am 3. Februar 2027 am 3. März.

**Annahmen:** (1) Die Daten sind gültig; vor 2000 rechnet das Modell nicht (`zaehlbar`). (2) Der Tag der Ausfolgung der Urkunde und der Tag, an dem der
Umstand erkennbar wird, zählen nicht mit (§ 902 Abs 1 ABGB für Tagesfristen; die Woche und der Monat des § 3a enden nach
§ 902 Abs 2 mit demselben Ergebnis). (3) Der Tag der Erklärung ist der Tag der Absendung (§ 3 Abs 4, für
§ 3a über Abs 5).

## Nicht modelliert

* Ob ein Rücktrittsrecht besteht (`Ruecktritt.hatRuecktrittsrecht`, `Ruecktritt.hatRecht3a`); Hemmung der Frist; Zugang.
* Der Fall, dass das Ausbleiben der Umstände noch nicht erkennbar ist (§ 3a Abs 3): `erkennbar` ist ein Datum.
* Eine abweichende Vereinbarung zugunsten des Verbrauchers.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 3a KSchG mit Art 5 EuFrÜb: Rücktrittsfristen an freien Tagen, mit Kalender | `samstag_ende`, `rechnerisch_rechtzeitig`, `lesarten_bleiben_verschieden`, `monatsgrenze_am_wochenende`

namespace AustrianLawLean.KSchG.RuecktrittFristende

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende argKalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.KSchG.Ruecktritt (LesartReihenfolge langesEnde fristendeAbDatum)

/-! ## § 3: 14 Tage, zwölf Monate und 14 Tage -/

/-- Das rechnerische Ende nach § 3 Abs 1 Satz 3 und 4 (Tageszahl) ab dem Fristbeginn `a` (Vertragsabschluss, bei Waren die spätere
    Besitzerlangung), mit dem Tag `urkunde` der Ausfolgung, nach der Lesart `l` für „zwölf Monaten und 14 Tagen“. Ob die Urkunde
    „innerhalb von zwölf Monaten“ kam, hängt von der Lesart nicht ab. -/
def rechnerisch (l : LesartReihenfolge) (a : Datum) (urkunde : Option Datum) : Nat :=
  match urkunde with
  | none => langesEnde l a
  | some u => if u.toTag ≤ (Datum.plusMonate a 12).toTag then max u.toTag a.toTag + 14 else langesEnde l a

/-- Das Fristende mit Kalender `k`: das rechnerische Ende, verschoben nach der Regel `r` (hier: Art 5 EuFrÜb). -/
def fristende (k : Fristkalender) (l : LesartReihenfolge) (a : Datum) (urkunde : Option Datum)
    (r : Regel := Regel.zivilrecht) : Ende :=
  r.ende k (rechnerisch l a urkunde)

/-- Zwei Lesarten zusammen: stimmen sie überein, gilt ihr Ergebnis, sonst ist es offen. -/
def beide (x y : Wertung) : Wertung := if x = y then x else .offen

/-- § 41a Abs 33: Gilt für den am `stichtag` (Tag des Vertragsabschlusses) geschlossenen Vertrag die hier gerechnete Fassung? -/
def neueFassung (stichtag : Datum) : Bool := decide (2019 ≤ stichtag.jahr)

/-- Das Modell rechnet erst ab 2000 (freie Tage davor nicht belegt): Liegt ein angegebenes Datum davor, rechnet das Modell nicht. -/
def zaehlbar (daten : List (Option Datum)) : Bool := daten.all (fun d => d.all (fun x => decide (2000 ≤ x.jahr)))

/-- § 3 Abs 1 Satz 3 und 4: Ist es ein Kaufvertrag über Waren, und wann hat der Verbraucher den Besitz erlangt? -/
inductive Lieferung where
  /-- Kein Kaufvertrag über Waren (etwa eine Dienstleistung). -/
  | keineWare
  /-- Kauf von Waren, Besitz erlangt am Tag `tag`. -/
  | erhalten (tag : Datum)
  /-- Kauf von Waren, Besitz noch nicht erlangt: Die Frist läuft noch nicht. -/
  | ausstehend
  deriving DecidableEq, Repr

/-- Fristbeginn: frühestens der Vertragsabschluss, bei Waren die spätere Besitzerlangung; `none`: noch kein Fristbeginn. -/
def anker (vertrag : Datum) : Lieferung → Option Datum
  | .keineWare => some vertrag
  | .erhalten l => some (Datum.ofTag (max vertrag.toTag l.toTag))
  | .ausstehend => none

/-- Ist eine am Tag `t` abgesendete Erklärung bis zum Fristende rechtzeitig? Beide Lesarten der Reihenfolge werden gerechnet.
    Kommt die Urkunde nach dem rechnerischen Ende der zwölf Monate, aber noch bis zu dem nach `r` verschobenen Tag, so ist offen,
    ob sie „innerhalb von zwölf Monaten“ nachgeholt ist: Es wird auch mit der Nachholung (14 Tage ab Erhalt) gerechnet. -/
def gewahrt (k : Fristkalender) (a : Datum) (urkunde : Option Datum) (t : Datum) (r : Regel := Regel.zivilrecht) : Wertung :=
  let fest := beide ((fristende k .monateZuerst a urkunde r).rechtzeitig t.toTag)
    ((fristende k .tageZuerst a urkunde r).rechtzeitig t.toTag)
  match urkunde with
  | none => fest
  | some u =>
    if (Datum.plusMonate a 12).toTag < u.toTag ∧ u.toTag ≤ (r.ende k (Datum.plusMonate a 12).toTag).spaet then
      beide fest ((r.ende k (u.toTag + 14)).rechtzeitig t.toTag)
    else fest

/-- § 3 Abs 1 und 4: Ist eine am Tag `absendung` abgesendete Rücktrittserklärung rechtzeitig? `stichtag`: Vertragsabschluss;
    `lieferung`: Warenkauf und Besitzerlangung; `urkunde`: Ausfolgung der vollständigen Urkunde mit Belehrung. Ist die Ware noch
    nicht da, läuft keine Frist. `none`: Vertrag vor 2019 (oder Urkunde oder Absendung vor 2000), nicht gerechnet; ein Liefertag vor dem Vertrag zählt nicht. -/
def rechtzeitig (stichtag : Datum) (lieferung : Lieferung) (urkunde : Option Datum) (absendung : Datum)
    (k : Fristkalender := argKalender) (r : Regel := Regel.zivilrecht) : Option Wertung :=
  if neueFassung stichtag && zaehlbar [urkunde, some absendung] then
    some (match anker stichtag lieferung with
      | none => .ja
      | some a => gewahrt k a urkunde absendung r)
  else none

/-- Ausgewiesen: Die Lesart `monateZuerst` ist das rechnerische Ende von `Ruecktritt.fristendeAbDatum`. -/
theorem rechnerisch_monateZuerst (a : Datum) (u : Option Datum) :
    rechnerisch .monateZuerst a u = fristendeAbDatum a u := by
  cases u <;> rfl

/-- **Das Ende liegt nie vor dem rechnerischen Ende** (jeder Kalender, jede Lesart; ausgewiesen: aus `Fristende.ende_frueh_nie_frueher`). -/
theorem ruecktritt_ende_nie_frueher (k : Fristkalender) (l : LesartReihenfolge) (a : Datum) (u : Option Datum) (r : Regel) :
    rechnerisch l a u ≤ (fristende k l a u r).frueh :=
  Fristende.ende_frueh_nie_frueher _ _ _

/-- **Wer bis zum rechnerischen Ende beider Lesarten absendet, ist rechtzeitig**, in jedem Kalender und unter jeder Regel. -/
theorem rechnerisch_rechtzeitig (k : Fristkalender) (r : Regel) (a : Datum) (u : Option Datum) (t : Datum)
    (h1 : t.toTag ≤ rechnerisch .monateZuerst a u) (h2 : t.toTag ≤ rechnerisch .tageZuerst a u) :
    gewahrt k a u t r = .ja := by
  have e1 := Fristende.rechtzeitig_ja_wenn_le_frueh _ _ (Nat.le_trans h1 (ruecktritt_ende_nie_frueher k .monateZuerst a u r))
  have e2 := Fristende.rechtzeitig_ja_wenn_le_frueh _ _ (Nat.le_trans h2 (ruecktritt_ende_nie_frueher k .tageZuerst a u r))
  cases u with
  | none => simp [gewahrt, beide, e1, e2]
  | some u =>
    by_cases h : (Datum.plusMonate a 12).toTag < u.toTag ∧ u.toTag ≤ (r.ende k (Datum.plusMonate a 12).toTag).spaet
    · have hm : rechnerisch .monateZuerst a (some u) = (Datum.plusMonate a 12).toTag + 14 := by
        simp only [rechnerisch]
        rw [ite_eq_right (by omega)]
        rfl
      have e3 := Fristende.rechtzeitig_ja_wenn_le_frueh (r.ende k (u.toTag + 14)) t.toTag
        (Nat.le_trans (by omega : t.toTag ≤ u.toTag + 14) (Fristende.ende_frueh_nie_frueher _ _ _))
      simp [gewahrt, beide, e1, e2, e3, h]
    · simp [gewahrt, beide, e1, e2, h]

/-- Beispiel: Urkunde am 10. Juli 2027, abgesendet am 24. Juli 2027 (dem rechnerisch letzten Tag). -/
example : gewahrt argKalender ⟨2027, 7, 10⟩ (some ⟨2027, 7, 10⟩) ⟨2027, 7, 24⟩ = .ja :=
  rechnerisch_rechtzeitig _ _ _ _ _ (by decide +kernel) (by decide +kernel)

/-- **Geltungsbeginn, beidseitig:** Vertrag am 1. Jänner 2019 wird gerechnet, am 31. Dezember 2018 nicht. -/
theorem geltungsbeginn :
    rechtzeitig ⟨2019, 1, 1⟩ .keineWare (some ⟨2019, 1, 1⟩) ⟨2019, 1, 15⟩ = some .ja ∧
    rechtzeitig ⟨2018, 12, 31⟩ .keineWare (some ⟨2018, 12, 31⟩) ⟨2019, 1, 14⟩ = none ∧
    rechtzeitig ⟨2019, 1, 1⟩ .keineWare (some ⟨1999, 12, 31⟩) ⟨2019, 1, 15⟩ = none ∧
    rechtzeitig ⟨2019, 1, 1⟩ .keineWare (some ⟨2000, 1, 1⟩) ⟨2019, 1, 15⟩ = some .ja := by decide +kernel

/-- **Samstag, beidseitig:** Der 14. Tag nach Samstag, 10. Juli 2027 ist Samstag, der 24. Juli. Montag, 26. Juli ist rechtzeitig,
    Dienstag, 27. Juli nicht. Ohne Kalender (`Ruecktritt.fristendeAbDatum`) läge der Montag nach dem Ende. -/
theorem samstag_ende :
    rechtzeitig ⟨2027, 7, 10⟩ .keineWare (some ⟨2027, 7, 10⟩) ⟨2027, 7, 26⟩ = some .ja ∧
    rechtzeitig ⟨2027, 7, 10⟩ .keineWare (some ⟨2027, 7, 10⟩) ⟨2027, 7, 27⟩ = some .nein ∧
    fristendeAbDatum ⟨2027, 7, 10⟩ (some ⟨2027, 7, 10⟩) < (⟨2027, 7, 26⟩ : Datum).toTag := by decide +kernel

/-- **Werktag, beidseitig:** Urkunde am Montag, 12. Juli 2027: Montag, 26. Juli ist der letzte Tag. -/
theorem werktag_ende :
    rechtzeitig ⟨2027, 7, 12⟩ .keineWare (some ⟨2027, 7, 12⟩) ⟨2027, 7, 26⟩ = some .ja ∧
    rechtzeitig ⟨2027, 7, 12⟩ .keineWare (some ⟨2027, 7, 12⟩) ⟨2027, 7, 27⟩ = some .nein := by decide +kernel

/-- **Ware noch nicht geliefert** (ausgewiesen): Es läuft keine Frist, für jeden Tag (Vertrag ab 2019). -/
theorem ohne_lieferung_keine_frist (v t : Datum) (u : Option Datum) (k : Fristkalender) (h : neueFassung v = true)
    (hz : zaehlbar [u, some t] = true) : rechtzeitig v .ausstehend u t k = some .ja := by
  simp [rechtzeitig, anker, h, hz]

/-- Beispiel: Vertrag und Urkunde am 1. Juli 2027, Ware noch nicht da: am 1. September noch rechtzeitig. -/
example : rechtzeitig ⟨2027, 7, 1⟩ .ausstehend (some ⟨2027, 7, 1⟩) ⟨2027, 9, 1⟩ = some .ja :=
  ohne_lieferung_keine_frist _ _ _ _ (by decide +kernel) (by decide +kernel)

/-- **Ware später geliefert:** Vertrag am 1. Juli 2027 mit Urkunde, Besitz an der Ware am 12. Juli: Die Frist läuft ab der Lieferung. -/
theorem lieferung_entscheidet :
    rechtzeitig ⟨2027, 7, 1⟩ (.erhalten ⟨2027, 7, 12⟩) (some ⟨2027, 7, 1⟩) ⟨2027, 7, 26⟩ = some .ja ∧
    rechtzeitig ⟨2027, 7, 1⟩ (.erhalten ⟨2027, 7, 12⟩) (some ⟨2027, 7, 1⟩) ⟨2027, 7, 27⟩ = some .nein ∧
    rechtzeitig ⟨2027, 7, 1⟩ .keineWare (some ⟨2027, 7, 1⟩) ⟨2027, 7, 26⟩ = some .nein := by decide +kernel

/-- **Nachholung innerhalb der zwölf Monate:** Vertrag am 1. Juli 2027, Urkunde erst am 1. September: Die Frist endet 14 Tage
    nach dem Erhalt, am 15. September. -/
theorem nachholung_vierzehn_tage :
    rechtzeitig ⟨2027, 7, 1⟩ .keineWare (some ⟨2027, 9, 1⟩) ⟨2027, 9, 15⟩ = some .ja ∧
    rechtzeitig ⟨2027, 7, 1⟩ .keineWare (some ⟨2027, 9, 1⟩) ⟨2027, 9, 16⟩ = some .nein := by decide +kernel

/-- **Am Jahrestag und am Tag danach** (beides Werktage): Vertrag am 1. März 2027. Die Urkunde am 1. März 2028 ist noch nachgeholt
    (Ende 15. März). Am 2. März ist sie es nicht: Es bleibt beim 15. März, der 16. ist zu spät. -/
theorem nachholung_jahrestag_grenze :
    rechtzeitig ⟨2027, 3, 1⟩ .keineWare (some ⟨2028, 3, 1⟩) ⟨2028, 3, 15⟩ = some .ja ∧
    rechtzeitig ⟨2027, 3, 1⟩ .keineWare (some ⟨2028, 3, 1⟩) ⟨2028, 3, 16⟩ = some .nein ∧
    rechtzeitig ⟨2027, 3, 1⟩ .keineWare (some ⟨2028, 3, 2⟩) ⟨2028, 3, 15⟩ = some .ja ∧
    rechtzeitig ⟨2027, 3, 1⟩ .keineWare (some ⟨2028, 3, 2⟩) ⟨2028, 3, 16⟩ = some .nein := by decide +kernel

/-- **Die Lesart § 903 ABGB allein** (der Samstag ist dort nicht genannt): Das Ende am Samstag, 24. Juli 2027, rückt dann nicht. -/
theorem samstag_nach_abgb903 :
    rechtzeitig ⟨2027, 7, 10⟩ .keineWare (some ⟨2027, 7, 10⟩) ⟨2027, 7, 24⟩ argKalender .abgb903 = some .ja ∧
    rechtzeitig ⟨2027, 7, 10⟩ .keineWare (some ⟨2027, 7, 10⟩) ⟨2027, 7, 26⟩ argKalender .abgb903 = some .nein := by decide +kernel

/-- **Die zwölf Monate enden an einem Feiertag:** Vertrag am Montag, 26. Oktober 2026, Urkunde erst am 27. Oktober 2027, dem Tag
    nach dem Nationalfeiertag: Ob das noch „innerhalb von zwölf Monaten“ ist, bleibt offen. Bis 9. November ist die Absendung
    jedenfalls rechtzeitig, am 10. November offen, am 11. November zu spät. -/
theorem nachholung_am_feiertag :
    rechtzeitig ⟨2026, 10, 26⟩ .keineWare (some ⟨2027, 10, 27⟩) ⟨2027, 11, 9⟩ = some .ja ∧
    rechtzeitig ⟨2026, 10, 26⟩ .keineWare (some ⟨2027, 10, 27⟩) ⟨2027, 11, 10⟩ = some .offen ∧
    rechtzeitig ⟨2026, 10, 26⟩ .keineWare (some ⟨2027, 10, 27⟩) ⟨2027, 11, 11⟩ = some .nein := by decide +kernel

/-- **Karfreitag:** Urkunde am 12. März 2027: Der 14. Tag ist der Karfreitag, 26. März. Er selbst genügt; Dienstag, 30. März (nach
    Ostern) ist offen, Mittwoch, 31. März zu spät. -/
theorem karfreitag_ende :
    rechtzeitig ⟨2027, 3, 12⟩ .keineWare (some ⟨2027, 3, 12⟩) ⟨2027, 3, 26⟩ = some .ja ∧
    rechtzeitig ⟨2027, 3, 12⟩ .keineWare (some ⟨2027, 3, 12⟩) ⟨2027, 3, 30⟩ = some .offen ∧
    rechtzeitig ⟨2027, 3, 12⟩ .keineWare (some ⟨2027, 3, 12⟩) ⟨2027, 3, 31⟩ = some .nein := by decide +kernel

/-- **Ohne Urkunde:** Vertrag am 11. März 2027: Die lange Frist endet rechnerisch am Samstag, 25. März 2028, also am Montag, 27. März. -/
theorem lange_frist_samstag :
    rechtzeitig ⟨2027, 3, 11⟩ .keineWare none ⟨2028, 3, 27⟩ = some .ja ∧
    rechtzeitig ⟨2027, 3, 11⟩ .keineWare none ⟨2028, 3, 28⟩ = some .nein := by decide +kernel

/-- **Das Wochenende hebt den Unterschied der Lesarten auf:** Fristbeginn 17. Februar 2023: rechnerisch 2. März 2024 (Samstag) oder
    3. März 2024 (Sonntag), beide rücken auf Montag, 4. März. -/
theorem lesarten_im_wochenende_gleich :
    rechtzeitig ⟨2023, 2, 17⟩ .keineWare none ⟨2024, 3, 4⟩ = some .ja ∧
    rechtzeitig ⟨2023, 2, 17⟩ .keineWare none ⟨2024, 3, 5⟩ = some .nein := by decide +kernel

/-- **Der Unterschied der Lesarten bleibt:** Fristbeginn 15. Februar 2023: Donnerstag, 29. Februar 2024 oder Freitag, 1. März 2024.
    Am 1. März ist das Ergebnis offen. -/
theorem lesarten_bleiben_verschieden :
    rechtzeitig ⟨2023, 2, 15⟩ .keineWare none ⟨2024, 2, 29⟩ = some .ja ∧
    rechtzeitig ⟨2023, 2, 15⟩ .keineWare none ⟨2024, 3, 1⟩ = some .offen ∧
    rechtzeitig ⟨2023, 2, 15⟩ .keineWare none ⟨2024, 3, 2⟩ = some .nein := by decide +kernel

/-! ## § 3a Abs 3: eine Woche, spätestens ein Monat -/

/-- § 3a Abs 3 Satz 1 und 2: Ende der Wochenfrist ab dem Tag `beginn`, an dem das Ausbleiben erkennbar und die schriftliche Belehrung
    erhalten ist (der spätere der beiden Tage). -/
def wochenfrist (k : Fristkalender) (beginn : Datum) (r : Regel := Regel.zivilrecht) : Ende :=
  r.ende k (beginn.toTag + 7)

/-- § 3a Abs 3 Satz 3: „spätestens einen Monat nach“ der vollständigen Erfüllung (bei Bankverträgen über ein Jahr: nach dem
    Zustandekommen) am Tag `ab`, als Kalendermonat (§ 902 Abs 2 ABGB). Bis zum Ende ist eine Handlung vorzunehmen, das Erlöschen ist
    kein bloßer Zeitablauf; darum rückt ein freies Ende nach `r` (Art 5 EuFrÜb, **Anwendung**, wie § 5c Abs 5 VersVG). -/
def monatsgrenze (k : Fristkalender) (ab : Datum) (r : Regel := Regel.zivilrecht) : Ende :=
  r.ende k (Datum.plusMonate ab 1).toTag

/-- § 3a Abs 3: Ist der am Tag `absendung` erklärte Rücktritt rechtzeitig? `belehrt`: der Tag der schriftlichen Belehrung
    (`none`: nicht erhalten, die Woche läuft nicht). `monatAb`: der Tag, ab dem die Monatsgrenze läuft (`none`: sie läuft noch
    nicht). Ergebnis `none`: Vertrag vor 2019 (oder ein Datum vor 2000), nicht gerechnet. -/
def rechtzeitig3a (stichtag erkennbar : Datum) (belehrt monatAb : Option Datum) (absendung : Datum)
    (k : Fristkalender := argKalender) (r : Regel := Regel.zivilrecht) : Option Wertung :=
  if neueFassung stichtag && zaehlbar [some erkennbar, belehrt, monatAb, some absendung] then
    some (Wertung.und
      (match belehrt with
       | none => .ja
       | some b => (wochenfrist k (Datum.ofTag (max erkennbar.toTag b.toTag)) r).rechtzeitig absendung.toTag)
      (match monatAb with
       | none => .ja
       | some ab => (monatsgrenze k ab r).rechtzeitig absendung.toTag))
  else none

/-- **Ohne Belehrung und ohne laufende Monatsgrenze läuft keine Frist**, für jeden Tag (Vertrag ab 2019). Bei Bankverträgen über
    ein Jahr läuft die Monatsgrenze schon ab dem Zustandekommen (`monatAb` ist dann der Vertragstag). -/
theorem ohne_belehrung_ohne_erfuellung (v e t : Datum) (k : Fristkalender) (h : neueFassung v = true)
    (hz : zaehlbar [some e, none, none, some t] = true) : rechtzeitig3a v e none none t k = some .ja := by
  simp [rechtzeitig3a, h, hz, Wertung.und]

/-- Beispiel: Erkennbar am 1. März 2027, nie belehrt, nicht erfüllt: 2029 noch rechtzeitig. -/
example : rechtzeitig3a ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ none none ⟨2029, 1, 1⟩ = some .ja :=
  ohne_belehrung_ohne_erfuellung _ _ _ _ (by decide +kernel) (by decide +kernel)

/-- **Wochenfrist am Wochenende:** Erkennbar am Samstag, 3. Juli 2027, belehrt am selben Tag: Tag 7 ist Samstag, der 10. Juli; Montag,
    12. Juli genügt, Dienstag nicht. Kommt die Belehrung erst am 7. Juli, läuft die Woche ab dort. -/
theorem wochenfrist_samstag :
    rechtzeitig3a ⟨2027, 1, 1⟩ ⟨2027, 7, 3⟩ (some ⟨2027, 7, 3⟩) none ⟨2027, 7, 12⟩ = some .ja ∧
    rechtzeitig3a ⟨2027, 1, 1⟩ ⟨2027, 7, 3⟩ (some ⟨2027, 7, 3⟩) none ⟨2027, 7, 13⟩ = some .nein ∧
    rechtzeitig3a ⟨2027, 1, 1⟩ ⟨2027, 7, 3⟩ (some ⟨2027, 7, 7⟩) none ⟨2027, 7, 14⟩ = some .ja ∧
    rechtzeitig3a ⟨2027, 1, 1⟩ ⟨2027, 7, 3⟩ (some ⟨2027, 7, 7⟩) none ⟨2027, 7, 15⟩ = some .nein ∧
    rechtzeitig3a ⟨2018, 12, 31⟩ ⟨2027, 7, 3⟩ none none ⟨2027, 7, 3⟩ = none := by decide +kernel

/-- **Ein Monat ist ein Kalendermonat:** Erfüllt am 15. Jänner 2027: Montag, 15. Februar genügt, Dienstag nicht (30 Tage hätten
    schon am 14. geendet). Erfüllt am 3. Februar 2027: Mittwoch, 3. März genügt, Donnerstag nicht (30 Tage hätten bis 5. März
    gereicht). -/
theorem monat_ist_kalendermonat :
    rechtzeitig3a ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ none (some ⟨2027, 1, 15⟩) ⟨2027, 2, 15⟩ = some .ja ∧
    rechtzeitig3a ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ none (some ⟨2027, 1, 15⟩) ⟨2027, 2, 16⟩ = some .nein ∧
    rechtzeitig3a ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ none (some ⟨2027, 2, 3⟩) ⟨2027, 3, 3⟩ = some .ja ∧
    rechtzeitig3a ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ none (some ⟨2027, 2, 3⟩) ⟨2027, 3, 4⟩ = some .nein := by decide +kernel

/-- **Monatsgrenze am freien Tag:** Erfüllt am 31. Jänner 2027: Der Monat endet rechnerisch am Sonntag, 28. Februar (§ 902 Abs 2
    ABGB); Montag, 1. März genügt, Dienstag ist zu spät. Erfüllt am 26. Februar 2027: Der Monat endet am Karfreitag, dem 26. März;
    der Dienstag nach Ostern ist offen, der Mittwoch zu spät. -/
theorem monatsgrenze_am_wochenende :
    rechtzeitig3a ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ none (some ⟨2027, 1, 31⟩) ⟨2027, 3, 1⟩ = some .ja ∧
    rechtzeitig3a ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ none (some ⟨2027, 1, 31⟩) ⟨2027, 3, 2⟩ = some .nein ∧
    rechtzeitig3a ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ none (some ⟨2027, 2, 26⟩) ⟨2027, 3, 30⟩ = some .offen ∧
    rechtzeitig3a ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ none (some ⟨2027, 2, 26⟩) ⟨2027, 3, 31⟩ = some .nein := by decide +kernel

/-- **Die Monatsgrenze entscheidet:** Wer sie versäumt, ist auch bei laufender Woche zu spät. -/
theorem monatsgrenze_entscheidet (v e t : Datum) (b : Option Datum) (ab : Datum) (k : Fristkalender) (hv : neueFassung v = true)
    (hz : zaehlbar [some e, b, some ab, some t] = true) (h : (monatsgrenze k ab).rechtzeitig t.toTag = .nein) : rechtzeitig3a v e b (some ab) t k = some .nein := by
  have und_nein : ∀ x : Wertung, Wertung.und x .nein = .nein := by intro x; cases x <;> rfl
  simp [rechtzeitig3a, hv, hz, h, und_nein]

/-- Beispiel: Erfüllt am 15. Jänner 2027, belehrt erst am 14. Februar: Am 16. Februar läuft die Woche noch, der Monat ist vorbei. -/
example : rechtzeitig3a ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ (some ⟨2027, 2, 14⟩) (some ⟨2027, 1, 15⟩) ⟨2027, 2, 16⟩ = some .nein :=
  monatsgrenze_entscheidet _ _ _ _ _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- **Die Woche entscheidet:** Wer sie versäumt, ist auch vor dem Ende der Monatsgrenze zu spät. -/
theorem wochenfrist_entscheidet (v e t b : Datum) (ab : Option Datum) (k : Fristkalender) (hv : neueFassung v = true)
    (hz : zaehlbar [some e, some b, ab, some t] = true)
    (h : (wochenfrist k (Datum.ofTag (max e.toTag b.toTag))).rechtzeitig t.toTag = .nein) :
    rechtzeitig3a v e (some b) ab t k = some .nein := by
  have nein_und : ∀ x : Wertung, Wertung.und .nein x = .nein := by intro x; cases x <;> rfl
  simp [rechtzeitig3a, hv, hz, h, nein_und]

/-- Beispiel: Erkennbar und belehrt am 1. März 2027: Am 9. März ist die Woche vorbei. -/
example : rechtzeitig3a ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ (some ⟨2027, 3, 1⟩) none ⟨2027, 3, 9⟩ = some .nein :=
  wochenfrist_entscheidet _ _ _ _ _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel)

end AustrianLawLean.KSchG.RuecktrittFristende
