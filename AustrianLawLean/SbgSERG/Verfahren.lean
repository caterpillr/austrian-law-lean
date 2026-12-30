import AustrianLawLean.SbgSERG.Abloesung

/-!
# Salzburg, S.ERG 2027: Sicherung, Elementarholz, Verfahren, Strafen und Übergang (§§ 39 bis 42, 44, 45 und 48 bis 66)

Salzburger Einforstungsrechtegesetz 2027 (S.ERG 2027, LGBl Nr 144/2026), Gesetzesnummer `20001627`, Wortlaut aus dem RIS
(CC BY 4.0), Fassung vom 2. Jänner 2027, in Kraft ab 1. Jänner 2027.

Fassung: Gesetzesnummer `20001627`, § 39 (`LSB40032234`), § 40 (`LSB40032235`), § 41 (`LSB40032236`), § 42 (`LSB40032237`),
§ 44 (`LSB40032239`), § 45 (`LSB40032240`), § 48 (`LSB40032243`), § 49 (`LSB40032244`), § 50 (`LSB40032245`), § 51 (`LSB40032246`),
§ 52 (`LSB40032247`), § 53 (`LSB40032248`), § 54 (`LSB40032249`), § 55 (`LSB40032250`), § 56 (`LSB40032251`), § 57 (`LSB40032252`),
§ 58 (`LSB40032253`), § 59 (`LSB40032254`), § 60 (`LSB40032255`), § 61 (`LSB40032256`), § 62 (`LSB40032257`), § 63 (`LSB40032258`),
§ 64 (`LSB40032259`), § 65 (`LSB40032260`), § 66 (`LSB40032261`).

Wortlaut (Auszug, wörtlich aus dem RIS):

* § 49 Abs 1 Satz 2: „Die Meldung hat innerhalb eines Monates nach Kenntnis des Schadensfalles zu erfolgen.“
* § 49 Abs 9: „Der Anspruch auf einen Elementarholzbezug erlischt für den einzelnen Fall, wenn 1. die beschädigte oder zerstörte
  Baulichkeit vor der Meldung des Schadensfalles (Abs 1) wiederhergestellt worden ist, oder 2. wenn bis zum Ende des Kalenderjahres,
  das auf das Jahr folgt, in dem das Elementarereignis eingetreten ist, der Anspruch nicht geltend gemacht worden ist.“
* § 62 Abs 1: „Eine Verwaltungsübertretung begeht, wer vorsätzlich oder grob fahrlässig“ … „mit Geldstrafe bis 5.000 € oder für den Fall
  der Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu einer Woche zu ahnden.“
* § 66 Abs 2: „Die neuen Bestimmungen sind auch auf Verfahren anzuwenden, die im Zeitpunkt des Inkrafttretens gemäß Abs 1 noch nicht
  abgeschlossen sind. Bereits eingeleitete Verfahren sind nach Rechtskraft entsprechend den bisher geltenden Verfahrensbestimmungen
  auszuleiten.“

## Rechtsprechung

Zum S.ERG 2027 ist keine Rechtsprechung abgefragt.

## Annahmen

* Eine verspätete Schadensmeldung (§ 49 Abs 1) hat im Text keine eigene Rechtsfolge: das Ergebnis ist `offen`, nicht `nein`. Sicher ist
  nur das Erlöschen nach Abs 9.
* Ob ein Fristende an einem freien Tag auf den nächsten Werktag rückt (Monatsfrist § 49 Abs 1, Jahresende § 49 Abs 9 Z 2), ist offen:
  `Fristende.rechtzeitigAvgOderArt5`. Die Monatsfrist läuft ab Kenntnis mit der Klemmregel.
* § 66 Abs 2: „Bereits eingeleitete Verfahren … auszuleiten“ wird als Regel über die Verfahrensschritte nach der Rechtskraft gelesen;
  auf sie bleiben die bisherigen Verfahrensbestimmungen anzuwenden.
* § 66 Abs 2 Satz 3: „Bis zum Inkrafttreten … eingegangene Anträge“: am 1. Jänner 2027 selbst offen.

## Spannungen

**Wortlaut.** § 56 Abs 8 verweist auf „die Rechte nach Abs 9“; die bisherige Fassung des § 50b Abs 8 verwies auf Abs 10 (Abs 9 war
entfallen). Die Zählung ist angepasst.

## Befunde

* Eine vor der Meldung wiederhergestellte Baulichkeit beendet den Elementarholzanspruch (`elementarAnspruch`, § 49 Abs 9 Z 1).
* Strafbar ist nur vorsätzliches oder grob fahrlässiges Zuwiderhandeln, bis 5.000 € (`strafrahmenCent`).

## Nicht modelliert

