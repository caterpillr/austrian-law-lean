import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.WrBO.KurzfristigeVermietung

/-!
# Entscheidungsbaum: Darf ich meine Eigentumswohnung kurzfristig vermieten?

Der Baum zur Bauordnung für Wien (`bauordnung`) ist ein Wert: Knoten mit Frage, Bedingungen (Text, Norm
im Kasten, Test auf `Vermietung`) und je einem Teilbaum für ‚ja‘, ‚nein‘ und ‚unbekannt‘. Aus diesem
Wert entstehen der Prüfer (`auswerten`) und die Zeichnung (`diagramm`, Seite
`diagramme/kurzzeitvermietung.html`). Der Satz `baum_wie_erlaubnis` zeigt für jede Vermietung, auch mit
unbekannten Angaben: `auswerten` liefert dasselbe wie `KurzfristigeVermietung.erlaubnis`.

## Unbekanntes und Reihenfolge

Die drei Bedingungen des § 119 Abs 2a lit b stehen in **einem** Kasten, ebenso die fünf Voraussetzungen
der Ausnahme. Das ist Absicht: Eine feststehend verletzte Bedingung entscheidet auch dann, wenn andere
unbekannt sind (Kleene-‚und‘). Drei Fragen hintereinander, die bei der ersten unbekannten Angabe
abbrechen, gäben dann ‚offen‘, wo der Prüfer zur Ausnahme weitergeht.

## Zwei Fragen ohne Beweis

Die beiden ersten Fragen (Wien; Zustimmung im Haus nach § 16 Abs 2 WEG 2002) stehen vor dem Baum und
sind von Hand gesetzt. `Vermietung` hat dafür keine Angaben, und `baum_wie_erlaubnis` sagt nichts über
sie. Dass die kurzzeitige Vermietung einer Wohnung grundsätzlich eine Widmungsänderung ist, stammt aus
OGH 5 Ob 2/25t (zitiert in `Pruefungen/Wohnungseigentumsvertrag.lean`). Fragetexte sind von Hand
geschrieben; dass sie die Tests richtig wiedergeben, ist nicht bewiesen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Entscheidungsbaum zur kurzfristigen Vermietung einer Wohnung in Wien als Diagramm | `baum_wie_erlaubnis`, `jede_antwort_hat_pfeil`

set_option autoImplicit false

namespace AustrianLawLean.WrBO.DiagrammKurzzeitvermietung

open AustrianLawLean.Grundlagen.Diagramm
open AustrianLawLean.Grundlagen.DiagrammLinks (docs hatKante alleKnotenVerlinkt)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.WrBO.KurzfristigeVermietung

/-- Eine Bedingung in einem Kasten: ihr Text und ihr Test auf der Vermietung. -/
structure Bedingung where
  /-- Text im Kasten. -/
  text : String
  /-- Ob die Bedingung erfüllt ist; unbekannt ist `offen`. -/
  test : Vermietung → Wertung

/-- Eine Frage des Baums: erfüllt sind entweder alle Bedingungen, oder eine nicht, oder es ist offen. -/
structure Frage where
  /-- Kennung im Diagramm. -/
  id : String
  /-- Die Frage. -/
  text : String
  /-- Die Norm, unter der Frage. -/
  norm : String
  /-- Die Bedingungen, alle zugleich verlangt. -/
  bedingungen : List Bedingung
  /-- Deklaration im Modul `KurzfristigeVermietung`, die der Kasten zeigt. -/
  decl : Lean.Name
  /-- Dokumentnummer des Gesetzestexts im RIS. -/
  dok : String

/-- Alle Bedingungen zusammen (Kleene-‚und‘): ein `nein` entscheidet, sonst macht ein Unbekanntes offen. -/
def alle (v : Vermietung) : List Bedingung → Wertung
  | [] => .ja
  | b :: rest => (b.test v).und (alle v rest)

/-- Der Baum: ein Ergebnis oder eine Frage mit je einem Teilbaum für ‚ja‘, ‚nein‘ und ‚unbekannt‘. -/
inductive Baum where
  /-- Ende: Ergebnis. -/
  | blatt (ergebnis : Erlaubnis)
  /-- Frage mit drei Antworten. -/
  | frage (f : Frage) (ja nein unbekannt : Baum)

/-- Der Teilbaum zu einer Antwort. -/
def Baum.kind (w : Wertung) : Baum → Baum
  | .blatt e => .blatt e
  | .frage _ j n u => match w with
    | .ja => j
    | .nein => n
    | .offen => u

