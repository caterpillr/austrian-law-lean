import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.IO.Abschoepfung
import AustrianLawLean.IO.Restschuldbefreiung
import AustrianLawLean.IO.Eroeffnungsantrag

/-!
# Entscheidungsbaum ‚Privatkonkurs: Welcher Weg führt zur Restschuldbefreiung?‘

Der Baum folgt §§ 63, 69, 156, 156a, 183, 184, 193, 194, 196, 199 bis 201, 214, 215 und 283 Abs 9 IO, Stand 29. Dezember 2026. Drei Bilder: welcher Weg, was tun wenn der Zahlungsplan scheitert, und welche Schulden bleiben.

Die Pläne und Laufzeiten rechnet `IO.Abschoepfung`, die Sperren und das Angebot `IO.Schuldenregulierung`, die Befreiung `IO.Restschuldbefreiung`; die Sätze hier vergleichen den Baum mit diesen Funktionen.

## Befunde

* **Tilgungsplan nur noch für Unternehmer:innen:** Wer seit dem 17. Juli 2026 als Verbraucher:in beantragt, hat nur den Abschöpfungsplan mit fünf Jahren (`plan_wie_modell`).
* **Der Antrag auf das Abschöpfungsverfahren hat eine Frist:** Er muss spätestens mit dem Zahlungsplan kommen (§ 199 Abs 1, `antrag_wie_modell`).

## Zweifel

* **Ohne pfändbares Einkommen:** Ob das Abschöpfungsverfahren ganz ohne Zahlungsplan eingeleitet werden kann, ist nach den Materialien offen. Der Baum rät, trotzdem einen Plan vorzulegen.
* **Ehemals Unternehmer:in:** Ob jemand, der kein Unternehmen mehr führt, noch den Tilgungsplan wählen kann, richtet sich danach, wer „Verbraucher“ ist (§ 283 Abs 9). Das ist nicht entschieden.
* **Zahlungsplan und Unterhalt:** Ob Unterhaltsrückstände erfasst sind, hängt am Einzelfall (§ 51 IO); der Baum fragt nicht danach.

## Nicht modelliert

* Ablauf der Tagsatzung, Kosten und Entlohnung, Vertretung, Obliegenheiten während der Abtretung (§§ 210, 211), Widerruf (§ 216), Sanierungsplan und Konkurs eines Unternehmens, das Wiederaufleben bei Verzug (§ 156a), die Nichtigkeit (§ 196 Abs 2) und die Kosten (§§ 183, 184).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Entscheidungsbaum Privatkonkurs nach §§ 183, 193 bis 201, 214, 215 IO: Weg, gescheiterter Zahlungsplan, Schulden, die bleiben | `weg_wie_modell`, `plan_wie_modell`, `antrag_wie_modell`, `rest_wie_modell`, `privat_jedes_blatt`, `privat_wohlgeformt`, `privat_anfang`, `privat_offene_gezeichnet`

namespace AustrianLawLean.IO.DiagrammPrivatkonkurs

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum

/-! ## Die Lagen -/

/-- Bild 1: welcher Weg. -/
structure LageWeg where
  /-- Alle Gläubiger stimmen einer Einigung ohne Gericht zu. -/
  einig : Wertung
  /-- Sie führen ein Unternehmen. -/
  unternehmen : Wertung
  /-- In den letzten zehn Jahren lief ein Abschöpfungsverfahren, das mit Befreiung oder Abbruch endete. -/
  frueher : Wertung
  /-- Sie verdienen deutlich mehr als das Existenzminimum. -/
  einkommen : Wertung

inductive BlattWeg where
  | aussergericht
  | unternehmen
  | unternehmenSperre
  | sperre
  | zahlungsplan
  | ohneEinkommen
  | nachfragen
  deriving DecidableEq, Repr

