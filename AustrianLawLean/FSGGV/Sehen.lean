import AustrianLawLean.FSGGV.Eignung
import AustrianLawLean.Grundlagen.Datum

/-!
# Sehvermögen und seine Mängel (FSG-GV §§ 7, 8)

Fassung: RIS, geltende Fassung am 10. Dezember 2026, CC BY 4.0. Führerscheingesetz-Gesundheitsverordnung, Gesetzesnummer `10012726`: § 7 `NOR40216795`, § 8 `NOR40131378`.

§ 7 Abs 2 FSG-GV: „Das im § 6 Abs. 1 Z 6 angeführte mangelhafte Sehvermögen liegt vor, wenn nicht erreicht wird 1. ein Visus mit oder ohne Korrektur a) für das Lenken von Kraftfahrzeugen der
Gruppe 1 beim beidäugigen Sehen von mindestens 0,5 b) für das Lenken von Kraftfahrzeugen der Gruppe 2 von mindestens 0,8 auf einem Auge und von mindestens 0,1 auf dem anderen; 2. ein beidäugiges
Gesichtsfeld a) für das Lenken von Kraftfahrzeugen der Gruppe 1 mit Außengrenzen von horizontal mindestens 120 Grad, davon rechts und links mindestens 50 Grad und nach oben und unten mindestens 20 Grad
und ohne Ausfall im zentralen Bereich von 20 Grad Radius; b) für das Lenken von Kraftfahrzeugen der Gruppe 2 mit Außengrenzen von horizontal mindestens 160 Grad, davon rechts und links mindestens
70 Grad und nach oben und unten mindestens 30 Grad und ohne Ausfall im zentralen Bereich von 30 Grad Radius; 3. die Freiheit von Doppeltsehen, […] 4. ein ausreichendes Dämmerungssehen, ungestörte
Blend- und Kontrastempfindlichkeit.“

§ 8 Abs 2 FSG-GV: „Wird der in § 7 Abs. 2 Z 1 lit. b geforderte Visus von Lenkern von Kraftfahrzeugen der Gruppe 2 nur mit Korrektur erreicht, so gilt die Eignung zum Lenken von Kraftfahrzeugen
als gegeben, wenn auf Grund der bisherigen Verwendung von Sehbehelfen keine Bedenken bestehen und 1. die Gläserstärke nicht mehr als +8 oder -8 Dioptrien sphärisches Äquivalent und ± 2 Dioptrien
zylindrisch beträgt und die Korrekturdifferenz nicht mehr als 2 Dioptrien sphärisches Äquivalent zwischen den beiden Augen beträgt oder 2. eine entsprechende fachärztliche Stellungnahme vorliegt, die
den für das Lenken von Kraftfahrzeugen notwendigen Visus bestätigt oder 3. der erforderliche Visus mittels Kontaktlinsen erreicht wird. […]“

§ 8 Abs 3 FSG-GV: „Werden die Anforderungen an das Gesichtsfeld nicht erfüllt, darf eine Lenkberechtigung der Gruppe 1 in Ausnahmefällen aufgrund einer befürwortenden fachärztlichen Stellungnahme
für einen Zeitraum von höchstens fünf Jahren erteilt oder belassen werden. […] Weisen die Gesichtsfelder beider Augen überlappende Defekte auf, darf eine Lenkberechtigung weder erteilt noch
belassen werden. Eine Lenkberechtigung der Gruppe 2 darf in keinem Fall einer Gesichtsfeldeinschränkung erteilt oder belassen werden.“

§ 8 Abs 4 FSG-GV (Auszug): „Fehlt ein Auge oder ist eine funktionelle Einäugigkeit gegeben, so kann eine Lenkberechtigung erteilt oder belassen werden, wenn durch eine fachärztliche Stellungnahme
bestätigt wird, dass beim normal sehenden Auge kein im § 7 Abs. 2 Z 2, 3 und 4 angeführtes mangelhaftes Sehvermögen und der in § 7 Abs. 2 Z 1 genannte Visus ohne oder mit Korrektur vorhanden ist. Eine
Lenkberechtigung für die Gruppe 2 darf jedenfalls nur erteilt oder belassen werden, wenn der in § 7 Abs. 2 Z 1 lit. b genannte Visus auf beiden Augen erreicht wird. […] Für einen Zeitraum von sechs Monaten
nach Eintritt der Einäugigkeit darf jedenfalls keine Lenkberechtigung erteilt oder belassen werden. […]“

