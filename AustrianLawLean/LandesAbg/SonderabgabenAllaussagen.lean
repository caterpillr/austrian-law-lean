import AustrianLawLean.LandesAbg.Sonderabgaben

/-!
# Landes-Sonderabgaben: Allaussagen zu ORF-Zuschlag, Sportförderung, Umweltabgabe, Motorboot, Seuchenvorsorge, Kur und Bauabgabe

Fassung: wie `LandesAbg.Sonderabgaben` (RIS, Landesrecht in der geltenden Fassung am 7. Dezember 2026, CC BY 4.0; Fassung ab 1. Jänner 2027 für Kärnten
Motorbootabgabe und Niederösterreich Seuchenvorsorgeabgabe als eigene `Fassung`). Die Dokumentnummern und der Wortlaut stehen im Kopf von
`LandesAbg.Sonderabgaben`; dieses Modul **ändert dort keine Definition** und fügt nur Sätze hinzu. Wo `LandesAbg.Sonderabgaben` einzelne Werte mit `decide`
prüft (an den Grenzen und in einem Beispiel), stehen hier Aussagen für **alle** Eingaben (`∀`), jeweils mit einem Zahlenbeispiel (`example`).

Wortlaut, auf den sich die Sätze beziehen (wörtlich aus dem Kopf von `LandesAbg.Sonderabgaben`, dort gegen das RIS geprüft):
* **Kärnten, K-LMFG 2024, § 3 (`LKT40018503`):** „Die Abgabe beträgt 30 vH der Bemessungsgrundlage.“ und „Die Abgabenbeträge sind auf volle zehn Cent auf- oder abzurunden“.
* **Steiermark, StKSAG § 2 Abs 1 (`LST40031702`):** „Die Abgabe beträgt für jeden in der Steiermark gemäß § 3 ORF-BG für einen Hauptwohnsitz von natürlichen Personen oder § 4 ORF-BG für Betriebsstätten von Unternehmerinnen/Unternehmern zu entrichtenden ORF-Beitrag monatlich 4,70 Euro.“
* **Tirol, § 2 Abs 3 (`LTI40054347`):** „Die Höhe der Abgabe beträgt monatlich 20 v. H. der Bemessungsgrundlage.“
* **Wien, Sportförderungsbeitragsgesetz § 3 (`LWI40018001`):** „Der Sportförderungsbeitrag beträgt 12,5 vH des Entgeltes für die Teilnahme an der Sportveranstaltung“.
* **Kärnten, K-MBAG § 3 Abs 2 Z 3:** bis 31. 12. 2026 (`LKT40010567`): „die jährlichen Einnahmen 5.000 Euro und die jährlichen Betriebsstunden 70 Betriebsstunden übersteigen“; ab 1. 1. 2027 (`LKT40021124`): „die jährlichen Einnahmen 7.000 Euro und die jährlichen Betriebsstunden 70 Betriebsstunden übersteigen“.
* **Steiermark, Kurabgabegesetz 1980, § 3 Abs 1 (`LST40010272`):** „Die Kurabgabe darf den Höchstbetrag von 1 Euro für die Übernachtung nicht überschreiten.“
* **Steiermark, Baugesetz § 15 (`LST40031259`):** „Die Bauabgabe errechnet sich aus dem Produkt von Einheitssatz je Quadratmeter und der Bruttogeschoßfläche.“ „Dabei sind Erdgeschosse zur Gänze, die übrigen Geschosse (Tiefgaragengeschosse, Keller, Obergeschosse, Dachgeschosse u. dgl.) zur Hälfte zu berechnen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Die Sätze sind Aussagen über die Definitionen von `LandesAbg.Sonderabgaben`, keine Rechtsprechungssätze. Die Rechtsprechung
(VwGH Ra 2022/13/0106 zur Seuchenvorsorgeabgabe, VwGH 2013/17/0137 zur Motorbootabgabe) und die Abfragen stehen im Kopf von `LandesAbg.Sonderabgaben`.
Die Rechtsprechung zur steirischen **Bauabgabe** (Tag der Zustellung, Anrechnung, Mehrfläche, Entfall bei der Wiedererrichtung nur nach schon
entrichteter Abgabe) steht im Kopf von `LandesAbg.Sonderabgaben`. Die Sätze `bauabgabe_nah`, `bauabgabe_mono`, `bauabgabe_geltend_ge` und
`bauabgabe_erdgeschoss_teurer` sagen nur, wie die Abgabe aus einer angesetzten Fläche folgt; welche Fläche anzusetzen ist, bildet
`bauabgabeVorschreibung` ab. Zu den anderen Abgaben dieses Moduls (Kurabgabe: VfGH kein Treffer, die VwGH-Treffer nur stichprobenartig
durchgesehen; Sportförderungsbeitrag: VfGH und VwGH kein Treffer) wurde ein Rechtssatz zur Höhe nicht gelesen.

## Befunde

Alle Aussagen gelten für **jede** Anzahl, jeden Betrag (Cent), jede Fläche und jede Leistung und **im Modell von `LandesAbg.Sonderabgaben`** (Rundungen, Fassungen und Stufen wie dort).

* **ORF-Zuschlag der Länder (`prozentAbgabe_zehn_cent`, `prozentAbgabe_nah`, `orf_kaernten_lt_steiermark`):** Der Prozentbetrag ist immer ein Vielfaches von zehn Cent und weicht
  höchstens fünf Cent vom genauen Prozentwert ab (bei genau fünf Cent über dem Vielfachen wird aufgerundet). Für jede Zahl `n ≥ 1` von ORF-Beiträgen zahlt man in der Steiermark mehr als in Kärnten
  (4,70 Euro je Beitrag gegen 30 vH von 15,30 Euro, auf zehn Cent gerundet), und in Kärnten nie weniger als in Tirol (`orf_tirol_le_kaernten`).
* **Wien, Sportförderungsbeitrag (`sportBeitrag_nah`, `sport_neu_ge_alt`, `sport_neu_gt_alt_ab_40`):** Der Beitrag ist abgerundet, die Abweichung vom genauen Wert beträgt weniger als einen Cent.
  Der Satz ab 1. 3. 2026 ist für jedes Entgelt und jeden Bruttonutzen nie niedriger als der bisherige und beim vollen Satz ab einer Bemessungsgrundlage von 40 Cent höher; ermäßigt ist nie mehr als voll (`sport_ermaessigt_le`).
  Ein Euro Bruttonutzen aus Speisen und Getränken wirkt nie stärker als ein Euro Entgelt (`sport_bruttonutzen_le_entgelt`).
