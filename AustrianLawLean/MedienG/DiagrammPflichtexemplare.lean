import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.MedienG.Bibliotheksstuecke

/-!
# Entscheidungsbaum: Wer muss Pflichtexemplare wohin schicken?

Zwei Bilder zur Seite `pflichtexemplare.html`. Das erste (`diagramm`) fragt, wer verpflichtet ist und was abzuliefern ist. Das zweite
(`stellenDiagramm`) zeigt je Bundesland die Stellen mit den Stückzahlen für Bücher und Zeitschriften; die Zahlen und Stellen kommen aus
`Bibliotheksstuecke.stellenDruck`.

Der Baum ist ein gerichteter Graph: `antworten` nennt je Kästchen die Antworten mit ihrem Ziel, `wahl` die Antwort, die die Angaben
(`Angaben`) geben. Aus `antworten` entstehen die Pfeile der Zeichnung, aus beiden der Weg (`weg`) und das Ergebnis (`ergebnis`). Die
Zweige der drei Verpflichteten laufen zusammen.

## Bewiesen

* `baum_wie_pflicht`: Für alle Angaben, die der Baum fragt, ist das Ergebnis am Ende des Weges gleich `pflicht` (Buch oder Zeitschrift).
  Ist das Werk nicht für einen größeren Kreis bestimmt, ist es ‚keine Pflicht‘.
* `weg_folgt_pfeilen`: Jeder Weg folgt Pfeilen der Zeichnung.
* `weg_nennt_verpflichtete`: Der Weg führt je nach Verlag über den passenden Kasten.
* `wien_kasten`: Der Kasten für Wien nennt die Zahlen aus `stellenDruck`.

## Von Hand gesetzt, ohne Beweis

Die erste Frage (Medienwerk, § 1 Abs 1 Z 3) steht in `pflicht` nicht; `Werk` setzt ein Medienwerk voraus. Ob ‚Sie‘ oder ‚der Verlag‘
genannt wird, unterscheidet `pflicht` nicht (beide sind Medieninhaber). Ein im Ausland verlegtes Werk wird als nicht im Inland erscheinend
angenommen. Amtliche Werke und Werke fremder Staaten und Organisationen (§ 50 Z 2, 3), Datenträger und reine Ton- und Filmträger kommen
in den Bildern nicht vor. Die Texte in den Kästen sind von Hand geschrieben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Entscheidungsbaum Pflichtexemplare als Diagramm (Verpflichtete, Art, Stellen je Bundesland) | `baum_wie_pflicht`, `weg_folgt_pfeilen`, `weg_nennt_verpflichtete`, `wien_kasten`

set_option autoImplicit false

namespace AustrianLawLean.MedienG.DiagrammPflichtexemplare

open AustrianLawLean.Grundlagen (Bundesland)
open AustrianLawLean.Grundlagen.Diagramm
open AustrianLawLean.Grundlagen.DiagrammLinks (docs risUrl folgtKanten alleKnotenVerlinkt)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.MedienG.Bibliotheksstuecke

/-- Wo der Verlag sitzt. -/
inductive Verlag where
  | selbst
  | andererImInland
  | ausland
  deriving DecidableEq, Repr

/-- Die Angaben, nach denen der Baum fragt. -/
structure Angaben where
  /-- Wird das Werk für einen größeren Kreis vervielfältigt? -/
  vervielfaeltigt : Bool
  verlag : Verlag
  /-- Verlag im Ausland: in Österreich gedruckt? -/
  inOesterreichGedruckt : Bool
  /-- Verlag im Ausland: ausländisches Verlagsunternehmen, dessen Werk nicht fast nur in Österreich verbreitet wird (§ 50 Z 1)? -/
  faelltUnterAusland : Wertung
  /-- Kleines Werk nach § 50 Z 4, oder keines. -/
  klein : Option Kleinwerk
  /-- Erscheint es mindestens viermal im Jahr unter demselben Namen? -/
  periodisch : Bool
  /-- Bundesland des Verlags- oder Erscheinungsorts, bei der Druckerei des Druckorts. -/
  land : Bundesland