/-- Bild 2: Der Zahlungsplan ist nicht angenommen. -/
structure LagePlan where
  /-- Der Antrag auf das Abschöpfungsverfahren kam spätestens mit dem Zahlungsplan. -/
  beantragt : Wertung
  /-- In den letzten zwanzig Jahren lief schon ein Abschöpfungsverfahren, das mit Befreiung oder Abbruch endete. -/
  frueher : Wertung
  /-- Ein Gläubiger kann ein Hindernis nach § 201 glaubhaft machen. -/
  vorwurf : Wertung
  /-- Sie führen ein Unternehmen. -/
  unternehmer : Wertung

inductive BlattPlan where
  | zuSpaet
  | sperre
  | hindernis
  | tilgung
  | abschoepfung
  | nachfragen
  deriving DecidableEq, Repr

/-- Bild 3: eine einzelne Schuld. -/
structure LageRest where
  /-- Es ist eine Geldstrafe. -/
  strafe : Wertung
  /-- Sie stammt aus einer vorsätzlichen Schädigung. -/
  vorsatz : Wertung
  /-- Das Verfahren endet mit dem Abschöpfungsverfahren, nicht mit dem Zahlungsplan. -/
  abschoepfung : Wertung
  /-- Sie blieb nur durch Ihr Verschulden unberücksichtigt. -/
  verschwiegen : Wertung
  /-- Jemand bürgt oder haftet mit. -/
  buerge : Wertung

inductive BlattRest where
  | strafe
  | vorsatz
  | vergessen
  | buerge
  | erlassen
  | nachfragen
  deriving DecidableEq, Repr

def linkA (n : Lean.Name) : String := docs `AustrianLawLean.IO.Abschoepfung (`AustrianLawLean.IO.Abschoepfung ++ n)
def linkS (n : Lean.Name) : String := docs `AustrianLawLean.IO.Schuldenregulierung (`AustrianLawLean.IO.Schuldenregulierung ++ n)
def linkR (n : Lean.Name) : String := docs `AustrianLawLean.IO.Restschuldbefreiung (`AustrianLawLean.IO.Restschuldbefreiung ++ n)
def linkE (n : Lean.Name) : String := docs `AustrianLawLean.IO.Eroeffnungsantrag (`AustrianLawLean.IO.Eroeffnungsantrag ++ n)

/-! ## Bild 1: Welcher Weg? -/

