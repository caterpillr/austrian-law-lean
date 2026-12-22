import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.GBG.Rechtfertigung

/-!
# Vormerkung (Pränotation) für Eigentum und Pfandrecht (§§ 438, 439, 453 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 438 (`NOR12018165`), § 439 (`NOR12018166`), § 453 (`NOR12018180`). Die Arten der Eintragung im Grundbuch (Einverleibung, Vormerkung, Anmerkung) und die Urkundenerfordernisse des Grundbuchsgesetzes stehen in `GBG.Eintragung`, der Rang in `GBG.Rangordnung`. Die Erfordernisse der Urkunde zur Einverleibung (§§ 432, 433) und die Hinterlegung (§§ 434, 435) stehen im Modul `EinverleibungUrkunde` desselben Pakets (nur im Text erwähnt, kein `import`); das Pfandrecht selbst in `ABGB.Pfandrecht`.

Zitate:
* **§ 438 ABGB:** „Wenn derjenige, welcher das Eigenthum einer unbeweglichen Sache anspricht, darüber zwar eine glaubwürdige, aber nicht mit allen in den §§ 434 und 435 zur Einverleibung vorgeschriebenen Erfordernissen versehene Urkunde besitzt; so kann er doch, damit ihm niemand ein Vorrecht abgewinne, die bedingte Eintragung in das öffentliche Buch bewirken, welche Vormerkung (Pränotation) genannt wird. Dadurch erhält er ein bedingtes Eigenthumsrecht, und er wird, sobald er zu Folge richterlichen Ausspruches die Vormerkung gerechtfertiget hat, von der Zeit des nach gesetzlicher Ordnung eingereichten Vormerkungsgesuches, für den wahren Eigenthümer gehalten.“
* **§ 439 ABGB:** „Die geschehene Vormerkung muß sowohl demjenigen, der sie bewirkt hat, als auch seinem Gegner durch Zustellung zu eigenen Handen bekannt gemacht werden. Der Vormerkungswerber muß binnen vierzehn Tagen, vom Tage der erhaltenen Zustellung, die ordentliche Klage zum Erweise des Eigenthumrechtes einreichen; widrigen Falls soll die bewirkte Vormerkung auf Ansuchen des Gegners gelöschet werden.“
* **§ 453 ABGB:** „Findet die Einverleibung einer Forderung in die öffentlichen Bücher wegen Mangels gesetzmäßiger Förmlichkeit in der Urkunde nicht Statt; so kann sich der Gläubiger vormerken (pränotiren) lassen. Durch diese Vormerkung erhält er ein bedingtes Pfandrecht, welches, wenn die Forderung auf die oben §§ 438 und 439 angeführte Art gerechtfertiget worden ist, von dem Zeitpuncte des nach gesetzlicher Ordnung eingereichten Vormerkungsgesuches in ein unbedingtes übergeht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 438 (5 Treffer), § 439 (0 Treffer), § 453 (5 Treffer), jeweils alle gelesen. Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* **§ 438, OGH RS0111341** (`ECLI:AT:OGH0002:1998:RS0111341`, 3 Ob 103/98p u. a.; zuletzt 19. 10. 2006): »Wird eine Zwangsversteigerung im Rang nach der Vormerkung des Eigentums gegen den bücherlichen Eigentümer bewilligt, kommt dem vorgemerkten Eigentümer im Exekutionsverfahren keine Parteistellung und Rekurslegitimation zu.« **RS0122018** (`ECLI:AT:OGH0002:2007:RS0122018`, 5 Ob 73/07g; 17. 4. 2007, zu § 29 GBG): »Der Erwerber hat bereits durch die Präsentation seines die Eintragung rechtfertigenden Gesuchs beim Buchgericht das Grundbuch für sich in Anspruch genommen, wobei die dabei zu setzende Plombe den Beginn des Eintragungsakts anzeigt.« (Das betrifft die Einverleibung des Eigentums; das Modell überträgt es nicht auf die Vormerkung.) **RS0005198** (`ECLI:AT:OGH0002:1955:RS0005198`, 2 Ob 544/55 u. a.; zuletzt 29. 1. 2019): Ein Veräußerungs- und Belastungsverbot als einstweilige Verfügung sei zulässig, wenn der Verkäufer sich weigert, den mündlich geschlossenen Kaufvertrag in Schriftform abzuschließen; die Genehmigung der Grundverkehrsbehörde sei kein Hindernis, »da vorher der Anspruch des Käufers auf Einverleibung ein bedingter ist«. Nicht modelliert: Anmerkung der Rangordnung der beabsichtigten Veräußerung bei Zwangsversteigerung (RS0125447) und die Hinterlegung nach dem UHG, die nach RS0011253 nur mit den Folgen einer unbedingten Rechtsänderung, nicht an Stelle von Vormerkungen zulässig ist.
* **§ 439:** keine Rechtssätze gefunden.
* **§ 453, OGH RS0015164** (`ECLI:AT:OGH0002:1934:RS0015164`, 1 Ob 195/34 u. a.; zuletzt 28. 4. 2015): »Eine Hypothekarforderung kann mit Wirksamkeit gegen Dritte nur durch bücherliche Übertragung abgetreten werden.« **RS0011409** (`ECLI:AT:OGH0002:1986:RS0011409`, 8 Ob 555/86; 28. 8. 1986): »Sind Forderungen in Urkunden verkörpert ( hier: Anleihe ), ist zur Begründung des Pfandrechtes daran die Übergabe der Papiere erforderlich.« **RS0005080** (`ECLI:AT:OGH0002:1932:RS0005080`, 4 Ob 617/31; 12. 1. 1932): »Die einstweilige Verfügung kann nicht dazu dienen, ein dingliches Recht zu begründen. Sie ist daher unzulässig zur Sicherung des Anspruches, die Vormerkung einer Kredithypothek in einem bestimmten Range zu gestatten.« Nicht modelliert: Rechtfertigung eines nach § 38 lit c GBG vorgemerkten Pfandrechts der öffentlichen Behörde (RS0050103) und Übergang des Pfandrechts bei der Amortisationshypothek (RS0011395).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 438 nennt als Maßstab die „in den §§ 434 und 435 zur Einverleibung vorgeschriebenen Erfordernisse“. Im geltenden Text stehen die Erfordernisse der Urkunde zur Einverleibung in § 433 (mit § 432); §§ 434 und 435 regeln die Hinterlegung für nicht eingetragene Liegenschaften und für Bauwerke auf fremdem Grund. Das Modell nimmt die Erfüllung der Erfordernisse als Tatsache (`alleErfordernisse`) und prüft sie nicht selbst (siehe `EinverleibungUrkunde`).
* § 438 verlangt eine „glaubwürdige“ Urkunde; das ist ein unbestimmter Rechtsbegriff und im Modell eine Wertung (`urkundeGlaubwuerdig`).
* § 438 sagt, der Werber erhalte „ein bedingtes Eigenthumsrecht“; die Wirkungen des bedingten Rechts im Einzelnen nennt der Wortlaut nicht. RS0111341 verneint für den vorgemerkten Eigentümer im Exekutionsverfahren nach der Vormerkung Parteistellung und Rekurslegitimation; das Modell führt nur den Zustand `bedingt` und nicht die Rechte darin.
* § 439 „binnen vierzehn Tagen, vom Tage der erhaltenen Zustellung“ sagt nicht ausdrücklich, ob der Tag der Zustellung mitzählt;
  das Modell rechnet die Frist wie GBG § 42 Abs 1 (`GBG.Rechtfertigung.fristWahrt`).