/-- Das Werk, das zu den Angaben gehört. -/
def werk (a : Angaben) : Werk :=
  { art := if a.periodisch then .periodischesDruckwerk else .druckwerk,
    herkunft := match a.verlag, a.faelltUnterAusland with
      | .ausland, .ja => .auslaendischesMedienunternehmen .nein
      | .ausland, .offen => .auslaendischesMedienunternehmen .offen
      | _, _ => .gewoehnlich,
    klein := a.klein,
    inlandVerlegtOderErscheint := decide (a.verlag ≠ .ausland),
    inlandHergestellt := a.inOesterreichGedruckt,
    land := a.land }

/-- Die Kästen des ersten Bildes. -/
inductive Kasten where
  | massen
  | nichtMassen
  | wer
  | sie
  | verlag
  | gedruckt
  | nichtGedruckt
  | ausland
  | nichtAusland
  | auslandOffen
  | druckerei
  | klein
  | kleinBibliothek
  | kleinNichts
  | periodisch
  | buch
  | zeitschrift
  deriving DecidableEq, Repr

/-- Alle Kästen. -/
def Kasten.alle : List Kasten :=
  [.massen, .nichtMassen, .wer, .sie, .verlag, .gedruckt, .nichtGedruckt, .ausland, .nichtAusland, .auslandOffen, .druckerei, .klein,
    .kleinBibliothek, .kleinNichts, .periodisch, .buch, .zeitschrift]

/-- Die Antworten eines Kastens mit dem Ziel des Pfeils; Ergebniskästen haben keine. -/
def antworten : Kasten → List (String × Kasten)
  | .massen => [("ja", .wer), ("nein", .nichtMassen)]
  | .wer => [("ich selbst", .sie), ("Verlag in Österreich", .verlag), ("Verlag im Ausland", .gedruckt)]
  | .sie => [("", .klein)]
  | .verlag => [("", .klein)]
  | .gedruckt => [("ja", .ausland), ("nein", .nichtGedruckt)]
  | .ausland => [("ja", .nichtAusland), ("unklar", .auslandOffen), ("nein", .druckerei)]
  | .druckerei => [("", .klein)]
  | .klein => [("nein", .periodisch), ("ja, in der\nListe", .kleinBibliothek), ("ja, nicht\nin der Liste", .kleinNichts)]
  | .periodisch => [("nein", .buch), ("ja", .zeitschrift)]
  | _ => []

/-- Welche Antwort die Angaben in einem Kasten geben. -/
def wahl (a : Angaben) : Kasten → Nat
  | .massen => if a.vervielfaeltigt then 0 else 1
  | .wer => match a.verlag with
    | .selbst => 0
    | .andererImInland => 1
    | .ausland => 2
  | .gedruckt => if a.inOesterreichGedruckt then 0 else 1
  | .ausland => match a.faelltUnterAusland with
    | .ja => 0
    | .offen => 1
    | .nein => 2
  | .klein => match a.klein with
    | none => 0
    | some k => if kleinwerkAnNationalbibliothek true k then 1 else 2
  | .periodisch => if a.periodisch then 1 else 0
  | _ => 0

/-- Der Weg ab einem Kasten; `n` begrenzt die Schritte. -/
def wegAb (a : Angaben) : Nat → Kasten → List Kasten
  | 0, k => [k]
  | n + 1, k => match (antworten k)[wahl a k]? with
    | none => [k]
    | some (_, weiter) => k :: wegAb a n weiter

/-- Der Weg durch das erste Bild. -/
def weg (a : Angaben) : List Kasten := wegAb a 10 .massen

/-- Das Ergebnis am Ende des Weges: die Stellen und Stücke, verpflichtet ist bei der Druckerei der Hersteller, sonst der Medieninhaber. -/
def ergebnis (a : Angaben) : Umfang :=
  let wer : Pflichtiger := if (weg a).contains .druckerei then .hersteller else .medieninhaber
  match (weg a).getLast? with
  | some .nichtMassen | some .nichtGedruckt | some .nichtAusland | some .kleinNichts => .keine
  | some .kleinBibliothek => .pflicht wer [(.nationalbibliothek, 2)] []
  | some .buch => .pflicht wer (abzuliefern .druckwerk a.land) angebote
  | some .zeitschrift => .pflicht wer (abzuliefern .periodischesDruckwerk a.land) angebote
  | _ => .offen