§ 8 Abs 5 FSG-GV: „Im Falle des Doppeltsehens ist die Eignung zum Lenken von Kraftfahrzeugen der Gruppe 1 nach einer befürwortenden fachärztlichen Stellungnahme gegeben, unter der Auflage der
Verwendung einer entsprechenden optischen Vorrichtung […]. Die Lenkberechtigung für die Gruppe 1 darf für einen Zeitraum von höchstens fünf Jahren erteilt werden und überdies sind in diesem Fall die
Bestimmungen des Abs. 4 über das Fehlen eines Auges und die funktionelle Einäugigkeit anzuwenden. Eine Lenkberechtigung der Gruppe 2 darf weder erteilt noch belassen werden.“

§ 8 Abs 8 FSG-GV: „Bei Vorliegen von Augenzittern (Nystagmus) ist auch bei Erbringen der geforderten Sehschärfe eine fachärztliche Stellungnahme beizubringen, die die Eignung zum Lenken von
Kraftfahrzeugen der Gruppe 1 bestätigt. Eine Lenkberechtigung der Gruppe 2 darf weder erteilt noch belassen werden.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: VwGH, Norm „FSG-GV 1997 §7“ (4 Treffer, alle gelesen) und „FSG-GV 1997 §8“ (13 Treffer, 10 gezeigt und gelesen) am 10. Dezember 2026; keine Rechtsprechung zur Berechnung der Sechs-Monate-Frist (Abs 4) gefunden.

* **VwGH 2006/11/0130** (24. April 2007, `ECLI:AT:VWGH:2007:2006110130.X01`): Wer »auf beiden Augen (mit Korrektur) jeweils einen Visus von 0,1« hat, hat »eine mangelnde Sehschärfe gemäß § 6 Abs. 1 Z. 6 iVm § 7 Abs. 2 Z. 1 FSG-GV 1997«; »eine Eignung auch im Wege des § 8 Abs. 1 FSG-GV 1997« scheidet aus. Anwendung: `visusGenuegt` ist für Gruppe 1 mit 0,1 beidäugig falsch (Grenze 0,5), siehe
  `visus_grenzen`.
* **VwGH 99/11/0272** (14. Dezember 1999, `ECLI:AT:VWGH:1999:1999110272.X02`): »muss das ärztliche Sachverständigengutachen eindeutig klarstellen, ob bei einer Sehschärfe von 0,16 des linken Auges von
  funktioneller Einäugigkeit überhaupt gesprochen werden kann«. Anwendung: Ob „funktionelle Einäugigkeit“ vorliegt, ist ärztliche Feststellung, nicht Rechnung; das Modell nimmt sie als Eingabe (`einaeugig`
  als `Wertung`).

* **VwGH 2000/11/0242** (28. Mai 2002, `ECLI:AT:VWGH:2002:2000110242.X03`, zu § 8 Abs 5 FSG-GV 1997 in der damaligen Zählung; die Regel steht heute in § 8 Abs 4): »Die Behörde ist dazu verpflichtet, wenn nicht schon durch das amtsärztliche Gutachten sämtliche Zweifel ausgeräumt werden können.« Und: »Für eine Beobachtungsfahrt gemäß § 3 Abs. 4 FSG-GV 1997 bleibt bei Mängel des Sehvermögens auf Grund des Charakters des § 8 Abs. 5 FSG-GV 1997
  als lex specialis zu § 3 Abs. 4 FSG-GV 1997 hingegen kein Raum.« Anwendung: Bei Einäugigkeit geht § 8 der Geübtheit nach `Eignung.geuebtheit` vor; das Modell führt die beiden nicht zusammen (nicht modelliert).
