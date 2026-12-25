import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Salzburger Kinderbildungs- und -betreuungsgesetz 2019: Besuchspflicht (§ 22)

Keine Rechtsauskunft. Siehe README.

Wortlaut aus dem RIS, Gesetzesnummer 20001217, Fassung ab 1. 5. 2026 (LSB40030582; LGBl. Nr. 57/2019,
zuletzt geändert durch LGBl. Nr. 31/2026), abgerufen am 25. 12. 2026, CC BY 4.0. Gekürzte Stellen sind mit „[…]“
markiert.

§ 22 Abs 1, Dokumentnummer LSB40030582: „Kinder mit einem Hauptwohnsitz im Land Salzburg, die bis zum 31. August eines
Kalenderjahres das fünfte Lebensjahr vollendet haben, sind unbeschadet des Abs 5 zum Besuch einer geeigneten
institutionellen Einrichtung verpflichtet („Besuchspflicht“; Abs 2).“

§ 22 Abs 3, Dokumentnummer LSB40030582: „Die Besuchspflicht beginnt mit dem zweiten Montag im September des
Kalenderjahres, in dem das Kind das fünfte Lebensjahr vollendet hat und endet mit Beginn der unmittelbar darauffolgenden
Hauptferien […].“

§ 22 Abs 4, Dokumentnummer LSB40030582: „Die Besuchspflicht besteht im Ausmaß von 20 Stunden an mindestens vier Werktagen
pro Woche.“

§ 22 Abs 5, Dokumentnummer LSB40030582: „Von der Besuchspflicht gemäß Abs 1 sind Kinder, welche die Volksschule vorzeitig
besuchen, befreit.“

§ 22 Abs 6, Dokumentnummer LSB40030582: „Von der Besuchspflicht gemäß Abs 1 können auf begründeten Antrag des/der
Erziehungsberechtigten befreit werden: […]. Der Antrag ist bis Ende Februar vor Beginn der Besuchspflicht schriftlich bei
der Landesregierung einzubringen […].“

## Geltungsbeginn

* Modelliert ist die Fassung ab 1. 5. 2026 (LSB40030582). Die Fassung bis 30. 4. 2026 (LSB40026082, Fassung vom 1. 9. 2025)
  ist nicht im Einzelnen verglichen. Das Modell gilt für Besuchspflichten, die im Kalenderjahr 2026 oder später beginnen;
  frühere Beginnjahre sind nicht geprüft.
* § 83 (LSB40032048, Fassung LGBl. Nr. 109/2026) ändert § 21 Abs 3 und 4 und § 26 Abs 5 (ab 1. 9. 2027). Beides betrifft nicht
  die Besuchspflicht (§ 21: Feststellung inklusiver Entwicklungsbegleitung; § 26: Personal in Kleinkindgruppen).

## Rechtsprechung

Abgefragt am 25. 12. 2026 (RIS, Gate): Norm „Kinderbildungs- und -betreuungsgesetz“, Justiz 0 Treffer, Vwgh 0 Treffer;
Lvwg 2 Treffer, beide Rechtssätze des LVwG Oberösterreich zum OÖ KBBG (LVwG-250145/2/Gf/RoK, ECLI:AT:LVWGOB:2019:LVwG.250145.2.Gf.RoK;
LVwG-250144/2/Gf/RoK, ECLI:AT:LVWGOB:2019:LVwG.250144.2.Gf.RoK) und daher nicht zu § 22 dieses Gesetzes. Zu § 22 Salzburg
gibt es keinen Rechtssatz im RIS. Vfgh nicht abgefragt.

## Lesart

* **Beginn bei Vollendung des fünften Lebensjahres nach dem 31. August.** Abs 1 knüpft an die Vollendung „bis zum 31. August
  eines Kalenderjahres“ an. Ein Kind, das zwischen 2. September und 31. Dezember das fünfte Lebensjahr vollendet, erfüllt
  Abs 1 erst im folgenden Kalenderjahr. Abs 3 nennt aber „des Kalenderjahres, in dem das Kind das fünfte Lebensjahr vollendet
  hat“. Beide Lesarten sind am Wortlaut vertretbar; das Modell entscheidet nicht und gibt `offen` mit beiden Jahren
  (`Pflicht.offen`). Die Gegenlesart der Frage, welches Jahr gilt, ist am RIS-Wortlaut nicht entschieden.
  Dasselbe gilt bei Geburt am 1. Januar: Die Vollendung fällt auf den 31. Dezember des Vorjahres (Abs 3: Beginn im Vorjahr),
  Abs 1 verlangt dagegen den 31. August des folgenden Jahres.
