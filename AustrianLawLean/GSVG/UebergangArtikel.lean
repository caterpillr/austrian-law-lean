import AustrianLawLean.ASVG.NachtraegeNovellen
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# GSVG: Übergangsartikel der Novellen 1979 bis 2009

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0, GSVG (Gesetzesnummer `10008422`), die 38 Übergangsartikel:
Art. 2 (`NOR12161272`),
Art. 2 (`NOR12161275`),
Art. 2 (`NOR12161279`),
Art. 2 (`NOR12161284`),
Art. 2 (`NOR12161287`),
Art. 2 (`NOR12161278`),
Art. 2 (`NOR12161289`),
Art. 2 (`NOR12161297`),
Art. 2 (`NOR12161300`),
Art. 2 (`NOR12161303`),
Art. 2 (`NOR12161306`),
Art. 2 (`NOR12161314`),
Art. 2 (`NOR12161315`),
Art. 2 (`NOR12161291`),
Art. 3 (`NOR12161276`),
Art. 3 (`NOR12161273`),
Art. 3 (`NOR12161285`),
Art. 3 (`NOR12161288`),
Art. 3 (`NOR12161290`),
Art. 3 (`NOR12161292`),
Art. 3 (`NOR12161298`),
Art. 3 (`NOR12161280`),
Art. 3 (`NOR12161301`),
Art. 3 (`NOR12161304`),
Art. 3 (`NOR12161307`),
Art. 4 (`NOR12161286`),
Art. 4 (`NOR12161295`),
Art. 5 (`NOR12161296`),
Art. 5 (`NOR12161312`),
Art. 6 (`NOR12161294`),
Art. 7 (`NOR12161309`),
Art. 8 (`NOR12161310`),
Art. 10 (`NOR12161268`),
Art. 13 (`NOR12161269`),
Art. 13 (`NOR40024065`),
Art. 21 (`NOR12161270`),
Art. 34 (`NOR40259600`),
Art. 79 (`NOR40114561`).

Personenkreis: je Funktion genannt. Heute noch von Bedeutung sind fortdauernde Versicherungen, Ausnahmen und
Angehörigenansprüche aus alten Stichtagen, Anträge ohne Endfrist und die Erwerbsunfähigkeitspension ohne Rehabilitation.

Zitate:
* **Art. II Abs. 1 (BGBl. Nr. 485/1984):** „bleiben pflichtversichert, solange die für den Bestand der Pflichtversicherung nach den bisherigen Vorschriften maßgeblichen Voraussetzungen weiterhin zutreffen.“
* **Art. II Abs. 1 (BGBl. Nr. 112/1986):** „einem solchen Antrag hat der Versicherungsträger mit Wirkung von dem auf den Antrag folgenden Ersten eines Kalendervierteljahres zu entsprechen.“
* **Art. II Abs. 11 (BGBl. Nr. 112/1986):** „Von der Pflichtversicherung in der Krankenversicherung nach dem Gewerblichen Sozialversicherungsgesetz sind Personen ausgenommen“
* **Art. III Abs. 4 (BGBl. Nr. 112/1986):** „ohne daß ihm Maßnahmen der Rehabilitation gewährt worden sind“
* **Art. II Abs. 5 (BGBl. Nr. 485/1984):** „sonst ab dem auf die Antragstellung folgenden Monatsersten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu den Übergangsartikeln führt das RIS die Rechtsprechung nicht unter einem eigenen Artikelzeichen; eine Abfrage
‚GSVG §132 Abs3‘ (Justiz) und eine Suche nach ‚„Novelle zum GSVG“ UND Rehabilitation UND „Abs 3“‘ (Justiz, nur Rechtssätze)
ergaben am 31. Dezember 2026 je 0 Treffer. VwGH, VfGH, BVwG und Entscheidungstexte nicht abgefragt.

## Befunde

* Eine 1986 ausgenommene Person kann heute nicht mehr in die Krankenversicherung der Selbständigen wechseln; beide
  Antragsfristen sind abgelaufen (`gsvg_art_ausnahme1986`).
* Wer eine alte Antragsfrist versäumt hat, verliert den Anspruch nicht; die Leistung beginnt später (`gsvg_art_antrag`).

## Annahmen und Lesarten

* Die Voraussetzungen der jeweiligen Absätze sind zusammengefasst als Eingabe.
* Art. III Abs. 4 (1987) gilt nach dem RIS weiter. Wie er sich zu § 132 Abs 2 und zum heutigen Wortlaut des § 132 Abs 3
  verhält, ist nicht geprüft; die Ziffern 1, 2 und 4 des Abs 3 setzen eine Rehabilitation voraus und werden nicht verlangt.
