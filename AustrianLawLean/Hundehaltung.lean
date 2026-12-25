import AustrianLawLean.Grundlagen.Bundesland
import AustrianLawLean.TSchG.Hundehaltung
import AustrianLawLean.WrTHG.Leinenpflicht
import AustrianLawLean.WrTHG.Hundefuehrschein
import AustrianLawLean.WrTHG.Strafen
import AustrianLawLean.WrTHG.Pflichthunde
import AustrianLawLean.HAG.Hundeabgabe
import AustrianLawLean.NOeHHG.Gefaehrlichkeit
import AustrianLawLean.NOeHHG.Fuehren
import AustrianLawLean.StLSG.Tierhaltung
import AustrianLawLean.OoeHHG.Hundehaltung
import AustrianLawLean.BgldLSG.Hundehaltung
import AustrianLawLean.KtnLSiG.Hundehaltung
import AustrianLawLean.SbgLSG.Hundehaltung
import AustrianLawLean.TirLPG.Hundehaltung
import AustrianLawLean.VbgLSG.Hundehaltung

/-!
# Hundehaltung nach Bundesland

Die Tierhaltung im Alltag ist zum großen Teil Landessache: Leinen- und Maulkorbpflicht, Listenhunde,
Sachkunde, Haftpflicht, Hundeabgabe. Der Bund regelt im Tierschutzgesetz die Tierquälerei, die
Sachkunde (seit 1. Juli 2026) und die Kennzeichnung (Modul `TSchG`). Leine oder Maulkorb im Ort
(`leineImOrtPflichtErfuellt`) und die Mindestsumme der Haftpflicht (`haftpflichtMindestsumme`) sind für alle neun
Länder ausgeführt. Listenhunde sind nur für Wien, Niederösterreich und Oberösterreich ausgeführt, die
Strafrahmen, die Hundeabgabe und die Nachweise nur für Wien und Niederösterreich (die Sachkunde der übrigen
Länder steht in `Hundehaltung.Uebersicht`).

**Ehrlichkeit:** `none` heißt „das Modell sagt dazu nichts“, nicht „gibt es nicht“. `some` gilt nur im Rahmen
der Dateiköpfe der Module.

## Befunde

* **Gleiche Mindestsumme der Haftpflicht (`haftpflicht_wien_noe_gleich`):** Beide Länder verlangen
  eine Haftpflichtversicherung mit mindestens 725 000 Euro (Wien § 5 Abs 11, Niederösterreich § 4 Abs 8).
* **Listenhunde brauchen beides (`beide_verlangen_beides`):** An öffentlichen Orten (Niederösterreich: im
  Ortsbereich) verletzt ein Listenhund mit nur Leine oder nur Maulkorb in beiden Ländern die Pflicht;
  entscheidend ist aber, wer „Listenhund“ ist: Wien bestimmt die hundeführscheinpflichtigen Hunde durch
  Verordnung (§ 5a Abs 2 nennt heute den Magistrat; die geltende Verordnung LGBl. Nr. 33/2010 stammt von der
  Landesregierung, gilt nach § 15 Abs 8 als Verordnung des Magistrats weiter und nennt zwölf Rassen, `WrTHG.Pflichthunde`), Niederösterreich nennt acht Rassen im Gesetz.
* **Verschiedene Listen (`listen_wien_noe`):** Sieben Rassen stehen in beiden Listen (Bullterrier, Staffordshire
  Bullterrier, American Staffordshire Terrier, Pit Bull, Rottweiler, Dogo Argentino, Tosa Inu). Nur in Wien stehen
  Mastino Napoletano, Mastin Espanol, Fila Brasileiro, Mastiff und Bullmastiff; nur in Niederösterreich der Bandog.
  Ein reinrassiger Mastiff ist in Wien hundeführscheinpflichtig und löst in Niederösterreich nach der Liste des
  Gesetzes keine Vermutung aus (eine Verordnung nach § 2 Abs 3 NÖ Hundehaltegesetz ist ein Parameter). Dass „Pit
  Bull Terrier“ (Wien) und „Pit-Bull“ (Niederösterreich) dieselbe Rasse meinen, ist eine Lesart. Bei den Kreuzungen
  nennt Niederösterreich ausdrücklich auch „deren Kreuzungen untereinander oder mit anderen Hunden“, die Wiener
  Verordnung nur „Kreuzungen dieser Hunde untereinander bzw. mit anderen Hunden“; das Wiener Modell lässt eine spätere
  Generation mit nicht gelisteten Vorfahren offen (`WrTHG.Pflichthunde.offen_nur_spaetere_generation`).
