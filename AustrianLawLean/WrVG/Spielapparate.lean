import AustrianLawLean.WrVG.Verfahren

/-!
# Wiener Veranstaltungsgesetz 2020: Unterhaltungsspielapparate (§ 15)

Fassung: RIS, Landesrecht Wien, geltende Fassung vom 13. Dezember 2026, CC BY 4.0. Wiener Veranstaltungsgesetz 2020
(Wr. VG, Gesetzesnummer 20000607): § 15 (`LWI40017600`, ab 1. Juli 2025).

Zitate:
* **§ 15 Abs 1 Wr. VG:** „Unterhaltungsspielapparate sind Geräte und Spielapparate, die keine Vermögensleistung vorsehen und der
  bloßen Unterhaltung dienen. Darunter fällt auch der entgeltliche Betrieb von nicht als Glücksspielapparate zu beurteilenden
  Spielapparaten.“
* **§ 15 Abs 2 Satz 2 bis 4 Wr. VG:** „Pro Spiel dürfen der Einsatz den Betrag von 1 Euro und die Summe der in Aussicht gestellten
  vermögenswerten Leistungen 5 Euro oder eine bloße automatische Spielverlängerung bis zu fünf Freispielen nicht übersteigen. Geld
  oder Wertgutscheine als Vermögensleistung sind nicht erlaubt. Bei Unterhaltungsspielapparaten, die keine vermögenswerte
  Gegenleistung in Aussicht stellen, darf der Einsatz maximal 2 Euro pro Spiel betragen.“
* **§ 15 Abs 3 Satz 1 und 4 Wr. VG:** „Die Aufstellung und die Entfernung von Unterhaltungsspielapparaten sind der Behörde
  mindestens eine Woche vorher schriftlich anzuzeigen.“ und „Liegen die Voraussetzungen der Abs. 1 bis 3 nicht vor, hat die
  Behörde die Aufstellung des Apparates binnen einem Monat nach der Anzeige zu untersagen.“
* **§ 15 Abs 4 und 5 Wr. VG:** „(4) In jeder Betriebsstätte (Gewerbebetrieb, Veranstaltungsstätte, etc.) dürfen höchstens drei
  Unterhaltungsspielapparate aufgestellt werden. […] (5) In Betriebsstätten für den Betrieb von Unterhaltungsspielapparaten können
  auch mehr als drei Apparate aufgestellt werden, wenn 1. diese eine Nutzfläche von mindestens 400 Quadratmetern und höchstens
  1 000 Quadratmetern aufweisen, 2. pro Unterhaltungsspielapparat mindestens eine Fläche von fünf Quadratmetern zur Verfügung
  steht, 3. für die Personen in der Veranstaltungsstätte WC-Anlagen zur Verfügung stehen, 4. die Veranstaltungsstätte behördlich
  als geeignet festgestellt worden ist und 5. barrierefrei erreichbar ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), Landesrecht Wien, CC BY 4.0.

## Rechtsprechung