* **VwGH 2004/11/0149** (24. Jänner 2006, `ECLI:AT:VWGH:2006:2004110149.X03`, zu § 8 Abs 4 FSG-GV 1997 in der damaligen Zählung, heute Abs 3): »Wenngleich in § 8 Abs. 4 erster Halbsatz FSG-GV 1997 nur horizontale Defekte des
  Gesichtsfeldes ausdrücklich genannt sind, schließt dies nicht aus, dass auch vertikale Gesichtsfeldausfälle, wenn sie vom Augenfacharzt bzw. vom Amtsarzt als relevant angesehen werden, der Beurteilung der gesundheitlichen
  Eignung zum Lenken von Kraftfahrzeugen zu Grunde gelegt werden müssen.« Anwendung: Das Modell prüft die vier Messwerte des § 7 Abs 2 Z 2; ob ein Ausfall relevant ist, entscheidet der Arzt (nicht modelliert).

## Befunde

* **Gruppe 1 braucht 0,5 beidäugig, Gruppe 2 braucht 0,8 und 0,1** (`visus_grenzen`). Visus in Hundertsteln: 50 genügt, 49 nicht (Gruppe 1); 80 und 10 genügen, 79 oder 9 nicht (Gruppe 2).
* **Das Gesichtsfeld hat vier Messwerte** (`gesichtsfeld_grenzen`): horizontal 120/160 Grad, rechts und links 50/70, oben und unten 20/30, kein Ausfall im Zentrum. Jeder einzelne Wert genügt am Wert und
  genügt nicht einen Grad darunter.
* **Beim Gesichtsfeld ist Gruppe 1 ausnahmsweise erteilbar, Gruppe 2 nie** (`gesichtsfeld_teil_gruppen`): Gruppe 1 höchstens fünf Jahre (60 Monate, `gesichtsfeldHoechstMonate`) auf befürwortende fachärztliche
  Stellungnahme, aber „überlappende Defekte“ beider Augen schließen die Erteilung aus; Gruppe 2 „in keinem Fall“.
* **Die Korrektur der Gruppe 2 hat Dioptrien-Grenzen** (`glaeser_grenzen`): ±8 D sphärisches Äquivalent, ±2 D zylindrisch, Differenz zwischen den Augen höchstens 2 D, in Viertel-Dioptrien (32, 8, 8)
  gerechnet. Die Eignung gilt nur, wenn zugleich „keine Bedenken“ auf Grund der bisherigen Verwendung bestehen; erfüllt keine der drei Alternativen das Ergebnis, bleibt es bei der Visus-Regel (nicht
  erfüllt).
* **Sechs Monate nach Eintritt der Einäugigkeit** (`einaeugigkeit_wartefrist`): kein Führerschein. **Lesart**: Die Frist wird wie eine Monatsfrist (§ 32 AVG, § 903 ABGB) gezählt: Sie endet mit Ablauf des Tages, der durch
  seine Zahl dem Tag des Eintritts entspricht; frühester Erteilungstag ist der Folgetag. Im Gesetz steht nichts über die Berechnung (Rechtsprechung hierzu nicht gefunden).
* **Gruppe 2 hat bei Doppeltsehen und Nystagmus nie eine Lenkberechtigung** (`doppeltsehen_nystagmus_gruppen`), Gruppe 1 mit fachärztlicher Stellungnahme, höchstens fünf Jahre (Doppeltsehen) und Auflage.
* **Offene Frage** zu § 8 Abs 4: „Visus [...] auf beiden Augen erreicht“ ist wörtlich nicht erfüllbar (lit b nennt zwei verschiedene Werte für die zwei Augen). Das Modell liest es als 0,8 auf beiden Augen
  (`einaeugigTeil`, Lesart); ob das gemeint ist, ist nicht geprüft.

## Nicht modelliert