* § 439 sagt „seinem Gegner“ und nennt nicht, wer das ist; § 439 „soll … gelöschet werden“ gilt „auf Ansuchen des Gegners“. Ohne Ansuchen bleibt die Vormerkung eingetragen; das Modell nennt den Zustand `loeschbar` (löschbar, nicht gelöscht).
* § 439 sagt nichts über die Klage, die erst nach den vierzehn Tagen eingereicht wird. GBG § 45 Abs 3 behandelt die vor oder
  am Tag des Löschungsgesuches erhobene Klage als rechtzeitig; das Modell rechnet so (`GBG.Rechtfertigung.loeschungBewilligen`).
* § 453 verweist auf die Rechtfertigung „auf die oben §§ 438 und 439 angeführte Art“; das Modell wendet dieselbe Frist und dieselbe Rückwirkung auf das Pfandrecht an (`Vormerkungsrecht.pfandrecht`).

## Befunde

* **Wann Vormerkung möglich ist (`mit_allen_erfordernissen_keine_vormerkung`, `glaubwuerdigkeit_entscheidet`, `beispiel_vormerkung_moeglich`):** Die Vormerkung ist für die Urkunde gedacht, die glaubwürdig ist, aber nicht alle Erfordernisse der Einverleibung erfüllt; erfüllt sie alle, braucht es keine Vormerkung.
* **Frist (`klage_am_14_tag_rechtzeitig`, `verspaetete_klage_nach_dem_loeschungsgesuch`, `ohne_klage_nach_frist_loeschbar`,
  `freier_vierzehnter_tag_rueckt`):** Die Klage binnen vierzehn Tagen ab Zustellung hält die Vormerkung; die verspätete oder
  fehlende macht sie auf ein danach überreichtes Löschungsgesuch hin löschbar, eine vor dem Gesuch erhobene nicht
  (§ 45 Abs 3 GBG). Fällt der 14. Tag auf einen freien Tag, ist der nächste Werktag noch rechtzeitig (wie `GBG.Rechtfertigung.fristWahrt`, eine Folgerung aus
  RS0060996); beim Karfreitag offen.
