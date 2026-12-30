import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.UStG.Steuersatz

/-!
# Steuerfolgen einer Photovoltaikanlage: Einspeisung und Nullsteuersatz (§ 3 Abs 1 Z 39 EStG 1988, § 28 Abs 62 und 63 UStG 1994)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0. Einkommensteuergesetz 1988 (EStG 1988, Gesetzesnummer 10004570): § 3
(`NOR40275479`, Z 39 seit der Veranlagung 2022, nach § 124b Z 424 EStG (`NOR40282710`) für die Veranlagung 2023 angewendet). Umsatzsteuergesetz 1994
(UStG 1994, Gesetzesnummer 10004873): § 28 (`NOR40279898`). Für beide ist im RIS keine spätere Fassung kundgemacht (Abfrage mit
`--datum 2027-01-01` und `--datum 2030-01-01`: dieselben Dokumentnummern). Das Modul schließt an die Förderung nach dem EAG an: wer einen
Investitionszuschuss nach § 56 EAG bekommt, ist vom Nullsteuersatz des § 28 Abs 62 UStG nur ausgenommen, wenn der Antrag nicht bis 31. Dezember
2023 eingebracht wurde (oder die Anlage vor 2024 in Betrieb ging).
Zitate ohne Änderungsvermerk wurden am 9. Dezember 2026 gelesen, damals: § 124b `NOR40280839`.

Zitate:
* **§ 3 Abs 1 Z 39 EStG 1988:** „Einkünfte natürlicher Personen aus der Einspeisung von bis zu 12 500 kWh elektrischer Energie aus
  Photovoltaikanlagen, wenn die Engpassleistung der jeweiligen Anlage die Grenze von 35 kWp und deren Anschlussleistung die Grenze von 25
  kWp nicht überschreiten.“
* **§ 28 Abs 62 UStG 1994:** „Abweichend von § 10 ermäßigt sich die Steuer auf 0% für die Lieferungen, innergemeinschaftlichen Erwerbe,
  Einfuhren sowie Installationen von Photovoltaikmodulen, die nach dem 31. Dezember 2023 und vor dem 1. April 2025 ausgeführt werden bzw.
  sich ereignen. Erfolgte der Vertragsabschluss für diese Lieferungen, innergemeinschaftlichen Erwerbe, Einfuhren oder Installationen vor
  dem. 7. März 2025, verlängert sich der Zeitraum bis vor dem 1. Jänner 2026. Voraussetzung ist, dass die Lieferungen oder Installationen
  an oder die innergemeinschaftlichen Erwerbe bzw. Einfuhren durch den Betreiber erfolgen. Weitere Voraussetzung ist, dass die
  Engpassleistung der Photovoltaikanlage nicht mehr als 35 Kilowatt (peak) beträgt oder betragen wird und dass die Photovoltaikanlage auf
  oder in der Nähe von folgenden Gebäuden betrieben wird oder betrieben werden soll: – Gebäude, die Wohnzwecken dienen, – Gebäude, die von
  Körperschaften öffentlichen Rechts genutzt werden oder – Gebäude, die von Körperschaften, Personenvereinigungen und Vermögensmassen, die
  gemeinnützigen, mildtätigen oder kirchlichen Zwecken dienen (§§ 34 bis 47 der Bundesabgabenordnung), genutzt werden. Eine
  Photovoltaikanlage gilt nur dann als in der Nähe eines Gebäudes im Sinne des dritten Satzes betrieben, wenn sie sich auf einem
  bestehenden Gebäude oder Bauwerk desselben Grundstückes befindet. Weiters darf für die betreffende Photovoltaikanlage bis zum 31.
  Dezember 2023 kein Antrag auf Investitionszuschuss nach dem Erneuerbaren-Ausbau-Gesetz, BGBl. I Nr. 150/2021, eingebracht worden sein.“
