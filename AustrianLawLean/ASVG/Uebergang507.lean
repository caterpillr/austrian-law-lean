import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Übergangsrecht zum ASVG: was 2026 noch wirkt (§§ 507 bis 538z ASVG)

Fassung: RIS, geltende Fassung vom 30. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 522 (`NOR40276452`), § 522k
(`NOR40276453`), § 522l (`NOR12094137`), § 526 (`NOR12094141`).
Beträge 2027: BGBl. II Nr. 386/2026 (§ 2 Z 73: § 522k Abs 2, 282,78 € wird zu 292,39 €),
https://www.ris.bka.gv.at/Dokumente/BgblAuth/BGBLA_2026_II_386/BGBLA_2026_II_386.html.

Die meisten Bestimmungen der §§ 507 bis 538z haben ihre Frist oder ihren Stichtag längst hinter sich oder regeln die Organisation der
Träger. Gerechnet sind nur die Regeln, die heute noch etwas entscheiden: ob das Leistungsrecht des ASVG für eine alte Leistung gilt
(§ 522 Abs 1), die Witwenpension nach Todesfällen vor 1939 oder vor Mai 1942 (§§ 522k, 522l) und die gemeinsame Entschädigung mit
Versicherungsfällen vor 1956 (§ 526). Der Rest steht je Bestimmung mit Grund unter ‚Nicht modelliert‘.

Zitate:
* **§ 522 Abs 1 ASVG:** „für Leistungen aus der Pensionsversicherung, wenn der Stichtag (§ 223 Abs. 2) nach dem 31. Dezember 1955 liegt.“
* **§ 522k Abs 1 ASVG:** „Anspruch auf Witwenpension aus der Pensionsversicherung hat auch die Witwe, deren Ehegatte vor dem 1. Jänner 1939 verstorben ist“
* **§ 522k Abs 2 ASVG:** „Die Witwenpension nach Abs. 1 beträgt 157,85 € (Anm. 1) monatlich.“
* **§ 522l Abs 1 ASVG:** „die Wartezeit gilt als erfüllt.“
* **§ 526 ASVG:** „wenn von den gemeinsam zu entschädigenden Versicherungsfällen einer oder mehrere vor dem 1. Jänner 1956 eingetreten sind und der letzte Versicherungsfall nach dem 31. Dezember 1955 eintritt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH (RIS Justiz), Suche nach der Norm je Paragraph §§ 507 bis 538 (ohne 538a bis 538z): nichts Einschlägiges außer den drei Sätzen zu § 529, § 531 und § 537 (RS0044830,
RS0085481, RS0054418; nur dem Text nach gesehen, zu keiner gerechneten Funktion). VwGH und VfGH zu §§ 507 bis 538z nicht abgefragt.

## Spannungen

Keine belegte Abweichung der Rechtsprechung vom Wortlaut.

## Befunde

* **Ein Witwenpensionsbetrag für Todesfälle vor 1939 wird noch immer jährlich angepasst (`asvg_522k_betrag`):** 282,78 Euro
  monatlich 2026, 292,39 Euro 2027.

## Annahmen

(1) Beträge in Cent. (2) Die Jahresbeträge nach § 522k Abs 2 sind die im RIS vermerkten Werte 2017 bis 2026 und der kundgemachte Wert 2027,
nicht selbst hochgerechnet. (3) Die Versicherungsmonate sind Eingabe.

## Nicht modelliert

