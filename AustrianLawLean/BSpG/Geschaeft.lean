import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Bausparkassengesetz: Geschäftsgegenstand, Treuhand, Anlage der Vorsorge und Währungen (§ 2, § 6, § 8 Abs 3, § 9 BSpG)

Fassung: RIS, geltende Fassung am 25. Dezember 2026 (Bausparkassengesetz, BGBl. Nr. 532/1993, Gesetzesnummer 10004829).
§ 2 (`NOR40239136`, in Kraft seit 8. Juli 2022), § 6 (`NOR40020803`), § 8 (`NOR40137553`), § 9 (`NOR40020805`), § 16
(`NOR12052584`), § 18 (`NOR40239138`).

Zitate:
* **§ 2 Abs 1 Z 2 lit b BSpG:** „sonstigen Gelddarlehen für wohnungswirtschaftliche Maßnahmen sowie für Maßnahmen der Bildung
  oder Pflege gemäß § 1 Abs. 4 und 5 an Bausparer; der Gesamtbetrag dieser Forderungen darf, sofern sie aus der
  Zuteilungsmasse refinanziert werden, das Fünffache der anrechenbaren Eigenmittel (Teil 2 der Verordnung (EU) Nr. 575/2013)
  nicht übersteigen,“
* **§ 2 Abs 2 BSpG:** „Bausparkassen dürfen eine Beteiligung an einem Unternehmen nur erwerben, wenn dadurch der Betrieb des
  Bauspargeschäftes gefördert wird und die Haftung der Bausparkasse aus der Beteiligung durch die Rechtsform des Unternehmens
  beschränkt ist.“
* **§ 2 Abs 3 BSpG:** „Bausparkassen dürfen sich vor Verständigung von der Zuteilung einer Vertragssumme nicht verpflichten,
  diese zu einem bestimmten Zeitpunkt auszuzahlen.“
* **§ 6 Abs 1 BSpG:** „Die treuhändige Entgegennahme von Bauspareinlagen bedarf der Bewilligung der FMA. Diese Bewilligung darf
  nur Kreditinstituten erteilt werden, die zur Durchführung des Einlagengeschäftes (§ 1 Abs. 1 Z 1 BWG) berechtigt sind.“
  „Eine treuhändige Entgegennahme von Bauspareinlagen für mehrere Bausparkassen ist nicht zulässig.“
* **§ 9 Abs 1 BSpG:** „Insbesondere sind für Bausparverträge, die nicht in Euro abgeschlossen werden, jeweils getrennte
  Zuteilungsmassen zu bilden und es ist für eine währungskongruente Verwendung der Zuteilungsmittel und der verfügbaren Gelder
  zu sorgen. Bauspardarlehen, die für wohnungswirtschaftliche Maßnahmen außerhalb des Bundesgebietes verwendet werden sollen,
  dürfen nur aus einer gesondert zu bildenden Zuteilungsmasse gewährt werden.“
* **§ 9 Abs 2 BSpG:** „Die FMA kann auf Antrag einer Bausparkasse im Einzelfall von der Pflicht zur Bildung einer getrennten
  Zuteilungsmasse absehen, wenn dadurch die Interessen der Bausparer nicht beeinträchtigt werden.“
* **§ 16 Abs 4 BSpG:** „Sind Mittel zur Vorsorge gemäß § 8 Abs. 1 zum Zeitpunkt des Inkrafttretens dieses Bundesgesetzes in
  einer von § 8 Abs. 3 abweichenden Form veranlagt, so ist den gesetzlichen Erfordernissen spätestens bis zum 1. Jänner 1997
  zu entsprechen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. § 2 Abs 1 und § 8 Abs 3 sind unten je Ziffer
wiedergegeben, nicht wörtlich zitiert.

## Frühere Fassungen

* Bis 31. August 2005 (`NOR12056100`): Die sonstigen Gelddarlehen durften nur wohnungswirtschaftlichen Maßnahmen dienen und
  höchstens das **Dreifache** der Eigenmittel erreichen, ohne Einschränkung auf die Refinanzierung.
* Ab 1. September 2005 (`NOR40068128`, § 18 Abs 1e): Fünffaches, Bildung und Pflege, nur soweit aus der Zuteilungsmasse
  refinanziert; ab 1. Jänner 2014 (`NOR40155590`) Eigenmittel nach der CRR.