Abgefragt am 13. 12. 2026: `ris.py judikatur "Wr VeranstaltungsG 2020" --gericht Vwgh --text` (6 Rechtssätze, alle gelesen).
* **VwGH Ra 2021/02/0172** (9. 11. 2022, `ECLI:AT:VWGH:2022:RA2021020172.L03`; Normen § 15 Abs 1 Wr. VG): »Die gesetzliche Bestimmung
  des § 15 Abs. 1 Wiener Veranstaltungsgesetz 2020 gestattet den entgeltlichen Betrieb von nicht als Glücksspielapparate zu
  beurteilenden Spielapparaten unter zwei Voraussetzungen. Erstens darf der Einsatz pro Spiel den Betrag von einem Euro nicht
  übersteigen. Zweitens darf die in Aussicht gestellte Vermögensleistung in Form von Waren den Gegenwert von höchstens fünf Euro
  nicht übersteigen oder eine bloße automatische Spielverlängerung bis zu fünf Freispielen in Aussicht gestellt werden. Die
  Rechtsansicht, wonach das Inaussichtstellen eines Gewinnes in Form einer Ware im (Verkaufs)Wert von 24 Euro durch häufigeres
  Spielen, somit durch das Sammeln von vom Unterhaltungsspielapparat ausgegebenen Tickets, den Voraussetzungen des § 15 Abs. 1
  Wiener Veranstaltungsgesetz 2020 entspreche, erweist sich als unzutreffend. Eine derartige Ausgestaltung hätte nämlich eine
  Umgehung der normierten Wertgrenze von fünf Euro zur Folge […] Die ausgegebenen ‚Tickets‘, die gesammelt und in der Folge gegen
  Vermögensleistungen in Form von Waren eingetauscht werden können, sind daher als Wertgutscheine zu qualifizieren, die vom
  Anwendungsbereich des § 15 Abs. 1 Wiener Veranstaltungsgesetz 2020 explizit ausgenommen sind.« Der Rechtssatz (Normenkette § 15 Abs 1) nennt
  Einsatz- und Wertgrenze, die im Gesetz in Abs 2 stehen, und fügt die Auslegung hinzu (er erging zur Stammfassung, in der die Grenzen in § 15 Abs 1 standen, vgl. den Wortlaut in Ra 2023/02/0015;
  die Übertragung auf den heutigen Abs 2 ist eine Lesart): Ein Gewinn, der erst über gesammelte
  Tickets (Wertgutscheine) zu einer Ware im Wert von 24 Euro führt, umgeht die Wertgrenze. Das Modell führt diesen Weg als eigene
  Gewinnart (`Gewinn.ticketsGegenWare`) und behandelt ihn nach dem Satz des Rechtssatzes über die Tickets für jeden Warenwert als
  Wertgutschein.

## Befunde

* **Wie viele Geräte?** Bis zu drei Geräte überschreiten in keiner Betriebsstätte die Zahlengrenze (`drei_immer_zulaessig`, ausgewiesen). Mehr nur in Betriebsstätten für den Betrieb
  solcher Apparate, wenn alle Voraussetzungen des Abs 5 vorliegen (`mehr_als_drei_braucht_alle`); unter 400 m² bleibt es bei drei
  (`unter_400_hoechstens_drei`). In Volksbelustigungsorten gelten diese Grenzen nicht (§ 36 Abs 3,
  `volksbelustigungsort_ohne_grenze`, ausgewiesen). Aus 1 000 m² und
  5 m² je Gerät folgt im Modell eine Schranke von 200 (`hoechstens_zweihundert`).
* **Einsatz und Gewinn:** 1 Euro bei Gewinn, 2 Euro ohne Gewinn, je beidseitig (`grenze_einsatz`); Warenwert 5 Euro, fünf Freispiele
  (`grenze_gewinn`). Ob Freispiele allein den Einsatz bis 2 Euro erlauben, lässt der Text offen.
* **Tickets (Ra 2021/02/0172):** Ein Gewinn, der erst über gesammelte Tickets zu einer Ware führt, hält die Grenzen nie ein
  (`tickets_nie`, ausgewiesen), auch wenn dieselbe Ware unmittelbar ausgegeben die Grenzen einhielte (`tickets_statt_ware`; vorausgesetzt: kein
  Glücksspielapparat).

## Nicht modelliert

* **Altbestand (§ 47 Abs 9 Wr. VG; gelesen in der Gesamtfassung vom 20. 12. 2026):** Bis zu einer Verordnung nach § 36 Abs 1 gelten die in § 6
  Abs 2 Z 1 und 2 des Wiener Veranstaltungsgesetzes, LGBl. Nr. 12/1971 idF LGBl. Nr. 44/2019, genannten Gebiete als Volksbelustigungsorte.
  Ob ein Ort dazugehört, ist Eingabe; ob eine Verordnung nach § 36 Abs 1 erlassen ist, ist nicht geprüft.
* **Lesart (Gewinnarten):** Das Modell hat fünf Gewinnarten (keiner, Ware, Freispiele, Geld oder Wertgutschein, Tickets), die sich
  ausschließen; Waren und Freispiele zugleich nennt § 15 Abs 2 nicht. Ob ein Gerät ein Glücksspielapparat ist (dann gilt das
  Glücksspielgesetz), ob es eine Vermögensleistung vorsieht und die Zuordnung eines Gewinns zu einer Gewinnart sind Tat- und
  Wertungsfragen, die das Modell als Eingabe nimmt.