* @nicht-modelliert 10008147/p507/abs1: Fortdauer einer am 31. Dezember 1955 bestehenden Pflichtversicherung bei unveränderter Beschäftigung, Austritt bis 30. Juni 1956: nach sieben Jahrzehnten ohne denkbaren Anwendungsfall; die Antragsfrist ist abgelaufen.
* @nicht-modelliert 10008147/p507/abs2: Weiterversicherung nach dem Bundesangestellten-Krankenversicherungsgesetz 1937 für die Dauer des Dienstverhältnisses von 1955; das Gesetz ist nicht im Korpus.
* @nicht-modelliert 10008147/p507/abs3: Fortgeltung als knappschaftlicher Betrieb, Antragsfrist 30. Juni 1956.
* @nicht-modelliert 10008147/p508: Kündigung privater Kranken- oder Unfallversicherungsverträge bis 30. Juni 1956: Frist abgelaufen.
* @nicht-modelliert 10008147/p509: Einbeziehung in die Krankenversicherung mit 1. Jänner 1956 nach Anordnungen früheren Rechts: einmalige Überleitung, ohne Stichtag nach 1956.
* @nicht-modelliert 10008147/p511/abs1: Anmeldefrist 29. Februar 1956: abgelaufen.
* @nicht-modelliert 10008147/p511/abs2: Entsendungen vor 1956, Fristverlängerung bis 30. September 1956: abgelaufen.
* @nicht-modelliert 10008147/p512: Ausnahme der Bediensteten der Donau-Save-Adria-Eisenbahn-Gesellschaft: betrifft eine Gesellschaft, deren Zentraldienst nicht mehr besteht; historisch.
* @nicht-modelliert 10008147/p512a: Krankenversicherung der Bezieher einer Unfallrente mit Versicherungsfall vor 1939 samt Beitrag der Unfallversicherung: setzt einen Arbeitsunfall vor 1939 voraus, die Bezieher wären heute über hundert.
* @nicht-modelliert 10008147/p513: Zusatzversicherungen erloschen am 31. Dezember 1972, Auszahlung zum 1. Jänner 1973: erledigt.
* @nicht-modelliert 10008147/p514/abs1: Neuanmeldung bis 31. März 1956: abgelaufen.
* @nicht-modelliert 10008147/p514/abs2: Verbleib in der Pensionsversicherung des früheren Rentenzweigs, solange dieselbe Beschäftigung von 1955 andauert: kein denkbarer Anwendungsfall mehr.
* @nicht-modelliert 10008147/p515/abs1: Überleitung bestehender Weiter- und Selbstversicherungen mit Jahresbeginn 1956: einmalige Gleichsetzung.
* @nicht-modelliert 10008147/p515/abs2: Fortdauer und Kündigung der Zusatzversicherung der Unternehmer aus der Zeit vor 1956; die satzungsmäßige Grundlage ist nicht im Korpus.
* @nicht-modelliert 10008147/p516: Weiterversicherung bis 31. Dezember 1957: abgelaufen.
* @nicht-modelliert 10008147/p516a: Weiterversicherung bildender Künstler ab 1. Jänner 1958: einmalige Überleitung.
* @nicht-modelliert 10008147/p517: Umbenennung der früheren Versicherungsträger, seither weitere Zusammenführungen.
* @nicht-modelliert 10008147/p518: Übernahme der Unfallentschädigung der Gemeinde Wien ab 1956 mit Überweisungsbetrag bis 30. Juni 1956: Trägerverrechnung, erledigt.
* @nicht-modelliert 10008147/p519: Zuständigkeit in der Krankenversicherung bei Renten, die erstmals vor 1956 festgestellt wurden, Wechsel nur auf Antrag: betrifft nur solche Altrenten.
* @nicht-modelliert 10008147/p520: Meldepflichten der Empfänger früher festgestellter Leistungen: Verweis auf die §§ 40 und 43, dort geregelt.
* @nicht-modelliert 10008147/p521: Beitragsgrundlage bei Weiterversicherung aus der Zeit vor 1956: Frage der Beiträge vor 1956, ohne heutigen Stichtag.
* @nicht-modelliert 10008147/p522/abs1/s1: Wann der Versicherungsfall eingetreten ist, richtet sich nach den übrigen Bestimmungen; er ist Eingabe.
* @nicht-modelliert 10008147/p522/abs3: Liste der Bestimmungen des ASVG, die seit 1. Jänner 1957 auch für Leistungen nach altem Recht gelten; die einzelnen Bestimmungen stehen in ihren eigenen Modulen, die Liste ist nicht gerechnet.
* @nicht-modelliert 10008147/p522/abs4: Abfertigung bei Wiederverheiratung nur, wenn sie nach 1955 erfolgt ist: betrifft nur Hinterbliebenenrenten aus der Zeit vor 1956.
* @nicht-modelliert 10008147/p522/abs5: Waisenrente bei Versicherungsfall vor 1956 in der Unfallversicherung mit Antrag bis 30. Juni 1956: Waisen von damals wären heute über siebzig und damit außerhalb der Waisenrente, außer bei Erwerbsunfähigkeit; nicht gerechnet.
* @nicht-modelliert 10008147/p522/abs7: Satzungsrecht einer früheren Versicherungsanstalt.
* @nicht-modelliert 10008147/p522a: Neubemessung der Altrenten (Anfall vor 1956) mit festen Umrechnungsbeträgen ab 1957: die Renten sind seit Jahrzehnten bemessen und werden seither nur noch angepasst.
* @nicht-modelliert 10008147/p522b: Wanderversicherung bei derselben Neubemessung.
* @nicht-modelliert 10008147/p522c: Verordnungsermächtigung und Zeitpunkte 1957 und 1958.
* @nicht-modelliert 10008147/p522d: Vornahme der Neubemessung von Amts wegen, Bescheid auf Verlangen bis 31. Dezember 1957: abgelaufen.
* @nicht-modelliert 10008147/p522e: Umrechnung der Altrenten ab 1960, Bescheid auf Antrag bis 31. Dezember 1961: abgelaufen.
* @nicht-modelliert 10008147/p522f: Neubemessung der vor 1952 bemessenen Renten ab 1961; die Abs 8 und 9 (Alterspension und Witwenpension nach Beziehern dieser Renten) setzen eine vor 1952 bemessene Rente voraus, die Bezieher wären heute über neunzig; nicht gerechnet.
* @nicht-modelliert 10008147/p522g: Neuberechnung der übrigen Altrenten ab 1961.
* @nicht-modelliert 10008147/p522h: Vervielfachung der Unfallrenten ab 1. Jänner 1961 (Anlage 8): einmalige Neubemessung.
* @nicht-modelliert 10008147/p522i: Gemeinsame Regeln zu den Neubemessungen von 1961, mit Staffelung bis 1963.
* @nicht-modelliert 10008147/p522k/abs3: Zuständigkeit nach der Art der letzten Versicherungszeit und Zurechnung zum Pensionsaufwand: Trägerrecht.
* @nicht-modelliert 10008147/p525: Bemessungsgrundlage der Unfallversicherung für Zeiträume vor 1956: §§ 178 bis 182, Anwendung auf alte Zeiträume.
* @nicht-modelliert 10008147/p527: Berufskrankheiten, die erst 1955 in die Liste kamen, mit Antrag binnen sechs Monaten nach Kundmachung: abgelaufen.
* @nicht-modelliert 10008147/p528a: Keine Ausgleichszulage zu Renten, die nach Übereinkommen mit dem Stand vom 1. Jänner 1956 ins Ausland gezahlt werden; diese Übereinkommen sind nicht im Korpus, und die Ausgleichszulage setzt ohnehin den Inlandsaufenthalt voraus (§ 292).
* @nicht-modelliert 10008147/p529: Überweisungs- und Erstattungsbeträge für Aufnahmen in ein öffentlich-rechtliches Dienstverhältnis vor April 1952 und Neubemessung von Sonderrenten nach dem Bundesgesetz von 1948: die Versorgungsfälle dieser Jahrgänge sind längst eingetreten; die Grundlagen von 1948 sind nicht im Korpus.
* @nicht-modelliert 10008147/p529a: Zeiten beim ehemaligen Renteninstitut der Stadt Graz: nach Überleitungsvorschriften, die nicht im Korpus sind.
* @nicht-modelliert 10008147/p531: Nachversicherung für Dienstverhältnisse bei reichsdeutschen Dienststellen und Rückzahlung von Überweisungsbeträgen; die betroffenen Beschäftigten hatten ihre Stichtage vor Jahrzehnten.
* @nicht-modelliert 10008147/p532: Knüpft an die Anrechenbarkeit nach § 233 in früherer Fassung an; der geltende § 233 regelt nur sich deckende Versicherungsmonate. Abs 1 betrifft Männer der Jahrgänge 1890 und früher und Frauen bis 1895, Abs 3 den Stand von 1938; Abs 2 (Angestellte und Knappschaft) nennt keinen Jahrgang, setzt aber dieselbe Anrechenbarkeit voraus.
* @nicht-modelliert 10008147/p533: Verweist für Ausmaß und Fälligkeit auf § 31 des 1. Sozialversicherungs-Neuregelungsgesetzes, das nicht im Korpus ist; betrifft auch die Nachentrichtung nach § 502 Abs 4 (`ASVG.NsVerfolgte500`).
* @nicht-modelliert 10008147/p534: Fortgeltung der Verträge mit Ärzten bis zu den Verträgen nach diesem Gesetz: erledigt.
* @nicht-modelliert 10008147/p537: Dienst- und Pensionsrecht der Bediensteten der Versicherungsträger von 1956.
* @nicht-modelliert 10008147/p538: Vermögensanlagen aus der Zeit vor 1956: Meldung binnen acht Wochen und Genehmigung durch das Ministerium, Trägerrecht.
* @nicht-modelliert 10008147/p538a: Zusammenführung der Pensionsversicherungsanstalten der Arbeiter und Angestellten (2003): Organisation der Träger.
* @nicht-modelliert 10008147/p538b: Verwaltungskörper der Pensionsversicherungsanstalt beim Start 2003.
* @nicht-modelliert 10008147/p538c: Errichtung des Überleitungsausschusses 2003.
* @nicht-modelliert 10008147/p538d: Aufgaben des Überleitungsausschusses bis zur Zusammenführung.
* @nicht-modelliert 10008147/p538e: Überleitungskontrollausschuss: Errichtung.
* @nicht-modelliert 10008147/p538f: Überleitungskontrollausschuss: Aufgaben.
* @nicht-modelliert 10008147/p538g: Controllinggruppe bei der Zusammenführung 2003.
* @nicht-modelliert 10008147/p538h: Zusammenführung der Anstalten für Eisenbahnen und Bergbau (2005): Organisation.
* @nicht-modelliert 10008147/p538i: Verwaltungskörper der Versicherungsanstalt für Eisenbahnen und Bergbau.
* @nicht-modelliert 10008147/p538j: Überleitungsausschuss dieser Zusammenführung.
* @nicht-modelliert 10008147/p538k: Aufgaben dieses Überleitungsausschusses.
* @nicht-modelliert 10008147/p538l: Überleitungskontrollausschuss dieser Zusammenführung.
* @nicht-modelliert 10008147/p538m: Aufgaben dieses Kontrollausschusses.
* @nicht-modelliert 10008147/p538n: Controllinggruppe dieser Zusammenführung.
* @nicht-modelliert 10008147/p538o: Zusammenführung der Betriebskrankenkassen Alpine Donawitz und Kindberg: Organisation.
* @nicht-modelliert 10008147/p538p: Verwaltungskörper der Betriebskrankenkasse voestalpine Bahnsysteme.
* @nicht-modelliert 10008147/p538q: Erweiterte Verwaltungskörper bei dieser Zusammenführung.
* @nicht-modelliert 10008147/p538r: Abgestimmte Beschlussfassung bei dieser Zusammenführung.
* @nicht-modelliert 10008147/p538s: Controllinggruppe bei dieser Zusammenführung.
* @nicht-modelliert 10008147/p538t: Zusammenführung der Gebietskrankenkassen zur Österreichischen Gesundheitskasse ab 1. Jänner 2020: vollzogen; Rechtsnachfolge ohne eigene Entscheidung im Einzelfall.
* @nicht-modelliert 10008147/p538u: Versicherungsvertreter der Österreichischen Gesundheitskasse beim Start 2019 und 2020.
* @nicht-modelliert 10008147/p538v: Überleitungsausschuss 2019: befristet bis 31. Dezember 2019.
* @nicht-modelliert 10008147/p538w: Aufgaben dieses Ausschusses bis Ende 2019.
* @nicht-modelliert 10008147/p538x: Verwaltungskörper der Allgemeinen Unfallversicherungsanstalt beim Start 2019.
* @nicht-modelliert 10008147/p538y: Verwaltungskörper der Pensionsversicherungsanstalt beim Start 2019.
* @nicht-modelliert 10008147/p538z: Überleitungskonferenz und Start des Dachverbands 2019 und 2020.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 507 bis 538z ASVG (Übergangsrecht, soweit noch wirksam) | `asvg_522k_betrag`, `asvg_522_neues_recht`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Uebergang507

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 522 Abs 1: welches Leistungsrecht gilt -/

