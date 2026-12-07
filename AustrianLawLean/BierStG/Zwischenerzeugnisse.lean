import AustrianLawLean.BierStG.SchaumweinWein
import AustrianLawLean.AlkStG.Steuer

/-!
# Zwischenerzeugnissteuer: Steuersatz, Herstellung aus versteuerten Bestandteilen und Anwendungszeitraum (§§ 44 bis 46 und 53 BierStG 2022, Teil 2)

Fassung: RIS, geltende Fassung vom 7. Dezember 2026, CC BY 4.0. Biersteuergesetz 2022 (BierStG 2022, BGBl. Nr. 701/1994, zuletzt geändert durch
BGBl. I Nr. 227/2021) Teil 2 „Zwischenerzeugnisse“: § 44 (`NOR40240589`), § 45 (`NOR40240590`), § 46 (`NOR40240591`) und § 53 (`NOR40240606`). Die
Einordnung als Zwischenerzeugnis (Abgrenzung zu Schaumwein, Wein und Bier) steht in `AustrianLawLean.BierStG.SchaumweinWein`. Die Zwischenerzeugnissteuer
stand bis 31. Dezember 2021 im Schaumweinsteuergesetz 1995 (§§ 40 bis 45); dieses ist außer Kraft (siehe `AustrianLawLean.SchaumwStG.Aufhebung`). Das RIS
hat für § 45 keine Fassung mit anderem Betrag kundgemacht (Fassung vom 2. Jänner 2027 und 2. Jänner 2028 abgefragt: unverändert).

## Zitate

* **§ 44 Abs 1 und 2 BierStG 2022:** „Zwischenerzeugnisse, die im Steuergebiet hergestellt oder in das Steuergebiet eingebracht werden,
  unterliegen einer Verbrauchsteuer (Zwischenerzeugnissteuer). (2) Zwischenerzeugnisse im Sinne dieses Bundesgesetzes sind die Erzeugnisse der
  Positionen 2204, 2205 und 2206 der Kombinierten Nomenklatur mit einem vorhandenen Alkoholgehalt von mehr als 1,2% vol bis 22% vol, die nicht
  als Bier besteuert werden oder von § 47 erfasst sind.“
* **§ 44 Abs 3 BierStG 2022:** „Auf Zwischenerzeugnisse sind vorbehaltlich des § 46 die Bestimmungen des § 1 Abs. 2 und 3, § 2 Abs. 2 bis 4 und
  §§ 4 bis 43 sinngemäß anzuwenden.“
* **§ 44 Abs 4 BierStG 2022:** „Der Bundesminister für Finanzen wird ermächtigt, durch Verordnung das Verfahren zur Ausstellung von Bescheinigungen
  nach Art. 18a in Verbindung mit Art. 23a der Alkoholstrukturrichtlinie für kleine unabhängige Hersteller von Zwischenerzeugnissen näher zu
  regeln. § 3 Abs. 4 bis 6 gelten sinngemäß mit der Maßgabe, dass die Gesamtjahreserzeugung 250 Hektoliter dieser Erzeugnisse nicht überschreiten
  darf.“
* **§ 45 BierStG 2022:** „Die Zwischenerzeugnissteuer beträgt 80 Euro je Hektoliter.“
* **§ 46 Abs 1 BierStG 2022:** „Die Bestimmung des § 7 Abs. 1 Z 2 über die Entstehung der Steuerschuld bei der Herstellung ohne Bewilligung findet
  auf Zwischenerzeugnisse keine Anwendung, sofern die für die Bestandteile (Alkohol, alkoholische Getränke) entrichtete Verbrauchsteuer insgesamt
  nicht niedriger ist als die Steuer für das Zwischenerzeugnis.“
* **§ 46 Abs 2 und 3 BierStG 2022:** „Wer Zwischenerzeugnisse außerhalb eines Steuerlagers zu gewerblichen Zwecken herstellen will, hat dies vor
  Aufnahme der Herstellung dem Zollamt Österreich schriftlich anzuzeigen. (3) Der Inhaber des Betriebes hat unter Angabe des jeweiligen
  Alkoholgehaltes über die eingesetzten alkoholhaltigen Erzeugnisse und die hergestellten Zwischenerzeugnisse entsprechende Aufzeichnungen zu führen.“
