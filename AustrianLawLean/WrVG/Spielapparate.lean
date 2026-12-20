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
  Einsatz- und Wertgrenze, die im Gesetz in Abs 2 stehen, und fügt die Auslegung hinzu: Ein Gewinn, der erst über gesammelte
  Tickets (Wertgutscheine) zu einer Ware im Wert von 24 Euro führt, umgeht die Wertgrenze. Das Modell kennt kein Gerät, sondern nur die Gewinnart; die Einordnung der Tickets als Wertgutschein (`Gewinn.geldOderWertgutschein`)
  ist Eingabe, nach dem Rechtssatz zu treffen. `ticket_gewinn_unzulaessig` zeigt nur die Folge nach Abs 2 für beide Einordnungen (Anwendung).

## Befunde

* **Wie viele Geräte höchstens?** Nach Abs 5 hängt die Zahl der Geräte von der Fläche ab: Bei höchstens 1 000 m² sind es höchstens 200
  (`hoechstens_zweihundert`: für jede Fläche und jede Zahl, die das Modell zulässt). Unter 400 m² bleibt es bei drei
  (`unter_400_hoechstens_drei`); drei Geräte sind in jeder Betriebsstätte zulässig, mehr nur bei allen fünf Voraussetzungen
  (`drei_immer_zulaessig`).
* **Einsatzgrenzen:** 1 Euro bei Gewinn, 2 Euro ohne Gewinn, je beidseitig (`grenze_einsatz`); die Wertgrenze von 5 Euro und die
  Grenze von fünf Freispielen ebenso (`grenze_gewinn`).
* **Praxisfall (Ra 2021/02/0172, Anwendung):** Ist der Gewinn eine Ware zu 24 Euro über gesammelte Tickets, ist er im Modell unzulässig, gleich ob
  als Ware oder als Wertgutschein gerechnet (`ticket_gewinn_unzulaessig`; vorausgesetzt: kein Glücksspielapparat).

## Nicht modelliert

* **Lesart (Gewinnarten):** Das Modell hat vier Gewinnarten (keiner, Ware, Freispiele, Geld oder Wertgutschein), die sich
  ausschließen; Waren und Freispiele zugleich nennt § 15 Abs 2 nicht. Ob ein Gerät ein Glücksspielapparat ist (dann gilt das
  Glücksspielgesetz), ob es eine Vermögensleistung vorsieht und die Zuordnung eines Gewinns zu einer Gewinnart sind Tat- und
  Wertungsfragen, die das Modell als Eingabe nimmt.
* **Lesart (Betriebsstätte):** Das Modell wendet Abs 5 auf jede Betriebsstätte an, nicht nur auf solche „für den Betrieb von“ Spielapparaten, und liest die fünf Bedingungen als abschließend (Äquivalenz).
* **Lesart (Fläche pro Gerät):** „pro Unterhaltungsspielapparat mindestens eine Fläche von fünf Quadratmetern“ rechnet das Modell
  als Nutzfläche gleich oder größer 5 mal Gerätezahl (die Fläche muss nicht frei, nur vorhanden sein).
