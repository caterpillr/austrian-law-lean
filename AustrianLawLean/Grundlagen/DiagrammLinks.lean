import AustrianLawLean.Grundlagen.Diagramm

/-!
# Diagramme: Links auf Code und Norm, Wege durch ein Diagramm

Dieses Modul zitiert keine Norm und keine Entscheidung. Es ist Technik für die Diagramme der Seite ‚Zivilprozess (ZPO)‘ (und die Links der Seite
‚Abläufe‘): Es baut die **Adressen**, die ein Knoten eines `Diagramm` trägt (`Knoten.url`, `Knoten.ris`, `Diagramm.Knoten.linkTeil`), und es liefert
die allgemeinen Bausteine für **Wege** durch ein Diagramm, die die Diagramme der ZPO gemeinsam brauchen.

## Was modelliert ist

* **`docs`:** die Adresse einer Deklaration in der API-Dokumentation, relativ zur Wurzel der Webseite (`docs/AustrianLawLean/ZPO/Klage226.html#AustrianLawLean.ZPO.Klage226.klageinhalt`). Die
  Namen werden als Namen geschrieben (``` ``X ```), den der Compiler gegen die Umgebung prüft: Eine umbenannte oder gelöschte Deklaration
  bricht den Bau dieses Moduls, ein Tippfehler im Namen ebenso. Ob die Seite des Moduls und der Anker dort stehen, prüft `verify/check_links.sh` am Bau der
  Webseite.
* **`risUrl`:** die Adresse des Textes einer Bestimmung im RIS aus ihrer Dokumentnummer (`NOR…`).
* **`verweis`:** ein Knoten mit beiden Links.
* **Wege:** `hatKante`, `folgtKanten` (jedes Paar aufeinanderfolgender Knoten eines Weges ist eine Kante des Diagramms) und `markiere` (die Knoten eines Weges sind
  `aktuell`, dicker Rand); `alleKnotenVerlinkt` (jeder Knoten hat einen Link).
* **Antworten auf einem Weg:** `antwortenAufWeg` liest die Beschriftungen ‚ja‘, ‚nein‘ und ‚offen‘ der Kanten eines Weges aus dem Diagramm; `bisErstesJa` ist die Antwortfolge einer Reihe von Fragen.
  Die Diagramme der ZPO beweisen damit, dass das ‚ja‘ und ‚nein‘ an den Kanten zu den Prüfungen der Funktionen passt (nicht der Text der Fragen im Knoten).

## Befunde

* **Die Markierung eines Weges ändert nur die Ränder (`markiere_aktuell_iff`, `markiere_kanten`, `markiere_verlinkt`):** Ein Knoten ist nach `markiere` genau dann `aktuell`, wenn seine
  Kennung auf dem Weg liegt; die Kanten bleiben, und ein verlinktes Diagramm bleibt verlinkt.
* **Ein verlinktes Diagramm schreibt jeden Link in seinen DOT-Text (`alleKnotenVerlinkt_zeile`):** Ist `alleKnotenVerlinkt` wahr, beginnt das Link-Attribut jedes Knotens mit
  seiner Adresse; kein Knoten geht ohne Link in den Export.

## Nicht modelliert