* § 7 Abs 1 (Ablauf der Untersuchung, Zweifelsfälle, Facharzt), § 7 Abs 2 Z 3 und 4 (Doppeltsehen als Messung, Dämmerungssehen, Blend- und Kontrastempfindlichkeit) als Messung.
* § 8 Abs 1 (Sehbehelf als Auflage, Lochbrillen verboten), § 8 Abs 6 und 7 (fortschreitende Augenkrankheit, Verdacht auf andere Augenerkrankungen), § 8 Abs 4 Satz 3 bis 5 (Zeitraum der augenärztlichen
  Kontrolle, Beobachtungsfahrt, Augenschutz).
* § 8 Abs 3 Satz 3 und 4: Bei einseitigem Gesichtsfelddefekt oder nicht überlappenden Defekten beider Augen sind zusätzlich die Voraussetzungen des Abs 4 (Einäugigkeit; bei nicht überlappenden Defekten ohne
  die Gesichtsfeldbestimmungen) anzuwenden. `gesichtsfeldTeil` liefert dort nur vereinfacht `unterBedingungen` und prüft diese zusätzlichen Voraussetzungen nicht.
* Die Aufteilung der Gesichtsfeldwerte nach Hälften oder nach oben und unten einzeln; die Modellwerte sind das jeweils schlechtere Maß.
* @nicht-modelliert p7/abs1: Ablauf der Sehuntersuchung, Zweifelsfälle, Beiziehung des Augenarztes.
* @nicht-modelliert p7/abs2/z3: Doppeltsehen als Messung; die Rechtsfolge in § 8 Abs 5.
* @nicht-modelliert p7/abs2/z4: Dämmerungssehen, Blend- und Kontrastempfindlichkeit, Würdigung des Sachverständigen.
* @nicht-modelliert p8/abs1: Sehbehelf als Auflage, Verbot der Lochbrillen.
* @nicht-modelliert p8/abs2/s1: Verbot der Lochbrillen und gekreuzten Zylinder.
* @nicht-modelliert p8/abs3/satz2-4: Zusätzliche Überprüfungen und Voraussetzungen bei einseitigem oder nicht überlappendem Defekt.
* @nicht-modelliert p8/abs4/satz3-5: Zeitraum der augenärztlichen Kontrolle und Beobachtungsfahrt.
* @nicht-modelliert p8/abs4/satz7: Augenschutz bei Fahrzeugen ohne Windschutzscheibe.
* @nicht-modelliert p8/abs5/satz2: Höchstdauer von fünf Jahren beim Doppeltsehen in Gruppe 1 und Anwendung des Abs 4; die Funktion gibt nur, ob erteilbar ist.
* @nicht-modelliert p8/abs6: Ermessen bei fortschreitender Augenkrankheit.
* @nicht-modelliert p8/abs7: Verdacht auf andere Augenerkrankungen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7, 8 FSG-GV (Visus, Gesichtsfeld, Gläser, Einäugigkeit, Doppeltsehen), VwGH 2006/11/0130, 2000/11/0242 | `visus_grenzen`, `gesichtsfeld_grenzen`, `glaeser_grenzen`, `einaeugigkeit_wartefrist`, `gesichtsfeld_teil_gruppen`

namespace AustrianLawLean.FSGGV.Sehen

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.FSGGV.Eignung (Gruppe Teil)

/-- § 7 Abs 2 Z 1: Genügt der Visus? Werte in Hundertsteln (0,5 = 50). Gruppe 1: beidäugig mindestens 0,5; Gruppe 2: mindestens 0,8 auf dem besseren und mindestens 0,1 auf dem anderen Auge.
    `beidaeugig`, `besseresAuge` und `schlechteresAuge` sind gemessene Werte mit oder ohne Korrektur.
    * @key p7/abs2/satz1, p7/abs2/z1/satz1, p7/abs2/z1/lita, p7/abs2/z1/litb -/