def wegBaum : Baum LageWeg BlattWeg :=
  .fragen2 "einig" "Stimmen alle Gläubiger\neinem Nachlass oder\nRaten ohne Gericht zu?" LageWeg.einig "NOR40236931" (linkE `antragspflichtig) .nachfragen
    (.blatt .aussergericht)
    (.fragen2 "unternehmen" "Führen Sie beim Antrag\nein Unternehmen?" LageWeg.unternehmen "NOR40236984" (linkA `offenePlaene) .nachfragen
      (.fragen2 "frueherU" "Wurde vor weniger als 10\nJahren eine Abschöpfung\neingeleitet (dann Befreiung\noder Abbruch)?" LageWeg.frueher "NOR40236981" (linkS `inZehnJahren) .nachfragen
        (.blatt .unternehmenSperre)
        (.blatt .unternehmen))
      (.fragen2 "frueher" "Wurde vor weniger als 10\nJahren eine Abschöpfung\neingeleitet (dann Befreiung\noder Abbruch)?" LageWeg.frueher "NOR40236981" (linkS `inZehnJahren) .nachfragen
        (.blatt .sperre)
        (.fragen2 "einkommen" "Verdienen Sie in den\nnächsten 3 Jahren deutlich\nüber dem Existenzminimum?" LageWeg.einkommen "NOR40236981" (linkS `Angebot.genuegt) .nachfragen
          (.blatt .zahlungsplan) (.blatt .ohneEinkommen))))

def BlattWeg.kasten : BlattWeg → Kasten
  | .aussergericht => ⟨"aussergericht", "Einigung am besten\nschriftlich festhalten. Sie\nbindet nur, wer zustimmt.\nSchuldenberatung hilft.", .ende, "NOR40236931", linkE `antragspflichtig⟩
  | .unternehmen => ⟨"unternehmen-b", "Offen: Das Landesgericht\nist zuständig.\nZahlungsplan, Abschöpfung\n(nicht nach unter 20\nJahren) oder\nSanierungsplan. Antrag ohne\nZögern, spätestens nach 60\nTagen.", .ende, "NOR40236931", linkE `antragspflichtig⟩
  | .unternehmenSperre => ⟨"uSperre", "Offen: Zahlungsplan\nunzulässig, Abschöpfung\nkann ein Gläubiger\nverhindern; Sanierungsplan\nprüfen. Landesgericht.\nAntrag ohne Zögern,\nspätestens nach 60 Tagen.", .ende, "NOR40236981", linkS `inZehnJahren⟩
  | .sperre => ⟨"sperre", "Offen: Ein neuer\nZahlungsplan ist wohl\nunzulässig. Andere Wege mit\nSchuldenberatung prüfen.\nAntrag trotzdem nicht\naufschieben (60 Tage).", .ende, "NOR40236981", linkS `inZehnJahren⟩
  | .zahlungsplan => ⟨"zahlungsplan", "Antrag beim Bezirksgericht\nmit Zahlungsplan: Quote\nnach drei Jahren Einkommen,\nbis sieben Jahre Zeit.\nZugleich die Abschöpfung\nbeantragen. Belege mit der\nBeratung.", .ende, "NOR40236981", linkS `Angebot.genuegt⟩
  | .ohneEinkommen => ⟨"ohneEinkommen", "Zahlungsplan auch ohne\nZahlungen möglich. Zugleich\ndie Abschöpfung beantragen.\nKosten und Belege mit der\nBeratung vorbereiten.", .ende, "NOR40236981", linkS `Angebot.genuegt⟩
  | .nachfragen => ⟨"nachfragen", "Unklar: Zur Schulden-\nberatung. Den Antrag beim\nGericht nicht aufschieben.", .ende, "NOR40236931", linkE `antragspflichtig⟩

/-! ## Bild 2: Der Zahlungsplan scheitert -/

def planBaum : Baum LagePlan BlattPlan :=
  .fragen2 "beantragt" "Haben Sie das Abschöpfungs-\nverfahren spätestens mit dem\nZahlungsplan beantragt?" LagePlan.beantragt "NOR40236984" (linkA `rechtzeitig) .nachfragen
    (.fragen2 "frueher20" "Wurde vor weniger als 20\nJahren eine Abschöpfung\neingeleitet (dann Befreiung\noder Abbruch)?" LagePlan.frueher "NOR40236985" (linkA `verbraucher_heute_fuenf_jahre) .nachfragen
      (.blatt .sperre)
      (.fragen2 "vorwurf" "Kann ein Gläubiger etwas\nvorwerfen (falsche Angaben,\nVerschleudern, Arbeit\nabgelehnt, Verurteilung)?" LagePlan.vorwurf "NOR40236985" (linkA `Hindernis.liegtVor) .nachfragen
        (.blatt .hindernis)
        (.fragen2 "unternehmer" "Führen Sie beim Antrag auf\nAbschöpfung ein Unternehmen?" LagePlan.unternehmer "NOR40236984" (linkA `offenePlaene) .nachfragen
          (.blatt .tilgung) (.blatt .abschoepfung))))
    (.blatt .zuSpaet)

def BlattPlan.kasten : BlattPlan → Kasten
  | .zuSpaet => ⟨"zuSpaet", "Offen: Der Antrag muss\nspätestens mit dem Plan\nkommen. Ob ein neuer Plan\ndas heilt, ist unklar.\nSofort zur Beratung, vor\nVerfahrensende.", .ende, "NOR40236984", linkA `rechtzeitig⟩
  | .sperre => ⟨"sperre", "Offen: Ein Gläubiger kann\ndie Abweisung verlangen.\nMit der Schuldenberatung\nprüfen.", .ende, "NOR40236985", linkA `Hindernis.liegtVor⟩
  | .hindernis => ⟨"hindernis", "Offen: Abgewiesen wird nur,\nwenn ein Gläubiger das\nbeantragt und glaubhaft\nmacht. Nehmen Sie Stellung.", .ende, "NOR40236985", linkA `Hindernis.liegtVor⟩
  | .tilgung => ⟨"tilgung", "Tilgungsplan (drei Jahre) oder\nAbschöpfungsplan (fünf). Beim\nTilgungsplan kann ein Gläubiger\ndie Abweisung verlangen (etwa\nAntrag über 30 Tage nach be-\nkannter Zahlungsunfähigkeit).\nVorher beraten.", .ende, "NOR40236984", linkA `offenePlaene⟩
  | .abschoepfung => ⟨"abschoepfung", "Abschöpfungsplan: fünf Jahre\npfändbaren Teil an einen Treu-\nhänder, Pflichten erfüllen.\nDann Restschuldbefreiung.\nFrüher selbständig? Tilgungs-\nplan noch möglich? Offen.", .ende, "NOR40236984", linkA `offenePlaene⟩
  | .nachfragen => ⟨"nachfragen", "Unklar: Sofort Beschluss und\nAkt ansehen, Schuldenberatung\nfragen, vor Verfahrensende.", .ende, "NOR40236984", linkA `rechtzeitig⟩

/-! ## Bild 3: Was bleibt trotz Befreiung? -/

def restEnde : Baum LageRest BlattRest :=
  .fragen2 "verschwiegen" "Haben Sie diesen Gläubiger\nnicht angegeben, und wusste\ner vom Verfahren nichts?" LageRest.verschwiegen "NOR12037296" (linkR `befreit) .nachfragen
    (.blatt .vergessen)
    (.fragen2 "buerge" "Bürgt jemand oder haftet\njemand mit?" LageRest.buerge "NOR40118534" (linkR `Verlangen.moeglich) .nachfragen
      (.blatt .buerge) (.blatt .erlassen))

