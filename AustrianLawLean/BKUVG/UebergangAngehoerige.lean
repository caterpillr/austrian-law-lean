import AustrianLawLean.BKUVG.Angehoerige
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Aufrechte Angehörigenansprüche und Ausnahmen (§§ 174, 187, 217, 221 und Übergangsartikel)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0, B-KUVG (Gesetzesnummer `10008215`): § 174 (`NOR12116114`), § 187 (`NOR40027234`), § 217 (`NOR40088228`), § 221 (`NOR40110478`), Art. 2 (`NOR12161184`), Art. 2 (`NOR12161186`), Art. 2 (`NOR12161189`), Art. 2 (`NOR12161191`), Art. 2 (`NOR12161195`). BGBl. I Nr. 145 bis 149/2026 ändern diese Bestimmungen nicht.

Zitate:
* **§ 174 Abs 2:** „Der Anspruch auf die Leistungen der Krankenversicherung für Personen, die am 31. August 1992 als Angehörige galten, nach den Bestimmungen des Bundesgesetzes BGBl. Nr. 474/1992 aber nicht mehr als Angehörige gelten, bleibt auch über das Ende der Angehörigeneigenschaft aufrecht, solange die Voraussetzungen für einen am 31. August 1992 bestandenen Leistungsanspruch gegeben sind.“
* **§ 187 Abs 4:** „Bezieher eines Ruhe(Versorgungs)bezuges, die am 31. Dezember 1999 gemäß § 2 Abs. 1 Z 5 von der Krankenversicherung nach diesem Bundesgesetz ausgenommen sind, bleiben ausgenommen, solange jener Sachverhalt unverändert bleibt, der für die Ausnahme von der Krankenversicherung am 31. Dezember 1999 maßgeblich war.“
* **§ 217 Abs 3:** „Mit dem (der) Versicherten nicht verwandte, andersgeschlechtliche Personen, die nach § 56 Abs. 6 in der am 30. Juni 2007 geltenden Fassung als Angehörige anspruchsberechtigt sind und zu diesem Zeitpunkt bereits das 27. Lebensjahr vollendet haben, bleiben weiterhin als Angehörige anspruchsberechtigt, so lange sich der maßgebliche Sachverhalt nicht ändert.“
* **§ 217 Abs 4:** „Mit dem (der) Versicherten nicht verwandte, andersgeschlechtliche Personen, die nach § 56 Abs. 6 in der am 30. Juni 2007 geltenden Fassung als Angehörige anspruchsberechtigt sind und zu diesem Zeitpunkt das 27. Lebensjahr noch nicht vollendet haben, bleiben weiterhin als Angehörige anspruchsberechtigt, so lange sich der maßgebliche Sachverhalt nicht ändert, längstens jedoch bis zum Ablauf des 31. Dezember 2010.“
* **§ 221 Abs 3:** „Der Ausschluss nach § 56 Abs. 10 aufgrund eines Pensionsbezuges gilt nicht für Personen, die am 31. Juli 2009 als Angehörige anspruchsberechtigt sind, solange sich der maßgebliche Sachverhalt nicht ändert.“
* **Art 2 Abs 1:** „Der Anspruch auf die Leistungen der Krankenversicherung der Personen, die am 31. Mai 1981 als Angehörige galten nach den Bestimmungen dieses Bundesgesetzes aber nicht mehr als Angehörige gelten, bleibt auch über das Ende der Angehörigeneigenschaft aufrecht, solange die Voraussetzungen für den am 31. Mai 1981 bestandenen Leistungsanspruch gegeben sind.“
* **Art 2 Abs 2:** „Der Anspruch auf die Leistungen der Krankenversicherung der Personen, die am 31. Dezember 1982 als Angehörige galten, nach den Bestimmungen dieses Bundesgesetzes aber nicht mehr als Angehörige gelten, bleibt auch über das Ende der Angehörigeneigenschaft aufrecht, solange die Voraussetzungen für den am 31. Dezember 1982 bestandenen Leistungsanspruch gegeben sind.“
* **Art 2 Abs 1:** „Der Anspruch auf die Leistungen der Krankenversicherung für Personen, die am 31. Dezember 1985 als Angehörige gelten, nach den Bestimmungen dieses Bundesgesetzes aber nicht mehr als Angehörige gelten, bleibt auch über das Ende der Angehörigeneigenschaft aufrecht, solange die Voraussetzungen für den am 31. Dezember 1985 bestandenen Leistungsanspruch gegeben sind.“
* **Art 2 Abs 1:** „Der Anspruch auf die Leistungen der Krankenversicherung für Personen, die am 31. Dezember 1987 als Angehörige galten, nach den Bestimmungen dieses Bundesgesetzes aber nicht mehr als Angehörige gelten, bleibt auch über das Ende der Angehörigeneigenschaft aufrecht, solange die Voraussetzungen für einen am 31. Dezember 1987 bestandenen Leistungsanspruch gegeben sind.“
* **Art 2:** „Der Anspruch auf die Leistungen der Krankenversicherung für Personen, die am 30. Juni 1990 als Angehörige galten, nach den Bestimmungen dieses Bundesgesetzes aber nicht mehr als Angehörige gelten, bleibt auch über das Ende der Angehörigeneigenschaft aufrecht, solange die Voraussetzungen für einen am 30. Juni 1990 bestandenen Leistungsanspruch gegeben sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt: Übergangs- und Schlussbestimmungen.