def visusGenuegt (g : Gruppe) (beidaeugig besseresAuge schlechteresAuge : Nat) : Bool :=
  match g with
  | .eins => 50 ≤ beidaeugig
  | .zwei => 80 ≤ besseresAuge && 10 ≤ schlechteresAuge

/-- § 7 Abs 2 Z 1 an den Grenzen: 0,5 (Gruppe 1), 0,8 und 0,1 (Gruppe 2) genügen, jeweils ein Hundertstel weniger nicht. Der Fall des VwGH (0,1 auf beiden Augen) genügt für Gruppe 1 nicht. -/
theorem visus_grenzen :
    visusGenuegt .eins 50 0 0 = true ∧ visusGenuegt .eins 49 0 0 = false ∧
    visusGenuegt .zwei 0 80 10 = true ∧ visusGenuegt .zwei 0 79 10 = false ∧ visusGenuegt .zwei 0 80 9 = false ∧
    visusGenuegt .eins 10 10 10 = false := by
  decide

/-- § 7 Abs 2 Z 2: Gemessenes beidäugiges Gesichtsfeld in Grad; `zentralerAusfall` heißt: es gibt einen Ausfall im zentralen Bereich (Radius 20 Grad für Gruppe 1, 30 Grad für Gruppe 2). -/
structure Gesichtsfeld where
  /-- Horizontale Außengrenzen in Grad. -/
  horizontal : Nat
  /-- Grad nach rechts und nach links (das kleinere Maß). -/
  rechtsLinks : Nat
  /-- Grad nach oben und nach unten (das kleinere Maß). -/
  obenUnten : Nat
  /-- Ausfall im zentralen Bereich. -/
  zentralerAusfall : Bool
  deriving DecidableEq, Repr

/-- § 7 Abs 2 Z 2: Genügt das Gesichtsfeld? Gruppe 1: 120/50/20, Gruppe 2: 160/70/30 Grad, ohne Ausfall im Zentrum.
    * @key p7/abs2/z2/satz1, p7/abs2/z2/lita, p7/abs2/z2/litb -/
def gesichtsfeldGenuegt (g : Gruppe) (f : Gesichtsfeld) : Bool :=
  match g with
  | .eins => 120 ≤ f.horizontal && 50 ≤ f.rechtsLinks && 20 ≤ f.obenUnten && !f.zentralerAusfall
  | .zwei => 160 ≤ f.horizontal && 70 ≤ f.rechtsLinks && 30 ≤ f.obenUnten && !f.zentralerAusfall

/-- § 7 Abs 2 Z 2 an den Grenzen: Jeder der drei Werte genügt am Grenzwert und genügt nicht einen Grad darunter; ein zentraler Ausfall genügt nie. -/
theorem gesichtsfeld_grenzen :
    gesichtsfeldGenuegt .eins ⟨120, 50, 20, false⟩ = true ∧
    gesichtsfeldGenuegt .eins ⟨119, 50, 20, false⟩ = false ∧
    gesichtsfeldGenuegt .eins ⟨120, 49, 20, false⟩ = false ∧
    gesichtsfeldGenuegt .eins ⟨120, 50, 19, false⟩ = false ∧
    gesichtsfeldGenuegt .eins ⟨120, 50, 20, true⟩ = false ∧
    gesichtsfeldGenuegt .zwei ⟨160, 70, 30, false⟩ = true ∧
    gesichtsfeldGenuegt .zwei ⟨159, 70, 30, false⟩ = false ∧
    gesichtsfeldGenuegt .zwei ⟨160, 69, 30, false⟩ = false ∧
    gesichtsfeldGenuegt .zwei ⟨160, 70, 29, false⟩ = false := by
  decide

/-- § 8 Abs 3 Satz 1: Höchstdauer der Lenkberechtigung der Gruppe 1 bei Gesichtsfeldmangel in Monaten (fünf Jahre). -/
def gesichtsfeldHoechstMonate : Nat := 60

