import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.VGG.Behelfe
import AustrianLawLean.VGG.Geltungsbereich
import AustrianLawLean.ABGB.Gewaehrleistung
import AustrianLawLean.ABGB.VerjaehrungHemmung
import AustrianLawLean.ABGB.GewaehrleistungFaelle
import AustrianLawLean.KSchG.Herstellerreparatur

/-!
# Entscheidungsbaum ‚Die Ware ist mangelhaft: Reparatur, Preis mindern, Geld zurück, und bis wann?‘

Vier Bilder: (1) welcher Kauf, (2) beim Unternehmer: ob es noch Gewährleistung gibt und wer beweisen muss (§§ 10, 11, 28 VGG, `NOR40279639`, `NOR40237872`, `NOR40237889`); (3) was Sie verlangen können (§ 12 VGG, `NOR40279640`);
(4) Kauf zwischen Privaten (§§ 922, 924, 928, 929, 932, 933 ABGB, `NOR40018128`, `NOR40018129`, `NOR12018653`, `NOR12018654`, `NOR40237219`, `NOR40237220`). Stand 29. Dezember 2026.
Die Weichen kommen aus `VGG.Frist`, `VGG.Behelfe`, `VGG.Geltungsbereich`, `ABGB.Gewaehrleistung`, `ABGB.VerjaehrungHemmung` und `ABGB.GewaehrleistungFaelle`; die Vergleichssätze stehen unten.

## Befunde

* **Befund:** Im ersten Jahr wird beim Kauf beim Unternehmer vermutet, dass der Mangel schon da war, beim Privatkauf nur in den ersten sechs Monaten (`mangel_beweis_wie_modell`, `privat_beweis_wie_modell`).
* **Befund:** Ein Verzicht auf Gewährleistung wirkt beim Privatkauf nicht gegen eine zugesagte Eigenschaft oder Arglist; dann prüft das Bild die Fristen (`privat_verzicht_wie_modell`).
* **Befund:** Nach einer Reparatur oder bei verkürzter Frist folgt das erste Bild der Monatszahl aus `VGG.Frist.fristMonate` (`mangel_fristen_wie_modell`).

## Spannungen

* **Neubeginn nach Verbesserung.** OGH 8 Ob 84/25y (Werkvertrag, ABGB): Nach Verbesserungszusage oder -versuch beginnt die neue Gewährleistungsfrist erst mit der Vollendung der Verbesserung
  (ebenso RS0018921, RS0018762 [T1], 4 Ob 181/23f). Ob das neben § 10 Abs 2a VGG (einmal ein Jahr) gilt, ist offen (keine Entscheidung gefunden). Das Modell rechnet nur § 10 Abs 2a;
  die Kästen ‚vorbei‘ und ‚verjährt‘ sagen, dass die Frist neu laufen kann.
* **Verzicht und Arglist.** 4 Ob 181/23f Rz 6: Ein umfassender Verzicht (§ 929) erfasst arglistig verschwiegene Mängel, massive Mängel, die die Sache von vornherein völlig unbrauchbar machen,
  und das Fehlen ausdrücklich oder schlüssig zugesicherter Eigenschaften nicht (RS0018564). ‚Gekauft wie besichtigt‘ erfasst nur, was eine ordentliche Besichtigung gezeigt hätte (RS0018555).

## Zweifel

* Die Frage, ob die Übergabe länger als Frist und drei Monate her ist, übergeht Hemmung und Unterbrechung der Verjährung; der Kasten sagt deshalb ‚meist verjährt‘.
* Die Frist nach einer Reparatur (36 Monate) rechnet `VGG.Frist.fristMonate` nur für Verträge ab 1. Oktober 2026 (§ 29 Abs 4 VGG).

## Nicht modelliert

* Digitale Leistungen allein, laufende digitale Dienste bei Waren (§ 10 Abs 2 VGG), lebende Tiere, Häuser und Wohnungen (dort nur ‚offen‘), Rechtsmängel (§ 28 Abs 2 VGG, § 933 Abs 3 Satz 2 ABGB), Werkverträge, Kauf zwischen Unternehmern, Verträge vor 2022.
* Schadenersatz (§ 933a ABGB), Rückgriff des Händlers, Garantiebedingungen im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Gewährleistung beim Kauf als Entscheidungsbaum (§§ 10 bis 12, 28 VGG; §§ 924, 928, 929, 932, 933 ABGB) | `mangel_gegenstand_wie_modell`, `mangel_fristen_wie_modell`, `mangel_beweis_wie_modell`, `behelf_wie_modell`, `privat_beweis_wie_modell`, `privat_verzicht_wie_modell`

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
  | liegenschaft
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
  /-- Gekauft ab 1. Oktober 2026 und schon einmal vom Händler wegen eines Mangels repariert (später als zwei Jahre: Mangel binnen drei Jahren)? -/
  repariert : Wertung
  /-- Ist die Übergabe länger her als die Frist und drei Monate? -/
  verjaehrt : Wertung

