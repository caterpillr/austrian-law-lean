import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.KSchG.Verzug

/-!
# Entscheidungsbaum ‚Die Lieferung kommt nicht oder ist am Weg kaputt‘

Zwei Bilder: (1) wann man beim Verbrauchervertrag zurücktreten kann (§§ 7a, 7c, 7d KSchG, `NOR40162142`, `NOR40237231`, `NOR40237232`);
(2) wer das Risiko beim Versand trägt (§ 7b KSchG, `NOR40162143`). Stand 29. Dezember 2026. Der allgemeine Verzug nach § 918 ABGB (etwa zwischen Privaten) bleibt bei den ‚Abläufen‘.
Die Weichen kommen aus `KSchG.Verzug`; die Vergleichssätze stehen unten.

## Befunde

* **Befund:** Für jede Lage des § 7c sagt das Bild ‚zurücktreten‘ nur, wenn `KSchG.Verzug.kannZuruecktreten` in der gewählten Lesart ja sagt (`lieferung_ruecktritt_wie_modell`).
* **Befund:** Hat man selbst einen Beförderer beauftragt und wurde nichts vorgeschlagen, ist das Risiko offen, weil die beiden Lesarten des § 7b auseinandergehen (`lieferung_gefahr_wie_modell`).

## Zweifel

* Ob die gesetzte Nachfrist angemessen war, beurteilt im Ernstfall das Gericht; das Bild fragt nach ‚angemessen‘ und sagt bei Zweifel ‚offen‘.
* Ob man bei Verweigerung schon vor Fälligkeit zurücktreten kann, sagt der Text nicht eindeutig (`LesartVerweigerung`): vor Fälligkeit endet das Bild mit ‚offen‘.

## Nicht modelliert

* Teillieferungen (§ 918 Abs 2 ABGB), Schadenersatz wegen Verspätung, Verträge zwischen Unternehmern (§ 377 UGB) und zwischen Privaten, die Ansprüche gegen den Beförderer.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7a bis 7d KSchG als Entscheidungsbaum | `lieferung_ruecktritt_wie_modell`, `lieferung_digital_wie_modell`, `lieferung_gefahr_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.KSchG.DiagrammLieferung

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open Verzug

/-! ## Erstes Bild: Die Leistung kommt nicht -/

structure Lage where
  verbraucher : Wertung
  digital : Wertung
  schonDa : Wertung
  verweigert : Wertung
  /-- Ist die Lieferzeit vorbei (fällig und nicht geliefert)? -/
  faellig : Wertung
  fix : Wertung
  /-- Angemessene Nachfrist gesetzt und ohne Leistung abgelaufen? `offen`: Frist war vielleicht zu kurz. -/
  nachfrist : Wertung
  /-- Digital: zur Bereitstellung aufgefordert, und nichts kam unverzüglich (oder binnen ausdrücklich vereinbarter Frist)? -/
  aufgefordert : Wertung

inductive Blatt where
  | anderes
  | schonDa
  | ruecktritt
  | nichtFaellig
  | verweigertOffen
  | nachfristSetzen
  | nachfristOffen
  | digitalRuecktritt
  | digitalAuffordern
  | nachfragen
  deriving DecidableEq, Repr

def link (n : Lean.Name) : String := docs `AustrianLawLean.KSchG.Verzug (`AustrianLawLean.KSchG.Verzug ++ n)

def warten : Baum Lage Blatt :=
  .fragen2 "weg" "Hat der Händler gesagt oder ist klar,\ndass er nicht liefern wird?" Lage.verweigert "NOR40237231" (link `sofortigerRuecktritt) .nachfragen
    (.fragen2 "wf" "Ist die Lieferzeit schon vorbei?" Lage.faellig "NOR40237231" (link `kannZuruecktreten) .nachfragen
      (.blatt .ruecktritt) (.blatt .verweigertOffen))
    (.fragen2 "faellig" "Ist die Lieferzeit vorbei? (Verein-\nbarter Tag; Ware ohne Termin:\nspätestens 30 Tage nach Vertrag.)" Lage.faellig "NOR40162142" (link `rechtzeitig) .nachfragen
      (.fragen2 "fix" "War der Termin für Sie wichtig und\nvereinbart oder klar erkennbar\n(etwa Hochzeit, Fest, Reisetag)?" Lage.fix "NOR40237231" (link `Verzugslage.fixgeschaeft) .nachfragen
        (.blatt .ruecktritt)
        (.fragen3 "nach" "Haben Sie eine angemessene Nachfrist\ngesetzt, und ist sie ohne Lieferung\nabgelaufen? (Unklar: Frist zu kurz?)" Lage.nachfrist "NOR40237231" (link `ruecktrittNachNachfrist)
          (.blatt .ruecktritt) (.blatt .nachfristSetzen) (.blatt .nachfristOffen)))
      (.blatt .nichtFaellig))