/-- § 8 Abs 3: Der Teil Gesichtsfeld. Genügt es: erfüllt. Sonst Gruppe 2: nicht erfüllt („in keinem Fall“). Gruppe 1: überlappende Defekte beider Augen (`ueberlappend`): nicht erfüllt; sonst
    `unterBedingungen` (Ausnahmefall mit befürwortender fachärztlicher Stellungnahme, höchstens 60 Monate); ist das Überlappen nicht festgestellt: offen.
    * @key p8/abs3/satz1, p8/abs3/satz5, p8/abs3/satz6 -/
def gesichtsfeldTeil (g : Gruppe) (f : Gesichtsfeld) (ueberlappend : Wertung) : Teil :=
  if gesichtsfeldGenuegt g f then .erfuellt
  else match g with
    | .zwei => .nichtErfuellt
    | .eins =>
      match ueberlappend with
      | .ja => .nichtErfuellt
      | .nein => .unterBedingungen
      | .offen => .offen

/-- § 8 Abs 3: Bei Gruppe 1 hängt der Ausnahmefall am Überlappen der Defekte, bei Gruppe 2 nie; ein genügendes Gesichtsfeld braucht keine Ausnahme. -/
theorem gesichtsfeld_teil_gruppen :
    gesichtsfeldTeil .eins ⟨100, 50, 20, false⟩ .nein = .unterBedingungen ∧
    gesichtsfeldTeil .eins ⟨100, 50, 20, false⟩ .ja = .nichtErfuellt ∧
    gesichtsfeldTeil .eins ⟨100, 50, 20, false⟩ .offen = .offen ∧
    gesichtsfeldTeil .zwei ⟨100, 70, 30, false⟩ .nein = .nichtErfuellt ∧
    gesichtsfeldTeil .eins ⟨120, 50, 20, false⟩ .ja = .erfuellt ∧
    gesichtsfeldHoechstMonate = 60 := by
  decide

/-- § 8 Abs 2 Z 1: Die Gläserstärke der Gruppe 2 in Viertel-Dioptrien (1 D = 4): sphärisches Äquivalent je Auge, zylindrisch je Auge. -/
structure Glaeser where
  /-- Sphärisches Äquivalent des rechten Auges in Viertel-Dioptrien. -/
  sphaerischRechts : Int
  /-- Sphärisches Äquivalent des linken Auges in Viertel-Dioptrien. -/
  sphaerischLinks : Int
  /-- Zylinder des rechten Auges in Viertel-Dioptrien. -/
  zylinderRechts : Int
  /-- Zylinder des linken Auges in Viertel-Dioptrien. -/
  zylinderLinks : Int
  deriving DecidableEq, Repr

/-- Betrag einer ganzen Zahl als natürliche Zahl. -/
def betrag (x : Int) : Nat := x.natAbs

/-- § 8 Abs 2 Z 1: Liegen die Gläser innerhalb der Grenzen (höchstens +8 oder -8 D sphärisch, ±2 D zylindrisch, Differenz sphärisch zwischen den Augen höchstens 2 D)? -/
def glaeserInnerhalb (gl : Glaeser) : Bool :=
  betrag gl.sphaerischRechts ≤ 32 && betrag gl.sphaerischLinks ≤ 32 &&
  betrag gl.zylinderRechts ≤ 8 && betrag gl.zylinderLinks ≤ 8 &&
  betrag (gl.sphaerischRechts - gl.sphaerischLinks) ≤ 8

/-- § 8 Abs 2 Z 1 an den Grenzen: 8 D (32), 2 D (8) und die Differenz von 2 D (8) genügen, je ein Viertel mehr nicht. -/
theorem glaeser_grenzen :
    glaeserInnerhalb ⟨32, 32, 8, 8⟩ = true ∧ glaeserInnerhalb ⟨-32, -32, -8, 8⟩ = true ∧
    glaeserInnerhalb ⟨33, 33, 0, 0⟩ = false ∧ glaeserInnerhalb ⟨0, 0, 9, 0⟩ = false ∧
    glaeserInnerhalb ⟨32, 24, 0, 0⟩ = true ∧ glaeserInnerhalb ⟨32, 23, 0, 0⟩ = false := by
  decide