/-- Die Versicherungen, für die § 522 Abs 1 verschiedene Zeitpunkte nimmt. -/
inductive Versicherung where
  | krankenOderUnfall
  | pension
  deriving DecidableEq, Repr

/-- § 522 Abs 1: Die Leistungsbestimmungen des ASVG gelten in der Kranken- und Unfallversicherung bei Versicherungsfall, in der
Pensionsversicherung bei Stichtag nach dem 31. Dezember 1955. `nein` heißt nicht, dass keine Leistung gebührt, sondern dass die
Übergangsbestimmungen zu prüfen sind (§ 522 Abs 3 wendet einzelne Bestimmungen auch dann an).

§ 522 Abs 2: Nicht für Todesfallpensionen, wenn beim Tod ein Anspruch auf eine Pension aus dem Versicherungsfall der geminderten
Arbeitsfähigkeit oder des Alters (ohne Knappschaftssold und Knappschaftspension) aus der Zeit vor 1956 bestand oder ein solcher aus einem vor
1956 eingeleiteten Verfahren nachträglich bis zum Tod anerkannt wurde (`todesfallNachAltanspruch`; für andere Pensionen `nein`).

    @key p522/abs1/satz1
    @key p522/abs1/lita
    @key p522/abs1/litb
    @key p522/abs2 -/
