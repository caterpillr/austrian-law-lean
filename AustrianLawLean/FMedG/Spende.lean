import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Entnahme, Spende und Aufbewahrung von Keimzellen (§§ 2b, 13, 14, 16, 17, 20, 22 FMedG)

Fassung: RIS, geltende Fassung am 12. Dezember 2026 (Fortpflanzungsmedizingesetz, Gesetzesnummer 10003046). FMedG § 2b
(`NOR40168513`, gilt bis 31. 3. 2027; ab 1. 4. 2027 `NOR40272353`), § 13 (`NOR40204956`), § 14 (`NOR40168501`), § 16
(`NOR40168503`), § 17 (`NOR40204957`), § 20 (`NOR40168506`), § 22 (`NOR40168508`). Quelle: RIS, CC BY 4.0.

Zitate:
* **§ 2b FMedG (bis 31. 3. 2027):** „(1) Samen, Eizellen sowie Hoden- und Eierstockgewebe dürfen auch für eine künftige
  medizinisch unterstützte Fortpflanzung entnommen und aufbewahrt werden, wenn ein körperliches Leiden oder dessen dem Stand
  der medizinischen Wissenschaft und Erfahrung entsprechende Behandlung eine ernste Gefahr bewirkt, dass eine Schwangerschaft
  nicht mehr durch Geschlechtsverkehr herbeigeführt werden kann. (2) Eizellen, die für eine dritte Person verwendet werden
  sollen, dürfen nur vom vollendeten 18. bis zum vollendeten 30. Lebensjahr entnommen werden.“
* **§ 2b FMedG (ab 1. 4. 2027, `NOR40272353`):** „(Anm.: Abs. 1 aufgehoben durch VfGH, BGBl. I Nr. 61/2025) (2) Eizellen,
  die für eine dritte Person verwendet werden sollen, dürfen nur vom vollendeten 18. bis zum vollendeten 30. Lebensjahr
  entnommen werden.“
* **§ 13 Abs 1 FMedG:** „Samen und Eizellen dritter Personen dürfen für eine medizinisch unterstützte Fortpflanzung nur
  verwendet werden, wenn diese Personen das 18. Lebensjahr vollendet haben und einer solchen Verwendung und der Erteilung von
  Auskünften nach § 20 der Krankenanstalt gegenüber schriftlich zugestimmt haben.“
* **§ 14 Abs 2 FMedG:** „Samen oder Eizellen dritter Personen dürfen für medizinisch unterstützte Fortpflanzungen in
  höchstens drei Ehen, eingetragenen Partnerschaften oder Lebensgemeinschaften verwendet werden.“
* **§ 16 Abs 1 FMedG:** „Die Überlassung von Samen oder Eizellen für eine medizinisch unterstützte Fortpflanzung darf nicht
  Gegenstand eines entgeltlichen Rechtsgeschäfts sein. Die Vereinbarung oder die Annahme einer Aufwandsentschädigung gilt als
  entgeltliches Rechtsgeschäft, wenn und soweit die Aufwandsentschädigung über die nachgewiesenen Barauslagen, die im
  Zusammenhang mit der medizinischen Behandlung bei der Überlassung von Samen oder Eizellen getätigt wurden, hinausgeht.“
* **§ 17 Abs 1 Satz 1 und 2 FMedG:** „Samen, Eizellen, entwicklungsfähige Zellen sowie Hoden- und Eierstockgewebe, die für
  eine medizinisch unterstützte Fortpflanzung verwendet werden sollen, dürfen nur in einer nach § 5 Abs. 2 zugelassenen
  Krankenanstalt, Samen auch durch einen Facharzt für Frauenheilkunde und Geburtshilfe, der eine Meldung gemäß § 5 Abs. 1
  erstattet hat, entnommen und bis auf Widerruf oder bis zum Tod der Person, von der sie stammen, aufbewahrt werden.
  Entwicklungsfähige Zellen dürfen jedoch höchstens zehn Jahre in einer nach § 5 Abs. 2 zugelassenen Krankenanstalt
  aufbewahrt werden.“
* **§ 20 Abs 2 Satz 1 FMedG:** „Dem mit dem Samen oder den Eizellen einer dritten Person gezeugten Kind ist auf dessen
  Verlangen nach Vollendung des 14. Lebensjahres Einsicht in die Aufzeichnungen nach § 15 Abs. 1 zu gewähren und daraus
  Auskunft zu erteilen.“
* **§ 22 FMedG** (Auszug): „(1) Wer […] 4. Samen oder Eizellen entgegen § 16 Abs. 1 entgeltlich überlässt bzw. entgegen
  nimmt oder Samen, Eizellen, entwicklungsfähige Zellen oder Personen entgegen § 16 Abs. 2 vermittelt, begeht eine
  Verwaltungsübertretung. (2) Eine Verwaltungsübertretung nach Abs. 1 ist zu ahnden 1. in den Fällen der Z 1, 3 und 4 mit
  Geldstrafe bis zu 50 000 Euro, bei Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu 14 Tagen; 2. im Fall der Z 2 mit
  Geldstrafe bis zu 10 000 Euro, bei Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu einer Woche.“