* **Lesart (Betriebsstätte):** Das Modell liest die fünf Bedingungen des Abs 5 als abschließend (Äquivalenz). Was eine Betriebsstätte
  „für den Betrieb von“ Spielapparaten ist und was nach Abs 4 als Betriebsstätte zählt, ist Eingabe.
* **Lesart (Freispiele über 1 Euro):** Für `offen` spricht Satz 4, dagegen Ra 2021/02/0172, der den Höchsteinsatz von 1 Euro auch für
  Freispiele nennt.
* § 36 Abs 2 (Höchsteinsatz bei Geschicklichkeitsspielen in Volksbelustigungsorten) ist nicht modelliert.
* **Lesart (Fläche pro Gerät):** „pro Unterhaltungsspielapparat mindestens eine Fläche von fünf Quadratmetern“ rechnet das Modell
  als Nutzfläche gleich oder größer 5 mal Gerätezahl (die Fläche muss nicht frei, nur vorhanden sein).
* Die Anzeige (Abs 3: Gutachten, Inhalt), die Kennzeichnung (Abs 2 Satz 1), die Ausnahme des Abs 6 (Kinderunterhaltungsapparate,
  rein mechanische Geräte, sportlicher Wettbewerb; dazu VwGH Ra 2023/02/0015, Entscheidungstext `ECLI:AT:VWGH:2025:RA2023020015.L00`: Eine Kindereisenbahn ist
  nicht schon deshalb ein Kinderunterhaltungsapparat, weil nur Kinder sie benutzen), die persönliche Bewilligung (§ 13) und die Strafen:
  Geräte, die § 15 Abs 1 und 2 nicht entsprechen, sind nach § 42 Z 4 verboten (§ 43 Abs 1 Z 8: bis 12 000 Euro, mindestens 1 200 Euro
  nach Abs 8; nicht modelliert), sonstige Übertretungen § 43 Abs 3 Z 4, siehe `WrVG.Betrieb`.

Keine Rechtsauskunft. Siehe README.
## Stichtag

`grenzenEingehalten` antwortet erst ab dem 1. Juli 2025 (Fassung der Novelle), `anzahlZulaessig` und `untersagungsEnde` ab dem
1. Dezember 2020 (`WrVG.Geltung`). Geräte nach § 15 Abs 6 (Kinder-, rein mechanische und Sportapparate) zählen weder für die Anzahl
noch für die Anzeige.
-/

-- Modultabelle: § 15 Wr. VG, VwGH Ra 2021/02/0172 | `grenzenEingehalten`, `anzahlZulaessig`, `mehr_als_drei_braucht_alle`, `tickets_statt_ware`

namespace AustrianLawLean.WrVG.Spielapparate

open Grundlagen Datum WrVG.Verfahren
open Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- Was ein Unterhaltungsspielapparat pro Spiel in Aussicht stellt (§ 15 Abs 2); die vier Arten schließen einander aus (Lesart,
    siehe Dateikopf). -/
inductive Gewinn where
  /-- keine vermögenswerte Gegenleistung -/
  | keiner
  /-- Waren, deren in Aussicht gestellte Summe `wertCent` Cent beträgt -/
  | ware (wertCent : Nat)
  /-- bloße automatische Spielverlängerung um `anzahl` Freispiele -/
  | freispiele (anzahl : Nat)
  /-- Geld oder Wertgutscheine als Vermögensleistung -/
  | geldOderWertgutschein
  /-- Tickets, die gesammelt gegen eine Ware im Wert von `wertCent` Cent eingetauscht werden können (Ra 2021/02/0172) -/
  | ticketsGegenWare (wertCent : Nat)
  deriving DecidableEq, Repr