/-- Der Prüfer: den Fragen folgen bis zum Ergebnis. -/
def auswerten (v : Vermietung) : Baum → Erlaubnis
  | .blatt e => e
  | .frage f j n u => match alle v f.bedingungen with
    | .ja => auswerten v j
    | .nein => auswerten v n
    | .offen => auswerten v u

/-- § 119 Abs 2a: ab wann das Modell antwortet. -/
def fragStichtag : Frage :=
  { id := "stichtag", text := "Geht es um die Zeit ab\n10. November 2026?", norm := "LGBl. für Wien Nr. 40/2026",
    bedingungen := [{ text := "", test := fun v => Wertung.ofBool (imModellierten v.stichtag) }],
    decl := ``imModellierten, dok := "LWI40018420" }

/-- § 119 Abs 2a: Ortstaxepflicht. -/
def fragOrtstaxe : Frage :=
  { id := "ortstaxe", text := "Müssen Sie dafür\nOrtstaxe zahlen?", norm := "§ 119 Abs 2a BO für Wien",
    bedingungen := [{ text := "", test := fun v => vielleicht v.ortstaxepflichtig }],
    decl := ``erlaubnis, dok := "LWI40018420" }

/-- § 119 Abs 2a lit b: Dauer, Wohnsitz, keine andere Wohnung. -/
def fragLitB : Frage :=
  { id := "litB", text := "Trifft alles zu?", norm := "§ 119 Abs 2a lit b\nBO für Wien",
    bedingungen :=
      [ { text := "höchstens 90 Tage\nim Kalenderjahr",
          test := fun v => vielleicht (v.tageImJahr.map hoechstensNeunzigTage) },
        { text := "Sie behalten dort\nIhren Wohnsitz", test := fun v => vielleicht v.wohnsitzBleibt },
        { text := "keine andere Wohnung\nin Wien so vermietet",
          test := fun v => vielleicht (v.andereWohnungInWien.map (!·)) } ],
    decl := ``litB, dok := "LWI40018420" }

/-- § 7a Abs 3: Wohnzone, gefragt nur für die Vermietung innerhalb der lit b. -/
def fragWohnzone : Frage :=
  { id := "wohnzone", text := "Liegt die Wohnung\nin einer Wohnzone?", norm := "§ 7a Abs 3 BO für Wien",
    bedingungen := [{ text := "", test := fun v => vielleicht v.wohnzone }],
    decl := ``erlaubnis, dok := "LWI40018419" }

/-- § 129 Abs 1a Z 1 bis 4: Voraussetzungen der Ausnahmebewilligung. -/
def fragAusnahme : Frage :=
  { id := "ausnahme", text := "Für eine Ausnahme:\nTrifft alles zu?", norm := "§ 129 Abs 1a Z 1 bis 4\nBO für Wien",
    bedingungen :=
      [ { text := "nicht in einer\nWohnzone", test := fun v => vielleicht (v.wohnzone.map (!·)) },
        { text := "nicht auf bestimmten\nKleingartenflächen", test := fun v => vielleicht (v.kleingartenflaeche.map (!·)) },
        { text := "keine Wohnbauförderung\nfür die Errichtung", test := fun v => vielleicht (v.wohnbaufoerderung.map (!·)) },
        { text := "die meisten Wohnungen\nim Haus dienen weiter\nzum Wohnen",
          test := fun v => beide mehrzahlWohnt v.wohnungenZuWohnzwecken v.wohnungen },
        { text := "höchstens die Hälfte\nder Einheiten dient\nder Beherbergung",
          test := fun v => beide hoechstensHaelfte v.einheitenBeherbergung v.nutzungseinheiten } ],
    decl := ``ausnahmeVoraussetzungen, dok := "LWI40017756" }

/-- Kurz für das Ergebnis ‚offen‘. -/
def offen : Baum := .blatt .nichtEntschieden

/-- Der Baum der Bauordnung für Wien. -/
def bauordnung : Baum :=
  .frage fragStichtag
    (.frage fragOrtstaxe
      (.frage fragLitB
        (.frage fragWohnzone offen (.blatt .ohneBewilligung) offen)
        (.frage fragAusnahme (.blatt .nurMitAusnahmebewilligung) (.blatt .ausnahmeNichtMoeglich) offen)
        offen)
      offen offen)
    offen offen