@nicht-modelliert p39@LSB40032234/t1/satz2: Sicherungsverfügungen auch gegenüber Dritten; „können“, soweit erforderlich.
@nicht-modelliert p40@LSB40032235/abs2: Maßnahmen der Weideberechtigten zur Sicherung; „kann … genehmigen“.
@nicht-modelliert p40@LSB40032235/abs4: Feststellung Weide- oder Waldboden im Zweifel; Verfahren.
@nicht-modelliert p40@LSB40032235/abs5: Mitteilung an das Vermessungsamt.
@nicht-modelliert p41@LSB40032236/abs1/satz2: Prüfung, Erläuterung und Entscheidung über den Plan.
@nicht-modelliert p41@LSB40032236/abs2: Prüfungspunkte.
@nicht-modelliert p41@LSB40032236/abs3: Entscheidung über behauptete Nichteinhaltung.
@nicht-modelliert p41@LSB40032236/abs4: Einsicht in Wirtschafts- und Hiebspläne auf Verlangen der Behörde.
@nicht-modelliert p44@LSB40032239/abs1: § 23 gilt auch im Sicherungsverfahren (`Nutzung.ersatzpflicht`).
@nicht-modelliert p44@LSB40032239/abs2/satz2: Nur Nutzungen ohne Beeinträchtigung der Wiederherstellung.
@nicht-modelliert p45@LSB40032240/abs1: Renten als Zugehör und Ersichtlichmachung im Grundbuch.
@nicht-modelliert p48@LSB40032243/abs1: Inhalt der Meldung einer Verlagerung.
@nicht-modelliert p49@LSB40032244/abs2: Verhandlung an Ort und Stelle und ihre Feststellungen (Z 1 bis 5).
@nicht-modelliert p49@LSB40032244/abs2/z1: Feststellung der Voraussetzungen des Anspruchs.
@nicht-modelliert p49@LSB40032244/abs2/z2: Feststellung der Größenverhältnisse.
@nicht-modelliert p49@LSB40032244/abs2/z3: Größe und Bauweise des Wiederaufbaus.
@nicht-modelliert p49@LSB40032244/abs2/z4: Menge des Holzes mit Abzügen und Entgelt.
@nicht-modelliert p49@LSB40032244/abs2/z5: Höchstgebühr für ein neuerliches Ereignis.
@nicht-modelliert p49@LSB40032244/abs2/s1: Entscheidung der Behörde ohne genehmigtes Übereinkommen.
@nicht-modelliert p49@LSB40032244/abs3/satz2: Sachverständigengutachten bei Unklarheiten.
@nicht-modelliert p49@LSB40032244/abs3/satz3: Entscheidung auf sonstige Beweise.
@nicht-modelliert p49@LSB40032244/abs4/satz2: Geänderte wirtschaftliche Verhältnisse können berücksichtigt werden.
@nicht-modelliert p49@LSB40032244/abs6/satz2: Entschädigung in Geld oder Holz für Teile aus anderem Material bis zur Höchstmenge; Wahl offen.
@nicht-modelliert p49@LSB40032244/abs7: Anhang zur Regulierungsurkunde.
@nicht-modelliert p49@LSB40032244/abs8: Anweisung des Holzes, Streitentscheidung.
@nicht-modelliert p50@LSB40032245/abs1: Vollziehung durch die Agrarbehörde.
@nicht-modelliert p50@LSB40032245/abs2: Entscheidung unter Ausschluss des Rechtsweges über Bestand und Ausübung.
@nicht-modelliert p50@LSB40032245/abs3: Besitzschutz durch die ordentlichen Gerichte bleibt.
@nicht-modelliert p51@LSB40032246/abs1: Konzentration der Zuständigkeit während des Verfahrens.
@nicht-modelliert p51@LSB40032246/abs2: Anzuwendende Normen.
@nicht-modelliert p52@LSB40032247/abs1: Agrarverfahrensgesetz 1950.
@nicht-modelliert p52@LSB40032247/abs2: Sinngemäße Verweise auf das Flurverfassungs-Landesgesetz.
@nicht-modelliert p52@LSB40032247/abs3: Begründung der Anträge.
@nicht-modelliert p53@LSB40032248/abs1: Verfahren auf Antrag oder von Amts wegen.
@nicht-modelliert p53@LSB40032248/abs3: Miteigentum, Agrargemeinschaft, Stimmen.
@nicht-modelliert p53@LSB40032248/abs4: Gründe für ein Verfahren von Amts wegen; „kann“.
@nicht-modelliert p53@LSB40032248/abs5: Parteien sind die Eigentümer der berechtigten und verpflichteten Liegenschaften.
@nicht-modelliert p53@LSB40032248/abs6: Andere nur, soweit ihnen Rechte oder Pflichten zukommen.
@nicht-modelliert p53@LSB40032248/abs7: Genossenschaft während der Ergänzungsregulierung.
@nicht-modelliert p53@LSB40032248/abs8: Vorstellung der Neuordnung in einer Verhandlung.
@nicht-modelliert p53@LSB40032248/abs9: Änderung und Zusammenfassung der Urkunden.
@nicht-modelliert p54@LSB40032249/abs1: Betretungs-, Befahrungs- und Messrechte.
@nicht-modelliert p54@LSB40032249/abs2: Schonung, Verständigung, Schadloshaltung vor den ordentlichen Gerichten.
@nicht-modelliert p54@LSB40032249/abs3: Verbot der Behinderung (strafbar nach § 62 Abs 1 Z 4).
@nicht-modelliert p54@LSB40032249/abs4: Ausweispflicht.
@nicht-modelliert p54@LSB40032249/abs5: Befehls- und Zwangsgewalt, gelindestes Mittel.
@nicht-modelliert p55@LSB40032250/abs1: Aufgabe der Umweltverträglichkeitsprüfung.
@nicht-modelliert p55@LSB40032250/abs3: Ablauf des Verfahrens.
@nicht-modelliert p55@LSB40032250/abs4: Information der mitwirkenden Behörden und der Gemeinde.
@nicht-modelliert p55@LSB40032250/abs5: Mitwirkende Behörden.
@nicht-modelliert p56@LSB40032251/abs1: Inhalt der Umweltverträglichkeitserklärung.
@nicht-modelliert p56@LSB40032251/abs1/z1: Beschreibung des Vorhabens.
@nicht-modelliert p56@LSB40032251/abs1/z2: Berührte Umwelt.
@nicht-modelliert p56@LSB40032251/abs1/z3: Angaben zur Beurteilung.
@nicht-modelliert p56@LSB40032251/abs1/z4: Ausgleichsmaßnahmen.
@nicht-modelliert p56@LSB40032251/abs1/z5: Zusammenfassung.
@nicht-modelliert p56@LSB40032251/abs1/z6: Schwierigkeiten.
@nicht-modelliert p56@LSB40032251/abs2: Übermittlung an die mitwirkenden Behörden.
@nicht-modelliert p56@LSB40032251/abs3/satz1: Ausfertigung an die Standortgemeinde.
@nicht-modelliert p56@LSB40032251/abs4/satz1: Ausfertigungen an die Gemeinde.
@nicht-modelliert p56@LSB40032251/abs4/satz3: Abschriften und Stellungnahmen innerhalb der Auflagefrist.
@nicht-modelliert p56@LSB40032251/abs4/satz4: Kundmachung des Vorhabens.
@nicht-modelliert p56@LSB40032251/abs5/satz2: Naturhaushalt.
@nicht-modelliert p56@LSB40032251/abs5/satz3: Vermeidung erheblicher Belastungen.
@nicht-modelliert p56@LSB40032251/abs6: Berücksichtigung der Ergebnisse.
@nicht-modelliert p56@LSB40032251/abs7/satz2: Nachvollziehbarkeit der Veröffentlichung im Netz.
@nicht-modelliert p56@LSB40032251/abs8: Parteistellung der Parteien, der Gemeinde und anerkannter Umweltorganisationen.
@nicht-modelliert p56@LSB40032251/abs10: Sinngemäß für die Schaffung von Reinweide bei Ablösung.
@nicht-modelliert p57@LSB40032252/abs1: Provisorium; „kann“.
@nicht-modelliert p57@LSB40032252/abs2: Keine Behinderung der Ausübung; Exekution zulässig.
@nicht-modelliert p58@LSB40032253/abs1/satz2: Zusätzliche Verlautbarung.
@nicht-modelliert p58@LSB40032253/abs2/satz2: Hinweis auf die Rechtsfolge in der Kundmachung.
@nicht-modelliert p59@LSB40032254/abs1: Verweis auf das Flurverfassungs-Landesgesetz für Grundbuch und Kataster.
@nicht-modelliert p59@LSB40032254/abs2: Eintragungen veranlasst die Agrarbehörde, ohne Urkunde der Parteien.
@nicht-modelliert p59@LSB40032254/abs3: Zugehör bei Gemeinschaftsbesitz.
@nicht-modelliert p59@LSB40032254/abs4: Grundstücke außerhalb des Grundbuchs.
@nicht-modelliert p61@LSB40032256/abs1: Senate des Landesverwaltungsgerichts und Laienrichter.
@nicht-modelliert p61@LSB40032256/abs2: Bestellvoraussetzungen.
@nicht-modelliert p61@LSB40032256/abs3: Ruhen der Funktion.
@nicht-modelliert p62@LSB40032257/abs2: Privatrechtliche Ansprüche im Straferkenntnis (§ 57 VStG).
@nicht-modelliert p64@LSB40032259/t1: Fassungen der verwiesenen Bundesgesetze.
@nicht-modelliert p64@LSB40032259/z1: Grundbuchsgesetz.
@nicht-modelliert p64@LSB40032259/z2: Forstgesetz.
@nicht-modelliert p64@LSB40032259/z3: UVP-Gesetz.
@nicht-modelliert p64@LSB40032259/z4: Wasserrechtsgesetz.
@nicht-modelliert p65@LSB40032260/t1: Umsetzungshinweis zur Richtlinie 2011/92/EU.
@nicht-modelliert p66@LSB40032261/abs1/satz2: Außerkrafttreten des bisherigen Gesetzes; siehe `Aenderungen`.