* Ob die Seite eines Moduls auf der Webseite wirklich besteht, prüft kein Satz hier (siehe oben).
* Links auf einen einzelnen Paragraphen der Webseite gibt es nicht: Die Seiten ‚Gesetze‘ haben Anker nur für die Gliederung; ein Paragraph ist dort eine Tabellenzeile ohne Anker.
  Der Weg zu einem Paragraphen führt über den Link ins RIS (`risUrl`) und den auf die Deklaration, die ihn modelliert (`docs`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Adressen für Diagramme (Link auf die Deklaration in der API und auf den Text im RIS) und Wege durch ein Diagramm | `markiere_aktuell_iff`, `alleKnotenVerlinkt_zeile`, `markiere_verlinkt`

namespace AustrianLawLean.Grundlagen.DiagrammLinks

open Grundlagen.Diagramm

/-- Ein Name als Text, die Teile durch `trenner` getrennt (ohne Maskierung; die Namen dieser Bibliothek haben keine Sonderzeichen). Rekursiv über den Namen,
    damit der Kernel die Aussagen unten ausrechnet. -/
def nameText (trenner : String) : Lean.Name → String
  | .anonymous => ""
  | .str .anonymous s => s
  | .str p s => nameText trenner p ++ trenner ++ s
  | .num p n => nameText trenner p ++ trenner ++ toString n

/-- Die Seite eines Moduls in der API-Dokumentation, relativ zur Wurzel der Webseite: `docs/` mit dem Modulnamen als Pfad. -/
def seite (modul : Lean.Name) : String :=
  "docs/" ++ nameText "/" modul ++ ".html"

/-- Die Adresse einer Deklaration in der API-Dokumentation: die Seite ihres Moduls, dahinter der volle Name als Anker. -/
def docs (modul decl : Lean.Name) : String :=
  seite modul ++ "#" ++ nameText "." decl

/-- Die Anwendung des RIS zu einer Dokumentnummer: Landesnormen beginnen mit `L` (`LWI…`, `LNO…`), Bundesnormen mit `NOR`. -/
def risAnwendung (nor : String) : String :=
  if nor.toList.head? == some 'L' then "Landesnormen" else "Bundesnormen"

/-- Die Adresse des Textes einer Bestimmung im RIS aus ihrer Dokumentnummer (`NOR…`, für Landesrecht `L…`). -/
def risUrl (nor : String) : String :=
  "https://www.ris.bka.gv.at/Dokumente/" ++ risAnwendung nor ++ "/" ++ nor ++ "/" ++ nor ++ ".html"

/-- Der Link ins RIS zu einer Dokumentnummer; ist sie leer (keine Bestimmung des Gesetzes, etwa ein Verfahrensschritt ohne eigene Norm), gibt es keinen. -/
def risOderLeer (nor : String) : String :=
  if nor.isEmpty then "" else risUrl nor

/-- Ein Knoten mit Link auf die Deklaration `decl` im Modul `modul` und, wenn `nor` nicht leer ist, auf den Text der Bestimmung `nor` im RIS. -/
def verweis (k : Knoten) (modul decl : Lean.Name) (nor : String := "") : Knoten :=
  { k with url := docs modul decl, ris := risOderLeer nor }

/-- Ein Knoten mit Link auf eine Stelle der Webseite (`seite#anker`, relativ zur Wurzel) und, wenn `nor` nicht leer ist, auf die Bestimmung im RIS. -/
def stelle (k : Knoten) (ziel : String) (nor : String := "") : Knoten :=
  { k with url := ziel, ris := risOderLeer nor }

/-- Eine Zahl mit Tausendertrennung durch Leerzeichen (`75000` wird `75 000`). -/
def tausender (n : Nat) : String :=
  if _h : n < 1000 then toString n
  else
    let rest := n % 1000
    tausender (n / 1000) ++ " " ++ (if rest < 10 then "00" else if rest < 100 then "0" else "") ++ toString rest
termination_by n
decreasing_by omega

/-- Ein Betrag in Cent als ganze Euro mit Tausendertrennung (`7500000` wird `75 000 €`). Die Cent unter einem Euro fallen weg; alle Grenzen, die damit
    beschriftet werden, sind ganze Euro (`euroText_beispiele`). -/
def euroText (cent : Nat) : String :=
  tausender (cent / 100) ++ " €"

/-- **Beispiele:** Die Grenzen der ZPO als Text. -/
theorem euroText_beispiele :
    euroText 7500000 = "75 000 €" ∧ euroText 500000 = "5 000 €" ∧ euroText 270000 = "2 700 €" ∧ euroText 350000 = "3 500 €" ∧
    euroText 3000000 = "30 000 €" ∧ euroText 100 = "1 €" := by
  decide +kernel

/-- **Beispiel zu `docs`:** Die Adresse einer Deklaration besteht aus der Seite ihres Moduls und dem vollen Namen als Anker. -/
theorem docs_beispiel :
    docs `AustrianLawLean.ZPO.Klage226 `AustrianLawLean.ZPO.Klage226.klageinhalt =
      "docs/AustrianLawLean/ZPO/Klage226.html#AustrianLawLean.ZPO.Klage226.klageinhalt" := by
  decide +kernel

/-- Gibt es im Diagramm eine Kante von `a` nach `b`? -/
def hatKante (d : Diagramm) (a b : String) : Bool :=
  d.kanten.any fun k => k.von == a && k.nach == b

/-- Folgt jedes aufeinanderfolgende Paar der Liste einer Kante des Diagramms? -/
def folgtKanten (d : Diagramm) : List String → Bool
  | a :: b :: rest => hatKante d a b && folgtKanten d (b :: rest)
  | _ => true

/-- Die Beschriftung der ersten Kante von `a` nach `b` (leer, wenn es keine gibt). -/
def kantenText (d : Diagramm) (a b : String) : String :=
  match d.kanten.find? (fun k => k.von == a && k.nach == b) with
  | some k => k.beschriftung
  | none => ""

/-- Die **Antworten** auf einem Weg: die Beschriftungen ‚ja‘, ‚nein‘ und ‚offen‘ der Kanten, in der Reihenfolge des Weges (andere Beschriftungen, etwa Fristen, fehlen).
    Sie werden aus dem Diagramm gelesen, nicht aus der Funktion, die den Weg bestimmt. -/
def antwortenAufWeg (d : Diagramm) : List String → List String
  | a :: b :: rest =>
    (if kantenText d a b == "ja" || kantenText d a b == "nein" || kantenText d a b == "offen" then [kantenText d a b] else []) ++ antwortenAufWeg d (b :: rest)
  | _ => []

/-- Die Antworten auf eine Reihe von Fragen, die der Reihe nach gestellt werden, bis die erste bejaht wird: ‚nein‘ für jede verneinte, am Ende ‚ja‘ für die bejahte (keine
    bejahte: nur ‚nein‘). So lautet die Antwortfolge eines Entscheidungsbaums, dessen ‚ja‘ den Baum verlässt. -/
def bisErstesJa : List Bool → List String
  | [] => []
  | true :: _ => ["ja"]
  | false :: rest => "nein" :: bisErstesJa rest

/-- **Beispiel:** Die Antworten brechen bei der ersten Bejahung ab. -/
theorem bisErstesJa_beispiel :
    bisErstesJa [false, false, true, true] = ["nein", "nein", "ja"] ∧ bisErstesJa [false, false] = ["nein", "nein"] ∧ bisErstesJa [] = [] := by
  decide

/-- Das Diagramm mit der Markierung eines Weges: Die Knoten, deren Kennung auf dem Weg liegt, sind `aktuell` (dicker Rand); sonst bleibt alles gleich. -/
def markiere (d : Diagramm) (weg : List String) : Diagramm :=
  { d with knoten := d.knoten.map fun k => { k with aktuell := weg.contains k.id } }

/-- **Satz (Markierung):** Ein Knoten von `markiere d weg` ist genau dann markiert, wenn seine Kennung auf dem Weg liegt. -/
theorem markiere_aktuell_iff (d : Diagramm) (weg : List String) (k : Knoten) (hk : k ∈ (markiere d weg).knoten) :
    k.aktuell = true ↔ k.id ∈ weg := by
  simp only [markiere, List.mem_map] at hk
  obtain ⟨k0, _, rfl⟩ := hk
  simp

/-- **Satz (die Kanten bleiben):** Die Markierung ändert die Kanten nicht. -/
theorem markiere_kanten (d : Diagramm) (weg : List String) : (markiere d weg).kanten = d.kanten := rfl

/-- Hat jeder Knoten einen Link (`url` nicht leer)? -/
def alleKnotenVerlinkt (d : Diagramm) : Bool :=
  d.knoten.all fun k => !k.url.isEmpty

/-- **Satz (Markierung und Links):** Die Markierung ändert die Links nicht: `markiere d weg` ist genau dann verlinkt, wenn `d` es ist. -/
theorem markiere_verlinkt (d : Diagramm) (weg : List String) :
    alleKnotenVerlinkt (markiere d weg) = alleKnotenVerlinkt d := by
  simp only [alleKnotenVerlinkt, markiere, List.all_map]
  rfl

/-- **Satz (jeder Link steht im Export):** Ist jeder Knoten verlinkt, beginnt für jeden Knoten das Link-Attribut seiner DOT-Zeile mit `URL` und seiner Adresse. -/
theorem alleKnotenVerlinkt_zeile (d : Diagramm) (h : alleKnotenVerlinkt d = true) (k : Knoten) (hk : k ∈ d.knoten) :
    (", URL=\"" ++ maskiere k.url ++ "\"").toList <+: k.linkTeil.toList := by
  have h1 : k.url.isEmpty = false := by
    have := List.all_eq_true.mp h k hk
    simpa using this
  exact linkTeil_beginnt_mit_url k h1

end AustrianLawLean.Grundlagen.DiagrammLinks