* **Wiener Umweltabgabe (`umweltRahmen_gdw`, `umweltRahmen_scharf`):** Der Rahmen ist genau `5 · Ertrag ≤ 6 · Aufwand`; der höchste zulässige Ertrag ist `⌊6 · Aufwand / 5⌋` Cent.
* **Kärntner Motorbootabgabe (`motorboot_befreit_gdw`, `motorboot_kw_mono`, `motorboot_elektro_pauschal`, `motorboot_2027_nicht_niedriger`):** Nach der Antriebsleistung befreit ist genau unter 1 kW oder bei E-Antrieb unter 4,4 kW (die übrigen Ausnahmen des § 3 sind nicht Teil von `motorboot`). Ohne E-Antrieb wächst die Abgabe
  mit der Leistung nie ab; mit E-Antrieb ist sie ab 4,4 kW ein fester Betrag. Die Abgabe wird mit dem Wechsel zum 1. 1. 2027 für keine Leistung niedriger (bezogen auf den geltenden Wert 2026 und den Betrag des Gesetzes
  oder den geltenden Wert 2027, jeweils in der Lesart von `Sonderabgaben`). Die Einnahmengrenze der Gewerbsmäßigkeit (`gewerbsmaessig_ab2027_dann_2026`, `gewerbsmaessig_geltend_dann_grundbetrag`) ist ab 2027 strenger:
  Wo die (notwendige) Bedingung einer ausschließlich gewerbsmäßigen Verwendung nach der Fassung 2027 erfüllt ist, ist sie es auch nach der Fassung 2026 (wegen der höheren Grenze, nicht umgekehrt).
* **Niederösterreichische Seuchenvorsorgeabgabe (`seuche_mono_liter`, `seuche_bis_3500`, `seuche_schritt`, `seuche_2027_nicht_niedriger`):** Mehr Restmüllvolumen kostet nie weniger; bei einem Volumen über null bis 3.500 Liter gilt der Sockel; über 3.500 Liter
  steigt der Betrag je weitere 1.000 Liter um denselben Steigerungsbetrag; der Wechsel zum 1. 1. 2027 macht für kein Volumen niedriger.
* **Steiermark, Kurabgabe (`kurabgabe_none_gdw`, `kurabgabe_befreit`, `kurabgabe_voll`, `kurabgabe_hoechstens`):** Ein Satz über einem Euro ergibt für jede Nächtezahl `none`; ein Kind unter 15 und eine Person mit Hauptwohnsitz im Kurort zahlen nie etwas;
  alle anderen zahlen im Modell genau Satz mal Nächte (weitere Befreiungen und Ermäßigungen des Gesetzes, etwa Aufenthalt über ein Jahr, sind nicht modelliert), nie mehr als einen Euro je Nacht.
* **Steiermark, Bauabgabe (`bauabgabe_nah`, `bauabgabe_mono`, `bauabgabe_geltend_ge`, `bauabgabe_erdgeschoss_teurer`):** Die Abrundung kostet weniger als einen Cent. Mehr Fläche wird nie billiger; Fläche im Erdgeschoss
  ist nie billiger als dieselbe Fläche in einem übrigen Geschoss.
* **Steiermark, Vorschreibung (`wiedererrichtung_ohne_beitrag_wie_neubau`, `wiedererrichtung_gleiches_ausmass`, `anrechnung_ausgeglichen`,
  `betriebsflaeche_viertel`, `umbau_ohne_neue_flaeche`; der erste Satz ist ausgewiesen):** Ohne Beitrag für den Altbestand, auch bei einem vor der Bauordnungsnovelle 1988 verjährten Anspruch, wird die Wiedererrichtung wie ein Neubau abgerechnet; die
  Anrechnung erstattet nichts und lässt nichts verfallen (Lesart für den Rest).

**Annahmen:** Wie in `LandesAbg.Sonderabgaben` (Beträge in Cent; Rundungen als Lesart; die Stufe `geltend` für die Motorbootabgabe 2027 und die Seuchenvorsorgeabgabe 2027 nach der dortigen Lesart).
Aussagen über die Steigerung beim Wechsel 2027 gelten für diese Modellwerte, nicht für spätere Verordnungen.

## Nicht modelliert

Was `LandesAbg.Sonderabgaben` nicht modelliert (Deckelung und Aufteilung der ORF-Beitrag-Abgaben, Anrechnung bei der Umweltabgabe, Ausnahmen der Motorbootabgabe außer der Einnahmengrenze, Frist und
Fälligkeit der Seuchenvorsorgeabgabe, Kurorte und Kurordnungen, Salzburger Rundfunkabgabe).
Zusätzlich (Review): die weiteren Ausnahmen der Kurabgabe (§ 2 Abs 2 lit a zweiter Teil „deren unterhaltsberechtigte Familienangehörige“, lit c bis i) und die Ermäßigung nach § 2 Abs 3.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Allaussagen zu `LandesAbg/Sonderabgaben`: ORF-Zuschlag, Wiener Sportförderungsbeitrag und Umweltabgabe, Kärntner Motorbootabgabe, NÖ Seuchenvorsorgeabgabe, Steirische Kur- und Bauabgabe (Vorschreibung der Bauabgabe mit Zu- und Umbau, Wiedererrichtung und Anrechnung) | `anrechnung_ausgeglichen`, `betriebsflaeche_viertel`, `orf_kaernten_lt_steiermark`, `sport_neu_ge_alt`, `umweltRahmen_scharf`, `motorboot_2027_nicht_niedriger`, `gewerbsmaessig_ab2027_dann_2026`, `seuche_schritt`, `kurabgabe_hoechstens`, `bauabgabe_erdgeschoss_teurer`

namespace AustrianLawLean.LandesAbg.SonderabgabenAllaussagen

open AustrianLawLean.LandesAbg.Sonderabgaben
open Wohnsitzabgaben (Land Fassung Stufe)

/-! ## ORF-Beitrag-Abgaben der Länder -/

/-- Der Prozentbetrag ist für jeden Prozentsatz und jede Grundlage ein Vielfaches von zehn Cent (Kärnten § 3 Abs 4 K-LMFG: „auf volle zehn Cent“). -/
theorem prozentAbgabe_zehn_cent (p b : Nat) : prozentAbgabe p b % 10 = 0 := by
  unfold prozentAbgabe
  omega