Mutationstest (31. 12. 2026): 178 Mutanten, 151 gültig, alle getötet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 39 bis 42, 44, 45 und 48 bis 66 S.ERG 2027 (Salzburg): Sicherung, Elementarholz, Verfahren, Strafen, Übergang | `wiederaufbau_beendet_anspruch`, `rechtskraft_ohne_beschwerde_wirkt_nicht`

namespace AustrianLawLean.SbgSERG.Verfahren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigAvgOderArt5)
open AustrianLawLean.Einforstung (ab)
open AustrianLawLean.SbgSERG.Bestand (beginn)

/-- § 39 Satz 1: Sicherungsverfügungen auf Antrag zur Abwendung drohender oder bestehender erheblicher Beeinträchtigungen, auch außerhalb
eines Verfahrens. `nein`, wenn weder droht noch besteht oder kein Antrag; sonst `offen` („kann … erlassen“).
@key p39@LSB40032234/t1/satz1 -/
def sicherungsverfuegung (stichtag : Datum) (antrag : Bool) (droht besteht : Wertung) : Option Wertung :=
  ab beginn stichtag (if antrag = false ∨ (droht = .nein ∧ besteht = .nein) then .nein else .offen)

example : sicherungsverfuegung ⟨2027, 1, 1⟩ false .ja .ja = some .nein := by decide
example : sicherungsverfuegung ⟨2027, 1, 1⟩ true .nein .nein = some .nein := by decide
example : sicherungsverfuegung ⟨2027, 1, 1⟩ true .nein .ja = some .offen := by decide

/-- § 40 Abs 1 Satz 1 und 2: Mit Weiderechten belasteter Weideboden darf nur mit Genehmigung aus Gründen der Landeskultur aufgeforstet
werden; keine ist nötig, wenn die Aufforstung behördlich angeordnet ist. `ja` bei Anordnung oder Genehmigung, sonst `nein`.
@key p40@LSB40032235/abs1/satz1 @key p40@LSB40032235/abs1/satz2 -/
def aufforstungZulaessig (stichtag : Datum) (genehmigt angeordnet : Bool) : Option Wertung :=
  ab beginn stichtag (if genehmigt || angeordnet then .ja else .nein)

example : aufforstungZulaessig ⟨2027, 1, 1⟩ false false = some .nein := by decide
example : aufforstungZulaessig ⟨2027, 1, 1⟩ false true = some .ja := by decide
example : aufforstungZulaessig ⟨2027, 1, 1⟩ true false = some .ja := by decide

/-- § 40 Abs 1 Satz 3 und Abs 3: Die Beeinträchtigung durch Aufforstung ist durch anderen Weideboden oder eine Rente auszugleichen; bei
vorübergehendem Entzug durch andere Verwendung ist eine Entschädigung zu leisten. @key p40@LSB40032235/abs1/satz3 @key p40@LSB40032235/abs3 -/
def weideAusgleich (stichtag : Datum) (aufforstung voruebergehendEntzogen : Bool) : Option Wertung :=
  ab beginn stichtag (if aufforstung || voruebergehendEntzogen then .ja else .offen)