* **Wirkung (`gerechtfertigt_wirkt_ab_gesuch`, `bedingt_bis_rechtfertigung`):** Mit der Rechtfertigung durch richterlichen Ausspruch gilt der Werber von der Zeit des Vormerkungsgesuches an als wahrer Eigentümer (bzw. das Pfandrecht als unbedingt); vorher ist sein Recht bedingt. Der Tag der Klage ändert den Rückwirkungszeitpunkt nicht.
* **Eigentum und Pfandrecht (`pfandrecht_wie_eigentum`):** § 453 behandelt das Pfandrecht wie § 438 das Eigentum.

**Annahmen:** Tatsachen (Erfüllung der Erfordernisse, Daten des Vormerkungsgesuches, der Zustellung, der Klage und des
Löschungsgesuches, richterlicher Ausspruch) sind Pflichtfelder ohne Voreinstellung. Die Glaubwürdigkeit der Urkunde ist eine
Wertung. Dass die Zustellung an beide Parteien erfolgt ist (§ 439 Satz 1), wird angenommen, weil erst sie die Frist in Lauf
setzt. Die Rechtfertigung geschieht durch Klage (§ 439), § 45 GBG gilt darum; eine Verlängerung der Frist (§ 43 GBG) ist
Eingabe.

## Mutationstest

Nach den Review-Befunden mit `tools/mutiere.py -j 1`, nur die geänderten Definitionen (`rechtslage`): 8 Mutanten, 6 gültig, alle getötet, 2 ungültig.

## Nicht modelliert

Das Grundbuchsverfahren der Vormerkung (§§ 35 ff GBG), die Rangwirkung im Einzelnen (`GBG.Rangordnung`), die Rechtfertigung durch Klage im Prozess, die einstweilige Verfügung als Sicherung (RS0005198, RS0005080), die Rechtsstellung des Vormerkungsberechtigten im Exekutionsverfahren (RS0111341), die Vormerkung der öffentlichen Behörde (RS0050103), die Übertragung der Hypothekarforderung (RS0015164) und die Verpfändung verkörperter Forderungen (RS0011409).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 438, 439, 453 ABGB, OGH RS0111341, RS0122018, RS0005198, RS0015164 | `klage_am_14_tag_rechtzeitig`, `verspaetete_klage_nach_dem_loeschungsgesuch`, `ohne_klage_nach_frist_loeschbar`, `bedingt_bis_rechtfertigung`

namespace AustrianLawLean.ABGB.Vormerkung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.GBG.Rechtfertigung (loeschungBewilligen)

/-- Das Recht, das vorgemerkt wird: Eigentum (§ 438) oder Pfandrecht (§ 453). -/
inductive Vormerkungsrecht where
  | eigentum
  | pfandrecht
  deriving DecidableEq, Repr

/-- § 438 Satz 1 (mit § 453): Kann sich der Werber vormerken lassen? Die Urkunde ist glaubwürdig (`urkundeGlaubwuerdig`, Wertung), erfüllt aber nicht alle zur Einverleibung vorgeschriebenen Erfordernisse (`alleErfordernisse` = sie erfüllt alle). -/
def vormerkungMoeglich (urkundeGlaubwuerdig : Wertung) (alleErfordernisse : Bool) : Wertung :=
  und urkundeGlaubwuerdig (ofBool !alleErfordernisse)

/-- **Befund (§ 438 „nicht mit allen … Erfordernissen versehene“):** Erfüllt die Urkunde alle Erfordernisse der Einverleibung, ist keine Vormerkung nötig (`nein`), wie glaubwürdig sie auch ist. -/
theorem mit_allen_erfordernissen_keine_vormerkung (g : Wertung) : vormerkungMoeglich g true = nein := by
  cases g <;> rfl

