import AustrianLawLean.ASVG.Beitragsgrundlage

/-!
# Arbeiterkammerumlage (§ 17 und § 61 AKG 1992)

Fassung: RIS, geltende Fassung am 7. Dezember 2026 (gleichlautend mit dem Abruf vom 8. Dezember), CC BY 4.0. Arbeiterkammergesetz 1992 (AKG 1992, BGBl. Nr. 626/1991): § 61 (`NOR40114698`) lautet im RIS zum 1. Jänner 2027 und zum 1. Jänner 2028 gleich;
§ 17 (`NOR12105789`). Die Vergütung für die Einhebung steht in der Verordnung BGBl. II Nr. 286/2008 (`NOR40101273`, § 1). Die Grundlage ist die allgemeine Beitragsgrundlage der Krankenversicherung (`ASVG.Beitragsgrundlage`).
Der **tatsächliche Umlagesatz** beschließt die Hauptversammlung der Bundesarbeitskammer (§ 61 Abs 2); der Beschluss steht nicht im RIS, das Modell hat den Satz als Parameter und prüft ihn nur gegen die Höchstgrenze.
**Keine Vollständigkeitsbehauptung.**

Zitate:
* **§ 61 Abs 1 und 2 AKG:** „Zur Bestreitung der Auslagen hebt jede Arbeiterkammer von den kammerzugehörigen Arbeitnehmern, die der Umlagepflicht unterliegen (§ 17), eine Umlage ein.“ „Die Höhe der Umlage wird für die
  einzelnen Arbeiterkammern von der Hauptversammlung der Bundesarbeitskammer beschlossen. Sie darf höchstens 0,5% der für die gesetzliche Krankenversicherung geltenden allgemeinen Beitragsgrundlage betragen, dabei darf
  die Höchstbeitragsgrundlage nach § 45 Abs. 1 lit. a des Allgemeinen Sozialversicherungsgesetzes, BGBl. Nr. 189/1955, in der jeweils geltenden Fassung, nicht überschritten werden.“
* **§ 61 Abs 3 AKG:** „Die Arbeitgeber haben für die bei ihnen beschäftigten umlagepflichtigen kammerzugehörigen Arbeitnehmer, für die sie gemäß § 58 Abs. 2 ASVG den Beitrag des Versicherten zur gesetzlichen Krankenversicherung
  schulden, die Arbeiterkammerumlage bei jeder Lohn- oder Gehaltszahlung vom Lohn oder Gehalt einzubehalten.“
* **§ 61 Abs 4 AKG (gekürzt):** „Die mit der Durchführung der gesetzlichen Krankenversicherung befassten Sozialversicherungsträger haben im übertragenen Wirkungsbereich die Arbeiterkammerumlage für die bei ihnen versicherten
  Arbeitnehmer von den Arbeitgebern (Abs. 3) oder – wenn der Arbeitnehmer selbst zur Abfuhr des Versichertenbeitrags zur gesetzlichen Krankenversicherung verpflichtet ist – vom Arbeitnehmer einzuheben und bis zum 20. des auf
  die Einzahlung folgenden Kalendermonats an die zuständige Arbeiterkammer abzuführen. […] Im Übrigen gelten für die Leistung, Erbringung und Rückzahlung der Umlage sowie hinsichtlich der Verzugszinsen die Bestimmungen über die
  Beiträge zur gesetzlichen Krankenversicherung (§§ 58 bis 62, 64, 65 bis 69 Abs. 1 ASVG).“
* **§ 61 Abs 6 AKG:** „Bis zur Abfuhr an den Sozialversicherungsträger ist die im Abzugswege eingehobene Arbeiterkammerumlage ein dem Arbeitgeber anvertrautes Gut. Sie gilt als im Abzugswege eingehoben, wenn dem Arbeitnehmer ein um die
  Arbeiterkammerumlage reduzierter Lohn oder Gehalt ausgezahlt wird.“