example : weideAusgleich ⟨2027, 1, 1⟩ true false = some .ja := by decide
example : weideAusgleich ⟨2027, 1, 1⟩ false true = some .ja := by decide
example : weideAusgleich ⟨2027, 1, 1⟩ false false = some .offen := by decide

/-- § 41 Abs 1 Satz 1: Auf Verlangen der Behörde oder der Berechtigten hat die verpflichtete Seite einen Nutzungsplan vorzulegen.
@key p41@LSB40032236/abs1/satz1 -/
def nutzungsplanVorzulegen (stichtag : Datum) (verlangt : Bool) : Option Wertung :=
  ab beginn stichtag (if verlangt then .ja else .offen)

example : nutzungsplanVorzulegen ⟨2027, 1, 1⟩ true = some .ja := by decide
example : nutzungsplanVorzulegen ⟨2027, 1, 1⟩ false = some .offen := by decide

/-- § 42: Vor Entscheidungen nach § 40 ist die Forstbehörde zu hören, vor jenen nach § 41 Abs 1 und 3 nur bei Waldboden.
`nachParagraph40` unterscheidet die Fälle. @key p42@LSB40032237/t1 -/
def forstbehoerdeHoeren (stichtag : Datum) (nachParagraph40 waldboden : Bool) : Option Wertung :=
  ab beginn stichtag (if nachParagraph40 || waldboden then .ja else .offen)

example : forstbehoerdeHoeren ⟨2027, 1, 1⟩ true false = some .ja := by decide
example : forstbehoerdeHoeren ⟨2027, 1, 1⟩ false true = some .ja := by decide
example : forstbehoerdeHoeren ⟨2027, 1, 1⟩ false false = some .offen := by decide

/-- § 44 Abs 2 Satz 1: Ersatzleistungen dauern nur, solange die Beeinträchtigung dauert. @key p44@LSB40032239/abs2/satz1 -/
def ersatzleistungDauert (stichtag : Datum) (beeintraechtigt : Bool) : Option Wertung :=
  ab beginn stichtag (if beeintraechtigt then .offen else .nein)

example : ersatzleistungDauert ⟨2027, 1, 1⟩ false = some .nein := by decide
example : ersatzleistungDauert ⟨2027, 1, 1⟩ true = some .offen := by decide

/-- § 45 Abs 2: Absonderung der Rentenbezugsrechte nur mit Genehmigung; die Genehmigung nur, soweit der Erwerber von Trennstücken den
Anspruch nach § 3 Abs 3 hat oder die berechtigte Liegenschaft geteilt wird. `nein` ohne beides; sonst `offen`.
@key p45@LSB40032240/abs2/satz1 @key p45@LSB40032240/abs2/satz2 -/
def rentenAbsonderung (stichtag : Datum) (genehmigt anspruchTrennstueck liegenschaftGeteilt : Bool) : Option Wertung :=
  ab beginn stichtag
    (if genehmigt = false ∨ (anspruchTrennstueck = false ∧ liegenschaftGeteilt = false) then .nein else .offen)

example : rentenAbsonderung ⟨2027, 1, 1⟩ false true true = some .nein := by decide
example : rentenAbsonderung ⟨2027, 1, 1⟩ true false false = some .nein := by decide
example : rentenAbsonderung ⟨2027, 1, 1⟩ true false true = some .offen := by decide
example : rentenAbsonderung ⟨2027, 1, 1⟩ true true false = some .offen := by decide
example : rentenAbsonderung ⟨2026, 12, 31⟩ false true true = none := by decide

/-- § 48 Abs 2 und 3: Ohne Meldung der baulichen Änderungen kein Anspruch auf Elementarholz für sie; mit Meldung prüft die Behörde die
Verlagerung erst nach dem Antrag (`offen`). @key p48@LSB40032243/abs2 @key p48@LSB40032243/abs3 -/
def anspruchBauaenderung (stichtag : Datum) (gemeldet : Bool) : Option Wertung :=
  ab beginn stichtag (if gemeldet then .offen else .nein)

example : anspruchBauaenderung ⟨2027, 1, 1⟩ false = some .nein := by decide
example : anspruchBauaenderung ⟨2027, 1, 1⟩ true = some .offen := by decide

/-- § 49 Abs 1 Satz 2: Ist die Schadensmeldung rechtzeitig (binnen eines Monats nach Kenntnis)? Ob ein Fristende an einem freien Tag
vorrückt, ist offen. @key p49@LSB40032244/abs1/satz1 @key p49@LSB40032244/abs1/satz2 -/
def meldungRechtzeitig (stichtag kenntnis meldung : Datum) : Option Wertung :=
  ab beginn stichtag (rechtzeitigAvgOderArt5 (Datum.plusMonate kenntnis 1) meldung)

/-- Kenntnis 1. Juli: der 1. August ist ein Sonntag, der Montag ist noch rechtzeitig. Kenntnis 24. November: der Freitag 24. Dezember
rückt nur nach § 33 Abs 2 AVG, der 27. Dezember ist offen. -/
example : meldungRechtzeitig ⟨2027, 7, 1⟩ ⟨2027, 7, 1⟩ ⟨2027, 8, 2⟩ = some .ja := by decide +kernel
example : meldungRechtzeitig ⟨2027, 7, 1⟩ ⟨2027, 7, 1⟩ ⟨2027, 8, 3⟩ = some .nein := by decide +kernel
example : meldungRechtzeitig ⟨2027, 7, 1⟩ ⟨2027, 11, 24⟩ ⟨2027, 12, 27⟩ = some .offen := by decide +kernel
example : meldungRechtzeitig ⟨2027, 7, 1⟩ ⟨2027, 6, 1⟩ ⟨2027, 7, 1⟩ = some .ja := by decide +kernel
example : meldungRechtzeitig ⟨2027, 7, 1⟩ ⟨2027, 6, 1⟩ ⟨2027, 7, 2⟩ = some .nein := by decide +kernel

