import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.ASVG.HinterbliebeneUnfall214
import AustrianLawLean.ASVG.KinderElternUnfall218
import AustrianLawLean.ASVG.Verwirkung88

/-!
# Entscheidungsbaum ‚Tödlicher Arbeitsunfall: Wer in der Familie bekommt was?‘

Fassung: RIS, geltende Fassung vom 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 86 (`NOR40264341`), § 215
(`NOR40154301`), § 217 (`NOR40264351`), § 219 (`NOR12093715`).

Vier Bilder: (1) Wer sind Sie, mit den Geschiedenen, (2) Ehegatten und eingetragene Partner (§§ 215 bis 217 ASVG, `NOR40154301`, `NOR40264351`), (3) Kinder, Eltern, Großeltern und Geschwister (§§ 218, 219 ASVG, `NOR12093715`), (4) Ab wann gibt es die Rente? (§§ 86 Abs 4, 214 ASVG, `NOR40264341`). Stand 29. Dezember 2026.
Die Weichen kommen aus `ASVG.HinterbliebeneUnfall214`, `ASVG.KinderElternUnfall218` und `ASVG.Verwirkung88`; die Vergleichssätze stehen unten.

## Befunde

* **Befund:** Die Rente für Witwe oder Witwer ist 40 statt 20 Prozent ab 60 (Frau) bzw. 65 (Mann) oder bei mindestens halber Erwerbsunfähigkeit über drei Monate (`ht_partner_wie_modell`).
* **Befund:** Waisenrente unter 18 ohne eigenen Antrag, ab 18 nur mit Ausbildung, Erwerbsunfähigkeit oder Freiwilligendienst (`ht_kind_wie_modell`).

## Spannungen

Keine eigenen.

## Annahmen

* Der Tod ist Folge des Arbeitsunfalls (Überschrift).

## Nicht modelliert