* **Strafrahmen verschieden (`wien_leinenstrafe_hoeher`):** Für den Verstoß gegen die allgemeine
  Leinen- oder Maulkorbpflicht droht in Wien bis zu 20 000 Euro (mindestens 100 Euro), in Niederösterreich
  bis zu 7 000 Euro (ohne Mindeststrafe).
* **Verschiedene Nachweise (`listenhund_nachweis`):** Wien verlangt für Listenhunde eine
  Hundeführscheinprüfung, die nach 21 bis 24 Monaten zu wiederholen ist; Niederösterreich die erweiterte
  Sachkunde von zehn Stunden mit dem Hund.
* **Bundes-Kurs länger als NÖ-Sachkunde (`bundeskurs_laenger_als_noe_sachkunde`):** Der Kurs nach § 13 Abs 4
  TSchG (vier Unterrichtseinheiten zu je 60 Minuten) ist ab 1. Juli 2026 länger als die allgemeine
  Sachkunde nach dem NÖ Hundehaltegesetz (drei Stunden). Beides gilt nebeneinander; ob eine Ausbildung
  die andere ersetzt, ist hier nicht modelliert.
* **Hundeabgabe Wien (`hundeabgabe_wien_2027`):** Der Höchstbetrag für den ersten Hund steigt von
  72,67 Euro (2026) auf 120 Euro (ab 2027); in Niederösterreich ist die Hundeabgabe nicht modelliert.

## Nicht modelliert

Alles, was die Moduldateien als nicht modelliert nennen (Verordnungen, Verfahren, Gemeindeverordnungen,
Ermessen der Behörden, Übergangsrecht). Die Haftung des Tierhalters nach § 1320 ABGB steht in
`ABGB/HaftungDritte`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Ländervergleich Hundehaltung (Leine und Haftpflicht für neun Länder) | `haftpflicht_fuenf_laender_725000`, `haftpflicht_wien_noe_gleich`, `beide_verlangen_beides`, `wien_leinenstrafe_hoeher`, `bundeskurs_laenger_als_noe_sachkunde`, `hundeabgabe_wien_2027`

namespace AustrianLawLean.Hundehaltung

open Grundlagen

/-- Mindestsumme der Haftpflichtversicherung für einen Hund in Cent: Wien § 5 Abs 11 Wiener
    Tierhaltegesetz, Niederösterreich § 4 Abs 8 NÖ Hundehaltegesetz; sonst `none`. -/
def haftpflichtMindestsumme (land : Bundesland) : Option Nat :=
  match land with
  | .wien => some WrTHG.Leinenpflicht.mindestsumme
  | .niederoesterreich => some NOeHHG.Fuehren.mindestsumme
  | .oberoesterreich => some OoeHHG.Hundehaltung.mindestdeckung
  | .salzburg => some SbgLSG.Hundehaltung.mindestdeckung
  | .steiermark =>
      match StLSG.Tierhaltung.versicherungGenuegt ⟨2026, 12, 25⟩ 725000,
          StLSG.Tierhaltung.versicherungGenuegt ⟨2026, 12, 25⟩ 724999 with
      | some true, some false => some 72500000
      | _, _ => none
  | _ => none

/-- Der Tag, auf den sich die Ländervergleiche beziehen (Stand des Abrufs). -/
def heute : Datum := ⟨2026, 12, 25⟩

/-- Sind für einen gewöhnlichen (nicht bissigen, nicht auffälligen, kleinen) Hund an einem öffentlichen Ort im Ort
    die Leinen- und Maulkorbregeln des Landesgesetzes erfüllt (nicht: Aufsichtspflicht, Gemeindeverordnungen)? Kärnten: Ort mit vielen Menschen, Tieren oder Verkehrsmitteln. Salzburg,
    Burgenland und Vorarlberg: keine allgemeine Leinenpflicht (die Gemeinde kann; Vorarlberg nicht auf
    Kinderspielplätzen). Parks, Menschenansammlungen und Verkehrsmittel sind eigene Orte und hier nicht
    gemeint. `none`, wenn das Landesmodul für den Tag nichts aussagt. -/