* § 8 Abs 3 Z 1: bis 31. März 2012 nur Zwischendarlehen. § 9 Abs 1: bis 31. Dezember 1998 ‚in fremder Währung‘ mit Ausnahme
  für österreichische Zollausschlussgebiete (`NOR12052577`). Abs 2: Absehen durch den Bundesminister für Finanzen
  (`NOR12056743`), seit 1. April 2002 durch die FMA (`NOR40020805`).
* Bis 7. Juli 2022 (`NOR40155590` Z 4): Das Emissionsgeschäft nach § 1 Abs 1 Z 9 BWG war ‚eingeschränkt auf die Ausgabe von
  Pfandbriefen und fundierten Bankschuldverschreibungen‘; die geltende Liste gilt ab 8. Juli 2022 (§ 18 Abs 1i).

## Wie das Modell liest

* **Stichtag:** `sonstigeDarlehenImRahmen` antwortet ab dem 1. September 2005 (vorher `none`, andere Grenze), `zulaessig` ab
  dem 8. Juli 2022 (vorher `none`).
* **Keine anderen Bankgeschäfte (§ 2 Abs 1):** Was in der Liste fehlt, ist unzulässig; für die bloßen Hilfstätigkeiten nach
  § 1 Abs 1 Satz 3 BSpG gilt die Liste nicht (sie sind keine Bankgeschäfte). Ob ein Darlehen wirklich wohnungswirtschaftlichen
  Maßnahmen dient, ist eine Eingabe (siehe `BSpG.Begriffe`).
* **Abs 2:** „nur … wenn“ nennt notwendige Bedingungen. Das Ergebnis heißt Voraussetzungen erfüllt; andere Gesetze (etwa das
  BWG) sind nicht geprüft.
* **§ 9 Abs 2 und Auslandsdarlehen (Lesart offen):** Abs 2 erlaubt das Absehen von der „getrennten“ Zuteilungsmasse. Abs 1
  verwendet „getrennte“ für die Währungen (Satz 2) und „gesondert“ für die Auslandsdarlehen (Satz 3). Ob Abs 2 auch die
  Auslandsmasse erfasst, entscheidet das Modell nicht (`offen`).

## Geltungsbeginn

Das Gesetz gilt seit 1. Jänner 1994 (§ 18 Abs 1); § 2 Abs 1 Z 4 in der geltenden Fassung seit 8. Juli 2022 (§ 18 Abs 1i),
die FMA statt des Bundesministers in § 9 Abs 2 seit 1. April 2002 (Abs 1c), § 9 Abs 1 idF BGBl. I Nr. 126/1998 seit 1. Jänner 1999 (Abs 1b). § 16 Abs 4 ist die
Übergangsregel zu § 8 Abs 3. Gelesen: §§ 16 und 18.

## Rechtsprechung

Abgefragt am 25. 12. 2026: `ris.py judikatur "BSpG §2"` bei Justiz, VwGH und VfGH: je 0 Treffer. `"BSpG §9"` und `"BSpG §6"`
nicht abgefragt.

## Befunde

* **Vorsorgemittel durften in sonstigen Gelddarlehen erst seit April 2012 liegen** (`anlage_formen`): § 8 Abs 3 Z 1 nannte
  vorher nur Zwischendarlehen.
* **Ein Fremdwährungsvertrag braucht eine eigene Masse, außer die FMA sieht ab** (`fremdwaehrung_ohne_masse_nein`).

## Nicht modelliert

* § 2 Abs 1 Z 1 bis 6 in den Feinheiten der BWG-Begriffe (die Art des Geschäfts ist eine Eingabe), § 2 Abs 1 Z 5 (Garantien nur
  in Geld, Zusammenhang mit Darlehen) als Prüfung der Einzelmerkmale.
* § 6 Abs 1 Satz 3 (Treuhandvertrag als Bestandteil des Geschäftsplans) und Abs 2 (Verweis auf die Vorschriften für
  Bausparkassen).
* § 9 Abs 1 Satz 1 (allgemeine Sorgfaltspflicht) und die währungskongruente Verwendung.
* § 8 Abs 5 und 6 (Veräußerung von Darlehensforderungen, Sicherungsgeschäfte).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 6, 8 Abs 3 und 9 BSpG | `fuenffach_grenze`, `anlage_bis_1997`, `fremdwaehrung_ohne_masse_nein`

