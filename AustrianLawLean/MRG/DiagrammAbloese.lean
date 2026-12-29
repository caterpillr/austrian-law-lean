import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.MRG.Abloese
import AustrianLawLean.MRG.Anwendungsbereich
import AustrianLawLean.MRG.DiagrammKuendigung

/-!
# Entscheidungsbaum ‚Ablöse verlangt: erlaubt oder verboten, und bis wann zurückfordern?‘

Drei Bilder: (1) Möbelablöse, (2) Vormieter und andere Zahlungen: ob die verlangte Zahlung nach § 27 Abs 1 MRG (`NOR40021888`) verboten ist; (3) Rückforderung nach § 27 Abs 3 MRG. Stand 29. Dezember 2026.
Die Regeln kommen aus `MRG.Abloese` und `MRG.Anwendungsbereich`. § 27 gilt im Voll- und bei gemeinnützigen Wohnungen (§ 20 WGG), nicht im Teilbereich.

## Befunde

* **Befund:** Bei Möbelablöse folgt das Bild dem Modell: bis zum Gegenwert erlaubt, darüber verboten (`abloese_wie_modell`).
* **Befund:** Die Rückforderung einer verbotenen Ablöse verjährt nach zehn Jahren ab der Zahlung (`frist_wie_modell`).

## Spannungen

* **Verzicht nach dem Einzug.** Im Voraus ist ein Verzicht unwirksam (§ 27 Abs 3 Satz 2). Nach Wegfall der Zwangslage kann man nachträglich verzichten (OGH RS0032360, RS0034044);
  wer sich darauf beruft, muss die Umstände beweisen (RS0118822). Der Baum sagt deshalb ‚offen‘, wenn etwas unterschrieben wurde.

## Zweifel

* Ob eine Zahlung für die Vermittlung offenbar übermäßig oder sonst sittenwidrig ist, sind Wertungen; der Baum sagt ‚offen‘.
* Die Zinsen: § 27 Abs 3 gewährt gesetzliche Zinsen; nach OGH RS0122424 verjähren sie in drei Jahren. Das Bild nennt nur die Kapitalfrist.

## Nicht modelliert

* Kaution (eigene Regeln, § 16b MRG), Mietzinsvorauszahlungen, Zahlungen bei Auftragsvergabe (Z 4) und die Verwaltungsstrafe im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Ablöse als Entscheidungsbaum (§ 27 MRG) | `abloese_wie_modell`, `frist_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.MRG.DiagrammAbloese

open Grundlagen (Datum)
open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open AustrianLawLean.MRG.DiagrammKuendigung (nurJa)
open AustrianLawLean.MRG.Abloese (Art Vereinbarung verboten rueckforderungVerjaehrt27)

def linkA (n : Lean.Name) : String := docs `AustrianLawLean.MRG.Abloese (`AustrianLawLean.MRG.Abloese ++ n)
def linkG : String := docs `AustrianLawLean.MRG.Anwendungsbereich `AustrianLawLean.MRG.Anwendungsbereich.gilt

/-- Wofür bezahlt werden soll. -/
inductive Zweck where
  | einrichtung
  | weichen
  | verzicht
  | makler
  | sonst
  | unklar
  deriving DecidableEq, Repr

/-- Lage zu beiden Bildern; alles darf unbekannt sein. -/
structure Lage where
  /-- Voll- oder gemeinnützige Wohnung (§ 27 gilt)? -/
  gilt : Wertung := .offen
  zweck : Zweck := .unklar
  /-- Einrichtung: höchstens so viel wert wie verlangt? -/
  wertGedeckt : Wertung := .offen
  /-- Nur echte Umzugskosten oder ersetzbarer Aufwand des Vormieters? -/
  nurUmzug : Wertung := .offen
  /-- Bild 2: Schon gezahlt? -/
  gezahlt : Wertung := .offen
  /-- Bild 2: Nachträglich etwas unterschrieben (Verzicht, Anerkenntnis)? -/
  unterschrieben : Wertung := .offen
  /-- Bild 2: Datum der Zahlung. -/
  zahltag : Option Datum
  /-- Bild 2: Heute. -/
  heute : Datum := ⟨2026, 12, 29⟩

/-- Ausgangslage der Sätze: alles offen, Zahltag unbekannt. -/
def basis : Lage := { zahltag := none }

private def rechtzeitig (l : Lage) : Bool :=
  match l.zahltag with
  | some z => !rueckforderungVerjaehrt27 z l.heute
  | none => false

/-! ## Erstes Bild: Darf man das verlangen? -/

inductive BlattV where
  | nichtGilt
  | giltOffen
  | einrichtungErlaubt
  | einrichtungZuviel
  | einrichtungOffen
  | umzug
  | weichen
  | verzicht
  | makler
  | sonst
  | unklar
  | weiter
  deriving DecidableEq, Repr

def erlaubtBaum : Baum Lage BlattV :=
  nurJa "gilt" "Gilt das Mietrechtsgesetz voll, oder\nist es eine gemeinnützige Wohnung?\n(siehe Miethöhe, Bild 1)" (fun l => l.gilt = .ja) "NOR40021888" linkG
    (nurJa "m" "Sollen Sie für Möbel, Küche oder\nEinbauten zahlen, die Sie übernehmen?" (fun l => l.zweck = .einrichtung) "NOR40021888" (linkA `verbotenerBetrag)
      (nurJa "w" "Ist der Betrag sicher höchstens so hoch\nwie der heutige Zeitwert dieser Dinge?" (fun l => l.wertGedeckt = .ja) "NOR40021888" (linkA `zulaessigerBetrag) (.blatt .einrichtungErlaubt)
        (nurJa "w-n" "Sind die Dinge sicher deutlich\nweniger wert als verlangt?" (fun l => l.wertGedeckt = .nein) "NOR40021888" (linkA `zulaessigerBetrag) (.blatt .einrichtungZuviel) (.blatt .einrichtungOffen)))
      (.blatt .weiter))
    (nurJa "gilt-n" "Sicher Neubau-Teilbereich oder\nAusnahme vom Mietrecht?" (fun l => l.gilt = .nein) "NOR40021888" linkG (.blatt .nichtGilt) (.blatt .giltOffen))

