import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.KSchG.Verzug

/-!
# Entscheidungsbaum ‚Die Lieferung kommt nicht oder ist am Weg kaputt‘

Zwei Bilder: (1) wann man beim Verbrauchervertrag zurücktreten kann (§§ 7a, 7c, 7d KSchG, `NOR40162142`, `NOR40237231`, `NOR40237232`);
(2) wer das Risiko beim Versand trägt (§ 7b KSchG, `NOR40162143`). Stand 29. Dezember 2026. Der allgemeine Verzug nach § 918 ABGB (etwa zwischen Privaten) bleibt bei den ‚Abläufen‘.
Die Weichen kommen aus `KSchG.Verzug`; die Vergleichssätze stehen unten.

## Befunde

* **Befund:** Für jede Lage des § 7c sagt das Bild ‚zurücktreten‘ nur, wenn `KSchG.Verzug.kannZuruecktreten` in der gewählten Lesart ja sagt (`lieferung_ruecktritt_wie_modell`).
* **Befund:** Hat man selbst einen Beförderer beauftragt, ohne eine vorgeschlagene Auswahl zu nützen, sagt das Bild ‚Sie tragen das Risiko‘ wie die wörtliche Lesart des § 7b (`lieferung_gefahr_wie_modell`).

## Zweifel

* Ob die gesetzte Nachfrist angemessen war, beurteilt im Ernstfall das Gericht; bei Zweifel sagt das Bild ‚offen‘. Die Aussage, eine zu kurze Nachfrist verlängere sich auf eine angemessene, stammt aus der
  Rechtsprechung zu § 918 ABGB (RS0018439), nicht zu § 7c.
* Bei ernster und eindeutiger Absage lässt das Bild auch vor dem Liefertermin zurücktreten (Lesart `auchVorFaelligkeit`, gestützt auf den Wortlaut des § 7c Abs 2 Satz 3 und RS0024465 zu § 918 ABGB);
  die Lesart `nurBeiFaelligkeit` verlangt Fälligkeit (siehe `KSchG.Verzug`, ‚Spannungen‘).
* Beim eigenen Beförderer ohne vorgeschlagene Auswahl folgt das Bild der wörtlichen Lesart (gestützt auf Art 20 RL 2011/83).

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
  | nachfristSetzen
  | nachfristOffen
  | digitalNichtFaellig
  | digitalRuecktritt
  | digitalAuffordern
  | nachfragen
  deriving DecidableEq, Repr

def link (n : Lean.Name) : String := docs `AustrianLawLean.KSchG.Verzug (`AustrianLawLean.KSchG.Verzug ++ n)

def verweigertFrage (id : String) (nein : Baum Lage Blatt) (ja : Blatt) (nor url : String) : Baum Lage Blatt :=
  .fragen2 id "Hat der Händler klar und ernsthaft\ngesagt, dass er nicht liefern wird,\noder steht das fest?" Lage.verweigert nor url .nachfragen (.blatt ja) nein

def fixFrage (id : String) (ja : Blatt) (nein : Baum Lage Blatt) (nor url : String) : Baum Lage Blatt :=
  .fragen2 id "War der Termin für Sie wichtig und\nvereinbart oder klar erkennbar\n(etwa Hochzeit, Fest, Reisetag)?" Lage.fix nor url .nachfragen (.blatt ja) nein

def warten : Baum Lage Blatt :=
  verweigertFrage "weg"
    (.fragen2 "faellig" "Ist die Lieferzeit vorbei? (Verein-\nbarter Tag; Ware ohne Termin:\nspätestens 30 Tage nach Vertrag.)" Lage.faellig "NOR40162142" (link `rechtzeitig) .nachfragen
      (fixFrage "fix" .ruecktritt
        (.fragen3 "nach" "Haben Sie eine angemessene Nachfrist\ngesetzt, und ist sie ohne Lieferung\nabgelaufen? (Unklar: Frist zu kurz?)" Lage.nachfrist "NOR40237231" (link `ruecktrittNachNachfrist)
          (.blatt .ruecktritt) (.blatt .nachfristSetzen) (.blatt .nachfristOffen)) "NOR40237231" (link `Verzugslage.fixgeschaeft))
      (.blatt .nichtFaellig))
    .ruecktritt "NOR40237231" (link `sofortigerRuecktritt)