* **§ 53 Abs 7 BierStG 2022:** „Die Bestimmungen dieses Bundesgesetzes in der Fassung BGBl. I Nr. 227/2021 sind auf Zwischenerzeugnisse anzuwenden, für die
  die Steuerschuld nach dem 31. Dezember 2021 entsteht. Bis zum Ablauf des 12. Februars 2023 gelten Verweise in § 44 Abs. 3 dieses Bundesgesetzes in
  der Fassung BGBl. I Nr. 227/2021 auf § 2 Abs. 4 und §§ 4 bis 43 1. als Verweise auf § 2a in der Fassung BGBl. I Nr. 104/2019 und 2. auf §§ 4 bis 43
  in der bis zu diesem Zeitpunkt nach Abs. 2 in Verbindung mit Abs. 6 anwendbaren Fassung dieses Bundesgesetzes“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Für die Alkoholsteuer der Bestandteile: `AustrianLawLean.AlkStG.Steuer` (Regelsatz 1 200
Euro je 100 l A, ab 1. Jänner 2027 1 560 Euro).

## Rechtsprechung

Abgefragt: `ris.py judikatur "BierStG §44" --gericht Vwgh`, `"BierStG §45"`, `"BierStG §46"`, `"Zwischenerzeugnissteuer"`, `"Zwischenerzeugnis"` und
`"SchaumwStG §40"`. **Keine Rechtsprechung gefunden.** Ein Praxisfall mit Zahlen ist nicht möglich.

## Befunde

* **Ein Zwischenerzeugnis kostet 80 Cent Steuer je Liter, eine Flasche zu 0,75 l 60 Cent (`flasche_zwischenerzeugnis`):** Die Steuer ist unabhängig vom
  Alkoholgehalt (22 % vol oder 2 % vol) und gleich in 2026, 2027 und 2028; § 45 ändert sich nicht.
* **Bei Herstellung aus versteuerten Bestandteilen bleibt die Steuerschuld aus, wenn deren Steuer mindestens so hoch ist
  (`herstellung_ueber_bestandteile`):** Wer 1 hl Likörwein ohne Bewilligung mit Alkohol aufspritzt, schuldet nichts mehr, wenn die Alkoholsteuer des
  zugesetzten Alkohols 80 Euro erreicht. 2026 genügen dafür 7 l A (84 Euro), 6 l A (72 Euro) nicht; ab 1. Jänner 2027 genügen 6 l A (93,60 Euro).
* **Der höhere Alkoholsteuersatz ab 2027 macht diese Befreiung leichter zu erreichen (`mehr_alkoholsteuer_nie_schaedlich`):** Mehr entrichtete Verbrauchsteuer
  für die Bestandteile kann die Steuerschuld nie auslösen, sondern höchstens ausschließen.
* **Die Mengengrenze für kleine Hersteller ist 250 Hektoliter (`kleiner_hersteller_250_hl`):** Sie wirkt nur auf die Bescheinigung nach Art 18a der
  Alkoholstrukturrichtlinie; das Gesetz sieht keinen ermäßigten Satz für kleine Hersteller von Zwischenerzeugnissen vor (§ 45 nennt nur den einen Betrag).
* **Der Anwendungszeitraum der neuen Fassung beginnt für Zwischenerzeugnisse mit der Steuerschuld nach dem 31. Dezember 2021 (`anwendung_ab_2022`):** Für die
  Verweise in § 44 Abs 3 galt bis 12. Februar 2023 die alte Fassung (`verweise_bis_12_2_2023`).

## Annahmen und Lesarten

**Annahme 1 (Rundung):** Die Steuer wird in Tausendstel Cent aus dem Milliliter-Betrag exakt berechnet und erst die Summe kaufmännisch auf ganze Cent gerundet
(§ 204 BAO). Die Abweichung vom exakten Wert beträgt höchstens einen halben Cent (`rundung_hoechstens_halbcent`).

**Annahme 2 (Eingaben):** Ob ein Erzeugnis ein Zwischenerzeugnis ist (Einreihung, Alkoholgehalt, Anreicherung) und die Höhe der für die Bestandteile entrichteten
Verbrauchsteuer sind Eingaben. Die Alkoholsteuer der Bestandteile rechnet das Modell mit dem Regelsatz aus dem Modul `AlkStG.Steuer`.

**Lesart 1 (§ 46 Abs 1, „sofern ... nicht niedriger“):** Die Steuerschuld nach § 7 Abs 1 Z 2 entfällt, wenn die für die Bestandteile entrichtete Verbrauchsteuer
mindestens so hoch ist wie die Steuer des Zwischenerzeugnisses; bei niedrigerer Steuer entsteht sie in voller Höhe (nicht nur in Höhe der Differenz). Der Wortlaut
sagt nichts über eine Anrechnung; das Modell rechnet daher keine.

## Nicht modelliert