* **Vollendung am Vortag des Geburtstags.** Das Lebensjahr ist mit Ablauf des Vortags des Geburtstags vollendet (Grundlage
  `Datum.vollendetBisAblauf`, VwGH 95/08/0240, siehe `Grundlagen/Lebensalter.lean`). Daraus folgt: Am 1. September geborene
  Kinder haben das fünfte Lebensjahr „bis 31. August“ des Jahres vollendet, in dem der fünfte Geburtstag liegt; am 2. September
  geborene erst am 1. September danach.
* **Umfang als Mindestmaß?** „im Ausmaß von 20 Stunden an mindestens vier Werktagen pro Woche“. Mehr als 20 Stunden sind
  nicht ausgeschlossen, aber der Wortlaut sagt „im Ausmaß von 20 Stunden“. Das Modell gibt für mehr als 20 Stunden
  `Umfang.offen`. Was ein Werktag ist, ist im Gesetz nicht bestimmt; das Modell nimmt die Anzahl der Tage als Eingabe.
* **Antragsfrist „Ende Februar“.** Der letzte Kalendertag des Februars des Jahres, in dem die Besuchspflicht beginnt
  (`antragsfrist`); im Schaltjahr der 29. Februar. Eine Verschiebung auf den nächsten Werktag ist im Gesetz nicht
  geregelt; das Modell verschiebt nicht (offene Frage, nicht entschieden).

## Befunde

* **Ein Tag entscheidet über das Beginnjahr.** Ein am 1. 9. 2020 geborenes Kind ist ab September 2025 besuchspflichtig
  (`beginntIn 2025`); ein am 2. 9. 2020 geborenes Kind hat nach Abs 1 Beginn 2026, nach dem Wortlaut von Abs 3 2025, also
  `offen 2025 2026`.
* **Vorzeitiger Schulbesuch und Befreiung sind getrennte Tatbestände.** Abs 5 befreit ohne Antrag, Abs 6 nur auf Antrag und
  Bewilligung. Das Modell führt beide als Tatsachen.
* Das Modell unterscheidet nicht, ob der Hauptwohnsitz im Land Salzburg ist, wenn der Antrag läuft: die Tatsache ist
  eine Eingabe und wird nicht aus Akten abgeleitet.

## Nicht modelliert

* § 22 Abs 2 (geeignete Einrichtungen mit Förderung der Bildungssprache), Abs 2a (häusliche Erziehung auf Antrag,
  Bescheid der Landesregierung, Rücknahme), Abs 2b (Tageseltern, Anzeige, Untersagung).
* § 22 Abs 3 Satz 2 bis 4 (schulfreie Tage, unbenutzbares Gebäude, Ausschluss nach § 16a Abs 3): nicht gezählt.
* § 22 Abs 1 Satz 2 (Information der Eltern durch die Gemeinden im Dezember), § 22 Abs 4 Satz 2 bis 4 (Nachmittag,
  wichtige Gründe für das Fernbleiben).