set_option autoImplicit false

namespace AustrianLawLean.BSpG.Geschaeft

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen

/-! ## § 2 Abs 1 Z 2 lit b: die Grenze der sonstigen Gelddarlehen -/

/-- § 2 Abs 1 Z 2 lit b: Die aus der Zuteilungsmasse refinanzierten sonstigen Gelddarlehen (in Cent) dürfen das Fünffache
    der anrechenbaren Eigenmittel nicht übersteigen. `_nichtRefinanziert` ist der übrige Bestand; er zählt nicht, wie
    `nur_refinanzierte_zaehlen` zeigt. `none`: Stichtag vor dem 1. September 2005.

    @key 10004829/p2/abs1/z2 -/
def sonstigeDarlehenImRahmen (stichtag : Datum) (refinanziert _nichtRefinanziert eigenmittel : Nat) : Option Bool :=
  if Datum.lt stichtag ⟨2005, 9, 1⟩ then none else some (refinanziert ≤ 5 * eigenmittel)

/-- Nur die refinanzierten Forderungen zählen (ausgewiesen: folgt aus der Definition). -/
theorem nur_refinanzierte_zaehlen (s : Datum) (r a b e : Nat) :
    sonstigeDarlehenImRahmen s r a e = sonstigeDarlehenImRahmen s r b e := rfl

/-- Die Grenze beidseitig: genau das Fünffache ist erlaubt, ein Cent mehr nicht. -/
theorem fuenffach_grenze :
    sonstigeDarlehenImRahmen ⟨2026, 12, 25⟩ 500000000 9000000000 100000000 = some true ∧
    sonstigeDarlehenImRahmen ⟨2026, 12, 25⟩ 500000001 0 100000000 = some false ∧
    sonstigeDarlehenImRahmen ⟨2005, 8, 31⟩ 1 0 100000000 = none ∧
    sonstigeDarlehenImRahmen ⟨2005, 9, 1⟩ 500000000 0 100000000 = some true := by decide

/-- Mehr Eigenmittel schaden nie: Was bei `e` im Rahmen ist, ist es auch bei jedem höheren Betrag. -/
theorem mehr_eigenmittel (s : Datum) (r a e f : Nat) (h : e ≤ f)
    (hr : sonstigeDarlehenImRahmen s r a e = some true) : sonstigeDarlehenImRahmen s r a f = some true := by
  unfold sonstigeDarlehenImRahmen at *
  split
  · simp_all
  · rename_i hs
    rw [ite_eq_right hs] at hr
    simp only [Option.some.injEq, decide_eq_true_eq] at hr ⊢
    omega

example : sonstigeDarlehenImRahmen ⟨2026, 1, 1⟩ 4 0 2 = some true :=
  mehr_eigenmittel _ 4 0 1 2 (by decide) (by decide)

/-! ## § 2 Abs 1: die zulässigen Bankgeschäfte -/

/-- Die Bankgeschäfte, nach denen die Liste des § 2 Abs 1 fragt. -/
inductive Geschaeft where
  /-- Z 1: das Bauspargeschäft. -/
  | bauspargeschaeft
  /-- Z 2 lit a: Zwischendarlehen zur Vorfinanzierung bei der Bausparkasse abgeschlossener Verträge. -/
  | zwischendarlehen
  /-- Z 2 lit b: sonstiges Gelddarlehen; `fuerZweck` (wohnungswirtschaftlich, Bildung oder Pflege), `anBausparer`. -/
  | sonstigesDarlehen (fuerZweck anBausparer : Bool)
  /-- Z 2 lit c: Gelddarlehen im eigenen oder fremden Namen für Rechnung Dritter. -/
  | darlehenFuerDritte (wohnungswirtschaftlich : Bool)
  /-- Z 2 lit d: Gelddarlehen an ein Unternehmen, an dem die Bausparkasse beteiligt ist. -/
  | darlehenAnBeteiligung
  /-- Z 3: das Einlagengeschäft. -/
  | einlagengeschaeft
  /-- Z 4: das Wertpapieremissionsgeschäft (§ 1 Abs 1 Z 9 und 10 BWG). -/
  | wertpapieremission
  /-- Z 5: Bürgschaft, Garantie oder Haftung für andere; `geldleistung`, `zusammenhang` mit der Gewährung von Darlehen einer Bausparkasse für wohnungswirtschaftliche
      Maßnahmen oder Maßnahmen der Bildung oder Pflege (nicht nur mit Bauspardarlehen). -/
  | garantie (geldleistung zusammenhang : Bool)
  /-- Z 6: Vertrieb prämienbegünstigter Zukunftsvorsorge. -/
  | zukunftsvorsorge
  /-- Jedes andere Bankgeschäft. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 2 Abs 1: Darf die Bausparkasse das Geschäft betreiben? `none`: Stichtag vor dem 8. Juli 2022 (andere Liste).

    @key 10004829/p2/abs1

    @nicht-modelliert 10004829/p18: Inkrafttretensbestimmung; ihre Daten stehen als Stichtage in den Funktionen und im Kopf. -/