/-- Für jeden Prozentsatz `p` und jede Grundlage `b` (Cent) weicht der Prozentbetrag `r` höchstens fünf Cent vom genauen Wert `b · p / 100` ab:
    `100 · r ≤ b · p + 500` und `b · p < 100 · r + 500`. Genau fünf Cent über dem Vielfachen von zehn wird aufgerundet. -/
theorem prozentAbgabe_nah (p b : Nat) :
    100 * prozentAbgabe p b ≤ b * p + 500 ∧ b * p < 100 * prozentAbgabe p b + 500 := by
  unfold prozentAbgabe
  generalize b * p = x
  omega

/-- Beispiel: 30 % von 1 530 Cent sind 459 Cent, gerundet 460; 20 % sind 306, gerundet 310. -/
example : prozentAbgabe 30 1530 = 460 ∧ prozentAbgabe 20 1530 = 310 := by decide

/-- Eine größere Grundlage ergibt nie einen kleineren Prozentbetrag. -/
theorem prozentAbgabe_mono_grundlage (p : Nat) {b b' : Nat} (h : b ≤ b') : prozentAbgabe p b ≤ prozentAbgabe p b' := by
  unfold prozentAbgabe
  have := Nat.mul_le_mul_right p h
  omega

/-- Ein größerer Prozentsatz ergibt nie einen kleineren Prozentbetrag. -/
theorem prozentAbgabe_mono_satz (b : Nat) {p p' : Nat} (h : p ≤ p') : prozentAbgabe p b ≤ prozentAbgabe p' b := by
  unfold prozentAbgabe
  have := Nat.mul_le_mul_left b h
  omega

/-- In Tirol (20 %) ist die Abgabe für jede Zahl von ORF-Beiträgen nie höher als in Kärnten (30 %). -/
theorem orf_tirol_le_kaernten (n : Nat) :
    prozentAbgabe 20 (n * ORFBeitrG.Beitragspflicht.beitragMonat) ≤ prozentAbgabe 30 (n * ORFBeitrG.Beitragspflicht.beitragMonat) :=
  prozentAbgabe_mono_satz _ (by decide)

/-- Für jede Zahl `n ≥ 1` von ORF-Beiträgen zahlt man in der Steiermark (4,70 Euro je Beitrag) mehr als in Kärnten (30 vH, gerundet auf zehn Cent);
    bei `n = 0` ist beides null. Kärnten und Burgenland sind gleich (`Sonderabgaben.kaernten_wie_burgenland`). -/
theorem orf_kaernten_lt_steiermark (n : Nat) (h : 1 ≤ n) :
    prozentAbgabe 30 (n * ORFBeitrG.Beitragspflicht.beitragMonat) < n * 470 := by
  unfold prozentAbgabe ORFBeitrG.Beitragspflicht.beitragMonat
  omega

/-- Beispiel: Bei einem ORF-Beitrag zahlt man in Kärnten 4,60 Euro, in der Steiermark 4,70 Euro; bei 100 Beiträgen 459 gegen 470 Euro. -/
example : orfLandesabgabe .kaernten 1 = some 460 ∧ orfLandesabgabe .steiermark 1 = some 470 ∧
    orfLandesabgabe .kaernten 100 = some 45900 ∧ orfLandesabgabe .steiermark 100 = some 47000 := by decide

/-! ## Wien: Sportförderungsbeitrag und Umweltabgabe -/

/-- Der Beitrag ist abgerundet: Für jedes Entgelt und jeden Bruttonutzen weicht er um weniger als einen Cent vom genauen Wert (Grundlage mal Satz in Promille, geteilt durch 1000) ab. -/
theorem sportBeitrag_nah (st : Stand) (erm : Bool) (e b : Nat) :
    1000 * sportBeitrag st erm e b ≤ sportGrundlage e b * sportSatz st erm ∧
    sportGrundlage e b * sportSatz st erm < 1000 * sportBeitrag st erm e b + 1000 := by
  unfold sportBeitrag
  generalize sportGrundlage e b * sportSatz st erm = x
  omega

/-- Beispiel: 1 Cent Entgelt ergibt 0 Cent Beitrag, 80 Cent ergeben (12,5 vH, abgerundet) 10 Cent. -/
example : sportBeitrag .abMaerz2026 false 1 0 = 0 ∧ sportBeitrag .abMaerz2026 false 80 0 = 10 := by decide

/-- Die Bemessungsgrundlage wächst mit dem Entgelt und mit dem Bruttonutzen nie ab. -/
theorem sportGrundlage_mono {e e' b b' : Nat} (he : e ≤ e') (hb : b ≤ b') : sportGrundlage e b ≤ sportGrundlage e' b' := by
  unfold sportGrundlage
  omega

/-- Der Beitrag wächst mit dem Entgelt und dem Bruttonutzen nie ab (jeder Rechtsstand, voller und ermäßigter Satz). -/
theorem sportBeitrag_mono (st : Stand) (erm : Bool) {e e' b b' : Nat} (he : e ≤ e') (hb : b ≤ b') :
    sportBeitrag st erm e b ≤ sportBeitrag st erm e' b' := by
  unfold sportBeitrag
  exact Nat.div_le_div_right (Nat.mul_le_mul_right _ (sportGrundlage_mono he hb))

/-- Ein Euro (100 Cent) Bruttonutzen aus Speisen und Getränken wirkt nie stärker als ein Euro Entgelt: Mit Bruttonutzen `x` statt Entgelt `x` ist der Beitrag nie höher. -/
theorem sport_bruttonutzen_le_entgelt (st : Stand) (erm : Bool) (x : Nat) :
    sportBeitrag st erm 0 x ≤ sportBeitrag st erm x 0 := by
  unfold sportBeitrag
  apply Nat.div_le_div_right
  apply Nat.mul_le_mul_right
  unfold sportGrundlage
  omega

/-- Der ermäßigte Satz ergibt für jedes Entgelt und jeden Bruttonutzen und jeden Rechtsstand nie mehr als der volle. -/
theorem sport_ermaessigt_le (st : Stand) (e b : Nat) : sportBeitrag st true e b ≤ sportBeitrag st false e b := by
  unfold sportBeitrag
  apply Nat.div_le_div_right
  apply Nat.mul_le_mul_left
  cases st <;> decide

/-- Der Satz ab 1. 3. 2026 ergibt für jedes Entgelt und jeden Bruttonutzen und beide Sätze (voll, ermäßigt) nie weniger als der bisherige. -/
theorem sport_neu_ge_alt (erm : Bool) (e b : Nat) :
    sportBeitrag .bisFebruar2026 erm e b ≤ sportBeitrag .abMaerz2026 erm e b := by
  unfold sportBeitrag
  apply Nat.div_le_div_right
  apply Nat.mul_le_mul_left
  cases erm <;> decide