/-- Drei Bedingungen: die Liste rechnet wie die Klammerung in `litB`. -/
theorem und_drei (a b c : Wertung) : a.und (b.und (c.und .ja)) = a.und (b.und c) := by
  cases c <;> cases b <;> cases a <;> rfl

/-- Fünf Bedingungen: die Liste rechnet wie die Klammerung in `ausnahmeVoraussetzungen`. -/
theorem und_fuenf (a b c d e : Wertung) :
    a.und (b.und (c.und (d.und (e.und .ja)))) = (a.und b).und (c.und (d.und e)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> rfl

/-- Eine einzelne Bedingung. -/
theorem und_eins (a : Wertung) : a.und .ja = a := by cases a <;> rfl

/-- **Satz (der Kasten zu lit b rechnet `litB`).** -/
theorem alle_litB (v : Vermietung) : alle v fragLitB.bedingungen = litB v := by
  simp only [fragLitB, alle, litB]; exact und_drei _ _ _

/-- **Satz (der Kasten zur Ausnahme rechnet `ausnahmeVoraussetzungen`).** -/
theorem alle_ausnahme (v : Vermietung) : alle v fragAusnahme.bedingungen = ausnahmeVoraussetzungen v := by
  simp only [fragAusnahme, alle, ausnahmeVoraussetzungen]; exact und_fuenf _ _ _ _ _

/-- **Satz (Baum und Prüfer):** Für jede Vermietung, auch mit unbekannten Angaben, liefert die
    Auswertung des gezeichneten Baums dasselbe wie `erlaubnis`. -/
theorem baum_wie_erlaubnis (v : Vermietung) : auswerten v bauordnung = erlaubnis v := by
  have h1 : alle v fragStichtag.bedingungen = Wertung.ofBool (imModellierten v.stichtag) := und_eins _
  have h2 : alle v fragOrtstaxe.bedingungen = vielleicht v.ortstaxepflichtig := und_eins _
  have h3 : alle v fragWohnzone.bedingungen = vielleicht v.wohnzone := und_eins _
  simp only [bauordnung, offen, auswerten, h1, h2, h3, alle_litB, alle_ausnahme, erlaubnis, ueberLitBHinaus]
  cases imModellierten v.stichtag
  · rfl
  · rcases v.ortstaxepflichtig with _ | (_ | _) <;> try rfl
    cases litB v
    · rcases v.wohnzone with _ | (_ | _) <;> rfl
    · cases ausnahmeVoraussetzungen v <;> rfl
    · rfl

/-! ## Die Zeichnung -/

/-- Kennung des Endknotens zu einem Ergebnis. -/
def ergebnisId : Erlaubnis → String
  | .ohneBewilligung => "erlaubt"
  | .nurMitAusnahmebewilligung => "bewilligung"
  | .ausnahmeNichtMoeglich => "nicht"
  | .nichtEntschieden => "offen"

/-- Kennung eines Teilbaums im Diagramm. -/
def Baum.kennung : Baum → String
  | .blatt e => ergebnisId e
  | .frage f _ _ _ => f.id

/-- Adresse eines Textes der Wiener Bauordnung im RIS. -/
def risWien (dok : String) : String :=
  "https://www.ris.bka.gv.at/Dokumente/Landesnormen/" ++ dok ++ "/" ++ dok ++ ".html"

/-- Ein Knoten mit Link auf eine Deklaration von `KurzfristigeVermietung` und auf den Gesetzestext. -/
def knoten (id beschriftung : String) (art : Knotenart) (decl : Lean.Name) (ris : String)
    (fuellung : Option String := none) : Knoten :=
  { id, beschriftung, art, fuellung, url := docs `AustrianLawLean.WrBO.KurzfristigeVermietung decl, ris }

/-- Der Endknoten zu einem Ergebnis: Das Wort am Anfang unterscheidet die Ergebnisse auch ohne Farbe. -/
def ergebnisKnoten : Erlaubnis → Knoten
  | .ohneBewilligung =>
    knoten "erlaubt" "ERLAUBT\nohne Bewilligung\nnach der Bauordnung\n§ 119 Abs 2a lit b" .erfuellt ``erlaubnis (risWien "LWI40018420")
  | .nurMitAusnahmebewilligung =>
    knoten "bewilligung" "NUR MIT BEWILLIGUNG\nAlle Miteigentümer\nstimmen dem konkreten\nVorhaben schriftlich zu\n(Vertragsklausel\ngenügt nicht), dann\nAusnahmebewilligung,\nhöchstens fünf Jahre\n§ 129 Abs 1a" .ende
      ``genuegtDemAntrag (risWien "LWI40017756") (some "#fdd9b5")
  | .ausnahmeNichtMoeglich =>
    knoten "nicht" "NICHT ERLAUBT\nVorbehalt: Ob eine\nnicht gewerbliche\nVermietung übliche\nWohnnutzung ist (lit a),\nist nicht geprüft.\n§§ 119 Abs 2a, 129 Abs 1a" .verletzt
      ``ueberLitBHinaus (risWien "LWI40017756")
  | .nichtEntschieden =>
    knoten "offen" "OFFEN\nDas Modell\nentscheidet nicht.\nKeine Erlaubnis\nund kein Verbot." .offen ``erlaubnis (risWien "LWI40018420")

/-- Der Kasten einer Frage: Frage, Bedingungen als Liste, Norm darunter. -/
def Frage.knoten (f : Frage) : Knoten :=
  let liste := String.join (f.bedingungen.filterMap fun b =>
    if b.text.isEmpty then none else some ("\n• " ++ b.text))
  DiagrammKurzzeitvermietung.knoten f.id (f.text ++ liste ++ "\n" ++ f.norm) .zwischen f.decl (risWien f.dok)

/-- Alle Teilbäume, der Baum selbst zuerst. -/
def Baum.teilbaeume : Baum → List Baum
  | .blatt e => [.blatt e]
  | .frage f j n u => .frage f j n u :: (j.teilbaeume ++ n.teilbaeume ++ u.teilbaeume)

/-- Die Fragen des Baums, von oben nach unten. -/
def Baum.fragen : Baum → List Frage
  | .blatt _ => []
  | .frage f j n u => f :: (j.fragen ++ n.fragen ++ u.fragen)

/-- Die Antworten einer Frage mit dem Ziel ihres Pfeils. Beim Stichtag gibt es kein ‚unbekannt‘: Der Tag
    ist in `Vermietung` immer angegeben. -/
def antworten (f : Frage) (j n u : Baum) : List (String × String) :=
  [("ja", j.kennung), ("nein", n.kennung)] ++ (if f.id == "stichtag" then [] else [("unbekannt", u.kennung)])

/-- Ein Pfeil je Ziel; führen mehrere Antworten dorthin, stehen alle daran. -/
def pfeile (von : String) (a : List (String × String)) : List Kante :=
  (a.map (·.2)).eraseDups.map fun nach =>
    { von, nach, beschriftung := " oder\n".intercalate ((a.filter (·.2 == nach)).map (·.1)) }

/-- Die Pfeile des Baums. -/
def Baum.kanten : Baum → List Kante
  | .blatt _ => []
  | .frage f j n u => pfeile f.id (antworten f j n u) ++ j.kanten ++ n.kanten ++ u.kanten

/-- Die zwei Fragen vor dem Baum und ihre Enden (von Hand, ohne Beweis, siehe Kopf). -/
def vorfragen : List Knoten :=
  [ knoten "wien" "Liegt die Wohnung in Wien?" .anfang ``erlaubnis (risWien "LWI40018420"),
    knoten "land" "NICHT ERFASST\nEs gilt das Recht\ndes jeweiligen\nBundeslandes." .ende ``erlaubnis (risWien "LWI40018420"),
    { id := "haus", art := .zwischen,
      beschriftung := "Im Haus: Stimmen alle\nanderen Eigentümer zu\n(auch vorweg im Vertrag),\noder hat das Gericht die\nZustimmung ersetzt?\n§ 16 Abs 2 WEG",
      url := docs `AustrianLawLean.WEG.Aenderung `AustrianLawLean.WEG.Aenderung.zustimmung,
      ris := AustrianLawLean.Grundlagen.DiagrammLinks.risUrl "NOR40263403" },
    { id := "hausNein", art := .verletzt,
      beschriftung := "NICHT ERLAUBT\nZuerst Zustimmung aller\neinholen oder vom\nGericht ersetzen lassen.\n§ 16 Abs 2 und\n§ 52 Abs 1 Z 2 WEG",
      url := docs `AustrianLawLean.WEG.Aenderung `AustrianLawLean.WEG.Aenderung.zustimmung,
      ris := AustrianLawLean.Grundlagen.DiagrammLinks.risUrl "NOR40263403" } ]

/-- Das Diagramm: die Vorfragen, dann der Baum. -/
def diagramm : Diagramm where
  titel := "Darf ich meine Eigentumswohnung\nkurzfristig vermieten?\nAb 1. Jänner 2027 zusätzlich:\nRegistrierung"
  richtung := .obenUnten
  knoten := vorfragen ++ bauordnung.fragen.map Frage.knoten ++
    [ .ohneBewilligung, .nurMitAusnahmebewilligung, .ausnahmeNichtMoeglich, .nichtEntschieden ].map ergebnisKnoten
  kanten :=
    [ { von := "wien", nach := "haus", beschriftung := "ja" },
      { von := "wien", nach := "land", beschriftung := "nein" },
      { von := "haus", nach := bauordnung.kennung, beschriftung := "ja" },
      { von := "haus", nach := "hausNein", beschriftung := "nein" } ] ++ bauordnung.kanten

/-- **Satz (jede Antwort hat ihren Pfeil):** Zu jeder Frage des Baums und jeder Antwort, die der Prüfer
    geben kann, führt im Diagramm ein Pfeil zu dem Teilbaum, mit dem er weiterrechnet. Ausgenommen ist
    ‚unbekannt‘ beim Stichtag, das es nicht gibt (`stichtag_nie_offen`). -/
theorem jede_antwort_hat_pfeil :
    (bauordnung.teilbaeume.all fun t => match t with
      | .blatt _ => true
      | .frage f _ _ _ => [Wertung.ja, Wertung.nein, Wertung.offen].all fun w =>
        (f.id == "stichtag" && w == .offen) || hatKante diagramm f.id (t.kind w).kennung) = true := by
  decide +kernel

/-- **Satz:** Die Frage nach dem Stichtag wird nie mit ‚unbekannt‘ beantwortet. -/
theorem stichtag_nie_offen (v : Vermietung) : alle v fragStichtag.bedingungen ≠ .offen := by
  have h : alle v fragStichtag.bedingungen = Wertung.ofBool (imModellierten v.stichtag) := und_eins _
  rw [h]; cases imModellierten v.stichtag <;> decide

/-- **Satz (jeder Knoten ist ein Link).** -/
theorem kurzzeit_diagramm_verlinkt : alleKnotenVerlinkt diagramm = true := by decide +kernel

/-- Das Diagramm ist wohlgeformt. -/
theorem kurzzeit_diagramm_wohlgeformt : diagramm.Wohlgeformt := by decide +kernel

/-- **Alle Pfeile:** von, nach und die Antworten daran. -/
theorem kurzzeit_pfeile : diagramm.kanten.map (fun k => (k.von, k.nach, k.beschriftung)) =
    [ ("wien", "haus", "ja"), ("wien", "land", "nein"), ("haus", "stichtag", "ja"), ("haus", "hausNein", "nein"),
      ("stichtag", "ortstaxe", "ja"), ("stichtag", "offen", "nein"),
      ("ortstaxe", "litB", "ja"), ("ortstaxe", "offen", "nein oder\nunbekannt"),
      ("litB", "wohnzone", "ja"), ("litB", "ausnahme", "nein"), ("litB", "offen", "unbekannt"),
      ("wohnzone", "offen", "ja oder\nunbekannt"), ("wohnzone", "erlaubt", "nein"),
      ("ausnahme", "bewilligung", "ja"), ("ausnahme", "nicht", "nein"), ("ausnahme", "offen", "unbekannt") ] := by
  decide +kernel

/-- **Der Kasten zu lit b** zeigt Frage, jede Bedingung und die Norm. -/
theorem kasten_litB : fragLitB.knoten.beschriftung =
    "Trifft alles zu?\n• höchstens 90 Tage\nim Kalenderjahr\n• Sie behalten dort\nIhren Wohnsitz\n" ++
    "• keine andere Wohnung\nin Wien so vermietet\n§ 119 Abs 2a lit b\nBO für Wien" := by
  decide +kernel

/-- **Das Diagramm in Zahlen:** 13 Knoten, davon sechs Enden. -/
theorem kurzzeit_diagramm_zaehlen : diagramm.knoten.length = 13 ∧ diagramm.endknoten.length = 6 := by decide +kernel

end AustrianLawLean.WrBO.DiagrammKurzzeitvermietung