def zulaessig (stichtag : Datum) (g : Geschaeft) : Option Bool :=
  if Datum.lt stichtag ⟨2022, 7, 8⟩ then none else
  some <| match g with
    | .sonstigesDarlehen z b => z && b
    | .darlehenFuerDritte w => w
    | .garantie g z => g && z
    | .anderes => false
    | _ => true

/-- „keine anderen als die nachstehend angeführten“: ein nicht angeführtes Geschäft ist unzulässig. -/
theorem anderes_unzulaessig (s : Datum) (h : Datum.lt s ⟨2022, 7, 8⟩ = false) : zulaessig s .anderes = some false := by
  simp [zulaessig, h]

example : zulaessig ⟨2026, 12, 25⟩ .anderes = some false := anderes_unzulaessig _ (by decide)

theorem geschaeft_zulaessig_beispiele :
    zulaessig ⟨2026, 12, 25⟩ .bauspargeschaeft = some true ∧
    zulaessig ⟨2026, 12, 25⟩ (.sonstigesDarlehen true false) = some false ∧
    zulaessig ⟨2026, 12, 25⟩ (.sonstigesDarlehen false true) = some false ∧
    zulaessig ⟨2026, 12, 25⟩ (.sonstigesDarlehen true true) = some true ∧
    zulaessig ⟨2026, 12, 25⟩ (.darlehenFuerDritte false) = some false ∧
    zulaessig ⟨2026, 12, 25⟩ (.darlehenFuerDritte true) = some true ∧
    zulaessig ⟨2026, 12, 25⟩ (.garantie true false) = some false ∧
    zulaessig ⟨2026, 12, 25⟩ (.garantie false true) = some false ∧
    zulaessig ⟨2026, 12, 25⟩ (.garantie true true) = some true ∧
    zulaessig ⟨2026, 12, 25⟩ .wertpapieremission = some true ∧
    zulaessig ⟨2022, 7, 7⟩ .bauspargeschaeft = none ∧
    zulaessig ⟨2022, 7, 8⟩ .zukunftsvorsorge = some true := by decide

/-! ## § 2 Abs 2 und 3 -/

/-- § 2 Abs 2: Sind die beiden notwendigen Voraussetzungen des Beteiligungserwerbs erfüllt (Förderung des Bauspargeschäfts und
    beschränkte Haftung)? `ja` heißt nur, dass § 2 Abs 2 nicht entgegensteht.

    @key 10004829/p2/abs2 -/
def beteiligungsVoraussetzungen (foerdert haftungBeschraenkt : Wertung) : Wertung :=
  Wertung.und foerdert haftungBeschraenkt

/-- Unbeschränkte Haftung schließt den Erwerb aus, auch wenn die Förderung offen ist. -/
theorem unbeschraenkte_haftung_nein (f : Wertung) : beteiligungsVoraussetzungen f .nein = .nein := by
  cases f <;> decide

example : beteiligungsVoraussetzungen .offen .nein = .nein := unbeschraenkte_haftung_nein _
example : beteiligungsVoraussetzungen .ja .ja = .ja := by decide
example : beteiligungsVoraussetzungen .nein .ja = .nein := by decide

