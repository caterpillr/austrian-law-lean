import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Burgenländisches Kinderbildungs- und -betreuungsgesetz 2009: Besuchspflicht (§§ 16, 24)

Keine Rechtsauskunft. Siehe README.

Wortlaut aus dem RIS, Gesetzesnummer 20000713, Fassung ab 1. 10. 2024 (LBG40026986 zu § 24; LGBl. Nr. 7/2009, zuletzt
geändert durch LGBl. Nr. 60/2024), abgerufen am 25. 12. 2026, CC BY 4.0. Gekürzte Stellen sind mit „[…]“
markiert.

§ 24 Abs 4, Dokumentnummer LBG40026986: „Zum Besuch von Kinderbildungs- und -betreuungseinrichtungen sind jene Kinder mit
Hauptwohnsitz im Burgenland verpflichtet, die vor dem 1. September des jeweiligen Jahres das 5. Lebensjahr vollendet haben
und im Folgejahr schulpflichtig werden.“

§ 24 Abs 6, Dokumentnummer LBG40026986: „Von der Besuchspflicht ausgenommen sind auf Antrag der Eltern jene Kinder, 1. die
vorzeitig die Schule besuchen, […] 4. bei denen die Verpflichtung im Rahmen der häuslichen Erziehung bzw. durch eine
Tagesmutter oder einen Tagesvater erfolgt, […] 5. die Übungskindergärten und Übungshorte […] besuchen.“ (Z 2 und 3 nicht
abgedruckt: Behinderung, Entfernung.)

§ 24 Abs 7, Dokumentnummer LBG40026986: „Ein Antrag gemäß Abs. 6 setzt voraus, dass das Kind keiner Förderung in der
Bildungssprache Deutsch bedarf und dass die Erfüllung der Bildungsaufgaben und der Werteerziehung gewährleistet ist und ist
bis Ende Februar vor Beginn des Kindergartenjahres gemäß § 16 bei der Bezirksverwaltungsbehörde schriftlich zu stellen und
näher zu begründen.“

§ 24 Abs 7 Satz 2, Dokumentnummer LBG40026986: „In begründeten Fällen kann der Antrag gemäß Abs. 6 auch nach Ende Februar,
spätestens jedoch vor Beginn des Kindergartenjahres gemäß § 16, gestellt werden.“

§ 24 Abs 9, Dokumentnummer LBG40026986: „Der Rechtsträger hat den verpflichtenden Besuch der Kinderbildungs- und
-betreuungseinrichtung an mindestens vier Tagen pro Woche für mindestens 20 Stunden festzulegen.“

§ 16 Abs 1, Dokumentnummer LBG40026982: „Das Kindergartenjahr beginnt jeweils am ersten Montag im September und dauert bis
zum Beginn des nächsten Kindergartenjahres.“

## Geltungsbeginn

* § 24 Abs 4 hat in der Fassung LGBl. Nr. 70/2019 (LBG40021480, 1. 11. 2019 bis 11. 7. 2022) denselben Inhalt wie heute, mit dem
  Wort „Kinderbetreuungseinrichtungen“ statt „Kinderbildungs- und -betreuungseinrichtungen“. Zwischen 2022 und 2024 gibt es eine
  Änderung (LGBl. Nr. 55/2022, Abs 4 und 6) und eine weitere (LGBl. Nr. 60/2024), deren Wortlaut nicht verglichen ist.
* Modelliert ist die Fassung ab 1. 10. 2024 (LBG40026986) für Kindergartenjahre ab 2025/26 (2024/25 begann schon am
  2. 9. 2024); vorher gibt `pflichtigZum` `none`.

## Rechtsprechung

Abgefragt am 25. 12. 2026 (RIS, Gate): Norm „Kinderbildungs- und -betreuungsgesetz“, Justiz 0, Vwgh 0, Lvwg 2 Treffer,
beide zum OÖ KBBG (siehe `SbgKBBG/Besuchspflicht.lean`, Rubrik Rechtsprechung). Zu § 24 Burgenland keine Entscheidung im RIS
gefunden. Vfgh: 0 Treffer (Norm-Suche).

## Lesart

* **Schulpflicht im Folgejahr.** § 24 Abs 4 verlangt „im Folgejahr schulpflichtig werden“. Ob ein Kind schulpflichtig wird,
  richtet sich nach dem Schulpflichtgesetz, das in diesem Modul nicht gelesen ist. Das Modell nimmt es als Tatsache auf
  (`schulpflichtImFolgejahr`) und rechnet es nicht selbst aus.