* **§ 17 Abs 1 und 2 AKG:** „Jeder kammerzugehörige Arbeitnehmer ist zur Leistung der Arbeiterkammerumlage (§ 61) verpflichtet.“ „Von der Umlagepflicht sind ausgenommen: 1. nach dem Berufsausbildungsgesetz oder nach gleichartigen
  Rechtsvorschriften in Berufsausbildung befindliche Arbeitnehmer; 2. Arbeitslose gemäß § 10 Abs. 1 Z 1.“
* **§ 1 der Verordnung BGBl. II Nr. 286/2008:** „Zur Abgeltung der Kosten für die Einhebung der Arbeiterkammerumlage gebührt den Trägern der Krankenversicherung nach dem ASVG und nach dem B-KUVG eine Vergütung in der Höhe von 1,5% der jeweils
  eingehobenen Umlagebeträge. Die Versicherungsträger sind berechtigt, diese Vergütung von den jeweils eingehobenen Umlagebeträgen einzubehalten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **VwGH 2003/08/0015 (21. Dezember 2005), Rechtssätze X01 und X02 (VwSlg. 16.789 A/2005):** Die Arbeiterkammerumlage ist „ausschließlich vom Dienstnehmer zu tragen ist (vgl. die §§ 17 Abs. 1 und 61 AKG 1992)“; der Dienstgeber haftet bei Nichtabzug (§ 61 Abs 4 AKG
  1992 mit § 67 Abs 10 ASVG) bei nur eingeschränktem Abzugsrecht (§ 60 Abs 1 ASVG) und kann daher durch einen Zahlungsbescheid in seinen Rechten verletzt sein. Bei Altersteilzeitgeld gilt die Beitragsgrundlage vor Herabsetzung der
  Normalarbeitszeit (§ 44 Abs 1 Z 10 ASVG) „auch für die Berechnung der Arbeiterkammerumlage“.
* **VwGH 2013/12/0075 (14. Oktober 2013), Rechtssatz X06:** bestätigt, dass die Arbeiterkammerumlage nach §§ 17 Abs 1 und 61 AKG 1992 ausschließlich vom Dienstnehmer zu tragen ist.
* Abfrage `ris.py judikatur "AKG §61" --gericht Vwgh`: 5 Treffer, alle gelesen; `--gericht Vfgh` und `--gericht Justiz`: 0 Treffer.

## Spannungen

Keine aus Rechtsprechung oder Materialien belegt.

## Befunde

* **Höchstens 0,5 Prozent bis zur Höchstbeitragsgrundlage (`hoechst_2026`, `ueber_hbg_gleich`):** Auf die Höchstbeitragsgrundlage 2026 (6 930 Euro im Monat) sind das höchstens 34,65 Euro im Monat; wer mehr verdient, zahlt genau diesen Höchstbetrag.
* **Den Betrag trägt der Arbeitnehmer, der Arbeitgeber behält ein (`abzug_arbeitgeber`, `selbst_abfuhr`):** Wo der Arbeitgeber den Versichertenbeitrag zur Krankenversicherung schuldet (§ 58 Abs 2 ASVG), behält er die Umlage ein und führt sie mit den
  Beiträgen ab; sonst ist der Arbeitnehmer zur Abfuhr verpflichtet (Abs 4).
* **Lehrlinge und Arbeitslose zahlen nicht (`lehrling_frei`, `arbeitslos_frei`):** § 17 Abs 2 nimmt in Berufsausbildung Befindliche und Arbeitslose aus; die Krankenversicherungsträger behalten 1,5 Prozent als Einhebungsvergütung ein
  (`netto_plus_verguetung`), die Kammer erhält den Rest.
* **Eine Befreiung für „Geringverdiener“ steht im AKG nicht:** § 17 kennt nur die zwei Ausnahmen; wer unter der Geringfügigkeitsgrenze verdient, hat keine Krankenversicherungs-Beitragsgrundlage und damit keine Grundlage nach § 61 Abs 2 (siehe Annahmen).