/-- § 2 Abs 3: Verbotene Zusage. `verstaendigt`: Die Verständigung von der Zuteilung ist erfolgt; `zusageZeitpunkt`: Die
    Bausparkasse verpflichtet sich, zu einem bestimmten Zeitpunkt auszuzahlen.

    @key 10004829/p2/abs3 -/
def zusageVerboten (verstaendigt zusageZeitpunkt : Bool) : Bool := !verstaendigt && zusageZeitpunkt

theorem zusage_grenze :
    zusageVerboten false true = true ∧ zusageVerboten true true = false ∧ zusageVerboten false false = false := by decide

/-! ## § 6: Treuhändige Entgegennahme -/

/-- Mängel eines Antrags nach § 6 Abs 1. -/
inductive TreuhandMangel where
  /-- Das Kreditinstitut ist nicht zum Einlagengeschäft berechtigt. -/
  | keinEinlagengeschaeft
  /-- Es nimmt schon für eine andere Bausparkasse Bauspareinlagen treuhändig entgegen. -/
  | mehrereBausparkassen
  deriving DecidableEq, Repr

/-- § 6 Abs 1: Was der Bewilligung zwingend entgegensteht. Die leere Liste heißt nicht, dass die Bewilligung zu erteilen ist
    (weitere Voraussetzungen nach Abs 2 und § 5 sind nicht geprüft).

    @key 10004829/p6/abs1

    @nicht-modelliert 10004829/p6/abs2: Verweis auf die für Bausparkassen geltenden Bestimmungen; die Ausnahme von der Rechtsform steht in BSpG.Konzession. -/
def treuhandMaengel (einlagengeschaeft schonFuerAndere : Bool) : List TreuhandMangel :=
  (if einlagengeschaeft then [] else [.keinEinlagengeschaeft]) ++
  (if schonFuerAndere then [.mehrereBausparkassen] else [])

theorem treuhand_faelle :
    treuhandMaengel true false = [] ∧ treuhandMaengel false false = [.keinEinlagengeschaeft] ∧
    treuhandMaengel true true = [.mehrereBausparkassen] ∧
    treuhandMaengel false true = [.keinEinlagengeschaeft, .mehrereBausparkassen] := by decide

/-! ## § 8 Abs 3 und § 16 Abs 4: Anlage der Vorsorgemittel -/

/-- Anlageformen der Mittel zur Vorsorge. -/
inductive Anlage where
  /-- Z 1: Zwischendarlehen oder (seit 1. April 2012) sonstige Gelddarlehen (`sonstigesDarlehen`); `restlaufzeitGewaehrleistet`: Die voraussichtlichen Restlaufzeiten sichern die
      fristgerechte Verwendung. -/
  | darlehen (sonstigesDarlehen restlaufzeitGewaehrleistet : Bool)
  /-- Z 2: bei einem Kreditinstitut eines Mitgliedstaates. -/
  | beiKreditinstitut (mitgliedstaat : Bool)
  /-- Z 3: Ankauf festverzinslicher Wertpapiere; `zugelassen`: amtlicher Börsenhandel im Inland oder in einem Mitgliedstaat
      oder ein anerkannter geregelter Markt. -/
  | wertpapier (festverzinslich zugelassen : Bool)
  /-- Jede andere Anlage. -/
  | andere
  deriving DecidableEq, Repr

/-- § 8 Abs 3 in der am Stichtag geltenden Fassung: Ist die Anlageform angeführt? Bis 31. März 2012 nannte Z 1 nur
    Zwischendarlehen (`NOR12052576`, `NOR40054305`), seit 1. April 2012 auch sonstige Gelddarlehen (`NOR40137553`). -/
def anlageErfasst (stichtag : Datum) : Anlage → Bool
  | .darlehen sonstiges r => r && (!sonstiges || !Datum.lt stichtag ⟨2012, 4, 1⟩)
  | .beiKreditinstitut m => m
  | .wertpapier f z => f && z
  | .andere => false