/-- Ab einer Bemessungsgrundlage von 40 Cent ist der Beitrag ab 1. 3. 2026 beim vollen Satz höher als bisher (12,5 gegen 10 vH: der Unterschied von 2,5 vH macht ab 40 Cent mindestens einen vollen Cent). -/
theorem sport_neu_gt_alt_ab_40 (e b : Nat) (h : 40 ≤ sportGrundlage e b) :
    sportBeitrag .bisFebruar2026 false e b < sportBeitrag .abMaerz2026 false e b := by
  simp only [sportBeitrag, sportSatz]
  generalize sportGrundlage e b = g at h ⊢
  omega

/-- Beispiel: Bei 40 Cent Entgelt sind es bisher 4 Cent, seither 5 Cent; bei 30 Cent beidemal 3 Cent (unter 40 Cent kann der Beitrag gleich bleiben; die Schwelle 40 ist hinreichend, nicht genau). -/
example : sportBeitrag .bisFebruar2026 false 40 0 = 4 ∧ sportBeitrag .abMaerz2026 false 40 0 = 5 ∧
    sportBeitrag .bisFebruar2026 false 30 0 = 3 ∧ sportBeitrag .abMaerz2026 false 30 0 = 3 := by decide

/-- Beispiel zur genauen Schwelle von `sport_neu_gt_alt_ab_40` (Review): Die kleinste Grundlage, ab der der Beitrag beim vollen Satz für **jede** größere Grundlage höher ist als bisher, ist 32 Cent
    (bei 31 Cent beidemal 3 Cent, bei 32 Cent bisher 3 und seither 4 Cent); der Satz mit 40 ist daher hinreichend, aber nicht scharf. -/
example : sportBeitrag .bisFebruar2026 false 31 0 = 3 ∧ sportBeitrag .abMaerz2026 false 31 0 = 3 ∧
    sportBeitrag .bisFebruar2026 false 32 0 = 3 ∧ sportBeitrag .abMaerz2026 false 32 0 = 4 := by decide

/-- Wiener Umweltabgabe § 4: Der Rahmen von 120 % des Aufwands ist genau `5 · Ertrag ≤ 6 · Aufwand`. -/
theorem umweltRahmen_gdw (ertrag aufwand : Nat) :
    umweltRahmenEingehalten ertrag aufwand = true ↔ 5 * ertrag ≤ 6 * aufwand := by
  unfold umweltRahmenEingehalten
  simp only [decide_eq_true_eq]
  omega

/-- Scharf: Für jeden Aufwand ist `⌊6 · Aufwand / 5⌋` Cent der höchste zulässige Ertrag; ein Cent mehr überschreitet den Rahmen. -/
theorem umweltRahmen_scharf (aufwand : Nat) :
    umweltRahmenEingehalten (6 * aufwand / 5) aufwand = true ∧ umweltRahmenEingehalten (6 * aufwand / 5 + 1) aufwand = false := by
  unfold umweltRahmenEingehalten
  constructor
  · simp only [decide_eq_true_eq]; omega
  · simp only [decide_eq_false_iff_not]; omega

/-- Beispiel: Bei einem Aufwand von 1.000 Euro (100 000 Cent) ist 1.200 Euro der höchste zulässige Ertrag (wie `Sonderabgaben.wien_umwelt_rahmen`). -/
example : 6 * 100000 / 5 = 120000 ∧ umweltRahmenEingehalten 120000 100000 = true ∧ umweltRahmenEingehalten 120001 100000 = false := by decide

/-! ## Kärnten: Motorbootabgabe -/

/-- Der Monatsbetrag in Cent; befreit ist 0 (Hilfsgröße für Vergleiche, kein Gesetzesbegriff). -/
def betragCent : Motorboot → Nat
  | .befreit => 0
  | .cent c => c

/-- Befreit ist für jede Fassung und Stufe genau unter 1 kW (10 Zehntel kW) oder bei Elektroantrieb unter 4,4 kW (44 Zehntel kW); Entfaltung der Definition `motorboot`,
    die nur die Befreiung nach der Antriebsleistung kennt (die übrigen Ausnahmen des § 3 K-MBAG sind nicht modelliert). -/
theorem motorboot_befreit_gdw (f : Fassung) (s : Stufe) (elektro : Bool) (k : Nat) :
    motorboot f s elektro k = .befreit ↔ (k < 10 ∨ (elektro = true ∧ k < 44)) := by
  unfold motorboot
  by_cases h : k < 10 ∨ (elektro = true ∧ k < 44)
  · simp [h]
  · simp only [h, ite_false]
    cases s <;> cases f <;> simp

/-- Beispiel: 0,9 kW befreit, 1,0 kW nicht; E-Antrieb 4,3 kW befreit, 4,4 kW nicht. -/
example : motorboot .stichtag2026 .geltend false 9 = .befreit ∧ motorboot .stichtag2026 .geltend false 10 ≠ .befreit ∧
    motorboot .ab2027 .geltend true 43 = .befreit ∧ motorboot .ab2027 .geltend true 44 ≠ .befreit := by decide