**Annahmen:** (1) Beträge in Cent, der Satz in Basispunkten (0,5 Prozent sind 50), wie `ASVG.Beitragsgrundlage.beitrag`; auf Cent abgerundet (der Normtext regelt die Rundung nicht). (2) Lesart: Die allgemeine Beitragsgrundlage des § 61 Abs 2
ist das laufende Entgelt bis zur Höchstbeitragsgrundlage (30 Tage mal der täglichen Höchstbeitragsgrundlage, `ASVG.Beitragsgrundlage.beitragsgrundlageMonat`); Sonderzahlungen sind nicht einbezogen (offen, ob und mit welcher Höchstgrenze die Umlage von
Sonderzahlungen zu erheben ist; keine Rechtsprechung dazu gefunden; § 54 ASVG regelt Sonderbeiträge mit eigener Höchstgrenze, das AKG nennt nur die „allgemeine Beitragsgrundlage“). Der Verweis auf „§ 45 Abs. 1 lit. a“ ASVG
geht ins Leere: § 45 Abs 1 ASVG hat heute keine Litera, die Höchstbeitragsgrundlage steht in § 45 Abs 1 in Verbindung mit § 108 ASVG; das Modell liest den Verweis so
(zur Herkunft des Verweises siehe unten). (3) Kammerzugehörigkeit (§ 10), Lehrling und Arbeitslosigkeit sind Eingaben ohne Vorgabe; wer ohne Krankenversicherungspflicht (geringfügig beschäftigt) arbeitet, hat keine Grundlage nach
§ 61 Abs 2 und zahlt keine Umlage (Lesart: der Wortlaut knüpft an die „für die gesetzliche Krankenversicherung geltenden allgemeinen Beitragsgrundlage“ an). (4) Die Vergütung von 1,5 Prozent wird auf Cent abgerundet.

## Herkunft des Verweises auf die „lit. a“ (Issue #895, teilweise)

Gesucht am 24. Dezember 2026 in den Entscheidungstexten des RIS (VwGH und OGH). § 45 Abs 1 ASVG war früher gegliedert; die
folgenden Stellen betreffen frühere Fassungen und entscheiden nichts über § 61 Abs 2 AKG:

* **Zwei Höchstbeträge:** VwGH 2114/58 (10. Februar 1960, `ECLI:AT:VWGH:1960:1958002114.X00`) gibt § 45 Abs 1 ASVG so wieder: »in der Krankenversicherung höchstens 80,-- S und in der Unfall-und Pensionsversicherung höchstens 120,-- S«.
* **Die lit. b war die Pensionsversicherung:** VwGH 2009/08/0106 (6. Juni 2012, `ECLI:AT:VWGH:2012:2009080106.X00`) zitiert einen älteren Verweis: »Höchstbeitragsgrundlage in der Pensionsversicherung (§ 45 Abs. 1 lit. b)«.
* **Die lit. a in der Umlage:** OGH 2 Ob 543/90 (25. April 1990, `ECLI:AT:OGH0002:1990:0020OB00543.9.0425.000`) referiert zur Umlage nach dem Arbeiterkammergesetz 1954 die Begründung des Berufungsgerichts, »wobei die Höchstbeitragsgrundlage nach § 45 Abs 1 lit a ASVG nicht überschritten werden dürfe«.
* **Die Gliederung fiel 1988 weg, vor dem AKG 1992:** OGH 9 ObS 26/89 (22. November 1989, `ECLI:AT:OGH0002:1989:009OBS00026.89.1122.000`) schreibt zu einem Verweis im IESG »§ 45 Abs 1 lit b ASVG (nunmehr § 45 Abs 1 ASVG)«.
  Dieselbe Entscheidung nennt die Novelle: »dem entspricht nunmehr seit der 45. ASVG-Novelle BGBl 1988/283 die Vorschrift des § 45 Abs 1 ASVG« (`ECLI:AT:OGH0002:1989:009OBS00026.89.1122.000`). Nach
  VwGH 98/08/0144 (22. Jänner 2003, `ECLI:AT:VWGH:2003:1998080144.X00`) ersetzte schon die Novelle BGBl. Nr. 283/1988 in § 314a Abs 5 ASVG den Ausdruck »(§ 45 Abs. 1 lit. b)« durch »(§ 45 Abs. 1)«.

