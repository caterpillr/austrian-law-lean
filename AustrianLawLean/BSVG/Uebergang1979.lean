import AustrianLawLean.GSVG.UebergangVersicherung

/-!
# BSVG: Übergangsbestimmungen von 1979, unwirksame Vereinbarungen, Kostenzuschüsse ohne Vertrag (§§ 220 bis 242)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gesetzesnummer `10008431`.
Fassung: § 220 (`NOR40006332`), § 221 (`NOR40006333`), § 222 (`NOR40006334`), § 223 (`NOR40006335`),
§ 224 (`NOR40006336`), § 225 (`NOR40006337`), § 226 (`NOR40006338`), § 227 (`NOR40006339`), § 228 (`NOR40006340`),
§ 229 (`NOR40006341`), § 230 (`NOR40006342`), § 230a (`NOR40006343`), § 231 (`NOR40006344`), § 232 (`NOR40006345`),
§ 233 (`NOR40006346`), § 234 (`NOR40006347`), § 235 (`NOR40006348`), § 236 (`NOR40006350`), § 237 (`NOR40006351`),
§ 238 (`NOR40006352`), § 239 (`NOR40006353`), § 240 (`NOR40006354`), § 240a (`NOR40006355`), § 241 (`NOR40023503`),
§ 241a (`NOR40151909`), § 242 (`NOR40006357`).

Gerechnet ist nur, was heute noch für lebende Personen einen Unterschied machen kann: die Fortdauer und Befreiung aus der
Zeit vor 1979, die Höherversicherung ohne Altersgrenze, Zeiten der alten Zuschussrente,
Vereinbarungen zum Nachteil Versicherter und Kostenzuschüsse ohne Vertrag. Die Sonderregeln zur Witwenpension bei alten
Ehen (§§ 225 Abs 6, 230a Abs 3) ändern bei einem heutigen Todesfall nichts. Vieles entspricht §§ 232 bis 248 GSVG und ist
von dort übernommen.

Personenkreis: Personen, deren Versicherung am 31. Dezember 1978 bestand (§§ 220 bis 223), Versicherte mit Zeiten nach dem
Landwirtschaftlichen Zuschußrentenversicherungsgesetz (§ 227), alle Versicherten (§§ 237 und 239).

Zitate:
* **§ 220 BSVG:** „bleiben pflichtversichert, solange die für den Bestand der Pflichtversicherung nach den bisherigen
  Vorschriften maßgeblichen Voraussetzungen weiterhin zutreffen.“ „mit Wirkung von dem auf den Antrag folgenden Ersten eines
  Kalendervierteljahres zu entsprechen“
* **§ 237 BSVG:** „im voraus ausgeschlossen oder beschränkt wird, sind ohne rechtliche Wirkung.“
* **§ 239 BSVG:** „sind die den Versicherten zu gewährenden Kostenzuschüsse unter Bedachtnahme auf die finanzielle
  Leistungsfähigkeit des Versicherungsträgers und das wirtschaftliche Bedürfnis in der Satzung festzusetzen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 1. Jänner 2027 (Justiz): `BSVG §220`, `§221`, `§223`, `§225`, `§227`, `§230a` und `§237` je 0 Treffer,
`§239` 1 Treffer. Die übrigen §§ 220 bis 242 nicht abgefragt. VwGH, VfGH und BVwG nicht abgefragt.
* OGH RS0119105 (`ECLI:AT:OGH0002:2004:RS0119105`): »Die Kostenerstattung bzw der Kostenzuschuss für die Inanspruchnahme
  ärztlicher Hilfe bei Fehlen entsprechender vertraglicher Regelungen ist daher nicht durch die Heranziehung der
  entsprechenden Tarife für Vertragseinrichtungen zu bestimmen, sondern sind ausschließlich Angelegenheit der Satzung.«
  Gerechnet in `zuschussMassgebend`.

## Spannungen

### § 230a verweist auf Gliederungen, die § 127 und § 136 nicht mehr haben
**Art:** Novelle
**Wortlaut:** § 230a Abs 1 spricht von § 136 Abs 1 lit. c, Abs 3 von ‚Abs. 2 Z. 1 lit. b‘ des § 127; § 136 Abs 1 ist heute in
Ziffern gegliedert, und § 127 Abs 2 Z 1 hat keine Literae. Die Fünfjahresdauer steht in § 127 Abs 2 Z 2 lit b.
In der Stammfassung (BGBl. Nr. 559/1978) passten beide Verweise.
**Rechtsprechung:** Keine in der Abfrage zu § 230a.
**Modell:** Beide Absätze sind nicht gerechnet; Abs 3 ändert bei heutigen Todesfällen nichts.