def leineImOrtPflichtErfuellt (d : Datum) (land : Bundesland) (maulkorb leine : Bool) : Option Bool :=
  match land with
  | .wien => some ((WrTHG.Leinenpflicht.verletzt {} { oeffentlicherOrt := true } ⟨maulkorb, leine⟩).isEmpty)
  | .niederoesterreich =>
      some ((NOeHHG.Fuehren.verletzt {} { oeffentlichImOrtsbereich := true } ⟨maulkorb, leine⟩).isEmpty)
  | .oberoesterreich => OoeHHG.Hundehaltung.leineMaulkorbPflichtErfuellt d OoeHHG.Hundehaltung.gewoehnlich .ortsgebiet maulkorb leine
  | .steiermark => StLSG.Tierhaltung.hundGesichert d .oeffentlich maulkorb leine false false
  | .tirol => TirLPG.Hundehaltung.erlaubt d false maulkorb leine
  | .kaernten => KtnLSiG.Hundehaltung.leineMaulkorbPflichtErfuellt d false true false false maulkorb leine
  | .salzburg => SbgLSG.Hundehaltung.gefaehrlicheHundePflichtErfuellt d false maulkorb leine
  | .burgenland => BgldLSG.Hundehaltung.auffaelligeHundePflichtErfuellt d false false false maulkorb leine
  | .vorarlberg => VbgLSG.Hundehaltung.spielplatzPflichtErfuellt d false maulkorb leine

/-- Verstößt ein Listenhund an einem öffentlichen Ort (Niederösterreich: im Ortsbereich) gegen die
    Pflicht, wenn er einen Maulkorb (`maulkorb`) und eine Leine (`leine`) trägt oder nicht? Wien: § 5a
    Abs 12 (Hund nach Abs 2, öffentlicher Ort, im Modell zwölf Monate alt, also nach Vollendung des sechsten
    Lebensmonats, keine Befreiung), Niederösterreich:
    § 8 Abs 4, Oberösterreich § 9 Abs 3 (spezielle Rasse, 24 Monate, keine Befreiung); sonst `none` (im
    Landesgesetz keine Liste oder, in Vorarlberg, keine eigene Leinenregel für Kampfhunde). -/
def listenhundVerstoss (land : Bundesland) (maulkorb leine : Bool) : Option Bool :=
  match land with
  | .oberoesterreich =>
      (OoeHHG.Hundehaltung.leineMaulkorbPflichtErfuellt heute ⟨true, 24, false, false, false, 30, 12, false, false, false⟩ .ortsgebiet maulkorb leine).map (!·)
  | .wien => some (let p := WrTHG.Hundefuehrschein.pflicht .oeffentlich 12 .keine
                   (p.1 && !maulkorb) || (p.2 && !leine))
  | .niederoesterreich =>
      some (decide (4 ∈ NOeHHG.Fuehren.verletzt { listenhund := true }
        { oeffentlichImOrtsbereich := true } ⟨maulkorb, leine⟩))
  | _ => none

/-- Höchststrafe in Cent für den Verstoß gegen die allgemeine Leinen- oder Maulkorbpflicht: Wien § 13
    Abs 2 Z 3 (bis 20 000 Euro), Niederösterreich § 10 Abs 1 Z 14 mit Abs 2 (bis 7 000 Euro); sonst
    `none`. -/
def hoechststrafeLeine (land : Bundesland) : Option Nat :=
  match land with
  | .wien => some (WrTHG.Strafen.hoechst .maulkorbOderLeine)
  | .niederoesterreich => some (NOeHHG.Fuehren.hoechst .fuehrenAbs1Bis3)
  | _ => none

/-- Mindeststrafe in Cent für denselben Verstoß: Wien § 13 Abs 4 (100 Euro), Niederösterreich keine
    (0); sonst `none`. -/
def mindeststrafeLeine (land : Bundesland) : Option Nat :=
  match land with
  | .wien => some (WrTHG.Strafen.mindest .maulkorbOderLeine)
  | .niederoesterreich => some 0
  | _ => none

/-- Der Nachweis, den das Landesrecht für Listenhunde zusätzlich verlangt. -/
inductive Nachweis where
  /-- Wien § 5a: Hundeführscheinprüfung (für Hunde nach der Verordnung nach § 5a Abs 2). -/
  | hundefuehrscheinPruefung
  /-- Niederösterreich § 4 Abs 6: erweiterte Sachkunde von zehn Stunden mit dem Hund. -/
  | erweiterteSachkunde
  deriving DecidableEq, Repr