* **§ 28 Abs 63 UStG 1994:** „Abweichend von § 28 Abs. 62 letzter Satz darf ein Antrag auf Investitionszuschuss nach dem
  Erneuerbaren-Ausbau-Gesetz (EAG), BGBl. I Nr. 150/2021, eingebracht worden sein, wenn die betreffende Photovoltaikanlage erstmals vor
  dem 1. Jänner 2024 in Betrieb genommen wird bzw. wurde. Die übrigen Voraussetzungen des § 28 Abs. 62 bleiben hievon unberührt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "EStG 1988 §3"` (Verwaltungsgerichtshof, 196 Treffer, die ersten 50 durchsucht) und `"UStG 1994 §28"`
(Verwaltungsgerichtshof, 24 Treffer, alle durchsucht): keine Entscheidung zu Photovoltaik oder Einspeisung. Keine Rechtsprechung
zu Z 39 und zum Nullsteuersatz; die Aussagen folgen dem Wortlaut.

## Befunde

* **Der Nullsteuersatz für Photovoltaikmodule ist ausgelaufen (`ab_2026_nie_nullsatz`, `vor_2024_nie_nullsatz`):** Lieferungen und Installationen
  nach dem 31. Dezember 2023 und vor dem 1. April 2025 (mit Vertragsabschluss vor dem 7. März 2025: vor dem 1. Jänner 2026) waren mit 0
  Prozent besteuert; Leistungen ab 1. Jänner 2026 sind es nie (§ 28 Abs 62 Satz 1 und 2). Ab diesem Tag gilt § 10 UStG, im Regelfall 20 Prozent
  (`beispiel_steuer`).
* **Die Verlängerung hängt am Vertragsabschluss, nicht am Rechnungsdatum (`verlaengerung_nur_mit_vertrag_vor_maerz_2025`):** Eine Lieferung am 15. Mai 2025 wurde
  nur dann mit dem Nullsatz besteuert, wenn der Vertrag vor dem 7. März 2025 geschlossen wurde; bei Vertrag am 7. März 2025 nicht.
* **Zuschussantrag und Nullsatz schließen einander aus, außer die Anlage ging schon vor 2024 in Betrieb (`antrag_schliesst_nullsatz_aus`):**
  Wer bis zum 31. Dezember 2023 einen Antrag auf Investitionszuschuss nach dem EAG eingebracht hat, bekommt den Nullsatz nur, wenn die Anlage
  erstmals vor dem 1. Jänner 2024 in Betrieb genommen wird oder wurde (§ 28 Abs 63).
* **Die Einspeisung bis 12 500 kWh ist steuerfrei, nur für natürliche Personen und kleine Anlagen (`einspeisung_voll_befreit`,
  `groessere_anlage_nicht_befreit`):** Die Befreiung des § 3 Abs 1 Z 39 EStG verlangt eine natürliche Person, eine Engpassleistung der Anlage von
  höchstens 35 kWp und eine Anschlussleistung von höchstens 25 kWp. Mit mehr als 12 500 kWh ist nach der Lesart des Modells der Teil bis 12 500
  kWh befreit (`befreite_kwh_hoechstens_12500`; Lesart, siehe unten).

**Annahmen:** (1) Leistungen in Watt peak (kWp mal 1 000). (2) **Lesart (keine Rechtsprechung, Issue-Kandidat):** Z 39 nennt keinen Zeitraum
für die 12 500 kWh; das Modell rechnet je Veranlagungsjahr (das folgt aus § 124b Z 397 und 424 EStG, die die Z 39 „bei der Veranlagung“
erstmalig anwenden) und je Person; ob die 12 500 kWh je Anlage, je Person oder je Jahr gelten und ob bei Überschreitung die Einkünfte aus
den ersten 12 500 kWh befreit bleiben (so das Modell) oder die Befreiung ganz entfällt, sagt der Wortlaut nicht. Lesart, gestützt auf einen Erlass (keine Rechtsprechung, der Erlass bindet die Gerichte nicht): Der Erlass des BMF vom 30. Juli 2025, GZ 2025-0.461.257 (PV-Erlass, BMF-AV Nr. 106/2025, im BMF-Findok im Volltext gelesen), sagt in Rz 15: „Bei Überschreiten der 12.500 kWh kommt eine
anteilige Befreiung zur Anwendung (im Sinne eines Freibetrages).“ und „Der Freibetrag bezieht sich auf den einzelnen Steuerpflichtigen. Steht eine Anlage im wirtschaftlichen Eigentum von mehreren Personen, steht der Freibetrag somit mehrmals zu.“ und „Ist andererseits ein Steuerpflichtiger an mehreren Anlagen
beteiligt, steht ihm der Freibetrag nur einmal zu.“ Rz 14 nennt die Befreiung „ab der Veranlagung 2022“ (ab der Veranlagung 2023 mit 35 kWp Engpassleistung und 25 kWp Anschlussleistung). Das stimmt mit dem Modell überein (je Person, die ersten 12 500 kWh bleiben befreit); „je Veranlagungsjahr“ folgt aus der Veranlagung, der Erlass
sagt es nicht wörtlich. Ob die Gerichte dem Erlass folgen, ist offen (keine Entscheidung gefunden). (3) Bei § 28 Abs 62 gibt der
Aufrufer an, ob die Lieferung oder Installation an den Betreiber erfolgt, das Gebäude zu einer der drei begünstigten Gruppen gehört und wo
die Anlage steht; der Begriff „Betreiber“ und die Frage, wer das Gebäude „nutzt“, sind nicht modelliert. (4) Der Steuersatz der Leistung, wenn
Abs 62 nicht greift, ist § 10 Abs 1 UStG, 20 Prozent (`UStG.Steuersatz.Satz.normal`); Ermäßigungen nach § 10 Abs 2 und 3 sind nicht
modelliert. (5) „Vor dem 1. April 2025“ und ähnliche Tagesgrenzen sind Kalendertage; die Zuordnung der Leistung zu einem Tag (Zeitpunkt der
Lieferung, Fertigstellung der Installation) ist Sache des Aufrufers.

## Nicht modelliert

* Die Umsatzsteuer und Einkommensteuer des Betreibers im Übrigen: die Zuordnung der Anlage zum Betriebs- oder Privatvermögen, die
  Kleinunternehmerregelung (siehe `UStG.Kleinunternehmer`), der Vorsteuerabzug (siehe `UStG.Vorsteuer`), die Umsatzsteuerbefreiung der
  Einspeisung und die Steuerpflicht des Überschusses (Einkünfte aus Gewerbebetrieb oder Vermietung und Verpachtung).
* Die Berechnung der Einkünfte (Einspeisevergütung abzüglich Aufwand): `Z 39` befreit „Einkünfte“, das Modell nennt nur die befreite Menge in kWh.
* Die Abgrenzung der Gemeinschaftsanlage und der Erneuerbare-Energie-Gemeinschaft: Ob die Befreiung für die Einspeisung durch Mitglieder einer
  Gemeinschaft gilt, ist nicht gelesen (siehe `Gemeinschaft`).
* Die Einfuhr und den innergemeinschaftlichen Erwerb nach Abs 62 im Einzelnen (nur als Ausführungstag).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 3 Abs 1 Z 39 EStG, § 28 Abs 62, 63 UStG (Einspeisung bis 12 500 kWh, Nullsteuersatz für Photovoltaikmodule) | `ab_2026_nie_nullsatz`, `vor_2024_nie_nullsatz`, `verlaengerung_nur_mit_vertrag_vor_maerz_2025`, `antrag_schliesst_nullsatz_aus`, `einspeisung_voll_befreit`, `befreite_kwh_hoechstens_12500`

namespace AustrianLawLean.EAG.Steuerfolgen

open AustrianLawLean.Grundlagen

/-! ## Einspeisung (§ 3 Abs 1 Z 39 EStG) -/

/-- Ergebnis der Prüfung der Befreiung. -/
inductive Befreiung where
  /-- Die ganze Einspeisung (bis 12 500 kWh) ist befreit. -/
  | voll
  /-- Teilweise befreit: Die Einkünfte aus den ersten `kWh` kWh sind befreit (Lesart, siehe Dateikopf). -/
  | teilweise (kWh : Nat)
  /-- Keine Befreiung nach Z 39 (keine natürliche Person, Anlage zu groß). -/
  | nein
  deriving DecidableEq, Repr

/-- § 3 Abs 1 Z 39 EStG: Befreiung der Einkünfte aus der Einspeisung. Natürliche Person, Engpassleistung höchstens 35 kWp (35 000 Wp),
    Anschlussleistung höchstens 25 kWp (25 000 W) und bis zu 12 500 kWh. Darüber nach der Lesart des Modells die ersten 12 500 kWh. -/
def einspeisung (natuerlichePerson : Bool) (engpassWp anschlussW : Nat) (eingespeistKWh : Nat) : Befreiung :=
  if natuerlichePerson && decide (engpassWp ≤ 35000) && decide (anschlussW ≤ 25000) then
    if eingespeistKWh ≤ 12500 then .voll else .teilweise 12500
  else .nein

/-- Die Menge in kWh, für die die Einkünfte befreit sind. -/
def befreiteKWh (eingespeistKWh : Nat) : Befreiung → Nat
  | .voll => eingespeistKWh
  | .teilweise k => k
  | .nein => 0

/-- Befreit sind nie mehr als 12 500 kWh. -/
theorem befreite_kwh_hoechstens_12500 (n : Bool) (e a k : Nat) : befreiteKWh k (einspeisung n e a k) ≤ 12500 := by
  unfold einspeisung
  by_cases h : (n && decide (e ≤ 35000) && decide (a ≤ 25000)) = true
  · by_cases hk : k ≤ 12500
    · simp [h, hk, befreiteKWh]
    · simp [h, hk, befreiteKWh]
  · simp [h, befreiteKWh]

/-- Bei einer Anlage mit mehr als 35 kWp Engpassleistung gibt es keine Befreiung. (ausgewiesen: entfaltet die Definition) -/
theorem groessere_anlage_nicht_befreit (n : Bool) (e a k : Nat) (h : 35000 < e) : einspeisung n e a k = .nein := by
  unfold einspeisung
  have : decide (e ≤ 35000) = false := by simp; omega
  simp [this]

/-- Bis zu 12 500 kWh und kleine Anlage einer natürlichen Person: ganz befreit. (ausgewiesen: entfaltet die Definition) -/
theorem einspeisung_voll_befreit (e a k : Nat) (he : e ≤ 35000) (ha : a ≤ 25000) (hk : k ≤ 12500) :
    einspeisung true e a k = .voll := by
  unfold einspeisung
  simp [he, ha, hk]

/-! ## Nullsteuersatz (§ 28 Abs 62 und 63 UStG) -/

/-- Wo die Anlage betrieben wird (§ 28 Abs 62 Satz 4 und 5). -/
inductive Standort where
  /-- Auf oder in einem begünstigten Gebäude. -/
  | aufGebaeude
  /-- In der Nähe: auf einem bestehenden Gebäude oder Bauwerk desselben Grundstücks (Satz 5). -/
  | inDerNaehe
  /-- Anderer Standort (etwa freistehend auf einer Freifläche). -/
  | andererStandort
  deriving DecidableEq, Repr

/-- Wie das Gebäude genutzt wird (§ 28 Abs 62 Satz 4). -/
inductive Nutzung where
  /-- Gebäude, die Wohnzwecken dienen. -/
  | wohnzwecke
  /-- Gebäude, die von Körperschaften öffentlichen Rechts genutzt werden. -/
  | koerperschaftOeffentlichenRechts
  /-- Gebäude gemeinnütziger, mildtätiger oder kirchlicher Körperschaften (§§ 34 bis 47 BAO). -/
  | gemeinnuetzig
  /-- Sonstige Nutzung. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Eine Lieferung oder Installation von Photovoltaikmodulen. -/
structure Leistung where
  /-- Tag der Ausführung (Lieferung, Installation). -/
  ausfuehrung : Datum
  /-- Tag des Vertragsabschlusses. -/
  vertrag : Datum
  /-- Erfolgt die Leistung an den Betreiber? -/
  anBetreiber : Bool
  /-- Engpassleistung in Watt peak. -/
  engpassWp : Nat
  /-- Nutzung des Gebäudes. -/
  nutzung : Nutzung
  /-- Standort. -/
  standort : Standort
  /-- Wurde bis 31. Dezember 2023 ein Antrag auf Investitionszuschuss nach dem EAG eingebracht? -/
  zuschussAntragBis2023 : Bool
  /-- Wurde die Anlage erstmals vor dem 1. Jänner 2024 in Betrieb genommen (§ 28 Abs 63)? -/
  vor2024InBetrieb : Bool
  deriving DecidableEq, Repr

/-- § 28 Abs 62 Satz 1 und 2: Liegt die Ausführung im Zeitraum? Nach dem 31. Dezember 2023 und vor dem 1. April 2025; bei Vertragsabschluss vor
    dem 7. März 2025 bis vor dem 1. Jänner 2026. -/
def imZeitraum (l : Leistung) : Bool :=
  Datum.lt ⟨2023, 12, 31⟩ l.ausfuehrung &&
    (Datum.lt l.ausfuehrung ⟨2025, 4, 1⟩ ||
      (Datum.lt l.vertrag ⟨2025, 3, 7⟩ && Datum.lt l.ausfuehrung ⟨2026, 1, 1⟩))

/-- Die Voraussetzungen des Abs 62 Satz 3 bis 6 und des Abs 63: an den Betreiber, höchstens 35 kWp, begünstigtes Gebäude, Standort auf dem
    Gebäude oder in der Nähe, kein Zuschussantrag bis Ende 2023 (außer die Anlage ging vor 2024 in Betrieb). -/
def voraussetzungen (l : Leistung) : Bool :=
  l.anBetreiber && decide (l.engpassWp ≤ 35000) && (l.nutzung != .sonstige) && (l.standort != .andererStandort) &&
    (!l.zuschussAntragBis2023 || l.vor2024InBetrieb)

/-- Das Ergebnis: Nullsatz oder Geltung des § 10. -/
inductive Satz where
  /-- Die Steuer ermäßigt sich auf 0 Prozent (§ 28 Abs 62). -/
  | nullsatz
  /-- Abs 62 greift nicht; es gilt § 10 UStG (im Modell der Normalsatz). -/
  | paragraf10
  deriving DecidableEq, Repr

/-- Der Steuersatz einer Lieferung oder Installation von Photovoltaikmodulen nach § 28 Abs 62 und 63. -/
def satz (l : Leistung) : Satz := if imZeitraum l && voraussetzungen l then .nullsatz else .paragraf10

/-- Die Umsatzsteuer in Cent auf ein Entgelt in Cent: beim Nullsatz null, sonst nach § 10 mit dem Normalsatz (`UStG.Steuersatz.steuer`). -/
def steuerCent (l : Leistung) (entgeltCent : Nat) : Nat :=
  match satz l with
  | .nullsatz => 0
  | .paragraf10 => UStG.Steuersatz.steuer .normal entgeltCent

/-- Ab dem 1. Jänner 2026 gibt es nie den Nullsatz (für gültige Daten). -/
theorem ab_2026_nie_nullsatz (l : Leistung) (hg : l.ausfuehrung.gueltig = true) (h : 2026 ≤ l.ausfuehrung.jahr) :
    satz l = .paragraf10 := by
  have h1 : Datum.lt l.ausfuehrung ⟨2026, 1, 1⟩ = false := by
    cases hl : Datum.lt l.ausfuehrung ⟨2026, 1, 1⟩
    · rfl
    · have := (Datum.lt_iff_schluessel _ _ hg (by decide)).mp hl
      simp only [Datum.schluessel, Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at this hg
      omega
  have h2 : Datum.lt l.ausfuehrung ⟨2025, 4, 1⟩ = false := by
    cases hl : Datum.lt l.ausfuehrung ⟨2025, 4, 1⟩
    · rfl
    · have := (Datum.lt_iff_schluessel _ _ hg (by decide)).mp hl
      simp only [Datum.schluessel, Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at this hg
      omega
  simp [satz, imZeitraum, h1, h2]

/-- Hilfssatz: Kein Monat hat mehr als 31 Tage. -/
theorem tage_hoechstens_31 (j m : Nat) : Datum.tageImMonat j m ≤ 31 := by
  unfold Datum.tageImMonat
  split <;> try split
  all_goals omega

/-- Bis einschließlich 31. Dezember 2023 gab es nie den Nullsatz (für gültige Daten: das Jahr der Ausführung höchstens 2023). -/
theorem vor_2024_nie_nullsatz (l : Leistung) (hg : l.ausfuehrung.gueltig = true) (h : l.ausfuehrung.jahr ≤ 2023) :
    satz l = .paragraf10 := by
  have h1 : Datum.lt ⟨2023, 12, 31⟩ l.ausfuehrung = false := by
    cases hl : Datum.lt ⟨2023, 12, 31⟩ l.ausfuehrung
    · rfl
    · have := (Datum.lt_iff_schluessel _ _ (by decide) hg).mp hl
      have h31 := tage_hoechstens_31 l.ausfuehrung.jahr l.ausfuehrung.monat
      simp only [Datum.schluessel, Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at this hg
      omega
  simp [satz, imZeitraum, h1]

/-- Die Verlängerung bis 31. Dezember 2025 gilt nur bei Vertragsabschluss vor dem 7. März 2025: Eine Lieferung am 15. Mai 2025 bekommt den
    Nullsatz bei Vertrag am 6. März 2025, nicht bei Vertrag am 7. März 2025. -/
theorem verlaengerung_nur_mit_vertrag_vor_maerz_2025 (l : Leistung) (hv : l.vertrag = ⟨2025, 3, 6⟩)
    (hv' : l.ausfuehrung = ⟨2025, 5, 15⟩) (hb : voraussetzungen l = true) :
    satz l = .nullsatz ∧ satz { l with vertrag := ⟨2025, 3, 7⟩ } = .paragraf10 := by
  have h1 : imZeitraum l = true := by simp [imZeitraum, hv, hv']; decide
  have h2 : imZeitraum { l with vertrag := ⟨2025, 3, 7⟩ } = false := by simp [imZeitraum, hv']; decide
  constructor
  · simp [satz, h1, hb]
  · simp [satz, h2]

/-- Ein Antrag auf Investitionszuschuss bis Ende 2023 schließt den Nullsatz aus, außer die Anlage ging vor 2024 in Betrieb (Abs 63). (ausgewiesen: entfaltet die Definition) -/
theorem antrag_schliesst_nullsatz_aus (l : Leistung) (ha : l.zuschussAntragBis2023 = true) (hv : l.vor2024InBetrieb = false) :
    voraussetzungen l = false := by
  simp [voraussetzungen, ha, hv]

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Eine Photovoltaikanlage mit 10 kWp auf dem Wohnhaus, geliefert an den Betreiber. -/
def beispielLeistung : Leistung :=
  { ausfuehrung := ⟨2024, 6, 15⟩, vertrag := ⟨2024, 5, 2⟩, anBetreiber := true, engpassWp := 10000, nutzung := .wohnzwecke,
    standort := .aufGebaeude, zuschussAntragBis2023 := false, vor2024InBetrieb := false }

set_option maxRecDepth 16384 in
/-- Jeder Ausgang von `satz` und die Steuer auf 20 000 Euro (2 000 000 Cent): Nullsatz im Jahr 2024; im Jahr 2026 der Normalsatz mit 400 000 Cent; ein
    Antrag bis 2023 schließt aus, ebenso eine Anlage mit mehr als 35 kWp, eine Freifläche, ein Gewerbegebäude, die Lieferung an einen anderen als
    den Betreiber; Lieferung im Mai 2025 mit Vertrag vor dem 7. März 2025 ja, ohne nein. -/
theorem beispiel_steuer :
    satz beispielLeistung = .nullsatz ∧ steuerCent beispielLeistung 2000000 = 0 ∧
    satz { beispielLeistung with ausfuehrung := ⟨2026, 1, 15⟩ } = .paragraf10 ∧
    steuerCent { beispielLeistung with ausfuehrung := ⟨2026, 1, 15⟩ } 2000000 = 400000 ∧
    satz { beispielLeistung with zuschussAntragBis2023 := true } = .paragraf10 ∧
    satz { beispielLeistung with zuschussAntragBis2023 := true, vor2024InBetrieb := true } = .nullsatz ∧
    satz { beispielLeistung with engpassWp := 35001 } = .paragraf10 ∧
    satz { beispielLeistung with engpassWp := 35000 } = .nullsatz ∧
    satz { beispielLeistung with standort := .andererStandort } = .paragraf10 ∧
    satz { beispielLeistung with nutzung := .sonstige } = .paragraf10 ∧
    satz { beispielLeistung with anBetreiber := false } = .paragraf10 ∧
    satz { beispielLeistung with ausfuehrung := ⟨2025, 5, 15⟩, vertrag := ⟨2025, 3, 6⟩ } = .nullsatz ∧
    satz { beispielLeistung with ausfuehrung := ⟨2025, 5, 15⟩, vertrag := ⟨2025, 3, 7⟩ } = .paragraf10 ∧
    satz { beispielLeistung with ausfuehrung := ⟨2023, 12, 31⟩ } = .paragraf10 := by
  decide

set_option maxRecDepth 16384 in
/-- Beispiel zu `antrag_schliesst_nullsatz_aus` und Abs 63: Antrag bis 2023, aber Anlage schon vor 2024 in Betrieb: die Voraussetzung
    „kein Antrag“ ist kein Hindernis; die Leistung (2024) hat dann den Nullsatz. -/
example : voraussetzungen { beispielLeistung with zuschussAntragBis2023 := true } = false ∧
    voraussetzungen { beispielLeistung with zuschussAntragBis2023 := true, vor2024InBetrieb := true } = true ∧
    satz { beispielLeistung with zuschussAntragBis2023 := true, vor2024InBetrieb := true } = .nullsatz := by
  decide

/-- Einspeisung: bis 12 500 kWh voll; darüber die ersten 12 500 kWh; juristische Person oder zu große Anlage keine Befreiung. -/
theorem beispiel_einspeisung :
    einspeisung true 10000 8000 9000 = .voll ∧ einspeisung true 35000 25000 12500 = .voll ∧
    einspeisung true 35000 25000 13000 = .teilweise 12500 ∧ einspeisung false 10000 8000 9000 = .nein ∧
    einspeisung true 36000 25000 9000 = .nein ∧ einspeisung true 35000 25001 9000 = .nein ∧
    befreiteKWh 13000 (einspeisung true 10000 8000 13000) = 12500 := by
  decide

end AustrianLawLean.EAG.Steuerfolgen