## Befunde

* **Wer vor 1979 versichert war, kann ausscheiden (`bsvg_ausscheiden`).** Zum nächsten Quartalsersten.
* **Vorab vereinbarte Nachteile wirken nicht (`bsvg_vereinbarung_unwirksam`).**

## Annahmen und Lesarten

* § 220 folgt § 232 GSVG: Fortdauer nur bei Pflichtversicherung am 31. Dezember 1978, Ausfall nach dem BSVG und weiter
  zutreffenden alten Voraussetzungen.

## Mutation

Geprüft am 1. Jänner 2027 mit tools/mutiere.py (`-j 1`). 21 gültige Mutanten, 20 getötet; der Überlebende vertauscht die
Summanden der Höherversicherungsbeiträge. Übernommene Regeln (§ 220) tragen keine eigenen Mutanten.

## Nicht modelliert

@nicht-modelliert p222/abs1: 1978 freiwillig Krankenversicherte gelten als Weiterversicherte nach § 8; wer heute weiterversichert ist, fällt unter § 8
@nicht-modelliert p222/abs2: wie Abs 1 für die Pensionsversicherung (§ 9)
@nicht-modelliert p222/abs3: Beitragsgrundlage für vor 1978 aus der Pflichtversicherung Ausgeschiedene; betrifft eine Weiterversicherung aus dieser Zeit
@nicht-modelliert p224/t1: Bundesbeitrag für das Geschäftsjahr 1984, erledigt
@nicht-modelliert p225/abs1: Anwendung des neuen Leistungsrechts auf 1978 laufende Leistungen ab 1979; der Stichtag liegt Jahrzehnte zurück
@nicht-modelliert p225/abs2: Übergangspensionen alten Rechts; der Anspruch musste 1978 bestehen oder bei Weitergeltung bestehen
@nicht-modelliert p225/abs3: Weiterzahlung höherer Leistungen, die am 31. Dezember 1978 gebührten; nur für damals laufende Leistungen
@nicht-modelliert p225/abs4/satz1: Antrag zu einem Stichtag vor 1979 nach § 119 Abs 1; Antragsfälle von damals
@nicht-modelliert p225/abs4/satz2: Beginn dieser Leistung, bei Antrag bis Ende 1979 ab 1979
@nicht-modelliert p225/abs5: Beitragsmonate für § 122 bei den nach § 221 oder § 233 GSVG Befreiten; betrifft nur Personen mit Befreiung aus 1978
@nicht-modelliert p225/abs7: Verlängerung des Zeitraums nach § 112 Z 3 bei Betriebsaufgabe vor 1971
@nicht-modelliert p225/abs6/satz1: keine Befristung nach § 127 Abs 2 bei Ehen aus 1978 bis 1981 nach einer Scheidung wegen Zerrüttung; solche Ehen dauern heute mindestens 45 Jahre, dann ist ohnehin nichts befristet
@nicht-modelliert p225/abs6/lita: Voraussetzung dazu (Scheidung nach § 55 EheG nach dem 1. Juli 1978)
@nicht-modelliert p225/abs6/litb: Voraussetzung dazu (Ehe 1978 bis 1981, Altersunterschied bis 25 Jahre)
@nicht-modelliert p230a/abs3: drei statt fünf Jahre Ehedauer bei Ehen vor 1971; solche Ehen dauern heute mindestens 56 Jahre, dann ist nach § 127 Abs 2 ohnehin nichts befristet
@nicht-modelliert p226/t1: Gleichhalten zurückgezahlter alter Überweisungsbeträge bei § 106 Abs 1 Z 5; wirkt nur bei Rückzahlungen nach dem Bauern-Pensionsversicherungsgesetz vor 1979
@nicht-modelliert p227/t1/satz2: Beitragsmonate Jänner bis September 1970 bei wirksam nachentrichteten Beiträgen; sehr enge Sondergruppe
@nicht-modelliert p227/t1/satz3: Das Jahr 1957 als Beitragszeit bei Zahlung bis Ende 1959
@nicht-modelliert p228/lita: Nachentrichtung für Haftzeiten vor Oktober 1970 nach strafrechtlicher Entschädigung; Beiträge nach altem Recht
@nicht-modelliert p228/litb: wie lit a für Oktober 1970 bis Ende 1977
@nicht-modelliert p228/litc: wie lit a für 1978
@nicht-modelliert p228/t1/satz1: Einleitung zu den lit a bis c, ohne eigene Rechtsfolge
@nicht-modelliert p229/abs1: fünffacher Ansatz von Einheitswerten vor der Hauptfeststellung 1956; nur Zeiträume davor
@nicht-modelliert p229/abs2: Erhöhung der Einheitswerte nach dem Abgabenänderungsgesetz 1976 ab 1979; die späteren Hauptfeststellungen haben sie abgelöst
@nicht-modelliert p230/abs1/satz1: Anwendung des § 120 nur bei Stichtag ab 1979; alle heutigen Stichtage liegen später
@nicht-modelliert p230/abs1/satz2: Todesfälle mit einem vor 1979 zuerkannten Eigenanspruch; Verweis auf § 136 Abs 1 lit b oder c alter Fassung
@nicht-modelliert p230/abs1/satz3: Mehrere Eigenpensionen beim Todesfall; zu Abs 1 Satz 2
@nicht-modelliert p230/abs2/satz1: Neubemessung 1979 laufender Pensionen auf Antrag
@nicht-modelliert p230/abs2/satz2: Stichtag dieser Neubemessung
@nicht-modelliert p230/abs2/satz3: Regeln der Neubemessung
@nicht-modelliert p230/abs2/satz4: Beginn der Erhöhung, Antrag bis Ende 1979
@nicht-modelliert p230/abs3: Neubemessung im Todesfall
@nicht-modelliert p230a/abs1: freiwillige Zeiten vor 1969 wie Pflichtbeiträge beim Steigerungsbetrag der Witwenpension nach § 136 Abs 1 lit c alter Gliederung; welche Ziffer heute gemeint ist, ist offen
@nicht-modelliert p230a/abs2/satz1: Antrag auf Anwendung für Stichtage ab 1973
@nicht-modelliert p230a/abs2/satz2: Beginn der Leistung nach Antrag bis Ende 1979
@nicht-modelliert p231/t1/satz1: Erstattung von Beiträgen bei Anrechnung in einem pensionsfreien Dienstverhältnis mit Stichtag 1958 bis 1971
@nicht-modelliert p231/t1/satz2: Anwendung der §§ 165 bis 169 auf diese Erstattung
@nicht-modelliert p232/t1: Weiteranwendung alter Antragsrechte, die am 31. Dezember 1978 noch nicht erloschen waren
@nicht-modelliert p233/t1/satz1: Weiterführung der Geschäfte durch die 1978 im Amt befindlichen Verwaltungskörper
@nicht-modelliert p233/t1/satz2: Anrechnung auf die Amtsdauer
@nicht-modelliert p234/t1/satz1: Überweisung und Rücklage im Geschäftsjahr 1981
@nicht-modelliert p234/lita: wie Satz 1
@nicht-modelliert p234/litb/satz1: wie Satz 1
@nicht-modelliert p234/litb/satz2: wie Satz 1
@nicht-modelliert p234/s1/satz1: Bevorschussung im Jahr 1981
@nicht-modelliert p234/s1/satz2: Ausgleich im Folgejahr
@nicht-modelliert p235/t1: Verweise auf die alten Bauern-Versicherungsgesetze gelten als Verweise auf das BSVG; jede Verweisung ist in ihrem Gesetz zu lesen
@nicht-modelliert p236/t1: Ersatzzeiten außerhalb Österreichs 1938 bis 1945; setzt einen Wohnsitz in Österreich unmittelbar vor dem 13. März 1938 voraus
@nicht-modelliert p238/t1: Verträge von 1979 gelten als Verträge nach dem BSVG; ob ein Vertrag besteht, ist Eingabe bei § 239
@nicht-modelliert p240/t1: Außerkrafttreten der alten Bauern-Versicherungsgesetze 1979
@nicht-modelliert p240a/t1: Verweise auf andere Bundesgesetze in ihrer jeweils geltenden Fassung; Ausnahmen ausdrücklich in der jeweiligen Vorschrift (etwa § 182 Z 3)
@nicht-modelliert p241/abs1/satz1: Vollziehungsklausel
@nicht-modelliert p241/abs1/lita: Zuständigkeit der Ministerien
@nicht-modelliert p241/abs1/litb: Zuständigkeit der Ministerien
@nicht-modelliert p241/abs1/litc: Zuständigkeit der Ministerien
@nicht-modelliert p241/abs1/litd: Zuständigkeit der Ministerien
@nicht-modelliert p241/abs1/lite: Zuständigkeit der Ministerien
@nicht-modelliert p241/abs1/litf: Zuständigkeit der Ministerien
@nicht-modelliert p241/abs1/litg: Zuständigkeit der Ministerien
@nicht-modelliert p241/abs1/lith: Zuständigkeit der Ministerien
@nicht-modelliert p241/abs1/liti: Zuständigkeit der Ministerien
@nicht-modelliert p241/abs2: Vollziehung des § 91 durch die Länder
@nicht-modelliert p241a/t1: Aufgaben der Ministerien in unmittelbarer Bundesverwaltung
@nicht-modelliert p242/abs1: Inkrafttreten am 1. Jänner 1979
@nicht-modelliert p242/abs2/satz1: Vorbereitungsmaßnahmen vor 1979
@nicht-modelliert p242/abs2/satz2: Wirksamkeit dieser Verordnungen frühestens 1979

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 220 bis 242 BSVG, OGH RS0119105 | `bsvg_ausscheiden`, `bsvg_vereinbarung_unwirksam`