def neuesLeistungsrecht (v : Versicherung) (versicherungsfall stichtag : Datum) (todesfallNachAltanspruch : Wertung) : Wertung :=
  match v with
  | .krankenOderUnfall => ofBool ((⟨1955, 12, 31⟩ : Datum).lt versicherungsfall)
  | .pension => und (ofBool ((⟨1955, 12, 31⟩ : Datum).lt stichtag)) (nicht todesfallNachAltanspruch)

/-! ## §§ 522k und 522l: Witwenpension für alte Todesfälle -/

/-- § 522k Abs 1: Tod des Ehegatten vor dem 1. Jänner 1939, keine Witwenpension nach früherem Recht, mindestens 60 Monate Beitragszeiten
nach § 226 Abs 1 oder Ersatzzeiten nach § 229 (Zeiten vor dem 1. Juli 1927 mit voller Dauer, in der Eingabe enthalten).

    @key p522k/abs1 -/
def witwenpension522k (todDesEhegatten : Datum) (anspruchNachFrueheremRecht : Wertung) (zeitenMonate : Nat) : Wertung :=
  und (ofBool (todDesEhegatten.lt ⟨1939, 1, 1⟩ && 60 ≤ zeitenMonate)) (nicht anspruchNachFrueheremRecht)

/-- § 522l Abs 1: Tod vor dem 1. Mai 1942 infolge eines entschädigten Arbeitsunfalls oder einer Berufskrankheit, unmittelbar davor Beitrags-
oder Ersatzzeiten, keine Witwenpension nach früherem Recht; die Wartezeit gilt als erfüllt.

    @key p522l/abs1 -/