## Rechtsprechung

* **VfGH G52/2024** (6. 10. 2025, `ECLI:AT:VFGH:2025:G52.2024`, VfSlg 20750, Rechtssatz): »Aufhebung des §2b Abs1 FMedG idF BGBl I 35/2015. Fristsetzung: Inkrafttreten der Aufhebung mit Ablauf des 31.03.2027.« Und: »Die Entnahme und Lagerung von Eizellen (ausnahmslos) ist nach geltender Rechtslage unzulässig, wenn dafür keine medizinische Indikation iSd §2b Abs1 zweiter Halbsatz FMedG vorliegt.« Und: »Das ausnahmslose Verbot der Methode der medizinisch nicht indizierten Eizellentnahme und -aufbewahrung ist jedoch […] zur Erreichung solcher Ziele nicht erforderlich«. Der Wortlaut des Abs 1 ist als Erlaubnis gefasst („dürfen auch […] wenn“); dass er die Entnahme von **Eizellen** ohne Indikation verbietet, sagt der VfGH (`vorsorge_vor_april_2027`). Der Volltext (Rn 26) sagt dasselbe für Eierstockgewebe (`JFT_20251006_24G00052_00`): »Die Entnahme und Lagerung von Eizellen oder von Eierstockgewebe für eine künftige medizinisch unterstützte Fortpflanzung ohne einen solchen medizinischen Grund ("Social Egg Freezing") ist demnach unzulässig.« Für Samen und Hodengewebe sagt er es nicht; das Modell liest Abs 1 für sie ebenso als Verbot (Umkehrschluss aus „dürfen auch […] wenn“, **Lesart**). Zum Umfang der Aufhebung: »Die Formulierung der Bestimmung des §2b Abs1 FMedG lässt es im vorliegenden Kontext nicht zu, bei der Abgrenzung des Aufhebungsumfanges zwischen der Entnahme und Aufbewahrung von Eizellen und Eierstockgewebe einerseits und der Entnahme und Aufbewahrung von Samen und Hodengewebe andererseits zu differenzieren.« Aufgehoben ist also der ganze Abs 1. Der VfGH nennt außerdem den Zweck des Abs 2: »um einerseits die Entscheidungsfähigkeit der
  Spenderin und andererseits die Erfolgsaussichten einer In-vitro-Fertilisation mit den gespendeten Eizellen zu wahren«.
* Abfrage (RIS, 12. 12. 2026): `ris.py judikatur "FMedG §2b"`, `"FMedG §14"`, `"FMedG §20"` (Justiz): kein Treffer;
  `"FortpflanzungsmedizinG"` (VfGH): G52/2024 nennt §§ 2b Abs 1, 3, 17; G230/2021 und G8/2016 nennen §§ 14 und 20 nur als
  Gegenstand der Anträge. Landesverwaltungsgerichte (14. 12. 2026): Verwaltungsgericht Wien VGW-101/092/6960/2024
  (5. 8. 2024) zu § 20 Abs 2: Das Auskunftsrecht richtet sich gegen den, der die Aufzeichnungen besitzt; für Spenden vor dem
  Inkrafttreten des FMedG (1. Juli 1992) bestand keine Pflicht zu Aufzeichnungen. Beides ist nicht modelliert (`kindAuskunft`
  prüft nur das Alter).

## Spannungen

### Der VfGH liest die Erlaubnis des § 2b Abs 1 als ausnahmsloses Verbot der Eizellentnahme ohne Indikation und hebt ihn mit Ablauf des 31. März 2027 auf
**Art:** Höchstgericht

**Wortlaut:** § 2b Abs 1 FMedG (bis 31. 3. 2027): „Samen, Eizellen sowie Hoden- und Eierstockgewebe dürfen auch für eine
künftige medizinisch unterstützte Fortpflanzung entnommen und aufbewahrt werden, wenn ein körperliches Leiden oder dessen […]
Behandlung eine ernste Gefahr bewirkt, dass eine Schwangerschaft nicht mehr durch Geschlechtsverkehr herbeigeführt werden
kann.“ (`NOR40168513`); ab 1. 4. 2027: „(Anm.: Abs. 1 aufgehoben durch VfGH, BGBl. I Nr. 61/2025)“ (`NOR40272353`).

**Rechtsprechung:** VfGH G52/2024, 6. 10. 2025 (`ECLI:AT:VFGH:2025:G52.2024`): „Die Entnahme und Lagerung von Eizellen
(ausnahmslos) ist nach geltender Rechtslage unzulässig, wenn dafür keine medizinische Indikation iSd §2b Abs1 zweiter
Halbsatz FMedG vorliegt.“ und „Aufhebung des §2b Abs1 FMedG idF BGBl I 35/2015. Fristsetzung: Inkrafttreten der Aufhebung
mit Ablauf des 31.03.2027.“

