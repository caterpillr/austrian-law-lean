import AustrianLawLean.PG1965.Ruhegenuss

/-!
# Pensionsgesetz 1965: Versorgungsgenuss der Hinterbliebenen (Witwen- und Witwerversorgung, Waisenversorgung, Abfindung; §§ 14, 15, 17, 18, 21 PG 1965)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Pensionsgesetz 1965 (PG 1965, Gesetzesnummer 10008210)
§ 14 (`NOR40134141`), § 15 (`NOR40229522`), § 17 (`NOR40265371`), § 18 (`NOR40229525`), § 21 (`NOR40066922`). Alle fünf Paragraphen lauten für das Fassungsdatum 1. Juni 2027 gleich (gleiche Dokumentnummern);
eine kundgemachte künftige Fassung gibt es nicht. Ein Gehaltsabschluss 2027 ist nicht kundgemacht und nicht modelliert. Der Ruhegenuss, von dem der Hinterbliebenenbezug ein Prozentsatz ist, steht in `PG1965.Ruhegenuss`.

Zitate:
* **§ 14 Abs 1 PG:** „Dem überlebenden Ehegatten gebührt ab dem auf den Todestag des Beamten folgenden Monatsersten ein monatlicher Versorgungsgenuss, wenn der Beamte an seinem Todestag Anspruch auf Ruhegenuss gehabt hat oder im Fall der mit Ablauf
  dieses Tages erfolgten Versetzung in den Ruhestand gehabt hätte.“
* **§ 14 Abs 2 PG:** „Der überlebende Ehegatte hat keinen Anspruch auf Versorgungsgenuß, wenn er am Sterbetag des Beamten das 35. Lebensjahr noch nicht vollendet hat. Dies gilt nicht, wenn 1. der Beamte an den Folgen eines Dienstunfalles oder einer
  Berufskrankheit gestorben ist, 2. die Ehe mindestens zehn Jahre gedauert hat, 3. aus der Ehe ein Kind hervorgegangen ist oder hervorgeht, 4. durch die Eheschließung ein Kind legitimiert worden ist oder 5. am Sterbetag des Beamten dem Haushalt
  des überlebenden Ehegatten ein anderes als in der Z 3 oder 4 genanntes Kind des verstorbenen Beamten angehört, das Anspruch auf Waisenversorgungsgenuß hat.“
* **§ 14 Abs 3 PG:** „Der überlebende Ehegatte hat ferner keinen Anspruch auf Versorgungsgenuß, wenn die Ehe erst während des Ruhestandes des Beamten geschlossen worden ist. Dies gilt nicht, wenn 1. die Ehe mindestens drei Jahre gedauert und der Altersunterschied
  der Ehegatten nicht mehr als 20 Jahre betragen hat oder die Ehe mindestens fünf Jahre gedauert und der Altersunterschied der Ehegatten nicht mehr als 25 Jahre betragen hat oder die Ehe mindestens zehn Jahre gedauert und der Altersunterschied der Ehegatten
  mehr als 25 Jahre betragen hat, 2. der Beamte nach der Eheschließung wieder in den Dienststand aufgenommen worden ist, 3. aus der Ehe ein Kind hervorgegangen ist oder hervorgeht, 4. durch die Eheschließung ein Kind legitimiert worden ist oder 5. am Sterbetag des
  Beamten dem Haushalt des überlebenden Ehegatten ein anderes als in der Z 3 oder 4 genanntes Kind des verstorbenen Beamten angehört, das Anspruch auf Waisenversorgungsgenuß hat.“
* **§ 15 Abs 1 PG:** „Das Ausmaß des Witwen- und Witwerversorgungsgenusses ergibt sich aus einem Prozentsatz des Ruhegenusses, der dem Beamten oder der Beamtin gebührte oder im Falle seines oder ihres Todes im Dienststand gebührt hätte, wenn er oder sie an seinem oder ihrem
  Todestag in den Ruhestand versetzt worden wäre.“