* Die Anzeige (Abs 3: Gutachten, Inhalt), die Kennzeichnung (Abs 2 Satz 1), die Ausnahme des Abs 6 (Kinderunterhaltungsapparate,
  rein mechanische Geräte, sportlicher Wettbewerb; dazu VwGH Ra 2023/02/0015, Entscheidungstext `ECLI:AT:VWGH:2025:RA2023020015.L00`: Eine Kindereisenbahn ist
  nicht schon deshalb ein Kinderunterhaltungsapparat, weil nur Kinder sie benutzen), die persönliche Bewilligung (§ 13) und die Strafen
  (§ 43 Abs 3 Z 4, siehe `WrVG.Betrieb`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 15 Wr. VG, VwGH Ra 2021/02/0172 | `einsatzZulaessig`, `anzahlZulaessig`, `hoechstens_zweihundert`

namespace AustrianLawLean.WrVG.Spielapparate

open Grundlagen Datum WrVG.Verfahren

/-- Was ein Unterhaltungsspielapparat pro Spiel in Aussicht stellt (§ 15 Abs 2); die vier Arten schließen einander aus (Lesart,
    siehe Dateikopf). -/
inductive Gewinn where
  /-- keine vermögenswerte Gegenleistung -/
  | keiner
  /-- Waren, deren in Aussicht gestellte Summe `wertCent` Cent beträgt -/
  | ware (wertCent : Nat)
  /-- bloße automatische Spielverlängerung um `anzahl` Freispiele -/
  | freispiele (anzahl : Nat)
  /-- Geld oder Wertgutscheine als Vermögensleistung (auch gesammelte Tickets, Ra 2021/02/0172) -/
  | geldOderWertgutschein
  deriving DecidableEq, Repr

/-- **§ 15 Abs 2 Satz 2 bis 4:** Sind Einsatz und Gewinn pro Spiel zulässig? Ohne Gewinn höchstens 2 Euro, mit Waren höchstens
    1 Euro Einsatz und 5 Euro Warenwert, mit Freispielen höchstens 1 Euro Einsatz und fünf Freispiele; Geld oder Wertgutscheine nie. -/
def einsatzZulaessig (einsatzCent : Nat) : Gewinn → Bool
  | .keiner => decide (einsatzCent ≤ 200)
  | .ware w => decide (einsatzCent ≤ 100) && decide (w ≤ 500)
  | .freispiele n => decide (einsatzCent ≤ 100) && decide (n ≤ 5)
  | .geldOderWertgutschein => false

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
  deriving DecidableEq, Repr

/-- **§ 15 Abs 4 und 5:** Dürfen `n` Unterhaltungsspielapparate aufgestellt werden? Höchstens drei immer; mehr als drei nur, wenn die
    Nutzfläche 400 bis 1 000 Quadratmeter beträgt, je Gerät mindestens 5 Quadratmeter zur Verfügung stehen, WC-Anlagen vorhanden sind,
    die Stätte als geeignet festgestellt und barrierefrei erreichbar ist. -/
def anzahlZulaessig (s : Betriebsstaette) (n : Nat) : Bool :=
  decide (n ≤ 3) ||
    (decide (400 ≤ s.nutzflaecheQm) && decide (s.nutzflaecheQm ≤ 1000) && decide (5 * n ≤ s.nutzflaecheQm) &&
      s.wcAnlagen && s.alsGeeignetFestgestellt && s.barrierefrei)

/-- **§ 15 Abs 3 Satz 4:** Letzter Tag, an dem die Behörde die Aufstellung untersagen muss, wenn die Voraussetzungen nicht vorliegen:
    ein Monat nach der Anzeige (Klemmregel, ohne Ausgleich eines freien Tages; siehe `WrVG.Verfahren`). -/
def untersagungsEnde (anzeige : Datum) : Datum := plusMonate anzeige 1

/-! ## Sätze -/

/-- **Satz (Abs 4):** Drei Geräte sind in jeder Betriebsstätte zulässig, auch ohne die Voraussetzungen des Abs 5. -/
theorem drei_immer_zulaessig (s : Betriebsstaette) (n : Nat) (h : n ≤ 3) : anzahlZulaessig s n = true := by
  unfold anzahlZulaessig
  simp [h]

/-- **Satz (Abs 5 Z 1):** Unter 400 Quadratmetern Nutzfläche sind es höchstens drei Geräte. -/
theorem unter_400_hoechstens_drei (s : Betriebsstaette) (n : Nat) (hf : s.nutzflaecheQm < 400)
    (h : anzahlZulaessig s n = true) : n ≤ 3 := by
  unfold anzahlZulaessig at h
  simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-- **Satz (Abs 5 Z 1 und 2):** Für jede Betriebsstätte und jede Gerätezahl, die das Modell zulässt, gilt: höchstens 200 Geräte
    (mehr als drei nur bei höchstens 1 000 Quadratmetern und fünf Quadratmetern je Gerät). -/
theorem hoechstens_zweihundert (s : Betriebsstaette) (n : Nat) (h : anzahlZulaessig s n = true) : n ≤ 200 := by
  unfold anzahlZulaessig at h
  simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-- **Satz (Wertgrenze):** Ein Warengewinn über 5 Euro (500 Cent) ist für jeden Einsatz unzulässig. -/
theorem ware_ueber_fuenf_euro_nie (einsatz w : Nat) (h : 500 < w) : einsatzZulaessig einsatz (.ware w) = false := by
  unfold einsatzZulaessig
  simp [Nat.not_le.mpr h]

/-- **Satz (Wertgutschein):** Geld oder Wertgutscheine sind für jeden Einsatz unzulässig. -/
theorem geld_nie (einsatz : Nat) : einsatzZulaessig einsatz .geldOderWertgutschein = false := rfl

/-! ## Grenzen beidseitig -/

/-- § 15 Abs 2: Einsatz ohne Gewinn höchstens 2 Euro (200 Cent), mit Waren und mit Freispielen höchstens 1 Euro (100 Cent). -/
theorem grenze_einsatz :
    einsatzZulaessig 200 .keiner = true ∧ einsatzZulaessig 201 .keiner = false ∧
    einsatzZulaessig 100 (.ware 500) = true ∧ einsatzZulaessig 101 (.ware 500) = false ∧
    einsatzZulaessig 100 (.freispiele 5) = true ∧ einsatzZulaessig 101 (.freispiele 5) = false := by decide

/-- § 15 Abs 2: Warenwert höchstens 5 Euro (500 Cent) und höchstens fünf Freispiele. -/
theorem grenze_gewinn :
    einsatzZulaessig 100 (.ware 500) = true ∧ einsatzZulaessig 100 (.ware 501) = false ∧
    einsatzZulaessig 100 (.freispiele 5) = true ∧ einsatzZulaessig 100 (.freispiele 6) = false := by decide

/-- § 15 Abs 5 Z 1 und 2: Bei 399 Quadratmetern sind vier Geräte nicht zulässig, bei 400 schon, bei 1 000 sind 200 Geräte noch
    zulässig, bei 1 001 Quadratmetern vier nicht mehr; je Gerät 5 Quadratmeter: bei 400 Quadratmetern 80 Geräte, 81 nicht. -/
theorem grenze_flaeche :
    anzahlZulaessig ⟨399, true, true, true⟩ 4 = false ∧ anzahlZulaessig ⟨400, true, true, true⟩ 4 = true ∧
    anzahlZulaessig ⟨1000, true, true, true⟩ 200 = true ∧ anzahlZulaessig ⟨1000, true, true, true⟩ 201 = false ∧
    anzahlZulaessig ⟨1001, true, true, true⟩ 4 = false ∧
    anzahlZulaessig ⟨400, true, true, true⟩ 80 = true ∧ anzahlZulaessig ⟨400, true, true, true⟩ 81 = false := by decide

/-- § 15 Abs 4 und 5: Drei Geräte immer, vier brauchen jede der drei weiteren Voraussetzungen (WC, Eignung, Barrierefreiheit). -/
theorem grenze_anzahl_voraussetzungen :
    anzahlZulaessig ⟨500, false, false, false⟩ 3 = true ∧ anzahlZulaessig ⟨500, false, false, false⟩ 4 = false ∧
    anzahlZulaessig ⟨500, false, true, true⟩ 4 = false ∧ anzahlZulaessig ⟨500, true, false, true⟩ 4 = false ∧
    anzahlZulaessig ⟨500, true, true, false⟩ 4 = false ∧ anzahlZulaessig ⟨500, true, true, true⟩ 4 = true := by decide

/-! ## Praxisfall und Nicht-Leerheit -/

/-- **Praxisfall (Anwendung, VwGH Ra 2021/02/0172):** Gibt das Gerät Tickets aus, die gesammelt gegen eine Ware im Wert von
    24 Euro getauscht werden können, ist das nach dem Rechtssatz eine Umgehung der Wertgrenze; die Tickets sind Wertgutscheine
    (diese Einordnung ist Eingabe, siehe Kopf). Im Modell ist weder die Ware zu 24 Euro noch der Wertgutschein zulässig, wohl aber eine Ware zu 5 Euro bei 1 Euro Einsatz. -/
theorem ticket_gewinn_unzulaessig :
    einsatzZulaessig 100 (.ware 2400) = false ∧ einsatzZulaessig 100 .geldOderWertgutschein = false ∧
    einsatzZulaessig 100 (.ware 500) = true := by decide

set_option maxRecDepth 100000 in
/-- Beispiel (§ 15 Abs 3): Anzeige am 31. 1. 2027; die Behörde muss bis 28. 2. 2027 untersagen. Eine Woche Vorlauf: Aufstellung am
    8. 2. 2027 wahrt sie (Anzeige am 1. 2.), am 7. 2. nicht. -/
theorem beispiel_untersagung :
    untersagungsEnde ⟨2027, 1, 31⟩ = ⟨2027, 2, 28⟩ ∧
    rechtzeitigVorher vorlaufWoche ⟨2027, 2, 1⟩ ⟨2027, 2, 8⟩ = true ∧
    rechtzeitigVorher vorlaufWoche ⟨2027, 2, 1⟩ ⟨2027, 2, 7⟩ = false := by decide

end AustrianLawLean.WrVG.Spielapparate