/-- **Befund (§ 438 „glaubwürdige“):** Fehlt ein Erfordernis, entscheidet allein die Glaubwürdigkeit. -/
theorem glaubwuerdigkeit_entscheidet (g : Wertung) : vormerkungMoeglich g false = g := by
  cases g <;> rfl

/-- Nicht-Leerheit: glaubwürdige Urkunde mit Mangel (ja), unglaubwürdige (nein), unentschiedene (offen), Urkunde ohne Mangel (nein). -/
theorem beispiel_vormerkung_moeglich :
    vormerkungMoeglich ja false = ja ∧ vormerkungMoeglich nein false = nein ∧
    vormerkungMoeglich offen false = offen ∧ vormerkungMoeglich ja true = nein := ⟨rfl, rfl, rfl, rfl⟩

/-- Die Rechtslage des Vormerkungswerbers. -/
inductive Rechtslage where
  /-- Das bedingte Recht (§ 438: „bedingtes Eigenthumsrecht“, § 453: „bedingtes Pfandrecht“): noch nicht gerechtfertigt und
      am Tag des Löschungsgesuches nicht löschbar. -/
  | bedingt (r : Vormerkungsrecht)
  /-- Das unbedingte Recht, von der Zeit des Vormerkungsgesuches an (§ 438, § 453). -/
  | unbedingtSeit (r : Vormerkungsrecht) (gesuch : Datum)
  /-- Die Frist ist ohne rechtzeitige Klage verstrichen: Die Vormerkung ist auf das Löschungsgesuch zu löschen (§ 439,
      GBG § 45). -/
  | loeschbar (r : Vormerkungsrecht)
  /-- Ob die Frist gewahrt ist, ist offen (Fristende am Karfreitag oder an einem freien Tag vor dem 28. April 1983). -/
  | offen (r : Vormerkungsrecht)
  deriving DecidableEq, Repr

/-- §§ 438, 439, 453 ABGB mit GBG § 42 Abs 1 und § 45: Die Rechtslage, wenn der Gegner an diesem Tag die Löschung ansucht.
    `vormerkungsGesuch`: Überreichung des Vormerkungsgesuches; `zustellung`: Zustellung der Vormerkung; `verlaengertBis`:
    Ende einer verlängerten Frist (§ 43 GBG); `klage`: Tag der Klage zum Erweis des Rechts; `gerechtfertigt`: durch
    richterlichen Ausspruch gerechtfertigt. Die Frist und die Klage nach ihr rechnet `GBG.Rechtfertigung.loeschungBewilligen`. -/
def rechtslage (r : Vormerkungsrecht) (vormerkungsGesuch zustellung : Datum) (verlaengertBis klage : Option Datum)
    (gerechtfertigt : Bool) (loeschungsGesuch : Datum) : Rechtslage :=
  match loeschungBewilligen true gerechtfertigt zustellung verlaengertBis klage loeschungsGesuch with
  | .ja => .loeschbar r
  | .offen => .offen r
  | .nein => if gerechtfertigt then .unbedingtSeit r vormerkungsGesuch else .bedingt r

/-- **Befund (§ 439, Grenze):** Zustellung am 1. 12. 2026. Die Klage am vierzehnten Tag (15. 12.) ist rechtzeitig. -/
theorem klage_am_14_tag_rechtzeitig (r : Vormerkungsrecht) :
    rechtslage r ⟨2026, 11, 1⟩ ⟨2026, 12, 1⟩ none (some ⟨2026, 12, 15⟩) false ⟨2027, 1, 11⟩ = .bedingt r := by
  cases r <;> decide

/-- **Befund (§ 45 Abs 3 GBG):** Die Klage am fünfzehnten Tag (16. 12.) hält die Vormerkung, wenn sie vor oder am Tag des
    Löschungsgesuches erhoben ist; kommt das Gesuch vorher, ist sie löschbar. -/
theorem verspaetete_klage_nach_dem_loeschungsgesuch (r : Vormerkungsrecht) :
    rechtslage r ⟨2026, 11, 1⟩ ⟨2026, 12, 1⟩ none (some ⟨2026, 12, 16⟩) false ⟨2026, 12, 16⟩ = .bedingt r ∧
      rechtslage r ⟨2026, 11, 1⟩ ⟨2026, 12, 1⟩ none (some ⟨2026, 12, 17⟩) false ⟨2026, 12, 16⟩ = .loeschbar r := by
  cases r <;> decide