def baum : Baum Lage Blatt :=
  .fragen3 "vb" "Haben Sie als Privatperson bei\neinem Unternehmen bestellt?" Lage.verbraucher "NOR40237231" (link `kannZuruecktreten)
    (.fragen2 "da" "Haben Sie die Ware oder Leistung\nschon bekommen?" Lage.schonDa "NOR40237231" (link `kannZuruecktreten) .nachfragen
      (.blatt .schonDa)
      (.fragen2 "dig" "Ist es ein Download, Stream\noder eine App?" Lage.digital "NOR40237232" (link `digitalKannZuruecktreten) .nachfragen
        (.fragen2 "dauf" "Haben Sie aufgefordert, sie bereit-\nzustellen, und kam trotzdem nichts?" Lage.aufgefordert "NOR40237232" (link `digitalKannZuruecktreten) .nachfragen
          (.blatt .digitalRuecktritt) (.blatt .digitalAuffordern))
        warten))
    (.blatt .anderes)
    (.blatt .nachfragen)

def Blatt.kasten : Blatt → Kasten
  | .anderes => ⟨"anderes", "Offen: Zwischen Privaten und\nUnternehmen gelten andere Regeln.\nSiehe „Abläufe“ (Nachfrist und\nRücktritt).", .ende, "NOR40237231", link `kannZuruecktreten⟩
  | .schonDa => ⟨"schon-da", "Die Lieferung ist da. Ist sie kaputt,\nsehen Sie die Seite zur mangelhaften\nWare oder das zweite Bild (Transport).", .ende, "NOR40237231", link `kannZuruecktreten⟩
  | .ruecktritt => ⟨"ruecktritt", "Ja, Sie können zurücktreten.\nErklären Sie das schriftlich.\nBezahltes Geld muss sofort zurück.", .ende, "NOR40237231", link `kannZuruecktreten⟩
  | .nichtFaellig => ⟨"nicht-faellig", "Noch nicht. Warten Sie bis zum\nTermin. Danach Nachfrist setzen.", .ende, "NOR40162142", link `rechtzeitig⟩
  | .verweigertOffen => ⟨"verw-offen", "Offen: Vor dem Liefertermin ist es\numstritten. Schreiben Sie, dass Sie\nbei Ausbleiben zurücktreten.", .ende, "NOR40237231", link `sofortigerRuecktritt⟩
  | .nachfristSetzen => ⟨"nachfrist", "Setzen Sie eine angemessene Nachfrist\nmit Datum, schriftlich. Sagen Sie,\ndass Sie sonst zurücktreten.", .ende, "NOR40237231", link `ruecktrittNachNachfrist⟩
  | .nachfristOffen => ⟨"nachfrist-offen", "Offen: Setzen Sie vorsorglich eine\nlängere Nachfrist mit Datum und\nfragen Sie bei großem Betrag eine\nBeratung.", .ende, "NOR40237231", link `ruecktrittNachNachfrist⟩
  | .digitalRuecktritt => ⟨"dig-ruecktritt", "Ja, Sie können zurücktreten.\nSchreiben Sie das dem Anbieter und\nverlangen Sie Ihr Geld zurück.", .ende, "NOR40237232", link `digitalKannZuruecktreten⟩
  | .digitalAuffordern => ⟨"dig-auffordern", "Fordern Sie schriftlich die\nBereitstellung. Kommt sie nicht\nsofort, können Sie zurücktreten.", .ende, "NOR40237232", link `digitalKannZuruecktreten⟩
  | .nachfragen => ⟨"nachfragen", "Offen: Setzen Sie schriftlich eine\nNachfrist mit Datum und heben Sie\nden Nachweis auf.", .ende, "NOR40237231", link `kannZuruecktreten⟩