/-- **Satz (Baum und Modell):** Für alle Angaben liefert der Baum dasselbe wie `pflicht`; ohne größeren Kreis ist nichts abzuliefern. -/
theorem baum_wie_pflicht (a : Angaben) : ergebnis a = if a.vervielfaeltigt then pflicht (werk a) else .keine := by
  obtain ⟨v, ver, gedr, aus, klein, per, land⟩ := a
  cases v
  · rfl
  rcases klein with _ | k
  · cases ver <;> cases gedr <;> cases aus <;> cases per <;> rfl
  · cases k <;> cases ver <;> cases gedr <;> cases aus <;> cases per <;> first | rfl | (cases land <;> rfl)

/-! ## Die Zeichnung -/

/-- Kennung eines Kastens im Diagramm. -/
def Kasten.id : Kasten → String
  | .massen => "massen"
  | .nichtMassen => "nichtMassen"
  | .wer => "wer"
  | .sie => "sie"
  | .verlag => "verlag"
  | .gedruckt => "gedruckt"
  | .nichtGedruckt => "nichtGedruckt"
  | .ausland => "ausland"
  | .nichtAusland => "nichtAusland"
  | .auslandOffen => "auslandOffen"
  | .druckerei => "druckerei"
  | .klein => "klein"
  | .kleinBibliothek => "kleinBibliothek"
  | .kleinNichts => "kleinNichts"
  | .periodisch => "periodisch"
  | .buch => "buch"
  | .zeitschrift => "zeitschrift"