**Modell:** Bis 31. 3. 2027 liest das Modell Abs 1 wie der VfGH als Verbot ohne Indikation (`Vorsorge.unzulaessig`; für
Samen und Hodengewebe als Lesart), ab dem 1. April 2027 gibt es `Vorsorge.keineSchrankeIn2b` aus: § 2b begrenzt die Entnahme
für die eigene künftige Fortpflanzung dann nicht mehr (die Altersgrenzen des Abs 2 für Eizellspenderinnen gelten weiter); ob ein anderes oder ein neues
Gesetz es tut, sagt das Modell nicht. Der Unterschied an einem Tag: `vorsorge_2026_ne_2027`.

## Befunde

* **Ein Tag Unterschied** (`vorsorge_2026_ne_2027`): Ohne medizinische Indikation ist die Entnahme am 31. 3. 2027 noch
  unzulässig, am 1. 4. 2027 begrenzt sie § 2b nicht mehr; bei bejahter Indikation ist sie vor der
  Aufhebung `zulaessig` (`vorsorge_beispiele`, 12. 12. 2026), ab 1. 4. 2027 gilt `keineSchrankeIn2b` für jede Wertung
  (`vorsorge_ab_april_2027`).
* **Altersgrenze nur für Eizellen** (`altersgrenze_nur_eizellen`, `samenspender_grenze`): Eine Spenderin von Eizellen muss
  bei der Entnahme 18 bis 29 Jahre alt sein (§ 2b Abs 2; „29“ nach der Lesart zum 30. Geburtstag unten), ein Spender von Samen
  nur das 18. Lebensjahr vollendet haben (§ 13 Abs 1; das Modell prüft das am Tag der Verwendung, **Lesart** nach „dürfen
  … nur verwendet werden, wenn“); mit 35 Jahren darf ein Mann Samen spenden, eine Frau keine Eizellen.
* **Grenzen beidseitig** (`spenderin_grenzen`, `kind_auskunft_grenze`, `drei_paare_grenze`, `barauslagen_grenze`): Die
  Entnahme bei einer Spenderin ist ab dem 18. Geburtstag zulässig, am Tag davor nicht; am Tag vor dem 30. Geburtstag noch, am
  30. Geburtstag nicht mehr (Konvention: vollendet mit dem Anfang des Geburtstags; dass „bis zum vollendeten 30. Lebensjahr“
  den 30. Geburtstag nicht mehr umfasst, ist **Lesart**). Das Kind hat das Einsichtsrecht ab dem 14. Geburtstag. Die Keimzellen
  einer Person dürfen für drei Paare verwendet werden, nicht für ein viertes. Eine Aufwandsentschädigung in Höhe der
  nachgewiesenen Barauslagen macht die Überlassung nicht entgeltlich, ein Cent mehr schon.
* **Keimzellen ohne Frist, Embryonen höchstens zehn Jahre** (`embryonen_zehn_jahre`): Samen und Eizellen dürfen bis auf
  Widerruf oder bis zum Tod aufbewahrt werden, entwicklungsfähige Zellen höchstens zehn Jahre (Ende nach § 902 Abs 2 ABGB;
  **Lesart**: der zehnte Jahrestag ist noch erlaubt).

## Nicht modelliert

* § 2b Abs 1 ab 1. 4. 2027 im Zusammenspiel mit anderen Bestimmungen (§§ 7, 9, 17): Der VfGH nennt Aufklärung, Beratung und
  Altersvoraussetzungen als mögliche begleitende Regeln; welche gelten, sagt das Modell nicht.
* § 13 Abs 2 (Höchstpersönlichkeit, Widerruf der Spende), § 14 Abs 1 (nur eine Krankenanstalt) und Abs 3 (keine Mischung),
  § 15 (Aufzeichnungen über Spender, 30 Jahre), § 16 Abs 2 (Vermittlungs- und Werbeverbot), § 17 Abs 2 (Zustimmung zur
  Überlassung), § 18 bis § 21, § 20 Abs 2 Satz 2 (Auskunft an die Eltern in Ausnahmefällen).
* §§ 23 bis 25 (Strafen für Ärzte und Krankenanstalten, Versuch, Verfall); von § 22 nur der Strafrahmen.
* Ob § 2b Abs 1 auf Fälle, die vor dem 1. 4. 2027 verwirklicht wurden, weiter anzuwenden ist (Art 140 Abs 7 B-VG, Anlassfall).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2b, 13, 14, 16, 17, 20, 22 FMedG, VfGH G52/2024 | `vorsorge_vor_april_2027`, `vorsorge_2026_ne_2027`, `altersgrenze_nur_eizellen`, `spenderin_grenzen`, `drei_paare_grenze`, `barauslagen_grenze`, `embryonen_zehn_jahre`, `kind_auskunft_grenze`