**Schluss daraus** (keine Aussage einer Entscheidung): Der Verweis in § 61 Abs 2 AKG 1992 (BGBl. Nr. 626/1991) nannte schon bei der Erlassung eine
Litera, die es nicht mehr gab; die Formel stammt anscheinend aus dem früheren Arbeiterkammergesetz 1954. Die „lit. a“ meinte nach dem Zusammenhang den
Höchstbetrag der Krankenversicherung. Die Novelle BGBl. Nr. 283/1988 selbst, die Texte des Arbeiterkammergesetzes 1954 und die Materialien zum
AKG 1992 sind nicht gelesen.

## Nicht modelliert

* Die Kammerzugehörigkeit im Einzelnen (§ 10, Ausnahmen in Abs 2), die Zuständigkeit der einzelnen Arbeiterkammern, der Beschluss der Hauptversammlung, die Haftung des Dienstgebers bei Nichtabzug und das eingeschränkte Abzugsrecht (§ 60 Abs 1 und § 67 Abs 10 ASVG), die Fälligkeit und Verzugszinsen, die
  Sonderzahlungen, die Beiträge für Personen ohne Krankenversicherung, die Landarbeiterkammern (siehe `LWKammer.Landarbeiterkammer`). § 10 Abs 2 Z 6 AKG nimmt land- und forstwirtschaftliche Arbeiter und Angestellte von der Kammerzugehörigkeit aus, „unbeschadet des § 101 Abs. 2“
  (Zugehörigkeit nach dem Verfassungsgesetz von 1945 bleibt unberührt); dort, wo es keine Landarbeiterkammer gibt (nach Wegweisern Burgenland und Wien), gehören sie danach wohl der Arbeiterkammer an. Das Modell setzt die Kammerzugehörigkeit als Eingabe voraus.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 61 AKG, § 17 AKG, Verordnung BGBl. II Nr. 286/2008 (Umlage höchstens 0,5 Prozent bis zur Höchstbeitragsgrundlage, Einbehalt durch den Arbeitgeber, Vergütung), VwGH 2013/04/0100, Ra 2020/04/0089 | `umlage_hoechst`, `umlage_monoton`, `ueber_hbg_gleich`, `hoechst_2026`, `lehrling_frei`, `arbeitslos_frei`, `abzug_arbeitgeber`, `netto_plus_verguetung`

namespace AustrianLawLean.AKG.Umlage

open ASVG.Beitragsgrundlage

/-- Höchstsatz der Arbeiterkammerumlage in Basispunkten: 0,5 Prozent (§ 61 Abs 2). -/
def hoechstBp : Nat := 50

/-- Satz der Einhebungsvergütung in Tausendsteln der eingehobenen Umlage: 1,5 Prozent sind 15 Tausendstel (Verordnung BGBl. II Nr. 286/2008, § 1). -/
def verguetungPromille : Nat := 15

/-- Ein Beschluss der Hauptversammlung ist gültig, wenn der Satz 0,5 Prozent nicht übersteigt (§ 61 Abs 2). -/
def gueltig (bp : Nat) : Bool := decide (bp ≤ hoechstBp)

/-- Der Arbeitnehmer mit den Merkmalen, die § 61 und § 17 verlangen (Eingaben ohne Vorgabe). -/
structure Arbeitnehmer where
  /-- Kammerzugehörig nach § 10 AKG. -/
  kammerzugehoerig : Bool
  /-- In Berufsausbildung nach dem Berufsausbildungsgesetz oder gleichartigen Vorschriften (§ 17 Abs 2 Z 1). -/
  lehrling : Bool
  /-- Arbeitsloser nach § 10 Abs 1 Z 1 AKG (§ 17 Abs 2 Z 2). -/
  arbeitslos : Bool
  /-- Es besteht eine für die gesetzliche Krankenversicherung geltende allgemeine Beitragsgrundlage (Krankenversicherungspflicht). -/
  krankenversichert : Bool