/-- Ein Knoten mit Link auf eine Deklaration von `Bibliotheksstuecke` und auf den Gesetzestext. -/
def knoten (id beschriftung : String) (art : Knotenart) (decl : Lean.Name) (nor : String)
    (fuellung : Option String := none) : Knoten :=
  { id, beschriftung, art, fuellung, url := docs `AustrianLawLean.MedienG.Bibliotheksstuecke decl, ris := risUrl nor }

/-- Der Kasten zum Zeichnen. -/
def Kasten.zeichnen : Kasten → Knoten
  | .massen => knoten "massen" "Wird das Werk für einen\ngrößeren Kreis vervielfältigt?\n§ 1 Abs 1 Z 3 MedienG" .anfang
      ``selbstverlegerIstMedieninhaber "NOR40104327"
  | .nichtMassen => knoten "nichtMassen" "NICHTS abzuliefern" .ende ``selbstverlegerIstMedieninhaber "NOR40104327"
  | .wer => knoten "wer" "Wer verlegt das Werk?\n§ 43 Abs 1 und 2 MedienG" .zwischen ``pflichtiger "NOR40065033"
  | .sie => knoten "sie" "SIE liefern ab\n(Selbstverlag)" .zwischen ``pflichtiger "NOR40065033"
  | .verlag => knoten "verlag" "Der VERLAG liefert ab.\nSie müssen nichts tun." .zwischen ``pflichtiger "NOR40065033"
  | .gedruckt => knoten "gedruckt" "In Österreich gedruckt\noder sonst hergestellt?\n§ 43 Abs 2 MedienG" .zwischen ``pflichtiger "NOR40065033"
  | .nichtGedruckt => knoten "nichtGedruckt" "NICHTS abzuliefern" .ende ``pflichtiger "NOR40065033"
  | .ausland => knoten "ausland" "Ausländisches Verlagsunternehmen\nund das Werk wird nicht fast nur\nin Österreich verbreitet?\n§ 50 Z 1 MedienG" .zwischen
      ``pflicht "NOR40229363"
  | .nichtAusland => knoten "nichtAusland" "NICHTS abzuliefern" .ende ``pflicht "NOR40229363"
  | .auslandOffen => knoten "auslandOffen" "OFFEN\nDas Modell entscheidet nicht." .offen ``pflicht "NOR40229363"
  | .druckerei => knoten "druckerei" "Die DRUCKEREI liefert ab.\nSie müssen nichts tun." .zwischen ``pflichtiger "NOR40065033"
  | .klein => knoten "klein"
      "Kleines Werk?\nListe: Schülerzeitung, Fahrplan,\nAushang, Hilfsmittel in Verein,\nKultur, Religion, Wissenschaft, Amt\noder Wirtschaft, Kataloge bestimmter\nHändler\n§ 50 Z 4 MedienG, § 5 PflAV"
      .zwischen ``kleinwerkAnNationalbibliothek "NOR40109613"
  | .kleinBibliothek => knoten "kleinBibliothek"
      "NUR 2 Stück an die\nNationalbibliothek.\nFrist offen, keine Strafe\nnach § 45 MedienG." .erfuellt ``kleinwerkAnNationalbibliothek "NOR40109613"
  | .kleinNichts => knoten "kleinNichts" "NICHTS abzuliefern" .ende ``kleinwerkAnNationalbibliothek "NOR40109613"
  | .periodisch => knoten "periodisch" "Mindestens viermal im Jahr\nunter demselben Namen?\n§ 1 Abs 1 Z 5 MedienG" .zwischen
      ``AustrianLawLean.MedienG.Bibliotheksstuecke.periodisch "NOR40104327"
  | .buch => knoten "buch" "BUCH: abliefern und anbieten,\nwohin zeigt das zweite Bild\n(Zahlen für Buch)" .erfuellt ``stellenDruck "NOR40116928"
  | .zeitschrift => knoten "zeitschrift" "ZEITSCHRIFT: abliefern und anbieten,\nwohin zeigt das zweite Bild\n(Zahlen für Zeitschrift)" .erfuellt
      ``stellenDruck "NOR40116928"

/-- Die Pfeile des ersten Bildes aus `antworten`. -/
def pfeile : List Kante :=
  Kasten.alle.flatMap fun k => (antworten k).map fun (text, nach) => { von := k.id, nach := nach.id, beschriftung := text }

/-- Das erste Bild: wer ist verpflichtet und was ist abzuliefern. -/
def diagramm : Diagramm where
  titel := "Pflichtexemplare:\nWer muss abliefern?"
  richtung := .obenUnten
  knoten := Kasten.alle.map Kasten.zeichnen
  kanten := pfeile

/-- **Satz (jeder Weg folgt Pfeilen):** Für alle Angaben ist jeder Schritt des Weges ein Pfeil der Zeichnung. -/
theorem weg_folgt_pfeilen (a : Angaben) : folgtKanten diagramm ((weg a).map Kasten.id) = true := by
  obtain ⟨v, ver, gedr, aus, klein, per, land⟩ := a
  cases v
  · rfl
  rcases klein with _ | k
  · cases ver <;> cases gedr <;> cases aus <;> cases per <;> rfl
  · cases k <;> cases ver <;> cases gedr <;> cases aus <;> cases per <;> rfl

/-- **Satz (Verpflichtete im Bild):** Der Weg führt beim Selbstverlag über ‚Sie liefern ab‘, beim Verlag in Österreich über ‚Der Verlag
    liefert ab‘ und beim Verlag im Ausland zur Frage nach dem Druck. -/
theorem weg_nennt_verpflichtete (a : Angaben) (h : a.vervielfaeltigt = true) :
    (weg a).contains (match a.verlag with
      | .selbst => .sie
      | .andererImInland => .verlag
      | .ausland => .gedruckt) = true := by
  obtain ⟨v, ver, gedr, aus, klein, per, land⟩ := a
  subst h
  rcases klein with _ | k
  · cases ver <;> cases gedr <;> cases aus <;> cases per <;> rfl
  · cases k <;> cases ver <;> cases gedr <;> cases aus <;> cases per <;> rfl

/-! ## Das zweite Bild: Bundesland → Stellen -/

/-- Name des Bundeslands. -/
def landName : Bundesland → String
  | .burgenland => "Burgenland"
  | .kaernten => "Kärnten"
  | .niederoesterreich => "Niederösterreich"
  | .oberoesterreich => "Oberösterreich"
  | .salzburg => "Salzburg"
  | .steiermark => "Steiermark"
  | .tirol => "Tirol"
  | .vorarlberg => "Vorarlberg"
  | .wien => "Wien"

/-- Kurzname einer Stelle für den Kasten eines Bundeslands. -/
def kurzName : Bibliothek → String
  | .nationalbibliothek => "Nationalbibliothek"
  | .parlamentsbibliothek => "Parlamentsbibliothek"
  | .administrativeBibliothek => "Bibliothek des Bundeskanzleramts"
  | .landesbibliothekBurgenland | .landesbibliothekKaernten | .landesbibliothekNiederoesterreich
  | .landesbibliothekOberoesterreich | .landesbibliothekSteiermark | .landesbibliothekVorarlberg => "Landesbibliothek"
  | .landesarchivSalzburg | .landesarchivTirol => "Landesarchiv"
  | .wienbibliothek => "Wienbibliothek"
  | .universitaetWien => "Uni-Bibliothek Wien"
  | .universitaetKlagenfurt => "Uni-Bibliothek Klagenfurt"
  | .universitaetLinz => "Uni-Bibliothek Linz"
  | .universitaetSalzburg => "Uni-Bibliothek Salzburg"
  | .universitaetGraz => "Uni-Bibliothek Graz"
  | .universitaetInnsbruck => "Uni- und Landesbibliothek Tirol"

/-- Die Zeile einer Stelle: Stücke für ein Buch und für eine Zeitschrift, gelesen aus `stellenDruck`. -/
def stellenZeile (x : Bibliothek × Nat × Nat) : String :=
  kurzName x.1 ++ ": Buch " ++ toString x.2.2 ++ ", Zeitschrift " ++ toString x.2.1

/-- Text im Kasten eines Bundeslands. -/
def landKasten (l : Bundesland) : String :=
  "\n".intercalate (landName l :: (stellenDruck l).map stellenZeile)

/-- **Satz (Wien):** Der Kasten nennt die Zahlen aus `stellenDruck`. -/
theorem wien_kasten : landKasten .wien =
    "Wien\nNationalbibliothek: Buch 2, Zeitschrift 2\nWienbibliothek: Buch 1, Zeitschrift 2\nUni-Bibliothek Wien: Buch 2, Zeitschrift 3" := by
  decide +kernel

/-- Das zweite Bild: je Bundesland ein Kasten, dazu die beiden Angebote. -/
def stellenDiagramm : Diagramm where
  titel := "Wohin? Stücke je Bundesland"
  richtung := .linksRechts
  knoten :=
    knoten "land" "Bundesland des\nVerlags- oder\nErscheinungsorts\n(Druckerei: Druckort)" .anfang ``stellenDruck "NOR40116928" ::
      alleLaender.map (fun l => knoten (landName l) (landKasten l) .erfuellt ``stellenDruck "NOR40116928") ++
      [ knoten "angebot"
        ("Überall außerdem anbieten:\n" ++ "\n".intercalate (angebote.map fun x => kurzName x.1 ++ ": " ++ toString x.2 ++ " Stück"))
        .erfuellt ``angebote "NOR40109610" ]
  kanten :=
    alleLaender.map (fun l => { von := "land", nach := landName l, beschriftung := "" }) ++
      [{ von := "land", nach := "angebot", beschriftung := "immer" }]

/-- **Satz (Knoten und Pfeile):** Beide Bilder sind wohlgeformt, und jeder Knoten ist ein Link. -/
theorem diagramme_wohlgeformt :
    diagramm.Wohlgeformt ∧ stellenDiagramm.Wohlgeformt ∧ alleKnotenVerlinkt diagramm = true ∧ alleKnotenVerlinkt stellenDiagramm = true := by
  decide +kernel

end AustrianLawLean.MedienG.DiagrammPflichtexemplare