* Die sinngemäße Anwendung der §§ 4 bis 43 (Steuerlager, Steueraussetzung, Beförderung, Befreiungen, Aufzeichnungen) und die Steuerentstehung nach § 7 (siehe
  `BierStG.Steuerschuld`, das sinngemäß gilt), die Anzeige der Herstellung außerhalb eines Steuerlagers (§ 46 Abs 2) und die Aufzeichnungen (§ 46 Abs 3).
* Die Einfuhr von Zwischenerzeugnissen und die Verbringung zwischen Mitgliedstaaten (Art 18a der Alkoholstrukturrichtlinie im Einzelnen).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BierStG.Zwischenerzeugnisse

open AustrianLawLean.BierStG.SchaumweinWein

/-- Die Zwischenerzeugnissteuer in Tausendstel Cent für `ml` Milliliter: 80 Euro je hl (§ 45). -/
def steuerMilliCentZwischen (ml : Nat) : Nat := steuerMilliCent .zwischenerzeugnis ml

/-- § 46 Abs 1: Entsteht die Steuerschuld bei Herstellung ohne Bewilligung (§ 7 Abs 1 Z 2)? Sie entfällt, wenn die für die Bestandteile entrichtete
    Verbrauchsteuer (`bestandteileCent`) nicht niedriger ist als die Steuer für das Zwischenerzeugnis (`zwischenCent`); Lesart 1. -/
def herstellungEntsteht (bestandteileCent zwischenCent : Nat) : Bool := decide (bestandteileCent < zwischenCent)

/-- § 44 Abs 4: Die Bescheinigung nach Art 18a kommt für kleine unabhängige Hersteller bei einer Gesamtjahreserzeugung bis einschließlich 250 hl in
    Betracht (nur diese Mengengrenze). -/
def kleinerHersteller (gesamtjahreserzeugungHl : Nat) : Bool := decide (gesamtjahreserzeugungHl ≤ 250)

/-- Die Fassung des Gesetzes, die für den Zeitpunkt der Steuerschuld gilt (§ 53 Abs 7); der Zeitpunkt als Datum `JJJJMMTT`. -/
inductive Fassung where
  | vorBGBl227_2021
  | ab2022
  deriving DecidableEq, Repr

/-- § 53 Abs 7: Die Fassung BGBl. I Nr. 227/2021 gilt für Zwischenerzeugnisse, deren Steuerschuld nach dem 31. Dezember 2021 entsteht. -/
def fassung (datum : Nat) : Fassung := if 20211231 < datum then .ab2022 else .vorBGBl227_2021

/-- § 53 Abs 7 zweiter Satz: Bis zum Ablauf des 12. Februar 2023 gelten die Verweise in § 44 Abs 3 auf die alte Fassung (`true`). -/
def verweiseAufAlteFassung (datum : Nat) : Bool := decide (datum ≤ 20230212)

/-! ## Sätze und Beispiele -/

/-- Eine Flasche zu 0,75 l Zwischenerzeugnis (zum Beispiel ein aufgespriteter Likörwein): 60 Cent Steuer, 1 l 80 Cent, 100 l 80 Euro. -/
theorem flasche_zwischenerzeugnis :
    inCent (steuerMilliCentZwischen 750) = 60 ∧ inCent (steuerMilliCentZwischen 1000) = 80 ∧
    inCent (steuerMilliCentZwischen 100000) = 8000 := by
  decide

/-- Die Steuer ist `Milliliter * 80` Tausendstel Cent: 80 Euro je hl sind 80 Cent je l. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage
    steckt im Wortlaut und in der Definition.) -/
theorem steuer_je_ml (ml : Nat) : steuerMilliCentZwischen ml = ml * 80 := by
  unfold steuerMilliCentZwischen steuerMilliCent
  have h : satzCentJeHl .zwischenerzeugnis = 8000 := rfl
  rw [h]
  omega

/-- Die Steuer wächst mit der Menge und nie schneller als linear: doppelte Menge, doppelte Steuer. -/
theorem steuer_doppelte_menge (ml : Nat) : steuerMilliCentZwischen (2 * ml) = 2 * steuerMilliCentZwischen ml := by
  rw [steuer_je_ml, steuer_je_ml]
  omega

/-- Die Rundung auf ganze Cent weicht vom exakten Wert in Tausendstel Cent um höchstens einen halben Cent (500 Tausendstel Cent) ab. -/
theorem rundung_hoechstens_halbcent (ml : Nat) :
    inCent (steuerMilliCentZwischen ml) * 1000 ≤ steuerMilliCentZwischen ml + 500 ∧
    steuerMilliCentZwischen ml ≤ inCent (steuerMilliCentZwischen ml) * 1000 + 500 := by
  unfold inCent
  omega