/-- Zusätzlicher Nachweis für Listenhunde: Wien, Niederösterreich; sonst `none`. -/
def listenhundNachweis (land : Bundesland) : Option Nachweis :=
  match land with
  | .wien => some .hundefuehrscheinPruefung
  | .niederoesterreich => some .erweiterteSachkunde
  | _ => none

/-- Minuten der allgemeinen Sachkunde nach Landesrecht: Niederösterreich § 4 Abs 4 (drei Stunden);
    Wien regelt sie in einer Verordnung (`none`, nicht modelliert). -/
def allgemeineSachkundeMinuten (land : Bundesland) : Option Nat :=
  match land with
  | .niederoesterreich => some (NOeHHG.Fuehren.allgemeineSachkundeStunden * 60)
  | _ => none

/-- Minuten des Kurses nach § 13 Abs 4 TSchG (Bund, ab 1. Juli 2026). -/
def bundesKursMinuten : Nat := TSchG.Hundehaltung.mindestEinheiten * 60

/-- Höchstbetrag der Hundeabgabe in Cent für den ersten Hund, in der Fassung `f`: Wien § 3 HAG; sonst
    `none` (nicht modelliert). -/
def hundeabgabeErsterHund (land : Bundesland) (f : HAG.Hundeabgabe.Fassung) : Option Nat :=
  match land with
  | .wien => some (HAG.Hundeabgabe.hoechstbetrag f 1 false)
  | _ => none

/-- Beispiele zu den Funktionen. -/
example :
    haftpflichtMindestsumme .wien = some 72500000 ∧ haftpflichtMindestsumme .tirol = none ∧
    listenhundVerstoss .wien true true = some false ∧ listenhundVerstoss .wien false true = some true ∧
    listenhundVerstoss .niederoesterreich true false = some true ∧
    listenhundVerstoss .niederoesterreich true true = some false ∧
    listenhundVerstoss .salzburg true true = none ∧
    hoechststrafeLeine .wien = some 2000000 ∧ hoechststrafeLeine .niederoesterreich = some 700000 ∧
    mindeststrafeLeine .wien = some 10000 ∧ mindeststrafeLeine .niederoesterreich = some 0 ∧
    listenhundNachweis .vorarlberg = none ∧
    allgemeineSachkundeMinuten .niederoesterreich = some 180 ∧ allgemeineSachkundeMinuten .wien = none ∧
    hundeabgabeErsterHund .wien .bis2026 = some 7267 ∧ hundeabgabeErsterHund .wien .ab2027 = some 12000 ∧
    hundeabgabeErsterHund .niederoesterreich .ab2027 = none := by
  decide

/-- Befund: Wo das Landesgesetz eine Mindestsumme für jeden Hund nennt, sind es 725 000 Euro (Wien,
    Niederösterreich, Oberösterreich, Salzburg, Steiermark); Burgenland, Kärnten, Tirol und Vorarlberg nennen
    keine für jeden Hund. -/
theorem haftpflicht_fuenf_laender_725000 :
    haftpflichtMindestsumme .wien = some 72500000 ∧ haftpflichtMindestsumme .niederoesterreich = some 72500000 ∧
    haftpflichtMindestsumme .oberoesterreich = some 72500000 ∧ haftpflichtMindestsumme .salzburg = some 72500000 ∧
    haftpflichtMindestsumme .steiermark = some 72500000 ∧ haftpflichtMindestsumme .burgenland = none ∧
    haftpflichtMindestsumme .kaernten = none ∧ haftpflichtMindestsumme .tirol = none ∧
    haftpflichtMindestsumme .vorarlberg = none := by
  decide

/-- Befund: Wien und Niederösterreich verlangen dieselbe Mindestsumme der Haftpflicht. -/
theorem haftpflicht_wien_noe_gleich :
    haftpflichtMindestsumme .wien = haftpflichtMindestsumme .niederoesterreich := by
  decide

/-- Befund: Ein Listenhund verletzt die Pflicht in beiden Ländern genau dann, wenn Maulkorb oder
    Leine fehlt. -/
theorem beide_verlangen_beides (mk le : Bool) :
    listenhundVerstoss .wien mk le = some (!(mk && le)) ∧
    listenhundVerstoss .niederoesterreich mk le = some (!(mk && le)) := by
  cases mk <;> cases le <;> decide

/-- Befund: Die Höchststrafe für den Verstoß gegen die allgemeine Leinen- oder Maulkorbpflicht ist in
    Wien höher als in Niederösterreich, die Mindeststrafe auch. -/
