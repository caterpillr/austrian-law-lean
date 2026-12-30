import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.StbG.Verlust

/-!
# Entscheidungsbaum ‚Verliere ich die Staatsbürgerschaft, wenn ich eine zweite annehme?‘

Sechs Bilder: Ich habe die fremde Staatsangehörigkeit schon (§§ 27, 28), ich war damals nicht voll handlungsfähig (§ 27 Abs 2 und 3), ein Elternteil hat die
Staatsbürgerschaft verloren (§ 29), ich habe sie noch nicht (§§ 28, 30) und fremder Militärdienst (§ 32). Alle Ergebnisse stützen sich auf `StbG.Verlust`.
Fassung: RIS, 30. Dezember 2026; für 2027 ist keine Änderung kundgemacht. Gesetzesnummer `10005579`; zitiert unter anderem § 30 (`NOR40205580`).
Die Bilder folgen dem heutigen Text; ein früherer Erwerb richtet sich nach dem Recht von damals (ältere Fassungen nicht gelesen), die Kästen sagen das.

## Befunde

* **Wer schon erworben hat, bekommt keine Entwarnung allein deshalb, weil er jetzt einen Antrag stellen könnte:** Die Beibehaltung wirkt nur, wenn sie vor dem Erwerb bewilligt war.
* **Die Bilder 1 bis 3 sagen genau dann ‚verloren‘, wenn `verliert` wahr ist** (`eigener_erwerb_wie_modell`).
* **Bild 4 sagt genau dann ‚erstreckt‘, wenn `erstrecktAufKind` wahr ist** (`erstreckung_wie_modell`).

## Zweifel

* Was eine ‚ausdrückliche Zustimmung‘ ist, zeigt der Einzelfall (etwa eine Registrierung eines im Ausland geschlossenen Rechtsgeschäfts). Der Baum fragt nach eigenen Schritten und schickt Unklares zur Behörde.
* Die Ausnahme aus dem Unionsrecht (VwGH Ra 2023/01/0110, Ra 2021/01/0356, nur Rechtssätze gelesen) ist Wertung und nicht Teil des Modells. Die Kästen nennen sie als Ausnahme.

## Nicht modelliert