* Wer im Juni 1986 befreit war, ist auch als Hinterbliebene oder Hinterbliebener mit Pension danach ausgenommen.
* Der Tag nach dem Antrag, an dem das Ausscheiden wirkt, ist der nächste Quartalserste nach dem Antragstag.
* Fällt das Ende einer Antragsfrist auf ein Wochenende, ist offen, ob ein Antrag am folgenden Werktag rechtzeitig war.

## Offene Lücken

* Art. II Abs. 8 und 9 (1985) verweisen für Hinterbliebenenpensionen aus alten Pensionen auf §§ 139 und 145 in der Fassung vom
  31. Dezember 1984. Diese Fassung ist nicht gelesen.
* Art. III Abs. 11 (1988) verweist für die Bemessung auf § 122 in der damaligen Fassung.

## Nicht modelliert

@nicht-modelliert art2@NOR12161272/abs1/satz1-2: Befreiungsantrag bis 31. Dezember 1980; wer befreit wurde, bleibt es nach dem Bescheid
@nicht-modelliert art2@NOR12161272/abs2/satz1-4: Erstattung der Beiträge zu dieser Befreiung; erledigt
@nicht-modelliert art2@NOR12161275/abs1/satz1-2: Verzugszinsen bis zu einer Verordnung, Beiträge vor 1981
@nicht-modelliert art2@NOR12161275/abs2: Mahnverfahren bis Ende 1980, erledigt
@nicht-modelliert art2@NOR12161275/abs3: Neue Fassung des § 57 Abs 1 auch für frühere Fälle; für heutige Fälle ohne Unterschied
@nicht-modelliert art2@NOR12161275/abs4: Neue Fassung des § 61a auch für frühere Stichtage; für heutige Fälle ohne Unterschied
@nicht-modelliert art2@NOR12161275/abs5-6: Geltung nach dem Stichtag (1980 bzw. 1986); jeder heutige Stichtag liegt danach
@nicht-modelliert art2@NOR12161275/abs7/satz1-3: Antrag nur bis 31. Dezember 1981, abgelaufen
@nicht-modelliert art2@NOR12161279: Geltung neuer Fassungen für Entbindungen und Stichtage um 1981 und 1982, ein Antrag nur bis Ende 1982; erledigt
@nicht-modelliert art2@NOR12161284/abs2: Geltung nach dem Stichtag 1982; jeder heutige Stichtag liegt danach
@nicht-modelliert art2@NOR12161284/abs3/satz1-4: Ausgleichszulage für Stichtage um 1983 mit land(forst)wirtschaftlichen Flächen; wirkt nur für damals festgestellte Zulagen
@nicht-modelliert art2@NOR12161284/abs4/satz1-2: Zustellung von Einheitswertbescheiden 1982 und 1983, erledigt
@nicht-modelliert art2@NOR12161284/abs5-7: Anpassungsfaktor, Jahresausgleich und Rücklage 1983, erledigt
@nicht-modelliert art2@NOR12161287/abs1/satz1: Geltung nach dem Stichtag 1983; jeder heutige Stichtag liegt danach
@nicht-modelliert art2@NOR12161287/abs1/satz2: Alte Fassung des § 145 Abs 1 lit c für Hinterbliebenenpensionen aus Alterspensionen mit Stichtag vor 1984 (heute Höchstbetagte); alte Fassung nicht gelesen
@nicht-modelliert art2@NOR12161287/abs2-3: Zusammentreffen vor 1984 und Anträge ab 1984, erledigt
@nicht-modelliert art2@NOR12161287/abs4/satz1-2: Aufrechnung alter Zuschläge bei Nachzahlung, erledigt
@nicht-modelliert art2@NOR12161287/abs5: Zuschläge für Beitragsmonate neben der Alterspension bis 1983, erledigt
@nicht-modelliert art2@NOR12161287/abs6/satz1-2: Ausgleichszulage ab Stichtag 1984, jeder heutige Stichtag liegt danach
@nicht-modelliert art2@NOR12161287/abs7-9: Anpassungsfaktor 1984, Zeiträume vor 1984 und Erwerbstätigkeit über den Jahreswechsel 1983; erledigt
@nicht-modelliert art2@NOR12161278/abs2: Neue Fassung des § 83 Abs 6 auch für frühere Fälle; für heutige Fälle ohne Unterschied
@nicht-modelliert art2@NOR12161278/abs3: Witwerpension nur bei Versicherungsfall nach dem 31. Mai 1981; wie beim ASVG nur noch Altbestand
@nicht-modelliert art2@NOR12161278/abs4/satz1-2: Staffelung der Witwerpension, seit 1995 volle Höhe
@nicht-modelliert art2@NOR12161278/abs5-7: Ausnahme von der Staffelung und Stichtage 1981, erledigt
@nicht-modelliert art2@NOR12161289/abs1/satz3: Betrifft § 4 Abs 2 Z 6 in der damaligen Fassung, die es nicht mehr gibt
@nicht-modelliert art2@NOR12161289/abs2: Aufwertungszahl für die Zeit vor 1986, erledigt
@nicht-modelliert art2@NOR12161289/abs3: Altes Ruhen für Dezember 1984; Ruhen neben Erwerbseinkommen gibt es nicht mehr
@nicht-modelliert art2@NOR12161289/abs4: Geltung nach dem Stichtag 1984; jeder heutige Stichtag liegt danach
@nicht-modelliert art2@NOR12161289/abs6/satz1-2: Wartezeit für Stichtage 1985 bis 1992, erledigt
@nicht-modelliert art2@NOR12161289/abs8/satz1: Geltung nach dem Stichtag 1984
@nicht-modelliert art2@NOR12161289/abs8/satz2: Hinterbliebenenpensionen aus Pensionen mit Stichtag vor 1985 nach der alten Fassung der §§ 139 und 145; alte Fassung nicht gelesen
@nicht-modelliert art2@NOR12161289/abs9/satz1-2: Günstigkeitsregel für Stichtage 1985 und 1986 zur alten Fassung des § 139; alte Fassung nicht gelesen
@nicht-modelliert art2@NOR12161289/abs10: Günstigkeitsregel für Stichtage Jänner bis April 1985; diese Pensionen sind festgestellt
@nicht-modelliert art2@NOR12161289/abs11-13: Höchstausmaße und Stichtage 1985 bis 1991; jeder heutige Stichtag liegt danach
@nicht-modelliert art2@NOR12161297/abs2: § 102 Abs 4 auch für Versicherungsfälle vor 1987; für heutige Fälle ohne Unterschied
@nicht-modelliert art2@NOR12161297/abs3: Geltung nach dem Stichtag 1986
@nicht-modelliert art2@NOR12161297/abs4/satz1-2: Schul- und Studienzeiten für Stichtage 1988 bis 1992, erledigt
@nicht-modelliert art2@NOR12161297/abs4/z1-2: Anteile der Schul- und Studienzeiten nach Jahrgängen bis 1937, diese Pensionen sind festgestellt
@nicht-modelliert art2@NOR12161297/abs4/s1: Berücksichtigung dieser Zeiten, erledigt
@nicht-modelliert art2@NOR12161297/abs5-7: Weitere Regeln für Stichtage 1988 bis 1991, erledigt
@nicht-modelliert art2@NOR12161297/abs8: § 128 Abs 2 Z 1 gilt für jedes heute lebende Kind
@nicht-modelliert art2@NOR12161297/abs9: Nachentrichtung bis 31. Dezember 1988, abgelaufen
@nicht-modelliert art2@NOR12161297/abs10: Versicherungswert für am 31. Dezember 1987 festgestellte Ausgleichszulagen; wirkt nur für diese
@nicht-modelliert art2@NOR12161300/abs1/satz1-4: Vorzeitige Abschreibung und nicht entnommener Gewinn, Antrag je Auflösungsjahr; die Rücklagen sind abgeschafft
@nicht-modelliert art2@NOR12161300/abs2/satz1-2: Antrag bis 30. Juni 1989, abgelaufen
@nicht-modelliert art2@NOR12161300/abs3: Günstigere alte Fassung des § 123 für Jahrgänge bis 1927 bzw. 1932; diese Pensionen sind festgestellt
@nicht-modelliert art2@NOR12161303/abs1: Keine Rechtskraft gegen die neuen §§ 4 und 130, erledigt
@nicht-modelliert art2@NOR12161303/abs2/satz1-2: Antrag bis 31. Dezember 1990, abgelaufen
@nicht-modelliert art2@NOR12161303/abs3: Ruhen bis 1989, erledigt
@nicht-modelliert art2@NOR12161303/abs4: § 149 auch für frühere Stichtage; heute gilt die geltende Fassung für alle
@nicht-modelliert art2@NOR12161303/abs5/satz1: § 149 Abs 8 auch für frühere Stichtage; Beginn der Leistung: Antragsregel
@nicht-modelliert art2@NOR12161303/abs6/satz1: § 151 Abs 3 auf bestehende Ansprüche; Beginn der Erhöhung: Antragsregel
@nicht-modelliert art2@NOR12161306/abs1/satz1-2: Austritt bis 31. Dezember 1990, abgelaufen
@nicht-modelliert art2@NOR12161306/abs3: § 55 Abs 2 Z 1 von Amts wegen auch für frühere Fälle; erledigt
@nicht-modelliert art2@NOR12161306/abs4: Geltung nach dem Stichtag 30. Juni 1990
@nicht-modelliert art2@NOR12161306/abs5: Ersatz der Beitragsgrundlage durch § 25a Abs 3 und 4 auf Antrag; die Grundlage selbst rechnet nichts hier, Beginn siehe Antragsregel
@nicht-modelliert art2@NOR12161306/abs6/satz1: Abs 5 auch für schon zuerkannte Ansprüche; Beginn der Erhöhung: Antragsregel
@nicht-modelliert art2@NOR12161314: Frist für die erstmalige Geltendmachung der Beitragsgrundlagen 1991, abgelaufen
@nicht-modelliert art2@NOR12161291/abs1/satz3: Beitragsgrundlage der Verpächter aus der Verpachtung; die Beitragsgrundlage ist Eingabe
@nicht-modelliert art2@NOR12161291/abs2: Antrag bis 31. Dezember 1986, abgelaufen
@nicht-modelliert art2@NOR12161291/abs3: § 41 auch für nicht verjährte ältere Rückforderungen, heute verjährt
@nicht-modelliert art2@NOR12161291/abs4: Geltung nach dem Stichtag 1985
@nicht-modelliert art2@NOR12161291/abs5/satz1: §§ 61 Abs 2 und 136 Abs 1 auch für Versicherungsfälle vor 1986; Beginn: Antragsregel
@nicht-modelliert art2@NOR12161291/abs7-9: Geltung nach den Stichtagen 1984 und 1985
@nicht-modelliert art2@NOR12161291/abs10: Anpassungsfaktor 1986, erledigt
@nicht-modelliert art2@NOR12161291/abs11/s1/satz1: Die Ausnahme zählt für die Angehörigeneigenschaft nicht; die Angehörigenfunktionen fragen die Ausnahme nicht ab
@nicht-modelliert art3@NOR12161276/abs1: Fassungsanordnung zur 2. Novelle
@nicht-modelliert art3@NOR12161276/abs2/satz1-2: Befreiungsantrag bis 31. Dezember 1981, abgelaufen; wer befreit wurde, bleibt es nach dem Bescheid
@nicht-modelliert art3@NOR12161276/abs3/satz1-3: Erstattung der Beiträge zu dieser Befreiung; erledigt
@nicht-modelliert art3@NOR12161273: Rückwirkende Verordnungsermächtigungen, Einheitswerte 1979 bis 1981 und Ausgleichszulagen der 21. GSPVG-Novelle; erledigt
@nicht-modelliert art3@NOR12161285: Anpassungsfaktor 1983 und Einheitswerte ab 1983, erledigt
@nicht-modelliert art3@NOR12161288: Erhöhung der Richtsätze 1984, erledigt
@nicht-modelliert art3@NOR12161290: Änderungen an der 4. und 8. Novelle, Beitragssätze 1985 und 1986; erledigt
@nicht-modelliert art3@NOR12161292/abs1-3: Ausbesserungen an der 9. Novelle
@nicht-modelliert art3@NOR12161292/abs5: Betrag für Jungholz und Mittelberg in DM, erledigt
@nicht-modelliert art3@NOR12161292/abs6/satz1-2: Überweisungen 1986, erledigt
@nicht-modelliert art3@NOR12161298/abs1: Ergänzung der 10. Novelle, gerechnet als Art. II dieser Novelle
@nicht-modelliert art3@NOR12161298/abs2/satz1-2: Ergänzung der 10. Novelle zur Angehörigeneigenschaft, gerechnet als Art. II Abs 11
@nicht-modelliert art3@NOR12161298/abs4-5: Rückwirkendes Inkrafttreten und Bundesbeitrag 1987
@nicht-modelliert art3@NOR12161298/abs6-7: Anpassung 1988 erst ab 1. Juli, erledigt
@nicht-modelliert art3@NOR12161298/abs8/satz1-2: Zuschlag für Jänner bis Juni 1988, erledigt
@nicht-modelliert art3@NOR12161298/abs9-10: Verrechnung und Aufhebung, keine Folge für Versicherte
@nicht-modelliert art3@NOR12161298/abs11: Bemessung nach § 122 in der damaligen Fassung; nicht gelesen
@nicht-modelliert art3@NOR12161280/abs1/satz1-4: Weiterversicherung auf Antrag bis 31. Dezember 1982, abgelaufen
@nicht-modelliert art3@NOR12161280/abs3: Einheitswerte bis 1982
@nicht-modelliert art3@NOR12161301: Finanzierungsrahmen 1988, Einheitswerte und Ergänzung der 13. Novelle; erledigt
@nicht-modelliert art3@NOR12161304: Einheitswerte bis 1990 und Anpassungsfaktor 1990 (1,030), erledigt
@nicht-modelliert art3@NOR12161307: Anpassung und Sonderzahlung Juli 1990, erledigt
@nicht-modelliert art4@NOR12161286: Inkrafttreten 1983
@nicht-modelliert art4@NOR12161295: Ersatz fehlender Beitragsgrundlagen für 1987 und 1988, erledigt
@nicht-modelliert art5@NOR12161296: Überweisungen 1987 und Ergänzung der 10. Novelle
@nicht-modelliert art5@NOR12161312: § 67 und §§ 130 bis 132 nur bei Stichtag nach dem 31. März 1991; jeder heutige Stichtag liegt danach
@nicht-modelliert art6: Aufwertungszahl 1987, erledigt
@nicht-modelliert art7: Anpassungsfaktor und Aufwertungszahl 1991 und Zusätze zur 17. Novelle, erledigt
@nicht-modelliert art8: Energiekostenzuschuss und Abgeltung Jänner 1991, ausgezahlt
@nicht-modelliert art13@NOR12161269: Beitragsgrundlagen, Ausgleichszulagen und Befreiungsanträge um 1978 und 1979, erledigt
@nicht-modelliert art13@NOR40024065: Euro-Umstellung bei Gerichtskosten, ohne Folge für die Sozialversicherung
@nicht-modelliert art21: Vorzeitige Alterspension mit §§ 253b und 276b ASVG für Befreite; diese Pension gibt es für neue Stichtage nicht mehr
@nicht-modelliert art34: Übergang zur Exekutionsordnungs-Novelle 1992, betrifft Exekutionsverfahren
@nicht-modelliert art79: Inkrafttreten strafrechtlicher Änderungen, ohne Folge für das GSVG

