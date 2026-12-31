import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Wiener Kinder- und Jugendhilfegesetz 2013 (WKJHG 2013): Adoptionsvermittlung und Auskunft über die leiblichen Eltern (§ 49)

Fassung: RIS, abgerufen am 28. Dezember 2026. § 12: LWI40018339; § 49: LWI40004891 (ab 1. 1. 2014; der Abruf zum 20. 12. 2013 findet nichts).
Gesetzesnummer 20000259. Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

§ 49 (Wortlaut):
„7. Abschnitt Mitwirkung an der Adoption Grundsätze § 49. (1) Die Adoptionsvermittlung hat das Ziel, Kindern und
Jugendlichen die am besten geeigneten Adoptiveltern oder Adoptivelternteile zu verschaffen. Es muss die begründete
Aussicht bestehen, dass damit eine dem Verhältnis zwischen leiblichen Eltern und Kindern entsprechende Beziehung
hergestellt wird. Der Altersunterschied zwischen den Adoptiveltern und dem Kind muss mindestens 16 Jahre betragen.
Adoptiveltern müssen mindestens 25 Jahre alt sein. Die Interessen der Kinder und Jugendlichen sind vorrangig zu
beachten. (2) Die Adoptionsvermittlung und Eignungsbeurteilung sind dem Kinder- und Jugendhilfeträger vorbehalten. Die
Beratung, Vorbereitung und fachliche Begleitung von Adoptivwerberinnen und Adoptivwerbern sowie die Erstellung von
Berichten können durch private Kinder- und Jugendhilfeeinrichtungen erfolgen, wenn diese eine ordnungsgemäße Besorgung
dieser Aufgaben durch ausgebildete Fachkräfte gewährleisten. (3) Die Einhebung eines Entgelts für die
Adoptionsvermittlung ist unzulässig. (4) Informationen über die leiblichen Eltern beziehungsweise Elternteile sind zu
dokumentieren und 50 Jahre ab rechtskräftiger Bewilligung der Adoption aufzubewahren. Mit der Obsorge betraute
Personen können aus besonders wichtigen medizinischen oder sozialen Gründen darüber Auskunft verlangen, solange das
Adoptivkind das 14. Lebensjahr noch nicht vollendet hat. Nach Vollendung des 14. Lebensjahres steht dieses Recht dem
Adoptivkind selbst zu.“

§ 12 Abs 1 bis 3 (Auszug, LWI40018339): Kinder und Jugendliche haben das Recht, Auskünfte über die dem Träger „bekannten
Tatsachen ihres Privat- und Familienlebens zu erhalten“, soweit die Kenntnis zumutbar ist und keine überwiegenden
Interessen gefährdet werden; „sobald sie über die notwendige Einsichts- und Urteilsfähigkeit verfügen“ (ab 14 vermutet).
Abs 3: „Nach Erreichung der Volljährigkeit ist ihnen auf Verlangen Auskunft“ über alle bekannten Tatsachen zu erteilen,
soweit nicht überwiegende, berücksichtigungswürdige, persönliche Interessen anderer gefährdet werden.

## Lesarten

* **§ 12 neben § 49.** Die Herkunft gehört zum Privat- und Familienleben des Adoptivkindes. `auskunft49` ist der Anspruch
  nach § 49 Abs 4 allein; `auskunft` nimmt § 12 dazu und sagt darum nie „nein“, wo § 12 noch greifen kann. Vor der
  Volljährigkeit (§ 12 Abs 1 und 2: Zumutbarkeit, Einsichtsfähigkeit, Interessen) bleibt § 12 `offen`; danach entscheidet
  die Eingabe `interessenGefaehrdet`. Für Obsorgebetraute ist ein Anspruch aus § 12 Abs 4 nicht modelliert (`offen`).

* **Vermittlung, nicht Adoption.** § 49 Abs 1 steht unter den Grundsätzen der Adoptionsvermittlung. Ob eine Annahme an Kindes
  statt bewilligt wird, richtet sich nach §§ 191 ff ABGB (Modul `ABGB.Adoption`); § 193 ABGB verlangt dort nur, dass die
  Wahleltern 25 Jahre alt und älter als das Wahlkind sind, keinen Abstand von 16 Jahren.
* **‚Altersunterschied mindestens 16 Jahre‘** wird nach Tagen gerechnet: Der Elternteil hat am Geburtstag des Kindes sein
  16. Lebensjahr vollendet.
