import AustrianLawLean.Grundlagen.Bienenfrist

/-!
# NÖ Bienenzuchtgesetz (NOeBZG): Reinzuchtbelegstellen, Schutzgebiet und Vatervölker (§ 9, § 10)

Fassung: RIS, Landesrecht Niederösterreich, Fassung vom 31. Dezember 2026 (Gesetzesnummer `20000612`). Dokumentnummern:
§ 9 `LNO40004730`, § 10 `LNO40004731`; beide unverändert seit 1. Jänner 2015.

Fassung: § 9 (`LNO40004730`), Gesetzesnummer 20000612, Fassung vom 31. Dezember 2026.

Fassung: § 10 (`LNO40004731`), Gesetzesnummer 20000612, Fassung vom 31. Dezember 2026.

Zitate (wörtlich, Fassung vom 31. Dezember 2026):
* **§ 10 Abs 1:** „Für jede bewilligte Reinzuchtbelegstelle ist durch Verordnung der Landesregierung ein Schutzgebiet zu bestimmen.“
* **§ 10 Abs 2:** „Als Schutzgebiet ist unter Berücksichtigung des Geländes eine Fläche so festzulegen, daß die Reinzucht durch
  fremde Bienen nicht gefährdet wird. Es soll mindestens 5 km und darf höchstens 10 km im Umkreis umfassen.“
* **§ 10 Abs 3:** „Von jeder Reinzuchtbelegstelle sind für je angefangene 50 Königinnen gleichzeitig 5 Vatervölker
  (Dronenvölker) aufzustellen. Von jeder Reinzuchtbelegstelle sind jedoch während der Betriebszeit mindestens 10 Vatervölker zu halten.“
* **§ 10 Abs 5:** „Innerhalb eines Jahres ab Erlassung der Schutzgebietsverordnung sind Standvölker, die nach Rasse und Stamm nicht
  der Belegstelle entsprechen, 1. vom Imker oder von der Imkerin aus dem Schutzgebiet zu verbringen oder 2. … umzuweiseln.“
* **§ 9 Abs 3:** „Reinzuchtbelegstellen dürfen nur in abgelegenen, möglichst bienenleeren Gegenden bewilligt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Wortlaut im Zwischenspeicher:
`.ris-cache/LNO40004730.txt`, `.ris-cache/LNO40004731.txt`. Der Wortlaut von § 10 Abs 5 Z 2 („umzuweiseln“) ist hier
nur angedeutet, weil er Gegenstand des Verlangens ist (nicht modelliert).

**Annahmen (Lesarten):**
(1) § 10 Abs 2 „soll mindestens 5 km“ ist eine Ordnungsvorschrift ohne Rechtsfolge; die harte Grenze ist „darf höchstens 10 km“.
Das Modell gibt für einen Radius unter 5 km nicht „Nein“, sondern meldet das Unterschreiten gesondert (`radiusSollUnterschritten`).
(2) „Umkreis“ misst die Luftlinie vom Standort der Belegstelle; die Eingabe ist ein Radius in ganzen Kilometern.
(3) § 10 Abs 3: Die Zahl der Königinnen ist die Zahl der gleichzeitig begatteten Königinnen (`gleichzeitig`). „Mindestens 10 …
während der Betriebszeit“ gilt nur, solange die Belegstelle betrieben wird (Eingabe `inBetrieb`).
(4) § 10 Abs 5: „Innerhalb eines Jahres ab Erlassung“ endet am Jahrestag der Erlassung (Lesart, Zählweise wie § 32 Abs 2 AVG;
`Grundlagen.Bienenfrist.bisW` mit Verschiebung nach § 33 Abs 2 AVG als offene Lesart).

## Geltungsbeginn

§§ 9 und 10 gelten unverändert seit 1. Jänner 2015 (RIS). Die Fristrechnung (§ 10 Abs 5) antwortet für Erlassungen vor dem
Jahr 2000 `none`, weil die Tageszählung der Fristbausteine dort nicht gilt (`Grundlagen.Bienenfrist`).

## Rechtsprechung