/-- Die Alkoholsteuer der Bestandteile in Cent, hier für reinen Alkohol in `ml` Milliliter nach dem Regelsatz des Jahres `jahr`. -/
def bestandteileAlkoholCent (jahr ml : Nat) : Nat := AustrianLawLean.AlkStG.Steuer.steuerCent jahr .regel ml

/-- Bei 1 hl Zwischenerzeugnis (8 000 Cent Steuer): 2026 genügen 7 l A Zusatzalkohol (8 400 Cent), 6 l A (7 200 Cent) nicht; im Jahr 2027 genügen 6 l A
    (9 360 Cent), 5 l A (7 800 Cent) nicht. Es gilt nach § 46 Abs 1: genügt die Steuer der Bestandteile, entsteht keine Steuerschuld nach § 7 Abs 1 Z 2. -/
theorem herstellung_ueber_bestandteile :
    herstellungEntsteht (bestandteileAlkoholCent 2026 7000) (inCent (steuerMilliCentZwischen 100000)) = false ∧
    herstellungEntsteht (bestandteileAlkoholCent 2026 6000) (inCent (steuerMilliCentZwischen 100000)) = true ∧
    herstellungEntsteht (bestandteileAlkoholCent 2027 6000) (inCent (steuerMilliCentZwischen 100000)) = false ∧
    herstellungEntsteht (bestandteileAlkoholCent 2027 5000) (inCent (steuerMilliCentZwischen 100000)) = true := by
  decide

/-- Gleiche Steuer genügt: bei genau gleicher Höhe entsteht keine Steuerschuld. -/
theorem herstellung_gleichstand (c : Nat) : herstellungEntsteht c c = false := by
  unfold herstellungEntsteht
  simp

/-- Mehr entrichtete Verbrauchsteuer der Bestandteile löst die Steuerschuld nie aus, wenn sie bei weniger ausgeschlossen war. -/
theorem mehr_alkoholsteuer_nie_schaedlich (b1 b2 z : Nat) (h : b1 ≤ b2) (h1 : herstellungEntsteht b1 z = false) :
    herstellungEntsteht b2 z = false := by
  unfold herstellungEntsteht at *
  simp at *
  omega

/-- Der Regelsatz der Alkoholsteuer steigt am 1. Jänner 2027; der Zusatzalkohol zahlt für die Befreiung 2027 mehr Steuer als 2026 (gleiche Menge). -/
theorem alkoholsteuer_der_bestandteile_steigt (ml : Nat) : bestandteileAlkoholCent 2026 ml ≤ bestandteileAlkoholCent 2027 ml := by
  unfold bestandteileAlkoholCent AustrianLawLean.AlkStG.Steuer.steuerCent AustrianLawLean.AlkStG.Steuer.inCent
    AustrianLawLean.AlkStG.Steuer.steuerU AustrianLawLean.AlkStG.Steuer.regelsatzCent AustrianLawLean.AlkStG.Steuer.prozent
  simp only [show ¬ (2027 < 2027) from by omega, show 2026 < 2027 from by omega, ↓reduceIte]
  have : ml * 1000 * 156000 * 100 / 100 = ml * 1000 * 156000 := Nat.mul_div_cancel _ (by decide)
  have h2 : ml * 1000 * 120000 * 100 / 100 = ml * 1000 * 120000 := Nat.mul_div_cancel _ (by decide)
  rw [this, h2]
  apply Nat.div_le_div_right
  omega

/-- Die Grenze von 250 hl für die Bescheinigung kleiner Hersteller: 250 hl ja, 251 hl nein. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage
    steckt im Wortlaut und in der Definition.) -/
theorem kleiner_hersteller_250_hl :
    kleinerHersteller 250 = true ∧ kleinerHersteller 251 = false ∧ kleinerHersteller 0 = true := by
  decide

/-- Die neue Fassung gilt für Steuerschulden ab 1. Jänner 2022; die Verweise in § 44 Abs 3 galten bis 12. Februar 2023 in alter Fassung. -/
theorem anwendung_ab_2022 :
    fassung 20211231 = .vorBGBl227_2021 ∧ fassung 20220101 = .ab2022 ∧ fassung 20261207 = .ab2022 := by
  decide

/-- Bis 12. Februar 2023 (einschließlich) gelten die alten Verweise, ab 13. Februar 2023 die neuen. -/
theorem verweise_bis_12_2_2023 :
    verweiseAufAlteFassung 20230212 = true ∧ verweiseAufAlteFassung 20230213 = false ∧ verweiseAufAlteFassung 20211231 = true := by
  decide

end AustrianLawLean.BierStG.Zwischenerzeugnisse