* **§ 15 Abs 2 PG:** „Zur Ermittlung des Prozentsatzes wird vorerst der Anteil der Berechnungsgrundlage des überlebenden Ehegatten oder der überlebenden Ehegattin in Prozent an der Berechnungsgrundlage des verstorbenen Beamten oder der verstorbenen Beamtin errechnet. Bei einem Anteil von 100%
  beträgt der Prozentsatz 40. Er erhöht oder vermindert sich für jeden Prozentpunkt des Anteils, der 100 unterschreitet oder übersteigt, um 0,3. Er ist jedoch nach oben hin mit 60 und nach unten hin mit Null begrenzt. Teile von Prozentpunkten des Anteils sind verhältnismäßig zu berücksichtigen.“
* **§ 15 Abs 3 Satz 1 PG:** „Berechnungsgrundlage des überlebenden oder verstorbenen Ehegatten oder der überlebenden oder verstorbenen Ehegattin ist jeweils das Einkommen nach Abs. 4 in den letzten zwei Kalenderjahren vor dem Todestag des Beamten oder der Beamtin, geteilt durch 24.“
* **§ 17 Abs 1 Satz 1 PG:** „Dem Kind eines verstorbenen Beamten, das das 18. Lebensjahr noch nicht vollendet hat, gebührt ab dem auf den Todestag des Beamten folgenden Monatsersten ein monatlicher Waisenversorgungsgenuss, wenn der Beamte an seinem Todestag Anspruch auf Ruhegenuss
  gehabt hat oder im Fall der mit Ablauf dieses Tages erfolgten Versetzung in den Ruhestand gehabt hätte.“