set_option autoImplicit false

namespace AustrianLawLean.BSVG.Uebergang1979

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## §§ 220 und 221: Fortdauer und Befreiung -/

/-- § 220 Satz 1: Bleibt die am 31. Dezember 1978 bestehende Pflichtversicherung bestehen? Wenn die Person damals
    pflichtversichert war, es nach dem BSVG nicht mehr wäre und die alten Voraussetzungen weiter zutreffen; treffen diese
    nicht mehr zu, endet die Fortdauer; sonst sagt der Satz nichts.
    @key p220/t1/satz1 -/
def fortdauer220 (pflichtversichertEnde1978 nachBsvgNichtMehr voraussetzungenTreffenZu : Bool) : Wertung :=
  GSVG.UebergangVersicherung.fortdauer232 pflichtversichertEnde1978 nachBsvgNichtMehr voraussetzungenTreffenZu

/-- § 220 Satz 2: Ab wann wirkt das Ausscheiden auf Antrag? Ab dem Ersten des auf den Antrag folgenden
    Kalendervierteljahres; nur für nach Satz 1 Versicherte, sonst `none`.
    @key p220/t1/satz2 -/
def ausscheidenAb220 (fortdauerNachSatz1 : Wertung) (antrag : Datum) : Option Datum :=
  GSVG.UebergangVersicherung.ausscheidenAb232 fortdauerNachSatz1 antrag