/-- § 49 Abs 9: Erlöschen des Anspruchs: wiederhergestellt vor der Meldung (Z 1) oder bis Ende des Jahres nach dem Ereignisjahr nicht
geltend gemacht (Z 2). `nein` in diesen Fällen; sonst `offen` (Voraussetzungen der Urkunde, Meldung). `geltendGemacht` ist der Tag, an dem der
Anspruch geltend gemacht wird. Ob das Jahresende an einem freien Tag vorrückt, ist offen.
@key p49@LSB40032244/abs9/satz1 @key p49@LSB40032244/abs9/z1 @key p49@LSB40032244/abs9/z2 -/
def elementarAnspruch (stichtag : Datum) (ereignisJahr : Nat) (vorMeldungWiederhergestellt : Bool) (geltendGemacht : Datum) :
    Option Wertung :=
  ab beginn stichtag
    (if vorMeldungWiederhergestellt then .nein
     else match rechtzeitigAvgOderArt5 ⟨ereignisJahr + 1, 12, 31⟩ geltendGemacht with
       | .nein => .nein
       | _ => .offen)

/-- Vor der Meldung wiederhergestellt: kein Anspruch für diesen Fall. -/
theorem wiederaufbau_beendet_anspruch (s g : Datum) (j : Nat) (hs : Datum.le beginn s = true) :
    elementarAnspruch s j true g = some .nein := by
  unfold elementarAnspruch ab
  simp [hs]

example : elementarAnspruch ⟨2028, 1, 1⟩ 2027 false ⟨2028, 12, 29⟩ = some .offen := by decide +kernel
example : elementarAnspruch ⟨2028, 1, 1⟩ 2027 false ⟨2029, 1, 3⟩ = some .nein := by decide +kernel
example : elementarAnspruch ⟨2028, 1, 1⟩ 2027 true ⟨2027, 8, 1⟩ = some .nein := by decide +kernel
/-- Der 31. Dezember 2027 ist ein Freitag: letzter Tag der Geltendmachung für ein Ereignis des Jahres 2026 (Tag beidseitig). -/
example : elementarAnspruch ⟨2027, 2, 1⟩ 2026 false ⟨2027, 12, 31⟩ = some .offen := by decide +kernel
example : elementarAnspruch ⟨2027, 2, 1⟩ 2026 false ⟨2028, 1, 3⟩ = some .nein := by decide +kernel

/-- § 49 Abs 3 Satz 1 und Abs 4 Satz 1: Holz beim Wiederaufbau in gleicher Bauweise: das zur Verbauung gelangende Holz, höchstens die zur
Zeit der Urkunde eingebaute Menge (Höchstmenge), vermindert um die Abzüge der Urkunde. Festmeter.
@key p49@LSB40032244/abs3/satz1 @key p49@LSB40032244/abs4/satz1 -/
def elementarholzMenge (stichtag : Datum) (verbaut hoechstmenge abzuege : Nat) : Option Nat :=
  ab beginn stichtag (Nat.min verbaut hoechstmenge - abzuege)

example : elementarholzMenge ⟨2027, 1, 1⟩ 100 80 10 = some 70 := by decide
example : elementarholzMenge ⟨2027, 1, 1⟩ 50 80 10 = some 40 := by decide
example : elementarholzMenge ⟨2027, 1, 1⟩ 5 80 10 = some 0 := by decide

/-- § 49 Abs 5: Bei Wiederaufbau mit anderem Material gebührt im Rahmen der Höchstmenge das Holz am Stock, das für diese Teile in Holz
nötig gewesen wäre; der Berechtigte kann stattdessen Geld verlangen (`geld`). Ergebnis: Menge und Wahl. @key p49@LSB40032244/abs5 -/
def ersatzmaterial (stichtag : Datum) (noetigInHolz hoechstmenge : Nat) (geld : Bool) : Option (Nat × Bool) :=
  ab beginn stichtag (Nat.min noetigInHolz hoechstmenge, geld)

example : ersatzmaterial ⟨2027, 1, 1⟩ 90 80 true = some (80, true) := by decide
example : ersatzmaterial ⟨2027, 1, 1⟩ 30 80 false = some (30, false) := by decide

/-- § 49 Abs 6 Satz 1: Bei neuerlichem Elementarschaden höchstens die für die bauordnungsmäßige Wiederherstellung im letzten Zustand
nötige Menge, im Rahmen der Höchstmenge. @key p49@LSB40032244/abs6/satz1 -/
def neuerlichHoechstens (stichtag : Datum) (letzterZustand hoechstmenge : Nat) : Option Nat :=
  ab beginn stichtag (Nat.min letzterZustand hoechstmenge)

example : neuerlichHoechstens ⟨2027, 1, 1⟩ 40 80 = some 40 := by decide

/-- § 50 Abs 4: Liegt das Recht in mehreren Ländern und die verpflichtete Liegenschaft in Salzburg, ist die Salzburger Agrarbehörde
zuständig. Sonst sagt der Satz nichts. @key p50@LSB40032245/abs4 -/
def zustaendigSalzburg (stichtag : Datum) (mehrereLaender verpflichteteInSalzburg : Bool) : Option Wertung :=
  ab beginn stichtag (if mehrereLaender && verpflichteteInSalzburg then .ja else .offen)

example : zustaendigSalzburg ⟨2027, 1, 1⟩ true true = some .ja := by decide
example : zustaendigSalzburg ⟨2027, 1, 1⟩ true false = some .offen := by decide

/-- Angelegenheiten für § 51 Abs 3. -/
inductive Angelegenheit where
  | eigentumOderBesitz
  | eisenbahnStrasseLuftfahrtBergbau
  | landesrechtlichesBaurechtUmweltJagdUsw
  | sonstige
  deriving DecidableEq, Repr