/-- § 8 Abs 2: Die Eignung der Gruppe 2 bei Visus nur mit Korrektur: gilt als gegeben, wenn keine Bedenken auf Grund der bisherigen Verwendung von Sehbehelfen bestehen (`keineBedenken`) und eine der drei
    Alternativen erfüllt ist (Gläser innerhalb der Grenzen, fachärztliche Stellungnahme, Kontaktlinsen). Alles Wertungen; der Fall `ja` ist erfüllt, `nein` nicht erfüllt, `offen` bleibt offen.
    * @key p8/abs2/satz1, p8/abs2/z1, p8/abs2/z2, p8/abs2/z3 -/
def korrekturGruppe2 (keineBedenken : Wertung) (gl : Glaeser) (fachaerztlich kontaktlinsen : Wertung) : Wertung :=
  und keineBedenken (oder (ofBool (glaeserInnerhalb gl)) (oder fachaerztlich kontaktlinsen))

/-- § 8 Abs 2: Ohne Bedenken genügt eine der drei Alternativen; Bedenken schließen es aus, auch bei innerhalb liegenden Gläsern; sind die Bedenken nicht beurteilt, bleibt es offen. -/
theorem korrektur_gruppe2_beispiele :
    korrekturGruppe2 .ja ⟨32, 32, 8, 8⟩ .nein .nein = .ja ∧
    korrekturGruppe2 .ja ⟨40, 40, 0, 0⟩ .ja .nein = .ja ∧
    korrekturGruppe2 .ja ⟨40, 40, 0, 0⟩ .nein .ja = .ja ∧
    korrekturGruppe2 .ja ⟨40, 40, 0, 0⟩ .nein .nein = .nein ∧
    korrekturGruppe2 .nein ⟨0, 0, 0, 0⟩ .ja .ja = .nein ∧
    korrekturGruppe2 .offen ⟨0, 0, 0, 0⟩ .nein .nein = .offen := by
  decide

/-- § 8 Abs 4 Satz 6: Frühester Tag, an dem nach Eintritt der Einäugigkeit wieder eine Lenkberechtigung erteilt oder belassen werden darf. **Lesart**: Die Sechs-Monate-Frist wird nach Art einer Monatsfrist
    gezählt; sie endet mit Ablauf des Tages, der durch seine Zahl dem Tag des Eintritts entspricht (`Datum.plusMonate eintritt 6`), frühester Erteilungstag ist der Folgetag.
    * @key p8/abs4/satz6 -/
def einaeugigkeitFruehestens (eintritt : Datum) : Datum :=
  Datum.folgetag (Datum.plusMonate eintritt 6)

/-- § 8 Abs 4 Satz 6: Ist die Wartefrist am Tag `heute` abgelaufen? -/
def einaeugigkeitWartefristAbgelaufen (eintritt heute : Datum) : Bool :=
  Datum.le (einaeugigkeitFruehestens eintritt) heute

/-- § 8 Abs 4 Satz 6, beidseitig: Eintritt am 15. 3. 2026: Am 15. 9. 2026 (Ablauf der sechs Monate) noch nicht, am 16. 9. 2026 ja. -/
theorem einaeugigkeit_wartefrist :
    einaeugigkeitWartefristAbgelaufen ⟨2026, 3, 15⟩ ⟨2026, 9, 15⟩ = false ∧
    einaeugigkeitWartefristAbgelaufen ⟨2026, 3, 15⟩ ⟨2026, 9, 16⟩ = true := by
  decide

/-- § 8 Abs 4: Der Teil bei fehlendem Auge oder funktioneller Einäugigkeit. Ist die Einäugigkeit nicht festgestellt (`nein`), gilt diese Regel nicht (`erfuellt`, andere Teile entscheiden); ist sie nicht beurteilt: offen.
    Festgestellt: Gruppe 2 braucht den Visus von 0,8 auf beiden Augen (**Lesart** des „auf beiden Augen“), sonst nicht erfüllt; Gruppe 1: nur unter Bedingungen (fachärztliche Stellungnahme zum gesunden Auge),
    nicht vor Ablauf der sechs Monate (`wartefristAbgelaufen`).
    * @key p8/abs4/satz1, p8/abs4/satz2 -/