## Mutationstest

`tools/mutiere.py`, 1. Jänner 2027: alle gültigen Mutanten werden von den Sätzen getötet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Übergangsartikel des GSVG (Angehörige, fortdauernde Versicherung, Ausnahme 1986, Anträge ohne Endfrist, Erwerbsunfähigkeit ohne Rehabilitation) | `gsvg_art_angehoerige`, `gsvg_art_ausnahme1986`, `gsvg_art_antrag`, `gsvg_art_verpaechter`, `gsvg_art_ohne_reha`

set_option autoImplicit false

namespace AustrianLawLean.GSVG.UebergangArtikel

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG.NachantraegeAltfaelle547 (Beginn folgenderMonatserster)
open AustrianLawLean.ASVG.NachtraegeNovellen (fristBeginn)

/-! ## Fortdauernde Versicherung und Angehörige -/

/-- Fortdauer alter Angehörigenansprüche: Wer am Stichtag (31. 5. 1981, 31. 12. 1982, 31. 12. 1985, 31. 12. 1987 oder 30. 6. 1990) als
    Angehörige oder Angehöriger galt und nach der Neuregelung nicht mehr gilt, behält den Anspruch, solange die damaligen
    Leistungsvoraussetzungen zutreffen; ebenso, wer zwischen 1. Juli 1986 und 31. Dezember 1987 als Angehörige Leistungen bezog.
    `galtDamals`: in einem dieser Fälle gewesen und die Eigenschaft durch die Neuregelung verloren; `voraussetzungen`: die
    Voraussetzungen bestehen seither fort. Sonst regelt der Artikel den Fall nicht (`none`).
    @key 10008422/art2@NOR12161278/abs1
    @key 10008422/art2@NOR12161284/abs1
    @key 10008422/art2@NOR12161297/abs1
    @key 10008422/art2@NOR12161306/abs2
    @key 10008422/art2@NOR12161291/abs6
    @key 10008422/art2@NOR12161291/abs11/s1/satz2 -/