/-- **Befund (§ 439 „widrigen Falls“):** Ohne Klage ist die Vormerkung am fünfzehnten Tag löschbar, am vierzehnten nicht. -/
theorem ohne_klage_nach_frist_loeschbar (r : Vormerkungsrecht) :
    rechtslage r ⟨2026, 11, 1⟩ ⟨2026, 12, 1⟩ none none false ⟨2026, 12, 16⟩ = .loeschbar r ∧
      rechtslage r ⟨2026, 11, 1⟩ ⟨2026, 12, 1⟩ none none false ⟨2026, 12, 15⟩ = .bedingt r := by
  cases r <;> decide

/-- **Befund:** Fällt der vierzehnte Tag auf den Sonntag (20. 12. 2026), ist die Frist am Montag noch offen (Löschung noch nicht möglich), am Dienstag nicht
    mehr. Fällt er auf den Karfreitag (3. 4. 2026), ist die Rechtslage am Dienstag nach Ostern offen. -/
theorem freier_vierzehnter_tag_rueckt (r : Vormerkungsrecht) :
    rechtslage r ⟨2026, 11, 1⟩ ⟨2026, 12, 6⟩ none none false ⟨2026, 12, 21⟩ = .bedingt r ∧
      rechtslage r ⟨2026, 11, 1⟩ ⟨2026, 12, 6⟩ none none false ⟨2026, 12, 22⟩ = .loeschbar r ∧
      rechtslage r ⟨2026, 3, 1⟩ ⟨2026, 3, 20⟩ none none false ⟨2026, 4, 7⟩ = .offen r := by
  cases r <;> decide

/-- **Befund (§ 438 Satz 2, § 453):** Mit der Rechtfertigung durch richterlichen Ausspruch gilt das Recht unbedingt, und zwar
    von der Zeit des Vormerkungsgesuches an. -/
theorem gerechtfertigt_wirkt_ab_gesuch (r : Vormerkungsrecht) (g z l : Datum) (v k : Option Datum) :
    rechtslage r g z v k true l = .unbedingtSeit r g := by
  simp [rechtslage, loeschungBewilligen]

/-- **Befund (§ 438 „bedingtes Eigenthumsrecht“):** Solange nicht gerechtfertigt ist und die Klage vor dem Löschungsgesuch
    kam, bleibt das Recht bedingt. -/
theorem bedingt_bis_rechtfertigung (r : Vormerkungsrecht) (g z l k : Datum) (v : Option Datum) (h : Datum.le k l = true) :
    rechtslage r g z v (some k) false l = .bedingt r := by
  simp [rechtslage, loeschungBewilligen, h]

/-- **Befund (§ 453):** Eigentum und Pfandrecht werden gleich behandelt: Die Rechtslage unterscheidet sich nur im
    vorgemerkten Recht. -/
theorem pfandrecht_wie_eigentum (g z l : Datum) (v k : Option Datum) (j : Bool) :
    (rechtslage .pfandrecht g z v k j l = .bedingt .pfandrecht ↔ rechtslage .eigentum g z v k j l = .bedingt .eigentum) ∧
    (rechtslage .pfandrecht g z v k j l = .loeschbar .pfandrecht ↔ rechtslage .eigentum g z v k j l = .loeschbar .eigentum) ∧
    (rechtslage .pfandrecht g z v k j l = .unbedingtSeit .pfandrecht g ↔
      rechtslage .eigentum g z v k j l = .unbedingtSeit .eigentum g) := by
  unfold rechtslage
  cases loeschungBewilligen true j z v k l <;> cases j <;> simp

/-- Nicht-Leerheit: Klage rechtzeitig mit Ausspruch: unbedingt seit dem Vormerkungsgesuch; ohne Ausspruch: bedingt; keine
    Klage: löschbar; für das Pfandrecht ebenso. -/
theorem beispiel_rechtslage :
    rechtslage .eigentum ⟨2026, 11, 1⟩ ⟨2026, 12, 1⟩ none (some ⟨2026, 12, 10⟩) true ⟨2027, 1, 11⟩
      = .unbedingtSeit .eigentum ⟨2026, 11, 1⟩ ∧
    rechtslage .eigentum ⟨2026, 11, 1⟩ ⟨2026, 12, 1⟩ none (some ⟨2026, 12, 10⟩) false ⟨2027, 1, 11⟩ = .bedingt .eigentum ∧
    rechtslage .pfandrecht ⟨2026, 11, 1⟩ ⟨2026, 12, 1⟩ none none false ⟨2027, 1, 11⟩ = .loeschbar .pfandrecht := by
  decide

end AustrianLawLean.ABGB.Vormerkung