* § 22 Abs 6 Satz 2 bis 3 (spätere Antragstellung in begründeten Fällen).
* Kosten, Folgen eines Verstoßes (§ 23 ff, § 46 ff) und die Übergangsbestimmung § 82 f (nicht gelesen für diesen Paragraphen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 22 SbgKBBG 2019 (Salzburg): Besuchspflicht ab dem zweiten Montag im September, Beginnjahr bei Geburt zwischen 2. 9. und 31. 12. offen, Umfang, Antragsfrist (Ende Februar) | `beginnNachAbs1`, `pflicht`, `umfang`, `antragsfrist`

namespace AustrianLawLean.SbgKBBG.Besuchspflicht

open AustrianLawLean.Grundlagen

/-- Die Tatsachen, aus denen § 22 Abs 1, 5 und 6 die Besuchspflicht ableitet. Jedes Feld ist Pflicht; es gibt bewusst
keine Voreinstellung. -/
structure Kind where
  /-- Hauptwohnsitz im Land Salzburg (§ 22 Abs 1). -/
  hauptwohnsitzSalzburg : Bool
  /-- Geburtstag des Kindes. -/
  geburt : Datum
  /-- Das Kind besucht die Volksschule vorzeitig (§ 22 Abs 5; befreit ohne Antrag). -/
  vorzeitigVolksschule : Bool
  /-- Die Landesregierung hat die Befreiung auf begründeten Antrag bewilligt (§ 22 Abs 6). -/
  befreitNachAntrag : Bool

/-- Ergebnis der Frage, in welchem Kalenderjahr die Besuchspflicht beginnt. `offen` nennt beide Jahre, zwischen denen die
Lesarten von Abs 1 und Abs 3 auseinandergehen (Kopf, Lesart 1). -/
inductive Pflicht where
  /-- Keine Besuchspflicht: Hauptwohnsitz fehlt, Vorzeitiger Schulbesuch oder bewilligte Befreiung (feststehend). -/
  | nichtPflichtig
  /-- Die Besuchspflicht beginnt im Kalenderjahr `j`. -/
  | beginntIn (j : Nat)
  /-- Die Besuchspflicht beginnt im Jahr `j1` oder im Jahr `j2` (offen). -/
  | offen (j1 j2 : Nat)
  /-- Für den Stichtag gilt eine Fassung, die dieses Modell nicht erfasst (vor `fassungAb`). -/
  | nichtModelliert
  deriving DecidableEq, Repr

/-- Das Kalenderjahr, in dem das 5. Lebensjahr nach § 22 Abs 1 („bis zum 31. August“) vollendet ist. Vollendet wird mit Ablauf
des Vortags des Geburtstags (`Datum.vollendetBisAblauf`): Ist das 5. Lebensjahr bis Ablauf des 31. August des Geburtsjahres
plus fünf vollendet, dann dieses Jahr, sonst das folgende. -/
def beginnNachAbs1 (geburt : Datum) : Nat :=
  let letzter := Datum.vortag (Datum.geburtstag geburt 5)
  if Datum.le letzter ⟨letzter.jahr, 8, 31⟩ then letzter.jahr else letzter.jahr + 1

/-- Das Kalenderjahr, in dem das Kind das fünfte Lebensjahr vollendet (Wortlaut von § 22 Abs 3). Die Vollendung ist mit
Ablauf des Vortags des fünften Geburtstags (siehe `beginnNachAbs1`); deshalb zählt bei einem Geburtstag am 1. Januar das
Vorjahr. -/
def beginnNachAbs3 (geburt : Datum) : Nat :=
  (Datum.vortag (Datum.geburtstag geburt 5)).jahr

/-- Die Besuchspflicht nach § 22 Abs 1, 3, 5 und 6 (Lesart 1 im Kopf: Beginn im Jahr des Wortlauts von Abs 3, wo die beiden
Lesarten übereinstimmen; sonst `offen`). Befreite Kinder und Kinder ohne Hauptwohnsitz in Salzburg sind nicht besuchspflichtig. -/
def pflicht (k : Kind) : Pflicht :=
  if !k.hauptwohnsitzSalzburg || k.vorzeitigVolksschule || k.befreitNachAntrag then .nichtPflichtig
  else if beginnNachAbs1 k.geburt = beginnNachAbs3 k.geburt then .beginntIn (beginnNachAbs1 k.geburt)
  else .offen (beginnNachAbs3 k.geburt) (beginnNachAbs1 k.geburt)

/-- Erste Fassung, die dieses Modell erfasst: LSB40030582 (§ 22, Fassung ab 1. 5. 2026). Für einen Stichtag davor gibt es
keine Aussage des Modells. -/
def fassungAb : Datum := ⟨2026, 5, 1⟩

/-- Die Pflicht am Stichtag `stichtag` (der Tag, an dem die Frage beantwortet wird): vor `fassungAb` `nichtModelliert`,
sonst `pflicht`. -/
def pflichtZum (stichtag : Datum) (k : Kind) : Pflicht :=
  if Datum.lt stichtag fassungAb then .nichtModelliert else pflicht k

/-- Ergebnis für den Umfang nach § 22 Abs 4: Mindestzahl an Tagen (mindestens vier Werktage) und Stunden (20).
Weniger als vier Tage oder weniger als 20 Stunden erfüllen den Umfang nicht. Genau 20 Stunden an vier oder mehr Tagen
erfüllen ihn. Mehr als 20 Stunden: `offen` (Kopf, Lesart zum Ausmaß). -/
inductive Umfang where
  | erfuellt
  | nichtErfuellt
  | offen
  deriving DecidableEq, Repr

/-- § 22 Abs 4 Satz 1: Umfang der Besuchspflicht, `tage` Werktage mit insgesamt `stunden` Stunden in der Woche. -/
def umfang (tage stunden : Nat) : Umfang :=
  if tage < 4 ∨ stunden < 20 then .nichtErfuellt
  else if stunden = 20 then .erfuellt
  else .offen

/-- § 22 Abs 6 Satz 2 („bis Ende Februar vor Beginn der Besuchspflicht“): der letzte Kalendertag des Februars des Jahres
`jahr`, in dem die Besuchspflicht beginnt (ohne Verschiebung, siehe Kopf). -/
def antragsfrist (jahr : Nat) : Datum :=
  ⟨jahr, 2, Datum.tageImMonat jahr 2⟩

/-! ## Muster -/

/-- Muster: am 1. September 2020 geboren, Hauptwohnsitz in Salzburg, keine Befreiung. Ein Muster, keine Feststellung über
ein reales Kind. -/
def musterKind : Kind :=
  ⟨true, ⟨2020, 9, 1⟩, false, false⟩

/-- Muster: am 2. September 2020 geboren, sonst wie `musterKind`. -/
def musterKindZweiterSeptember : Kind :=
  ⟨true, ⟨2020, 9, 2⟩, false, false⟩

/-! ## Grenzen und Beispiele (Stichproben, keine allgemeinen Beweise) -/

/-- Die Grenze am 1. September: 1. 9. 2020 vollendet das 5. Lebensjahr bis 31. 8. 2025 (Beginn 2025); am 2. 9. 2020 erst am
1. 9. 2025, nach Abs 1 Beginn 2026, nach dem Wortlaut von Abs 3 2025 (`offen`). -/
theorem grenze_1_september :
    pflicht musterKind = .beginntIn 2025 ∧ pflicht musterKindZweiterSeptember = .offen 2025 2026 ∧
    pflicht ⟨true, ⟨2020, 8, 31⟩, false, false⟩ = .beginntIn 2025 := by
  decide

/-- Ein am 15. Dezember 2020 geborenes Kind: Abs 1 nennt 2026, Abs 3 2025 (`offen`). -/
theorem grenze_dezember :
    pflicht ⟨true, ⟨2020, 12, 15⟩, false, false⟩ = .offen 2025 2026 := by
  decide

/-- Ein Kind aus dem Muster mit bewilligter Befreiung (Abs 6) oder vorzeitigem Schulbesuch (Abs 5) ist nicht besuchspflichtig. -/
theorem stichtag_vor_fassung :
    pflichtZum ⟨2025, 12, 1⟩ musterKind = .nichtModelliert ∧ pflichtZum ⟨2026, 6, 1⟩ musterKind = .beginntIn 2025 := by
  decide

/-- Geburt am 1. Januar 2020: das fünfte Lebensjahr ist mit Ablauf des 31. 12. 2024 vollendet (Wortlaut von Abs 3: Beginn
2024); nach Abs 1 erst durch den 31. 8. 2025 (Beginn 2025). Offen zwischen 2024 und 2025. -/
theorem grenze_1_januar :
    pflicht ⟨true, ⟨2020, 1, 1⟩, false, false⟩ = .offen 2024 2025 := by
  decide

theorem befreit_nicht_besuchspflichtig :
    pflicht { musterKind with befreitNachAntrag := true } = .nichtPflichtig ∧
    pflicht { musterKind with vorzeitigVolksschule := true } = .nichtPflichtig := by
  decide

/-- Ohne Hauptwohnsitz in Salzburg keine Besuchspflicht nach diesem Gesetz. -/
theorem ohne_hauptwohnsitz :
    pflicht { musterKind with hauptwohnsitzSalzburg := false } = .nichtPflichtig := by
  decide

/-- Antragsfrist: Schaltjahr 2028 hat den 29. Februar, 2026 den 28. Februar. -/
theorem antragsfrist_schaltjahr :
    antragsfrist 2028 = ⟨2028, 2, 29⟩ ∧ antragsfrist 2026 = ⟨2026, 2, 28⟩ := by
  decide

/-- Umfang: vier Tage mit 20 Stunden erfüllen ihn, drei Tage oder 19 Stunden nicht, mehr als 20 Stunden sind `offen`. -/
theorem umfang_grenzen :
    umfang 4 20 = .erfuellt ∧ umfang 3 20 = .nichtErfuellt ∧ umfang 4 19 = .nichtErfuellt ∧ umfang 4 21 = .offen := by
  decide

/-! ## Sätze -/

/-- Eine Befreiung nach Abs 5 oder Abs 6 nimmt das Kind aus der Besuchspflicht, unabhängig von Alter und Wohnsitz
(ausgewiesen: folgt unmittelbar aus der Definition von `pflicht`). -/
theorem befreit_nichtPflichtig (k : Kind) (h : k.vorzeitigVolksschule = true ∨ k.befreitNachAntrag = true) :
    pflicht k = .nichtPflichtig := by
  unfold pflicht
  rcases h with h | h <;> simp [h]

end AustrianLawLean.SbgKBBG.Besuchspflicht
