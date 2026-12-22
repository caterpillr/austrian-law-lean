import AustrianLawLean.WEG.UebergangNovellen2006bis2012
import AustrianLawLean.WEG.VerfahrenGebuehren

/-!
# Übergang aus BGBl. I Nr. 113/2003 und Nr. 111/2010 (Art. 10 § 2 und Art. 39 WEG 2002)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WEG 2002 (Gesetzesnummer `20001921`): Art. 10 § 2 (`NOR40047081`), Art. 39 (`NOR40125469`).

Zitate:
* **Art. 10 § 2 WEG 2002 (BGBl. I Nr. 113/2003):**
  * Art 10 § 2 Abs 1: „Dieses Bundesgesetz ist - soweit im Folgenden nicht anderes bestimmt wird - auch auf Verfahren anzuwenden, die vor seinem In-Kraft-Treten anhängig geworden sind.“
  * Art 10 § 2 Abs 2 Satz 1: „Die Bestimmungen über die Vertretung in zweiter und dritter Instanz (§ 37 Abs. 3 Z 9 MRG, § 52 Abs. 2 Z 6 WEG 2002, § 12 Z 1 des Landpachtgesetzes) sowie über das Rekurs- und das Revisionsrekursverfahren (§ 37 Abs. 3 Z 14 bis 16 MRG, § 12 Z 5 bis 7 des Landpachtgesetzes) sind nur dann anzuwenden, wenn das Datum der angefochtenen Entscheidung nach dem 31. Dezember 2004 liegt.“
  * Art 10 § 2 Abs 2 Satz 2: „Auf alle vorher ergangenen Entscheidungen sind die bisher in Geltung gestandenen Vorschriften über Rechtsmittel und die Vertretung im Rechtsmittelverfahren weiter anzuwenden.“
* **Art. 39 WEG 2002 (BGBl. I Nr. 111/2010):**
  * Art 39 Abs 1 Satz 1: „Art. 16, 20, 26, 27, 37 und 38 (Baurechtsgesetz, FMedG, JN, NO, WEG 2002, ZPO) treten, soweit im Folgenden nichts anderes angeordnet ist, mit 1. Mai 2011 in Kraft.“
  * Art 39 Abs 5 Satz 1: „Art. 16 (Baurechtsgesetz), Art. 27 Z 1 (§ 85 NO) und Art. 37 (WEG 2002) in der Fassung dieses Bundesgesetzes sind anzuwenden, wenn das zuzustellende Schriftstück nach dem 30. April 2011 abgefertigt wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt (Justiz, VwGH und VfGH).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Art 10 § 2 Abs 1 nennt den Tag des Inkrafttretens nicht; er ist Eingabe.
* Art 39 Abs 1 nennt 1. Mai 2011, ‚soweit im Folgenden nichts anderes angeordnet ist‘; welche Bestimmungen von Art 37 betroffen sind, sagt der Text
  nicht.

## Befunde

* **Vertretung und Rechtsmittel (`rechtsmittel10_grenzen`):** Ein Entscheidungsdatum nach dem 31. Dezember 2004 führt zur neuen, jedes frühere zur
  bisherigen Rechtslage.
* **Abfertigung (`abfertigung39_grenzen`):** Nach dem 30. April 2011 abgefertigte Schriftstücke fallen unter die neue Fassung.

**Annahmen:** ‚Nach dem X‘ heißt ab dem Folgetag.

## Nicht modelliert

* @nicht-modelliert art10p2/abs2/satz3: Anmerkung des RIS zum Umfang der abgedruckten Teile, keine Norm.
* @nicht-modelliert art39/abs1/satz2: Anmerkung des RIS zum Umfang der abgedruckten Teile, keine Norm.
* @nicht-modelliert art39/abs5/satz2: Anmerkung des RIS zum Umfang der abgedruckten Teile, keine Norm.

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026: 31 Mutanten, 29 gültig, 29 getötet, 0 überlebt, 2 ungültig; kein Satz ohne brechenden Mutanten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. 10 § 2, Art. 39 WEG 2002 | `verfahren10_grenzen`, `rechtsmittel10_grenzen`, `inkraft39_grenzen`, `abfertigung39_grenzen`

namespace AustrianLawLean.WEG.UebergangArtikel2003und2010

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.MRG.Verfahren (Instanz Vertreter)
open AustrianLawLean.WEG.UebergangNovellen2006bis2012 (Stichtag Anwendung anwendung inKraft)
open AustrianLawLean.WEG.VerfahrenGebuehren (vertretung52)

/-! ## Art 10 § 2 -/

/-- Art 10 § 2 Abs 1: Auf Verfahren, die vor dem Inkrafttreten anhängig geworden sind, ist das Bundesgesetz anzuwenden, soweit nicht anderes bestimmt
    ist. Für spätere Verfahren sagt der Absatz nichts.

    @key art10p2/abs1 -/
def anhaengigeVerfahren10 (anhaengig inkraft : Datum) (anderesBestimmt : Bool) : Anwendung :=
  if anderesBestimmt then .nichtGeregelt else anwendung ⟨.vor, inkraft⟩ (some anhaengig)