def angehoerigeFortdauer (galtDamals : Bool) (voraussetzungen : Wertung) : Option Wertung :=
  if galtDamals then some voraussetzungen else none

/-- Fortdauer der Pflichtversicherung in der Krankenversicherung: Am 31. Dezember 1984 Pflichtversicherte, die durch die Neuregelung
    ausgenommen wären, und Verpächter vom 31. Dezember 1986 bleiben versichert, solange die bisherigen Voraussetzungen zutreffen.
    Geht als `altbestand` in `GSVG.Ausnahmen.pflichtNachP2` ein. Die Verpächter können nach `verpaechterAusscheidenAb` ausscheiden.
    @key 10008422/art2@NOR12161289/abs1/satz1
    @key 10008422/art2@NOR12161289/abs1/satz2
    @key 10008422/art2@NOR12161291/abs1/satz1 -/
def altbestandKv (betroffen : Bool) (voraussetzungen : Wertung) : Wertung := (ofBool betroffen).und voraussetzungen

/-- Der auf den Tag folgende Erste eines Kalendervierteljahres. -/
def naechstesQuartal (d : Datum) : Datum :=
  if d.monat ≤ 3 then ⟨d.jahr, 4, 1⟩
  else if d.monat ≤ 6 then ⟨d.jahr, 7, 1⟩
  else if d.monat ≤ 9 then ⟨d.jahr, 10, 1⟩
  else ⟨d.jahr + 1, 1, 1⟩