/-- § 8 Abs 3 mit § 16 Abs 4: Darf am Stichtag so angelegt sein? Am 1. Jänner 1994 bestehende abweichende Anlagen durften bis
    1. Jänner 1997 bleiben (`bestandBeiInkrafttreten`). `none`: Stichtag vor dem 1. Jänner 1994.

    @key 10004829/p8/abs3
    @key 10004829/p16/abs4

    @nicht-modelliert 10004829/p8/abs1: Einsatz der Zahlungen und Vorsorge, siehe BSpG.Sicherstellung.
    @nicht-modelliert 10004829/p8/abs2: Trägheitsreserve, modelliert im Modul BSpG.Sicherstellung.
    @nicht-modelliert 10004829/p8/abs4: Zwischenveranlagung und Fonds, siehe BSpG.Sicherstellung.
    @nicht-modelliert 10004829/p8/abs5: Veräußerung und Verpfändung von Darlehensforderungen, eine Befugnis ohne Bedingung.
    @nicht-modelliert 10004829/p8/abs6: Sicherungsgeschäfte gegen Zinsrisiken, Aufsichtsrecht ohne Rechenregel im Modell. -/
def anlageZulaessig (stichtag : Datum) (bestandBeiInkrafttreten : Bool) (a : Anlage) : Option Bool :=
  if Datum.lt stichtag ⟨1994, 1, 1⟩ then none
  else some (anlageErfasst stichtag a || (bestandBeiInkrafttreten && Datum.le stichtag ⟨1997, 1, 1⟩))

/-- § 16 Abs 4 beidseitig: am 1. Jänner 1997 noch geduldet, am Tag danach nicht mehr. -/
theorem anlage_bis_1997 :
    anlageZulaessig ⟨1997, 1, 1⟩ true .andere = some true ∧
    anlageZulaessig ⟨1997, 1, 2⟩ true .andere = some false ∧
    anlageZulaessig ⟨1995, 6, 1⟩ false .andere = some false ∧
    anlageZulaessig ⟨1993, 12, 31⟩ true .andere = none := by decide

/-- Nach dem 1. Jänner 1997 entscheidet nur noch die Liste des § 8 Abs 3. -/
theorem nach_1997_nur_liste (s : Datum) (b : Bool) (a : Anlage) (h1 : Datum.lt s ⟨1994, 1, 1⟩ = false)
    (h2 : Datum.le s ⟨1997, 1, 1⟩ = false) : anlageZulaessig s b a = some (anlageErfasst s a) := by
  simp [anlageZulaessig, h1, h2]

example : anlageZulaessig ⟨2026, 12, 25⟩ true (.wertpapier true true) = some true :=
  nach_1997_nur_liste _ _ _ (by decide) (by decide)

theorem anlage_formen :
    anlageErfasst ⟨2026, 12, 25⟩ (.darlehen true true) = true ∧ anlageErfasst ⟨2026, 12, 25⟩ (.darlehen false true) = true ∧
    anlageErfasst ⟨2026, 12, 25⟩ (.darlehen false false) = false ∧
    anlageErfasst ⟨2012, 3, 31⟩ (.darlehen true true) = false ∧ anlageErfasst ⟨2012, 4, 1⟩ (.darlehen true true) = true ∧
    anlageErfasst ⟨2012, 3, 31⟩ (.darlehen false true) = true ∧
    anlageErfasst ⟨2026, 12, 25⟩ (.beiKreditinstitut true) = true ∧
    anlageErfasst ⟨2026, 12, 25⟩ (.beiKreditinstitut false) = false ∧
    anlageErfasst ⟨2026, 12, 25⟩ (.wertpapier true false) = false ∧
    anlageErfasst ⟨2026, 12, 25⟩ (.wertpapier false true) = false ∧
    anlageErfasst ⟨2026, 12, 25⟩ .andere = false := by decide

/-! ## § 9: Währungen und Ausland -/

/-- Eine Darlehensgewährung aus einer Zuteilungsmasse. -/
structure Gewaehrung where
  /-- Der Bausparvertrag lautet nicht auf Euro. -/
  fremdwaehrung : Bool
  /-- Es ist ein Bauspardarlehen (Satz 3 nennt nur diese). -/
  bauspardarlehen : Bool
  /-- Es dient wohnungswirtschaftlichen Maßnahmen (nicht Bildung oder Pflege). -/
  wohnungswirtschaftlich : Bool
  /-- Das Darlehen soll für Maßnahmen außerhalb des Bundesgebietes verwendet werden. -/
  ausland : Bool
  /-- Für die Währung besteht eine getrennte Zuteilungsmasse. -/
  eigeneWaehrungsmasse : Bool
  /-- Das Darlehen kommt aus einer gesondert für das Ausland gebildeten Zuteilungsmasse. -/
  ausGesonderterMasse : Bool
  /-- Die Behörde (bis März 2002 der Bundesminister für Finanzen, seither die FMA) hat auf Antrag im Einzelfall von der
      getrennten Masse abgesehen (§ 9 Abs 2). -/
  abgesehen : Bool
  deriving DecidableEq, Repr