def weitereBaum : Baum Lage BlattV :=
  nurJa "a" "Zahlen Sie dafür, dass der Vormieter\nauszieht oder dass Sie die Wohnung\nbekommen?" (fun l => l.zweck = .weichen) "NOR40021888" (linkA `verbotenerBetrag)
    (nurJa "u" "Sind es sicher nur die echten Umzugs-\nkosten oder der Ersatz, den der\nVermieter dem Vormieter schuldet?" (fun l => l.nurUmzug = .ja) "NOR40021888" (linkA `verbotenerBetrag) (.blatt .umzug) (.blatt .weichen))
    (nurJa "v" "Soll der Vermieter dafür auf einen\nKündigungsgrund verzichten?" (fun l => l.zweck = .verzicht) "NOR40021888" (linkA `verzichtAusnahme) (.blatt .verzicht)
      (nurJa "p" "Ist es eine Provision für die\nVermittlung der Wohnung?" (fun l => l.zweck = .makler) "NOR40021888" (linkA `verbotenerBetrag) (.blatt .makler)
        (nurJa "s" "Geht es um eine andere Zahlung\nrund um den Vertrag?" (fun l => l.zweck = .sonst) "NOR40021888" (linkA `verbotenerBetrag) (.blatt .sonst) (.blatt .unklar))))

def BlattV.kasten : BlattV → Kasten
  | .nichtGilt => ⟨"n-nicht", "Offen: Das Ablöseverbot des Miet-\nrechtsgesetzes gilt hier nicht. Eine\nkrass überhöhte Zahlung kann trotzdem\nanfechtbar sein. Prüfen lassen.", .ende, "NOR40021888", linkG⟩
  | .giltOffen => ⟨"n-goffen", "Offen: Klären Sie zuerst, ob das\nMietrechtsgesetz voll gilt (Miethöhe,\nBild 1). Lassen Sie sich die Zahlung\nbis dahin quittieren.", .ende, "NOR40021888", linkG⟩
  | .einrichtungErlaubt => ⟨"n-erlaubt", "Erlaubt bis zum Zeitwert. Verlangen\nSie eine Liste der Sachen und eine\nQuittung. Zahlen Sie nichts für\nEinbauten, die Sie nicht bekommen.", .ende, "NOR40021888", linkA `zulaessigerBetrag⟩
  | .einrichtungZuviel => ⟨"n-zuviel", "Der Teil über dem Zeitwert ist\nverboten. Zahlen Sie ihn trotzdem,\nweil Sie sonst die Wohnung verlieren,\nkönnen Sie ihn zurückverlangen.\nQuittung sichern (Bild 3).", .ende, "NOR40021888", linkA `verbotenerBetrag⟩
  | .einrichtungOffen => ⟨"n-eoffen", "Offen: Der Zeitwert entscheidet.\nMachen Sie Fotos und fragen Sie einen\nSachkundigen. Quittung mit Liste\nsichern (Bild 3).", .ende, "NOR40021888", linkA `zulaessigerBetrag⟩
  | .umzug => ⟨"n-umzug", "Das ist nicht verboten: Echte Umzugs-\nkosten und der Ersatz für bestimmte\nAufwendungen dürfen verlangt werden.\nLassen Sie sich Belege zeigen.", .ende, "NOR40021888", linkA `verbotenerBetrag⟩
  | .weichen => ⟨"n-weichen", "Verboten, soweit keine gleichwertige\nLeistung dafür kommt. Müssen Sie\ndennoch zahlen: Quittung sichern und\nzurückfordern (Bild 3).", .ende, "NOR40021888", linkA `verbotenerBetrag⟩
  | .verzicht => ⟨"n-verzicht", "Offen: Grundsätzlich verboten. Nur\nbei wenigen Kündigungsgründen und\ngleich beim Vertragsabschluss ist eine\nbegrenzte Zahlung möglich. Vorher\nprüfen lassen.", .ende, "NOR40021888", linkA `verzichtAusnahme⟩
  | .makler => ⟨"n-makler", "Offen: Seit Juli 2023 zahlt meist, wer\nden Makler zuerst beauftragt hat, oft\nder Vermieter. Eine offenbar über-\nhöhte Provision ist verboten. Vertrag\nmit dem Makler prüfen lassen.", .ende, "NOR40251274", linkA `verbotenerBetrag⟩
  | .sonst => ⟨"n-sonst", "Offen: Zahlungen, die mit dem Miet-\nvertrag nicht unmittelbar zusammen-\nhängen und sittenwidrig sind, sind\nverboten. Eine angemessene Kaution\nist etwas anderes. Prüfen lassen.", .ende, "NOR40021888", linkA `verbotenerBetrag⟩
  | .unklar => ⟨"n-unklar", "Offen: Lassen Sie sich schriftlich\nsagen, wofür Sie zahlen sollen. Ohne\nden Zweck ist nichts entschieden.", .ende, "NOR40021888", linkA `verbotenerBetrag⟩
  | .weiter => ⟨"n-weiter", "Nicht für Möbel: Weiter im zweiten\nBild.", .ende, "NOR40021888", linkA `verbotenerBetrag⟩

/-! ## Zweites Bild: Zurückfordern -/

inductive BlattR where
  | noch
  | unterschrift
  | rechtzeitig
  | spaet
  deriving DecidableEq, Repr

def rueckBaum : Baum Lage BlattR :=
  nurJa "g" "Haben Sie schon bezahlt?" (fun l => l.gezahlt = .ja) "NOR40021888" (linkA `verbotenerBetrag)
    (nurJa "u" "Haben Sie danach etwas unterschrieben,\ndas auf die Rückzahlung verzichtet\noder die Schuld anerkennt?" (fun l => l.unterschrieben = .ja) "NOR40021888" (linkA `verbotenerBetrag) (.blatt .unterschrift)
      (nurJa "z" "Liegt die Zahlung sicher noch keine\nzehn Jahre zurück?" (fun l => rechtzeitig l) "NOR40021888" (linkA `rueckforderungVerjaehrt27) (.blatt .rechtzeitig) (.blatt .spaet)))
    (.blatt .noch)

def BlattR.kasten : BlattR → Kasten
  | .noch => ⟨"r-noch", "Offen: Verzichten Sie im Voraus auf\nnichts, ein solcher Verzicht gilt\nnicht. Verlangen Sie für jede Zahlung\neine Quittung mit Zweck.", .ende, "NOR40021888", linkA `verbotenerBetrag⟩
  | .unterschrift => ⟨"r-unter", "Offen: Ein Verzicht nach dem Einzug\nkann wirken, wenn keine Zwangslage\nmehr bestand. Das muss die Gegenseite\nbeweisen. Prüfen lassen, bevor Sie\naufgeben.", .ende, "NOR40021888", linkA `verbotenerBetrag⟩
  | .rechtzeitig => ⟨"r-recht", "Noch rechtzeitig: Antrag bei der\nSchlichtungsstelle Ihrer Gemeinde,\nsonst beim Bezirksgericht, gegen den,\nder das Geld bekommen hat. Mit Zinsen\n(die Zinsen nur für drei Jahre).", .ende, "NOR40021888", linkA `rueckforderungVerjaehrt27⟩
  | .spaet => ⟨"r-spaet", "Offen: Nach zehn Jahren ab der Zahlung\nist der Anspruch meist verjährt. Lief\nein Verfahren oder wurde die Frist\nangehalten, kann es anders sein.\nDatum der Zahlung prüfen.", .ende, "NOR40021888", linkA `rueckforderungVerjaehrt27⟩

def erlaubtDiagramm : Diagramm := zeichnen "Ablöse für Möbel und Einbauten" BlattV.kasten erlaubtBaum
def weitereDiagramm : Diagramm := zeichnen "Vormieter und andere Zahlungen" BlattV.kasten weitereBaum
def rueckDiagramm : Diagramm := zeichnen "Ablöse bezahlt: bis wann zurückfordern?" BlattR.kasten rueckBaum

/-! ## Sätze -/

/-- **Befund:** Bei Möbelablöse sagt das Bild ‚erlaubt‘ genau dann, wenn das Modell nichts Verbotenes findet, und ‚verboten‘, wenn das Modell
einen Überschuss über den Gegenwert findet (Wertung aus den Beträgen). -/
theorem abloese_wie_modell (leistung wert : Nat) :
    auswerten ({ basis with gilt := .ja, zweck := .einrichtung, wertGedeckt := if leistung ≤ wert then .ja else .nein } : Lage) erlaubtBaum =
      if verboten { art := .uebernahmeAbloese, leistung := leistung, gegenleistung := wert } = .nein then BlattV.einrichtungErlaubt else BlattV.einrichtungZuviel := by
  have h : (verboten { art := .uebernahmeAbloese, leistung := leistung, gegenleistung := wert } = .nein) ↔ leistung ≤ wert := by
    simp only [verboten, AustrianLawLean.MRG.Abloese.verbotenerBetrag, Nat.add_zero, Wertung.ofBool]
    by_cases hb : 0 < leistung - wert
    · simp [hb]; omega
    · simp [hb]; omega
  by_cases hw : leistung ≤ wert
  · rw [ite_eq_left (h.mpr hw)]; simp [basis, auswerten, erlaubtBaum, nurJa, hw]
  · rw [ite_eq_right (fun hn => hw (h.mp hn))]; simp [basis, auswerten, erlaubtBaum, nurJa, hw]

/-- **Befund:** Bei Zahlung und ohne nachträgliche Unterschrift sagt das zweite Bild ‚rechtzeitig‘ genau dann, wenn das Modell die Verjährung verneint. -/
theorem frist_wie_modell (z heute : Datum) :
    auswerten ({ basis with gezahlt := .ja, zahltag := some z, heute := heute } : Lage) rueckBaum =
      if rueckforderungVerjaehrt27 z heute then BlattR.spaet else BlattR.rechtzeitig := by
  cases h : rueckforderungVerjaehrt27 z heute <;> simp [basis, auswerten, rueckBaum, nurJa, rechtzeitig, h]

/-- **Befund:** Jedes Blatt beider Bäume ist erreichbar. -/
theorem abloese_jedes_blatt :
    [({ basis with gilt := .nein } : Lage), basis, { basis with gilt := .ja, zweck := .einrichtung, wertGedeckt := .ja }, { basis with gilt := .ja, zweck := .einrichtung, wertGedeckt := .nein },
      { basis with gilt := .ja, zweck := .einrichtung }, { basis with gilt := .ja }].map (auswerten · erlaubtBaum) =
      [.nichtGilt, .giltOffen, .einrichtungErlaubt, .einrichtungZuviel, .einrichtungOffen, .weiter] ∧
    [({ basis with zweck := .weichen, nurUmzug := .ja } : Lage), { basis with zweck := .weichen }, { basis with zweck := .verzicht }, { basis with zweck := .makler }, { basis with zweck := .sonst }, basis].map (auswerten · weitereBaum) =
      [.umzug, .weichen, .verzicht, .makler, .sonst, .unklar] ∧
    [(basis : Lage), { basis with gezahlt := .ja, unterschrieben := .ja }, { basis with gezahlt := .ja, zahltag := some ⟨2026, 1, 2⟩ }, { basis with gezahlt := .ja, zahltag := some ⟨2010, 1, 2⟩ }].map (auswerten · rueckBaum) =
      [.noch, .unterschrift, .rechtzeitig, .spaet] := by
  decide

theorem abloese_anfang :
    (erlaubtDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["gilt"] ∧
    (weitereDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["a"] ∧
    (rueckDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["g"] := by decide +kernel

/-- **Satz:** Jeder ‚offen‘-Kasten ist gezeichnet. -/
theorem abloese_offen_sichtbar :
    offeneGezeichnet BlattV.kasten [erlaubtBaum] = true ∧ offeneGezeichnet BlattV.kasten [weitereBaum] = true ∧ offeneGezeichnet BlattR.kasten [rueckBaum] = true := by decide +kernel

theorem abloese_verlinkt : alleKnotenVerlinkt erlaubtDiagramm = true ∧ alleKnotenVerlinkt weitereDiagramm = true ∧ alleKnotenVerlinkt rueckDiagramm = true := by decide +kernel

theorem abloese_wohlgeformt : erlaubtDiagramm.Wohlgeformt ∧ weitereDiagramm.Wohlgeformt ∧ rueckDiagramm.Wohlgeformt := by decide +kernel

/-- **Satz:** Von jedem Kasten führt zu jeder Antwort höchstens ein Pfeil. -/
theorem abloese_pfeile_eindeutig :
    (erlaubtDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (weitereDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (rueckDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup := by
  decide +kernel

end AustrianLawLean.MRG.DiagrammAbloese