/-- Umlagepflicht: kammerzugehörig, nicht ausgenommen (§ 17) und mit einer Grundlage in der Krankenversicherung (§ 61 Abs 2). -/
def umlagepflichtig (a : Arbeitnehmer) : Bool := a.kammerzugehoerig && !a.lehrling && !a.arbeitslos && a.krankenversichert

/-- Die Arbeiterkammerumlage eines Beitragszeitraums von einem vollen Kalendermonat (30 Tage) in Cent: `bp` Basispunkte der allgemeinen Beitragsgrundlage, höchstens bis zur Höchstbeitragsgrundlage `hbgTag` (Cent je Tag). -/
def umlage (bp hbgTag : Nat) (e : Entgelt) : Nat := beitrag (beitragsgrundlageMonat hbgTag e) bp

/-- Die Umlage eines Arbeitnehmers: null, wenn nicht umlagepflichtig. -/
def umlageMonat (a : Arbeitnehmer) (bp hbgTag : Nat) (e : Entgelt) : Nat :=
  if umlagepflichtig a then umlage bp hbgTag e else 0

/-- Wer führt die Umlage ab? Der Arbeitgeber behält sie ein (Abs 3), oder der Arbeitnehmer zahlt sie selbst an den Krankenversicherungsträger (Abs 4). -/
inductive Einhebung where
  /-- Der Arbeitgeber behält die Umlage vom Lohn ein und führt sie ab. -/
  | abzugDurchArbeitgeber
  /-- Der Arbeitnehmer ist selbst zur Abfuhr des Versichertenbeitrags verpflichtet und zahlt die Umlage selbst. -/
  | selbstAbfuhr
  deriving DecidableEq, Repr

/-- Abs 3 und 4: `arbeitgeberSchuldet` heißt, der Arbeitgeber schuldet den Beitrag des Versicherten nach § 58 Abs 2 ASVG. -/
def einhebung (arbeitgeberSchuldet : Bool) : Einhebung :=
  if arbeitgeberSchuldet then .abzugDurchArbeitgeber else .selbstAbfuhr

/-- Die Einhebungsvergütung der Träger in Cent: 1,5 Prozent der eingehobenen Umlage, abgerundet (Verordnung BGBl. II Nr. 286/2008, § 1). -/
def verguetung (eingehoben : Nat) : Nat := eingehoben * verguetungPromille / 1000

/-- Der an die Arbeiterkammer abgeführte Betrag: die eingehobene Umlage nach Abzug der Vergütung. -/
def anKammer (eingehoben : Nat) : Nat := eingehoben - verguetung eingehoben

/-! ## Sätze -/

/-- Bei gültigem Beschluss ist die Umlage höchstens 0,5 Prozent der Beitragsgrundlage (Definitionssatz, ausgewiesen: folgt aus § 61 Abs 2). -/
theorem umlage_hoechst (bp hbgTag : Nat) (e : Entgelt) (h : gueltig bp = true) :
    umlage bp hbgTag e ≤ beitragsgrundlageMonat hbgTag e * hoechstBp / 10000 := by
  have h' : bp ≤ hoechstBp := by simpa [gueltig] using h
  unfold umlage beitrag
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ h')