/-- **§ 15 Abs 2 Satz 2 bis 4:** Halten Einsatz und Gewinn pro Spiel die Grenzen des Abs 2 ein (nicht: ist das Gerät zulässig)? Ohne
    Gewinn höchstens 2 Euro; mit Waren höchstens 1 Euro Einsatz und 5 Euro Warenwert; Geld oder Wertgutscheine nie. Bis zu fünf
    Freispiele bis 1 Euro Einsatz `ja`, mehr als fünf `nein`; zwischen 1 und 2 Euro `offen`, weil der Text nicht sagt, ob eine
    Spielverlängerung eine vermögenswerte Gegenleistung ist (Satz 4: ohne eine solche 2 Euro). Gesammelte Tickets sind nach Ra
    2021/02/0172 Wertgutscheine. -/
def grenzenRegel (einsatzCent : Nat) : Gewinn → Wertung
  | .keiner => ofBool (decide (einsatzCent ≤ 200))
  | .ware w => ofBool (decide (einsatzCent ≤ 100) && decide (w ≤ 500))
  | .freispiele n =>
    if 5 < n then .nein else if einsatzCent ≤ 100 then .ja else if einsatzCent ≤ 200 then .offen else .nein
  | .geldOderWertgutschein => .nein
  | .ticketsGegenWare _ => .nein

/-- Eine Betriebsstätte (Gewerbebetrieb, Veranstaltungsstätte und so weiter) mit den Tatsachen des § 15 Abs 5. -/
structure Betriebsstaette where
  /-- Nutzfläche in Quadratmetern (Abs 5 Z 1 und 2). -/
  nutzflaecheQm : Nat
  /-- Abs 5 Z 3: WC-Anlagen stehen zur Verfügung. -/
  wcAnlagen : Bool
  /-- Abs 5 Z 4: Die Veranstaltungsstätte wurde behördlich als geeignet festgestellt. -/
  alsGeeignetFestgestellt : Bool
  /-- Abs 5 Z 5: barrierefrei erreichbar. -/
  barrierefrei : Bool
  /-- Abs 5 Einleitung: eine Betriebsstätte „für den Betrieb von Unterhaltungsspielapparaten“ (nicht etwa ein Gasthaus). -/
  fuerSpielapparate : Bool
  /-- § 36 Abs 3: in einem Volksbelustigungsort; dort gelten § 15 Abs 4 und 5 nicht. -/
  imVolksbelustigungsort : Bool
  deriving DecidableEq, Repr

/-- **§ 15 Abs 4 und 5:** Dürfen `n` Unterhaltungsspielapparate aufgestellt werden? Höchstens drei immer; mehr als drei nur, wenn die
    Nutzfläche 400 bis 1 000 Quadratmeter beträgt, je Gerät mindestens 5 Quadratmeter zur Verfügung stehen, WC-Anlagen vorhanden sind,
    die Stätte als geeignet festgestellt und barrierefrei erreichbar ist, und nur in Betriebsstätten für den Betrieb solcher Apparate.
    In Volksbelustigungsorten gelten Abs 4 und 5 nicht (§ 36 Abs 3): dort begrenzen sie die Zahl nicht. -/
def anzahlRegel (s : Betriebsstaette) (n : Nat) : Bool :=
  s.imVolksbelustigungsort || decide (n ≤ 3) ||
    (s.fuerSpielapparate && decide (400 ≤ s.nutzflaecheQm) && decide (s.nutzflaecheQm ≤ 1000) && decide (5 * n ≤ s.nutzflaecheQm) &&
      s.wcAnlagen && s.alsGeeignetFestgestellt && s.barrierefrei)

/-- **§ 15 Abs 3 Satz 4:** Ende der Monatsfrist ab der Anzeige, in der die Behörde die Aufstellung untersagen muss, wenn die
    Voraussetzungen nicht vorliegen (Klemmregel; ob ein freier Tag verschiebt, ist offen, `WrVG.Verfahren.fristEnde`). -/
def untersagungsRegel (anzeige : Datum) : Fristende.Ende := fristEnde (plusMonate anzeige 1)

/-! ## Öffentliche Funktionen mit Stichtag -/

/-- **§ 15 Abs 2:** Grenzen pro Spiel am Tag `am`; vor dem 1. Juli 2025 keine Antwort (`offen`). -/
def grenzenEingehalten (am : Datum) (einsatzCent : Nat) (g : Gewinn) : Wertung :=
  if Geltung.seit2025 am then grenzenRegel einsatzCent g else .offen