/-- § 221: Ist die Person weiter von der Pensionsversicherung der Bauern befreit? Wer am 31. Dezember 1978 nach § 141 B-PVG
    befreit war, solange die Weiterversicherung nach dem ASVG besteht; sonst sagt der Paragraph nichts.
    @key p221/t1 -/
def befreit221 (befreitNach141Ende1978 asvgWeiterversicherungBesteht : Bool) : Wertung :=
  GSVG.UebergangVersicherung.befreit233 (if befreitNach141Ende1978 then .weiterversicherung else .keine)
    asvgWeiterversicherungBesteht

/-! ## § 223: Höherversicherung -/

/-- § 223 Satz 1: Darf ohne Rücksicht auf das Lebensalter höherversichert werden? Wer nach dem Landwirtschaftlichen
    Zuschußrentenversicherungsgesetz oder dem Bauern-Pensionsversicherungsgesetz Beiträge zur Höherversicherung wirksam
    entrichtet hat; sonst sagt der Satz nichts.
    @key p223/t1/satz1 -/
def hoeherversicherungOhneAlter (beitraegeNachAltrechtWirksam : Bool) : Wertung :=
  GSVG.UebergangVersicherung.hoeherversicherungOhneAlter beitraegeNachAltrechtWirksam

/-- § 223 Satz 2: Die bei § 132 zu berücksichtigenden Höherversicherungsbeiträge in Cent: die nach dem BSVG und die nach den
    beiden alten Gesetzen.
    @key p223/t1/satz2 -/
def hoeherbeitraege132Cent (nachBsvgCent nachAltrechtCent : Nat) : Nat :=
  GSVG.UebergangVersicherung.hoeherbeitraege141Cent nachBsvgCent nachAltrechtCent

/-! ## § 227: Zeiten der Zuschussrente -/

/-- § 227 Satz 1: Beitragsmonate für Versicherungsjahre nach dem Landwirtschaftlichen Zuschußrentenversicherungsgesetz, je
    zwölf.
    @key p227/t1/satz1 -/
