import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.VGG.Behelfe
import AustrianLawLean.VGG.Geltungsbereich
import AustrianLawLean.ABGB.Gewaehrleistung
import AustrianLawLean.ABGB.VerjaehrungHemmung
import AustrianLawLean.ABGB.GewaehrleistungFaelle
import AustrianLawLean.KSchG.Herstellerreparatur

/-!
# Entscheidungsbaum ‚Die Ware ist mangelhaft: Reparatur, Preis mindern, Geld zurück, und bis wann?‘

Drei Bilder: (1) Kauf beim Unternehmer, ob es noch Gewährleistung gibt und wer beweisen muss (§§ 10, 11, 28 VGG, `NOR40279639`, `NOR40237872`, `NOR40237889`); (2) was Sie verlangen können (§ 12 VGG, `NOR40279640`);
(3) Kauf zwischen Privaten (§§ 922, 924, 928, 929, 932, 933 ABGB, `NOR40018128`, `NOR40018129`, `NOR12018653`, `NOR12018654`, `NOR40237219`, `NOR40237220`). Stand 29. Dezember 2026.
Die Weichen kommen aus `VGG.Frist`, `VGG.Behelfe`, `VGG.Geltungsbereich`, `ABGB.Gewaehrleistung`, `ABGB.VerjaehrungHemmung` und `ABGB.GewaehrleistungFaelle`; die Vergleichssätze stehen unten.

## Befunde

* **Befund:** Im ersten Jahr wird beim Kauf beim Unternehmer vermutet, dass der Mangel schon da war, beim Privatkauf nur in den ersten sechs Monaten (`mangel_beweis_wie_modell`, `privat_beweis_wie_modell`).
* **Befund:** Ein Verzicht auf Gewährleistung wirkt beim Privatkauf, außer bei einer zugesagten Eigenschaft oder Arglist (dort ‚offen‘) (`privat_verzicht_wie_modell`).

## Zweifel

* Die Frage ‚Frist mehr als drei Monate her‘ übergeht Hemmung und Unterbrechung der Verjährung; der Kasten sagt deshalb ‚wahrscheinlich‘ und nicht ‚verjährt‘.
* Ob Arglist einen ausdrücklichen Verzicht (§ 929) ebenso aufhebt wie den Ausschluss nach § 928, sagt der Wortlaut nicht; der Baum endet dort mit ‚offen‘.
* Die Frist nach einer Reparatur (36 Monate) rechnet `VGG.Frist.fristMonate` nur für Verträge ab 1. Oktober 2026 (§ 29 Abs 4 VGG).

## Nicht modelliert