namespace AustrianLawLean.FMedG.Spende

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton Exakt)

/-! ## Entnahme für eine künftige Fortpflanzung (§ 2b Abs 1, VfGH G52/2024) -/

/-- Die Lage nach § 2b Abs 1: der Tag der Entnahme (Tatsache) und die medizinische Indikation (Wertung, Voreinstellung
    `offen`). -/
structure VorsorgeLage where
  /-- Tag der Entnahme. -/
  entnahme : Datum
  /-- § 2b Abs 1 (Wertung): Ein körperliches Leiden oder seine Behandlung bewirkt die ernste Gefahr, dass eine
      Schwangerschaft nicht mehr durch Geschlechtsverkehr herbeigeführt werden kann. -/
  ernsteGefahr : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 2b Abs 1 gilt bis zum Ablauf des 31. 3. 2027 (VfGH G52/2024: „Inkrafttreten der Aufhebung mit Ablauf des
    31.03.2027“). -/
def abs1Gilt (d : Datum) : Bool := Datum.le d ⟨2027, 3, 31⟩

/-- Ergebnis für die Entnahme und Aufbewahrung für eine künftige Fortpflanzung. -/
inductive Vorsorge where
  /-- Bis 31. 3. 2027: medizinische Indikation nach § 2b Abs 1 gegeben. -/
  | zulaessig
  /-- Bis 31. 3. 2027: keine Indikation; für Eizellen und Eierstockgewebe nach VfGH G52/2024 unzulässig, für Samen und Hodengewebe nach
      dem Umkehrschluss aus dem Wortlaut (**Lesart**). -/
  | unzulaessig
  /-- Bis 31. 3. 2027: Die Indikation ist offen und entscheidet das Ergebnis. -/
  | offen
  /-- Ab 1. 4. 2027: § 2b enthält keine Schranke für die Entnahme zur eigenen künftigen Fortpflanzung mehr (Abs 1
      aufgehoben; Abs 2 zur Spende von Eizellen gilt weiter). Nicht „erlaubt“: andere Regeln sind nicht modelliert. -/
  | keineSchrankeIn2b
  deriving DecidableEq, Repr

/-- § 2b Abs 1 in der Fassung nach dem Tag der Entnahme. -/
def vorsorge (l : VorsorgeLage) : Vorsorge :=
  if !abs1Gilt l.entnahme then .keineSchrankeIn2b
  else
    match l.ernsteGefahr with
    | .ja => .zulaessig
    | .nein => .unzulaessig
    | .offen => .offen

/-- **Rechtsprechungssatz (VfGH G52/2024), für Eizellen:** Bis 31. 3. 2027 ist die Entnahme ohne medizinische Indikation
    unzulässig. Der Wortlaut ist als Erlaubnis gefasst; das Verbot liest der VfGH aus ihm („ausnahmslos“), ebenso für
    Eierstockgewebe. Für Samen und Hodengewebe gilt der Satz im Modell auch, dort als **Lesart**. Ausgewiesen: Die Lesart steckt in `vorsorge`. -/
theorem vorsorge_vor_april_2027 (l : VorsorgeLage) (hd : abs1Gilt l.entnahme = true) (h : l.ernsteGefahr = .nein) :
    vorsorge l = .unzulaessig := by
  simp [vorsorge, hd, h]

/-- **Satz (Aufhebung, alle Tage ab 1. 4. 2027):** Ab dem 1. 4. 2027 begrenzt § 2b die Entnahme nicht mehr, wie immer die
    Wertung steht. -/