* **Vollendung „vor dem 1. September“** heißt: bis Ablauf des 31. August (wie in `Grundlagen/Lebensalter.lean`).
* **Ausnahmen auf Antrag (Abs 6, Abs 7)** entscheidet die Bezirksverwaltungsbehörde „in Abwägung“ des Rechts des Kindes auf
  Bildung, der Interessen der Eltern und der Belastungen. Das ist eine Abwägung, kein Tatbestand. Das Modell führt die
  Ausnahme als Tatsache auf (`befreitNachAntrag`: Die Behörde hat entschieden, dass eine Ausnahme vorliegt).
* **Umfang.** Abs 9 nennt Mindestmaße („mindestens vier Tagen … mindestens 20 Stunden“). Das sind Untergrenzen (`umfangZulaessig`).
  Ob der Rechtsträger darüber hinaus festlegen darf, sagt der Text nicht; das Modell prüft nur die Untergrenze.
* **Antragsfrist „Ende Februar“** vor Beginn des Kindergartenjahres (erster Montag im September, § 16 Abs 1). Die
  Verschiebung auf einen Werktag ist nicht geregelt; das Modell verschiebt nicht.

## Befunde

* **Ein Tag entscheidet über das Jahr.** Ein Kind mit Geburt am 1. 9. 2020 hat das 5. Lebensjahr mit Ablauf des 31. 8. 2025
  vollendet und ist im Kindergartenjahr 2025 pflichtig (sofern schulpflichtig im Folgejahr); ein Kind mit Geburt am 2. 9. 2020
  erst am 1. 9. 2025 und ist deshalb erst im Kindergartenjahr 2026 pflichtig (Modell: `pflichtig k 2026`).
* **Im Burgenland gehört die Schulpflicht im Folgejahr zum Tatbestand.** Ein Kind mit Geburt am 15. 10. 2020 ist im
  Kindergartenjahr 2026/27 pflichtig, wenn es 2027 schulpflichtig wird (Eingabe, nicht gerechnet), nicht schon 2025/26.
  Salzburg und die Steiermark kennen dieses Merkmal nicht; ein Vergleich der Beginnjahre ist daher nur mit dieser Eingabe möglich.
* **Befreiung nach Abs 6 Z 1 bis 5 ist bewilligt oder nicht**; das Modell nimmt die Entscheidung als Tatsache, ohne die
  Abwägung nachzuvollziehen.

## Nicht modelliert

* § 24 Abs 1 (entfallen mit LGBl. Nr. 55/2022), Abs 2 und 5 (Aufzeichnungen, Gemeindeverzeichnis), Abs 3 (Freiwilligkeit),
  Abs 6 Z 2 und 3 (Behinderung, Entfernung) im Einzelnen, Abs 8 (Benachrichtigung der Gemeinde), Abs 10 (schulfreie Tage nach
  § 2 Schulzeitgesetz), Abs 11 (Aufforderung, Informationsgespräch, Fernbleiben).
* § 24 Abs 7 Satz 2 (späterer Antrag in begründeten Fällen, bis vor Beginn des Kindergartenjahres).
* § 16 Abs 2 und 3 (Schließtage, Ferienbetreuung) und die Folgen eines Verstoßes gegen die Besuchspflicht.
* Die Übergangsbestimmungen des Gesetzes (§ 35) betreffen den Stand von 2009 (Einrichtungen, die bei Inkrafttreten bestanden);
  nicht angewendet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 24 Abs 4, 6, 7, 9 BgldKBBG 2009 (Burgenland): Besuchspflicht für Kinder vor dem 1. 9. fünf Jahre alt und im Folgejahr schulpflichtig, Ausnahmen, Antragsfrist Ende Februar, Mindestumfang | `alter_erfuellt_gdw`, `bgld_grenze_1_september`

namespace AustrianLawLean.BgldKBBG.Besuchspflicht

open AustrianLawLean.Grundlagen

/-- Die Tatsachen, aus denen § 24 Abs 4 und 6 die Besuchspflicht ableiten. Jedes Feld ist Pflicht; es gibt bewusst keine
Voreinstellung. Das Feld `schulpflichtImFolgejahr` gilt für das Kindergartenjahr `j` des Aufrufs (Schulpflicht im Jahr `j + 1`);
bei einem anderen `j` ist es neu zu setzen. -/
structure Kind where
  /-- Hauptwohnsitz im Burgenland (§ 24 Abs 4). -/
  hauptwohnsitzBurgenland : Bool
  /-- Geburtstag des Kindes. -/
  geburt : Datum
  /-- Das Kind wird im Folgejahr schulpflichtig (§ 24 Abs 4; das Schulpflichtgesetz ist nicht gerechnet). -/
  schulpflichtImFolgejahr : Bool
  /-- Eine Ausnahme nach § 24 Abs 6 ist auf Antrag und nach der Abwägung der Behörde (Abs 7) gegeben. -/
  befreitNachAntrag : Bool