* VwGH 17. Juni 2010, zum Widerruf der Bewilligung einer Reinzuchtbelegstelle (§ 9 Abs 2 in der Fassung LGBl. 6320-3):
  2008/07/0140, ECLI:AT:VWGH:2010:2008070140.X00: »Eine nachträglich geänderte fachliche Beurteilung des schon seit dem Zeitpunkt der Bewilligung unverändert gebliebenen Sachverhaltes vermag jedoch einen Widerruf nicht zu rechtfertigen.«
  Der Widerruf ist hier nicht modelliert.

Volltextsuche im RIS am 31. Dezember 2026 (LVwG, VwGH, VfGH, Justiz; Suchworte ‚Wanderbienenstand‘, ‚Bienenzuchtgesetz‘,
‚Belegstelle UND Bienen‘): zu §§ 9 und 10 außerdem LVwG NÖ 4. April 2017, LVwG-AV-1117/001-2016 (Antrag für eine Belegstelle der
Buckfastbiene abgewiesen, weil die Verordnung nach § 11 nur die Carnica zulässt).

## Befunde

* Die Untergrenze von 5 km ist nur eine Sollvorschrift; das Modell meldet ein Unterschreiten, ohne eine Rechtsfolge zu erfinden (`noe_beispiel_radius`).
* Die Mindestzahl von 10 Vatervölkern gilt nur während des Betriebs (`noe_beispiel_vatervoelker`); mehr Königinnen verlangen nie weniger
  (`noe_vatervoelker_mono`).

## Nicht modelliert

* § 11 und die Verordnung über die zugelassenen Bienenrassen: Sie kann eine Bewilligung ausschließen.
* § 9 Abs 1 und 2: Antrag, Bewilligung, Auflagen und Widerruf (Ermessen und Abwägung; Wertungen, nicht modelliert).
* § 9 Abs 3: „abgelegen“ und „möglichst bienenleer“ (Wertung); nur die Tatsachen-Verbote sind eingegeben.
* § 10 Abs 4 (Wandervölker dürfen nicht in das Schutzgebiet eingebracht werden): Verbot ohne Frist, nicht als Funktion geführt (Verstoß in § 12 Abs 1 Z 12).
* § 10 Abs 5 Z 2 und der Aufhebungsfall des Satzes 2 (Verlangen des Imkers, Aufhebung der Bewilligung).
* § 10 Abs 6: Bewilligung einer Vermehrung fremder Rassen (Wertung „nicht beeinträchtigt“), § 10 Abs 7: Untersuchung durch Sachverständige.

Gesucht am 31. Dezember 2026 im RIS (Landesrecht Niederösterreich, nach Titel): die NÖ Schutzgebietsverordnung für
Reinzuchtbelegstellen (Gesetzesnummer `20000539`; Radien 4 bis 6 km je Belegstelle, nach § 10) und die Verordnung
über Bienenrassen (Gesetzesnummer `20000540`; nach der Vorgängerbestimmung § 12, zugelassen nur die Kärntner Biene).
Beide sind nicht modelliert.