/-! ## Zweites Bild: Unterwegs beschädigt oder verloren -/

/-- Wer hat den Beförderer beauftragt? -/
inductive Beforderung where
  | haendler
  | selbstAusVorschlag
  | selbstTrotzVorschlag
  | selbstOhneVorschlag
  | unklar
  deriving DecidableEq, Repr

structure LageG where
  verbraucher : Wertung
  auftrag : Beforderung
  /-- Ist die Ware bei Ihnen oder einer von Ihnen benannten Person angekommen (nicht: Nachbar ohne Auftrag)? -/
  angekommen : Wertung

inductive BlattG where
  | anderes
  | haendler
  | sie
  | haendlerNochNicht
  | streit
  | nachfragen
  deriving DecidableEq, Repr

def linkGefahr : String := link `gefahrenuebergang

def nachAuftrag : Baum LageG BlattG :=
  .frage { id := "wer", text := "Wer hat den Paketdienst oder\ndie Spedition beauftragt?", zahl := 5
           antwort := fun i => if i = 0 then "der\nHändler" else if i = 1 then "ich, aus\nseinen Vor-\nschlägen" else if i = 2 then "ich, ohne\nseine Vor-\nschläge" else if i = 3 then "ich, er bot\nkeine an" else "weiß\nnicht"
           wert := fun l => match l.auftrag with | .haendler => 0 | .selbstAusVorschlag => 1 | .selbstTrotzVorschlag => 2 | .selbstOhneVorschlag => 3 | .unklar => 4
           nor := "NOR40162143", url := linkGefahr } fun i =>
    match i with
    | ⟨0, _⟩ => .fragen2 "an1" "Kam die Ware bei Ihnen oder bei\neiner von Ihnen benannten Person an?" LageG.angekommen "NOR40162143" linkGefahr .nachfragen
        (.blatt .haendler) (.blatt .haendlerNochNicht)
    | ⟨1, _⟩ => .fragen2 "an2" "Kam die Ware bei Ihnen oder bei\neiner von Ihnen benannten Person an?" LageG.angekommen "NOR40162143" linkGefahr .nachfragen
        (.blatt .haendler) (.blatt .haendlerNochNicht)
    | ⟨2, _⟩ => .blatt .sie
    | ⟨3, _⟩ => .blatt .streit
    | ⟨_, _⟩ => .blatt .nachfragen

def gefahrBaum : Baum LageG BlattG :=
  .fragen2 "vb" "Haben Sie als Privatperson bei\neinem Unternehmen bestellt, und\nwurde die Ware verschickt?" LageG.verbraucher "NOR40162143" linkGefahr .nachfragen
    nachAuftrag (.blatt .anderes)

def BlattG.kasten : BlattG → Kasten
  | .anderes => ⟨"g-anderes", "Offen: Das Bild gilt nicht. Fragen\nSie den Verkäufer und eine Beratung.", .ende, "NOR40162143", linkGefahr⟩
  | .haendler => ⟨"g-haendler", "War der Schaden schon beim\nAnkommen da, trägt ihn der Händler.\nSofort melden und Fotos machen.", .ende, "NOR40162143", linkGefahr⟩
  | .haendlerNochNicht => ⟨"g-unterwegs", "Der Händler trägt das Risiko. Fordern\nSie Lieferung oder Ersatz, sonst\nNachfrist und Rücktritt (erstes Bild).", .ende, "NOR40162143", linkGefahr⟩
  | .sie => ⟨"g-sie", "Sie tragen das Risiko ab Übergabe an\nden Beförderer. Melden Sie den\nSchaden sofort beim Beförderer.", .ende, "NOR40162143", linkGefahr⟩
  | .streit => ⟨"g-streit", "Offen: Der Gesetzestext ist hier\nunklar. Melden Sie den Schaden sofort\nbeim Händler und beim Beförderer.", .ende, "NOR40162143", linkGefahr⟩
  | .nachfragen => ⟨"g-nachfragen", "Offen: Fotografieren Sie alles,\nmelden Sie den Schaden sofort beim\nHändler und beim Beförderer.", .ende, "NOR40162143", linkGefahr⟩

def diagramm : Diagramm :=
  zeichnen "Die Lieferung kommt nicht: Kann ich zurücktreten?\nUnsicher bei einer Frage? Setzen Sie schriftlich eine Nachfrist." Blatt.kasten baum

def gefahrDiagramm : Diagramm :=
  zeichnen "Unterwegs kaputt oder verloren: Wer trägt das Risiko?\nUnsicher bei einer Frage? Sofort melden und Fotos machen." BlattG.kasten gefahrBaum

/-! ## Vergleich mit dem Modell -/

/-- Die Antworten zu einer Verzugslage, bei der die Ware noch nicht da ist und die Nachfrist wie im Modell beurteilt wird. -/
def lageZu (l : Verzugslage) : Lage :=
  { verbraucher := .ja, digital := .nein, schonDa := .ofBool l.erbracht, verweigert := .ofBool l.leistungVerweigert,
    faellig := .ofBool l.faellig, fix := .ofBool l.fixgeschaeft, nachfrist := ruecktrittNachNachfrist l, aufgefordert := .nein }

/-- **Satz:** Für jede Lage des § 7c, bei der das Fixgeschäft nur mit der nicht fristgerechten Leistung zählt (`fix` nur bei Fälligkeit, `nichtFristgerecht = faellig`): Sagt das Bild ‚zurücktreten‘,
    so bejaht es auch `kannZuruecktreten` in der Lesart, die vor Fälligkeit nicht zurücktreten lässt, und umgekehrt. -/
theorem lieferung_ruecktritt_wie_modell (l : Verzugslage) (h : l.nichtFristgerecht = l.faellig) :
    auswerten (lageZu l) baum = .ruecktritt ↔ kannZuruecktreten .nurBeiFaelligkeit l = .ja := by
  obtain ⟨faellig, erbracht, ng, na, angemessen, fv, fe, nf, lv⟩ := l
  simp only at h
  subst h
  cases erbracht <;> cases lv <;> cases nf <;> cases fv <;> cases fe <;> cases ng <;> cases na <;> cases angemessen <;> decide +kernel

/-- **Satz:** Verweigert der Händler vor Fälligkeit, sagt das Bild ‚offen‘; die beiden Lesarten des Modells gehen dort auseinander. -/
theorem lieferung_verweigerung_offen :
    let l : Verzugslage := ⟨false, false, false, false, .offen, false, false, false, true⟩
    auswerten (lageZu l) baum = .verweigertOffen ∧ kannZuruecktreten .auchVorFaelligkeit l = .ja ∧ kannZuruecktreten .nurBeiFaelligkeit l ≠ .ja := by
  refine ⟨rfl, by decide, by decide⟩

/-- **Satz:** Der Zeitpunkt ohne Vereinbarung: am 30. Tag nach dem Vertrag ohne unnötigen Aufschub noch rechtzeitig, am 31. nicht. -/
theorem lieferung_30_tage (a : Nat) :
    rechtzeitig a none (a + 30) .nein = .ja ∧ rechtzeitig a none (a + 31) .nein = .nein := grenze_30_tage_beidseitig a

/-- **Satz:** Digitale Leistung: Das Bild sagt ‚zurücktreten‘ bei Aufforderung und verstrichener Frist, sonst ‚auffordern‘, wie `digitalKannZuruecktreten`. -/
theorem lieferung_digital_wie_modell :
    digitalKannZuruecktreten ⟨true, false, some 1, none, 2, .ja, false⟩ = .ja ∧ digitalKannZuruecktreten ⟨true, false, none, none, 2, .ja, false⟩ ≠ .ja ∧
    auswerten ⟨.ja, .ja, .nein, .nein, .nein, .nein, .nein, .ja⟩ baum = .digitalRuecktritt ∧
    auswerten ⟨.ja, .ja, .nein, .nein, .nein, .nein, .nein, .nein⟩ baum = .digitalAuffordern := by
  refine ⟨by decide, by decide, rfl, rfl⟩

/-- Die Antwort auf ‚Wer hat beauftragt?‘ zu einer Versendung. -/
def auftragZu (v : Versendung) : Beforderung :=
  if !v.verbraucherSchlossBefoerderungsvertrag then .haendler
  else if v.verbraucherNutzteAuswahl then .selbstAusVorschlag
  else if v.unternehmerSchlugAuswahlVor then .selbstTrotzVorschlag
  else .selbstOhneVorschlag

/-- **Satz:** Für jede wohlgeformte Versendung: Das Bild sagt ‚Sie tragen das Risiko‘ genau dann, wenn beide Lesarten die Gefahr mit der Aushändigung an den Beförderer übergehen lassen,
    ‚offen‘ genau dann, wenn die Lesarten auseinandergehen, sonst geht sie in beiden Lesarten mit der Ablieferung über. -/
theorem lieferung_gefahr_wie_modell (v : Versendung) (hw : v.wohlgeformt) :
    let r := auswerten ⟨.ja, auftragZu v, .ja⟩ gefahrBaum
    (r = .sie ↔ gefahrenuebergang .woertlich v = .aushaendigungAnBefoerderer ∧ gefahrenuebergang .nurBeiVorschlag v = .aushaendigungAnBefoerderer) ∧
    (r = .streit ↔ gefahrenuebergang .woertlich v ≠ gefahrenuebergang .nurBeiVorschlag v) ∧
    (r = .haendler ↔ gefahrenuebergang .woertlich v = .ablieferung ∧ gefahrenuebergang .nurBeiVorschlag v = .ablieferung) := by
  obtain ⟨a, b, c⟩ := v
  unfold Versendung.wohlgeformt at hw
  cases a <;> cases b <;> cases c <;> first | decide +kernel | (exfalso; exact absurd (hw rfl) (by decide))

/-! ## Jedes Ergebnis ist erreichbar und das Bild in Ordnung -/

theorem lieferung_jedes_blatt :
    [(⟨.nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein⟩ : Lage), ⟨.ja, .nein, .ja, .nein, .nein, .nein, .nein, .nein⟩,
      ⟨.ja, .nein, .nein, .nein, .ja, .ja, .nein, .nein⟩, ⟨.ja, .nein, .nein, .nein, .nein, .nein, .nein, .nein⟩,
      ⟨.ja, .nein, .nein, .ja, .nein, .nein, .nein, .nein⟩, ⟨.ja, .nein, .nein, .nein, .ja, .nein, .nein, .nein⟩,
      ⟨.ja, .nein, .nein, .nein, .ja, .nein, .offen, .nein⟩, ⟨.ja, .ja, .nein, .nein, .nein, .nein, .nein, .ja⟩,
      ⟨.ja, .ja, .nein, .nein, .nein, .nein, .nein, .nein⟩, ⟨.offen, .nein, .nein, .nein, .nein, .nein, .nein, .nein⟩].map (auswerten · baum) =
      [.anderes, .schonDa, .ruecktritt, .nichtFaellig, .verweigertOffen, .nachfristSetzen, .nachfristOffen, .digitalRuecktritt, .digitalAuffordern, .nachfragen] ∧
    [(⟨.nein, .haendler, .ja⟩ : LageG), ⟨.ja, .haendler, .ja⟩, ⟨.ja, .selbstTrotzVorschlag, .ja⟩, ⟨.ja, .haendler, .nein⟩, ⟨.ja, .selbstOhneVorschlag, .ja⟩,
      ⟨.ja, .unklar, .ja⟩].map (auswerten · gefahrBaum) = [.anderes, .haendler, .sie, .haendlerNochNicht, .streit, .nachfragen] := by
  decide +kernel

theorem lieferung_anfang :
    (diagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["vb"] ∧
    (gefahrDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["vb"] := by decide +kernel

theorem lieferung_offen_sichtbar :
    offeneGezeichnet Blatt.kasten [baum] = true ∧ offeneGezeichnet BlattG.kasten [gefahrBaum] = true := by decide +kernel

theorem lieferung_verlinkt : alleKnotenVerlinkt diagramm = true ∧ alleKnotenVerlinkt gefahrDiagramm = true := by decide +kernel

theorem lieferung_wohlgeformt : diagramm.Wohlgeformt ∧ gefahrDiagramm.Wohlgeformt := by decide +kernel

theorem lieferung_pfeile_eindeutig :
    (diagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (gefahrDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup := by
  decide +kernel

end AustrianLawLean.KSchG.DiagrammLieferung