def digitalWarten : Baum Lage Blatt :=
  verweigertFrage "dweg"
    (.fragen2 "dfaellig" "Sollte die Leistung schon da sein\n(vereinbarter Termin oder Zeit\nvorbei)?" Lage.faellig "NOR40237232" (link `digitalKannZuruecktreten) .nachfragen
      (fixFrage "dfix" .digitalRuecktritt
        (.fragen2 "dauf" "Haben Sie aufgefordert, und sie kam\nnicht sofort (oder nicht in der\nvereinbarten Frist)?" Lage.aufgefordert "NOR40237232" (link `digitalKannZuruecktreten) .nachfragen
          (.blatt .digitalRuecktritt) (.blatt .digitalAuffordern)) "NOR40237232" (link `digitalKannZuruecktreten))
      (.blatt .digitalNichtFaellig))
    .digitalRuecktritt "NOR40237232" (link `digitalKannZuruecktreten)

def baum : Baum Lage Blatt :=
  .fragen3 "vb" "Haben Sie als Privatperson bei\neinem Unternehmen bestellt?" Lage.verbraucher "NOR40237231" (link `kannZuruecktreten)
    (.fragen2 "da" "Haben Sie die Ware oder Leistung\nschon bekommen?" Lage.schonDa "NOR40237231" (link `kannZuruecktreten) .nachfragen
      (.blatt .schonDa)
      (.fragen2 "dig" "Ist es ein Download, Stream\noder eine App?" Lage.digital "NOR40237232" (link `digitalKannZuruecktreten) .nachfragen
        digitalWarten warten))
    (.blatt .anderes)
    (.blatt .nachfragen)

def Blatt.kasten : Blatt → Kasten
  | .anderes => ⟨"anderes", "Offen: Unter Privaten oder unter\nUnternehmen gelten andere Regeln.\nSiehe „Abläufe“ (Nachfrist und\nRücktritt).", .ende, "NOR40237231", link `kannZuruecktreten⟩
  | .schonDa => ⟨"schon-da", "Die Lieferung ist da. Ist sie kaputt,\nsehen Sie die Seite zur mangelhaften\nWare oder das zweite Bild (Transport).", .ende, "NOR40237231", link `kannZuruecktreten⟩
  | .ruecktritt => ⟨"ruecktritt", "Ja, Sie können zurücktreten.\nErklären Sie das schriftlich.\nBezahltes Geld muss sofort zurück.", .ende, "NOR40237231", link `kannZuruecktreten⟩
  | .nichtFaellig => ⟨"nicht-faellig", "Noch nicht. Warten Sie bis zum\nTermin. Danach Nachfrist setzen.", .ende, "NOR40162142", link `rechtzeitig⟩
  | .nachfristSetzen => ⟨"nachfrist", "Setzen Sie eine angemessene Nachfrist\nmit Datum, schriftlich. Sagen Sie,\ndass Sie sonst zurücktreten. Läuft\nschon eine, warten Sie das Ende ab.", .ende, "NOR40237231", link `ruecktrittNachNachfrist⟩
  | .nachfristOffen => ⟨"nachfrist-offen", "Offen: Eine zu kurze Frist wird meist\nzu einer angemessenen. Warten Sie noch\noder setzen Sie eine längere mit Datum.\nBei großem Betrag fragen Sie eine\nBeratung.", .ende, "NOR40237231", link `ruecktrittNachNachfrist⟩
  | .digitalNichtFaellig => ⟨"dig-nicht-faellig", "Noch nicht. Warten Sie bis zum Termin.\nKommt dann nichts, fordern Sie die\nBereitstellung.", .ende, "NOR40237232", link `digitalKannZuruecktreten⟩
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
    | ⟨3, _⟩ => .blatt .sie
    | ⟨_, _⟩ => .blatt .nachfragen

def gefahrBaum : Baum LageG BlattG :=
  .fragen2 "vb" "Haben Sie als Privatperson bei\neinem Unternehmen bestellt, und\nwurde die Ware verschickt?" LageG.verbraucher "NOR40162143" linkGefahr .nachfragen
    nachAuftrag (.blatt .anderes)

def BlattG.kasten : BlattG → Kasten
  | .anderes => ⟨"g-anderes", "Offen: Das Bild gilt nicht. Fragen\nSie den Verkäufer und eine Beratung.", .ende, "NOR40162143", linkGefahr⟩
  | .haendler => ⟨"g-haendler", "War der Schaden schon beim\nAnkommen da, trägt ihn der Händler.\nSofort melden und Fotos machen.", .ende, "NOR40162143", linkGefahr⟩
  | .haendlerNochNicht => ⟨"g-unterwegs", "Der Händler trägt das Risiko. Fordern\nSie Lieferung oder Ersatz, sonst\nNachfrist und Rücktritt (erstes Bild).", .ende, "NOR40162143", linkGefahr⟩
  | .sie => ⟨"g-sie", "Sie tragen das Risiko ab Übergabe an\nden Beförderer. Melden Sie den Schaden\ndort sofort. War die Ware schon vorher\nkaputt, haftet der Händler.", .ende, "NOR40162143", linkGefahr⟩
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
    so bejaht es auch `kannZuruecktreten` in der Lesart, die bei Absage auch vor Fälligkeit zurücktreten lässt, und umgekehrt. -/
theorem lieferung_ruecktritt_wie_modell (l : Verzugslage) (h : l.nichtFristgerecht = l.faellig) :
    auswerten (lageZu l) baum = .ruecktritt ↔ kannZuruecktreten .auchVorFaelligkeit l = .ja := by
  obtain ⟨faellig, erbracht, ng, na, angemessen, fv, fe, nf, lv⟩ := l
  simp only at h
  subst h
  cases erbracht <;> cases lv <;> cases nf <;> cases fv <;> cases fe <;> cases ng <;> cases na <;> cases angemessen <;> decide +kernel

/-- **Satz:** Verweigert der Händler vor Fälligkeit, sagt das Bild ‚zurücktreten‘ (Lesart `auchVorFaelligkeit`); die andere Lesart des Modells sagt das nicht. -/
theorem lieferung_verweigerung :
    let l : Verzugslage := ⟨false, false, false, false, .offen, false, false, false, true⟩
    auswerten (lageZu l) baum = .ruecktritt ∧ kannZuruecktreten .auchVorFaelligkeit l = .ja ∧ kannZuruecktreten .nurBeiFaelligkeit l ≠ .ja := by
  refine ⟨rfl, by decide, by decide⟩

/-- **Satz:** Der Zeitpunkt ohne Vereinbarung: am 30. Tag nach dem Vertrag ohne unnötigen Aufschub noch rechtzeitig, am 31. nicht. -/
theorem lieferung_30_tage (a : Nat) :
    rechtzeitig a none (a + 30) .nein = .ja ∧ rechtzeitig a none (a + 31) .nein = .nein := grenze_30_tage_beidseitig a

/-- Die Antwort auf ‚Haben Sie aufgefordert, und kam nichts?‘ aus Tag der Aufforderung, Nachfrist und heute. -/
def aufgefordertZu (d : DigitalVerzug) : Bool :=
  match d.aufforderungTag with
  | some a => match d.vereinbarteNachfrist with
    | some n => decide (a + n < d.heute)
    | none => decide (d.unverzueglichVerstrichen = .ja)
  | none => false

/-- **Satz:** Digitale Leistung, noch nicht bereitgestellt: Für jede Absage, jedes Fixgeschäft, jede Fälligkeit, Aufforderung und Nachfrist sagt das Bild ‚zurücktreten‘ genau dann, wenn `digitalKannZuruecktreten`
    ja sagt, wobei das Recht nach § 7c Abs 2 (Absage, auch vor Fälligkeit, oder Fixgeschäft nicht fristgerecht) als sofortiges Recht eingeht und das Fixgeschäft nur bei Fälligkeit zählt. -/
theorem lieferung_digital_wie_modell (d : DigitalVerzug) (absage fix : Bool) (hb : d.bereitgestellt = false)
    (hs : d.sofortNach7cAbs2 = (absage || (fix && d.faellig))) :
    auswerten ⟨.ja, .ja, .nein, .ofBool absage, .ofBool d.faellig, .ofBool fix, .nein, .ofBool (aufgefordertZu d)⟩ baum = .digitalRuecktritt ↔
      digitalKannZuruecktreten d = .ja := by
  obtain ⟨f, ber, auf, nf, heute, unv, sof⟩ := d
  simp only at hb hs
  subst ber
  subst sof
  have e : ∀ (g : Wertung), auswerten ⟨.ja, .ja, .nein, .ofBool absage, .ofBool f, .ofBool fix, .nein, g⟩ baum =
      if absage then .digitalRuecktritt else if f then (if fix then .digitalRuecktritt else match g with | .ja => .digitalRuecktritt | .nein => .digitalAuffordern | .offen => .nachfragen)
      else .digitalNichtFaellig := by
    intro g; cases absage <;> cases f <;> cases fix <;> cases g <;> rfl
  rw [e]
  rcases auf with _ | a <;> rcases nf with _ | n <;> cases unv <;> simp only [aufgefordertZu, digitalKannZuruecktreten] <;>
    (try (by_cases h : a + n < heute)) <;> cases absage <;> cases fix <;> cases f <;> simp [*, Wertung.ofBool, Wertung.oder]

/-- Die Antwort auf ‚Wer hat beauftragt?‘ zu einer Versendung. -/
def auftragZu (v : Versendung) : Beforderung :=
  if !v.verbraucherSchlossBefoerderungsvertrag then .haendler
  else if v.verbraucherNutzteAuswahl then .selbstAusVorschlag
  else if v.unternehmerSchlugAuswahlVor then .selbstTrotzVorschlag
  else .selbstOhneVorschlag

/-- **Satz:** Für jede wohlgeformte Versendung: Das Bild sagt ‚Sie tragen das Risiko‘ genau dann, wenn die wörtliche Lesart des § 7b die Gefahr mit der Aushändigung an den Beförderer übergehen lässt,
    sonst geht sie mit der Ablieferung über (beim angekommenen Paket ‚Händler‘). -/
theorem lieferung_gefahr_wie_modell (v : Versendung) (hw : v.wohlgeformt) :
    let r := auswerten ⟨.ja, auftragZu v, .ja⟩ gefahrBaum
    (r = .sie ↔ gefahrenuebergang .woertlich v = .aushaendigungAnBefoerderer) ∧
    (r = .haendler ↔ gefahrenuebergang .woertlich v = .ablieferung) := by
  obtain ⟨a, b, c⟩ := v
  unfold Versendung.wohlgeformt at hw
  cases a <;> cases b <;> cases c <;> first | decide +kernel | (exfalso; exact absurd (hw rfl) (by decide))

/-- **Satz:** Schickt der Händler oder ein Dienst aus seinen Vorschlägen und kommt nichts an, liegt das Risiko beim Händler. -/
theorem lieferung_nicht_angekommen :
    auswerten ⟨.ja, .haendler, .nein⟩ gefahrBaum = .haendlerNochNicht ∧
    auswerten ⟨.ja, .selbstAusVorschlag, .nein⟩ gefahrBaum = .haendlerNochNicht := ⟨rfl, rfl⟩

/-! ## Jedes Ergebnis ist erreichbar und das Bild in Ordnung -/

theorem lieferung_jedes_blatt :
    [(⟨.nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein⟩ : Lage), ⟨.ja, .nein, .ja, .nein, .nein, .nein, .nein, .nein⟩,
      ⟨.ja, .nein, .nein, .nein, .ja, .ja, .nein, .nein⟩, ⟨.ja, .nein, .nein, .nein, .nein, .nein, .nein, .nein⟩,
      ⟨.ja, .nein, .nein, .nein, .ja, .nein, .nein, .nein⟩, ⟨.ja, .nein, .nein, .nein, .ja, .nein, .offen, .nein⟩,
      ⟨.ja, .ja, .nein, .nein, .nein, .nein, .nein, .nein⟩, ⟨.ja, .ja, .nein, .nein, .ja, .nein, .nein, .ja⟩,
      ⟨.ja, .ja, .nein, .nein, .ja, .nein, .nein, .nein⟩, ⟨.offen, .nein, .nein, .nein, .nein, .nein, .nein, .nein⟩].map (auswerten · baum) =
      [.anderes, .schonDa, .ruecktritt, .nichtFaellig, .nachfristSetzen, .nachfristOffen, .digitalNichtFaellig, .digitalRuecktritt, .digitalAuffordern, .nachfragen] ∧
    [(⟨.nein, .haendler, .ja⟩ : LageG), ⟨.ja, .haendler, .ja⟩, ⟨.ja, .selbstTrotzVorschlag, .ja⟩, ⟨.ja, .haendler, .nein⟩, ⟨.ja, .selbstOhneVorschlag, .ja⟩,
      ⟨.ja, .unklar, .ja⟩].map (auswerten · gefahrBaum) = [.anderes, .haendler, .sie, .haendlerNochNicht, .sie, .nachfragen] := by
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