Verzicht (§§ 37, 38), Entziehung nach §§ 33 bis 36, das Feststellungsverfahren, Wahlkinder gesondert, Wiedererwerb (nur im Text der Seite).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 27 bis 30, 32 StbG als Entscheidungsbaum | `eigener_erwerb_wie_modell`, `erstreckung_wie_modell`, `vorher_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.StbG.DiagrammVerlust

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open StbG.Verlust

def linkV (n : Lean.Name) : String := docs `AustrianLawLean.StbG.Verlust (`AustrianLawLean.StbG.Verlust ++ n)

inductive Blatt where
  | weiter2 | weiterPar | weiter3 | weiter4 | geschuetzt | verloren | verlustOffen | klaeren
  | nichtEigener | kindNicht | kindVerloren
  | nichtErstreckt | erstreckt | erstreckungOffen
  | ohneSchritt | bewilligt | dringend | beantragen | keinGrund | vorherOffen
  | entzug | entzugOffen | nichtFreiwillig | militaerOffen | vorEintritt
  deriving DecidableEq, Repr

structure Lage where
  erworben : Wertung := .offen
  eigenerSchritt : Wertung := .offen
  bewilligt : Wertung := .offen
  inZweiJahren : Wertung := .offen
  handlungsfaehig : Wertung := .offen
  vertreterSchritt : Wertung := .offen
  ab14 : Wertung := .offen
  selbstZugestimmt : Wertung := .offen
  eltern : Wertung := .offen
  gericht : Wertung := .offen
  elternteilVerlor : Wertung := .offen
  minderjaehrigLedig : Wertung := .offen
  andererBleibt : Wertung := .offen
  folgt : Wertung := .offen
  kindOhneZustimmung : Wertung := .offen
  antragGeplant : Wertung := .offen
  schonEingereicht : Wertung := .offen
  grund : Wertung := .offen
  militaer : Wertung := .offen
  freiwillig : Wertung := .offen
  willEintreten : Wertung := .offen

/-! ## Die Bilder -/

def bild1 : Baum Lage Blatt :=
  .fragen3 "da" "Haben Sie die andere\nStaatsangehörigkeit schon\nbekommen?" Lage.erworben "NOR40205578" (linkV `verliert)
    (.fragen3 "schritt" "Haben Sie dafür selbst etwas\nbeantragt, erklärt oder\nausdrücklich zugestimmt (auch\nIhr Vertreter für Sie)?" Lage.eigenerSchritt "NOR40205578" (linkV `verliert)
      (.fragen3 "bew" "Hatte die Behörde Ihnen\ndavor die Beibehaltung\nfür diesen Staat\nbewilligt (Bescheid)?" Lage.bewilligt "NOR40205579" (linkV `beibehaltungGrund)
        (.fragen3 "zwei" "Haben Sie die Staats-\nangehörigkeit binnen 2 Jahren\nnach dem Bescheid bekommen?" Lage.inZweiJahren "NOR40205579" (linkV `bewilligungWirkt)
          (.blatt .geschuetzt)
          (.fragen3 "voll2" "Waren Sie damals voll\nhandlungsfähig (meist:\nvolljährig)?" Lage.handlungsfaehig "NOR40205578" (linkV `verliert)
            (.blatt .verloren) (.blatt .weiter2) (.blatt .verlustOffen))
          (.blatt .verlustOffen))
        (.fragen3 "voll" "Waren Sie beim Erwerb voll\nhandlungsfähig (meist:\nvolljährig)?" Lage.handlungsfaehig "NOR40205578" (linkV `verliert)
          (.blatt .verloren) (.blatt .weiter2) (.blatt .verlustOffen))
        (.blatt .verlustOffen))
      (.blatt .weiter3)
      (.blatt .klaeren))
    (.blatt .weiter4)
    (.blatt .klaeren)

def bild2 : Baum Lage Blatt :=
  .fragen3 "vertr" "Haben Ihre Eltern oder Ihr\nVertreter den Antrag\ngestellt, oder ihm vor dem\nErwerb ausdrücklich\nzugestimmt?" Lage.vertreterSchritt "NOR40205578" (linkV `kind_unter_14_vertreter_genuegt)
    (.fragen3 "alt" "Waren Sie beim Erwerb schon\n14 Jahre alt und\nminderjährig?" Lage.ab14 "NOR40205578" (linkV `kind_ab_14_braucht_eigene_zustimmung)
      (.fragen3 "selbst" "Haben Sie selbst vor dem\nErwerb ausdrücklich\nzugestimmt?" Lage.selbstZugestimmt "NOR40205578" (linkV `kind_ab_14_braucht_eigene_zustimmung)
        (.blatt .weiterPar) (.blatt .kindNicht) (.blatt .verlustOffen))
      (.blatt .weiterPar)
      (.blatt .verlustOffen))
    (.blatt .kindNicht)
    (.blatt .verlustOffen)

def bild2b : Baum Lage Blatt :=
  .fragen3 "par" "War Ihr Vertreter ein\nElternteil oder\nWahlelternteil?" Lage.eltern "NOR40205578" (linkV `verliert)
    (.blatt .kindVerloren)
    (.fragen3 "gericht" "Hat das Pflegschaftsgericht\nvorher genehmigt?" Lage.gericht "NOR40205578" (linkV `verliert)
      (.blatt .kindVerloren) (.blatt .kindNicht) (.blatt .verlustOffen))
    (.blatt .verlustOffen)