/-- § 16 Abs 1: das Kindergartenjahr beginnt am ersten Montag im September des Jahres `j`. Montag ist 0 (`Datum.wochentag`). -/
def kindergartenjahrBeginn (j : Nat) : Datum :=
  ⟨j, 9, 1 + (7 - Datum.wochentag ⟨j, 9, 1⟩) % 7⟩

/-- § 24 Abs 4 und 6 für das Kindergartenjahr `j`: Hauptwohnsitz im Burgenland, das 5. Lebensjahr vor dem 1. September `j`
vollendet (bis Ablauf des 31. August), Schulpflicht im Folgejahr, keine Ausnahme. -/
def pflichtig (k : Kind) (j : Nat) : Bool :=
  k.hauptwohnsitzBurgenland && Datum.vollendetBisAblauf k.geburt ⟨j, 8, 31⟩ 5 && k.schulpflichtImFolgejahr && !k.befreitNachAntrag

/-- Erste Fassung, die dieses Modell erfasst: § 24 in der Fassung ab 1. 10. 2024 (LBG40026986). Ältere Fassungen sind nur für
Abs 4 verglichen, nicht für Abs 9 und Abs 7; für Stichtage davor gibt es keine Aussage des Modells. -/
def fassungAb : Datum := ⟨2024, 10, 1⟩

/-- Die Besuchspflicht am Stichtag `stichtag` (der Tag, an dem die Frage beantwortet wird): vor `fassungAb` und für
Kindergartenjahre vor 2025 `none`, sonst `some (pflichtig k j)`. -/
def pflichtigZum (stichtag : Datum) (k : Kind) (j : Nat) : Option Bool :=
  if Datum.lt stichtag fassungAb || j < 2025 then none else some (pflichtig k j)

/-- § 24 Abs 9: der Rechtsträger legt mindestens vier Tage in der Woche und mindestens 20 Stunden fest. Die Mindestmaße
sind Untergrenzen; was darüber festgelegt wird, prüft das Modell nicht. -/
def umfangZulaessig (tage stunden : Nat) : Bool :=
  decide (4 ≤ tage ∧ 20 ≤ stunden)

/-- § 24 Abs 7 Satz 1, reguläre Frist (in begründeten Fällen auch später, Satz 2, nicht modelliert): Antrag „bis Ende Februar vor Beginn des Kindergartenjahres“, also der letzte Kalendertag des Februars des
Jahres `j` (ohne Verschiebung, siehe Kopf). -/
def antragsfrist (j : Nat) : Datum :=
  ⟨j, 2, Datum.tageImMonat j 2⟩

/-! ## Muster -/

/-- Muster: am 31. August 2020 geboren, Hauptwohnsitz im Burgenland, schulpflichtig im Folgejahr, keine Ausnahme. Ein Muster,
keine Feststellung über ein reales Kind. -/
def musterKind : Kind :=
  ⟨true, ⟨2020, 8, 31⟩, true, false⟩

/-- Muster: am 1. September 2020 geboren, sonst wie `musterKind`. -/
def musterKindErsterSeptember : Kind :=
  ⟨true, ⟨2020, 9, 1⟩, true, false⟩

/-- Muster: am 2. September 2020 geboren, sonst wie `musterKind`. -/
def musterKindZweiterSeptember : Kind :=
  ⟨true, ⟨2020, 9, 2⟩, true, false⟩

/-! ## Für alle Geburtstage -/