* **Alter 25** ist mit dem Anfang des 25. Geburtstags erreicht (§ 903 Satz 1 ABGB); Stichtag ist der Tag der Vermittlung.
* **Auskunft nach dem 14. Geburtstag** (Abs 4 Satz 4: „steht dieses Recht dem Adoptivkind selbst zu“). Ob das Kind dafür
  ebenfalls besonders wichtige Gründe braucht, ist offen: „dieses Recht“ kann das Recht mit seiner Voraussetzung meinen oder
  nicht. Ohne solche Gründe ist die Antwort `offen`.
* **Vor dem 14. Geburtstag** können nur die mit der Obsorge betrauten Personen verlangen, und nur aus besonders wichtigen
  medizinischen oder sozialen Gründen.

## Rechtsprechung

Abgefragt am 28. 12. 2026: `ris.py judikatur "KJHG Wr 2013" --gericht Lvwg` (12 Treffer) und `--gericht Vwgh` (4 Treffer);
keiner nennt § 49. Keine Rechtsprechung zu § 49 im Modell.

`ris.py judikatur "KJHG Wr 2013 §12" --gericht Lvwg`: LVwG Wien VGW-101/V/092/13301/2023, 11. 3. 2024
(ECLI:AT:LVWGWI:2024:VGW.101.V.092.13301.2023): Obsorgebetraute Eltern können das Einsichtsrecht für ihre noch nicht
einsichtsfähigen Kinder ausüben, beschränkt durch die Interessen nach § 12. Das Modell entscheidet das nicht und gibt für
Obsorgebetraute aus § 12 `offen`.

**Aufhebung durch den VfGH:** VfGH 17. 3. 2026, G 155/2025 und G 209/2025 (ECLI:AT:VFGH:2026:G155.2025), Spruch: »§12 und §15 Abs4
zweiter Satz des Wiener Kinder- und Jugendhilfegesetzes 2013, LGBl Nr 51/2013, werden als verfassungswidrig aufgehoben.« Die Aufhebung
tritt mit Ablauf des 30. April 2027 in Kraft, frühere Bestimmungen treten nicht wieder in Kraft; einen Ausspruch nach Art 140 Abs 7
B-VG zu früheren Tatbeständen enthält der Spruch nicht. Damit bleibt das Gesetz auf vor dem Fristablauf verwirklichte Tatbestände,
ausgenommen den Anlassfall, weiter anzuwenden (`Grundlagen.Stufenbau.anwendbarOhneUnionsrecht`). Ob eine nach dem 30. April 2027
gestellte Anfrage an einen solchen Tatbestand anknüpft, ist offen; `auskunft` nimmt den angegebenen Tag als Tag der Anfrage. VwGH 30. 6. 2026,
Ra 2024/11/0053 (ECLI:AT:VWGH:2026:RA2024110053.L01) nennt die Kundmachung (LGBl. für Wien Nr. 7/2026); im Anlassfall waren die
Bestimmungen nicht mehr anzuwenden. Ob die Fassung LGBl. Nr. 32/2026 von der Aufhebung erfasst ist oder eine Neuregelung folgt, ist
nicht geklärt. Ab 1. Mai 2027 gibt `auskunft` darum aus § 12 nichts mehr her (`offen`, soweit § 49 nicht trägt).

## Geltungsbeginn

Gilt ab 1. 1. 2014 in der gelesenen Fassung; davor geben die Funktionen `none`. Die Strafbestimmungen (`WKJHG/Strafen.lean`)
gelten nach § 57 Abs 1 schon ab 16. 12. 2013; für § 49 führt das RIS keine Fassung zum 20. 12. 2013.

## Befunde

* **Die Landesregel ist strenger als das ABGB** beim Altersabstand: 16 Jahre für die Vermittlung
  (`sechzehn_jahre_abstand`, `zu_wenig_abstand`).
* **50 Jahre** ab rechtskräftiger Bewilligung sind die Informationen aufzubewahren (`aufbewahrung`).

## Nicht modelliert

* Abs 1 Satz 2 und 5 (Aussicht auf eine Eltern-Kind-Beziehung, Vorrang der Interessen), Abs 2 und 3, §§ 50 bis 52.
* Der Anlassfall der Aufhebung des § 12 (Art 140 Abs 7 B-VG): für ihn ist § 12 nicht mehr anzuwenden, auch für Tage bis zum
  30. April 2027; `auskunft` kennt ihn nicht.