/-- Antrag eines weiterhin pflichtversicherten Verpächters auf Ausscheiden: Er wirkt ab dem folgenden Ersten eines
    Kalendervierteljahres. `none`, wenn die Person nicht zu diesem Altbestand gehört oder keinen Antrag gestellt hat.
    @key 10008422/art2@NOR12161291/abs1/satz2 -/
def verpaechterAusscheidenAb (altbestandVerpaechter : Bool) (antrag : Option Datum) : Option Datum :=
  if altbestandVerpaechter then antrag.map naechstesQuartal else none

/-- Ausnahme von der Krankenversicherung für Personen, die am 30. Juni 1986 nach § 233 Abs 3 oder 4 befreit waren, und für
    Bezieher einer Pension nach ihnen (`befreit1986`): Ist am Tag `tag` ausgenommen? Ein Antrag auf Ende der Ausnahme wirkt ab dem
    folgenden Monatsersten, nur bis 31. Dezember 1988 (mit beendeter freiwilliger ASVG-Versicherung im Antragsmonat) oder ab
    27. Mai 1993 bis 30. Juni 1994. Ein Antrag vom 1. Jänner 1989 bis 26. Mai 1993 ist offen (darunter der 2. Jänner 1989, der
    erste Werktag nach dem Samstag 31. Dezember 1988).
    @key 10008422/art2@NOR12161291/abs11/satz1
    @key 10008422/art2@NOR12161291/abs11/z1
    @key 10008422/art2@NOR12161291/abs11/z2
    @key 10008422/art3@NOR12161298/abs3/satz1
    @key 10008422/art3@NOR12161298/abs3/satz2
    @key 10008422/art2@NOR12161315/t1/satz1
    @key 10008422/art2@NOR12161315/t1/satz2 -/