Höhe in Euro, Bestattungskosten (§ 214, nur auf der Seite beschrieben), Abfertigung bei Wiederverheiratung, Witwenbeihilfe (§ 213, nur Hinweis), Deckel bei mehreren Hinterbliebenen (§ 220, nur Hinweis), Pensionsversicherung (eigener Baum).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Tödlicher Arbeitsunfall als Entscheidungsbaum (§§ 214 bis 219 ASVG) | `ht_partner_wie_modell`, `ht_ausschluss_wie_modell`, `ht_kind_wie_modell`, `ht_antrag_wie_modell`, `ht_eltern_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.DiagrammHinterbliebene

open Grundlagen (Datum)
open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum

/-- Wer fragt? -/
inductive Wer where
  | partner
  | geschieden
  | kind
  | elternGeschwister
  | andere
  | unklar
  deriving DecidableEq, Repr

structure Lage where
  wer : Wer
  /-- Heirat nach dem Unfall, Tod im ersten Ehejahr, ohne gemeinsames Kind und ohne Schwangerschaft (§ 217)? -/
  ausschluss : Wertung
  /-- 60 (Frau) / 65 (Mann) oder seit über drei Monaten mindestens halb erwerbsunfähig? -/
  erhoeht : Wertung
  /-- Unterhalt nach § 215 Abs 3 und keine neue Ehe? -/
  unterhalt : Wertung
  unter18 : Wertung
  /-- Ab 18: Ausbildung (bis 27), Erwerbsunfähigkeit oder Freiwilligendienst? -/
  weiter : Wertung
  /-- Überwiegend erhalten und bedürftig bzw. unversorgt? -/
  abhaengig : Wertung

inductive Blatt where
  | p40
  | p20
  | pNein
  | geschieden
  | geschiedenNein
  | waise
  | waiseAntrag
  | waiseNein
  | eltern
  | elternNein
  | andere
  | weiter
  | weiterPartner
  | nachfragen
  deriving DecidableEq, Repr

def lU (n : Lean.Name) : String := docs `AustrianLawLean.ASVG.HinterbliebeneUnfall214 (`AustrianLawLean.ASVG.HinterbliebeneUnfall214 ++ n)
def lK (n : Lean.Name) : String := docs `AustrianLawLean.ASVG.KinderElternUnfall218 (`AustrianLawLean.ASVG.KinderElternUnfall218 ++ n)
def lA : String := docs `AustrianLawLean.ASVG.Verwirkung88 `AustrianLawLean.ASVG.Verwirkung88.unfallAnfall

def partnerFrage : Baum Lage Blatt :=
  .fragen3 "aus" "Erst nach dem Unfall geheiratet, Tod\nim ersten Ehejahr, ohne gemeinsames\nKind und ohne Schwangerschaft?" Lage.ausschluss "NOR40264351" (lU `ausgeschlossen217)
    (.blatt .pNein)
    (.fragen2 "alt" "Sind Sie 60 (Frau) oder 65 (Mann),\noder seit mehr als 3 Monaten\nmindestens halb erwerbsunfähig?" Lage.erhoeht "NOR40154301" (lU `hundertsatz) .nachfragen
      (.blatt .p40) (.blatt .p20))
    (.blatt .nachfragen)

def kindFrage : Baum Lage Blatt :=
  .fragen2 "u18" "Ist das Kind noch keine 18?" Lage.unter18 "NOR40154301" (lK `waisenrente) .nachfragen
    (.blatt .waise)
    (.fragen2 "weiter" "Ausbildung (bis 27), erwerbsunfähig\nseit 18 oder Ausbildungsende oder\n(bis 27) Freiwilligendienst?" Lage.weiter "NOR40154301" (lK `waisenrente) .nachfragen
      (.blatt .waiseAntrag) (.blatt .waiseNein))

/-- Wer fragt? `partner` setzt bei Ehegatten und eingetragenen Partnern fort. -/
def werAnfang (partner : Baum Lage Blatt) : Baum Lage Blatt :=
  .frage { id := "wer", text := "Wer sind Sie?", zahl := 5
           antwort := fun i => if i = 0 then "verheiratet\noder ein-\ngetragene\nPartner" else if i = 1 then "geschieden" else if i = 2 then "Kind, Eltern,\nGroßeltern,\nGeschwister" else if i = 3 then "Lebens-\ngefährte,\nandere" else "weiß nicht"
           wert := fun l => match l.wer with | .partner => 0 | .geschieden => 1 | .kind => 2 | .elternGeschwister => 2 | .andere => 3 | .unklar => 4
           nor := "NOR40154301", url := lU `rente } fun i =>
    match i with
    | ⟨0, _⟩ => partner
    | ⟨1, _⟩ => .fragen2 "unt" "Musste oder hat die Person Ihnen Unter-\nhalt gezahlt (Urteil, Vergleich, Vertrag vor Scheidung,\nsonst im ganzen letzten Jahr regelmäßig\nbei mindestens 10 Jahren Ehe), und sind Sie nicht neu\nverheiratet?" Lage.unterhalt "NOR40154301" (lU `geschiedenenRente) .nachfragen
        (.blatt .geschieden) (.blatt .geschiedenNein)
    | ⟨2, _⟩ => .blatt .weiter
    | ⟨3, _⟩ => .blatt .andere
    | ⟨_, _⟩ => .blatt .nachfragen

def werBaum : Baum Lage Blatt := werAnfang partnerFrage

/-- Drittes Bild: Kinder, Eltern, Großeltern und Geschwister. -/
def familieBaum : Baum Lage Blatt :=
  .frage { id := "familie", text := "Sind Sie ein Kind der verstorbenen\nPerson oder Eltern, Großeltern\noder Geschwister?", zahl := 3
           antwort := fun i => if i = 0 then "Kind" else if i = 1 then "Eltern,\nGroßeltern,\nGeschwister" else "weiß nicht"
           wert := fun l => match l.wer with | .kind => 0 | .elternGeschwister => 1 | _ => 2
           nor := "NOR40154301", url := lK `waisenrente } fun i =>
    match i with
    | ⟨0, _⟩ => kindFrage
    | ⟨1, _⟩ => .fragen2 "abh" "Hat die Person Sie überwiegend\nerhalten, und sind Sie bedürftig\n(Eltern) oder unversorgt (Geschwister)?" Lage.abhaengig "NOR12093715" (lK `elternGeschwisterAnspruch) .nachfragen
        (.blatt .eltern) (.blatt .elternNein)
    | ⟨_, _⟩ => .blatt .nachfragen

def Blatt.kasten : Blatt → Kasten
  | .p40 => ⟨"p40", "Rente 40 % der Bemessungsgrundlage,\nbis zur Wiederheirat. Bei mehreren\nBerechtigten gedeckelt. Antrag nicht\naufschieben.", .ende, "NOR40154301", lU `hundertsatz⟩
  | .p20 => ⟨"p20", "Rente 20 %, bis zur Wiederheirat.\nMit 60/65 oder halber Erwerbsunfähigkeit\nsteigt sie auf 40 % (melden).", .ende, "NOR40154301", lU `hundertsatz⟩
  | .pNein => ⟨"p-nein", "Keine Witwen- oder Witwerrente aus\nder Unfallversicherung. Kinder können\nRente bekommen. Fragen Sie nach.", .ende, "NOR40264351", lU `ausgeschlossen217⟩
  | .geschieden => ⟨"gesch", "Rente in Höhe des Unterhalts, meist\nhöchstens 20 % (Ausnahmen bei langer\nEhe). Antrag stellen.", .ende, "NOR40154301", lU `geschiedenenRente⟩
  | .geschiedenNein => ⟨"gesch-nein", "Keine Rente für Geschiedene. Kinder\nkönnen trotzdem Rente bekommen.", .ende, "NOR40154301", lU `geschiedenenRente⟩
  | .waise => ⟨"waise", "Waisenrente 20 % je Kind, Vollwaise\n30 %. Nicht für Enkel. Die 2-Jahres-\nRegel beachten (Bild 4).", .ende, "NOR40154301", lK `waisenrente⟩
  | .waiseAntrag => ⟨"waise-antrag", "Waisenrente, aber nur auf besonderen\nAntrag (20 %, Vollwaise 30 %).\nAntrag jetzt stellen.", .ende, "NOR40154301", lK `waisenrente⟩
  | .waiseNein => ⟨"waise-nein", "Keine Waisenrente (ab 18 ohne\nAusbildung, Erwerbsunfähigkeit oder\nFreiwilligendienst).", .ende, "NOR40154301", lK `waisenrente⟩
  | .eltern => ⟨"eltern", "Rente möglich, zusammen 20 %, aber nur\nsoweit Witwe und Kinder das Höchstmaß\nnicht ausschöpfen. Eltern vor Groß-\neltern vor Geschwistern\n(bis 18, in Ausbildung länger).", .ende, "NOR12093715", lK `elternSatz⟩
  | .elternNein => ⟨"eltern-nein", "Keine Eltern- oder Geschwisterrente.", .ende, "NOR12093715", lK `elternGeschwisterAnspruch⟩
  | .andere => ⟨"andere", "Keine Hinterbliebenenrente. Haben Sie\ndie Bestattung bezahlt, gibt es einen\nTeilersatz der Kosten (siehe\nText unter den Bildern).", .ende, "NOR40154301", lU `empfaenger⟩
  | .weiter => ⟨"familie", "Kinder, Eltern, Großeltern und\nGeschwister: weiter im dritten Bild.", .ende, "NOR40154301", lK `waisenrente⟩
  | .weiterPartner => ⟨"partner", "Weiter im\nzweiten Bild.", .ende, "NOR40154301", lU `rente⟩
  | .nachfragen => ⟨"offen", "Offen: Stellen Sie den Antrag bei der\nUnfallversicherung (AUVA) und lassen\nSie sich beraten (Arbeiterkammer).", .ende, "NOR40154301", lU `rente⟩

/-! ## Viertes Bild: Ab wann gibt es die Rente? -/

structure LageA where
  /-- Antrag oder amtswegige Feststellung binnen zwei Jahren (oder die zwei Jahre noch nicht um)? -/
  rechtzeitig : Wertung
  /-- Sonst: Ist binnen zwei Jahren eine Unfallmeldung beim Träger eingelangt? -/
  meldung : Wertung

inductive BlattA where
  | abTod
  | abMeldung
  | abAntrag
  | offen
  deriving DecidableEq, Repr

def antragBaum : Baum LageA BlattA :=
  .fragen3 "zwei" "Ist der Unfall weniger als 2 Jahre her,\noder wurde die Rente in den ersten\n2 Jahren beantragt oder von Amts\nwegen festgestellt?" LageA.rechtzeitig "NOR40264341" lA
    (.blatt .abTod)
    (.fragen2 "meld" "Ist in den ersten 2 Jahren eine\nUnfallmeldung bei der Versicherung\neingelangt?" LageA.meldung "NOR40264341" lA .offen
      (.blatt .abMeldung) (.blatt .abAntrag))
    (.blatt .offen)

def BlattA.kasten : BlattA → Kasten
  | .abTod => ⟨"ab-tod", "Antrag jetzt stellen. Die Rente läuft ab\ndem Beginn des Anspruchs.", .ende, "NOR40264341", lA⟩
  | .abMeldung => ⟨"ab-meldung", "Sofort beantragen. Die Rente läuft erst\nab dem Einlangen der Meldung, die Zeit\ndavor ist verloren. Nur wenn jetzt noch\nein Rentenanspruch besteht.", .ende, "NOR40264341", lA⟩
  | .abAntrag => ⟨"ab-antrag", "Die Rente läuft meist erst ab dem\nAntrag. Sofort stellen.", .ende, "NOR40264341", lA⟩
  | .offen => ⟨"a-offen", "Offen: Stellen Sie den Antrag sofort\nbei der Unfallversicherung.", .ende, "NOR40264341", lA⟩

def werDiagramm : Diagramm :=
  zeichnen "Tödlicher Arbeitsunfall: Wer bekommt eine Rente aus der Unfallversicherung?\nZusätzlich kann es eine Pension geben (Antrag binnen 6 Monaten). Unsicher? Antrag stellen." Blatt.kasten (werAnfang (.blatt .weiterPartner))

def partnerDiagramm : Diagramm :=
  zeichnen "Tödlicher Arbeitsunfall: Witwen- oder Witwerrente (auch eingetragene Partner)" Blatt.kasten partnerFrage

def familieDiagramm : Diagramm :=
  zeichnen "Tödlicher Arbeitsunfall: Rente für Kinder, Eltern, Großeltern und Geschwister.\nUnsicher? Antrag stellen." Blatt.kasten familieBaum

def antragDiagramm : Diagramm :=
  zeichnen "Ab wann gibt es die Rente? Bescheid ablehnend: Klage binnen 4 Wochen." BlattA.kasten antragBaum

/-! ## Vergleich mit dem Modell -/

def lage (wer : Wer) : Lage := ⟨wer, .nein, .nein, .ja, .ja, .ja, .ja⟩

/-- Die erhöhte Rente nach `hundertsatz`. -/
def erhoehtZu (tag : Datum) (h : HinterbliebeneUnfall214.Hinterblieben) : Wertung :=
  match HinterbliebeneUnfall214.hundertsatz tag h with
  | some 40 => .ja
  | some _ => .nein
  | none => .offen

/-- **Satz:** Für jeden Tag und jede Person sagt der Baum ‚40 %‘ genau bei `hundertsatz` 40 und ‚20 %‘ genau bei einem anderen ermittelten Satz. -/
theorem ht_partner_wie_modell (tag : Datum) (h : HinterbliebeneUnfall214.Hinterblieben) :
    (auswerten { lage .partner with erhoeht := erhoehtZu tag h } werBaum = .p40 ↔ HinterbliebeneUnfall214.hundertsatz tag h = some 40) ∧
    (auswerten { lage .partner with erhoeht := erhoehtZu tag h } werBaum = .p20 ↔
      ∃ n, HinterbliebeneUnfall214.hundertsatz tag h = some n ∧ n ≠ 40) := by
  have e : ∀ w : Wertung, auswerten { lage .partner with erhoeht := w } werBaum = (match w with | .ja => .p40 | .nein => .p20 | .offen => .nachfragen) := by
    intro w; cases w <;> rfl
  rw [e]
  unfold erhoehtZu
  rcases hh : HinterbliebeneUnfall214.hundertsatz tag h with _ | n
  · simp
  · by_cases c : n = 40
    · subst c; simp
    · have v : (match some n with | some 40 => Wertung.ja | some _ => Wertung.nein | none => Wertung.offen) = Wertung.nein := by
        split <;> simp_all
      rw [v]; simp [c]

/-- **Satz:** Der Ausschluss des Baums folgt `ausgeschlossen217`: Heirat nach dem Unfall und Tod im ersten Jahr schließt aus, mit Kind nicht. -/
theorem ht_ausschluss_wie_modell :
    HinterbliebeneUnfall214.ausgeschlossen217 ⟨2026, 12, 29⟩ ⟨2026, 1, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 9, 1⟩ .frau false false = .ja ∧
    HinterbliebeneUnfall214.ausgeschlossen217 ⟨2026, 12, 29⟩ ⟨2026, 1, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 9, 1⟩ .frau true false = .nein ∧
    auswerten { lage .partner with ausschluss := .ja } werBaum = .pNein := by
  decide +kernel

/-- **Satz:** Kinder: Unter 18 ohne Antrag (`waisenrente`), ab 18 nur mit Antrag und Ausbildung, sonst keine. -/
theorem ht_kind_wie_modell :
    (KinderElternUnfall218.waisenrente ⟨2026, 12, 29⟩ .ja ⟨17, .nein, false, .nein, .nein⟩ false false .nein = .ja ∧
      auswerten (lage .kind) familieBaum = .waise) ∧
    (KinderElternUnfall218.waisenrente ⟨2026, 12, 29⟩ .ja ⟨20, .ja, false, .nein, .nein⟩ false true .nein = .ja ∧
      KinderElternUnfall218.waisenrente ⟨2026, 12, 29⟩ .ja ⟨20, .ja, false, .nein, .nein⟩ false false .nein = .nein ∧
      auswerten { lage .kind with unter18 := .nein } familieBaum = .waiseAntrag) ∧
    (KinderElternUnfall218.waisenrente ⟨2026, 12, 29⟩ .ja ⟨20, .nein, false, .nein, .nein⟩ false true .nein = .nein ∧
      auswerten { lage .kind with unter18 := .nein, weiter := .nein } familieBaum = .waiseNein) := by
  decide +kernel

/-- **Satz:** Zum Antrag folgt das Bild `unfallAnfall` (§ 86 Abs 4): rechtzeitig ab dem Entstehen, mit bloßer Unfallmeldung ab deren Einlangen, sonst ab der
    Einleitung. -/
theorem ht_antrag_wie_modell :
    (Verwirkung88.unfallAnfall ⟨2027, 1, 12⟩ ⟨2027, 1, 13⟩ ⟨2029, 1, 12⟩ none .ja = some ⟨2027, 1, 13⟩ ∧ auswerten ⟨.ja, .offen⟩ antragBaum = .abTod) ∧
    (Verwirkung88.unfallAnfall ⟨2027, 1, 12⟩ ⟨2027, 1, 13⟩ ⟨2029, 6, 1⟩ (some ⟨2028, 3, 7⟩) .ja = some ⟨2028, 3, 7⟩ ∧
      auswerten ⟨.nein, .ja⟩ antragBaum = .abMeldung) ∧
    (Verwirkung88.unfallAnfall ⟨2027, 1, 12⟩ ⟨2027, 1, 13⟩ ⟨2029, 6, 1⟩ none .ja = some ⟨2029, 6, 1⟩ ∧ auswerten ⟨.nein, .nein⟩ antragBaum = .abAntrag) := by
  decide +kernel

/-- **Satz:** Eltern: Ohne überwiegenden Unterhalt keine Rente (`elternGeschwisterAnspruch`), mit ihm und Bedürftigkeit ja. -/
theorem ht_eltern_wie_modell :
    KinderElternUnfall218.elternGeschwisterAnspruch ⟨2026, 12, 29⟩ .eltern .ja .ja .nein .ja = .ja ∧
    KinderElternUnfall218.elternGeschwisterAnspruch ⟨2026, 12, 29⟩ .eltern .ja .ja .nein .nein = .nein ∧
    auswerten (lage .elternGeschwister) familieBaum = .eltern ∧ auswerten { lage .elternGeschwister with abhaengig := .nein } familieBaum = .elternNein := by
  decide +kernel

theorem ht_offen_sichtbar :
    offeneGezeichnet Blatt.kasten [werAnfang (.blatt .weiterPartner)] = true ∧ offeneGezeichnet Blatt.kasten [partnerFrage] = true ∧ offeneGezeichnet Blatt.kasten [familieBaum] = true ∧ offeneGezeichnet BlattA.kasten [antragBaum] = true := by
  decide +kernel

theorem ht_verlinkt : alleKnotenVerlinkt werDiagramm = true ∧ alleKnotenVerlinkt partnerDiagramm = true ∧ alleKnotenVerlinkt familieDiagramm = true ∧ alleKnotenVerlinkt antragDiagramm = true := by
  decide +kernel

theorem ht_wohlgeformt : werDiagramm.Wohlgeformt ∧ partnerDiagramm.Wohlgeformt ∧ familieDiagramm.Wohlgeformt ∧ antragDiagramm.Wohlgeformt := by decide +kernel

/-- **Satz:** Von jedem Kasten führt zu jeder Antwort höchstens ein Pfeil. -/
theorem ht_pfeile_eindeutig :
    (werDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (partnerDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (familieDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧
    (antragDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup := by
  decide +kernel

/-! ## Festgehaltene Pfade

Die Proben variieren die Antworten; die beiden Sätze halten fest, welcher Kasten herauskommt und welche Pfeile gezeichnet werden.
Texte und Verweisziele (`nor`, URL) der Kästen hält kein Satz fest: Ein vertauschter Verweis ändert keinen Pfad. -/

def proben : List Lage := [Wer.partner, .geschieden, .kind, .elternGeschwister, .andere, .unklar].flatMap fun p =>
  (lage p :: [[Wertung.ja, .nein, .offen].map fun w => { lage p with ausschluss := w },
      [Wertung.ja, .nein, .offen].map fun w => { lage p with erhoeht := w },
      [Wertung.ja, .nein, .offen].map fun w => { lage p with unterhalt := w },
      [Wertung.ja, .nein, .offen].map fun w => { lage p with unter18 := w },
      [Wertung.ja, .nein, .offen].map fun w => { lage p with weiter := w },
      [Wertung.ja, .nein, .offen].map fun w => { lage p with abhaengig := w }].flatten)
def probenA : List LageA := [Wertung.ja, .nein, .offen].flatMap fun a => [Wertung.ja, .nein, .offen].map fun b => ⟨a, b⟩

/-- **Satz:** Jede Probe endet in dem hier genannten Kasten. -/
theorem ht_proben :
    (proben.map fun l => auswerten l werBaum) = [.p20, .pNein, .p20, .nachfragen, .p40, .p20, .nachfragen, .p20, .p20, .p20, .p20, .p20, .p20, .p20, .p20, .p20, .p20, .p20, .p20,
       .geschieden, .geschieden, .geschieden, .geschieden, .geschieden, .geschieden, .geschieden, .geschieden, .geschiedenNein,
       .nachfragen, .geschieden, .geschieden, .geschieden, .geschieden, .geschieden, .geschieden, .geschieden, .geschieden, .geschieden,
       .weiter, .weiter, .weiter, .weiter, .weiter, .weiter, .weiter, .weiter, .weiter, .weiter, .weiter, .weiter, .weiter, .weiter,
       .weiter, .weiter, .weiter, .weiter, .weiter, .weiter, .weiter, .weiter, .weiter, .weiter, .weiter, .weiter, .weiter, .weiter,
       .weiter, .weiter, .weiter, .weiter, .weiter, .weiter, .weiter, .weiter, .weiter, .weiter, .andere, .andere, .andere, .andere,
       .andere, .andere, .andere, .andere, .andere, .andere, .andere, .andere, .andere, .andere, .andere, .andere, .andere, .andere,
       .andere, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen,
       .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen] ∧
    (proben.map fun l => auswerten l familieBaum) = [.nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen,
       .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen,
       .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen,
       .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .waise, .waise, .waise,
       .waise, .waise, .waise, .waise, .waise, .waise, .waise, .waise, .waiseAntrag, .nachfragen, .waise, .waise, .waise, .waise, .waise,
       .waise, .eltern, .eltern, .eltern, .eltern, .eltern, .eltern, .eltern, .eltern, .eltern, .eltern, .eltern, .eltern, .eltern,
       .eltern, .eltern, .eltern, .eltern, .elternNein, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen,
       .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen,
       .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen,
       .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen, .nachfragen,
       .nachfragen, .nachfragen, .nachfragen] ∧
    (probenA.map fun l => auswerten l antragBaum) = [.abTod, .abTod, .abTod, .abMeldung, .abAntrag, .offen, .offen, .offen, .offen] := by
  decide +kernel

/-- **Satz:** Die Pfeile der Bilder, je Ausgang, Antwort und Ziel. -/
theorem ht_kanten :
    (werDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung ++ "|" ++ k.nach) = ["wer|verheiratet\noder ein-\ngetragene\nPartner|partner", "wer|geschieden|unt", "unt|ja|gesch", "unt|nein|gesch-nein", "wer|Kind, Eltern,\nGroßeltern,\nGeschwister|familie", "wer|Lebens-\ngefährte,\nandere|andere", "wer|weiß nicht|offen"] ∧
    (partnerDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung ++ "|" ++ k.nach) = ["aus|ja|p-nein", "aus|nein|alt", "alt|ja|p40", "alt|nein|p20", "aus|unklar|offen"] ∧
    (familieDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung ++ "|" ++ k.nach) = ["familie|Kind|u18", "u18|ja|waise", "u18|nein|weiter", "weiter|ja|waise-antrag", "weiter|nein|waise-nein",
       "familie|Eltern,\nGroßeltern,\nGeschwister|abh", "abh|ja|eltern", "abh|nein|eltern-nein", "familie|weiß nicht|offen"] ∧
    (antragDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung ++ "|" ++ k.nach) = ["zwei|ja|ab-tod", "zwei|nein|meld", "meld|ja|ab-meldung", "meld|nein|ab-antrag", "zwei|unklar|a-offen"] := by
  decide +kernel

end AustrianLawLean.ASVG.DiagrammHinterbliebene