* § 12 Abs 4 (Eltern und Pflegepersonen), Zumutbarkeit und Einsichtsfähigkeit nach § 12 Abs 1 und 2, Datenschutzrechte.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 49 WKJHG 2013 | `zu_wenig_abstand`, `aufbewahrung`, `volljaehrig_ohne_gruende`

namespace AustrianLawLean.WKJHG.Adoption

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung AustrianLawLean.Grundlagen.Datum

/-- Beginn der gelesenen Fassung. -/
def giltAb : Datum := ⟨2014, 1, 1⟩

/-- § 49 Abs 1: Erfüllt ein Adoptivelternteil die Altersvoraussetzungen am Tag `tag` für ein Kind? -/
def alterErfuellt (elternteil kind tag : Datum) : Option Bool :=
  if tag.lt giltAb then none
  else some (vollendetAmAnfang elternteil tag 25 && vollendetAmAnfang elternteil kind 16)

/-- Wer Auskunft über die leiblichen Eltern verlangt. -/
inductive Anfragende where
  | obsorgebetraute | adoptivkind
  deriving DecidableEq, Repr

/-- § 49 Abs 4 allein: `gruende` sind ‚besonders wichtige medizinische oder soziale Gründe‘. -/
def auskunft49 (wer : Anfragende) (kind tag : Datum) (gruende : Wertung) : Option Wertung :=
  if tag.lt giltAb then none
  else some
    (match wer, vollendetAmAnfang kind tag 14 with
     | .obsorgebetraute, false => gruende
     | .obsorgebetraute, true => .nein
     | .adoptivkind, false => .nein
     | .adoptivkind, true => oder gruende .offen)

/-- Letzter Tag, bevor die Aufhebung des § 12 durch den VfGH in Kraft tritt. -/
def paragraph12Bis : Datum := ⟨2027, 4, 30⟩

/-- § 49 Abs 4 zusammen mit § 12 (nach dem 30. 4. 2027 aus § 12 nur noch `offen`): Kann Auskunft über die leiblichen Eltern verlangt werden? -/
def auskunft (wer : Anfragende) (kind tag : Datum) (gruende interessenGefaehrdet : Wertung) : Option Wertung :=
  (auskunft49 wer kind tag gruende).map fun a =>
    match wer, vollendetAmAnfang kind tag 18 && tag.le paragraph12Bis with
    | .adoptivkind, true => oder a (nicht interessenGefaehrdet)
    | _, _ => oder a .offen

/-- § 49 Abs 4 Satz 1: Bis zu diesem Tag sind die Informationen aufzubewahren (50 Jahre ab rechtskräftiger Bewilligung). -/
def aufbewahrungBis (bewilligung : Datum) : Datum := bewilligung.plusJahre 50

/-- Weniger als 16 Jahre Abstand: die Vermittlung scheidet aus, gleichgültig wie alt der Elternteil ist. -/
theorem zu_wenig_abstand (e k tag : Datum) (h : tag.lt giltAb = false) (ha : vollendetAmAnfang e k 16 = false) :
    alterErfuellt e k tag = some false := by
  simp [alterErfuellt, h, ha]

/-- Bis 30. 4. 2027: Stehen keine Interessen anderer entgegen (`.nein`), erhält das volljährige Adoptivkind Auskunft. -/
theorem volljaehrig_ohne_gruende (k tag : Datum) (g w : Wertung) (h18 : vollendetAmAnfang k tag 18 = true)
    (h12 : tag.le paragraph12Bis = true)
    (h : auskunft .adoptivkind k tag g .nein = some w) : w = .ja := by
  unfold auskunft at h
  obtain ⟨a, _, rfl⟩ := Option.map_eq_some_iff.mp h
  simp only [h18, h12, Bool.and_true]
  cases a <;> rfl

/-- Ab der Bewilligung 50 Jahre: am selben Kalendertag, soweit es ihn gibt. -/
theorem aufbewahrung (j m t : Nat) (h : t ≤ tageImMonat (j + 50) m) :
    aufbewahrungBis ⟨j, m, t⟩ = ⟨j + 50, m, t⟩ ∨ m = 0 ∨ 12 < m := by
  by_cases h0 : m = 0
  · exact Or.inr (Or.inl h0)
  by_cases h1 : 12 < m
  · exact Or.inr (Or.inr h1)
  refine Or.inl ?_
  have hm : (m - 1 + 12 * 50) % 12 + 1 = m := by omega
  have hj : j + (m - 1 + 12 * 50) / 12 = j + 50 := by omega
  simp only [aufbewahrungBis, plusJahre, plusMonate, hm, hj, Nat.min_eq_left h]