## Spannungen

**Reine Wortlautfragen**
* Die Schutzklauseln 1981 bis 1992 halten nur den Leistungsanspruch aufrecht („Der Anspruch auf die Leistungen der Krankenversicherung … bleibt auch über das Ende der Angehörigeneigenschaft aufrecht“); § 217 Abs 3 hält die Angehörigeneigenschaft aufrecht. Das Modell gibt für beide „Angehörige mit Anspruch“ aus (Lesart in `anspruchMitSchutz`).

## Befunde

* **Mit Übergangsschutz kann aus dem Nein nach § 56 ein Ja werden** (`bkuvg_uebergang_und_p56`).

## Annahmen

* Dass der Sachverhalt unverändert ist, ist eine Eingabe. `BKUVG.Angehoerige.anspruch` beantwortet nur das geltende Recht; der Schutz steht hier daneben.

## Nicht modelliert

* @nicht-modelliert p174/abs1: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (SRÄG 1992)
* @nicht-modelliert p174/abs3: Altersgrenze 18 der Waiseneigenschaft für Kinder mit Geburtstag vor 1992; die Betroffenen sind heute über dem Alter jeder Verlängerung, verbraucht
* @nicht-modelliert p174/abs4: Altersgrenze 18 der Waiseneigenschaft für Kinder mit Geburtstag vor 1992; die Betroffenen sind heute über dem Alter jeder Verlängerung, verbraucht
* @nicht-modelliert p187/abs1: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (25. Novelle)
* @nicht-modelliert p187/abs2: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (25. Novelle)
* @nicht-modelliert p187/abs2a: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (25. Novelle)
* @nicht-modelliert p187/abs3: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (25. Novelle)
* @nicht-modelliert p217/abs1: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel
* @nicht-modelliert p217/abs2: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel
* @nicht-modelliert p221/abs1: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (36. Novelle)
* @nicht-modelliert p221/abs2: Inkrafttreten, Außerkrafttreten und Anwendbarkeit der damaligen Novelle; keine Dauerregel (36. Novelle)
* @nicht-modelliert art2@NOR12161186/abs1: Auflösung der gesonderten Rücklage mit 31. Dezember 1982; verbraucht
* @nicht-modelliert art2@NOR12161191/abs2: § 105 Abs 3 Z 1 für Kinder mit 18. Geburtstag nach 1987; heute von der geltenden Fassung erfasst

Mutationsprüfung (1. Jänner 2027): Drei Überlebende: `pensionsAusschlussEntfaellt221` und `ausnahmeBleibt187` rechnen gleich (gleichwertig); zwei Mutanten ändern nur Beispieldaten, die das Ergebnis nicht bestimmen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 174, 187, 217, 221 B-KUVG und Übergangsartikel (Angehörige, Ausnahmen) | `bkuvg_partner_217`, `bkuvg_uebergang_und_p56`

set_option autoImplicit false

namespace AustrianLawLean.BKUVG.UebergangAngehoerige

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.BKUVG.Angehoerige (Sachverhalt Ergebnis Grund Verhaeltnis)

/-! ## Angehörige, deren Anspruch über eine Rechtsänderung hinaus aufrecht bleibt -/

/-- Die Änderungen mit Schutz bisheriger Angehöriger: maßgebend ist der letzte Tag vor der Änderung. -/
inductive Schutzstichtag where
  /-- BGBl. Nr. 285/1981: 31. Mai 1981. -/
  | mai1981
  /-- BGBl. Nr. 78/1983: 31. Dezember 1982. -/
  | ende1982
  /-- BGBl. Nr. 115/1986: 31. Dezember 1985. -/
  | ende1985
  /-- BGBl. Nr. 612/1987: 31. Dezember 1987. -/
  | ende1987
  /-- BGBl. Nr. 297/1990: 30. Juni 1990. -/
  | juni1990
  /-- § 174 Abs 2 (BGBl. Nr. 474/1992): 31. August 1992. -/
  | august1992
  deriving DecidableEq, Repr