/-- § 51 Abs 3: Von der Zuständigkeit der Agrarbehörde sind Eigentums- und Besitzstreit (Z 1), Bahn, Bundesstraßen, Luftfahrt, Bergbau (Z 2)
und die landesrechtlichen Angelegenheiten der Z 3 ausgeschlossen. @key p51@LSB40032246/abs3/satz1 @key p51@LSB40032246/abs3/z1
@key p51@LSB40032246/abs3/z2 @key p51@LSB40032246/abs3/z3 @key p51@LSB40032246/abs3/s1
@nicht-modelliert p51@LSB40032246/abs3/s1: Die sinngemäße Geltung von § 90 Abs 8 bis 10 Flurverfassungs-Landesgesetz ist Verweis. -/
def ausgeschlossen (stichtag : Datum) (a : Angelegenheit) : Option Wertung :=
  ab beginn stichtag (match a with | .sonstige => .offen | _ => .ja)

example : ausgeschlossen ⟨2027, 1, 1⟩ .eigentumOderBesitz = some .ja := by decide
example : ausgeschlossen ⟨2027, 1, 1⟩ .eisenbahnStrasseLuftfahrtBergbau = some .ja := by decide
example : ausgeschlossen ⟨2027, 1, 1⟩ .landesrechtlichesBaurechtUmweltJagdUsw = some .ja := by decide
example : ausgeschlossen ⟨2027, 1, 1⟩ .sonstige = some .offen := by decide

/-- § 53 Abs 2: Wer den Antrag stellen darf: die verpflichtete Seite immer; auf Seite der Berechtigten bei einer Liegenschaft deren Eigentümer,
bei zweien jeder der beiden (insgesamt oder für sich), bei drei und mehr die Mehrheit (insgesamt) oder jeder nur für seine Rechte.
`antragsteller` ist die Zahl der gemeinsam Antragstellenden unter `berechtigte` Liegenschaften; `insgesamt`: ob für alle beantragt wird.
`none` bei unmöglicher Zahl. @key p53@LSB40032248/abs2/satz1 @key p53@LSB40032248/abs2/z1 @key p53@LSB40032248/abs2/z2 -/
def antragZulaessig (stichtag : Datum) (verpflichtet : Bool) (berechtigte antragsteller : Nat) (insgesamt : Bool) : Option Wertung :=
  if verpflichtet then ab beginn stichtag .ja
  else if antragsteller = 0 ∨ berechtigte < antragsteller then none
  else ab beginn stichtag
    (if insgesamt then (if berechtigte ≤ 2 ∨ berechtigte < 2 * antragsteller then .ja else .nein) else .ja)

example : antragZulaessig ⟨2027, 1, 1⟩ true 9 0 false = some .ja := by decide
example : antragZulaessig ⟨2027, 1, 1⟩ false 2 1 true = some .ja := by decide
example : antragZulaessig ⟨2027, 1, 1⟩ false 4 2 true = some .nein := by decide
example : antragZulaessig ⟨2027, 1, 1⟩ false 4 3 true = some .ja := by decide
example : antragZulaessig ⟨2027, 1, 1⟩ false 9 1 false = some .ja := by decide
example : antragZulaessig ⟨2027, 1, 1⟩ false 2 3 false = none := by decide
example : antragZulaessig ⟨2027, 1, 1⟩ false 2 0 false = none := by decide
example : antragZulaessig ⟨2026, 12, 31⟩ false 9 1 false = none := by decide
example : antragZulaessig ⟨2027, 1, 1⟩ false 3 3 true = some .ja := by decide
example : antragZulaessig ⟨2027, 1, 1⟩ false 3 1 true = some .nein := by decide

/-- § 55 Abs 2 und 6 (und § 56 Abs 10): Umweltverträglichkeitsprüfung vor dem Bescheid zur Trennung von Wald und Weide bei Rodungen mit
zusammenhängender Fläche über 20 ha zur Schaffung reiner Weide (Ergänzungsregulierung, Regulierung oder Ablösung von Weiderechten).
Fläche in m². @key p55@LSB40032250/abs2 @key p55@LSB40032250/abs6 -/
def uvpPflichtig (stichtag : Datum) (rodungZusammenhaengendM2 : Nat) : Option Wertung :=
  ab beginn stichtag (if 200000 < rodungZusammenhaengendM2 then .ja else .nein)

example : uvpPflichtig ⟨2027, 1, 1⟩ 200000 = some .nein := by decide
example : uvpPflichtig ⟨2027, 1, 1⟩ 200001 = some .ja := by decide

/-- § 56 Abs 3 Satz 2, Abs 4 Satz 2 und Abs 7 Satz 1: Stellungnahme der Standortgemeinde innerhalb von vier Wochen (28 Tage), öffentliche
Auflage mindestens sechs Wochen (42 Tage), Veröffentlichung des Bescheides mindestens zwei Wochen (14 Tage). Ergebnis in Tagen.
@key p56@LSB40032251/abs3/satz2 @key p56@LSB40032251/abs4/satz2 @key p56@LSB40032251/abs7/satz1 -/
def mindestfristTage (stichtag : Datum) : Option (Nat × Nat × Nat) := ab beginn stichtag (28, 42, 14)

example : mindestfristTage ⟨2027, 1, 1⟩ = some (28, 42, 14) := by decide

/-- § 56 Abs 5 Satz 1: Vor Abschluss der UVP darf der Trennungsbescheid nicht erlassen werden. @key p56@LSB40032251/abs5/satz1 -/
def trennungsbescheidErlaubt (stichtag : Datum) (uvpPflicht uvpAbgeschlossen : Bool) : Option Wertung :=
  ab beginn stichtag (if uvpPflicht && !uvpAbgeschlossen then .nein else .offen)