@nicht-modelliert 20000612/p9/abs1: Bewilligungspflicht und Inhalt des Antrags; Verfahren ohne gerechnete Frist (Strafe bei Betrieb ohne Bewilligung: § 12 Abs 1 Z 9)
@nicht-modelliert 20000612/p9/abs2/satz1-2: Anhörung der Landwirtschaftskammer und Erteilung nach Interessenabwägung (Wertung)
@nicht-modelliert 20000612/p9/abs2/satz3-4: Auflagen (‚können‘) und dingliche Wirkung, ohne gerechnete Folge
@nicht-modelliert 20000612/p9/abs2/satz5-6: Meldung von Änderungen (Strafe: § 12 Abs 1 Z 10) und neue Bewilligung; keine Frist genannt
@nicht-modelliert 20000612/p9/abs2/satz7-9: Widerruf bei Wegfall der Voraussetzungen mit Frist zur Mängelbehebung; die Frist ist ‚angemessen‘ (Wertung)
@nicht-modelliert 20000612/p9/abs3/satz1: ‚abgelegen‘ und ‚möglichst bienenleer‘ (Wertung ohne Maß)
@nicht-modelliert 20000612/p10/abs1: Auftrag an die Landesregierung, das Schutzgebiet zu verordnen; Folge ist die Verordnung `20000539`
@nicht-modelliert 20000612/p10/abs2/satz1: Festlegung nach dem Gelände (Ermessen des Verordnungsgebers)
@nicht-modelliert 20000612/p10/abs4: Einbringungsverbot ist als Eingabe `imSchutzgebiet` in `NOeBZG.Wanderung.zuwanderungBewilligt` gerechnet
@nicht-modelliert 20000612/p10/abs5/z2: Umweiseln auf Verlangen durch den Belegstelleninhaber und Aufhebung der Bewilligung; keine Frist außer ‚rechtzeitig‘
@nicht-modelliert 20000612/p10/abs6: Bewilligung für rassen- oder stammfremde Völker (Ausnahme vom Verbot, Wertung ‚nicht beeinträchtigt‘; Strafe ohne sie: § 12 Abs 1 Z 15)
@nicht-modelliert 20000612/p10/abs7: Zutrittsrecht der Landwirtschaftskammer zur Untersuchung, ohne gerechnete Folge (Behinderung: § 12 Abs 1 Z 16)

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 9 und 10 NÖ Bienenzuchtgesetz, Reinzuchtbelegstellen, Schutzgebiet und Vatervölker | `noe_beispiel_radius`, `noe_beispiel_vatervoelker`, `noe_vatervoelker_mono`, `noe_beispiel_standvoelker`, `noe_beispiel_bewilligung`

namespace AustrianLawLean.NOeBZG.Schutzgebiet

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 10 Abs 2 Satz 2, harte Grenze: Der Umkreis darf höchstens 10 km umfassen.

@key 20000612/p10/abs2/satz2 -/
def radiusZuGross (radiusKm : Nat) : Bool :=
  decide (10 < radiusKm)

/-- § 10 Abs 2 Satz 2, Ordnungsvorschrift („soll mindestens 5 km“): Unterschritten, ohne Rechtsfolge (Lesart Nr. 1).

@key 20000612/p10/abs2/satz2 -/
def radiusSollUnterschritten (radiusKm : Nat) : Bool :=
  decide (radiusKm < 5)

/-- Nicht-Leerheit: 11 km sind zu groß; 4 km unterschreiten den Sollwert, sind aber nicht zu groß; 5 bis 10 km sind unauffällig. -/
theorem noe_beispiel_radius :
    radiusZuGross 11 = true ∧ radiusZuGross 10 = false ∧
    radiusSollUnterschritten 4 = true ∧ radiusSollUnterschritten 5 = false := by
  decide

/-- § 10 Abs 3: Zahl der Vatervölker für `koeniginnen` gleichzeitig begattete Königinnen. Je angefangene 50 Königinnen sind 5
    Vatervölker aufzustellen; während der Betriebszeit sind mindestens 10 zu halten.

@key 20000612/p10/abs3 -/
def vatervoelker (koeniginnen : Nat) (inBetrieb : Bool) : Nat :=
  let nachAnzahl := 5 * ((koeniginnen + 49) / 50)
  if inBetrieb then Nat.max 10 nachAnzahl else nachAnzahl

/-- Nicht-Leerheit: Die Grenzen bei 50, 51, 101 und 201 Königinnen; die Untergrenze 10 wirkt bis 100 Königinnen. -/
theorem noe_beispiel_vatervoelker :
    vatervoelker 0 true = 10 ∧ vatervoelker 50 true = 10 ∧ vatervoelker 51 true = 10 ∧
    vatervoelker 101 true = 15 ∧ vatervoelker 201 true = 25 ∧ vatervoelker 201 false = 25 ∧
    vatervoelker 0 false = 0 := by
  decide

/-- Wie `vatervoelker`, aber für einen Stichtag: vor 2015 `none` (nicht geprüft). -/
def vatervoelkerAm (stichtag : Datum) (koeniginnen : Nat) (inBetrieb : Bool) : Option Nat :=
  if stichtag.jahr < 2015 then none else some (vatervoelker koeniginnen inBetrieb)