/-- Grenztag (als Beispiel der 1. Jänner 2005 als Inkrafttreten) und die Ausnahme. -/
theorem verfahren10_grenzen :
    anhaengigeVerfahren10 ⟨2004, 12, 31⟩ ⟨2005, 1, 1⟩ false = .neueFassung ∧ anhaengigeVerfahren10 ⟨2005, 1, 1⟩ ⟨2005, 1, 1⟩ false = .nichtGeregelt ∧
    anhaengigeVerfahren10 ⟨2004, 12, 31⟩ ⟨2005, 1, 1⟩ true = .nichtGeregelt := by decide

/-- Welche Vorschriften über Rechtsmittel und Vertretung im Rechtsmittelverfahren gelten. -/
inductive Vorschriften10 where
  | neue
  | bisherige
  deriving DecidableEq, Repr

/-- Art 10 § 2 Abs 2: Die Regeln über die Vertretung in zweiter und dritter Instanz und über Rekurs und Revisionsrekurs gelten nur bei einer
    angefochtenen Entscheidung mit Datum nach dem 31. Dezember 2004; sonst die bisherigen.

    @key art10p2/abs2/satz1
    @key art10p2/abs2/satz2 -/
def rechtsmittel10 (entscheidung : Datum) : Vorschriften10 :=
  if (Stichtag.mk .nach ⟨2004, 12, 31⟩).trifft entscheidung then .neue else .bisherige

/-- Der 31. Dezember 2004 ist noch bisher, der 1. Jänner 2005 neu. -/
theorem rechtsmittel10_grenzen :
    rechtsmittel10 ⟨2004, 12, 31⟩ = .bisherige ∧ rechtsmittel10 ⟨2005, 1, 1⟩ = .neue ∧ rechtsmittel10 ⟨2003, 1, 1⟩ = .bisherige := by decide

/-- Art 10 § 2 Abs 2 mit § 52 Abs 2 Z 6 WEG 2002: Darf sich die Partei in zweiter oder dritter Instanz so vertreten lassen
    (`VerfahrenGebuehren.vertretung52`)? `none` in erster Instanz (Abs 2 nennt nur die zweite und dritte; zu anhängigen Verfahren siehe
    `anhaengigeVerfahren10`), wenn die bisherigen Vorschriften gelten (deren Inhalt ist hier nicht gelesen) oder wenn `vertretung52` nichts sagt. -/
def vertretung10 (entscheidung : Datum) (instanz : Instanz) (v : Vertreter) (volljaehrigGeschaeftsfaehigOhneVertretung : Bool) : Option Bool :=
  match instanz with
  | .erste => none
  | .zweite | .dritte =>
    if rechtsmittel10 entscheidung = .neue then vertretung52 instanz v volljaehrigGeschaeftsfaehigOhneVertretung else none

/-- Ab 2005 die neue Regel in zweiter und dritter Instanz. -/
theorem vertretung10_beispiele :
    vertretung10 ⟨2005, 1, 1⟩ .dritte .andere true = some false ∧ vertretung10 ⟨2004, 12, 31⟩ .dritte .andere true = none ∧
    vertretung10 ⟨2005, 1, 1⟩ .dritte .notar false = some true ∧ vertretung10 ⟨2005, 1, 1⟩ .zweite .andere true = some true ∧
    vertretung10 ⟨2005, 1, 1⟩ .zweite .andere false = none ∧ vertretung10 ⟨2005, 1, 1⟩ .zweite .interessenvertreter false = some true ∧
    vertretung10 ⟨2004, 12, 31⟩ .zweite .andere true = none := by decide

/-- Zur ersten Instanz gibt Abs 2 keine Antwort, bei jedem Datum und jeder Person. -/
theorem vertretung10_erste_instanz (entscheidung : Datum) (v : Vertreter) (b : Bool) : vertretung10 entscheidung .erste v b = none := rfl

/-! ## Art 39 -/

/-- Art 39 Abs 1 Satz 1: Art 37 (WEG 2002) tritt mit 1. Mai 2011 in Kraft, soweit nichts anderes angeordnet ist; ist es das, sagt der Satz nichts.

    @key art39/abs1/satz1 -/
def inKraft39 (anderesAngeordnet : Bool) (d : Datum) : Wertung :=
  if anderesAngeordnet then .offen else Wertung.ofBool (inKraft ⟨2011, 5, 1⟩ d)

/-- Grenztage und der Vorbehalt. -/
theorem inkraft39_grenzen :
    inKraft39 false ⟨2011, 4, 30⟩ = .nein ∧ inKraft39 false ⟨2011, 5, 1⟩ = .ja ∧ inKraft39 true ⟨2011, 5, 1⟩ = .offen := by decide

/-- Art 39 Abs 5 Satz 1: Art 37 ist anzuwenden, wenn das zuzustellende Schriftstück nach dem 30. April 2011 abgefertigt wird.

    @key art39/abs5/satz1 -/
def abfertigung39 (abfertigung : Datum) : Anwendung := anwendung ⟨.nach, ⟨2011, 4, 30⟩⟩ (some abfertigung)

/-- Grenztage. -/
theorem abfertigung39_grenzen :
    abfertigung39 ⟨2011, 4, 30⟩ = .nichtGeregelt ∧ abfertigung39 ⟨2011, 5, 1⟩ = .neueFassung ∧ abfertigung39 ⟨2010, 12, 1⟩ = .nichtGeregelt := by
  decide

end AustrianLawLean.WEG.UebergangArtikel2003und2010