/-- Die Ergebnisse des ersten Bildes. -/
inductive Blatt where
  | privatBild
  | anderesGeschaeft
  | weiter
  | digital
  | tier
  | liegenschaft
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
  { id := "sache", text := "Was haben Sie gekauft?", zahl := 5
    antwort := fun i => if i = 0 then "eine beweg-\nliche Sache\n(auch mit\nSoftware)" else if i = 1 then "nur App,\nDownload, Abo" else if i = 2 then "ein Tier" else if i = 3 then "Haus, Woh-\nnung, Grund" else "anderes,\nweiß nicht"
    wert := fun l => match l.sache with | .ware => 0 | .nurDigital => 1 | .tier => 2 | .liegenschaft => 3 | .unklar => 4
    nor := "NOR40237862", url := linkGeltung }

def repFrage (id text : String) (ja nein : Baum Lage Blatt) : Baum Lage Blatt :=
  .fragen2 id text Lage.repariert "NOR40279639" (linkFrist `fristMonate) .nachfragen ja nein

def kurzFrage (id : String) (ja nein : Baum Lage Blatt) : Baum Lage Blatt :=
  .fragen2 id "Gebraucht gekauft und einzeln\nausgehandelt: nur ein Jahr Frist?\n(Beim Auto nur, wenn älter als\nein Jahr ab Erstzulassung.)" Lage.verkuerzt "NOR40279639" (linkFrist `verkuerzungWirksam) .nachfragen ja nein