/-- Mehr Königinnen verlangen nie weniger Vatervölker (Zahl ist monoton, der Mindestwert gilt je Betrieb). -/
theorem noe_vatervoelker_mono (a b : Nat) (h : a ≤ b) (betrieb : Bool) : vatervoelker a betrieb ≤ vatervoelker b betrieb := by
  have h1 : 5 * ((a + 49) / 50) ≤ 5 * ((b + 49) / 50) := by omega
  unfold vatervoelker
  cases betrieb
  · simp only [Bool.false_eq_true, ↓reduceIte]
    exact h1
  · simp only [↓reduceIte]
    exact Nat.max_le.mpr ⟨Nat.le_max_left _ _, Nat.le_trans h1 (Nat.le_max_right _ _)⟩

/-- § 10 Abs 5: Die Frist „innerhalb eines Jahres ab Erlassung“ (Lesart: letzter Tag der Jahrestag, Verschiebung offen). Wahrt die
    Verbringung am Tag `verbringung` die Frist? `ja`, `nein` oder `offen` (Zählweise im Kopf). Die Alternative des Abs 5 Z 2
    (Umweiseln auf Verlangen des Imkers durch den Belegstelleninhaber) ist nicht geprüft; `nein` betrifft nur die Verbringung.

@key 20000612/p10/abs5/satz1
@key 20000612/p10/abs5/z1 -/
def standvoelkerFrist (erlassung verbringung : Datum) : Option Wertung :=
  if erlassung.jahr < 2000 then none
  else AustrianLawLean.Grundlagen.Bienenfrist.bisW (Datum.plusJahre erlassung 1) verbringung

/-- Nicht-Leerheit: Erlassung am 15. März 2027 — die Frist endet am Jahrestag, dem 15. März 2028 (ein Mittwoch, also ein
    Werktag): Am 14. März 2028 ist sie gewahrt, am 16. März 2028 versäumt. Vor dem Jahr 2000 antwortet das Modell nicht. -/
theorem noe_beispiel_standvoelker :
    standvoelkerFrist ⟨2027, 3, 15⟩ ⟨2028, 3, 14⟩ = some .ja ∧ standvoelkerFrist ⟨2027, 3, 15⟩ ⟨2028, 3, 16⟩ = some .nein ∧
    standvoelkerFrist ⟨1999, 3, 15⟩ ⟨2000, 3, 14⟩ = none := by
  decide +kernel

/-- § 9 Abs 3 Satz 2: Ist die Errichtung an diesem Ort verboten? Weil das Gebiet nachweislich von Wanderimkern aufgesucht wird
    (Tatsache) oder eine Beeinflussung von Bienenständen oder Forschungseinrichtungen anzunehmen ist (Prognose, Wertung). `nein`
    heißt nicht „bewilligungsfähig“: Abgelegenheit, Bienenleere (Satz 1) und § 11 sind nicht geprüft.

@key 20000612/p9/abs3/satz2 -/
def bewilligungVerboten (trachtWanderimker : Bool) (beeinflussung : Wertung) : Wertung :=
  Wertung.oder (Wertung.ofBool trachtWanderimker) beeinflussung

/-- Nicht-Leerheit: jeder der beiden Verbotsgründe und die offene Prognose. -/
theorem noe_beispiel_bewilligung :
    bewilligungVerboten true .nein = .ja ∧ bewilligungVerboten false .ja = .ja ∧ bewilligungVerboten false .nein = .nein ∧
    bewilligungVerboten false .offen = .offen := by
  decide

example : standvoelkerFrist ⟨2027, 3, 15⟩ ⟨2028, 3, 15⟩ = some .ja := by decide +kernel
example : vatervoelkerAm ⟨2014, 12, 31⟩ 50 true = none ∧ vatervoelkerAm ⟨2015, 1, 1⟩ 50 true = some 10 := by decide

end AustrianLawLean.NOeBZG.Schutzgebiet