/-- **§ 15 Abs 4 und 5:** Zulässige Anzahl am Tag `am`; vor dem 1. Dezember 2020 keine Antwort. -/
def anzahlZulaessig (am : Datum) (s : Betriebsstaette) (n : Nat) : Option Bool :=
  if Geltung.seit2020 am then some (anzahlRegel s n) else none

/-- **§ 15 Abs 3 Satz 4:** Ende der Untersagungsfrist bei einer Anzeige am Tag `anzeige`; vor dem 1. Dezember 2020 keine. -/
def untersagungsEnde (anzeige : Datum) : Option Fristende.Ende :=
  if Geltung.seit2020 anzeige then some (untersagungsRegel anzeige) else none

/-! ## Sätze -/

/-- **Satz (Abs 4):** Drei Geräte sind in jeder Betriebsstätte zulässig, auch ohne die Voraussetzungen des Abs 5. -/
theorem drei_immer_zulaessig (s : Betriebsstaette) (n : Nat) (h : n ≤ 3) : anzahlRegel s n = true := by
  unfold anzahlRegel
  simp [h]

/-- **Satz (Abs 5 Z 1):** Außerhalb von Volksbelustigungsorten sind es unter 400 Quadratmetern Nutzfläche höchstens drei Geräte. -/
theorem unter_400_hoechstens_drei (s : Betriebsstaette) (n : Nat) (hv : s.imVolksbelustigungsort = false) (hf : s.nutzflaecheQm < 400)
    (h : anzahlRegel s n = true) : n ≤ 3 := by
  unfold anzahlRegel at h
  rw [hv] at h
  simp only [Bool.false_or, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-- **Satz (Abs 5):** Außerhalb von Volksbelustigungsorten mehr als drei Geräte nur, wenn die Betriebsstätte dem Betrieb solcher Apparate
    dient und alle Voraussetzungen vorliegen. -/
theorem mehr_als_drei_braucht_alle (s : Betriebsstaette) (n : Nat) (hv : s.imVolksbelustigungsort = false)
    (h : anzahlRegel s n = true) (hn : 3 < n) :
    s.fuerSpielapparate = true ∧ 400 ≤ s.nutzflaecheQm ∧ s.nutzflaecheQm ≤ 1000 ∧ 5 * n ≤ s.nutzflaecheQm ∧ s.wcAnlagen = true ∧
    s.alsGeeignetFestgestellt = true ∧ s.barrierefrei = true := by
  unfold anzahlRegel at h
  rw [hv] at h
  simp only [Bool.false_or, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at h
  rcases h with h | ⟨⟨⟨⟨⟨⟨h0, h1⟩, h2⟩, h3⟩, h4⟩, h5⟩, h6⟩
  · omega
  · exact ⟨h0, h1, h2, h3, h4, h5, h6⟩

/-- **Satz (Abs 5 Z 1 und 2):** Außerhalb von Volksbelustigungsorten sind es im Modell höchstens 200 Geräte. Das ist eine Schranke aus
    1 000 Quadratmetern und fünf Quadratmetern je Gerät, keine Zahl des Gesetzes. -/
theorem hoechstens_zweihundert (s : Betriebsstaette) (n : Nat) (hv : s.imVolksbelustigungsort = false)
    (h : anzahlRegel s n = true) : n ≤ 200 := by
  unfold anzahlRegel at h
  rw [hv] at h
  simp only [Bool.false_or, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-- **Satz (§ 36 Abs 3):** In einem Volksbelustigungsort begrenzen § 15 Abs 4 und 5 die Zahl der Geräte nicht. -/
theorem volksbelustigungsort_ohne_grenze (s : Betriebsstaette) (n : Nat) (h : s.imVolksbelustigungsort = true) :
    anzahlRegel s n = true := by
  simp [anzahlRegel, h]

/-- **Satz (Wertgrenze):** Ein Warengewinn über 5 Euro (500 Cent) hält die Grenzen bei keinem Einsatz ein. -/
theorem ware_ueber_fuenf_euro_nie (einsatz w : Nat) (h : 500 < w) : grenzenRegel einsatz (.ware w) = .nein := by
  simp [grenzenRegel, ofBool, Nat.not_le.mpr h]

/-- **Rechtsprechungssatz (VwGH Ra 2021/02/0172, `ECLI:AT:VWGH:2022:RA2021020172.L03`):** Jede Ware, die unmittelbar ausgegeben die
    Grenzen einhält (Einsatz bis 1 Euro, Wert bis 5 Euro), hält sie über gesammelte Tickets nicht ein. Die Einordnung der Tickets als
    Wertgutschein steht im Rechtssatz, nicht im Gesetzeswortlaut. -/
theorem tickets_statt_ware (einsatz w : Nat) (he : einsatz ≤ 100) (hw : w ≤ 500) :
    grenzenRegel einsatz (.ware w) = .ja ∧ grenzenRegel einsatz (.ticketsGegenWare w) = .nein := by
  simp [grenzenRegel, ofBool, he, hw]

/-- Ausgewiesen (entfaltet die Definition): Über Tickets werden die Grenzen bei keinem Einsatz und keinem Warenwert eingehalten. -/
theorem tickets_nie (einsatz w : Nat) : grenzenRegel einsatz (.ticketsGegenWare w) = .nein := rfl

example : grenzenRegel 100 (.ware 500) = .ja ∧ grenzenRegel 100 (.ticketsGegenWare 500) = .nein :=
  tickets_statt_ware 100 500 (by decide) (by decide)

/-! ## Grenzen beidseitig -/

/-- § 15 Abs 2: Einsatz ohne Gewinn höchstens 2 Euro (200 Cent), mit Waren höchstens 1 Euro (100 Cent); Freispiele zwischen 1 und 2
    Euro offen. -/
theorem grenze_einsatz :
    grenzenRegel 200 .keiner = .ja ∧ grenzenRegel 201 .keiner = .nein ∧
    grenzenRegel 100 (.ware 500) = .ja ∧ grenzenRegel 101 (.ware 500) = .nein ∧
    grenzenRegel 100 (.freispiele 5) = .ja ∧ grenzenRegel 101 (.freispiele 5) = .offen ∧
    grenzenRegel 200 (.freispiele 5) = .offen ∧ grenzenRegel 201 (.freispiele 5) = .nein := by decide

/-- § 15 Abs 2: Warenwert höchstens 5 Euro (500 Cent) und höchstens fünf Freispiele. -/
theorem grenze_gewinn :
    grenzenRegel 100 (.ware 500) = .ja ∧ grenzenRegel 100 (.ware 501) = .nein ∧
    grenzenRegel 100 (.freispiele 5) = .ja ∧ grenzenRegel 100 (.freispiele 6) = .nein ∧
    grenzenRegel 100 .geldOderWertgutschein = .nein := by decide

/-- § 15 Abs 5 Z 1 und 2: Bei 399 Quadratmetern sind vier Geräte nicht zulässig, bei 400 schon, bei 1 000 sind 200 Geräte noch
    zulässig, bei 1 001 Quadratmetern vier nicht mehr; je Gerät 5 Quadratmeter: bei 400 Quadratmetern 80 Geräte, 81 nicht. -/
theorem grenze_flaeche :
    anzahlRegel ⟨399, true, true, true, true, false⟩ 4 = false ∧ anzahlRegel ⟨400, true, true, true, true, false⟩ 4 = true ∧
    anzahlRegel ⟨1000, true, true, true, true, false⟩ 200 = true ∧ anzahlRegel ⟨1000, true, true, true, true, false⟩ 201 = false ∧
    anzahlRegel ⟨1001, true, true, true, true, false⟩ 4 = false ∧
    anzahlRegel ⟨400, true, true, true, true, false⟩ 80 = true ∧ anzahlRegel ⟨400, true, true, true, true, false⟩ 81 = false := by decide

/-- § 15 Abs 4 und 5: Drei Geräte immer, vier brauchen jede der drei weiteren Voraussetzungen (WC, Eignung, Barrierefreiheit). -/
theorem grenze_anzahl_voraussetzungen :
    anzahlRegel ⟨500, false, false, false, true, false⟩ 3 = true ∧ anzahlRegel ⟨500, false, false, false, true, false⟩ 4 = false ∧
    anzahlRegel ⟨500, false, true, true, true, false⟩ 4 = false ∧ anzahlRegel ⟨500, true, false, true, true, false⟩ 4 = false ∧
    anzahlRegel ⟨500, true, true, false, true, false⟩ 4 = false ∧ anzahlRegel ⟨500, true, true, true, true, false⟩ 4 = true := by decide

/-! ## Nicht-Leerheit -/

/-- Beispiel (Ra 2021/02/0172): Eine Ware zu 5 Euro unmittelbar hält die Grenzen ein, über gesammelte Tickets nicht. -/
theorem ticket_gewinn :
    grenzenRegel 100 (.ware 500) = .ja ∧ grenzenRegel 100 (.ticketsGegenWare 500) = .nein ∧
    grenzenRegel 100 (.ticketsGegenWare 2400) = .nein := by decide

set_option maxRecDepth 100000 in
/-- Beispiel (§ 15 Abs 3): Anzeige am 31. 1. 2027; die Monatsfrist endet am Sonntag, 28. 2., oder am Montag, 1. 3. Eine Woche Vorlauf:
    Aufstellung am Montag, 8. 2. 2027, Anzeige am 1. 2. rechtzeitig; Aufstellung am 7. 2., Anzeige am 1. 2. verspätet. -/
theorem beispiel_untersagung :
    untersagungsRegel ⟨2027, 1, 31⟩ = .offen (toTag ⟨2027, 2, 28⟩) (toTag ⟨2027, 3, 1⟩) ∧
    rechtzeitigVorher vorlaufWoche ⟨2027, 2, 1⟩ ⟨2027, 2, 8⟩ = .ja ∧
    rechtzeitigVorher vorlaufWoche ⟨2027, 2, 1⟩ ⟨2027, 2, 7⟩ = .nein := by decide

set_option maxRecDepth 100000 in
/-- Beispiel (Stichtag): Vor dem 1. Juli 2025 keine Antwort zu den Grenzen pro Spiel, vor dem 1. Dezember 2020 keine zur Anzahl. -/
theorem beispiel_stichtag_spielapparate :
    grenzenEingehalten ⟨2025, 6, 30⟩ 100 .keiner = .offen ∧ grenzenEingehalten ⟨2025, 7, 1⟩ 100 .keiner = .ja ∧
    anzahlZulaessig ⟨2020, 11, 30⟩ ⟨500, true, true, true, true, false⟩ 4 = none ∧
    anzahlZulaessig ⟨2020, 12, 1⟩ ⟨500, true, true, true, true, false⟩ 4 = some true ∧
    untersagungsEnde ⟨2020, 11, 30⟩ = none ∧ (untersagungsEnde ⟨2027, 1, 31⟩).isSome = true := by decide

/-! ## Die allgemeinen Sätze an Daten -/

example : anzahlRegel ⟨100, false, false, false, true, false⟩ 2 = true := drei_immer_zulaessig _ _ (by decide)
example : (3 : Nat) ≤ 3 := unter_400_hoechstens_drei ⟨399, true, true, true, true, false⟩ 3 rfl (by decide) (by decide)
example : 5 * 80 ≤ 400 := (mehr_als_drei_braucht_alle ⟨400, true, true, true, true, false⟩ 80 rfl (by decide) (by decide)).2.2.2.1
example : (200 : Nat) ≤ 200 := hoechstens_zweihundert ⟨1000, true, true, true, true, false⟩ 200 rfl (by decide)
example : anzahlRegel ⟨50, false, false, false, false, true⟩ 7 = true := volksbelustigungsort_ohne_grenze _ _ rfl
example : anzahlRegel ⟨500, true, true, true, false, false⟩ 4 = false := by decide
example : grenzenRegel 50 (.ware 2400) = .nein := ware_ueber_fuenf_euro_nie _ _ (by decide)
example : grenzenRegel 10 (.ticketsGegenWare 100) = .nein := tickets_nie _ _

end AustrianLawLean.WrVG.Spielapparate