example : trennungsbescheidErlaubt ⟨2027, 1, 1⟩ true false = some .nein := by decide
example : trennungsbescheidErlaubt ⟨2027, 1, 1⟩ true true = some .offen := by decide

/-- § 56 Abs 9: Eine Umweltorganisation kann Umweltvorschriften geltend machen und Beschwerde oder Revision erheben, soweit sie während der
Auflagefrist schriftlich Einwendungen erhoben hat. @key p56@LSB40032251/abs9 -/
def organisationsRecht (stichtag : Datum) (einwendungInDerFrist : Bool) : Option Wertung :=
  ab beginn stichtag (if einwendungInDerFrist then .offen else .nein)

example : organisationsRecht ⟨2027, 1, 1⟩ false = some .nein := by decide
example : organisationsRecht ⟨2027, 1, 1⟩ true = some .offen := by decide

/-- § 58 Abs 1 Satz 1 und 3: Mindestdauer der Kundmachung der Entlastung an den Amtstafeln vier Wochen (28 Tage); entfällt, wenn die
Voraussetzungen offenkundig nicht vorliegen. Ergebnis in Tagen. @key p58@LSB40032253/abs1/satz1 @key p58@LSB40032253/abs1/satz3 -/
def kundmachungMindestTage (stichtag : Datum) (offenkundigNicht : Bool) : Option Nat :=
  ab beginn stichtag (if offenkundigNicht then 0 else 28)

example : kundmachungMindestTage ⟨2027, 1, 1⟩ false = some 28 := by decide
example : kundmachungMindestTage ⟨2027, 1, 1⟩ true = some 0 := by decide

/-- § 58 Abs 2 Satz 1: Wer nicht spätestens am letzten Tag der Kundmachungsfrist schriftlich einwendet, verliert das Recht, gegen den
verfügenden Bescheid ein Rechtsmittel zu erheben. `einwendung` ist der Tag der Einwendung, `none` ohne Einwendung.
@key p58@LSB40032253/abs2/satz1 -/
def rechtsmittelVerloren (stichtag fristEnde : Datum) (einwendung : Option Datum) : Option Wertung :=
  ab beginn stichtag
    (match einwendung with
     | none => .ja
     | some t => if Datum.le t fristEnde then .nein else .ja)

example : rechtsmittelVerloren ⟨2027, 3, 1⟩ ⟨2027, 2, 26⟩ none = some .ja := by decide
example : rechtsmittelVerloren ⟨2027, 3, 1⟩ ⟨2027, 2, 26⟩ (some ⟨2027, 2, 26⟩) = some .nein := by decide
example : rechtsmittelVerloren ⟨2027, 3, 1⟩ ⟨2027, 2, 26⟩ (some ⟨2027, 2, 27⟩) = some .ja := by decide

/-- § 60: Parteienübereinkommen brauchen die Genehmigung; sie ist zu versagen bei Gesetzwidrigkeit, Widerspruch zur Landeskultur,
erheblichen offenbaren Nachteilen, behördlichen Durchführbarkeitsbedenken oder offenbarer Verletzung von Rechten Dritter. `nein`, sobald
ein Grund feststeht; sonst `offen` (der Text sagt nicht, dass dann zu genehmigen ist).
@key p60@LSB40032255/abs1 @key p60@LSB40032255/abs2 -/
def uebereinkommenGenehmigbar (stichtag : Datum) (gesetzwidrig landeskultur nachteile bedenken drittrechte : Wertung) :
    Option Wertung :=
  ab beginn stichtag
    (if gesetzwidrig = .ja ∨ landeskultur = .ja ∨ nachteile = .ja ∨ bedenken = .ja ∨ drittrechte = .ja then .nein else .offen)

example : uebereinkommenGenehmigbar ⟨2027, 1, 1⟩ .ja .nein .nein .nein .nein = some .nein := by decide
example : uebereinkommenGenehmigbar ⟨2027, 1, 1⟩ .nein .ja .nein .nein .nein = some .nein := by decide
example : uebereinkommenGenehmigbar ⟨2027, 1, 1⟩ .nein .nein .ja .nein .nein = some .nein := by decide
example : uebereinkommenGenehmigbar ⟨2027, 1, 1⟩ .nein .nein .nein .ja .nein = some .nein := by decide
example : uebereinkommenGenehmigbar ⟨2027, 1, 1⟩ .nein .nein .nein .nein .ja = some .nein := by decide
example : uebereinkommenGenehmigbar ⟨2027, 1, 1⟩ .nein .nein .nein .nein .nein = some .offen := by decide
example : uebereinkommenGenehmigbar ⟨2026, 12, 31⟩ .ja .nein .nein .nein .nein = none := by decide

/-- Die Tatbilder des § 62 Abs 1. -/
inductive Tat where
  | zuwiderSicherung
  | viehUeberberechtigung
  | zeichenBeschaedigt
  | organeBehindert
  deriving DecidableEq, Repr

/-- Das Verschulden. -/
inductive Verschulden where
  | vorsatz
  | grobeFahrlaessigkeit
  | leichteFahrlaessigkeit
  | keines
  deriving DecidableEq, Repr

/-- § 62 Abs 1: Höchste Geldstrafe in Cent (500.000) für eine der vier Taten bei Vorsatz oder grober Fahrlässigkeit; sonst keine
Verwaltungsübertretung nach diesem Absatz (`none`). @key p62@LSB40032257/abs1/satz1 @key p62@LSB40032257/abs1/z1
@key p62@LSB40032257/abs1/z2 @key p62@LSB40032257/abs1/z3 @key p62@LSB40032257/abs1/z4 @key p62@LSB40032257/abs1/s1 -/
def strafrahmenCent (stichtag : Datum) (_t : Tat) (v : Verschulden) : Option Nat :=
  match v with
  | .vorsatz | .grobeFahrlaessigkeit => ab beginn stichtag 500000
  | _ => none