/-- Für jedes gültige Geburtsdatum: ‚vor dem 1. September `j` das 5. Lebensjahr vollendet‘ (§ 24 Abs 4) heißt, das Kind ist
spätestens am 1. September fünf Jahre vor `j` geboren. -/
theorem alter_erfuellt_gdw (g : Datum) (hg : g.gueltig = true) (j : Nat) :
    Datum.vollendetBisAblauf g ⟨j, 8, 31⟩ 5 = true ↔
      g.jahr + 5 < j ∨ (g.jahr + 5 = j ∧ (g.monat ≤ 8 ∨ (g.monat = 9 ∧ g.tag = 1))) := by
  simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at hg
  have hf : Datum.folgetag ⟨j, 8, 31⟩ = ⟨j, 9, 1⟩ := rfl
  have h1 : (min g.tag (Datum.tageImMonat (g.jahr + 5) g.monat) ≤ 1) ↔ g.tag = 1 := by
    have h28' : 28 ≤ Datum.tageImMonat (g.jahr + 5) g.monat := by
      have : g.monat = 1 ∨ g.monat = 2 ∨ g.monat = 3 ∨ g.monat = 4 ∨ g.monat = 5 ∨ g.monat = 6 ∨ g.monat = 7 ∨
          g.monat = 8 ∨ g.monat = 9 ∨ g.monat = 10 ∨ g.monat = 11 ∨ g.monat = 12 := by omega
      rcases this with h | h | h | h | h | h | h | h | h | h | h | h <;> rw [h] <;> simp only [Datum.tageImMonat] <;>
        (try split) <;> omega
    omega
  unfold Datum.vollendetBisAblauf Datum.geburtstag
  simp only [hf, Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
  omega

/-! ## Grenzen und Beispiele (Stichproben, keine allgemeinen Beweise) -/

/-- Die Grenze am 1. September (Vollendung mit Ablauf des Vortags des Geburtstags): Geburt am 1. 9. 2020 vollendet das
5. Lebensjahr mit Ablauf des 31. 8. 2025, also pflichtig im Kindergartenjahr 2025; Geburt am 2. 9. 2020 erst am 1. 9. 2025,
also erst 2026. -/
theorem bgld_grenze_1_september :
    pflichtig ⟨true, ⟨2020, 8, 31⟩, true, false⟩ 2025 = true ∧ pflichtig musterKind 2025 = true ∧ pflichtig musterKindErsterSeptember 2025 = true ∧
    pflichtig musterKindZweiterSeptember 2025 = false ∧ pflichtig musterKindZweiterSeptember 2026 = true := by
  decide

/-- Ohne Schulpflicht im Folgejahr keine Besuchspflicht, auch wenn das Alter stimmt. -/
theorem bgld_ohne_schulpflicht :
    pflichtig { musterKind with schulpflichtImFolgejahr := false } 2025 = false := by
  decide

/-- Eine bewilligte Ausnahme nach Abs 6 nimmt das Kind aus der Pflicht. -/
theorem bgld_ausnahme_befreit :
    pflichtig { musterKind with befreitNachAntrag := true } 2025 = false := by
  decide

/-- Das Kindergartenjahr 2025 beginnt am 1. September 2025 (Montag), 2026 am 7. September 2026. -/
theorem bgld_kindergartenjahr_beginn :
    kindergartenjahrBeginn 2025 = ⟨2025, 9, 1⟩ ∧ kindergartenjahrBeginn 2026 = ⟨2026, 9, 7⟩ := by
  decide

/-- Antragsfrist: Schaltjahr 2028 hat den 29. Februar, 2026 den 28. Februar. -/
theorem bgld_antragsfrist_schaltjahr :
    antragsfrist 2028 = ⟨2028, 2, 29⟩ ∧ antragsfrist 2026 = ⟨2026, 2, 28⟩ := by
  decide

/-- Umfang: vier Tage mit 20 Stunden genügen, drei Tage oder 19 Stunden nicht. -/
theorem bgld_umfang_grenzen :
    umfangZulaessig 4 20 = true ∧ umfangZulaessig 3 20 = false ∧ umfangZulaessig 4 19 = false := by
  decide

/-! ## Sätze -/

/-- Vor dem 1. 10. 2024 gibt das Modell keine Aussage (`pflichtigZum`); danach gilt `pflichtig`. -/
theorem bgld_stichtag_vor_fassung :
    pflichtigZum ⟨2024, 9, 30⟩ musterKind 2025 = none ∧ pflichtigZum ⟨2025, 1, 1⟩ musterKind 2025 = some true ∧
    pflichtigZum ⟨2026, 12, 25⟩ musterKind 2024 = none := by
  decide

/-- Eine bewilligte Ausnahme nach § 24 Abs 6 nimmt das Kind in jedem Kindergartenjahr aus der Pflicht (ausgewiesen: folgt aus
der Definition von `pflichtig`). -/
theorem ausnahme_nie_pflichtig (k : Kind) (j : Nat) (h : k.befreitNachAntrag = true) :
    pflichtig k j = false := by
  unfold pflichtig
  simp [h]

end AustrianLawLean.BgldKBBG.Besuchspflicht