def witwenpension522l (todDesEhegatten : Datum) (folgeEntschaedigterArbeitsunfall zeitenUnmittelbarDavor anspruchNachFrueheremRecht : Wertung) : Wertung :=
  und (ofBool (todDesEhegatten.lt ⟨1942, 5, 1⟩))
    (und folgeEntschaedigterArbeitsunfall (und zeitenUnmittelbarDavor (nicht anspruchNachFrueheremRecht)))

/-- § 522k Abs 2 (nach § 522l Abs 2 entsprechend auch für § 522l): monatlicher Betrag in Cent je Jahr, 2017 bis 2027; davor und danach nicht
hinterlegt.

    @key p522k/abs2/satz1
    @key p522k/abs2/satz2
    @key p522k/abs3/satz3
    @key p522l/abs2 -/
def witwenpensionBetragCent : Nat → Option Nat
  | 2017 => some 20807 | 2018 => some 21140 | 2019 => some 21563 | 2020 => some 21951
  | 2021 => some 22280 | 2022 => some 22681 | 2023 => some 23996 | 2024 => some 26324
  | 2025 => some 27535 | 2026 => some 28278 | 2027 => some 29239
  | _ => none

/-! ## § 526: mehrere Versicherungsfälle in der Unfallversicherung -/

/-- § 526: Die gemeinsame Entschädigung nach § 210 gilt auch mit Versicherungsfällen vor 1956, wenn der letzte nach dem 31. Dezember 1955
eintritt. `false`: § 526 erstreckt nichts (§ 210 bleibt anwendbar, wo er von sich aus gilt).

    @key p526/t1 -/
