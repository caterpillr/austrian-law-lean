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
open AustrianLawLean.MRG.DiagrammKuendigung (nurJa sicherNein)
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
  /-- Bild 2: Finanzierungs- oder Grundkostenbeitrag einer gemeinnützigen Bauvereinigung (§ 27 Abs 2 lit a)? -/
  beitrag : Wertung := .offen
  /-- Bild 3: Heute. -/
  heute : Datum := ⟨2026, 12, 29⟩

/-- Ausgangslage der Sätze: alles offen, Zahltag unbekannt. -/
def basis : Lage := { zahltag := none }

private def rechtzeitig (l : Lage) : Bool :=
  match l.zahltag with
  | some z => !rueckforderungVerjaehrt27 z l.heute
  | none => false

/-! ## Erstes Bild: Darf man das verlangen? -/

inductive BlattV where
  | moebel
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
  | beitrag
  deriving DecidableEq, Repr

/-- Bild 1b: Möbel und Einbauten, wenn das Verbot gilt. -/
def moebelBaum : Baum Lage BlattV :=
  nurJa "m" "Sollen Sie für Möbel, Küche\noder Einbauten zahlen, die Sie\nübernehmen?" (fun l => l.zweck = .einrichtung) "NOR40021888" (linkA `verbotenerBetrag)
      (nurJa "w" "Ist der Betrag sicher\nhöchstens so hoch wie der\nheutige Zeitwert dieser Dinge?" (fun l => l.wertGedeckt = .ja) "NOR40021888" (linkA `zulaessigerBetrag) (.blatt .einrichtungErlaubt)
        (nurJa "w-n" "Sind die Dinge sicher deutlich\nweniger wert als verlangt?" (fun l => l.wertGedeckt = .nein) "NOR40021888" (linkA `zulaessigerBetrag) (.blatt .einrichtungZuviel) (.blatt .einrichtungOffen)))
      (.blatt .weiter)

/-- Das erste Teilbild; `zweiter` steht an der Stelle des zweiten. -/
def erlaubtKern (zweiter : Baum Lage BlattV) : Baum Lage BlattV :=
  nurJa "gilt" "Gilt das Mietrechtsgesetz\nvoll, oder ist es eine\ngemeinnützige Wohnung? (siehe\nMiethöhe, Bild 1)" (fun l => l.gilt = .ja) "NOR40021888" linkG
    zweiter
    (nurJa "gilt-n" "Sicher Neubau-Teilbereich oder\nAusnahme vom Mietrecht?" (fun l => l.gilt = .nein) "NOR40021888" linkG (.blatt .nichtGilt) (.blatt .giltOffen))

/-- Der ganze Baum, den die Sätze auswerten. -/
def erlaubtBaum : Baum Lage BlattV := erlaubtKern moebelBaum

/-- Das Bild: an der Stelle des zweiten Teils steht ein Verweis. -/
def erlaubtBildBaum : Baum Lage BlattV := erlaubtKern (.blatt .moebel)

def weitereBaum : Baum Lage BlattV :=
  sicherNein "fb" "Ist es der Finanzierungs- oder\nGrundkostenbeitrag einer\ngemeinnützigen Bauvereinigung?" Lage.beitrag "NOR40021888" (linkA `verbotenerBetrag)
  (nurJa "a" "Zahlen Sie dafür, dass der\nVormieter auszieht oder dass\nSie die Wohnung bekommen?" (fun l => l.zweck = .weichen) "NOR40021888" (linkA `verbotenerBetrag)
    (nurJa "u" "Sind es sicher nur die echten\nUmzugskosten oder der Ersatz,\nden der Vermieter dem\nVormieter schuldet?" (fun l => l.nurUmzug = .ja) "NOR40021888" (linkA `verbotenerBetrag) (.blatt .umzug) (.blatt .weichen))
    (nurJa "v" "Soll der Vermieter dafür auf\neinen Kündigungsgrund\nverzichten?" (fun l => l.zweck = .verzicht) "NOR40021888" (linkA `verzichtAusnahme) (.blatt .verzicht)
      (nurJa "p" "Ist es eine Provision für die\nVermittlung der Wohnung?" (fun l => l.zweck = .makler) "NOR40021888" (linkA `verbotenerBetrag) (.blatt .makler)
        (nurJa "s" "Geht es um eine andere Zahlung\nrund um den Vertrag?" (fun l => l.zweck = .sonst) "NOR40021888" (linkA `verbotenerBetrag) (.blatt .sonst) (.blatt .unklar)))))
  (.blatt .beitrag)

def BlattV.kasten : BlattV → Kasten
  | .moebel => ⟨"n-moebel", "Weiter mit Bild 1b: Möbel\nund Einbauten.", .ende, "NOR40021888", linkA `verbotenerBetrag⟩
  | .nichtGilt => ⟨"n-nicht", "Offen: Das Ablöseverbot gilt\nhier nicht. Eine krass\nüberhöhte Zahlung kann\nanfechtbar sein. Die\nMaklerregel gilt auch hier:\nZahlen muss meist nur, wer den\nMakler zuerst beauftragt hat.\nPrüfen lassen.", .ende, "NOR40021888", linkG⟩
  | .giltOffen => ⟨"n-goffen", "Offen: Klären Sie zuerst, ob\ndas Mietrechtsgesetz voll gilt\n(Miethöhe, Bild 1). Lassen Sie\nsich die Zahlung bis dahin\nquittieren.", .ende, "NOR40021888", linkG⟩
  | .einrichtungErlaubt => ⟨"n-erlaubt", "Erlaubt bis zum Zeitwert.\nVerlangen Sie eine Liste der\nSachen und eine Quittung.\nZahlen Sie nichts für\nEinbauten, die Sie nicht\nbekommen.", .ende, "NOR40021888", linkA `zulaessigerBetrag⟩
  | .einrichtungZuviel => ⟨"n-zuviel", "Der Teil über dem Zeitwert ist\nverboten. Zahlen Sie ihn\ntrotzdem, weil Sie sonst die\nWohnung verlieren, können Sie\nihn zurückverlangen. Quittung\nsichern (Bild 3).", .ende, "NOR40021888", linkA `verbotenerBetrag⟩
  | .einrichtungOffen => ⟨"n-eoffen", "Offen: Der Zeitwert\nentscheidet. Machen Sie Fotos\nund fragen Sie einen\nSachkundigen. Quittung mit\nListe sichern (Bild 3).", .ende, "NOR40021888", linkA `zulaessigerBetrag⟩
  | .umzug => ⟨"n-umzug", "Das ist nicht verboten: Echte\nUmzugskosten und der Ersatz\nfür bestimmte Aufwendungen\ndürfen verlangt werden. Lassen\nSie sich Belege zeigen.", .ende, "NOR40021888", linkA `verbotenerBetrag⟩
  | .weichen => ⟨"n-weichen", "Verboten, soweit keine\ngleichwertige Leistung dafür\nkommt. Müssen Sie dennoch\nzahlen: Quittung sichern und\nzurückfordern (Bild 3).", .ende, "NOR40021888", linkA `verbotenerBetrag⟩
  | .verzicht => ⟨"n-verzicht", "Offen: Grundsätzlich verboten.\nNur bei wenigen\nKündigungsgründen und gleich\nbeim Vertragsabschluss ist\neine begrenzte Zahlung\nmöglich. Vorher prüfen lassen.", .ende, "NOR40021888", linkA `verzichtAusnahme⟩
  | .makler => ⟨"n-makler", "Offen: Seit Juli 2023 zahlt\nmeist, wer den Makler zuerst\nbeauftragt hat, oft der\nVermieter. Eine offenbar\nüberhöhte Provision ist\nverboten. Vertrag mit dem\nMakler prüfen lassen.", .ende, "NOR40251274", linkA `verbotenerBetrag⟩
  | .sonst => ⟨"n-sonst", "Offen: Verboten sind auch\nZahlungen ohne gleichwertige\nGegenleistung (etwa eine\n„Bearbeitungsgebühr“) und\nsittenwidrige ohne\nZusammenhang mit dem\nMietvertrag. Eine angemessene\nKaution ist erlaubt. Prüfen\nlassen.", .ende, "NOR40021888", linkA `verbotenerBetrag⟩
  | .beitrag => ⟨"n-beitrag", "Offen: Der Beitrag einer\ngemeinnützigen Bauvereinigung\nist erlaubt, soweit er dem\nGesetz entspricht. Wirkt er zu\nhoch, lassen Sie ihn prüfen.", .ende, "NOR40021888", linkA `verbotenerBetrag⟩
  | .unklar => ⟨"n-unklar", "Offen: Lassen Sie sich\nschriftlich sagen, wofür Sie\nzahlen sollen. Ohne den Zweck\nist nichts entschieden.", .ende, "NOR40021888", linkA `verbotenerBetrag⟩
  | .weiter => ⟨"n-weiter", "Nicht für Möbel: Weiter mit\nBild 2.", .ende, "NOR40021888", linkA `verbotenerBetrag⟩

/-! ## Zweites Bild: Zurückfordern -/

inductive BlattR where
  | noch
  | unterschrift
  | rechtzeitig
  | spaet
  deriving DecidableEq, Repr

def rueckBaum : Baum Lage BlattR :=
  nurJa "g" "Haben Sie schon bezahlt?" (fun l => l.gezahlt = .ja) "NOR40021888" (linkA `verbotenerBetrag)
    (nurJa "u" "Haben Sie danach etwas\nunterschrieben, das auf die\nRückzahlung verzichtet oder\ndie Schuld anerkennt?" (fun l => l.unterschrieben = .ja) "NOR40021888" (linkA `verbotenerBetrag) (.blatt .unterschrift)
      (nurJa "z" "Liegt die Zahlung sicher noch\nkeine zehn Jahre zurück?" (fun l => rechtzeitig l) "NOR40021888" (linkA `rueckforderungVerjaehrt27) (.blatt .rechtzeitig) (.blatt .spaet)))
    (.blatt .noch)

def BlattR.kasten : BlattR → Kasten
  | .noch => ⟨"r-noch", "Offen: Verzichten Sie im\nVoraus auf nichts, ein solcher\nVerzicht gilt nicht. Verlangen\nSie für jede Zahlung eine\nQuittung mit Zweck.", .ende, "NOR40021888", linkA `verbotenerBetrag⟩
  | .unterschrift => ⟨"r-unter", "Offen: Ein Verzicht nach dem\nEinzug kann wirken, wenn keine\nZwangslage mehr bestand. Das\nmuss die Gegenseite beweisen.\nPrüfen lassen, bevor Sie\naufgeben.", .ende, "NOR40021888", linkA `verbotenerBetrag⟩
  | .rechtzeitig => ⟨"r-recht", "Noch rechtzeitig: Antrag bei\nder Schlichtungsstelle Ihrer\nGemeinde, sonst beim\nBezirksgericht, gegen den, der\ndas Geld bekommen hat. Mit\nZinsen (die Zinsen nur für\ndrei Jahre).", .ende, "NOR40021888", linkA `rueckforderungVerjaehrt27⟩
  | .spaet => ⟨"r-spaet", "Offen: Nach zehn Jahren ab der\nZahlung ist der Anspruch meist\nverjährt. Lief ein Verfahren\noder wurde die Frist\nangehalten, kann es anders\nsein. Datum der Zahlung\nprüfen.", .ende, "NOR40021888", linkA `rueckforderungVerjaehrt27⟩

def erlaubtDiagramm : Diagramm := zeichnen "Ablöse: gilt das Verbot?" BlattV.kasten erlaubtBildBaum
def moebelDiagramm : Diagramm := zeichnen "Ablöse für Möbel und Einbauten" BlattV.kasten moebelBaum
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
  · rw [ite_eq_left (h.mpr hw)]; simp [basis, auswerten, erlaubtBaum, erlaubtKern, moebelBaum, nurJa, hw]
  · rw [ite_eq_right (fun hn => hw (h.mp hn))]; simp [basis, auswerten, erlaubtBaum, erlaubtKern, moebelBaum, nurJa, hw]

/-- **Befund:** Bei Zahlung und ohne nachträgliche Unterschrift sagt das zweite Bild ‚rechtzeitig‘ genau dann, wenn das Modell die Verjährung verneint. -/
theorem frist_wie_modell (z heute : Datum) :
    auswerten ({ basis with gezahlt := .ja, zahltag := some z, heute := heute } : Lage) rueckBaum =
      if rueckforderungVerjaehrt27 z heute then BlattR.spaet else BlattR.rechtzeitig := by
  cases h : rueckforderungVerjaehrt27 z heute <;> simp [basis, auswerten, rueckBaum, nurJa, rechtzeitig, h]

/-- **Befund:** Die Teilung in zwei Bilder ändert kein Ergebnis: Wo das erste auf das zweite verweist, liefert dieses dasselbe wie der ganze Baum. -/
theorem erlaubt_geteilt (l : Lage) :
    auswerten l erlaubtBaum = (match auswerten l erlaubtBildBaum with
      | .moebel => auswerten l moebelBaum
      | b => b) := by
  cases h0 : l.gilt <;>
    simp [erlaubtBaum, erlaubtBildBaum, erlaubtKern, nurJa, auswerten, h0]

/-- **Befund:** Jedes Blatt beider Bäume ist erreichbar. -/
theorem abloese_jedes_blatt :
    [({ basis with gilt := .nein } : Lage), basis, { basis with gilt := .ja, zweck := .einrichtung, wertGedeckt := .ja }, { basis with gilt := .ja, zweck := .einrichtung, wertGedeckt := .nein },
      { basis with gilt := .ja, zweck := .einrichtung }, { basis with gilt := .ja }].map (auswerten · erlaubtBaum) =
      [.nichtGilt, .giltOffen, .einrichtungErlaubt, .einrichtungZuviel, .einrichtungOffen, .weiter] ∧
    [({ basis with beitrag := .nein, zweck := .weichen, nurUmzug := .ja } : Lage), { basis with beitrag := .nein, zweck := .weichen }, { basis with beitrag := .nein, zweck := .verzicht }, { basis with beitrag := .nein, zweck := .makler }, { basis with beitrag := .nein, zweck := .sonst }, { basis with beitrag := .nein }, basis].map (auswerten · weitereBaum) =
      [.umzug, .weichen, .verzicht, .makler, .sonst, .unklar, .beitrag] ∧
    [(basis : Lage), { basis with gezahlt := .ja, unterschrieben := .ja }, { basis with gezahlt := .ja, zahltag := some ⟨2026, 1, 2⟩ }, { basis with gezahlt := .ja, zahltag := some ⟨2010, 1, 2⟩ }].map (auswerten · rueckBaum) =
      [.noch, .unterschrift, .rechtzeitig, .spaet] := by
  decide

theorem abloese_anfang :
    (erlaubtDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["gilt"] ∧
    (moebelDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["m"] ∧
    (weitereDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["fb"] ∧
    (rueckDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["g"] := by decide +kernel

/-- **Satz:** Jeder ‚offen‘-Kasten ist gezeichnet. -/
theorem abloese_offen_sichtbar :
    offeneGezeichnet BlattV.kasten [erlaubtBildBaum] = true ∧ offeneGezeichnet BlattV.kasten [moebelBaum] = true ∧ offeneGezeichnet BlattV.kasten [weitereBaum] = true ∧ offeneGezeichnet BlattR.kasten [rueckBaum] = true := by decide +kernel

theorem abloese_verlinkt : alleKnotenVerlinkt erlaubtDiagramm = true ∧ alleKnotenVerlinkt moebelDiagramm = true ∧ alleKnotenVerlinkt weitereDiagramm = true ∧ alleKnotenVerlinkt rueckDiagramm = true := by decide +kernel

theorem abloese_wohlgeformt : erlaubtDiagramm.Wohlgeformt ∧ moebelDiagramm.Wohlgeformt ∧ weitereDiagramm.Wohlgeformt ∧ rueckDiagramm.Wohlgeformt := by decide +kernel

/-- **Satz:** Von jedem Kasten führt zu jeder Antwort höchstens ein Pfeil. -/
theorem abloese_pfeile_eindeutig :
    (erlaubtDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (moebelDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (weitereDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (rueckDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup := by
  decide +kernel

/-- **Befund:** Ohne bekannten Zahltag sagt das Bild nicht ‚rechtzeitig‘. -/
theorem zahltag_unbekannt :
    auswerten ({ basis with gezahlt := .ja } : Lage) rueckBaum = .spaet := by decide

end AustrianLawLean.MRG.DiagrammAbloese