def restBaum : Baum LageRest BlattRest :=
  .fragen2 "strafe" "Ist die Schuld eine\nGeldstrafe?" LageRest.strafe "NOR40118534" (linkR `befreit) .nachfragen
    (.blatt .strafe)
    (.fragen2 "vorsatz" "Schuld aus vorsätzlicher Tat\n(z. B. Betrug) oder daraus, dass\nSie strafbar nichts getan haben\n(z. B. Unterhalt nicht gezahlt)?" LageRest.vorsatz "NOR12037296" (linkR `befreit) .nachfragen
      (.fragen2 "abschoepfung" "Endet es mit dem\nAbschöpfungsverfahren?" LageRest.abschoepfung "NOR12037296" (linkR `befreit) .nachfragen
        (.blatt .vorsatz) restEnde)
      restEnde)

def BlattRest.kasten : BlattRest → Kasten
  | .strafe => ⟨"strafe-b", "Sie bleibt. Geldstrafen\nfallen nicht weg.\nÜber Raten mit der\nBehörde sprechen.", .ende, "NOR40118534", linkR `befreit⟩
  | .vorsatz => ⟨"vorsatz-b", "Offen: Nach dem\nAbschöpfungsverfahren\nbleibt sie. Mit der\nSchuldenberatung prüfen.", .ende, "NOR12037296", linkR `befreit⟩
  | .vergessen => ⟨"vergessen", "Sie bleibt wahrscheinlich.\nLäuft das Verfahren noch:\nden Gläubiger sofort\nangeben.", .ende, "NOR12037296", linkR `befreit⟩
  | .buerge => ⟨"buerge-b", "Die Befreiung gilt für Sie,\nnicht für Bürgen und Mit-\nschuldner. Die bekommen von\nIhnen höchstens so viel wie\nandere Gläubiger.", .ende, "NOR40118534", linkR `Verlangen.moeglich⟩
  | .erlassen => ⟨"erlassen", "Der Rest fällt erst weg mit\nerfülltem Zahlungsplan oder\nRestschuldbefreiung. Mahnung\nim Plan: sofort handeln, sonst\nlebt die Schuld teils auf.\nPfandrechte, neue Schulden\nbleiben.", .ende, "NOR40118534", linkR `befreit⟩
  | .nachfragen => ⟨"nachfragen", "Unklar: Schuldenberatung\nfragen. Mahnungen sofort\nbeantworten.", .ende, "NOR40118534", linkR `befreit⟩

/-! ## Der Vergleich mit dem Modell -/

/-- Der erste Weg: Ohne Einigung und ohne Unternehmen zählt die Sperre nach zehn Jahren, sonst das Einkommen. -/
theorem weg_wie_modell :
    auswerten ⟨.nein, .nein, .ja, .nein⟩ wegBaum = .sperre ∧ (Schuldenregulierung.inZehnJahren (some (⟨2020, 3, 1⟩, .restschuldbefreiung)) ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩) = .ja ∧
    auswerten ⟨.nein, .nein, .nein, .nein⟩ wegBaum = .ohneEinkommen ∧ (⟨0, 36000, .ja⟩ : Schuldenregulierung.Angebot).genuegt = .ja ∧
    auswerten ⟨.nein, .nein, .nein, .ja⟩ wegBaum = .zahlungsplan ∧ auswerten ⟨.nein, .ja, .nein, .ja⟩ wegBaum = .unternehmen ∧ auswerten ⟨.nein, .ja, .ja, .ja⟩ wegBaum = .unternehmenSperre ∧ auswerten ⟨.ja, .nein, .nein, .ja⟩ wegBaum = .aussergericht := by
  decide +kernel

/-- Verbraucher:innen haben am 29. Dezember 2026 nur den Abschöpfungsplan, Unternehmer:innen auch den Tilgungsplan. -/
theorem plan_wie_modell :
    Abschoepfung.offenePlaene true ⟨2026, 12, 29⟩ = [.abschoepfungsplan] ∧ Abschoepfung.offenePlaene false ⟨2026, 12, 29⟩ = [.tilgungsplan, .abschoepfungsplan] ∧
    auswerten ⟨.ja, .nein, .nein, .nein⟩ planBaum = .abschoepfung ∧ auswerten ⟨.ja, .nein, .nein, .ja⟩ planBaum = .tilgung ∧
    auswerten ⟨.ja, .ja, .nein, .nein⟩ planBaum = .sperre ∧ auswerten ⟨.ja, .nein, .ja, .nein⟩ planBaum = .hindernis ∧
    Abschoepfung.Plan.laufzeitJahre .abschoepfungsplan = 5 ∧ Abschoepfung.Plan.laufzeitJahre .tilgungsplan = 3 := by
  decide +kernel

/-- Wer den Antrag erst nach dem Zahlungsplan stellt, ist ausgeschlossen; gezeichnet ist das als offen. -/
theorem antrag_wie_modell :
    Abschoepfung.rechtzeitig [⟨2027, 3, 1⟩] none ⟨2027, 3, 1⟩ = .besteht ∧ Abschoepfung.rechtzeitig [⟨2027, 3, 1⟩] none ⟨2027, 3, 2⟩ = .ausgeschlossen ∧
    auswerten ⟨.nein, .nein, .nein, .nein⟩ planBaum = .zuSpaet := by
  decide +kernel

/-- Was bleibt: wie in `Restschuldbefreiung.befreit`. -/
theorem rest_wie_modell :
    auswerten ⟨.ja, .nein, .ja, .nein, .nein⟩ restBaum = .strafe ∧ Restschuldbefreiung.befreit true .strafeOderSchenkung ⟨.nein, .nein, .nein⟩ = .ausgeschlossen ∧
    auswerten ⟨.nein, .ja, .ja, .nein, .nein⟩ restBaum = .vorsatz ∧ Restschuldbefreiung.befreit true .insolvenzforderung ⟨.ja, .nein, .nein⟩ = .ausgeschlossen ∧
    auswerten ⟨.nein, .ja, .nein, .nein, .nein⟩ restBaum = .erlassen ∧ Restschuldbefreiung.befreit false .insolvenzforderung ⟨.ja, .nein, .nein⟩ = .besteht ∧
    auswerten ⟨.nein, .nein, .ja, .ja, .nein⟩ restBaum = .vergessen ∧ Restschuldbefreiung.befreit true .insolvenzforderung ⟨.nein, .ja, .nein⟩ = .ausgeschlossen ∧
    auswerten ⟨.nein, .nein, .ja, .nein, .ja⟩ restBaum = .buerge ∧ Restschuldbefreiung.Verlangen.moeglich .bankVonBuergin = true ∧ Restschuldbefreiung.Verlangen.moeglich .buerginVonSchuldner = false := by
  decide +kernel

theorem privat_jedes_blatt :
    [(⟨.ja, .nein, .nein, .ja⟩ : LageWeg), ⟨.nein, .ja, .nein, .ja⟩, ⟨.nein, .ja, .ja, .ja⟩, ⟨.nein, .nein, .ja, .ja⟩, ⟨.nein, .nein, .nein, .ja⟩, ⟨.nein, .nein, .nein, .nein⟩, ⟨.offen, .nein, .nein, .nein⟩].map (auswerten · wegBaum) =
      [.aussergericht, .unternehmen, .unternehmenSperre, .sperre, .zahlungsplan, .ohneEinkommen, .nachfragen] ∧
    [(⟨.nein, .nein, .nein, .nein⟩ : LagePlan), ⟨.ja, .ja, .nein, .nein⟩, ⟨.ja, .nein, .ja, .nein⟩, ⟨.ja, .nein, .nein, .ja⟩, ⟨.ja, .nein, .nein, .nein⟩, ⟨.offen, .nein, .nein, .nein⟩].map (auswerten · planBaum) =
      [.zuSpaet, .sperre, .hindernis, .tilgung, .abschoepfung, .nachfragen] ∧
    [(⟨.ja, .nein, .nein, .nein, .nein⟩ : LageRest), ⟨.nein, .ja, .ja, .nein, .nein⟩, ⟨.nein, .nein, .nein, .ja, .nein⟩, ⟨.nein, .nein, .nein, .nein, .ja⟩, ⟨.nein, .nein, .nein, .nein, .nein⟩, ⟨.offen, .nein, .nein, .nein, .nein⟩].map (auswerten · restBaum) =
      [.strafe, .vorsatz, .vergessen, .buerge, .erlassen, .nachfragen] := by
  decide +kernel

/-! ## Die Zeichnungen -/

def wegDiagramm : Diagramm :=
  zeichnen "Schulden: welcher Weg?\nKostenlos beraten: Schuldenberatung." BlattWeg.kasten wegBaum

def planDiagramm : Diagramm :=
  zeichnen "Der Zahlungsplan wird abgelehnt\nDann entscheidet das Gericht über die Abschöpfung." BlattPlan.kasten planBaum

def restDiagramm : Diagramm :=
  zeichnen "Was bleibt trotz Restschuldbefreiung?\nFür jede Schuld einzeln prüfen." BlattRest.kasten restBaum

theorem privat_wohlgeformt :
    wegDiagramm.Wohlgeformt ∧ planDiagramm.Wohlgeformt ∧ restDiagramm.Wohlgeformt ∧
    alleKnotenVerlinkt wegDiagramm = true ∧ alleKnotenVerlinkt planDiagramm = true ∧ alleKnotenVerlinkt restDiagramm = true := by
  decide +kernel

theorem privat_anfang :
    (wegDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["einig"] ∧
    (planDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["beantragt"] ∧
    (restDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["strafe"] := by
  decide +kernel

theorem privat_offene_gezeichnet :
    offeneGezeichnet BlattWeg.kasten [wegBaum] = true ∧ offeneGezeichnet BlattPlan.kasten [planBaum] = true ∧ offeneGezeichnet BlattRest.kasten [restBaum] = true := by
  decide +kernel

end AustrianLawLean.IO.DiagrammPrivatkonkurs