def erstrecktSich210 (einFallVor1956 : Bool) (letzterFall : Datum) : Bool := einFallVor1956 && (⟨1955, 12, 31⟩ : Datum).lt letzterFall

/-! ## Sätze und Beispiele -/

/-- § 522 Abs 1: Die Grenze liegt zwischen dem 31. Dezember 1955 und dem 1. Jänner 1956. -/
theorem asvg_522_neues_recht :
    neuesLeistungsrecht .pension ⟨1956, 1, 1⟩ ⟨1955, 12, 31⟩ nein = nein ∧
    neuesLeistungsrecht .pension ⟨1955, 12, 31⟩ ⟨1956, 1, 1⟩ nein = ja ∧
    neuesLeistungsrecht .pension ⟨1955, 12, 31⟩ ⟨1956, 1, 1⟩ ja = nein ∧
    neuesLeistungsrecht .pension ⟨1955, 12, 31⟩ ⟨1956, 1, 1⟩ offen = offen ∧
    neuesLeistungsrecht .krankenOderUnfall ⟨1956, 1, 1⟩ ⟨1955, 12, 31⟩ ja = ja ∧
    neuesLeistungsrecht .krankenOderUnfall ⟨1955, 12, 31⟩ ⟨1956, 1, 1⟩ nein = nein := by decide +kernel

/-- § 522k und § 522l: Voraussetzungen und Grenzen. -/
theorem asvg_522k_522l_voraussetzungen :
    witwenpension522k ⟨1938, 12, 31⟩ nein 60 = ja ∧ witwenpension522k ⟨1939, 1, 1⟩ nein 60 = nein ∧
    witwenpension522k ⟨1938, 12, 31⟩ nein 59 = nein ∧ witwenpension522k ⟨1930, 1, 1⟩ ja 60 = nein ∧
    witwenpension522k ⟨1930, 1, 1⟩ offen 60 = offen ∧
    witwenpension522l ⟨1942, 4, 30⟩ ja ja nein = ja ∧ witwenpension522l ⟨1942, 5, 1⟩ ja ja nein = nein ∧
    witwenpension522l ⟨1940, 1, 1⟩ nein ja nein = nein ∧ witwenpension522l ⟨1940, 1, 1⟩ ja nein nein = nein ∧
    witwenpension522l ⟨1940, 1, 1⟩ ja ja ja = nein := by decide +kernel

/-- Der Betrag nach § 522k für 2026 und 2027. -/
theorem asvg_522k_betrag :
    witwenpensionBetragCent 2026 = some 28278 ∧ witwenpensionBetragCent 2027 = some 29239 ∧
    witwenpensionBetragCent 2017 = some 20807 ∧ witwenpensionBetragCent 2025 = some 27535 ∧
    witwenpensionBetragCent 2016 = none ∧ witwenpensionBetragCent 2028 = none ∧
    [2018, 2019, 2020, 2021, 2022, 2023, 2024].map witwenpensionBetragCent =
      [some 21140, some 21563, some 21951, some 22280, some 22681, some 23996, some 26324] := by decide

/-- § 526: nur mit einem Fall vor 1956 und einem letzten Fall nach 1955. -/
theorem asvg_526_erstreckung :
    erstrecktSich210 true ⟨1956, 1, 1⟩ = true ∧ erstrecktSich210 true ⟨1955, 12, 31⟩ = false ∧
    erstrecktSich210 false ⟨2026, 1, 1⟩ = false := by decide +kernel

end AustrianLawLean.ASVG.Uebergang507