def ausgenommen1986 (befreit1986 : Bool) (antrag : Option Datum) (freiwilligeAsvgBeendet : Bool) (tag : Datum) : Wertung :=
  if !befreit1986 then nein
  else match antrag with
    | none => ja
    | some a =>
      let wirkt := ofBool (Datum.lt tag (folgenderMonatserster a))
      if Datum.le a ⟨1988, 12, 31⟩ then (if freiwilligeAsvgBeendet then wirkt else ja)
      else if Datum.lt a ⟨1993, 5, 27⟩ then offen
      else if Datum.le a ⟨1994, 6, 30⟩ then wirkt
      else ja

/-! ## Anträge ohne Endfrist -/

/-- Die alten Antragsregeln, nach deren Frist die Leistung nur später beginnt. -/
inductive Antragsregel where
  /-- Art. X (1979): § 128 Abs 1 auf frühere Stichtage. -/
  | kinder1979
  /-- Art. II Abs 5 (1985): erstmals Anspruch durch den neuen § 120. -/
  | anspruch1985
  /-- Art. II Abs 5 (1986): Witwen(Witwer)pension bei Betriebsfortführung. -/
  | witwen1986
  /-- Art. II Abs 5 (1990): Ausgleichszulage oder Mehrbetrag. -/
  | ausgleichszulage1990
  /-- Art. II Abs 6 (1990): Erhöhung nach § 151 Abs 3. -/
  | erhoehung1989
  /-- Art. II Abs 6 (1990): Erhöhung durch die ersetzte Beitragsgrundlage (ohne Frist). -/
  | beitragsgrundlage1990
  deriving DecidableEq, Repr

/-- Tag, ab dem die Leistung bei rechtzeitigem Antrag gebührt. -/
def fruehestens : Antragsregel → Datum
  | .kinder1979 => ⟨1979, 1, 1⟩
  | .anspruch1985 => ⟨1985, 1, 1⟩
  | .witwen1986 => ⟨1986, 1, 1⟩
  | .ausgleichszulage1990 => ⟨1990, 1, 1⟩
  | .erhoehung1989 => ⟨1989, 1, 1⟩
  | .beitragsgrundlage1990 => ⟨1990, 7, 1⟩

/-- Letzter Tag der Frist; `none`: keine Frist. Alle Fristenden sind Werktage. -/
def fristEndeAlt : Antragsregel → Option Datum
  | .kinder1979 => some ⟨1979, 12, 31⟩
  | .anspruch1985 => some ⟨1985, 12, 31⟩
  | .witwen1986 => some ⟨1986, 12, 31⟩
  | .ausgleichszulage1990 => some ⟨1990, 12, 31⟩
  | .erhoehung1989 => some ⟨1990, 12, 31⟩
  | .beitragsgrundlage1990 => none