/-- § 9 Abs 1 Satz 2 und Abs 2: Ist die Währungsmasse in Ordnung? -/
def waehrungsmasseOk (g : Gewaehrung) : Bool :=
  !g.fremdwaehrung || g.eigeneWaehrungsmasse || g.abgesehen

/-- § 9 Abs 1 Satz 3 und Abs 2: Die Masse für Auslandsdarlehen. Ob das Absehen nach Abs 2 auch sie erfasst, ist offen. -/
def auslandsmasseOk (g : Gewaehrung) : Wertung :=
  if !(g.bauspardarlehen && g.wohnungswirtschaftlich && g.ausland) || g.ausGesonderterMasse then .ja
  else if g.abgesehen then .offen else .nein

/-- § 9 BSpG: Darf das Darlehen am Stichtag so gewährt werden (soweit es die Zuteilungsmassen betrifft)? `none`: vor dem
    1. Jänner 1999 (damals stellte Abs 1 auf ‚fremde Währung‘ mit einer Ausnahme für Zollausschlussgebiete ab,
    `NOR12052577`).

    @key 10004829/p9 -/
def massenZulaessig (stichtag : Datum) (g : Gewaehrung) : Option Wertung :=
  if Datum.lt stichtag ⟨1999, 1, 1⟩ then none
  else some (Wertung.und (Wertung.ofBool (waehrungsmasseOk g)) (auslandsmasseOk g))

/-- Ein Fremdwährungsvertrag ohne getrennte Masse und ohne Absehen der FMA ist unzulässig, was immer beim Ausland gilt. -/
theorem fremdwaehrung_ohne_masse_nein (s : Datum) (hs : Datum.lt s ⟨1999, 1, 1⟩ = false) (g : Gewaehrung)
    (h1 : g.fremdwaehrung = true) (h2 : g.eigeneWaehrungsmasse = false) (h3 : g.abgesehen = false) :
    massenZulaessig s g = some .nein := by
  unfold massenZulaessig waehrungsmasseOk auslandsmasseOk
  rw [hs, h1, h2, h3]
  cases g.bauspardarlehen <;> cases g.wohnungswirtschaftlich <;> cases g.ausland <;> cases g.ausGesonderterMasse <;> decide

example : massenZulaessig ⟨2026, 12, 25⟩ ⟨true, true, true, false, false, false, false⟩ = some .nein :=
  fremdwaehrung_ohne_masse_nein _ (by decide) _ rfl rfl rfl

theorem massen_faelle :
    massenZulaessig ⟨2026, 12, 25⟩ ⟨false, true, true, false, false, false, false⟩ = some .ja ∧
    massenZulaessig ⟨2026, 12, 25⟩ ⟨true, true, true, false, true, false, false⟩ = some .ja ∧
    massenZulaessig ⟨2026, 12, 25⟩ ⟨true, true, true, false, false, false, true⟩ = some .ja ∧
    massenZulaessig ⟨2026, 12, 25⟩ ⟨false, true, true, true, false, false, false⟩ = some .nein ∧
    massenZulaessig ⟨2026, 12, 25⟩ ⟨false, true, true, true, false, true, false⟩ = some .ja ∧
    massenZulaessig ⟨2026, 12, 25⟩ ⟨false, true, true, true, false, false, true⟩ = some .offen ∧
    massenZulaessig ⟨2026, 12, 25⟩ ⟨false, false, true, true, false, false, false⟩ = some .ja ∧
    massenZulaessig ⟨2026, 12, 25⟩ ⟨false, true, false, true, false, false, false⟩ = some .ja ∧
    massenZulaessig ⟨1999, 1, 1⟩ ⟨true, true, true, false, false, false, false⟩ = some .nein ∧
    massenZulaessig ⟨1998, 12, 31⟩ ⟨false, true, true, false, false, false, false⟩ = none := by decide

end AustrianLawLean.BSpG.Geschaeft