theorem wien_leinenstrafe_hoeher :
    ∃ w n, hoechststrafeLeine .wien = some w ∧ hoechststrafeLeine .niederoesterreich = some n ∧ n < w ∧
    ∃ wm nm, mindeststrafeLeine .wien = some wm ∧ mindeststrafeLeine .niederoesterreich = some nm ∧
      nm < wm := by
  exact ⟨_, _, rfl, rfl, by decide, _, _, rfl, rfl, by decide⟩

/-- Befund: Die Länder verlangen verschiedene Nachweise für Listenhunde. -/
theorem listenhund_nachweis :
    listenhundNachweis .wien = some .hundefuehrscheinPruefung ∧
    listenhundNachweis .niederoesterreich = some .erweiterteSachkunde := by
  decide

/-- Befund: Der Bundes-Kurs nach § 13 Abs 4 TSchG ist länger als die allgemeine Sachkunde
    nach dem NÖ Hundehaltegesetz. -/
theorem bundeskurs_laenger_als_noe_sachkunde :
    ∃ m, allgemeineSachkundeMinuten .niederoesterreich = some m ∧ m < bundesKursMinuten := by
  exact ⟨_, rfl, by decide⟩

/-- Befund: Der Höchstbetrag der Hundeabgabe für den ersten Hund in Wien steigt von 2026 auf 2027. -/
theorem hundeabgabe_wien_2027 :
    ∃ a b, hundeabgabeErsterHund .wien .bis2026 = some a ∧ hundeabgabeErsterHund .wien .ab2027 = some b ∧
      a < b := by
  exact ⟨_, _, rfl, rfl, by decide⟩

/-- Die Rasse der Wiener Verordnung (LGBl. Nr. 33/2010, § 1) in der Aufzählung des § 2 Abs 2 NÖ Hundehaltegesetz: gleiche Namen,
    „Pit Bull Terrier“ als „Pit-Bull“ (Lesart); alle übrigen Wiener Rassen kommen in der NÖ-Liste nicht vor (`andere`). -/
def rasseNoe : WrTHG.Pflichthunde.Rasse → NOeHHG.Gefaehrlichkeit.Rasse
  | .bullterrier => .bullterrier
  | .staffordshireBullterrier => .staffordshireBullterrier
  | .americanStaffordshireTerrier => .americanStaffordshireTerrier
  | .pitBullTerrier => .pitBull
  | .rottweiler => .rottweiler
  | .dogoArgentino => .dogoArgentino
  | .tosaInu => .tosaInu
  | _ => .andere

/-- **Befund: Die Listen der beiden Länder sind verschieden.** Sieben Rassen der Wiener Verordnung stehen auch in § 2 Abs 2 NÖ
    Hundehaltegesetz; fünf stehen nur in Wien und lösen in Niederösterreich nach der Liste keine Rassevermutung aus (ohne Verordnung nach
    § 2 Abs 3, ohne Zweifel und Gutachten); der Bandog steht nur in Niederösterreich (in Wien `sonstige`, `nein`). Welche Rassen beide
    Listen gemeinsam haben, hängt an der Zuordnung `rasseNoe`. -/
theorem listen_wien_noe :
    (∀ r ∈ [WrTHG.Pflichthunde.Rasse.bullterrier, .staffordshireBullterrier, .americanStaffordshireTerrier, .pitBullTerrier,
        .rottweiler, .dogoArgentino, .tosaInu],
      WrTHG.Pflichthunde.nachVerordnung (.rein r) = .ja ∧
      NOeHHG.Gefaehrlichkeit.einstufen [rasseNoe r] false false false = .vermutet) ∧
    (∀ r ∈ [WrTHG.Pflichthunde.Rasse.mastinoNapoletano, .mastinEspanol, .filaBrasileiro, .mastiff, .bullmastiff],
      WrTHG.Pflichthunde.nachVerordnung (.rein r) = .ja ∧
      NOeHHG.Gefaehrlichkeit.einstufen [rasseNoe r] false false false = .keineRassevermutung) ∧
    NOeHHG.Gefaehrlichkeit.einstufen [.bandog] false false false = .vermutet ∧
    WrTHG.Pflichthunde.nachVerordnung (.rein .sonstige) = .nein ∧
    (WrTHG.Pflichthunde.liste.filter (fun r => rasseNoe r != .andere)).length = 7 := by
  decide

end AustrianLawLean.Hundehaltung