/-- Beginn der Leistung: bei Antrag innerhalb der Frist ab dem Tag der Regel, sonst ab dem folgenden Monatsersten; ohne Frist
    immer ab dem Tag der Regel. `voraussetzung` fasst die Bedingungen des jeweiligen Absatzes zusammen.
    @key 10008422/art10/t1/satz1
    @key 10008422/art10/t1/satz2
    @key 10008422/art2@NOR12161289/abs5
    @key 10008422/art2@NOR12161291/abs5/satz2
    @key 10008422/art2@NOR12161303/abs5/satz2
    @key 10008422/art2@NOR12161303/abs6/satz2
    @key 10008422/art2@NOR12161306/abs6/satz2 -/
def leistungsbeginn (r : Antragsregel) (voraussetzung : Wertung) (antrag : Datum) : Beginn :=
  match voraussetzung with
  | .nein => .nichtErfasst
  | .offen => .offen
  | .ja => match fristEndeAlt r with
    | none => .ab (fruehestens r)
    | some e => fristBeginn (.ab (fruehestens r)) e e (folgenderMonatserster antrag) antrag

/-! ## Erwerbsunfähigkeitspension ohne Rehabilitation -/

/-- Welche Pension die Person bezieht. -/
inductive Bezug where
  /-- Pension der geminderten Arbeitsfähigkeit nach dem ASVG. -/
  | gemindertAsvg
  /-- Erwerbsunfähigkeitspension nach dem GSVG. -/
  | euGsvg
  /-- Erwerbsunfähigkeitspension nach dem BSVG. -/
  | euBsvg
  /-- Eine andere Pension. -/
  | andere
  deriving DecidableEq, Repr

/-- Art. III Abs 4 (BGBl. Nr. 112/1986): § 132 Abs 3 gilt entsprechend auch ohne gewährte Rehabilitation für Bezieher einer
    solchen Pension, die während des Anspruchs mindestens 36 Beitragsmonate der Pflichtversicherung nach dem GSVG durch eine
    Erwerbstätigkeit erworben haben und dauernd außerstande sind, ihr nachzugehen (Wertung). `none`, wenn der Artikel den Fall
    nicht regelt (mit Rehabilitation gilt § 132 Abs 3 selbst, andere Pension).
    @key 10008422/art3@NOR12161292/abs4 -/
def ohneReha (bezug : Bezug) (rehaGewaehrt : Bool) (beitragsmonate : Nat) (dauerndAusserstande : Wertung) : Option Wertung :=
  if rehaGewaehrt ∨ bezug = .andere then none
  else some ((ofBool (decide (36 ≤ beitragsmonate))).und dauerndAusserstande)

/-! ## Sätze -/

/-- Nur wer durch die alte Neuregelung betroffen war, behält den Anspruch; dann entscheiden die fortbestehenden Voraussetzungen.
    Ohne Altbestand entsteht kein Fortbestand der Versicherung. -/
theorem gsvg_art_angehoerige :
    angehoerigeFortdauer true ja = some ja ∧ angehoerigeFortdauer true nein = some nein ∧
    angehoerigeFortdauer true offen = some offen ∧ angehoerigeFortdauer false ja = none ∧
    altbestandKv true ja = ja ∧ altbestandKv true offen = offen ∧ altbestandKv true nein = nein ∧ altbestandKv false ja = nein := by
  decide

/-- Ausgenommen bleibt, wer nichts beantragt hat oder die Frist versäumt hat; ein rechtzeitiger Antrag wirkt ab dem folgenden
    Monatsersten. -/
theorem gsvg_art_ausnahme1986 :
    ausgenommen1986 false none false ⟨2026, 12, 31⟩ = nein ∧ ausgenommen1986 true none false ⟨2026, 12, 31⟩ = ja ∧
    ausgenommen1986 true (some ⟨1988, 12, 31⟩) true ⟨1988, 12, 31⟩ = ja ∧
    ausgenommen1986 true (some ⟨1988, 12, 31⟩) true ⟨1989, 1, 1⟩ = nein ∧
    ausgenommen1986 true (some ⟨1988, 12, 31⟩) false ⟨2026, 1, 1⟩ = ja ∧
    ausgenommen1986 true (some ⟨1989, 1, 1⟩) false ⟨2026, 1, 1⟩ = offen ∧
    ausgenommen1986 true (some ⟨1989, 1, 2⟩) true ⟨2026, 1, 1⟩ = offen ∧
    ausgenommen1986 true (some ⟨1989, 1, 3⟩) true ⟨2026, 1, 1⟩ = offen ∧
    ausgenommen1986 true (some ⟨1993, 5, 26⟩) false ⟨2026, 1, 1⟩ = offen ∧
    ausgenommen1986 true (some ⟨1993, 5, 27⟩) false ⟨1993, 5, 31⟩ = ja ∧
    ausgenommen1986 true (some ⟨1993, 5, 27⟩) false ⟨1993, 6, 1⟩ = nein ∧
    ausgenommen1986 true (some ⟨1994, 6, 30⟩) false ⟨1994, 7, 1⟩ = nein ∧
    ausgenommen1986 true (some ⟨1994, 7, 1⟩) false ⟨2026, 1, 1⟩ = ja := by decide +kernel