/-- § 174 Abs 2 und die Übergangsartikel zu 1981 bis 1990: Bleibt der Anspruch auf Leistungen der Krankenversicherung über das Ende der Angehörigeneigenschaft aufrecht? Nur für Personen, die am
    Stichtag als Angehörige galten, nach neuem Recht aber nicht mehr, und solange die Voraussetzungen des damals bestandenen Leistungsanspruchs gegeben sind. Fehlt eine der zwei Vorbedingungen, sagt
    die Regel nichts (`offen`).
    @key 10008215/p174/abs2
    @key 10008215/art2@NOR12161184/abs1
    @key 10008215/art2@NOR12161186/abs2
    @key 10008215/art2@NOR12161189/abs1
    @key 10008215/art2@NOR12161191/abs1
    @key 10008215/art2@NOR12161195/t1 -/
def anspruchBleibt (_s : Schutzstichtag) (angehoerigAmStichtag nachNeuemRechtKeinAngehoeriger : Bool) (damaligeVoraussetzungen : Wertung) : Wertung :=
  if angehoerigAmStichtag && nachNeuemRechtKeinAngehoeriger then damaligeVoraussetzungen else offen

theorem bkuvg_schutz_alt :
    anspruchBleibt .mai1981 true true ja = ja ∧ anspruchBleibt .ende1985 true true nein = nein ∧ anspruchBleibt .august1992 true true offen = offen ∧
    anspruchBleibt .juni1990 false true ja = offen ∧ anspruchBleibt .ende1987 true false ja = offen := by decide

/-- § 187 Abs 4: Wer am 31. Dezember 1999 nach § 2 Abs 1 Z 5 als Bezieher eines Ruhe(Versorgungs)bezugs von der Krankenversicherung ausgenommen war, bleibt es, solange der maßgebliche Sachverhalt
    unverändert ist. Andernfalls sagt der Absatz nichts mehr (`offen`: dann gilt das geltende Recht).
    @key 10008215/p187/abs4 -/
def ausnahmeBleibt187 (ruhebezugAusgenommenAm31Dezember1999 : Bool) (sachverhaltUnveraendert : Wertung) : Wertung :=
  if ruhebezugAusgenommenAm31Dezember1999 && sachverhaltUnveraendert == ja then ja else offen

theorem bkuvg_ausnahme_187 :
    ausnahmeBleibt187 true ja = ja ∧ ausnahmeBleibt187 true nein = offen ∧ ausnahmeBleibt187 true offen = offen ∧
    ausnahmeBleibt187 false ja = offen := by decide

/-- § 217 Abs 3 und 4: Bleibt eine mit dem Versicherten nicht verwandte, andersgeschlechtliche Person, die nach § 56 Abs 6 in der Fassung bis 30. Juni 2007 anspruchsberechtigt war
    (`altAnspruchsberechtigt`), Angehörige? Mit vollendetem 27. Lebensjahr am 30. Juni 2007 (Abs 3): solange sich der maßgebliche Sachverhalt nicht ändert. Darunter (Abs 4): längstens bis
    31. Dezember 2010. Ändert sich der Sachverhalt oder ist die Frist abgelaufen, endet der Schutz (`nein`; ob die Person nach dem geltenden § 56 Angehörige ist, sagt er nicht). Vor dem 1. Juli
    2007 und ohne die Vorbedingung: `offen`.
    @key 10008215/p217/abs3
    @key 10008215/p217/abs4 -/
def partnerSchutz217 (altAnspruchsberechtigtNichtVerwandtAndersgeschlechtlich : Bool) (geburt : Datum) (sachverhaltUnveraendert : Wertung) (tag : Datum) : Wertung :=
  if !altAnspruchsberechtigtNichtVerwandtAndersgeschlechtlich || tag.toTag < (⟨2007, 7, 1⟩ : Datum).toTag then offen
  else if AustrianLawLean.Grundlagen.Datum.vollendetAmAnfang geburt ⟨2007, 6, 30⟩ 27 then sachverhaltUnveraendert
  else if tag.toTag ≤ (⟨2010, 12, 31⟩ : Datum).toTag then sachverhaltUnveraendert
  else nein