* Digitale Leistungen allein, laufende digitale Dienste bei Waren (§ 10 Abs 2 VGG), lebende Tiere, Häuser und Wohnungen, Werkverträge, Kauf zwischen Unternehmern, Verträge vor 2022.
* Schadenersatz (§ 933a ABGB), Rückgriff des Händlers, Garantiebedingungen im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Gewährleistung beim Kauf als Entscheidungsbaum (§§ 10 bis 12, 28 VGG; §§ 924, 928, 929, 932, 933 ABGB) | `mangel_gegenstand_wie_modell`, `mangel_beweis_wie_modell`, `behelf_wie_modell`, `privat_beweis_wie_modell`, `privat_verzicht_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.VGG.DiagrammMangel

open Grundlagen (Datum)
open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum

/-- Von wem wurde gekauft? -/
inductive Verkaeufer where
  | unternehmerAnVerbraucher
  | privatAnPrivat
  | anderes
  deriving DecidableEq, Repr

/-- Was wurde gekauft? -/
inductive Sache where
  | ware
  | nurDigital
  | tier
  | unklar
  deriving DecidableEq, Repr

/-- Wann kam der Mangel hervor, ab Übergabe? -/
inductive Zeit where
  | imErstenJahr
  | imZweitenJahr
  | spaeter
  | unklar
  deriving DecidableEq, Repr

/-- Was man über den Kauf weiß; alles darf unbekannt sein. -/
structure Lage where
  verkaeufer : Verkaeufer
  sache : Sache
  vor2022 : Wertung
  mangel : Wertung
  zeit : Zeit
  /-- Gebraucht und wirksam auf ein Jahr verkürzt (§ 10 Abs 4 VGG)? -/
  verkuerzt : Wertung
  /-- Gekauft ab 1. Oktober 2026, schon repariert, Mangel binnen drei Jahren? -/
  repariert : Wertung
  /-- Ist die Gewährleistungsfrist mehr als drei Monate abgelaufen? -/
  verjaehrt : Wertung

/-- Die Ergebnisse des ersten Bildes. -/
inductive Blatt where
  | privatBild
  | anderesGeschaeft
  | digital
  | tier
  | altesRecht
  | keinMangel
  | vermutet
  | beweisen
  | verjaehrtOffen
  | fristVorbei
  | nachfragen
  deriving DecidableEq, Repr

def linkFrist (n : Lean.Name) : String := docs `AustrianLawLean.VGG.Frist (`AustrianLawLean.VGG.Frist ++ n)
def linkGeltung : String := docs `AustrianLawLean.VGG.Geltungsbereich `AustrianLawLean.VGG.Geltungsbereich.anwendung
def linkBehelf : String := docs `AustrianLawLean.VGG.Behelfe `AustrianLawLean.VGG.Behelfe.behelfeW
def linkAbgb (n : Lean.Name) : String := docs `AustrianLawLean.ABGB.Gewaehrleistung (`AustrianLawLean.ABGB.Gewaehrleistung ++ n)
def linkVerj (n : Lean.Name) : String := docs `AustrianLawLean.ABGB.VerjaehrungHemmung (`AustrianLawLean.ABGB.VerjaehrungHemmung ++ n)
def linkFaelle (n : Lean.Name) : String := docs `AustrianLawLean.ABGB.GewaehrleistungFaelle (`AustrianLawLean.ABGB.GewaehrleistungFaelle ++ n)

def fragVerkaeufer : Frage Lage :=
  { id := "von", text := "Wer hat an wen verkauft?", zahl := 3
    antwort := fun i => if i = 0 then "Unternehmen\nan Sie privat" else if i = 1 then "privat\nan privat" else "anderes"
    wert := fun l => match l.verkaeufer with | .unternehmerAnVerbraucher => 0 | .privatAnPrivat => 1 | .anderes => 2
    nor := "NOR40237862", url := linkGeltung }

def fragSache : Frage Lage :=
  { id := "sache", text := "Was haben Sie gekauft?", zahl := 4
    antwort := fun i => if i = 0 then "eine Sache\n(auch mit\nSoftware)" else if i = 1 then "nur App,\nDownload, Abo" else if i = 2 then "ein Tier" else "anderes,\nweiß nicht"
    wert := fun l => match l.sache with | .ware => 0 | .nurDigital => 1 | .tier => 2 | .unklar => 3
    nor := "NOR40237862", url := linkGeltung }

def nachZeit (id : String) (ende : Baum Lage Blatt) : Baum Lage Blatt :=
  .fragen2 id "Ist Ihre Frist schon mehr\nals drei Monate abgelaufen?" Lage.verjaehrt "NOR40237889" (linkFrist `verjaehrungEnde) .nachfragen
    (.blatt .verjaehrtOffen) ende

def zeitFrage : Baum Lage Blatt :=
  .frage { id := "zeit", text := "Wann ist der Mangel aufgetreten,\ngerechnet ab der Übergabe?", zahl := 4
           antwort := fun i => if i = 0 then "bis 12\nMonate" else if i = 1 then "13 bis 24\nMonate" else if i = 2 then "später" else "weiß nicht"
           wert := fun l => match l.zeit with | .imErstenJahr => 0 | .imZweitenJahr => 1 | .spaeter => 2 | .unklar => 3
           nor := "NOR40237872", url := linkFrist `beweislage } fun i =>
    match i with
    | ⟨0, _⟩ => nachZeit "alt-a" (.blatt .vermutet)
    | ⟨1, _⟩ => .fragen2 "kurz" "Gebraucht gekauft und einzeln\nausgehandelt: nur ein Jahr Frist?\n(Beim Auto nur, wenn älter als\nein Jahr ab Erstzulassung.)" Lage.verkuerzt "NOR40279639" (linkFrist `verkuerzungWirksam) .nachfragen
        (.blatt .fristVorbei) (nachZeit "alt-b" (.blatt .beweisen))
    | ⟨2, _⟩ => .fragen2 "rep" "Gekauft ab 1. Oktober 2026,\nschon einmal repariert, und der\nMangel kam binnen drei Jahren?" Lage.repariert "NOR40279639" (linkFrist `fristMonate) .nachfragen
        (nachZeit "alt-c" (.blatt .beweisen)) (.blatt .fristVorbei)
    | ⟨_, _⟩ => .blatt .nachfragen

def fristBaum : Baum Lage Blatt :=
  .frage fragVerkaeufer fun i =>
    match i with
    | ⟨0, _⟩ => .frage fragSache fun j =>
        match j with
        | ⟨0, _⟩ => .fragen2 "alt2022" "Haben Sie vor dem\n1. Jänner 2022 gekauft?" Lage.vor2022 "NOR40018128" (linkAbgb `regelwerk) .nachfragen
            (.blatt .altesRecht)
            (.fragen2 "mangel" "Fehlt der Sache etwas, das\nvereinbart oder üblich ist?" Lage.mangel "NOR40237870" (docs `AustrianLawLean.VGG.Mangel `AustrianLawLean.VGG.Mangel.befund) .nachfragen
              zeitFrage (.blatt .keinMangel))
        | ⟨1, _⟩ => .blatt .digital
        | ⟨2, _⟩ => .blatt .tier
        | ⟨_, _⟩ => .blatt .nachfragen
    | ⟨1, _⟩ => .blatt .privatBild
    | ⟨_, _⟩ => .blatt .anderesGeschaeft

def Blatt.kasten : Blatt → Kasten
  | .privatBild => ⟨"privat", "Siehe das dritte Bild:\nKauf zwischen Privaten.", .ende, "NOR40018128", linkAbgb `regelwerk⟩
  | .anderesGeschaeft => ⟨"anderes", "Offen: Das Bild gilt nicht. Zwischen\nUnternehmen gelten andere Regeln und\nkurze Rügefristen. Fragen Sie rasch\nIhre Kammer oder einen Anwalt.", .ende, "NOR40237862", linkGeltung⟩
  | .digital => ⟨"digital", "Offen: Für App, Download und Abo\ngilt ein eigener Abschnitt. Melden\nSie den Fehler sofort schriftlich.\nBeratung: Arbeiterkammer.", .ende, "NOR40237877", linkGeltung⟩
  | .tier => ⟨"tier", "Offen: Für Tiere gelten eigene\nRegeln mit sehr kurzen Fristen.\nMelden Sie den Mangel sofort.", .ende, "NOR40237220", linkGeltung⟩
  | .altesRecht => ⟨"alt-recht", "Offen: Es gelten die alten Regeln.\nDie Fristen sind meist längst\nvorbei. Fragen Sie eine Beratung.", .ende, "NOR40018128", linkAbgb `regelwerk⟩
  | .keinMangel => ⟨"kein-mangel", "Keine Gewährleistung. Fragen Sie\nnach Garantie oder Kulanz und lesen\nSie die Bedingungen.", .ende, "NOR40237870", linkBehelf⟩
  | .vermutet => ⟨"vermutet", "Ja. Der Händler muss beweisen, dass\nder Mangel nicht von Anfang an da\nwar. Weiter im zweiten Bild.\nSchreiben Sie ihm sofort.", .ende, "NOR40237872", linkFrist `beweislage⟩
  | .beweisen => ⟨"beweisen", "Ja, aber Sie müssen beweisen, dass\nder Mangel schon bei der Übergabe da\nwar. Weiter im zweiten Bild.\nSchreiben Sie dem Händler sofort.", .ende, "NOR40237872", linkFrist `beweislage⟩
  | .verjaehrtOffen => ⟨"verjaehrt", "Offen: meist verjährt. Haben Sie den\nMangel rechtzeitig gemeldet, müssen\nSie eine offene Rechnung vielleicht\nnicht zahlen. Fragen Sie sofort.", .ende, "NOR40237889", linkFrist `verjaehrungEnde⟩
  | .fristVorbei => ⟨"vorbei", "Keine Gewährleistung mehr. Bleibt:\nGarantie, Kulanz, bei Handy, Wasch-\nmaschine und einigen Geräten das\nRecht auf Reparatur beim Hersteller.", .ende, "NOR40279534", docs `AustrianLawLean.KSchG.Herstellerreparatur `AustrianLawLean.KSchG.Herstellerreparatur.pflichtAm⟩
  | .nachfragen => ⟨"nachfragen", "Offen: Schreiben Sie dem Verkäufer\nsofort, was fehlt, und heben Sie den\nBeleg auf. Fragen Sie die Beratung\nder Arbeiterkammer.", .ende, "NOR40237889", linkFrist `verjaehrungEnde⟩

/-! ## Zweites Bild: Was kann ich verlangen? -/

/-- Lage zu den Behelfen; alles darf unbekannt sein. -/
structure LageB where
  /-- Ist einer der Gründe des § 12 Abs 4 VGG erfüllt? -/
  grund : Wertung
  /-- Hat der Unternehmer bewiesen, dass der Mangel geringfügig ist? -/
  geringfuegig : Wertung
  /-- Geht eine der beiden Abhilfen nicht (unmöglich oder unverhältnismäßig)? -/
  eineGehtNicht : Wertung

inductive BlattB where
  | minderung
  | minderungOderAufloesung
  | dieAndere
  | wahl
  | offenGrund
  deriving DecidableEq, Repr

def behelfBaum : Baum LageB BlattB :=
  .fragen3 "grund" "Hat der Händler die Reparatur\nabgelehnt, zu spät oder ohne Erfolg\ngemacht, oder ist der Mangel sehr\nschwer (etwa gefährlich)?" LageB.grund "NOR40279640" linkBehelf
    (.frage { id := "gering", text := "Ist der Mangel nur eine Kleinigkeit?\n(Das muss der Händler beweisen.)", zahl := 2
              antwort := fun i => if i = 0 then "ja, bewiesen" else "nein oder\nunklar"
              wert := fun l => if l.geringfuegig = .ja then 0 else 1
              nor := "NOR40279640", url := linkBehelf } fun i => if i = 0 then .blatt .minderung else .blatt .minderungOderAufloesung)
    (.fragen2 "eine" "Kann der Händler nur eines von beiden,\nweil das andere unmöglich oder viel\nzu teuer ist?" LageB.eineGehtNicht "NOR40279640" linkBehelf .offenGrund
      (.blatt .dieAndere) (.blatt .wahl))
    (.blatt .offenGrund)

def BlattB.kasten : BlattB → Kasten
  | .minderung => ⟨"minderung", "Sie dürfen den Preis mindern. Zurück-\ngeben dürfen Sie nicht. Schreiben Sie\ndem Händler, welchen Betrag Sie\nzurückwollen.", .ende, "NOR40279640", linkBehelf⟩
  | .minderungOderAufloesung => ⟨"aufloesung", "Sie wählen: Preis mindern oder den\nKauf auflösen. Schreiben Sie dem\nHändler. Bei Auflösung geben Sie die\nSache zurück, er zahlt die Kosten.", .ende, "NOR40279640", linkBehelf⟩
  | .dieAndere => ⟨"andere", "Verlangen Sie das, was geht\n(Reparatur oder Austausch). Die Kosten\nträgt der Händler. Geht beides nicht,\nfragen Sie nach Preis oder Geld zurück.", .ende, "NOR40279640", linkBehelf⟩
  | .wahl => ⟨"wahl", "Sie wählen: Reparatur oder Austausch,\nkostenlos und in angemessener Zeit.\nGeld zurück gibt es jetzt noch nicht.", .ende, "NOR40279640", linkBehelf⟩
  | .offenGrund => ⟨"offen-grund", "Offen: Setzen Sie eine klare Frist\nfür Reparatur oder Austausch, am\nbesten schriftlich. Läuft sie ab,\nfragen Sie eine Beratung.", .ende, "NOR40279640", linkBehelf⟩

/-! ## Drittes Bild: Kauf zwischen Privaten -/

/-- Lage beim Kauf zwischen Privaten; alles darf unbekannt sein. -/
structure LageP where
  /-- Ausdrücklich auf Gewährleistung verzichtet (§ 929)? -/
  verzicht : Wertung
  /-- Eigenschaft zugesagt oder Mangel arglistig verschwiegen? -/
  zusage : Wertung
  /-- Fiel der Mangel beim Kauf in die Augen (§ 928)? -/
  sichtbar : Wertung
  /-- Kam der Mangel innerhalb der Frist hervor (§ 933 Abs 1, 4)? -/
  inFrist : Wertung
  verjaehrt : Wertung
  /-- Binnen sechs Monaten hervorgekommen (§ 924)? -/
  sechs : Wertung

inductive BlattP where
  | ausgeschlossen
  | zusageOffen
  | vorbei
  | verjaehrtOffen
  | vermutet
  | beweisen
  | nachfragen
  deriving DecidableEq, Repr

def zusageFrage (id : String) (nein : Baum LageP BlattP) : Baum LageP BlattP :=
  .fragen2 id "Hat der Verkäufer die fehlende\nEigenschaft zugesagt oder den Mangel\nabsichtlich verschwiegen?" LageP.zusage "NOR12018653" (linkFaelle `gewaehrleistung928) .nachfragen
    (.blatt .zusageOffen) nein

def privatBaum : Baum LageP BlattP :=
  .fragen3 "verzicht" "Haben Sie ausdrücklich auf\nGewährleistung verzichtet\n(etwa „ohne Gewähr“)?" LageP.verzicht "NOR12018654" (linkFaelle `anspruch929)
    (zusageFrage "zusage1" (.blatt .ausgeschlossen))
    (.fragen2 "sichtbar" "War der Mangel beim Anschauen\nvor dem Kauf offensichtlich?" LageP.sichtbar "NOR12018653" (linkFaelle `gewaehrleistung928) .nachfragen
      (zusageFrage "zusage2" (.blatt .ausgeschlossen))
      (.fragen2 "infrist" "Trat der Mangel innerhalb von zwei\nJahren ab Übergabe auf? (Kürzer,\nwenn Sie das vereinbart haben.)" LageP.inFrist "NOR40237220" (linkVerj `gewaehrleistungEnde) .nachfragen
        (.fragen2 "pverj" "Ist diese Frist schon mehr als\ndrei Monate abgelaufen?" LageP.verjaehrt "NOR40237220" (linkVerj `verjaehrungEnde) .nachfragen
          (.blatt .verjaehrtOffen)
          (.fragen2 "sechs" "Trat er in den ersten sechs\nMonaten auf?" LageP.sechs "NOR40018129" (linkAbgb `uebergabelage) .nachfragen
            (.blatt .vermutet) (.blatt .beweisen)))
        (.blatt .vorbei)))
    (.blatt .nachfragen)

def BlattP.kasten : BlattP → Kasten
  | .ausgeschlossen => ⟨"p-aus", "Keine Gewährleistung. Ausnahmen kann\nes geben, etwa bei Täuschung. Fragen\nSie bei großem Schaden eine Beratung.", .ende, "NOR12018654", linkFaelle `anspruch929⟩
  | .zusageOffen => ⟨"p-zusage", "Offen: Der Ausschluss wirkt vielleicht\nnicht. Schreiben Sie dem Verkäufer\nund sichern Sie die Zusage (Chat,\nInserat, Zeugen).", .ende, "NOR12018653", linkFaelle `gewaehrleistung928⟩
  | .vorbei => ⟨"p-vorbei", "Keine Gewährleistung mehr. Bei\nabsichtlicher Täuschung gibt es\nandere Ansprüche.", .ende, "NOR40237220", linkVerj `gewaehrleistungEnde⟩
  | .verjaehrtOffen => ⟨"p-verj", "Offen: meist verjährt. Haben Sie den\nMangel rechtzeitig gemeldet, müssen\nSie eine offene Rechnung vielleicht\nnicht zahlen. Fragen Sie sofort.", .ende, "NOR40237220", linkVerj `verjaehrungEnde⟩
  | .vermutet => ⟨"p-vermutet", "Ja. Vermutet wird, dass der Mangel\nschon da war. Zuerst Reparatur oder\nAustausch verlangen. Klappt das\nnicht, Preis mindern oder Geld zurück.", .ende, "NOR40237219", linkAbgb `stehtZu⟩
  | .beweisen => ⟨"p-beweisen", "Ja, aber Sie müssen beweisen, dass\nder Mangel schon bei Übergabe da war.\nZuerst Reparatur oder Austausch, erst\ndann Preis mindern oder Geld zurück.", .ende, "NOR40237219", linkAbgb `stehtZu⟩
  | .nachfragen => ⟨"p-nachfragen", "Offen: Schreiben Sie dem Verkäufer\nsofort, was fehlt, und heben Sie\nInserat und Nachrichten auf.", .ende, "NOR40237220", linkVerj `verjaehrungEnde⟩

def fristDiagramm : Diagramm :=
  zeichnen "Beim Unternehmen gekauft: Gibt es noch Gewährleistung?\nUnsicher bei einer Frage? Melden Sie den Mangel sofort schriftlich." Blatt.kasten fristBaum

def behelfDiagramm : Diagramm :=
  zeichnen "Was darf ich verlangen?\nZuerst Reparatur oder Austausch, dann Preis oder Geld zurück." BlattB.kasten behelfBaum

def privatDiagramm : Diagramm :=
  zeichnen "Von privat gekauft: Gibt es Gewährleistung?\nUnsicher bei einer Frage? Melden Sie den Mangel sofort schriftlich." BlattP.kasten privatBaum

/-! ## Vergleich mit dem Modell -/

/-- Lage eines Verbraucherkaufs, der Ware, ab 2022, mit Mangel. -/
def lageW (zeit : Zeit) (verkuerzt repariert verjaehrt : Wertung) : Lage :=
  ⟨.unternehmerAnVerbraucher, .ware, .nein, .ja, zeit, verkuerzt, repariert, verjaehrt⟩

/-- **Satz:** Die Antworten zu Ware, digitaler Leistung und Tier passen zu `VGG.Geltungsbereich.anwendung`, und die Jahresfrage zu `ABGB.Gewaehrleistung.regelwerk`. -/
theorem mangel_gegenstand_wie_modell (d : Datum) (g : Geltungsbereich.Gegenstand) (hg : g = .ware ∨ g = .wareMitDigitalemElement) :
    Geltungsbereich.anwendung { verbrauchergeschaeft := true, gegenstand := g } = .warenkauf ∧
    Geltungsbereich.anwendung { verbrauchergeschaeft := true, gegenstand := .digitaleLeistung, gegenZahlung := true } = .digitaleLeistung ∧
    Geltungsbereich.anwendung { verbrauchergeschaeft := true, gegenstand := .lebendesTier } = .nichtAnwendbar ∧
    (ABGB.Gewaehrleistung.regelwerk { verbrauchergeschaeft := true, gegenstand := g } d = .abgbVor2022 ↔
      auswerten ⟨.unternehmerAnVerbraucher, .ware, .ofBool (decide (d.jahr < 2022)), .nein, .unklar, .nein, .nein, .nein⟩ fristBaum = .altesRecht) := by
  refine ⟨by rcases hg with h | h <;> subst h <;> rfl, rfl, rfl, ?_⟩
  have h2 : ABGB.Gewaehrleistung.regelwerk { verbrauchergeschaeft := true, gegenstand := g } d = .abgbVor2022 ↔ d.jahr < 2022 := by
    unfold ABGB.Gewaehrleistung.regelwerk
    by_cases h : d.jahr < 2022
    · simp [h]
    · rcases hg with h' | h' <;> subst h' <;> simp [h, Geltungsbereich.anwendung]
  rw [h2]
  by_cases h : d.jahr < 2022
  · rw [decide_eq_true h]; exact ⟨fun _ => rfl, fun _ => h⟩
  · rw [decide_eq_false h]; exact ⟨fun h' => absurd h' h, fun h' => Blatt.noConfusion h'⟩

/-- **Satz:** Ohne Mangel gibt es beim Verbraucher keinen Behelf, und der Baum sagt ‚keine Gewährleistung‘. -/
theorem mangel_ohne_wie_modell (v a : Behelfe.Abhilfelage) (g : Behelfe.Sekundaergruende) (q : Bool) (b : Behelfe.Behelf) (l : Lage)
    (h : l = { lageW .imErstenJahr .nein .nein .nein with mangel := .nein }) :
    Behelfe.behelfeW false v a g q b = .nein ∧ auswerten l fristBaum = .keinMangel := by
  subst h
  exact ⟨by cases b <;> rfl, rfl⟩

/-- **Satz:** Für jede Übergabe und jedes Hervorkommen (nicht davor), ohne Verkürzung, Reparatur und Verjährung: Der Baum sagt ‚Händler beweist‘, genau wenn die Vermutung nach `VGG.Frist.beweislage` gilt,
    ‚Sie beweisen‘, wenn der Mangel später, aber in der zweijährigen Frist kam, sonst ‚Frist vorbei‘. -/
theorem mangel_beweis_wie_modell (u h : Datum) :
    let z : Zeit := if h.toTag ≤ (Datum.plusMonate u 12).toTag then .imErstenJahr
      else if Frist.innerhalbFrist u 24 h then .imZweitenJahr else .spaeter
    (auswerten (lageW z .nein .nein .nein) fristBaum = .vermutet ↔ Frist.beweislage true u h false = .vermutungBeiUebergabe) ∧
    (¬ h.toTag ≤ (Datum.plusMonate u 12).toTag → auswerten (lageW z .nein .nein .nein) fristBaum =
      if Frist.innerhalbFrist u 24 h then .beweisen else .fristVorbei) := by
  have e : Frist.beweislage true u h false = .vermutungBeiUebergabe ↔ h.toTag ≤ (Datum.plusMonate u 12).toTag := by
    unfold Frist.beweislage Frist.vermutungsMonate
    by_cases c : h.toTag ≤ (Datum.plusMonate u 12).toTag <;> simp [c]
  dsimp only
  rw [e]
  by_cases c : h.toTag ≤ (Datum.plusMonate u 12).toTag
  · rw [ite_eq_left c]; exact ⟨⟨fun _ => c, fun _ => rfl⟩, fun hc => absurd c hc⟩
  · rw [ite_eq_right c]
    cases hf : Frist.innerhalbFrist u 24 h
    · exact ⟨⟨fun x => Blatt.noConfusion x, fun x => absurd x c⟩, fun _ => rfl⟩
    · exact ⟨⟨fun x => Blatt.noConfusion x, fun x => absurd x c⟩, fun _ => rfl⟩

/-- **Satz:** Die Zahlen in den Fragen: Verkürzt sind es 12 Monate, sonst 24, nach einer Reparatur (Kauf ab Oktober 2026) 36; im zweiten Jahr führt die Verkürzung zu ‚Frist vorbei‘, nach 36 Monaten die Reparatur zu ‚Sie beweisen‘. -/
theorem mangel_fristzahlen :
    Frist.fristMonate .ab1Oktober2026 true 0 = 12 ∧ Frist.fristMonate .ab1Oktober2026 false 0 = 24 ∧ Frist.fristMonate .ab1Oktober2026 false 1 = 36 ∧
    Frist.fristMonate .bis30September2026 false 1 = 24 ∧
    auswerten (lageW .imZweitenJahr .ja .nein .nein) fristBaum = .fristVorbei ∧ auswerten (lageW .spaeter .nein .ja .nein) fristBaum = .beweisen ∧
    auswerten (lageW .spaeter .nein .nein .nein) fristBaum = .fristVorbei ∧ auswerten (lageW .imErstenJahr .nein .nein .ja) fristBaum = .verjaehrtOffen := by
  refine ⟨?_, ?_, ?_, ?_, rfl, rfl, rfl, rfl⟩ <;> decide

/-- **Satz:** Die Verjährungsfrage passt zu `VGG.Frist.einredeMoeglich`: Übergabe 10. März 2025, zwei Jahre, plus drei Monate: am 10. Juni 2027 noch rechtzeitig, am Tag danach nicht. -/
theorem mangel_verjaehrung_grenze :
    Frist.einredeMoeglich ⟨2027, 6, 10⟩ ⟨2025, 3, 10⟩ 24 = .ja ∧ Frist.einredeMoeglich ⟨2027, 6, 11⟩ ⟨2025, 3, 10⟩ 24 = .nein := by
  decide +kernel

/-- **Satz:** Zu jeder Lage der Gründe und der Abhilfen: Der Baum sagt Preisminderung oder Auflösung genau bei dem, was `behelfeW` bejaht; ohne Grund bleibt es bei Verbesserung oder Austausch. -/
theorem behelf_wie_modell (v a : Behelfe.Abhilfelage) (g : Behelfe.Sekundaergruende) (q x : Bool) :
    let l : LageB := ⟨g.vorhanden, .ofBool q, .ofBool x⟩
    (auswerten l behelfBaum = .minderungOderAufloesung ↔ Behelfe.behelfeW true v a g q .aufloesung = .ja) ∧
    (auswerten l behelfBaum = .minderung ∨ auswerten l behelfBaum = .minderungOderAufloesung ↔ Behelfe.behelfeW true v a g q .preisminderung = .ja) ∧
    (g.vorhanden = .nein → Behelfe.behelfeW true v a g q .preisminderung = .nein ∧
      (auswerten l behelfBaum = if x then .dieAndere else .wahl)) := by
  cases h : g.vorhanden <;> cases q <;> cases x <;> simp [auswerten, behelfBaum, Baum.fragen3, drei, Frage.dreifach, Baum.fragen2, Frage.janein,
    stelle, Behelfe.behelfeW, h, Wertung.ofBool, Wertung.und]

/-- **Satz:** Beide Abhilfen möglich und verhältnismäßig: Dann sind Reparatur und Austausch wählbar; ist eine unmöglich, bleibt die andere. -/
theorem behelf_wahl_wie_modell (g : Behelfe.Sekundaergruende) (q : Bool) :
    Behelfe.behelfeW true Behelfe.beideMoeglich Behelfe.beideMoeglich g q .verbesserung = .ja ∧
    Behelfe.behelfeW true Behelfe.beideMoeglich Behelfe.beideMoeglich g q .austausch = .ja ∧
    Behelfe.behelfeW true Behelfe.unmoeglich Behelfe.beideMoeglich g q .verbesserung = .nein ∧
    Behelfe.behelfeW true Behelfe.unmoeglich Behelfe.beideMoeglich g q .austausch = .ja := ⟨rfl, rfl, rfl, rfl⟩

/-- Lage beim Privatkauf: nicht verzichtet, nicht sichtbar, in der Frist, nicht verjährt. -/
def lageP (inFrist sechs : Wertung) : LageP := ⟨.nein, .nein, .nein, inFrist, .nein, sechs⟩

/-- **Satz:** Privatkauf: Für jede Übergabe und jedes spätere Hervorkommen sagt der Baum ‚vermutet‘ genau bei `ABGB.Gewaehrleistung.uebergabelage`. -/
theorem privat_beweis_wie_modell (u h : Datum) (hu : Datum.lt h u = false) :
    auswerten (lageP .ja (.ofBool (decide (h.toTag ≤ (Datum.plusMonate u 6).toTag)))) privatBaum = .vermutet ↔
      ABGB.Gewaehrleistung.uebergabelage u h false false = .vermutet := by
  have e : ABGB.Gewaehrleistung.uebergabelage u h false false = .vermutet ↔ h.toTag ≤ (Datum.plusMonate u 6).toTag := by
    unfold ABGB.Gewaehrleistung.uebergabelage Frist.beweislage Frist.vermutungsMonate
    by_cases c : h.toTag ≤ (Datum.plusMonate u 6).toTag <;> simp [hu, c]
  rw [e]
  by_cases c : h.toTag ≤ (Datum.plusMonate u 6).toTag
  · rw [decide_eq_true c]; exact ⟨fun _ => c, fun _ => rfl⟩
  · rw [decide_eq_false c]; exact ⟨fun x => BlattP.noConfusion x, fun x => absurd x c⟩

/-- **Satz:** Verzicht ohne Zusage: Der Baum sagt ‚keine Gewährleistung‘, wie `anspruch929`; mit Zusage oder Arglist ‚offen‘. Offensichtlicher Mangel ohne Arglist und Zusage schließt ebenso aus (`gewaehrleistung928`). -/
theorem privat_verzicht_wie_modell :
    ABGB.GewaehrleistungFaelle.anspruch929 .mitZusage .nein .ja .nein = .ausgeschlossen ∧
    auswerten ⟨.ja, .nein, .nein, .ja, .nein, .ja⟩ privatBaum = .ausgeschlossen ∧
    auswerten ⟨.ja, .ja, .nein, .ja, .nein, .ja⟩ privatBaum = .zusageOffen ∧
    ABGB.GewaehrleistungFaelle.gewaehrleistung928 .ja .nein .nein .nein = .ausgeschlossen ∧
    auswerten ⟨.nein, .nein, .ja, .ja, .nein, .ja⟩ privatBaum = .ausgeschlossen ∧
    auswerten ⟨.nein, .ja, .ja, .ja, .nein, .ja⟩ privatBaum = .zusageOffen := by
  refine ⟨by decide, rfl, rfl, by decide, rfl, rfl⟩

/-- **Satz:** Privatkauf: Zwei Jahre nach § 933 ohne Vereinbarung (bewegliche Sache), und zuerst Reparatur oder Austausch (§ 932). -/
theorem privat_frist_und_behelf :
    ABGB.VerjaehrungHemmung.Sache.jahre .beweglich = 2 ∧
    ABGB.Gewaehrleistung.stehtZu ABGB.MangelSchadenersatz.keinGrund .nein .verbesserung = .ja ∧
    ABGB.Gewaehrleistung.stehtZu ABGB.MangelSchadenersatz.keinGrund .nein .preisminderung = .nein := by
  decide

/-- **Satz:** Die Reparaturpflicht beim Hersteller in ‚Frist vorbei‘ gibt es für Handys und Waschmaschinen ab 1. Oktober 2026. -/
theorem mangel_herstellerreparatur :
    KSchG.Herstellerreparatur.pflichtAm ⟨2026, 10, 1⟩ .mobiltelefonOderSlateTablet VGG.Garantie.pflichtLage = some .vertragsschlussPflicht ∧
    KSchG.Herstellerreparatur.pflichtAm ⟨2026, 10, 1⟩ .waschmaschineOderWaschtrockner VGG.Garantie.pflichtLage = some .vertragsschlussPflicht ∧
    KSchG.Herstellerreparatur.pflichtAm ⟨2026, 9, 30⟩ .mobiltelefonOderSlateTablet VGG.Garantie.pflichtLage = none := by
  decide

/-! ## Jedes Ergebnis ist erreichbar und das Bild in Ordnung -/

/-- **Satz:** Jedes Ergebnis der drei Bilder ist erreichbar. -/
theorem mangel_jedes_blatt :
    [(⟨.privatAnPrivat, .ware, .nein, .ja, .unklar, .nein, .nein, .nein⟩ : Lage), ⟨.anderes, .ware, .nein, .ja, .unklar, .nein, .nein, .nein⟩,
      ⟨.unternehmerAnVerbraucher, .nurDigital, .nein, .ja, .unklar, .nein, .nein, .nein⟩, ⟨.unternehmerAnVerbraucher, .tier, .nein, .ja, .unklar, .nein, .nein, .nein⟩,
      ⟨.unternehmerAnVerbraucher, .ware, .ja, .ja, .unklar, .nein, .nein, .nein⟩, ⟨.unternehmerAnVerbraucher, .ware, .nein, .nein, .unklar, .nein, .nein, .nein⟩,
      lageW .imErstenJahr .nein .nein .nein, lageW .imZweitenJahr .nein .nein .nein, lageW .imErstenJahr .nein .nein .ja, lageW .imZweitenJahr .ja .nein .nein,
      lageW .unklar .nein .nein .nein].map (auswerten · fristBaum) =
      [.privatBild, .anderesGeschaeft, .digital, .tier, .altesRecht, .keinMangel, .vermutet, .beweisen, .verjaehrtOffen, .fristVorbei, .nachfragen] ∧
    [(⟨.ja, .ja, .nein⟩ : LageB), ⟨.ja, .nein, .nein⟩, ⟨.nein, .nein, .ja⟩, ⟨.nein, .nein, .nein⟩, ⟨.offen, .nein, .nein⟩].map (auswerten · behelfBaum) =
      [.minderung, .minderungOderAufloesung, .dieAndere, .wahl, .offenGrund] ∧
    [(⟨.ja, .nein, .nein, .ja, .nein, .ja⟩ : LageP), ⟨.ja, .ja, .nein, .ja, .nein, .ja⟩, lageP .nein .ja, ⟨.nein, .nein, .nein, .ja, .ja, .ja⟩,
      lageP .ja .ja, lageP .ja .nein, ⟨.offen, .nein, .nein, .ja, .nein, .ja⟩].map (auswerten · privatBaum) =
      [.ausgeschlossen, .zusageOffen, .vorbei, .verjaehrtOffen, .vermutet, .beweisen, .nachfragen] := by
  decide +kernel

theorem mangel_anfang :
    (fristDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["von"] ∧
    (behelfDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["grund"] ∧
    (privatDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["verzicht"] := by decide +kernel

/-- **Satz:** Jeder Kasten ‚Offen‘ steht in seinem Bild. -/
theorem mangel_offen_sichtbar :
    offeneGezeichnet Blatt.kasten [fristBaum] = true ∧ offeneGezeichnet BlattB.kasten [behelfBaum] = true ∧
    offeneGezeichnet BlattP.kasten [privatBaum] = true := by decide +kernel

theorem mangel_verlinkt :
    alleKnotenVerlinkt fristDiagramm = true ∧ alleKnotenVerlinkt behelfDiagramm = true ∧ alleKnotenVerlinkt privatDiagramm = true := by
  decide +kernel

theorem mangel_wohlgeformt : fristDiagramm.Wohlgeformt ∧ behelfDiagramm.Wohlgeformt ∧ privatDiagramm.Wohlgeformt := by
  decide +kernel

/-- **Satz:** Von jedem Kasten führt zu jeder Antwort höchstens ein Pfeil. -/
theorem mangel_pfeile_eindeutig :
    (fristDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (behelfDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧
    (privatDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup := by
  decide +kernel

end AustrianLawLean.VGG.DiagrammMangel