/-! ## Beispiele -/

example : alterErfuellt ⟨2002, 1, 4⟩ ⟨2026, 1, 1⟩ ⟨2027, 1, 4⟩ = some true := by decide +kernel
example : alterErfuellt ⟨2002, 1, 5⟩ ⟨2026, 1, 1⟩ ⟨2027, 1, 4⟩ = some false := by decide +kernel
/-- 16 Jahre Abstand genügen, ein Tag weniger nicht. -/
theorem sechzehn_jahre_abstand : alterErfuellt ⟨2000, 3, 1⟩ ⟨2016, 3, 1⟩ ⟨2027, 1, 4⟩ = some true
    ∧ alterErfuellt ⟨2000, 3, 1⟩ ⟨2016, 2, 29⟩ ⟨2027, 1, 4⟩ = some false := by decide +kernel
example : alterErfuellt ⟨2000, 3, 1⟩ ⟨2016, 2, 29⟩ ⟨2027, 1, 4⟩ = some false :=
  zu_wenig_abstand _ _ _ (by decide) (by decide +kernel)
example : auskunft49 .obsorgebetraute ⟨2020, 5, 1⟩ ⟨2027, 1, 4⟩ .ja = some .ja := by decide +kernel
example : auskunft49 .obsorgebetraute ⟨2020, 5, 1⟩ ⟨2027, 1, 4⟩ .nein = some .nein := by decide +kernel
example : auskunft49 .obsorgebetraute ⟨2013, 1, 4⟩ ⟨2027, 1, 4⟩ .ja = some .nein := by decide +kernel
example : auskunft49 .adoptivkind ⟨2013, 1, 5⟩ ⟨2027, 1, 4⟩ .ja = some .nein := by decide +kernel
example : auskunft49 .adoptivkind ⟨2013, 1, 4⟩ ⟨2027, 1, 4⟩ .nein = some .offen := by decide +kernel
example : auskunft49 .adoptivkind ⟨2013, 1, 4⟩ ⟨2027, 1, 4⟩ .ja = some .ja := by decide +kernel
example : auskunft .obsorgebetraute ⟨2020, 5, 1⟩ ⟨2027, 1, 4⟩ .nein .nein = some .offen := by decide +kernel
example : auskunft .adoptivkind ⟨2013, 1, 5⟩ ⟨2027, 1, 4⟩ .nein .nein = some .offen := by decide +kernel
-- Aufhebung des § 12: am 30. 4. 2027 noch ja, ab 1. 5. 2027 offen.
example : auskunft .adoptivkind ⟨2007, 1, 1⟩ ⟨2027, 4, 30⟩ .nein .nein = some .ja := by decide +kernel
example : auskunft .adoptivkind ⟨2007, 1, 1⟩ ⟨2027, 5, 1⟩ .nein .nein = some .offen := by decide +kernel
/- Am 18. Geburtstag greift § 12 Abs 3, am Tag davor noch nicht. -/
example : auskunft .adoptivkind ⟨2009, 1, 4⟩ ⟨2027, 1, 4⟩ .nein .nein = some .ja := by decide +kernel
example : auskunft .adoptivkind ⟨2009, 1, 5⟩ ⟨2027, 1, 4⟩ .nein .nein = some .offen := by decide +kernel
example : auskunft .adoptivkind ⟨2007, 1, 1⟩ ⟨2027, 1, 4⟩ .nein .ja = some .offen := by decide +kernel
example : auskunft .adoptivkind ⟨2013, 1, 4⟩ ⟨2013, 12, 31⟩ .ja .nein = none := by decide
example : aufbewahrungBis ⟨2027, 3, 15⟩ = ⟨2077, 3, 15⟩ := by decide
example : (.ja : Wertung) = .ja :=
  volljaehrig_ohne_gruende ⟨2007, 1, 1⟩ ⟨2027, 1, 4⟩ .nein .ja (by decide +kernel) (by decide) (by decide +kernel)
example : aufbewahrungBis ⟨2027, 3, 15⟩ = ⟨2077, 3, 15⟩ ∨ 3 = 0 ∨ 12 < 3 := aufbewahrung 2027 3 15 (by decide)

end AustrianLawLean.WKJHG.Adoption