theorem vorsorge_ab_april_2027 (l : VorsorgeLage) (hd : Datum.le ⟨2027, 4, 1⟩ l.entnahme = true) :
    vorsorge l = .keineSchrankeIn2b := by
  have h : abs1Gilt l.entnahme = false := by
    simp only [abs1Gilt, Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hd ⊢
    simp only [Bool.or_eq_false_iff, Bool.and_eq_false_iff, decide_eq_false_iff_not, beq_eq_false_iff_ne]
    omega
  simp [vorsorge, h]

/-- **Satz (ein Tag Unterschied):** Ohne Indikation: am 31. 3. 2027 unzulässig, am 1. 4. 2027 keine Schranke in § 2b. -/
theorem vorsorge_2026_ne_2027 :
    vorsorge { entnahme := ⟨2027, 3, 31⟩, ernsteGefahr := .nein } = .unzulaessig ∧
    vorsorge { entnahme := ⟨2027, 4, 1⟩, ernsteGefahr := .nein } = .keineSchrankeIn2b := by
  decide

/-- Nicht-Leerheit: Indikation bejaht (zulässig) und offen (offen) vor der Aufhebung. -/
theorem vorsorge_beispiele :
    vorsorge { entnahme := ⟨2026, 12, 12⟩, ernsteGefahr := .ja } = .zulaessig ∧
    vorsorge { entnahme := ⟨2026, 12, 12⟩ } = .offen := by
  decide

/-- Die Lage als Eingabe: verfeinert, wenn sich nur die Wertung unterscheidet und verfeinert. -/
instance : Verfeinerbar VorsorgeLage :=
  ⟨fun l l' => ∃ w, l' = { l with ernsteGefahr := w } ∧ Wertung.Verfeinert l.ernsteGefahr w,
   fun l => l.ernsteGefahr ≠ .offen⟩

/-- Das Ergebnis als flacher Typ mit dem Offen-Ausgang `Vorsorge.offen`. -/
instance : Verfeinerbar Vorsorge := Verfeinerbar.flach Vorsorge.offen

/-- Die Wertung, an der `vorsorge` hängt: die Indikation, solange Abs 1 gilt; danach `nein` (der Ausgang ist dann fest). -/
def vorsorgeW (l : VorsorgeLage) : Wertung := Wertung.und (Wertung.ofBool (abs1Gilt l.entnahme)) l.ernsteGefahr

/-- **Satz (Monotonie und Exaktheit, `vorsorge`, Schnittstelle):** Entscheidet man die Wertung, verfeinert sich das Ergebnis,
    und es ist genau dann offen, wenn zwei Entscheidungen verschieden ausgehen. -/
theorem vorsorge_monoton_exakt : Monoton vorsorge ∧ Exakt vorsorge := by
  have hfix : ∀ l l' : VorsorgeLage, Verfeinerbar.Verfeinert l l' →
      (fun c => Wertung.und (Wertung.ofBool (abs1Gilt l'.entnahme)) c) =
      (fun c => Wertung.und (Wertung.ofBool (abs1Gilt l.entnahme)) c) := by
    rintro l _ ⟨w, rfl, _⟩; rfl
  have hm : Monoton vorsorgeW :=
    Grundlagen.WertungSchnittstelle.Monoton.zerlegt
      (g := fun (l : VorsorgeLage) (c : Wertung) => Wertung.und (Wertung.ofBool (abs1Gilt l.entnahme)) c)
      (r := fun l => l.ernsteGefahr)
      (fun _ _ _ h => Wertung.und_mono (Wertung.verfeinert_refl _) h) hfix
      (by rintro l _ ⟨w, rfl, hw⟩; exact hw)
  have he : Exakt vorsorgeW :=
    Grundlagen.WertungSchnittstelle.Exakt.zerlegt
      (g := fun (l : VorsorgeLage) (c : Wertung) => Wertung.und (Wertung.ofBool (abs1Gilt l.entnahme)) c)
      (r := fun l => l.ernsteGefahr)
      (fun _ => Grundlagen.WertungSchnittstelle.Exakt.ofBool_und _ Grundlagen.WertungSchnittstelle.exakt_wertung)
      hfix (fun l c h => ⟨{ l with ernsteGefahr := c }, ⟨c, rfl, h⟩, rfl⟩)
  refine Grundlagen.WertungSchnittstelle.flach_monoton_exakt Vorsorge.offen vorsorgeW
    (fun _ => .zulaessig) (fun l => if abs1Gilt l.entnahme then .unzulaessig else .keineSchrankeIn2b)
    (fun l => ?_) hm he (fun _ _ _ => rfl) (by rintro l _ ⟨w, rfl, _⟩; rfl)
    (fun _ => by decide) (fun l => by split <;> decide) (fun l _ => by split <;> decide)
  unfold vorsorge vorsorgeW
  cases hb : abs1Gilt l.entnahme <;> simp [Wertung.und, Wertung.ofBool]
  cases l.ernsteGefahr <;> rfl

/-! ## Spenderinnen und Spender (§ 2b Abs 2, § 13 Abs 1) -/

/-- § 2b Abs 2: Eizellen für eine dritte Person nur „vom vollendeten 18. bis zum vollendeten 30. Lebensjahr“ (Konvention
    `Grundlagen.Datum.vollendetAmAnfang`; **Lesart**: am 30. Geburtstag nicht mehr). -/
def spenderinAlterPasst (geburt entnahme : Datum) : Bool :=
  Datum.vollendetAmAnfang geburt entnahme 18 && !Datum.vollendetAmAnfang geburt entnahme 30

/-- Art der Keimzellen. -/
inductive Keimzelle where
  | samen
  | eizellen
  deriving DecidableEq, Repr

/-- § 13 Abs 1 (18. Lebensjahr vollendet, schriftliche Zustimmung zur Verwendung und zur Auskunft nach § 20; das Alter am
    Tag der Verwendung, **Lesart** nach „dürfen … nur verwendet werden, wenn“) und für Eizellen zusätzlich § 2b Abs 2 (Alter
    bei der Entnahme). -/
def spendeZulaessig (k : Keimzelle) (geburt entnahme verwendung : Datum) (schriftlichZugestimmt : Bool) : Bool :=
  schriftlichZugestimmt && Datum.vollendetAmAnfang geburt verwendung 18 &&
    (k != .eizellen || spenderinAlterPasst geburt entnahme)

/-- **Satz (Grenzen des § 2b Abs 2, beidseitig):** Geboren am 1. 7. 2000: Entnahme am 30. 6. 2018 nicht, am 1. 7. 2018 schon;
    am 30. 6. 2030 noch, am 1. 7. 2030 nicht mehr. -/
theorem spenderin_grenzen :
    spenderinAlterPasst ⟨2000, 7, 1⟩ ⟨2018, 6, 30⟩ = false ∧ spenderinAlterPasst ⟨2000, 7, 1⟩ ⟨2018, 7, 1⟩ = true ∧
    spenderinAlterPasst ⟨2000, 7, 1⟩ ⟨2030, 6, 30⟩ = true ∧ spenderinAlterPasst ⟨2000, 7, 1⟩ ⟨2030, 7, 1⟩ = false := by
  decide

/-- **Satz (Altersgrenze nur für Eizellen):** Geboren am 1. 1. 1991, Entnahme am 1. 6. 2026 (35 Jahre), schriftlich
    zugestimmt: Samen ja, Eizellen nein. -/
theorem altersgrenze_nur_eizellen :
    spendeZulaessig .samen ⟨1991, 1, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 9, 1⟩ true = true ∧
    spendeZulaessig .eizellen ⟨1991, 1, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 9, 1⟩ true = false := by
  decide

/-- **Satz (Grenze des § 13 Abs 1 für Samen, beidseitig):** Geboren am 1. 7. 2008: Verwendung am 30. 6. 2026 nicht, am
    1. 7. 2026 schon. -/
theorem samenspender_grenze :
    spendeZulaessig .samen ⟨2008, 7, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 6, 30⟩ true = false ∧
    spendeZulaessig .samen ⟨2008, 7, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 7, 1⟩ true = true := by
  decide

/-- **Satz (alle Fälle):** Ohne schriftliche Zustimmung ist keine Spende zulässig, in jedem Alter. Ausgewiesen. -/
theorem ohne_zustimmung_nie (k : Keimzelle) (g e v : Datum) : spendeZulaessig k g e v false = false := by
  simp [spendeZulaessig]

/-- **Satz (alle Fälle):** Ist eine Spende von Eizellen zulässig, ist auch eine Spende von Samen derselben Person am selben
    Tag zulässig (die Voraussetzungen für Samen sind eine Teilmenge). -/
theorem eizellen_strenger (g e v : Datum) (z : Bool) (h : spendeZulaessig .eizellen g e v z = true) :
    spendeZulaessig .samen g e v z = true := by
  simp only [spendeZulaessig, Bool.and_eq_true] at h ⊢
  exact ⟨h.1, by simp⟩

/-! ## Höchstens drei Paare (§ 14 Abs 2) und kein Entgelt (§ 16 Abs 1) -/

/-- § 14 Abs 2: Die Keimzellen einer dritten Person dürfen verwendet werden, wenn die Zahl der Ehen, eingetragenen
    Partnerschaften oder Lebensgemeinschaften, für die sie dann verwendet sind (einschließlich der neuen), höchstens drei
    ist. -/
def paareZulaessig (paareMitDerNeuen : Nat) : Bool := decide (paareMitDerNeuen ≤ 3)

/-- **Satz (Grenze, beidseitig):** drittes Paar ja, viertes nein. -/
theorem drei_paare_grenze : paareZulaessig 3 = true ∧ paareZulaessig 4 = false := by decide

/-- § 16 Abs 1 Satz 2: Eine Aufwandsentschädigung (in Cent) gilt als Entgelt, wenn und soweit sie die nachgewiesenen
    Barauslagen übersteigt. -/
def entgeltlich (entschaedigung barauslagen : Nat) : Bool := decide (barauslagen < entschaedigung)

/-- § 16 Abs 1 Satz 2 („soweit“): der Teil der Entschädigung, der als Entgelt gilt (in Cent). -/
def entgeltanteil (entschaedigung barauslagen : Nat) : Nat := entschaedigung - barauslagen

/-- **Satz (Grenze, beidseitig):** Barauslagen 412,50 €: Entschädigung in gleicher Höhe kein Entgelt, ein Cent mehr ist
    Entgelt (im Umfang dieses Cents). -/
theorem barauslagen_grenze :
    entgeltlich 41250 41250 = false ∧ entgeltlich 41251 41250 = true ∧ entgeltanteil 41251 41250 = 1 := by
  decide

/-- **Satz (alle Beträge):** Genau dann entgeltlich, wenn der Entgeltanteil positiv ist. -/
theorem entgeltlich_gdw_anteil (e b : Nat) : entgeltlich e b = true ↔ 0 < entgeltanteil e b := by
  simp [entgeltlich, entgeltanteil]
  omega

/-- § 22 Abs 2: Höchstbetrag der Geldstrafe in Euro und Höchstdauer der Ersatzfreiheitsstrafe in Tagen je Ziffer des Abs 1. -/
def strafrahmen22 (ziffer : Nat) : Option (Nat × Nat) :=
  match ziffer with
  | 1 | 3 | 4 => some (50000, 14)
  | 2 => some (10000, 7)
  | _ => none

/-- Ausgewiesen: Die entgeltliche Überlassung (§ 22 Abs 1 Z 4) kostet bis zu 50 000 Euro, das Zurverfügungstellen entgegen
    § 11 zweiter Satz oder § 14 Abs 1 (Z 2, etwa an eine zweite Krankenanstalt) bis zu 10 000 Euro; eine Ziffer 5 gibt es
    nicht; für die Z 1 und 3 gilt derselbe Rahmen wie für die Z 4. -/
theorem strafrahmen_beispiele :
    strafrahmen22 4 = some (50000, 14) ∧ strafrahmen22 2 = some (10000, 7) ∧ strafrahmen22 5 = none ∧
    strafrahmen22 1 = strafrahmen22 4 ∧ strafrahmen22 3 = strafrahmen22 4 := by
  decide

/-! ## Aufbewahrung (§ 17 Abs 1) und Auskunft an das Kind (§ 20 Abs 2) -/

/-- Was aufbewahrt wird (§ 17 Abs 1). -/
inductive Aufbewahrt where
  /-- Samen, Eizellen, Hoden- oder Eierstockgewebe: bis auf Widerruf oder bis zum Tod. -/
  | keimzellenOderGewebe
  /-- Entwicklungsfähige Zellen (§ 1 Abs 3: befruchtete Eizellen): höchstens zehn Jahre. -/
  | entwicklungsfaehigeZellen
  deriving DecidableEq, Repr

/-- § 17 Abs 1: Aufbewahrung am Stichtag noch zulässig (ohne Widerruf und zu Lebzeiten; für entwicklungsfähige Zellen bis
    zum zehnten Jahrestag des Beginns, Ende nach § 902 Abs 2 ABGB; **Lesart**: der Jahrestag ist noch erlaubt). -/
def aufbewahrungZulaessig (a : Aufbewahrt) (beginn stichtag : Datum) (widerrufenOderVerstorben : Bool) : Bool :=
  !widerrufenOderVerstorben &&
    match a with
    | .keimzellenOderGewebe => true
    | .entwicklungsfaehigeZellen => Datum.le stichtag (Datum.plusJahre beginn 10)

/-- **Satz (zehn Jahre, beidseitig, und keine Frist für Keimzellen):** Beginn 1. 2. 2017: Embryonen am 1. 2. 2027 noch, am
    2. 2. 2027 nicht mehr; Eizellen auch am 2. 2. 2027 und später. -/
theorem embryonen_zehn_jahre :
    aufbewahrungZulaessig .entwicklungsfaehigeZellen ⟨2017, 2, 1⟩ ⟨2027, 2, 1⟩ false = true ∧
    aufbewahrungZulaessig .entwicklungsfaehigeZellen ⟨2017, 2, 1⟩ ⟨2027, 2, 2⟩ false = false ∧
    aufbewahrungZulaessig .keimzellenOderGewebe ⟨2017, 2, 1⟩ ⟨2047, 2, 2⟩ false = true := by
  decide

/-- **Satz (alle Fälle):** Nach Widerruf oder Tod ist keine Aufbewahrung zulässig. Ausgewiesen. -/
theorem nach_widerruf_nie (a : Aufbewahrt) (b s : Datum) : aufbewahrungZulaessig a b s true = false := rfl

/-- § 20 Abs 2 Satz 1: Einsicht und Auskunft für das Kind „nach Vollendung des 14. Lebensjahres“ (Konvention
    `Grundlagen.Datum.vollendetAmAnfang`). -/
def kindAuskunft (geburtKind stichtag : Datum) : Bool := Datum.vollendetAmAnfang geburtKind stichtag 14

/-- **Satz (Grenze, beidseitig):** Geboren am 3. 5. 2013: am 2. 5. 2027 noch nicht, am 3. 5. 2027 schon. -/
theorem kind_auskunft_grenze :
    kindAuskunft ⟨2013, 5, 3⟩ ⟨2027, 5, 2⟩ = false ∧ kindAuskunft ⟨2013, 5, 3⟩ ⟨2027, 5, 3⟩ = true := by
  decide

/-! ## Anwendungen der allgemeinen Sätze auf Beispieldaten -/

/-- `vorsorge_vor_april_2027`: Entnahme am 15. 1. 2027 ohne Indikation. -/
example : vorsorge { entnahme := ⟨2027, 1, 15⟩, ernsteGefahr := .nein } = .unzulaessig :=
  vorsorge_vor_april_2027 _ (by decide) rfl

/-- `vorsorge_ab_april_2027`: Entnahme am 2. 5. 2028 bei offener Indikation. -/
example : vorsorge { entnahme := ⟨2028, 5, 2⟩ } = .keineSchrankeIn2b :=
  vorsorge_ab_april_2027 _ (by decide)

/-- `eizellen_strenger`: Eine 25-jährige Spenderin darf Eizellen spenden, also auch Samen spenden (im Modell). -/
example : spendeZulaessig .samen ⟨2001, 1, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 9, 1⟩ true = true :=
  eizellen_strenger _ _ _ _ (by decide)

/-- `ohne_zustimmung_nie`, `entgeltlich_gdw_anteil` und `nach_widerruf_nie` an Beispieldaten. -/
example : spendeZulaessig .samen ⟨1991, 1, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 9, 1⟩ false = false ∧
    (entgeltlich 50000 41250 = true ↔ 0 < entgeltanteil 50000 41250) ∧
    aufbewahrungZulaessig .keimzellenOderGewebe ⟨2017, 2, 1⟩ ⟨2020, 1, 1⟩ true = false :=
  ⟨ohne_zustimmung_nie _ _ _ _, entgeltlich_gdw_anteil _ _, nach_widerruf_nie _ _ _⟩

/-! ## Entschiedene Eingaben (Schnittstelle, Issue #948)

Das sind Aussagen über das Modell, nicht über das Recht. -/

/-- Ist die Indikation entschieden, ändert keine Verfeinerung die Lage zur Vorsorgeentnahme
    (`Grundlagen.WertungSchnittstelle.EntschiedenMaximal`). -/
theorem vorsorgeLage_entschiedenMaximal : Grundlagen.WertungSchnittstelle.EntschiedenMaximal VorsorgeLage := by
  refine ⟨fun l => ?_, fun l l' hl h => ?_⟩
  · exact ⟨_, rfl, Wertung.verfeinert_refl _⟩
  obtain ⟨c, rfl, hc⟩ := h
  obtain rfl := Grundlagen.WertungSchnittstelle.wertung_maximal.2 _ _ hl hc
  rfl

/-- Die Umkehrung dazu: Entschieden ist `VorsorgeLage` genau dann, wenn keine Verfeinerung etwas ändert. Damit ist
    `Entschieden` nach beiden Seiten festgelegt. -/
theorem vorsorgeLage_entschieden_gdw (x : VorsorgeLage) :
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden x ↔ ∀ y, Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert x y → y = x := by
  refine ⟨fun h y hy => vorsorgeLage_entschiedenMaximal.2 x y h hy, fun h => ?_⟩
  have ne : ∀ {w : Wertung}, Grundlagen.WertungSchnittstelle.entscheideWertung w .ja = w → w ≠ .offen := by
    intro w hw ho; subst ho; exact absurd hw (by decide)
  have he := h { x with ernsteGefahr := (Grundlagen.WertungSchnittstelle.entscheideWertung x.ernsteGefahr .ja) }
    ⟨_, rfl, Grundlagen.WertungSchnittstelle.entscheideWertung_verfeinert _ _⟩
  exact ne (congrArg VorsorgeLage.ernsteGefahr he)

/-- Ist die Indikation entschieden, ist auch das Ergebnis von `vorsorge` nicht offen. -/
theorem vorsorge_vollstaendig : Grundlagen.WertungSchnittstelle.Vollstaendig vorsorge :=
  Grundlagen.WertungSchnittstelle.Exakt.vollstaendig vorsorgeLage_entschiedenMaximal.2 vorsorge_monoton_exakt.2

/-- Nicht-Leerheit: Eine Lage zur Vorsorgeentnahme mit entschiedener Indikation. -/
example : Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden ({ entnahme := ⟨2026, 12, 12⟩, ernsteGefahr := .ja } : VorsorgeLage) := by
  show Wertung.ja ≠ .offen
  decide

/-- Anwendung: An entschiedenen Daten ändert keine Verfeinerung etwas. -/
example (y : VorsorgeLage) (h : Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert
    ({ entnahme := ⟨2026, 12, 12⟩, ernsteGefahr := .ja } : VorsorgeLage) y) :
    y = ({ entnahme := ⟨2026, 12, 12⟩, ernsteGefahr := .ja } : VorsorgeLage) :=
  (vorsorgeLage_entschieden_gdw _).1 (show Wertung.ja ≠ .offen by decide) y h

/-- Anwendung: Für entschiedene Daten ist das Ergebnis entschieden. -/
example : Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden (vorsorge
    ({ entnahme := ⟨2026, 12, 12⟩, ernsteGefahr := .ja } : VorsorgeLage)) :=
  vorsorge_vollstaendig _ (show Wertung.ja ≠ .offen by decide)

end AustrianLawLean.FMedG.Spende