/-- Ohne Elektroantrieb wächst die Abgabe mit der Antriebsleistung nie ab (jede Fassung, jede Stufe; „befreit“ zählt 0). -/
theorem motorboot_kw_mono (f : Fassung) (s : Stufe) {k k' : Nat} (h : k ≤ k') :
    betragCent (motorboot f s false k) ≤ betragCent (motorboot f s false k') := by
  unfold motorboot
  by_cases h1 : k < 10
  · simp [h1, betragCent]
  · have h2 : ¬ k' < 10 := by omega
    simp only [h1, h2, or_false, Bool.false_eq_true, false_and, ite_false]
    cases s <;> cases f <;> simp [betragCent] <;> omega

/-- Mit Elektroantrieb ist die Abgabe ab 4,4 kW unabhängig von der Leistung (fester Monatsbetrag). -/
theorem motorboot_elektro_pauschal (f : Fassung) (s : Stufe) {k k' : Nat} (h : 44 ≤ k) (h' : 44 ≤ k') :
    motorboot f s true k = motorboot f s true k' := by
  unfold motorboot
  have h1 : ¬ k < 10 := by omega
  have h2 : ¬ k' < 10 := by omega
  have h3 : ¬ k < 44 := by omega
  have h4 : ¬ k' < 44 := by omega
  simp [h1, h2, h3, h4]

/-- Beispiel: 5 kW und 50 kW Elektroantrieb zahlen dasselbe (1,25 Euro bis 2026, Grundbetrag); 20 kW ohne Elektroantrieb zahlen 38 Euro, 40 kW 76 Euro. -/
example : motorboot .stichtag2026 .grundbetrag true 50 = motorboot .stichtag2026 .grundbetrag true 500 ∧
    motorboot .stichtag2026 .grundbetrag false 200 = .cent 3800 ∧ motorboot .stichtag2026 .grundbetrag false 400 = .cent 7600 := by decide

/-- Der geltende Wert 2026 (Verordnung) ist für jede Leistung und jede Antriebsart nie niedriger als der Grundbetrag des Gesetzes. -/
theorem motorboot_geltend_ge_grundbetrag (elektro : Bool) (k : Nat) :
    betragCent (motorboot .stichtag2026 .grundbetrag elektro k) ≤ betragCent (motorboot .stichtag2026 .geltend elektro k) := by
  unfold motorboot
  by_cases h : k < 10 ∨ (elektro = true ∧ k < 44)
  · simp [h, betragCent]
  · simp only [h, ite_false]
    cases elektro <;> simp [betragCent] <;> omega

/-- Der Wechsel zum 1. 1. 2027 macht die Abgabe für keine Leistung und keine Antriebsart niedriger: Jeder Wert 2026 (Grundbetrag oder geltender Wert) ist nie höher als jeder Wert 2027
    (Grundbetrag oder geltend); die Frage dazu fragt nur nach dem geltenden Wert 2026. -/
theorem motorboot_2027_nicht_niedriger (s s' : Stufe) (elektro : Bool) (k : Nat) :
    betragCent (motorboot .stichtag2026 s elektro k) ≤ betragCent (motorboot .ab2027 s' elektro k) := by
  unfold motorboot
  by_cases h : k < 10 ∨ (elektro = true ∧ k < 44)
  · simp [h, betragCent]
  · simp only [h, ite_false]
    cases s <;> cases s' <;> cases elektro <;> simp [betragCent] <;> omega

/-- Beispiel: 20 kW: 49,80 Euro (Verordnung 2026) gegen 74,80 Euro (2027). -/
example : betragCent (motorboot .stichtag2026 .geltend false 200) = 4980 ∧ betragCent (motorboot .ab2027 .geltend false 200) = 7480 := by decide

/-- Die Gewerbsmäßigkeit (Anwendungsbedingung des § 3 Abs 2 K-MBAG im Modell) ist im Modell genau dann erfüllt (notwendige Bedingung; „nur dann anzunehmen“, der Nachweis nach Abs 3 ist nicht modelliert), wenn Konzessionsbetrieb und Absicht gegeben sind, die Einnahmen die Grenze der Fassung und Stufe
    übersteigen und die Betriebsstunden 70 übersteigen (nur das Auflösen der Definition). -/
theorem gewerbsmaessig_gdw (f : Fassung) (s : Stufe) (k a : Bool) (e b : Nat) :
    gewerbsmaessigAnzunehmen f s k a e b = true ↔ (k = true ∧ a = true ∧ gewerbeEinnahmenGrenze f s < e ∧ 70 < b) := by
  unfold gewerbsmaessigAnzunehmen
  simp only [Bool.and_eq_true, decide_eq_true_eq]
  constructor
  · rintro ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩
    exact ⟨h1, h2, h3, h4⟩
  · rintro ⟨h1, h2, h3, h4⟩
    exact ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩

/-- Die Gewerbsmäßigkeit wächst mit den Einnahmen und den Betriebsstunden: Wo die Bedingung für gewisse Werte erfüllt ist, auch für größere. -/
theorem gewerbsmaessig_mono (f : Fassung) (s : Stufe) (k a : Bool) {e e' b b' : Nat} (he : e ≤ e') (hb : b ≤ b')
    (h : gewerbsmaessigAnzunehmen f s k a e b = true) : gewerbsmaessigAnzunehmen f s k a e' b' = true := by
  rw [gewerbsmaessig_gdw] at h ⊢
  obtain ⟨h1, h2, h3, h4⟩ := h
  exact ⟨h1, h2, by omega, by omega⟩

/-- Die Einnahmengrenze ist ab 1. 1. 2027 strenger: Wo die Bedingung einer ausschließlich gewerbsmäßigen Verwendung in der Fassung 2027 erfüllt ist (7.000 Euro), ist sie es für jede Stufe auch in der Fassung 2026
    (5.000 oder 6.540 Euro); die Grenze steigt. -/
theorem gewerbsmaessig_ab2027_dann_2026 (s s' : Stufe) (k a : Bool) (e b : Nat)
    (h : gewerbsmaessigAnzunehmen .ab2027 s k a e b = true) : gewerbsmaessigAnzunehmen .stichtag2026 s' k a e b = true := by
  rw [gewerbsmaessig_gdw] at h ⊢
  obtain ⟨h1, h2, h3, h4⟩ := h
  refine ⟨h1, h2, ?_, h4⟩
  cases s <;> cases s' <;> simp only [gewerbeEinnahmenGrenze] at h3 ⊢ <;> omega

/-- Der geltende Wert 2026 (6.540 Euro) ist strenger als der Betrag des Gesetzes (5.000 Euro): Wo die Bedingung der Gewerbsmäßigkeit nach dem geltenden Wert erfüllt ist, auch nach dem Gesetz. -/
theorem gewerbsmaessig_geltend_dann_grundbetrag (k a : Bool) (e b : Nat)
    (h : gewerbsmaessigAnzunehmen .stichtag2026 .geltend k a e b = true) : gewerbsmaessigAnzunehmen .stichtag2026 .grundbetrag k a e b = true := by
  rw [gewerbsmaessig_gdw] at h ⊢
  obtain ⟨h1, h2, h3, h4⟩ := h
  refine ⟨h1, h2, ?_, h4⟩
  simp only [gewerbeEinnahmenGrenze] at h3 ⊢
  omega

/-- Beispiel: 7.001 Euro bei 71 Betriebsstunden: in der Fassung 2027 erfüllt und damit auch 2026 (Grundbetrag und geltender Wert); 6.000 Euro: 2026 nach dem Gesetz anzunehmen, nach dem geltenden Wert und 2027 nicht. -/
example : gewerbsmaessigAnzunehmen .ab2027 .grundbetrag true true 7001 71 = true ∧ gewerbsmaessigAnzunehmen .stichtag2026 .geltend true true 7001 71 = true ∧
    gewerbsmaessigAnzunehmen .stichtag2026 .grundbetrag true true 6000 71 = true ∧ gewerbsmaessigAnzunehmen .stichtag2026 .geltend true true 6000 71 = false ∧
    gewerbsmaessigAnzunehmen .ab2027 .grundbetrag true true 6000 71 = false := by decide

/-! ## Niederösterreich: Seuchenvorsorgeabgabe -/

/-- Sockel und Steigerungsbetrag in Cent je Fassung und Stufe (Hilfsgröße; entspricht dem `let` in `Sonderabgaben.seuche`). -/
def seucheWerte (f : Fassung) (s : Stufe) : Nat × Nat :=
  match s, f with
  | .grundbetrag, _ => (1500, 440)
  | .geltend, .stichtag2026 => (1500, 440)
  | .geltend, .ab2027 => (1690, 500)

/-- Geschlossene Form der Seuchenvorsorgeabgabe: bei Volumen null nichts, sonst Sockel plus Steigerungsbetrag mal die Zahl der angefangenen 1.000 Liter über 3.500. -/
theorem seuche_eq (f : Fassung) (s : Stufe) (l : Nat) :
    seuche f s l = if l = 0 then 0 else (seucheWerte f s).1 + (if l ≤ 3500 then 0 else (l - 3500 + 999) / 1000) * (seucheWerte f s).2 := by
  unfold seuche seucheWerte
  cases s <;> cases f <;> rfl

/-- Mehr Restmüllbehältervolumen kostet nie weniger (jede Fassung und Stufe). -/
theorem seuche_mono_liter (f : Fassung) (s : Stufe) {l l' : Nat} (h : l ≤ l') : seuche f s l ≤ seuche f s l' := by
  rw [seuche_eq, seuche_eq]
  cases s <;> cases f <;> simp only [seucheWerte] <;>
    by_cases h0 : l = 0 <;> by_cases h1 : l ≤ 3500 <;> by_cases h2 : l' = 0 <;> by_cases h3 : l' ≤ 3500 <;> simp [h0, h1, h2, h3] <;> omega

/-- Bis 3.500 Liter gilt für jedes Volumen über null (jede Fassung und Stufe) derselbe Betrag wie bei 1 Liter (der Sockel). -/
theorem seuche_bis_3500 (f : Fassung) (s : Stufe) {l : Nat} (h0 : 1 ≤ l) (h : l ≤ 3500) : seuche f s l = seuche f s 1 := by
  rw [seuche_eq, seuche_eq]
  cases s <;> cases f <;> simp only [seucheWerte] <;>
    by_cases h0 : l = 0 <;> by_cases h1 : l ≤ 3500 <;> simp [h0, h1] <;> omega

/-- Über 3.500 Liter ist der Betrag höher als der Sockel (jede Fassung und Stufe). -/
theorem seuche_ueber_3500 (f : Fassung) (s : Stufe) {l : Nat} (h : 3500 < l) : seuche f s 1 < seuche f s l := by
  rw [seuche_eq, seuche_eq]
  cases s <;> cases f <;> simp only [seucheWerte] <;>
    by_cases h0 : l = 0 <;> by_cases h1 : l ≤ 3500 <;> simp [h0, h1] <;> omega

/-- Ab 3.500 Liter steigt der Betrag je weitere 1.000 Liter um denselben Steigerungsbetrag (je angefangene 1.000 Liter, § 3). Der Steigerungsbetrag ist der Unterschied zwischen 4.500 und 3.500 Litern. -/
theorem seuche_schritt (f : Fassung) (s : Stufe) {l : Nat} (h : 3500 ≤ l) :
    seuche f s (l + 1000) = seuche f s l + (seuche f s 4500 - seuche f s 3500) := by
  rw [seuche_eq, seuche_eq, seuche_eq, seuche_eq]
  have h5 : ¬ l + 1000 ≤ 3500 := by omega
  cases s <;> cases f <;> simp only [seucheWerte] <;>
    by_cases h0 : l = 0 <;> by_cases h1 : l ≤ 3500 <;> simp [h0, h1, h5] <;> omega

/-- Der Wechsel zum 1. 1. 2027 macht für kein Volumen niedriger: Der geltende Wert 2026 ist nie höher als jeder Wert 2027. -/
theorem seuche_2027_nicht_niedriger (s s' : Stufe) (l : Nat) : seuche .stichtag2026 s l ≤ seuche .ab2027 s' l := by
  rw [seuche_eq, seuche_eq]
  cases s <;> cases s' <;> simp only [seucheWerte] <;>
    by_cases h0 : l = 0 <;> by_cases h1 : l ≤ 3500 <;> simp [h0, h1] <;> omega

/-- Beispiel: 3.500 Liter 15,00 Euro, 7.500 Liter 15,00 + 4 · 4,40 = 32,60 Euro (2026); der Schritt von 3.500 auf 4.500 Liter ist 4,40 Euro, von 4.500 auf 5.500 Liter ebenso. -/
example : seuche .stichtag2026 .geltend 3500 = 1500 ∧ seuche .stichtag2026 .geltend 7500 = 3260 ∧
    seuche .stichtag2026 .geltend 5500 = seuche .stichtag2026 .geltend 4500 + 440 := by decide

/-! ## Steiermark: Kurabgabe und Bauabgabe -/

/-- Die Kurabgabe ist genau dann `none` (Satz unzulässig), wenn der Satz einen Euro je Nacht überschreitet, für jede Nächtezahl, jedes Alter und jeden Wohnsitz (§ 3 Abs 1). -/
theorem kurabgabe_none_gdw (satz naechte alter : Nat) (hw : Bool) : kurabgabe satz naechte alter hw = none ↔ 100 < satz := by
  unfold kurabgabe
  by_cases h : satz ≤ 100
  · have h' : ¬ 100 < satz := by omega
    simp only [h, h', ite_true]
    split <;> simp
  · have h' : 100 < satz := by omega
    simp [h, h']

/-- Ein Kind unter 15 Jahren und eine Person mit Hauptwohnsitz im Kurort zahlen bei jedem zulässigen Satz und jeder Nächtezahl nichts (§ 2 Abs 2 lit a und b). -/
theorem kurabgabe_befreit (satz naechte alter : Nat) (hw : Bool) (hs : satz ≤ 100) (hb : alter < 15 ∨ hw = true) :
    kurabgabe satz naechte alter hw = some 0 := by
  unfold kurabgabe
  simp [hs, hb]

/-- Alle anderen (ab 15 Jahren, ohne Hauptwohnsitz im Kurort) zahlen bei jedem zulässigen Satz im Modell genau Satz mal Nächte. Aussage über das Modell: die übrigen Ausnahmen
    des § 2 Abs 2 (unterhaltsberechtigte Familienangehörige, lit c bis i) und die Ermäßigung nach Abs 3 sind nicht modelliert, nach dem Gesetz zahlen auch solche Personen unter Umständen nichts oder weniger. -/
theorem kurabgabe_voll (satz naechte alter : Nat) (hs : satz ≤ 100) (ha : 15 ≤ alter) :
    kurabgabe satz naechte alter false = some (satz * naechte) := by
  unfold kurabgabe
  have : ¬ alter < 15 := by omega
  simp [hs, this]

/-- Die Kurabgabe beträgt nie mehr als einen Euro je Nacht: Wo ein Betrag `c` herauskommt, gilt `c ≤ 100 · Nächte` (der Höchstbetrag von 1 Euro für die Übernachtung, § 3 Abs 1). -/
theorem kurabgabe_hoechstens (satz naechte alter : Nat) (hw : Bool) {c : Nat} (h : kurabgabe satz naechte alter hw = some c) :
    c ≤ 100 * naechte := by
  unfold kurabgabe at h
  by_cases hs : satz ≤ 100
  · simp only [hs, ite_true, Option.some.injEq] at h
    split at h
    · omega
    · have := Nat.mul_le_mul_right naechte hs
      omega
  · simp [hs] at h

/-- Beispiel: Satz 0,80 Euro, sieben Nächte: ein 14-Jähriger zahlt 0, ein 15-Jähriger 5,60 Euro (nicht mehr als 7 Euro); 1,01 Euro je Nacht ist unzulässig. -/
example : kurabgabe 80 7 14 false = some 0 ∧ kurabgabe 80 7 15 false = some 560 ∧ 560 ≤ 100 * 7 ∧ kurabgabe 101 7 15 false = none := by decide

/-- Die Bauabgabe ist abgerundet: Für jede Fläche weicht sie um weniger als einen Cent vom genauen Wert (Einheitssatz mal Bruttogeschoßfläche) ab; genau: `2 · Abgabe ≤ Einheitssatz · (2 · Erdgeschoss + übrige) < 2 · Abgabe + 2`. -/
theorem bauabgabe_nah (s : Stufe) (e u : Nat) :
    2 * bauabgabe s e u ≤ bauEinheitssatz s * (2 * e + u) ∧ bauEinheitssatz s * (2 * e + u) < 2 * bauabgabe s e u + 2 := by
  unfold bauabgabe
  generalize bauEinheitssatz s * (2 * e + u) = x
  omega

/-- Mehr Fläche (Erdgeschoss und übrige Geschosse) wird nie billiger. -/
theorem bauabgabe_mono (s : Stufe) {e e' u u' : Nat} (he : e ≤ e') (hu : u ≤ u') : bauabgabe s e u ≤ bauabgabe s e' u' := by
  unfold bauabgabe
  apply Nat.div_le_div_right
  apply Nat.mul_le_mul_left
  omega

/-- Der geltende Einheitssatz (Verordnung) ergibt für jede Fläche nie weniger als der Grundbetrag des Gesetzes. -/
theorem bauabgabe_geltend_ge (e u : Nat) : bauabgabe .grundbetrag e u ≤ bauabgabe .geltend e u := by
  unfold bauabgabe bauEinheitssatz
  apply Nat.div_le_div_right
  apply Nat.mul_le_mul_right
  decide

/-- Fläche im Erdgeschoss (zur Gänze berechnet) ist nie billiger als dieselbe Fläche in einem übrigen Geschoss (zur Hälfte berechnet):
    Verlegt man `x` m² vom übrigen Geschoss ins Erdgeschoss, sinkt die Abgabe nie. -/
theorem bauabgabe_erdgeschoss_teurer (s : Stufe) (e u x : Nat) : bauabgabe s e (u + x) ≤ bauabgabe s (e + x) u := by
  unfold bauabgabe
  apply Nat.div_le_div_right
  apply Nat.mul_le_mul_left
  omega

/-- Beispiel: 100 m² Erdgeschoss kosten beim Einheitssatz 13,04 Euro 1.304 Euro, 100 m² übriges Geschoss 652 Euro; 1 m² übriges Geschoss ergibt 652 Cent; 101 m² übrige Geschosse (65 852 Cent) kosten nicht mehr als 1 m² mehr im Erdgeschoss bei sonst 100 m² übrigen Geschossen (66 504 Cent). -/
example : bauabgabe .geltend 100 0 = 130400 ∧ bauabgabe .geltend 0 100 = 65200 ∧ bauabgabe .geltend 0 1 = 652 ∧
    bauabgabe .geltend 0 (100 + 1) ≤ bauabgabe .geltend (0 + 1) 100 := by decide

/-! ## Steiermark: die Vorschreibung der Bauabgabe -/

/-- Für reine Wohn- oder Vollflächen rechnet `errechnet` wie die Formel des Abs 3 (`bauabgabe`). -/
theorem errechnet_ohne_wirtschaft (s : Stufe) (e u : Nat) :
    errechnet (bauEinheitssatz s) ⟨⟨e, u⟩, ⟨0, 0⟩⟩ = bauabgabe s e u := by
  unfold errechnet bauabgabe Flaeche.gewichtet
  simp only [Nat.mul_zero, Nat.add_zero]
  rw [Nat.mul_left_comm]
  omega

/-- Abs 7: Dieselbe Fläche als landwirtschaftliche Betriebsfläche kostet höchstens ein Viertel (in Cent, mit Abrundung). -/
theorem betriebsflaeche_viertel (es : Nat) (f : Flaeche) :
    4 * errechnet es ⟨⟨0, 0⟩, f⟩ ≤ errechnet es ⟨f, ⟨0, 0⟩⟩ := by
  unfold errechnet
  simp only [Flaeche.gewichtet, Nat.mul_zero, Nat.add_zero, Nat.zero_add]
  rw [Nat.mul_left_comm es 4]
  omega

/-- Anrechnung (Abs 1 Satz 3): Vorschreibung plus verbrauchtes Guthaben ergibt genau den errechneten Betrag, was übrig ist, bleibt: nichts wird
erstattet und nichts geht verloren. -/
theorem anrechnung_ausgeglichen (es g : Nat) (f : BauFlaechen) (c r : Nat) (h : mitAnrechnung es g f = .betrag c r) :
    c + g = errechnet es f + r ∧ c ≤ errechnet es f := by
  unfold mitAnrechnung at h
  injection h with h1 h2
  omega

/-- Abs 8 Z 1 in der Auslegung des VwGH (2005/17/0005): Ohne Beitrag für den Altbestand wird die Wiedererrichtung wie ein Neubau behandelt, auch bei
gleichem Ausmaß; ebenso bei einem nach den Tatbeständen vor der Bauordnungsnovelle 1988 verjährten Anspruch (2002/17/0005). Ausgewiesen: Der Satz
entfaltet nur die Zweige der Definition. -/
theorem wiedererrichtung_ohne_beitrag_wie_neubau (d : Grundlagen.Datum) (alt neu : BauFlaechen) (g : Nat) :
    bauabgabeVorschreibung d (.wiedererrichtung alt neu .keinBeitrag) g = bauabgabeVorschreibung d (.neubau neu) g ∧
    bauabgabeVorschreibung d (.wiedererrichtung alt neu .verjaehrtVorNovelle1988) g = bauabgabeVorschreibung d (.neubau neu) g := by
  unfold bauabgabeVorschreibung
  cases bauEinheitssatzAm d <;> exact ⟨rfl, rfl⟩

/-- Mit entrichteter Abgabe und höchstens demselben Ausmaß (kleiner: Lesart, Annahme 6a von `Sonderabgaben`) entfällt die Vorschreibung, und das
Guthaben bleibt unberührt. -/
theorem wiedererrichtung_gleiches_ausmass (d : Grundlagen.Datum) (es : Nat) (hd : bauEinheitssatzAm d = some es) (alt neu : BauFlaechen)
    (h : neu.le alt = true) (g : Nat) : bauabgabeVorschreibung d (.wiedererrichtung alt neu .entrichtet) g = .entfaellt := by
  simp [bauabgabeVorschreibung, hd, h]

/-- Abs 2: Ein Umbau ohne neu gewonnene Fläche kostet nichts, ein Guthaben bleibt ganz erhalten. -/
theorem umbau_ohne_neue_flaeche (d : Grundlagen.Datum) (es : Nat) (hd : bauEinheitssatzAm d = some es) (f : BauFlaechen) (g : Nat) :
    bauabgabeVorschreibung d (.umbau f f) g = .betrag 0 g := by
  have h : f.le f = true := by simp [BauFlaechen.le]
  have z : errechnet es (f.zuwachs f) = 0 := by
    simp [errechnet, BauFlaechen.zuwachs, Flaeche.gewichtet]
  simp [bauabgabeVorschreibung, neugewonnen, hd, h, mitAnrechnung, z]

/-- Beispiele an den Grenztagen: Neubau mit 100 m² Erdgeschoss und 100 m² Obergeschoss (150 m² gewichtet). -/
theorem vorschreibung_grenztage :
    let f : BauFlaechen := ⟨⟨100, 100⟩, ⟨0, 0⟩⟩
    bauabgabeVorschreibung ⟨2021, 12, 31⟩ (.neubau f) 0 = .vorDemFassungsstand ∧
    bauabgabeVorschreibung ⟨2022, 1, 1⟩ (.neubau f) 0 = .betrag 171000 0 ∧
    bauabgabeVorschreibung ⟨2024, 12, 31⟩ (.neubau f) 0 = .betrag 171000 0 ∧
    bauabgabeVorschreibung ⟨2025, 1, 1⟩ (.neubau f) 0 = .betrag 195600 0 := by decide

/-- Beispiele zu Wiedererrichtung, Anrechnung, Zubau und Abs 7 (erfundene Zahlen, Zustellung 2026). -/
theorem vorschreibung_beispiele :
    let d : Grundlagen.Datum := ⟨2026, 3, 2⟩
    let alt : BauFlaechen := ⟨⟨100, 100⟩, ⟨0, 0⟩⟩
    let neu : BauFlaechen := ⟨⟨150, 100⟩, ⟨0, 0⟩⟩
    bauabgabeVorschreibung d (.wiedererrichtung alt alt .entrichtet) 0 = .entfaellt ∧
    bauabgabeVorschreibung d (.wiedererrichtung alt alt .keinBeitrag) 0 = .betrag 195600 0 ∧
    bauabgabeVorschreibung d (.wiedererrichtung alt alt .nurVorgeschrieben) 0 = .offen ∧
    bauabgabeVorschreibung d (.wiedererrichtung alt alt .verjaehrtVorNovelle1988) 0 = .betrag 195600 0 ∧
    bauabgabeVorschreibung d (.wiedererrichtung alt alt .verjaehrtNachBaubewilligung) 0 = .offen ∧
    bauabgabeVorschreibung d (.wiedererrichtung alt ⟨⟨80, 80⟩, ⟨0, 0⟩⟩ .entrichtet) 0 = .entfaellt ∧
    bauabgabeVorschreibung d (.wiedererrichtung alt neu .entrichtet) 0 = .betrag 65200 0 ∧
    bauabgabeVorschreibung d (.wiedererrichtung alt ⟨⟨150, 50⟩, ⟨0, 0⟩⟩ .entrichtet) 0 = .offen ∧
    bauabgabeVorschreibung d (.neubau alt) 100000 = .betrag 95600 0 ∧
    bauabgabeVorschreibung d (.neubau alt) 200000 = .betrag 0 4400 ∧
    bauabgabeVorschreibung d (.zubau alt neu) 0 = .betrag 65200 0 ∧
    bauabgabeVorschreibung d (.umbau neu alt) 7 = .betrag 0 7 ∧
    bauabgabeVorschreibung d (.umbau alt ⟨⟨150, 50⟩, ⟨0, 0⟩⟩) 0 = .offen ∧
    bauabgabeVorschreibung d (.zubau alt ⟨⟨300, 100⟩, ⟨0, 0⟩⟩) 0 = .betrag 260800 0 ∧
    bauabgabeVorschreibung d (.zubau alt ⟨⟨301, 100⟩, ⟨0, 0⟩⟩) 0 = .offen ∧
    bauabgabeVorschreibung d (.umbau alt ⟨⟨100, 301⟩, ⟨0, 0⟩⟩) 0 = .betrag 131052 0 ∧
    bauabgabeVorschreibung d (.zubau neu alt) 0 = .offen ∧
    bauabgabeVorschreibung d (.neubau ⟨⟨0, 0⟩, ⟨100, 100⟩⟩) 0 = .betrag 48900 0 ∧
    bauabgabeVorschreibung d .nebengebaeude 5000 = .entfaellt := by decide

end AustrianLawLean.LandesAbg.SonderabgabenAllaussagen