* **§ 17 Abs 2 PG:** „Dem Kind eines verstorbenen Beamten, das das 18., aber noch nicht das 27. Lebensjahr vollendet hat, gebührt auf Antrag ein monatlicher Waisenversorgungsgenuß, solange es sich in einer Schul- oder Berufsausbildung befindet, die seine Arbeitskraft überwiegend beansprucht.“
* **§ 17 Abs 3 PG:** „Dem Kind eines verstorbenen Beamten, das das 18. Lebensjahr vollendet hat, gebührt auf Antrag ein monatlicher Waisenversorgungsgenuß, wenn es seit der Vollendung des 18. Lebensjahres oder seit dem Ablauf des im Abs. 2 genannten Zeitraumes infolge Krankheit oder Behinderung erwerbsunfähig ist.“
* **§ 18 Abs 1 PG:** „Der Waisenversorgungsgenuß beträgt für jede Halbwaise 24% und für jede Vollwaise 36% des Ruhegenusses, der dem Beamten 1. gebührte oder 2. im Falle des Todes im Dienststand gebühren würde, wenn er an seinem Todestag in den Ruhestand versetzt worden wäre.“
* **§ 21 Abs 3 PG:** „Dem überlebenden Ehegatten des Beamten, der sich wiederverehelicht hat, gebührt eine Abfindung in der Höhe des Siebzigfachen des Versorgungsbezuges, der ihm für den Monat, in dem die neue Ehe geschlossen wurde, gebührte. Die Ergänzungszulage bleibt bei der Bemessung der Abfindung außer Betracht.“
* **§ 21 Abs 5 PG:** „Das Wiederaufleben des Versorgungsanspruches tritt mit der Auflösung oder Nichtigerklärung der letzten Ehe, frühestens jedoch fünf Jahre nach dem seinerzeitigen Erlöschen des Versorgungsanspruches ein.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "PG 1965 §15" --gericht Vwgh` (7 Treffer, mit Text gelesen); zu §§ 14, 17, 18 und 21 siehe `paket/AP133.json` (Feld `judikatur`).
* **VwGH 92/12/0024 (ECLI:AT:VWGH:1993:1992120024.X02), zu § 21 Abs 3:** „§ 21 Abs 3 PG stellt auf den Anspruch auf Witwerversorgung im Zeitpunkt der Schließung der neuen Ehe und nicht auf die zu diesem Zeitpunkt bezahlten Leistungen.“ Die Abfindung ist deshalb am Anspruch zu bemessen; `abfindung` rechnet mit dem
  gebührenden Versorgungsbezug des Monats der neuen Ehe.
* **VwGH 2011/12/0156 (ECLI:AT:VWGH:2012:2011120156.X01), zu § 15 Abs 3 und 4:** Bei der „Zuordnung seines Erwerbseinkommens zu den letzten zwei Kalenderjahren vor dem Ableben des Beamten“ sei „nicht der Zeitpunkt des Zuflusses der Nebengebühren, sondern vielmehr jener ihrer Gebührlichkeit maßgeblich“.
  Das Einkommen nach § 15 Abs 3 und 4 ist nicht modelliert (die Berechnungsgrundlagen sind Parameter).
Zur Rundung des Prozentsatzes in § 15 Abs 2 wurde keine Entscheidung gefunden (Lesart 1).

## Befunde

* **Gleiches Einkommen ergibt 40 % (`gleiches_einkommen_40_prozent`):** Verdient der überlebende Ehegatte so viel wie der Beamte, beträgt die Witwen- oder Witwerversorgung 40 % des Ruhegenusses. Je mehr er selbst verdient, desto weniger
  (`witwensatz_mono`); der Satz liegt immer zwischen 0 und 60 % (`witwensatz_in_grenzen`). Ab dem dreifachen Einkommen des Verstorbenen oder mehr ist der Satz null: 70 − 0,3 · 300 = −20, begrenzt auf 0 (`witwensatz_beispiele`).
* **Die zehnjährige Ehe rettet in jedem Fall den Anspruch bei später Heirat (`zehn_jahre_ehe_genuegt`):** Wurde die Ehe erst im Ruhestand geschlossen, genügen zehn Jahre Dauer unabhängig vom Altersunterschied (Abs 3 Z 1 deckt alle drei Altersunterschiede ab);
  sonst entscheidet das Zusammenspiel von Ehedauer und Altersunterschied (`witwenAnspruch_beispiele`).
* **Waisen:** Eine Halbwaise bekommt 24 %, eine Vollwaise 36 % des Ruhegenusses; die Vollwaise nie weniger (`vollwaise_nie_weniger`, `waisengenuss_beispiele`).
* **Der Anspruch fällt immer mit einem Monatsersten an (`versorgungBeginn_ist_monatserster`)** und nie am Todestag selbst, auch nicht bei Tod an einem Monatsersten (`versorgungBeginn_beispiele`).
* **Wiederaufleben frühestens fünf Jahre nach dem Erlöschen (`wiederaufleben_nie_vor_fuenf_jahren`).**

**Lesarten:**
1. Der Prozentsatz nach § 15 Abs 2 wird in Hundertstelprozent auf zwei Dezimalstellen kaufmännisch gerundet; das Gesetz verlangt nur die verhältnismäßige Berücksichtigung von Teilen der Prozentpunkte. Der Versorgungsgenuss wird auf den Cent kaufmännisch gerundet.
2. Das Alter (Abs 2, 35 Jahre; § 17, 18 und 27 Jahre) ist in vollen Lebensjahren am Sterbetag anzugeben; die Berechnung des Lebensalters steht in `Grundlagen.Lebensalter`.
3. Die Ehedauer in Abs 2 Z 2 und Abs 3 Z 1 wird in vollen Jahren übergeben; die Zusammenrechnung mehrerer Ehezeiten (Abs 4) ist nicht modelliert.

## Nicht modelliert

* Das Einkommen nach § 15 Abs 3 und 4 (zwei Kalenderjahre geteilt durch 24, Ausnahme vier Jahre, die Einkommensarten, § 15 Abs 5): Die Berechnungsgrundlagen sind Parameter. Der Versorgungsgenuss des früheren Ehegatten (§ 19, Unterhaltsdeckel), der Übergangsbeitrag (§ 16) und die Begünstigungen bei Tod im Dienststand (§ 20, Zurechnung von 15 Jahren oder nach § 9).
* Die Waisenversorgung für Studierende (§ 17 Abs 2a bis 2e: ernsthaftes und zielstrebiges Studium, Nachweiszeiträume), das Ruhen bei Einkünften (§ 17 Abs 4 bis 6), der Stiefkindanspruch (Abs 1 Satz 2) und die Anrechnung (§ 18 Abs 4).
* Das Erlöschen durch Verzicht, Verurteilung oder Verehelichung (§ 21 Abs 1 und 2), das Wiederaufleben außer dem Zeitpunkt (Abs 4: Verschuldensfragen; Abs 6: Anrechnung), die Höchstgrenzen bei mehreren Hinterbliebenen (§§ 22 ff.), die Ergänzungszulage (§ 26), die Erhöhung um Pflegegeld und der Pensionssicherungsbeitrag auf Hinterbliebenenleistungen (`PG1965.Ruhegenuss.sicherungsbeitrag` rechnet ihn für jede Geldleistung nach dem PG).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.PG1965.Hinterbliebene

open Grundlagen
open Grundlagen.Datum
open GehG.Bezuege
open PG1965.Ruhegenuss (rundeKaufm_mono)

/-! ## Anspruch des überlebenden Ehegatten (§ 14) -/

/-- Die Tatsachen für den Anspruch des überlebenden Ehegatten. -/
structure Ehegattenfall where
  /-- § 14 Abs 1: Der Beamte hatte am Todestag Anspruch auf Ruhegenuss oder hätte ihn bei Versetzung in den Ruhestand mit Ablauf des Tages gehabt. -/
  ruhegenussAnspruch : Bool
  /-- Alter des überlebenden Ehegatten am Sterbetag in vollen Jahren. -/
  alterBeiTod : Nat
  /-- Der Beamte ist an den Folgen eines Dienstunfalls oder einer Berufskrankheit gestorben (Abs 2 Z 1). -/
  dienstunfallTod : Bool
  /-- Die Dauer der Ehe in vollen Jahren. -/
  eheDauerJahre : Nat
  /-- Aus der Ehe ist ein Kind hervorgegangen oder hervorgeht, oder ein Kind wurde legitimiert (Abs 2 Z 3, 4; Abs 3 Z 3, 4). -/
  kindAusEhe : Bool
  /-- Dem Haushalt gehört ein anderes Kind des Verstorbenen an, das Anspruch auf Waisenversorgungsgenuss hat (Abs 2 Z 5, Abs 3 Z 5). -/
  kindImHaushalt : Bool
  /-- Die Ehe wurde erst während des Ruhestandes des Beamten geschlossen (Abs 3). -/
  eheImRuhestand : Bool
  /-- Der Altersunterschied der Ehegatten in vollen Jahren. -/
  altersunterschied : Nat
  /-- Der Beamte wurde nach der Eheschließung wieder in den Dienststand aufgenommen (Abs 3 Z 2). -/
  wiederImDienststand : Bool

/-- § 14 Abs 2 PG: Der Anspruch scheitert am Alter unter 35 Jahren, außer bei einer der Ausnahmen (Dienstunfalltod, Ehe mindestens zehn Jahre, Kind, Haushaltskind). -/
def alterspruefungBestanden (f : Ehegattenfall) : Bool :=
  decide (35 ≤ f.alterBeiTod) || f.dienstunfallTod || decide (10 ≤ f.eheDauerJahre) || f.kindAusEhe || f.kindImHaushalt

/-- § 14 Abs 3 PG: Eine erst im Ruhestand geschlossene Ehe begründet nur bei einer der Ausnahmen einen Anspruch (Z 1: Dauer und Altersunterschied; Z 2 Wiederaufnahme; Z 3 bis 5 Kinder). -/
def ruhestandsehePruefungBestanden (f : Ehegattenfall) : Bool :=
  !f.eheImRuhestand ||
    (decide (3 ≤ f.eheDauerJahre ∧ f.altersunterschied ≤ 20) || decide (5 ≤ f.eheDauerJahre ∧ f.altersunterschied ≤ 25) ||
      decide (10 ≤ f.eheDauerJahre ∧ 25 < f.altersunterschied)) ||
    f.wiederImDienststand || f.kindAusEhe || f.kindImHaushalt

/-- § 14 Abs 1 bis 3 PG: Hat der überlebende Ehegatte Anspruch auf Versorgungsgenuss? (Die Verurteilung und die Wiederverehelichung nach § 21 und der Antrag nach § 19 sind nicht modelliert.) -/
def witwenAnspruch (f : Ehegattenfall) : Bool :=
  f.ruhegenussAnspruch && alterspruefungBestanden f && ruhestandsehePruefungBestanden f

/-- Befund: Wurde die Ehe erst im Ruhestand geschlossen, genügen zehn Jahre Ehedauer unabhängig vom Altersunterschied (die drei Fälle der Z 1 decken jeden Altersunterschied ab). -/
theorem zehn_jahre_ehe_genuegt (f : Ehegattenfall) (h : 10 ≤ f.eheDauerJahre) : ruhestandsehePruefungBestanden f = true := by
  unfold ruhestandsehePruefungBestanden
  simp only [Bool.or_eq_true, Bool.not_eq_true', decide_eq_true_eq]
  omega

/-- Befund: Ohne Anspruch des Beamten auf Ruhegenuss gibt es keinen Versorgungsgenuss. -/
theorem kein_anspruch_ohne_ruhegenuss (f : Ehegattenfall) (h : f.ruhegenussAnspruch = false) : witwenAnspruch f = false := by
  simp [witwenAnspruch, h]

/-- Beispiele (alle Ausgänge): Unter 35 und Ehe unter zehn Jahre ohne Kind: kein Anspruch; mit Kind: Anspruch; Dienstunfalltod: Anspruch. Ruhestandsehe: 4 Jahre und 22 Jahre Altersunterschied nein, 4 Jahre und 18 Jahre ja, 6 Jahre und 24 Jahre ja,
    9 Jahre und 30 Jahre Altersunterschied nein, 10 Jahre und 30 Jahre ja. -/
theorem witwenAnspruch_beispiele :
    let basis : Ehegattenfall := { ruhegenussAnspruch := true, alterBeiTod := 30, dienstunfallTod := false, eheDauerJahre := 5, kindAusEhe := false, kindImHaushalt := false,
                                   eheImRuhestand := false, altersunterschied := 0, wiederImDienststand := false }
    witwenAnspruch basis = false ∧ witwenAnspruch { basis with kindAusEhe := true } = true ∧ witwenAnspruch { basis with dienstunfallTod := true } = true ∧
    witwenAnspruch { basis with alterBeiTod := 60, eheImRuhestand := true, eheDauerJahre := 4, altersunterschied := 22 } = false ∧
    witwenAnspruch { basis with alterBeiTod := 60, eheImRuhestand := true, eheDauerJahre := 4, altersunterschied := 18 } = true ∧
    witwenAnspruch { basis with alterBeiTod := 60, eheImRuhestand := true, eheDauerJahre := 6, altersunterschied := 24 } = true ∧
    witwenAnspruch { basis with alterBeiTod := 60, eheImRuhestand := true, eheDauerJahre := 9, altersunterschied := 30 } = false ∧
    witwenAnspruch { basis with alterBeiTod := 60, eheImRuhestand := true, eheDauerJahre := 10, altersunterschied := 30 } = true := by
  decide

/-- § 14 Abs 1 und § 17 Abs 1 PG: Der Anspruch fällt mit dem auf den Todestag folgenden Monatsersten an. -/
def versorgungBeginn (todestag : Datum) : Datum := folgemonatserster todestag

/-- Befund: Der Beginn liegt immer an einem Monatsersten. -/
theorem versorgungBeginn_ist_monatserster (d : Datum) : (versorgungBeginn d).tag = 1 := by
  unfold versorgungBeginn folgemonatserster
  split <;> rfl

/-- Beispiele: Tod am 9. 12. 2026: Beginn 1. 1. 2027. Tod am 1. 3. 2027 (Monatserster): Beginn 1. 4. 2027, nicht am Todestag. -/
theorem versorgungBeginn_beispiele :
    versorgungBeginn ⟨2026, 12, 9⟩ = ⟨2027, 1, 1⟩ ∧ versorgungBeginn ⟨2027, 3, 1⟩ = ⟨2027, 4, 1⟩ := by
  decide

/-! ## Ausmaß der Witwen- und Witwerversorgung (§ 15) -/

/-- § 15 Abs 2 PG: Der Prozentsatz des Ruhegenusses in Hundertstelprozent (4 000 = 40 %), aus der Berechnungsgrundlage `ue` des überlebenden und `v` des verstorbenen Ehegatten (Cent je Monat, § 15 Abs 3): Anteil 100 % ergibt 40 %; je Prozentpunkt Anteil darunter 0,3 Prozentpunkte mehr, darüber weniger;
    begrenzt auf 0 bis 60 %. Es gilt Satz = 70 − 0,3 · Anteil (in Prozent). Kaufmännisch auf zwei Dezimalstellen gerundet (**Lesart 1**). Hat der Verstorbene keine Berechnungsgrundlage (`v = 0`), lässt sich kein Anteil errechnen; das Modell gibt dann 0 zurück und erfindet keinen Satz
    (der Aufrufer muss diesen Fall gesondert beurteilen). -/
def witwensatz (ue v : Nat) : Nat := if v = 0 then 0 else min 6000 (rundeKaufm (7000 * v - 3000 * ue) v)

/-- Befund: Der Satz liegt immer zwischen 0 und 60 %. -/
theorem witwensatz_in_grenzen (ue v : Nat) : witwensatz ue v ≤ 6000 := by
  unfold witwensatz
  split
  · omega
  · exact Nat.min_le_left _ _

/-- Befund: Verdient der überlebende Ehegatte genauso viel wie der Beamte (Anteil 100 %), beträgt der Satz genau 40 %. -/
theorem gleiches_einkommen_40_prozent (v : Nat) (hv : 0 < v) : witwensatz v v = 4000 := by
  unfold witwensatz
  have h : 7000 * v - 3000 * v = 4000 * v := by omega
  have hne : v ≠ 0 := by omega
  simp only [hne, ite_false]
  rw [h, rundeKaufm_vielfaches 4000 v hv]
  decide

/-- Befund: Je höher das Einkommen des überlebenden Ehegatten, desto niedriger (nie höher) der Satz. -/
theorem witwensatz_mono (ue ue' v : Nat) (h : ue ≤ ue') : witwensatz ue' v ≤ witwensatz ue v := by
  unfold witwensatz
  split
  · omega
  · have := rundeKaufm_mono (7000 * v - 3000 * ue') (7000 * v - 3000 * ue) v (by omega)
    omega

/-- Beispiele (Grenzen und beide Richtungen): kein eigenes Einkommen (Anteil 0 %): 70 %, begrenzt auf 60 %; Anteil 50 %: 55 %; 100 %: 40 %; 150 %: 25 %; 200 %: 10 %; 233⅓ %: 0 %; 300 %: begrenzt auf 0. -/
theorem witwensatz_beispiele :
    witwensatz 0 400000 = 6000 ∧ witwensatz 200000 400000 = 5500 ∧ witwensatz 400000 400000 = 4000 ∧ witwensatz 600000 400000 = 2500 ∧
    witwensatz 800000 400000 = 1000 ∧ witwensatz 1200000 400000 = 0 ∧ witwensatz 100000 0 = 0 := by
  decide

/-- § 15 Abs 1 PG: Der monatliche Witwen- oder Witwerversorgungsgenuss in Cent: der Satz des Ruhegenusses `ruhegenuss` (Cent), kaufmännisch auf den Cent gerundet (**Lesart 1**). -/
def witwengenuss (ruhegenuss ue v : Nat) : Nat := rundeKaufm (ruhegenuss * witwensatz ue v) 10000

/-! ## Waisenversorgung (§§ 17, 18) -/

/-- § 17 Abs 1 bis 3 PG: Hat das Kind Anspruch auf Waisenversorgungsgenuss? Unter 18: ja (bei Anspruch des Beamten auf Ruhegenuss). 18 bis unter 27: auf Antrag bei Schul- oder Berufsausbildung (Abs 2) oder bei Anspruch auf Familienbeihilfe (Abs 2f);
    ab 18 bei Erwerbsunfähigkeit seit dem 18. Lebensjahr (Abs 3). Das Alter ist das in vollen Jahren am Stichtag. -/
def waisenAnspruch (ruhegenussAnspruch : Bool) (alter : Nat) (inAusbildung familienbeihilfe erwerbsunfaehigSeit18 : Bool) : Bool :=
  ruhegenussAnspruch &&
    (decide (alter < 18) || (decide (alter < 27) && (inAusbildung || familienbeihilfe)) || (decide (18 ≤ alter) && erwerbsunfaehigSeit18))

/-- § 18 Abs 1 PG: Der monatliche Waisenversorgungsgenuss in Cent: 24 % (Halbwaise) oder 36 % (Vollwaise) des Ruhegenusses, kaufmännisch auf den Cent gerundet (**Lesart 1**). -/
def waisengenuss (ruhegenuss : Nat) (vollwaise : Bool) : Nat := rundeKaufm (ruhegenuss * (if vollwaise then 36 else 24)) 100

/-- Befund: Die Vollwaise erhält nie weniger als die Halbwaise. -/
theorem vollwaise_nie_weniger (r : Nat) : waisengenuss r false ≤ waisengenuss r true := by
  unfold waisengenuss
  apply rundeKaufm_mono
  simp only [Bool.false_eq_true, ite_false, ite_true]
  omega

/-- Beispiele (alle Ausgänge): Ruhegenuss 3 000,00 Euro: Halbwaise 720,00 Euro, Vollwaise 1 080,00 Euro. Anspruch: 17 Jahre ja; 20 Jahre ohne Ausbildung nein, in Ausbildung ja, mit Familienbeihilfe ja; 27 Jahre nur bei Erwerbsunfähigkeit; ohne Ruhegenussanspruch des Beamten nie. -/
theorem waisengenuss_beispiele :
    waisengenuss 300000 false = 72000 ∧ waisengenuss 300000 true = 108000 ∧
    waisenAnspruch true 17 false false false = true ∧ waisenAnspruch true 20 false false false = false ∧ waisenAnspruch true 20 true false false = true ∧
    waisenAnspruch true 20 false true false = true ∧ waisenAnspruch true 27 true false false = false ∧ waisenAnspruch true 27 false false true = true ∧
    waisenAnspruch false 10 false false false = false := by
  decide

/-! ## Wiederverehelichung (§ 21) -/

/-- § 21 Abs 3 PG: Die Abfindung des überlebenden Ehegatten bei Wiederverehelichung in Cent: das Siebzigfache des Versorgungsbezugs für den Monat der neuen Ehe (ohne Ergänzungszulage). -/
def abfindung (versorgungsbezugMonat : Nat) : Nat := 70 * versorgungsbezugMonat

/-- § 21 Abs 5 PG (**Lesart**): Der Tag, an dem der Versorgungsanspruch wieder auflebt: mit der Auflösung der letzten Ehe, frühestens jedoch fünf Jahre nach dem Erlöschen des Anspruchs. -/
def wiederaufleben (erloschen aufloesung : Datum) : Datum :=
  if le (plusJahre erloschen 5) aufloesung then aufloesung else plusJahre erloschen 5

/-- Hilfssatz: Liegt `a` nicht vor oder auf `b`, so liegt `b` vor oder auf `a`. -/
theorem le_of_le_eq_false (a b : Datum) (h : le a b = false) : le b a = true := by
  simp only [le, Bool.or_eq_false_iff, Bool.and_eq_false_iff, Bool.or_eq_true, Bool.and_eq_true,
    decide_eq_false_iff_not, decide_eq_true_eq, beq_iff_eq, beq_eq_false_iff_ne, ne_eq] at h ⊢
  omega

/-- Befund: Das Wiederaufleben tritt nie vor fünf Jahren nach dem Erlöschen und nie vor der Auflösung der Ehe ein. -/
theorem wiederaufleben_nie_vor_fuenf_jahren (e a : Datum) :
    le (plusJahre e 5) (wiederaufleben e a) = true ∧ le a (wiederaufleben e a) = true := by
  unfold wiederaufleben
  by_cases h : le (plusJahre e 5) a = true
  · simp only [h, ite_true, true_and]
    simp [le]
  · have h' : le (plusJahre e 5) a = false := by simpa using h
    simp only [h', Bool.false_eq_true, ite_false]
    exact ⟨by simp [le], le_of_le_eq_false _ _ h'⟩

/-- Beispiel (beide Ausgänge): Erlöschen 1. 3. 2022, Auflösung der neuen Ehe 1. 6. 2025: Wiederaufleben erst 1. 3. 2027; Auflösung 15. 8. 2028: am 15. 8. 2028. -/
theorem wiederaufleben_beispiele :
    wiederaufleben ⟨2022, 3, 1⟩ ⟨2025, 6, 1⟩ = ⟨2027, 3, 1⟩ ∧ wiederaufleben ⟨2022, 3, 1⟩ ⟨2028, 8, 15⟩ = ⟨2028, 8, 15⟩ := by
  decide

/-- Beispiel: 70 mal 1 800,00 Euro. -/
example : abfindung 180000 = 12600000 := by decide

end AustrianLawLean.PG1965.Hinterbliebene