/-- Mehr Entgelt führt nie zu einer niedrigeren Umlage (Monotonie). -/
theorem umlage_monoton (bp hbgTag : Nat) {e e' : Entgelt} (h : e.laufend ≤ e'.laufend) : umlage bp hbgTag e ≤ umlage bp hbgTag e' := by
  unfold umlage beitrag beitragsgrundlageMonat
  exact Nat.div_le_div_right (Nat.mul_le_mul_right bp (beitragsgrundlage_monoton hbgTag 30 e e' h).1)

/-- Ab der Höchstbeitragsgrundlage 2026 (6 930 Euro im Monat) bleibt die Umlage gleich: Wer mehr verdient, zahlt nicht mehr. -/
theorem ueber_hbg_gleich (bp : Nat) (e : Entgelt) (h : 693000 ≤ e.laufend) : umlage bp hbgTag2026 e = beitrag 693000 bp := by
  unfold umlage
  rw [ueber_hoechstgrundlage_gleich e h]

/-- Beispiel 2026: Der Höchstsatz auf der Höchstbeitragsgrundlage ist 34,65 Euro im Monat; bei 3 000 Euro sind es 15,00 Euro; bei 7 500 Euro wieder 34,65 Euro. -/
theorem hoechst_2026 :
    umlage hoechstBp hbgTag2026 ⟨693000, 0⟩ = 3465 ∧ umlage hoechstBp hbgTag2026 ⟨300000, 0⟩ = 1500 ∧
    umlage hoechstBp hbgTag2026 ⟨750000, 0⟩ = 3465 := by
  decide

/-- Lehrlinge zahlen keine Umlage (§ 17 Abs 2 Z 1), gleich wie viel sie verdienen (Definitionssatz, ausgewiesen: entfaltet `umlagepflichtig`). -/
theorem lehrling_frei (bp hbgTag : Nat) (e : Entgelt) (kz kv : Bool) :
    umlageMonat ⟨kz, true, false, kv⟩ bp hbgTag e = 0 := by
  simp [umlageMonat, umlagepflichtig]

/-- Arbeitslose zahlen keine Umlage (§ 17 Abs 2 Z 2; Definitionssatz, ausgewiesen: entfaltet `umlagepflichtig`). -/
theorem arbeitslos_frei (bp hbgTag : Nat) (e : Entgelt) (kz kv : Bool) :
    umlageMonat ⟨kz, false, true, kv⟩ bp hbgTag e = 0 := by
  simp [umlageMonat, umlagepflichtig]

/-- Ein Arbeitnehmer ohne Krankenversicherungs-Beitragsgrundlage (zum Beispiel geringfügig beschäftigt) zahlt keine Umlage (Lesart, siehe Annahmen; Definitionssatz, ausgewiesen: entfaltet `umlagepflichtig`). -/
theorem ohne_krankenversicherung_frei (bp hbgTag : Nat) (e : Entgelt) (kz l a : Bool) :
    umlageMonat ⟨kz, l, a, false⟩ bp hbgTag e = 0 := by
  simp [umlageMonat, umlagepflichtig]

/-- Ein kammerzugehöriger, krankenversicherter Arbeitnehmer, der weder Lehrling noch arbeitslos ist, zahlt die Umlage (Nicht-Leerheit: die Pflicht trifft jemanden). -/
theorem pflichtig_zahlt :
    umlageMonat ⟨true, false, false, true⟩ hoechstBp hbgTag2026 ⟨300000, 0⟩ = 1500 := by
  decide

/-- Wer den Versichertenbeitrag schuldet, behält die Umlage ein (Abs 3), sonst zahlt der Arbeitnehmer selbst (Abs 4; Definitionssatz, ausgewiesen: entfaltet `einhebung`). -/
theorem abzug_arbeitgeber : einhebung true = .abzugDurchArbeitgeber := by decide

/-- Der Arbeitnehmer, der selbst zur Abfuhr verpflichtet ist, zahlt die Umlage selbst (Abs 4; Definitionssatz, ausgewiesen: entfaltet `einhebung`). -/
theorem selbst_abfuhr : einhebung false = .selbstAbfuhr := by decide

/-- Vergütung und abgeführter Betrag ergeben zusammen die eingehobene Umlage; bei 34,65 Euro sind es 0,51 Euro Vergütung und 34,14 Euro für die Kammer. -/
theorem netto_plus_verguetung (u : Nat) : verguetung u + anKammer u = u := by
  have : verguetung u ≤ u := Nat.div_le_of_le_mul (by unfold verguetungPromille; omega)
  unfold anKammer
  omega

/-- Zahlenbeispiel zur Vergütung. -/
theorem verguetung_beispiel : verguetung 3465 = 51 ∧ anKammer 3465 = 3414 := by decide

end AustrianLawLean.AKG.Umlage