def zeitFrage : Baum Lage Blatt :=
  .frage { id := "zeit", text := "Wann ist der Mangel aufgetreten,\ngerechnet ab der Übergabe?", zahl := 4
           antwort := fun i => if i = 0 then "bis 12\nMonate" else if i = 1 then "13 bis 24\nMonate" else if i = 2 then "später" else "weiß nicht"
           wert := fun l => match l.zeit with | .imErstenJahr => 0 | .imZweitenJahr => 1 | .spaeter => 2 | .unklar => 3
           nor := "NOR40237872", url := linkFrist `beweislage } fun i =>
    match i with
    | ⟨0, _⟩ => .blatt .vermutet
    | ⟨1, _⟩ => kurzFrage "kurz"
        (repFrage "rep2" "Gekauft ab 1. Oktober 2026 und\nvom Händler wegen eines Mangels\nrepariert (nicht: ausgetauscht\noder selbst bezahlt)?" (.blatt .beweisen) (.blatt .fristVorbei))
        (.blatt .beweisen)
    | ⟨2, _⟩ => kurzFrage "kurz3" (.blatt .fristVorbei)
        (repFrage "rep" "Gekauft ab 1. Oktober 2026, vom\nHändler wegen eines Mangels repa-\nriert, und der Mangel kam binnen\ndrei Jahren?" (.blatt .beweisen) (.blatt .fristVorbei))
    | ⟨_, _⟩ => .blatt .nachfragen

/-- Ab der Sache: Gibt es noch Gewährleistung (bewegliche Sache vom Unternehmen)? -/
def fristTeil : Baum Lage Blatt :=
  .fragen2 "alt2022" "Haben Sie vor dem\n1. Jänner 2022 gekauft?" Lage.vor2022 "NOR40018128" (linkAbgb `regelwerk) .nachfragen
    (.blatt .altesRecht)
    (.fragen2 "mangel" "Fehlt der Sache etwas, das\nvereinbart oder üblich ist?" Lage.mangel "NOR40237870" (docs `AustrianLawLean.VGG.Mangel `AustrianLawLean.VGG.Mangel.befund) .nachfragen
      (.fragen2 "verj" "Ist die Übergabe länger als 2 Jahre\n3 Monate her? (Kurze Frist: 1 Jahr\n3 Monate. Repariert und Kauf ab\nOktober 2026: ein Jahr mehr.)" Lage.verjaehrt "NOR40237889" (linkFrist `verjaehrungEnde) .nachfragen
        (.blatt .verjaehrtOffen) zeitFrage)
      (.blatt .keinMangel))

/-- Wer hat was verkauft; `ware` setzt bei der beweglichen Sache fort. -/
def artBaum (ware : Baum Lage Blatt) : Baum Lage Blatt :=
  .frage fragVerkaeufer fun i =>
    match i with
    | ⟨0, _⟩ => .frage fragSache fun j =>
        match j with
        | ⟨0, _⟩ => ware
        | ⟨1, _⟩ => .blatt .digital
        | ⟨2, _⟩ => .blatt .tier
        | ⟨3, _⟩ => .blatt .liegenschaft
        | ⟨_, _⟩ => .blatt .nachfragen
    | ⟨1, _⟩ => .blatt .privatBild
    | ⟨_, _⟩ => .blatt .anderesGeschaeft

/-- Der ganze Weg (erstes und zweites Bild hintereinander). -/
def fristBaum : Baum Lage Blatt := artBaum fristTeil

def Blatt.kasten : Blatt → Kasten
  | .weiter => ⟨"weiter", "Weiter im\nzweiten Bild.", .ende, "NOR40237862", linkGeltung⟩
  | .privatBild => ⟨"privat", "Siehe das\nvierte Bild:\nKauf unter\nPrivaten.", .ende, "NOR40018128", linkAbgb `regelwerk⟩
  | .anderesGeschaeft => ⟨"anderes", "Offen: Das Bild gilt\nnicht. Zwischen Unter-\nnehmen gelten kurze\nRügefristen. Fragen\nSie rasch Ihre\nKammer oder einen\nAnwalt.", .ende, "NOR40237862", linkGeltung⟩
  | .digital => ⟨"digital", "Offen: Für App,\nDownload, Abo gilt\nein eigener Ab-\nschnitt. Melden Sie\nden Fehler sofort\nschriftlich.\nArbeiterkammer.", .ende, "NOR40237877", linkGeltung⟩
  | .tier => ⟨"tier", "Offen: Bei Tieren\ngilt das ABGB, nicht\ndas Verbraucher-\ngesetz (meist 2\nJahre, manche Vieh-\nmängel 6 Wochen).\nSofort melden.", .ende, "NOR40237220", linkGeltung⟩
  | .liegenschaft => ⟨"liegenschaft", "Offen: Für Haus und\nWohnung gilt das\nVerbrauchergesetz\nnicht. Meist 3 Jahre\nFrist. Fragen Sie\nrasch einen Anwalt.", .ende, "NOR40237220", linkVerj `gewaehrleistungEnde⟩
  | .altesRecht => ⟨"alt-recht", "Offen: Es gelten die alten Regeln.\nDie Fristen sind meist längst\nvorbei. Fragen Sie eine Beratung.", .ende, "NOR40018128", linkAbgb `regelwerk⟩
  | .keinMangel => ⟨"kein-mangel", "Keine Gewährleistung. Fragen Sie\nnach Garantie oder Kulanz. Gestohlen\noder verpfändet ist auch ein Mangel:\ndann fragen Sie eine Beratung.", .ende, "NOR40237870", linkBehelf⟩
  | .vermutet => ⟨"vermutet", "Ja. Meist muss der Händler beweisen,\ndass der Mangel nicht von Anfang an\nda war. Sofort schreiben. Klagen bis\n3 Monate nach Fristende, Schreiben\nallein reicht nicht. Drittes Bild.", .ende, "NOR40237872", linkFrist `beweislage⟩
  | .beweisen => ⟨"beweisen", "Ja, aber Sie müssen beweisen, dass\nder Mangel schon bei der Übergabe da\nwar. Sofort schreiben. Klagen bis\n3 Monate nach Fristende, Schreiben\nallein reicht nicht. Drittes Bild.", .ende, "NOR40237872", linkFrist `beweislage⟩
  | .verjaehrtOffen => ⟨"verjaehrt", "Offen: meist verjährt. Ausnahmen:\nHändler hat repariert oder es ver-\nsprochen (Frist kann neu laufen),\ngestohlene oder verpfändete Ware,\noffene Rechnung nach Meldung.\nFragen Sie sofort.", .ende, "NOR40237889", linkFrist `verjaehrungEnde⟩
  | .fristVorbei => ⟨"vorbei", "Meist keine Gewährleistung mehr. Hat\nder Händler repariert oder das ver-\nsprochen, kann die Frist neu laufen:\nsofort fragen. Gestohlene Ware: eigene\nFrist. Sonst Garantie, Kulanz, bei\nHandy u. a. Reparatur beim Hersteller.", .ende, "NOR40279534", docs `AustrianLawLean.KSchG.Herstellerreparatur `AustrianLawLean.KSchG.Herstellerreparatur.pflichtAm⟩
  | .nachfragen => ⟨"nachfragen", "Offen: Schreiben Sie dem Verkäufer\nsofort, was fehlt, und heben Sie den\nBeleg auf. Fragen Sie die Beratung\nder Arbeiterkammer.", .ende, "NOR40237889", linkFrist `verjaehrungEnde⟩

/-! ## Drittes Bild: Was kann ich verlangen? -/

/-- Welche der beiden Abhilfen gehen? -/
inductive Abhilfen where
  | beide
  | eine
  | keine
  | unklar
  deriving DecidableEq, Repr

/-- Lage zu den Behelfen; alles darf unbekannt sein. -/
structure LageB where
  /-- Ist einer der Gründe des § 12 Abs 4 VGG erfüllt? -/
  grund : Wertung
  /-- Hat der Unternehmer bewiesen, dass der Mangel geringfügig ist? -/
  geringfuegig : Wertung
  /-- Sind Reparatur und Austausch möglich und verhältnismäßig? -/
  abhilfen : Abhilfen

inductive BlattB where
  | minderung
  | minderungOderAufloesung
  | dieAndere
  | wahl
  | offenGrund
  deriving DecidableEq, Repr

def geringFrage : Baum LageB BlattB :=
  .frage { id := "gering", text := "Ist der Mangel nur eine Kleinigkeit?\n(Das muss der Händler beweisen.)", zahl := 2
           antwort := fun i => if i = 0 then "ja, bewiesen" else "nein oder\nunklar"
           wert := fun l => if l.geringfuegig = .ja then 0 else 1
           nor := "NOR40279640", url := linkBehelf } fun i => if i = 0 then .blatt .minderung else .blatt .minderungOderAufloesung

def behelfBaum : Baum LageB BlattB :=
  .fragen3 "grund" "Hat der Händler die Reparatur\nabgelehnt, zu spät oder ohne Erfolg\ngemacht, oder ist der Mangel sehr\nschwer (etwa gefährlich)?" LageB.grund "NOR40279640" linkBehelf
    geringFrage
    (.frage { id := "geht", text := "Gehen Reparatur und Austausch,\noder ist etwas davon unmöglich\noder viel zu teuer?", zahl := 4
              antwort := fun i => if i = 0 then "beides\ngeht" else if i = 1 then "nur eines\ngeht" else if i = 2 then "keines\ngeht" else "weiß nicht"
              wert := fun l => match l.abhilfen with | .beide => 0 | .eine => 1 | .keine => 2 | .unklar => 3
              nor := "NOR40279640", url := linkBehelf } fun i =>
      match i with
      | ⟨0, _⟩ => .blatt .wahl
      | ⟨1, _⟩ => .blatt .dieAndere
      | ⟨2, _⟩ => geringFrage
      | ⟨_, _⟩ => .blatt .offenGrund)
    (.blatt .offenGrund)

def BlattB.kasten : BlattB → Kasten
  | .minderung => ⟨"minderung", "Sie dürfen den Preis mindern. Zurück-\ngeben dürfen Sie nicht. Schreiben Sie\ndem Händler, welchen Betrag Sie\nzurückwollen.", .ende, "NOR40279640", linkBehelf⟩
  | .minderungOderAufloesung => ⟨"aufloesung", "Sie wählen: Preis mindern oder den\nKauf auflösen. Schreiben Sie dem\nHändler. Bei Auflösung geben Sie die\nSache zurück, er zahlt die Kosten.", .ende, "NOR40279640", linkBehelf⟩
  | .dieAndere => ⟨"andere", "Verlangen Sie das, was geht\n(Reparatur oder Austausch). Die Kosten\nträgt der Händler. Geht beides nicht,\nfragen Sie nach Preis oder Geld zurück.", .ende, "NOR40279640", linkBehelf⟩
  | .wahl => ⟨"wahl", "Sie wählen: Reparatur oder Austausch,\nkostenlos und in angemessener Zeit.\nGeld zurück gibt es jetzt noch nicht.", .ende, "NOR40279640", linkBehelf⟩
  | .offenGrund => ⟨"offen-grund", "Offen: Setzen Sie eine klare Frist\nfür Reparatur oder Austausch, am\nbesten schriftlich. Läuft sie ab,\nfragen Sie eine Beratung.", .ende, "NOR40279640", linkBehelf⟩

/-! ## Viertes Bild: Kauf zwischen Privaten -/

/-- Was wurde zur Gewährleistung vereinbart (§ 929)? -/
inductive Verzicht where
  | keiner
  /-- ‚Ohne Gewähr‘ oder ein anderer voller Verzicht. -/
  | ganz
  /-- ‚Gekauft wie besichtigt‘. -/
  | wieBesichtigt
  | unklar
  deriving DecidableEq, Repr

/-- Lage beim Kauf zwischen Privaten; alles darf unbekannt sein. -/
structure LageP where
  /-- Haus, Wohnung oder Grundstück? -/
  liegenschaft : Wertung
  verzicht : Verzicht
  /-- Eigenschaft zugesagt, arglistig verschwiegen oder (nur beim Verzicht) völlig unbrauchbar? -/
  zusage : Wertung
  /-- Fiel der Mangel beim Kauf in die Augen (§ 928), bei ‚wie besichtigt‘: war er bei ordentlicher Besichtigung erkennbar? -/
  sichtbar : Wertung
  /-- Kam der Mangel innerhalb der Frist hervor (§ 933 Abs 1, 4)? -/
  inFrist : Wertung
  verjaehrt : Wertung
  /-- Binnen sechs Monaten hervorgekommen (§ 924)? -/
  sechs : Wertung

inductive BlattP where
  | liegenschaft
  | ausgeschlossen
  | vorbei
  | verjaehrtOffen
  | vermutet
  | beweisen
  | nachfragen
  deriving DecidableEq, Repr

def fristP : Baum LageP BlattP :=
  .fragen2 "pverj" "Ist die Übergabe länger als\n2 Jahre 3 Monate her? (Andere Frist\nvereinbart: Frist plus 3 Monate.)" LageP.verjaehrt "NOR40237220" (linkVerj `verjaehrungEnde) .nachfragen
    (.blatt .verjaehrtOffen)
    (.fragen2 "infrist" "Trat der Mangel innerhalb von zwei\nJahren ab Übergabe auf? (Vereinbart:\ndiese Frist. Viehmängel: nur\n6 Wochen.)" LageP.inFrist "NOR40237220" (linkVerj `gewaehrleistungEnde) .nachfragen
      (.fragen2 "sechs" "Trat er in den ersten sechs\nMonaten auf?" LageP.sechs "NOR40018129" (linkAbgb `uebergabelage) .nachfragen
        (.blatt .vermutet) (.blatt .beweisen))
      (.blatt .vorbei))

def zusageFrage (id text : String) : Baum LageP BlattP :=
  .fragen2 id text LageP.zusage "NOR12018653" (linkFaelle `gewaehrleistung928) .nachfragen fristP (.blatt .ausgeschlossen)

def zusageVerzicht : Baum LageP BlattP :=
  zusageFrage "zusage1" "Ist die fehlende Eigenschaft zugesagt\n(auch klar ohne Worte), wurde der\nMangel absichtlich verschwiegen, oder\nist die Sache völlig unbrauchbar?"

def privatBaum : Baum LageP BlattP :=
  .fragen2 "haus" "Haben Sie ein Haus, eine Wohnung\noder ein Grundstück gekauft?" LageP.liegenschaft "NOR40237220" (linkVerj `gewaehrleistungEnde) .nachfragen
    (.blatt .liegenschaft)
    (.frage { id := "verzicht", text := "Wurde vereinbart (auch nur im Inserat),\ndass Sie auf Gewährleistung verzichten?", zahl := 4
              antwort := fun i => if i = 0 then "nein" else if i = 1 then "ja, etwa\n„ohne Gewähr“" else if i = 2 then "„gekauft wie\nbesichtigt“" else "weiß nicht"
              wert := fun l => match l.verzicht with | .keiner => 0 | .ganz => 1 | .wieBesichtigt => 2 | .unklar => 3
              nor := "NOR12018654", url := linkFaelle `anspruch929 } fun i =>
      match i with
      | ⟨0, _⟩ => .fragen2 "sichtbar" "War der Mangel beim Anschauen\nvor dem Kauf offensichtlich?" LageP.sichtbar "NOR12018653" (linkFaelle `gewaehrleistung928) .nachfragen
          (zusageFrage "zusage2" "Wurde der Mangel absichtlich ver-\nschwiegen oder ausdrücklich zugesagt,\ndass die Sache fehlerfrei ist?") fristP
      | ⟨1, _⟩ => zusageVerzicht
      | ⟨2, _⟩ => .fragen2 "bes" "War der Mangel bei ordentlichem\nAnschauen zu erkennen?" LageP.sichtbar "NOR12018654" (linkFaelle `anspruch929) .nachfragen
          zusageVerzicht fristP
      | ⟨_, _⟩ => .blatt .nachfragen)

def BlattP.kasten : BlattP → Kasten
  | .liegenschaft => ⟨"p-haus", "Offen: Bei Häusern, Wohnungen und\nGrund gelten 3 Jahre Frist, oft mit\nbesonderen Klauseln. Fragen Sie rasch\neinen Anwalt.", .ende, "NOR40237220", linkVerj `gewaehrleistungEnde⟩
  | .ausgeschlossen => ⟨"p-aus", "Meist keine Gewährleistung. Ausnahmen:\nTäuschung, Zusagen. Bei großem\nSchaden fragen Sie eine Beratung.", .ende, "NOR12018654", linkFaelle `anspruch929⟩
  | .vorbei => ⟨"p-vorbei", "Meist keine Gewährleistung mehr. Hat\nder Verkäufer repariert oder das\nversprochen, kann die Frist neu laufen.\nGestohlene oder verpfändete Sache:\neigene Frist. Fragen Sie sofort.", .ende, "NOR40237220", linkVerj `gewaehrleistungEnde⟩
  | .verjaehrtOffen => ⟨"p-verj", "Offen: meist verjährt. Ausnahmen:\nVerkäufer hat repariert oder es ver-\nsprochen, gestohlene Sache, offene\nRechnung nach Meldung.\nFragen Sie sofort.", .ende, "NOR40237220", linkVerj `verjaehrungEnde⟩
  | .vermutet => ⟨"p-vermutet", "Ja. Meist wird vermutet, dass der\nMangel schon da war. Zuerst Reparatur\noder Austausch; dann Preis mindern,\nGeld zurück nur, wenn es keine\nKleinigkeit ist. Klagen bis 3 Monate\nnach Fristende.", .ende, "NOR40237219", linkAbgb `stehtZu⟩
  | .beweisen => ⟨"p-beweisen", "Ja, aber Sie müssen beweisen, dass\nder Mangel schon bei Übergabe da war.\nZuerst Reparatur oder Austausch; dann\nPreis mindern, Geld zurück nur bei\nmehr als einer Kleinigkeit. Klagen\nbis 3 Monate nach Fristende.", .ende, "NOR40237219", linkAbgb `stehtZu⟩
  | .nachfragen => ⟨"p-nachfragen", "Offen: Schreiben Sie dem Verkäufer\nsofort, was fehlt, und heben Sie\nInserat und Nachrichten auf.", .ende, "NOR40237220", linkVerj `verjaehrungEnde⟩

def artDiagramm : Diagramm :=
  zeichnen "Die Ware ist mangelhaft: Welcher Kauf war es?\nUnsicher bei einer Frage? Melden Sie den Mangel sofort schriftlich." Blatt.kasten (artBaum (.blatt .weiter))

def fristDiagramm : Diagramm :=
  zeichnen "Beim Unternehmen gekauft: Gibt es noch Gewährleistung?\nUnsicher bei einer Frage? Melden Sie den Mangel sofort schriftlich." Blatt.kasten fristTeil

def behelfDiagramm : Diagramm :=
  zeichnen "Was darf ich verlangen? Zuerst Reparatur oder Austausch, dann Preis oder Geld zurück.\nKlagefrist: Gewährleistungsfrist plus 3 Monate. Schreiben allein wahrt sie nicht." BlattB.kasten behelfBaum

def privatDiagramm : Diagramm :=
  zeichnen "Von privat gekauft: Gibt es Gewährleistung?\nUnsicher bei einer Frage? Melden Sie den Mangel sofort schriftlich." BlattP.kasten privatBaum

/-! ## Vergleich mit dem Modell -/

/-- Lage eines Verbraucherkaufs, der Ware, ab 2022, mit Mangel. -/
def lageW (zeit : Zeit) (verkuerzt repariert verjaehrt : Wertung) : Lage :=
  ⟨.unternehmerAnVerbraucher, .ware, .nein, .ja, zeit, verkuerzt, repariert, verjaehrt⟩

/-- **Satz:** Die Antworten zu Ware, digitaler Leistung, Tier und Haus passen zu `VGG.Geltungsbereich.anwendung`, und die Jahresfrage zu `ABGB.Gewaehrleistung.regelwerk`. -/
theorem mangel_gegenstand_wie_modell (d : Datum) (g : Geltungsbereich.Gegenstand) (hg : g = .ware ∨ g = .wareMitDigitalemElement) :
    Geltungsbereich.anwendung { verbrauchergeschaeft := true, gegenstand := g } = .warenkauf ∧
    Geltungsbereich.anwendung { verbrauchergeschaeft := true, gegenstand := .digitaleLeistung, gegenZahlung := true } = .digitaleLeistung ∧
    auswerten { lageW .unklar .nein .nein .nein with sache := .nurDigital } fristBaum = .digital ∧
    Geltungsbereich.anwendung { verbrauchergeschaeft := true, gegenstand := .lebendesTier } = .nichtAnwendbar ∧
    auswerten { lageW .unklar .nein .nein .nein with sache := .tier } fristBaum = .tier ∧
    auswerten { lageW .unklar .nein .nein .nein with sache := .liegenschaft } fristBaum = .liegenschaft ∧
    (ABGB.Gewaehrleistung.regelwerk { verbrauchergeschaeft := true, gegenstand := g } d = .abgbVor2022 ↔
      auswerten ⟨.unternehmerAnVerbraucher, .ware, .ofBool (decide (d.jahr < 2022)), .nein, .unklar, .nein, .nein, .nein⟩ fristBaum = .altesRecht) := by
  refine ⟨by rcases hg with h | h <;> subst h <;> rfl, rfl, rfl, rfl, rfl, rfl, ?_⟩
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

/-- Die Antwort auf die Zeitfrage zum Monat (ab Übergabe, ab 1 gezählt), in dem der Mangel auftritt. -/
def zeitZuMonat (m : Nat) : Zeit := if m ≤ 12 then .imErstenJahr else if m ≤ 24 then .imZweitenJahr else .spaeter

/-- **Satz:** Für jeden Monat, jede Verkürzung und jede Reparatur (Kauf ab Oktober 2026): Der Baum sagt ‚Händler beweist‘ oder ‚Sie beweisen‘ genau dann, wenn der Monat innerhalb von `VGG.Frist.fristMonate` liegt.
    Die Reparaturfrage heißt nach zwei Jahren ‚und kam der Mangel binnen drei Jahren?‘. -/
theorem mangel_fristen_wie_modell (m : Nat) (verk rep : Bool) :
    let r := auswerten (lageW (zeitZuMonat m) (.ofBool verk) (.ofBool (rep && decide (m ≤ 36))) .nein) fristBaum
    (r = .vermutet ∨ r = .beweisen) ↔ m ≤ Frist.fristMonate .ab1Oktober2026 verk (if rep then 1 else 0) := by
  have hf : Frist.fristMonate .ab1Oktober2026 verk (if rep then 1 else 0) = (if verk then 12 else 24) + (if rep then 12 else 0) := by
    unfold Frist.fristMonate; cases rep <;> simp
  dsimp only
  rw [hf]
  unfold zeitZuMonat
  by_cases h1 : m ≤ 12
  · rw [ite_eq_left h1]
    have e : auswerten (lageW .imErstenJahr (.ofBool verk) (.ofBool (rep && decide (m ≤ 36))) .nein) fristBaum = .vermutet := rfl
    rw [e]
    refine ⟨fun _ => ?_, fun _ => Or.inl rfl⟩
    cases verk <;> cases rep <;> simp <;> omega
  · rw [ite_eq_right h1]
    by_cases h2 : m ≤ 24
    · rw [ite_eq_left h2, decide_eq_true (show m ≤ 36 by omega)]
      have e : auswerten (lageW .imZweitenJahr (.ofBool verk) (.ofBool (rep && true)) .nein) fristBaum =
          if verk && !rep then .fristVorbei else .beweisen := by cases verk <;> cases rep <;> rfl
      rw [e]
      cases verk <;> cases rep <;> simp <;> omega
    · rw [ite_eq_right h2]
      by_cases h3 : m ≤ 36
      · rw [decide_eq_true h3]
        have e : auswerten (lageW .spaeter (.ofBool verk) (.ofBool (rep && true)) .nein) fristBaum =
            if !verk && rep then .beweisen else .fristVorbei := by cases verk <;> cases rep <;> rfl
        rw [e]
        cases verk <;> cases rep <;> simp <;> omega
      · rw [decide_eq_false h3]
        have e : auswerten (lageW .spaeter (.ofBool verk) (.ofBool (rep && false)) .nein) fristBaum = .fristVorbei := by
          cases verk <;> cases rep <;> rfl
        rw [e]
        cases verk <;> cases rep <;> simp <;> omega

/-- **Satz:** Die Zahlen in den Fragen: Verkürzt 12 Monate, sonst 24, nach einer Reparatur (Kauf ab Oktober 2026) 36; verkürzt und repariert 24, ältere Verträge ohne Verlängerung. -/
theorem mangel_fristzahlen :
    Frist.fristMonate .ab1Oktober2026 true 0 = 12 ∧ Frist.fristMonate .ab1Oktober2026 false 0 = 24 ∧ Frist.fristMonate .ab1Oktober2026 false 1 = 36 ∧
    Frist.fristMonate .ab1Oktober2026 true 1 = 24 ∧ Frist.fristMonate .bis30September2026 false 1 = 24 ∧
    auswerten (lageW .imErstenJahr .nein .nein .ja) fristBaum = .verjaehrtOffen := by
  refine ⟨?_, ?_, ?_, ?_, ?_, rfl⟩ <;> decide

/-- **Modellsatz** (nicht über den Baum) zur Verjährungsfrage, `VGG.Frist.einredeMoeglich`: Übergabe 10. März 2025, zwei Jahre, plus drei Monate: am 10. Juni 2027 noch rechtzeitig, am Tag danach nicht. -/
theorem mangel_verjaehrung_grenze :
    Frist.einredeMoeglich ⟨2027, 6, 10⟩ ⟨2025, 3, 10⟩ 24 = .ja ∧ Frist.einredeMoeglich ⟨2027, 6, 11⟩ ⟨2025, 3, 10⟩ 24 = .nein := by
  decide +kernel

/-- **Satz:** Zu jeder Lage der Gründe und der Abhilfen: Der Baum sagt Preisminderung oder Auflösung genau bei dem, was `behelfeW` bejaht; ohne Grund bleibt es bei Verbesserung oder Austausch
    (außer wenn keines geht, `behelf_keine_abhilfe`). -/
theorem behelf_wie_modell (v a : Behelfe.Abhilfelage) (g : Behelfe.Sekundaergruende) (q : Bool) (x : Abhilfen) (hx : x ≠ .keine) :
    let l : LageB := ⟨g.vorhanden, .ofBool q, x⟩
    (auswerten l behelfBaum = .minderungOderAufloesung ↔ Behelfe.behelfeW true v a g q .aufloesung = .ja) ∧
    (auswerten l behelfBaum = .minderung ∨ auswerten l behelfBaum = .minderungOderAufloesung ↔ Behelfe.behelfeW true v a g q .preisminderung = .ja) ∧
    (g.vorhanden = .nein → Behelfe.behelfeW true v a g q .preisminderung = .nein ∧
      (auswerten l behelfBaum = match x with | .beide => .wahl | .eine => .dieAndere | _ => .offenGrund)) := by
  have e : ∀ (w : Wertung) (q : Bool) (x : Abhilfen), auswerten ⟨w, .ofBool q, x⟩ behelfBaum =
      (match w, x with
        | .ja, _ => if q then .minderung else .minderungOderAufloesung
        | .nein, .beide => .wahl
        | .nein, .eine => .dieAndere
        | .nein, .keine => if q then .minderung else .minderungOderAufloesung
        | _, _ => .offenGrund) := by
    intro w q x; cases w <;> cases q <;> cases x <;> rfl
  dsimp only
  rw [e]
  cases h : g.vorhanden <;> cases q <;> cases x <;> first | exact absurd rfl hx | simp [Behelfe.behelfeW, h, Wertung.ofBool, Wertung.und]

/-- **Satz:** Geht keine Abhilfe und verweigert der Händler sie, so bejaht `behelfeW` die Minderung, die Auflösung nur ohne erwiesene Kleinigkeit, und der Baum führt ohne weiteren Grund dorthin. -/
theorem behelf_keine_abhilfe (q : Bool) (w : Wertung) (hw : w = .nein) :
    let g : Behelfe.Sekundaergruende := { Behelfe.keineGruende with unternehmerVerweigert := true }
    Behelfe.behelfeW true Behelfe.unmoeglich Behelfe.unmoeglich g q .preisminderung = .ja ∧
    (Behelfe.behelfeW true Behelfe.unmoeglich Behelfe.unmoeglich g q .aufloesung = .ja ↔ q = false) ∧
    auswerten ⟨w, .ofBool q, .keine⟩ behelfBaum = (if q then .minderung else .minderungOderAufloesung) := by
  subst hw
  cases q <;> refine ⟨by decide, by decide, rfl⟩

/-- **Satz:** Beide Abhilfen möglich und verhältnismäßig: Dann sind Reparatur und Austausch wählbar; ist eine unmöglich, bleibt die andere. -/
theorem behelf_wahl_wie_modell (g : Behelfe.Sekundaergruende) (q : Bool) :
    Behelfe.behelfeW true Behelfe.beideMoeglich Behelfe.beideMoeglich g q .verbesserung = .ja ∧
    Behelfe.behelfeW true Behelfe.beideMoeglich Behelfe.beideMoeglich g q .austausch = .ja ∧
    Behelfe.behelfeW true Behelfe.unmoeglich Behelfe.beideMoeglich g q .verbesserung = .nein ∧
    Behelfe.behelfeW true Behelfe.unmoeglich Behelfe.beideMoeglich g q .austausch = .ja := ⟨rfl, rfl, rfl, rfl⟩

/-- Lage beim Privatkauf: keine Liegenschaft, kein Verzicht, nicht sichtbar, in der Frist, nicht verjährt. -/
def lageP (inFrist sechs : Wertung) : LageP := ⟨.nein, .keiner, .nein, .nein, inFrist, .nein, sechs⟩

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

/-- **Satz:** Voller Verzicht: Der Baum sagt ‚keine Gewährleistung‘ genau dann, wenn `anspruch929` in der Lesart mit Zusage ausschließt. Offensichtlicher Mangel ohne Verzicht: genau dann, wenn
    `gewaehrleistung928` ausschließt. Mit Zusage oder Arglist geht es in beiden Fällen zu den Fristen. -/
theorem privat_verzicht_wie_modell (z g : Bool) :
    (auswerten ⟨.nein, .ganz, .ofBool z, .nein, .ja, .nein, .ja⟩ privatBaum = .ausgeschlossen ↔
      ABGB.GewaehrleistungFaelle.anspruch929 .mitZusage .nein .ja (.ofBool z) = .ausgeschlossen) ∧
    (auswerten ⟨.nein, .keiner, .ofBool (g || z), .ja, .ja, .nein, .ja⟩ privatBaum = .ausgeschlossen ↔
      ABGB.GewaehrleistungFaelle.gewaehrleistung928 .ja .nein (.ofBool g) (.ofBool z) = .ausgeschlossen) := by
  cases z <;> cases g <;> decide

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

/-- **Satz:** Jedes Ergebnis der Bilder ist erreichbar. -/
theorem mangel_jedes_blatt :
    [(⟨.privatAnPrivat, .ware, .nein, .ja, .unklar, .nein, .nein, .nein⟩ : Lage), ⟨.anderes, .ware, .nein, .ja, .unklar, .nein, .nein, .nein⟩,
      ⟨.unternehmerAnVerbraucher, .nurDigital, .nein, .ja, .unklar, .nein, .nein, .nein⟩, ⟨.unternehmerAnVerbraucher, .tier, .nein, .ja, .unklar, .nein, .nein, .nein⟩,
      ⟨.unternehmerAnVerbraucher, .ware, .ja, .ja, .unklar, .nein, .nein, .nein⟩, ⟨.unternehmerAnVerbraucher, .ware, .nein, .nein, .unklar, .nein, .nein, .nein⟩,
      lageW .imErstenJahr .nein .nein .nein, lageW .imZweitenJahr .nein .nein .nein, lageW .imErstenJahr .nein .nein .ja, lageW .imZweitenJahr .ja .nein .nein,
      lageW .unklar .nein .nein .nein, { lageW .unklar .nein .nein .nein with sache := .liegenschaft }].map (auswerten · fristBaum) =
      [.privatBild, .anderesGeschaeft, .digital, .tier, .altesRecht, .keinMangel, .vermutet, .beweisen, .verjaehrtOffen, .fristVorbei, .nachfragen, .liegenschaft] ∧
    [(⟨.ja, .ja, .beide⟩ : LageB), ⟨.ja, .nein, .beide⟩, ⟨.nein, .nein, .eine⟩, ⟨.nein, .nein, .beide⟩, ⟨.offen, .nein, .beide⟩].map (auswerten · behelfBaum) =
      [.minderung, .minderungOderAufloesung, .dieAndere, .wahl, .offenGrund] ∧
    [(⟨.nein, .ganz, .nein, .nein, .ja, .nein, .ja⟩ : LageP), lageP .nein .ja, ⟨.nein, .keiner, .nein, .nein, .ja, .ja, .ja⟩,
      lageP .ja .ja, lageP .ja .nein, ⟨.nein, .unklar, .nein, .nein, .ja, .nein, .ja⟩, ⟨.ja, .keiner, .nein, .nein, .ja, .nein, .ja⟩].map (auswerten · privatBaum) =
      [.ausgeschlossen, .vorbei, .verjaehrtOffen, .vermutet, .beweisen, .nachfragen, .liegenschaft] := by
  decide +kernel

theorem mangel_anfang :
    (artDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["von"] ∧
    (fristDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["alt2022"] ∧
    (behelfDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["grund"] ∧
    (privatDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["haus"] := by decide +kernel

/-- **Satz:** Jeder Kasten ‚Offen‘ steht in seinem Bild. -/
theorem mangel_offen_sichtbar :
    offeneGezeichnet Blatt.kasten [artBaum (.blatt .weiter)] = true ∧ offeneGezeichnet Blatt.kasten [fristTeil] = true ∧ offeneGezeichnet BlattB.kasten [behelfBaum] = true ∧
    offeneGezeichnet BlattP.kasten [privatBaum] = true := by decide +kernel

theorem mangel_verlinkt :
    alleKnotenVerlinkt artDiagramm = true ∧ alleKnotenVerlinkt fristDiagramm = true ∧ alleKnotenVerlinkt behelfDiagramm = true ∧ alleKnotenVerlinkt privatDiagramm = true := by
  decide +kernel

theorem mangel_wohlgeformt : artDiagramm.Wohlgeformt ∧ fristDiagramm.Wohlgeformt ∧ behelfDiagramm.Wohlgeformt ∧ privatDiagramm.Wohlgeformt := by
  decide +kernel

/-- **Satz:** Von jedem Kasten führt zu jeder Antwort höchstens ein Pfeil. -/
theorem mangel_pfeile_eindeutig :
    (artDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧
    (fristDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (behelfDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧
    (privatDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup := by
  decide +kernel

end AustrianLawLean.VGG.DiagrammMangel