theorem bkuvg_partner_217 :
    partnerSchutz217 true ⟨1980, 6, 30⟩ ja ⟨2027, 1, 1⟩ = ja ∧ partnerSchutz217 true ⟨1980, 7, 1⟩ ja ⟨2027, 1, 1⟩ = nein ∧
    partnerSchutz217 true ⟨1980, 7, 1⟩ ja ⟨2010, 12, 31⟩ = ja ∧ partnerSchutz217 true ⟨1980, 7, 1⟩ ja ⟨2011, 1, 1⟩ = nein ∧
    partnerSchutz217 true ⟨1970, 1, 1⟩ nein ⟨2027, 1, 1⟩ = nein ∧ partnerSchutz217 true ⟨1970, 1, 1⟩ offen ⟨2027, 1, 1⟩ = offen ∧
    partnerSchutz217 false ⟨1970, 1, 1⟩ ja ⟨2027, 1, 1⟩ = offen ∧ partnerSchutz217 true ⟨1970, 1, 1⟩ ja ⟨2007, 6, 30⟩ = offen ∧
    partnerSchutz217 true ⟨1970, 1, 1⟩ ja ⟨2007, 7, 1⟩ = ja := by decide +kernel

/-- § 221 Abs 3: Gilt der Ausschluss nach § 56 Abs 10 wegen eines Pensionsbezugs nicht? Er gilt nicht für Personen, die am 31. Juli 2009 als Angehörige anspruchsberechtigt waren, solange sich der
    maßgebliche Sachverhalt nicht ändert. Sonst sagt der Absatz nichts (`offen`).
    @key 10008215/p221/abs3 -/
def pensionsAusschlussEntfaellt221 (anspruchsberechtigtAm31Juli2009 : Bool) (sachverhaltUnveraendert : Wertung) : Wertung :=
  if anspruchsberechtigtAm31Juli2009 && sachverhaltUnveraendert == ja then ja else offen

/-! ## Zusammen mit § 56 -/

/-- § 56 (geltendes Recht, `BKUVG.Angehoerige.anspruch`) mit dem Übergangsschutz nach `anspruchBleibt` und `partnerSchutz217`: Der Schutz (`schutz = ja`) macht aus einem Nein ein Ja, ein
    unklarer Schutz (`offen` und `schutzMoeglich`) aus einem Nein ein Offen. Für Personen ohne die Vorbedingungen (`schutzMoeglich = false`) bleibt es beim Ergebnis nach § 56.
    Lesart: Der Schutz ersetzt auch die nach neuem Recht fehlende Eigenschaft, nicht nur eine bestimmte Voraussetzung. -/
def anspruchMitSchutz (s : Sachverhalt) (schutzMoeglich : Bool) (schutz : Wertung) : Ergebnis :=
  match Angehoerige.anspruch s with
  | .angehoeriger => .angehoeriger
  | e => if !schutzMoeglich then e else if schutz = ja then .angehoeriger else if schutz = offen then .offen else e

/-- § 221 Abs 3 mit § 56 Abs 10: Wird die Person nur wegen einer Auslandspension ausgeschlossen (`nurWegenPension`) und entfällt der Ausschluss, ist sie Angehörige, wenn die übrigen Voraussetzungen des
    § 56 erfüllt sind. -/
def anspruchMit221 (s : Sachverhalt) (nurWegenPension anspruchsberechtigtAm31Juli2009 : Bool) (sachverhaltUnveraendert : Wertung) : Ergebnis :=
  if nurWegenPension && pensionsAusschlussEntfaellt221 anspruchsberechtigtAm31Juli2009 sachverhaltUnveraendert = ja then
    Angehoerige.anspruch { s with auslandsErwerbAbs10 := .nein }
  else Angehoerige.anspruch s

private def kindAusland (alter : Nat) : Sachverhalt :=
  { verhaeltnis := .kind, alter := alter, ausbildungImAusland := false, abs9Ausschluss := .nein, auslandsErwerbAbs10 := .ja }

theorem bkuvg_uebergang_und_p56 :
    anspruchMitSchutz (kindAusland 10) false ja = .keinAngehoeriger .ausschlussAbs10 ∧
    anspruchMitSchutz (kindAusland 10) true ja = .angehoeriger ∧ anspruchMitSchutz (kindAusland 10) true offen = .offen ∧
    anspruchMitSchutz (kindAusland 10) true nein = .keinAngehoeriger .ausschlussAbs10 ∧
    anspruchMit221 (kindAusland 10) true true ja = .angehoeriger ∧
    anspruchMit221 (kindAusland 40) true true ja = .keinAngehoeriger .altersgrenze ∧
    anspruchMit221 (kindAusland 10) false true ja = .keinAngehoeriger .ausschlussAbs10 ∧
    anspruchMit221 (kindAusland 10) true false ja = .keinAngehoeriger .ausschlussAbs10 ∧
    anspruchMit221 (kindAusland 10) true true nein = .keinAngehoeriger .ausschlussAbs10 := by decide

end AustrianLawLean.BKUVG.UebergangAngehoerige