/-- § 62 Abs 1: Ersatzfreiheitsstrafe bis zu einer Woche (Tage). -/
def ersatzfreiheitTage (stichtag : Datum) (v : Verschulden) : Option Nat :=
  match v with
  | .vorsatz | .grobeFahrlaessigkeit => ab beginn stichtag 7
  | _ => none

example : strafrahmenCent ⟨2027, 1, 1⟩ .zuwiderSicherung .vorsatz = some 500000 := by decide
example : strafrahmenCent ⟨2027, 1, 1⟩ .viehUeberberechtigung .grobeFahrlaessigkeit = some 500000 := by decide
example : strafrahmenCent ⟨2027, 1, 1⟩ .zeichenBeschaedigt .leichteFahrlaessigkeit = none := by decide
example : strafrahmenCent ⟨2027, 1, 1⟩ .organeBehindert .keines = none := by decide
example : ersatzfreiheitTage ⟨2027, 1, 1⟩ .vorsatz = some 7 := by decide

/-- § 63: Gebührenfreiheit der zur Durchführung eines Verfahrens erforderlichen Schriften und Vorgänge, solange kein anderer Gebrauch
gemacht wird. @key p63@LSB40032258/t1 -/
def gebuehrenfrei (stichtag : Datum) (fuerVerfahrenErforderlich andererGebrauch : Bool) : Option Wertung :=
  ab beginn stichtag (if fuerVerfahrenErforderlich && !andererGebrauch then .ja else .offen)

example : gebuehrenfrei ⟨2027, 1, 1⟩ true false = some .ja := by decide
example : gebuehrenfrei ⟨2027, 1, 1⟩ true true = some .offen := by decide

/-- Welches Recht auf ein Verfahren anzuwenden ist. -/
inductive Verfahrensrecht where
  /-- Das bisherige Gesetz (vor dem 1. Jänner 2027). -/
  | bisher
  | neu
  /-- Das Verfahren war schon abgeschlossen: dieser Satz sagt nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 66 Abs 1 und Abs 2 Satz 1: Ab dem 1. Jänner 2027 sind die neuen Bestimmungen auch auf Verfahren anzuwenden, die dann noch nicht
abgeschlossen sind. `stichtag` ist der Tag der Anwendung; `nichtAbgeschlossen` gilt für den 1. Jänner 2027.
@key p66@LSB40032261/abs1/satz1 @key p66@LSB40032261/abs2/satz1 -/
def anzuwendendesRecht (stichtag : Datum) (nichtAbgeschlossen : Bool) : Verfahrensrecht :=
  if Datum.le beginn stichtag then (if nichtAbgeschlossen then .neu else .nichtGeregelt) else .bisher

example : anzuwendendesRecht ⟨2027, 1, 1⟩ true = .neu := by decide
example : anzuwendendesRecht ⟨2027, 1, 1⟩ false = .nichtGeregelt := by decide
example : anzuwendendesRecht ⟨2026, 12, 31⟩ true = .bisher := by decide

/-- § 66 Abs 2 Satz 2: Bereits eingeleitete Verfahren sind nach Rechtskraft nach den bisherigen Verfahrensbestimmungen auszuleiten.
`eingeleitetVorher`: vor dem 1. Jänner 2027 eingeleitet. @key p66@LSB40032261/abs2/satz2 -/
def ausleitungNachBisherigem (stichtag : Datum) (eingeleitetVorher rechtskraeftig : Bool) : Option Wertung :=
  ab beginn stichtag (if eingeleitetVorher && rechtskraeftig then .ja else .offen)

example : ausleitungNachBisherigem ⟨2027, 6, 1⟩ true true = some .ja := by decide
example : ausleitungNachBisherigem ⟨2027, 6, 1⟩ false true = some .offen := by decide
example : ausleitungNachBisherigem ⟨2027, 6, 1⟩ true false = some .offen := by decide

/-- § 66 Abs 2 Satz 3: Bis zum Inkrafttreten eingegangene Anträge nach § 46 des bisherigen Gesetzes gelten als Meldung im Sinn des § 48.
`ja` vor dem 1. Jänner 2027, am Tag selbst `offen`, danach `nein`. @key p66@LSB40032261/abs2/satz3 -/
def antragAlt46GiltAlsMeldung (eingang : Datum) : Wertung :=
  if Datum.lt eingang beginn then .ja else if eingang = beginn then .offen else .nein

example : antragAlt46GiltAlsMeldung ⟨2026, 12, 31⟩ = .ja := by decide
example : antragAlt46GiltAlsMeldung ⟨2027, 1, 1⟩ = .offen := by decide
example : antragAlt46GiltAlsMeldung ⟨2027, 1, 2⟩ = .nein := by decide

/-- § 66 Abs 3: Verlangt das Gesetz einen rechtskräftigen Bescheid, tritt die Wirkung erst ein, wenn der Bescheid im Beschwerdeverfahren
nicht mehr abänder- oder aufhebbar ist oder das Verwaltungsgericht in der Sache selbst entschieden hat (dann tritt das Erkenntnis an die
Stelle). @key p66@LSB40032261/abs3/satz1 @key p66@LSB40032261/abs3/z1 @key p66@LSB40032261/abs3/z2 -/
def bescheidWirkt (stichtag : Datum) (unabaenderbar inDerSacheEntschieden : Bool) : Option Wertung :=
  ab beginn stichtag (if unabaenderbar || inDerSacheEntschieden then .ja else .nein)

/-- Ein noch anfechtbarer Bescheid ohne Entscheidung in der Sache wirkt nicht. -/
theorem rechtskraft_ohne_beschwerde_wirkt_nicht (s : Datum) (hs : Datum.le beginn s = true) :
    bescheidWirkt s false false = some .nein := by
  unfold bescheidWirkt ab
  simp [hs]

example : bescheidWirkt ⟨2027, 1, 1⟩ true false = some .ja := by decide
example : bescheidWirkt ⟨2027, 1, 1⟩ false true = some .ja := by decide

end AustrianLawLean.SbgSERG.Verfahren