def einaeugigTeil (g : Gruppe) (einaeugig : Wertung) (visusRechts visusLinks : Nat) (wartefristAbgelaufen : Bool) : Teil :=
  match einaeugig with
  | .nein => .erfuellt
  | .offen => .offen
  | .ja =>
    if !wartefristAbgelaufen then .nichtErfuellt
    else match g with
      | .eins => .unterBedingungen
      | .zwei => if 80 ≤ visusRechts && 80 ≤ visusLinks then .unterBedingungen else .nichtErfuellt

/-- § 8 Abs 4: Innerhalb der sechs Monate nie; danach Gruppe 1 unter Bedingungen, Gruppe 2 nur bei Visus auf beiden Augen. -/
theorem einaeugig_teil_beispiele :
    einaeugigTeil .eins .ja 100 0 false = .nichtErfuellt ∧
    einaeugigTeil .eins .ja 100 0 true = .unterBedingungen ∧
    einaeugigTeil .zwei .ja 100 16 true = .nichtErfuellt ∧
    einaeugigTeil .zwei .ja 100 80 true = .unterBedingungen ∧
    einaeugigTeil .eins .nein 0 0 false = .erfuellt ∧ einaeugigTeil .eins .offen 0 0 true = .offen := by
  decide

/-- § 8 Abs 5 und 8: Doppeltsehen und Augenzittern (Nystagmus). Gruppe 2: nie. Gruppe 1: nur unter Bedingungen (befürwortende fachärztliche Stellungnahme; bei Doppeltsehen zusätzlich Auflage der Abdeckung und
    höchstens fünf Jahre); ohne Feststellung (`nein`) gilt die Regel nicht, nicht beurteilt: offen.
    Die Voraussetzungen der Gruppe 1 (befürwortende Stellungnahme, Auflage der optischen Vorrichtung) sind nicht einzeln gerechnet.
    * @key p8/abs5/satz1, p8/abs5/satz3, p8/abs8 -/
def doppeltsehenOderNystagmus (g : Gruppe) (festgestellt : Wertung) : Teil :=
  match festgestellt with
  | .nein => .erfuellt
  | .offen => .offen
  | .ja =>
    match g with
    | .zwei => .nichtErfuellt
    | .eins => .unterBedingungen

/-- § 8 Abs 5 und 8: Gruppe 2 nie, Gruppe 1 nur unter Bedingungen. -/
theorem doppeltsehen_nystagmus_gruppen :
    doppeltsehenOderNystagmus .zwei .ja = .nichtErfuellt ∧ doppeltsehenOderNystagmus .eins .ja = .unterBedingungen ∧
    doppeltsehenOderNystagmus .eins .nein = .erfuellt ∧ doppeltsehenOderNystagmus .zwei .offen = .offen := by
  decide

/-- Der Teil Sehen insgesamt (für `Eignung.behinderungenTeil` als Eingabe `sehmangel`): Der Visus genügt oder nicht (Wertung als Bool aus der Messung), zusammen mit dem Teil des Gesichtsfeldes. -/
def sehenTeil (visusOk : Bool) (gesichtsfeld : Teil) : Teil :=
  (if visusOk then Teil.erfuellt else Teil.nichtErfuellt).und gesichtsfeld

/-- Ein zu geringer Visus macht das Sehen nicht erfüllt, auch wenn das Gesichtsfeld genügt; beides erfüllt ergibt erfüllt. -/
theorem sehen_teil_beispiele :
    sehenTeil false .erfuellt = .nichtErfuellt ∧ sehenTeil true .erfuellt = .erfuellt ∧
    sehenTeil true .unterBedingungen = .unterBedingungen := by
  decide

end AustrianLawLean.FSGGV.Sehen