def bild3 : Baum Lage Blatt :=
  .fragen3 "elt" "Hat Ihre Mutter, Ihr Vater oder\nein Wahlelternteil damals die\nösterr. Staatsbürgerschaft durch\nAnnahme einer anderen verloren?" Lage.elternteilVerlor "NOR40154209" (linkV `erstrecktAufKind)
    (.fragen3 "kind" "Waren Sie damals minderjährig\nund ledig?" Lage.minderjaehrigLedig "NOR40154209" (linkV `erstrecktAufKind)
      (.fragen3 "and" "Blieb der andere Elternteil\nösterreichische Staatsbürgerin\noder Staatsbürger?" Lage.andererBleibt "NOR40154209" (linkV `erstrecktAufKind)
        (.blatt .nichtErstreckt)
        (.fragen3 "folgt" "Folgten Sie dem Elternteil von\nRechts wegen in die andere\nStaatsangehörigkeit, oder wären\nSie gefolgt, hätten Sie sie\nnicht schon gehabt?" Lage.folgt "NOR40154209" (linkV `erstrecktAufKind)
          (.fragen3 "vierzehn" "Waren Sie 14 oder älter und\nhaben Sie nicht ausdrücklich\nzugestimmt?" Lage.kindOhneZustimmung "NOR40154209" (linkV `erstrecktAufKind)
            (.blatt .nichtErstreckt) (.blatt .erstreckt) (.blatt .erstreckungOffen))
          (.blatt .nichtErstreckt)
          (.blatt .erstreckungOffen))
        (.blatt .erstreckungOffen))
      (.blatt .nichtErstreckt)
      (.blatt .erstreckungOffen))
    (.blatt .nichtEigener)
    (.blatt .erstreckungOffen)

def bild4 : Baum Lage Blatt :=
  .fragen3 "plan" "Braucht es für die andere\nStaatsangehörigkeit einen\nAntrag, eine Erklärung oder\nIhre Zustimmung?" Lage.antragGeplant "NOR40205578" (linkV `ohne_willenserklaerung_kein_verlust)
    (.fragen3 "hat" "Haben Sie schon den\nBescheid, der die\nBeibehaltung für diesen\nStaat bewilligt?" Lage.bewilligt "NOR40205579" (linkV `beibehaltung_schuetzt)
      (.blatt .bewilligt)
      (.fragen3 "ein" "Haben Sie beim anderen\nStaat schon etwas\neingereicht oder\nunterschrieben?" Lage.schonEingereicht "NOR40205579" (linkV `bewilligungWirkt)
        (.blatt .dringend)
        (.fragen3 "grund" "Trifft etwas zu:\nInteresse der Republik,\nKind (Kindeswohl), oder\ndurch Abstammung\nÖsterreicher mit\nwichtigem Grund im\nPrivat- und Familienleben?" Lage.grund "NOR40205579" (linkV `beibehaltungGrund)
          (.blatt .beantragen) (.blatt .keinGrund) (.blatt .vorherOffen))
        (.blatt .dringend))
      (.blatt .vorherOffen))
    (.blatt .ohneSchritt)
    (.blatt .vorherOffen)

def bild5 : Baum Lage Blatt :=
  .fragen3 "heer" "Sind Sie in den\nMilitärdienst eines\nanderen Staates\neingetreten?" Lage.militaer "NOR40128738" (linkV `entziehungMilitaerdienst)
    (.fragen3 "frei" "Freiwillig (nicht bloß,\nweil Sie dazu\nverpflichtet waren)?" Lage.freiwillig "NOR40128738" (linkV `entziehungMilitaerdienst)
      (.fragen3 "voll3" "Waren Sie dabei voll\nhandlungsfähig?" Lage.handlungsfaehig "NOR40128738" (linkV `entziehungMilitaerdienst)
        (.blatt .entzug) (.blatt .entzugOffen) (.blatt .entzugOffen))
      (.blatt .nichtFreiwillig)
      (.blatt .entzugOffen))
    (.fragen3 "will" "Wollen Sie freiwillig in\nden Militärdienst eines\nanderen Staates\neintreten?" Lage.willEintreten "NOR40128738" (linkV `entziehungMilitaerdienst)
      (.blatt .vorEintritt) (.blatt .militaerOffen) (.blatt .entzugOffen))
    (.blatt .entzugOffen)

/-! ## Kästen -/

private def k (id text nor url : String) : Kasten := { id, text, nor, url }

def Blatt.kasten : Blatt → Kasten
  | .weiter2 => k "w2" "Weiter mit Bild 2 (Verlust\nbei Minderjährigen)." "NOR40205578" (linkV `verliert)
  | .weiterPar => k "wpar" "Weiter mit Bild 3 (Vertreter)." "NOR40205578" (linkV `verliert)
  | .weiter3 => k "w3" "Ohne eigenen Schritt nicht nach\n§ 27. Prüfen Sie noch Bild 4\n(Verlust eines Elternteils). War\ndas vor Jahren: es zählt das\nRecht von damals." "NOR40205578" (linkV `ohne_willenserklaerung_kein_verlust)
  | .weiter4 => k "w4" "Weiter mit Bild 5 (vor dem\nErwerb)." "NOR40205578" (linkV `verliert)
  | .geschuetzt => k "geschuetzt" "Die Beibehaltung schützt Sie vor\ndem Verlust nach § 27." "NOR40205579" (linkV `beibehaltung_schuetzt)
  | .verloren => k "verloren" "Sie haben die Staatsbürgerschaft\nin der Regel schon verloren, am\nTag des Erwerbs. Eine Beibehaltung\ngibt es nicht nachträglich.\nNur ausnahmsweise steht EU-Recht\nentgegen: sofort beraten lassen." "NOR40205578" (linkV `antrag_ohne_beibehaltung_verlust)
  | .verlustOffen => k "vofen" "Offen: Rechnen Sie mit dem\nVerlust, bis geklärt ist,\nwas gilt. Fragen Sie sofort\ndie Behörde und eine\nRechtsberatung." "NOR40205578" (linkV `verliert)
  | .klaeren => k "klaeren" "Offen: Klären Sie, ob und wie\nSie die Staatsangehörigkeit\nbekommen haben. Fragen Sie die\nösterreichische Behörde, bevor\nSie davon ausgehen." "NOR40205578" (linkV `verliert)
  | .nichtEigener => k "neigen" "Durch den Elternteil nicht\nverloren. Ihr eigener Erwerb:\nBild 1. Militärdienst: Bild 6.\nWar das vor Jahren: es zählt das\nRecht von damals." "NOR40154209" (linkV `ohne_willenserklaerung_kein_verlust)
  | .kindNicht => k "knicht" "Durch Ihren eigenen Erwerb\n(§ 27) nicht verloren.\nPrüfen Sie noch Bild 4\n(Verlust eines Elternteils).\nWar das vor Jahren: es zählt\ndas Recht von damals." "NOR40205578" (linkV `kind_ab_14_braucht_eigene_zustimmung)
  | .kindVerloren => k "kverl" "In der Regel verloren.\nSofort beraten lassen. Für\ndamals nicht voll\nHandlungsfähige gibt es\neinen Weg zurück, mit\nFrist: siehe unter den\nBildern." "NOR40205578" (linkV `kind_unter_14_vertreter_genuegt)
  | .nichtErstreckt => k "nerstr" "Der Verlust des Elternteils hat\nsich nicht auf Sie erstreckt. Ihr\neigener Erwerb: Bild 1. War das\nvor Jahren: es zählt das Recht\nvon damals." "NOR40154209" (linkV `erstrecktAufKind)
  | .erstreckt => k "erstr" "Der Verlust hat sich auf Sie\nerstreckt. Sofort beraten lassen.\nEs gibt einen Weg zurück, mit\nFrist: siehe unter den Bildern." "NOR40154209" (linkV `erstrecktAufKind)
  | .erstreckungOffen => k "erstroffen" "Offen: Der Verlust kann sich auf\nSie erstreckt haben. Fragen Sie\ndie Behörde." "NOR40154209" (linkV `erstrecktAufKind)
  | .ohneSchritt => k "ohne" "Ohne Antrag, Erklärung\noder Zustimmung nicht\nnach § 27 verloren. Unter-\nschreiben Sie dafür nichts,\nbevor das geklärt ist.\nVerlust eines Elternteils:\nBild 4." "NOR40205578" (linkV `ohne_willenserklaerung_kein_verlust)
  | .bewilligt => k "bew" "Erst danach erwerben, und\nzwar binnen 2 Jahren ab\ndem Bescheid. Sonst wirkt\ner nicht." "NOR40205579" (linkV `bewilligungWirkt)
  | .dringend => k "dringend" "Offen und dringend: Kommt\nder Erwerb vor dem\nBescheid, ist die\nStaatsbürgerschaft weg.\nSofort zur Behörde;\nVerfahren beim anderen\nStaat möglichst anhalten." "NOR40205579" (linkV `beibehaltungGrund)
  | .beantragen => k "antrag" "Beibehaltung schriftlich\nbeantragen und den Bescheid\nabwarten, bevor Sie beim\nanderen Staat etwas tun.\nOb der Grund reicht, prüft\ndie Behörde. Bei Kindern\nunterschreibt der Vertreter,\nab 14 mit Zustimmung des\nKindes; ist es kein Eltern-\nteil, muss das Pflegschafts-\ngericht genehmigen." "NOR40205579" (linkV `beibehaltungGrund)
  | .keinGrund => k "kgrund" "Offen: Ohne Grund keine\nBeibehaltung. Lassen Sie\nsich beraten, bevor Sie\nerwerben; die Behörde\nprüft auch die Folgen\nnach EU-Recht." "NOR40205579" (linkV `beibehaltungGrund)
  | .vorherOffen => k "voroffen" "Offen: Unterschreiben Sie\nbeim anderen Staat nichts,\nbevor die Behörde geantwortet\nhat. Sie bestätigt auf Antrag\nauch, dass Sie bei einem\nErwerb ausscheiden (§ 30)." "NOR40205580" (linkV `beibehaltungGrund)
  | .entzug => k "entzug" "Die\nStaatsbürgerschaft\nist zu entziehen\n(durch Bescheid).\nSofort beraten\nlassen." "NOR40128738" (linkV `entziehungMilitaerdienst)
  | .entzugOffen => k "entzofen" "Offen: Lassen Sie das\nsofort prüfen, am\nbesten bevor Sie\neintreten." "NOR40128738" (linkV `entziehungMilitaerdienst)
  | .nichtFreiwillig => k "nfrei" "Offen: Ein\nPflichtdienst führt\nnicht zur Entziehung\nnach § 32. Ob Ihr\nDienst freiwillig\nist, prüft die\nBehörde." "NOR40128738" (linkV `entziehungMilitaerdienst)
  | .militaerOffen => k "milnein" "Dann greift § 32\nnicht." "NOR40128738" (linkV `entziehungMilitaerdienst)
  | .vorEintritt => k "voreintritt" "Nach dem freiwilligen\nEintritt wäre die\nStaatsbürgerschaft zu\nentziehen. Lassen Sie\nsich vorher beraten." "NOR40128738" (linkV `entziehungMilitaerdienst)

def diagramm1 : Diagramm := zeichnen "Bild 1: Schon erworben?" Blatt.kasten bild1
def diagramm2 : Diagramm := zeichnen "Bild 2: Damals noch nicht voll handlungsfähig" Blatt.kasten bild2
def diagramm3 : Diagramm := zeichnen "Bild 3: Wer war Ihr Vertreter?" Blatt.kasten bild2b
def diagramm4 : Diagramm := zeichnen "Bild 4: Ein Elternteil hat verloren" Blatt.kasten bild3
def diagramm5 : Diagramm := zeichnen "Bild 5: Noch nicht erworben" Blatt.kasten bild4
def diagramm6 : Diagramm := zeichnen "Bild 6: Militärdienst für einen anderen Staat" Blatt.kasten bild5

/-! ## Vergleich mit dem Modell -/

/-- Die Antworten auf die Bilder 1 bis 3 aus der Sachlage des Modells, für eine schon erworbene Staatsangehörigkeit. `inFrist`: binnen zwei Jahren ab der Bewilligung
    erworben. `minderjaehrig14` ist `e.minderjaehrigAb14`. -/
def lageEigen (e : Erwerb) (inFrist : Bool) : Lage :=
  { erworben := .ja, eigenerSchritt := .ofBool e.willenserklaerung, bewilligt := .ofBool e.beibehaltungBewilligt, inZweiJahren := .ofBool inFrist,
    handlungsfaehig := .ofBool e.vollHandlungsfaehig, vertreterSchritt := .ofBool e.vertreterWillenserklaerungVorErwerb,
    ab14 := .ofBool e.minderjaehrigAb14, selbstZugestimmt := .ofBool e.selbstZugestimmt, eltern := .ofBool e.vertreterSindEltern,
    gericht := .ofBool e.pflegschaftsgerichtGenehmigt }

/-- Bild 1, und bei nicht voll Handlungsfähigen danach die Bilder 2 und 3. -/
def eigen (l : Lage) : Blatt :=
  if auswerten l bild1 = .weiter2 then
    (if auswerten l bild2 = .weiterPar then auswerten l bild2b else auswerten l bild2)
  else auswerten l bild1

/-- **Satz (§§ 27, 28 Abs 3):** Die Bilder 1 bis 3 sagen genau dann ‚verloren‘, wenn das Modell den Verlust bejaht. Eine Bewilligung, deren Frist abgelaufen ist,
    zählt dabei nicht. -/
theorem eigener_erwerb_wie_modell (w b v vt se pg m s inFrist : Bool) :
    let e : Erwerb := ⟨w, b, v, vt, se, pg, m, s⟩
    (eigen (lageEigen e inFrist) = .verloren ∨ eigen (lageEigen e inFrist) = .kindVerloren) ↔
      verliert { e with beibehaltungBewilligt := b && inFrist } = true := by
  revert w b v vt se pg m s inFrist
  decide +kernel

/-- **Satz (§ 29):** Bild 4 sagt genau dann ‚erstreckt‘, wenn `erstrecktAufKind` wahr ist. -/
theorem erstreckung_wie_modell (mv ev ml bl folgt ab14 zu : Bool) :
    auswerten { elternteilVerlor := .ofBool (mv && ev), minderjaehrigLedig := .ofBool ml, andererBleibt := .ofBool bl, folgt := .ofBool folgt,
                kindOhneZustimmung := .ofBool (ab14 && !zu) } bild3 = .erstreckt ↔ erstrecktAufKind mv ev ml folgt bl ab14 zu = true := by
  revert mv ev ml bl folgt ab14 zu
  decide +kernel

/-- **Satz (§§ 27, 28):** Bild 5 führt genau dann zum Beantragen, wenn ein eigener Schritt nötig ist, noch kein Bescheid vorliegt, nichts eingereicht ist und ein
    Grund nach § 28 besteht. -/
theorem vorher_wie_modell (plan hat ein grund : Bool) :
    auswerten { antragGeplant := .ofBool plan, bewilligt := .ofBool hat, schonEingereicht := .ofBool ein, grund := .ofBool grund } bild4 = .beantragen ↔
      plan = true ∧ hat = false ∧ ein = false ∧ grund = true := by
  revert plan hat ein grund
  decide +kernel

/-- **Satz (§ 32):** Bild 6 sagt genau dann ‚zu entziehen‘, wenn man eingetreten ist und das Modell die Entziehung bejaht (bei voll Handlungsfähigen). -/
theorem militaer_wie_modell (m f v : Bool) :
    auswerten { militaer := .ofBool m, freiwillig := .ofBool f, handlungsfaehig := .ofBool v } bild5 = .entzug ↔
      m = true ∧ v = true ∧ entziehungMilitaerdienst f v false = true := by
  revert m f v
  decide +kernel

/-! ## Struktur -/

def alleBlaetter : List Blatt :=
  [.weiter2, .weiterPar, .weiter3, .weiter4, .geschuetzt, .verloren, .verlustOffen, .klaeren, .nichtEigener, .kindNicht, .kindVerloren, .nichtErstreckt, .erstreckt,
   .erstreckungOffen, .ohneSchritt, .bewilligt, .dringend, .beantragen, .keinGrund, .vorherOffen, .entzug, .entzugOffen, .nichtFreiwillig, .militaerOffen,
   .vorEintritt]

/-- **Satz:** Jedes Ergebnis steht in einem Bild. -/
theorem jedes_blatt : alleBlaetter.all (fun b => (bild1.blaetter ++ bild2.blaetter ++ bild2b.blaetter ++ bild3.blaetter ++ bild4.blaetter ++ bild5.blaetter).contains b) = true := by
  decide +kernel

theorem offene_sichtbar : offeneGezeichnet Blatt.kasten [bild1, bild2, bild2b, bild3, bild4, bild5] = true := by decide +kernel

/-- **Satz:** Die Bilder sind wohlgeformt und alle Kästen verlinkt. -/
theorem wohlgeformt : [diagramm1, diagramm2, diagramm3, diagramm4, diagramm5, diagramm6].all (fun d => decide d.Wohlgeformt && alleKnotenVerlinkt d) = true := by
  decide +kernel

theorem anfang : [diagramm1, diagramm2, diagramm3, diagramm4, diagramm5, diagramm6].all (fun d => (d.knoten.head?.map fun k => k.art == .anfang) == some true) = true := by
  decide +kernel

end AustrianLawLean.StbG.DiagrammVerlust