/-- Nach Fristablauf beginnt die Leistung mit dem folgenden Monatsersten; die Erhöhung aus der ersetzten Beitragsgrundlage kennt
    keine Frist. -/
theorem gsvg_art_antrag :
    leistungsbeginn .anspruch1985 ja ⟨1985, 12, 31⟩ = .ab ⟨1985, 1, 1⟩ ∧
    leistungsbeginn .anspruch1985 ja ⟨1986, 1, 1⟩ = .ab ⟨1986, 2, 1⟩ ∧
    leistungsbeginn .kinder1979 ja ⟨1979, 12, 31⟩ = .ab ⟨1979, 1, 1⟩ ∧
    leistungsbeginn .kinder1979 ja ⟨1980, 1, 1⟩ = .ab ⟨1980, 2, 1⟩ ∧
    leistungsbeginn .witwen1986 ja ⟨1986, 12, 31⟩ = .ab ⟨1986, 1, 1⟩ ∧
    leistungsbeginn .witwen1986 ja ⟨1987, 1, 1⟩ = .ab ⟨1987, 2, 1⟩ ∧
    leistungsbeginn .ausgleichszulage1990 ja ⟨1990, 12, 31⟩ = .ab ⟨1990, 1, 1⟩ ∧
    leistungsbeginn .ausgleichszulage1990 ja ⟨1991, 1, 1⟩ = .ab ⟨1991, 2, 1⟩ ∧
    leistungsbeginn .erhoehung1989 ja ⟨1990, 12, 31⟩ = .ab ⟨1989, 1, 1⟩ ∧
    leistungsbeginn .erhoehung1989 ja ⟨1991, 1, 1⟩ = .ab ⟨1991, 2, 1⟩ ∧
    leistungsbeginn .erhoehung1989 ja ⟨2026, 7, 14⟩ = .ab ⟨2026, 8, 1⟩ ∧
    leistungsbeginn .beitragsgrundlage1990 ja ⟨2026, 7, 14⟩ = .ab ⟨1990, 7, 1⟩ ∧
    leistungsbeginn .anspruch1985 nein ⟨1985, 1, 1⟩ = .nichtErfasst ∧
    leistungsbeginn .anspruch1985 offen ⟨1985, 1, 1⟩ = .offen := by decide +kernel

/-- Das Ausscheiden wirkt ab dem folgenden Quartalsersten, auch bei Antrag an einem Quartalsersten. -/
theorem gsvg_art_verpaechter :
    verpaechterAusscheidenAb true (some ⟨2026, 3, 31⟩) = some ⟨2026, 4, 1⟩ ∧
    verpaechterAusscheidenAb true (some ⟨2026, 4, 1⟩) = some ⟨2026, 7, 1⟩ ∧
    verpaechterAusscheidenAb true (some ⟨2026, 7, 1⟩) = some ⟨2026, 10, 1⟩ ∧
    verpaechterAusscheidenAb true (some ⟨2026, 9, 30⟩) = some ⟨2026, 10, 1⟩ ∧
    verpaechterAusscheidenAb true (some ⟨2026, 10, 1⟩) = some ⟨2027, 1, 1⟩ ∧
    verpaechterAusscheidenAb true (some ⟨2026, 6, 30⟩) = some ⟨2026, 7, 1⟩ ∧
    verpaechterAusscheidenAb true none = none ∧ verpaechterAusscheidenAb false (some ⟨2026, 1, 1⟩) = none := by
  decide +kernel

/-- Ohne Rehabilitation braucht es 36 Beitragsmonate und die dauernde Unfähigkeit; mit Rehabilitation oder bei anderer Pension
    regelt der Artikel nichts. -/
theorem gsvg_art_ohne_reha :
    ohneReha .euGsvg false 36 ja = some ja ∧ ohneReha .euGsvg false 35 ja = some nein ∧
    ohneReha .gemindertAsvg false 36 offen = some offen ∧ ohneReha .euBsvg false 36 nein = some nein ∧
    ohneReha .euGsvg true 36 ja = none ∧ ohneReha .andere false 36 ja = none := by decide

end AustrianLawLean.GSVG.UebergangArtikel