def beitragsmonate227 (versicherungsjahre : Nat) : Nat := 12 * versicherungsjahre

/-! ## § 237: Vereinbarungen zum Nachteil -/

/-- § 237: Ist die Vereinbarung ohne rechtliche Wirkung? Wenn sie die Anwendung des BSVG zum Nachteil der Versicherten oder
    Hinterbliebenen im voraus ausschließt oder beschränkt; sonst sagt der Paragraph nichts.
    @key p237/t1 -/
def vereinbarungUnwirksam (imVoraus schliesstAusOderBeschraenkt zumNachteil : Bool) : Wertung :=
  GSVG.UebergangVersicherung.vereinbarungUnwirksam imVoraus schliesstAusOderBeschraenkt zumNachteil

/-! ## § 239: Kostenzuschüsse ohne Vertrag -/

/-- § 239: Muss die Satzung die Kostenzuschüsse festsetzen? Solange keine vertraglichen Regelungen über die Vergütung der
    Leistungen der Vertragspartner bestehen; sonst sagt der Paragraph nichts.
    @key p239/t1 -/
def satzungSetztZuschussFest (vertraglicheRegelungBesteht : Bool) : Wertung :=
  if vertraglicheRegelungBesteht then offen else ja

/-- Woraus die Höhe des Zuschusses abgeleitet werden soll. -/
inductive Massstab where
  | satzung
  /-- Die Tarife für Vertragseinrichtungen. -/
  | tarifVertragseinrichtung
  deriving DecidableEq, Repr

/-- § 239 mit OGH RS0119105: Richtet sich die Höhe des Zuschusses bei fehlendem Vertrag nach dem Maßstab? Nach der Satzung
    ja, nach den Tarifen der Vertragseinrichtungen nein; bei bestehendem Vertrag sagt die Entscheidung nichts. -/
def zuschussMassgebend (vertraglicheRegelungBesteht : Bool) (m : Massstab) : Wertung :=
  if vertraglicheRegelungBesteht then offen else
  match m with
  | .satzung => ja
  | .tarifVertragseinrichtung => nein

/-! ## Sätze -/

/-- Nachteilige Vorausvereinbarungen wirken nicht. -/
theorem bsvg_vereinbarung_unwirksam :
    vereinbarungUnwirksam true true true = ja ∧ vereinbarungUnwirksam false true true = offen ∧
    vereinbarungUnwirksam true false true = offen ∧ vereinbarungUnwirksam true true false = offen := by decide

/-- Ein Antrag auf Ausscheiden wirkt zum nächsten Quartalsersten. -/
theorem bsvg_ausscheiden :
    ausscheidenAb220 ja ⟨2027, 1, 1⟩ = some ⟨2027, 4, 1⟩ ∧ ausscheidenAb220 ja ⟨2027, 3, 31⟩ = some ⟨2027, 4, 1⟩ ∧
    ausscheidenAb220 ja ⟨2027, 4, 1⟩ = some ⟨2027, 7, 1⟩ ∧ ausscheidenAb220 ja ⟨2027, 10, 1⟩ = some ⟨2028, 1, 1⟩ ∧
    ausscheidenAb220 offen ⟨2027, 1, 1⟩ = none := by decide

/-- Fortdauer, Befreiung, Höherversicherung, Zuschussmonate und Kostenzuschüsse. -/
theorem bsvg_uebergang_beispiele :
    fortdauer220 true true true = ja ∧ fortdauer220 true true false = nein ∧ fortdauer220 false true true = offen ∧
    fortdauer220 true false true = offen ∧
    ausscheidenAb220 ja ⟨2027, 2, 3⟩ = some ⟨2027, 4, 1⟩ ∧ ausscheidenAb220 nein ⟨2027, 2, 3⟩ = none ∧
    befreit221 true true = ja ∧ befreit221 true false = nein ∧ befreit221 false true = offen ∧
    hoeherversicherungOhneAlter true = ja ∧ hoeherversicherungOhneAlter false = offen ∧
    hoeherbeitraege132Cent 100000 25000 = 125000 ∧ beitragsmonate227 3 = 36 ∧
    satzungSetztZuschussFest false = ja ∧ satzungSetztZuschussFest true = offen ∧
    zuschussMassgebend false .satzung = ja ∧ zuschussMassgebend false .tarifVertragseinrichtung = nein ∧
    zuschussMassgebend true .satzung = offen := by decide

end AustrianLawLean.BSVG.Uebergang1979
