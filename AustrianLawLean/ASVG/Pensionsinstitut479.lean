import AustrianLawLean.ASVG.Aufsicht448
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Zusätzliche Pensionsversicherung der Pensionsinstitute (§§ 479 bis 489 ASVG)

Fassung: RIS, geltende Fassung am 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 479
(`NOR40211198`), § 480 (`NOR40134270`), § 481 (`NOR40134271`), § 482 (`NOR40134272`), § 483 (`NOR40134273`), § 484
(`NOR40154331`), § 485 (`NOR40154332`), § 486 (`NOR40154333`), § 487 (`NOR40154334`), § 488 (`NOR40154335`), § 489
(`NOR40154337`). Beträge in Cent, Faktoren in Tausendsteln.

Zitate:
* **§ 479 Abs 4 ASVG:** „Die finanzielle Leistungsfähigkeit der in Abs. 1 bezeichneten Pensionsinstitute ist gegeben, wenn
  und solange der Abgang in der versicherungstechnischen Bilanz 5% der bilanzierten Summe nicht überschreitet.“
* **§ 481 Z 4 Satz 1 ASVG:** „Der besondere Steigerungsbetrag ist abweichend von § 108h mit jenem Faktor zu
  vervielfachen, der gegenüber der Vervielfachung mit dem Anpassungsfaktor nur eine Erhöhung von 50 % mit sich bringt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 29. Dezember 2026: Justiz unter §§ 479 bis 489, VwGH unter § 479, VfGH unter §§ 479 und 481 (kein Treffer).
Von den OGH-Rechtssätzen nur der Leitsatz gelesen.

* RS0085631 (`ECLI:AT:OGH0002:1992:RS0085631`) und RS0085640 (`ECLI:AT:OGH0002:1992:RS0085640`): Die Zusatzleistungen
  des Pensionsinstitutes sind gesetzliche Pensionsleistungen, im sozialgerichtlichen Verfahren durchsetzbar.
* RS0087673 (`ECLI:AT:OGH0002:1995:RS0087673`) und RS0087674 (`ECLI:AT:OGH0002:1995:RS0087674`): Der Antrag auf
  Berufsunfähigkeitspension ist kein Antrag an das Institut; Antragsprinzip.
* RS0053880 (`ECLI:AT:OGH0002:1989:RS0053880`): keine verfassungsmäßigen Bedenken gegen § 479 Abs 2. RS0129136
  (`ECLI:AT:OGH0002:2013:RS0129136`): keine gegen § 481. RS0128951 (`ECLI:AT:OGH0002:2013:RS0128951`): § 52 der Satzung
  des Instituts ist nicht gleichheitswidrig.
* VwGH 97/08/0614 (29. 6. 1999): keine Bedenken gegen § 479 Abs 2 und die Satzung; die Maßnahmen zum Bilanzergebnis
  für das Institut und für die einzelnen Mitglieder sind voneinander unabhängig. VwGH Ra 2021/09/0189 betrifft den
  Ersatz von Beiträgen zum Institut nach dem Epidemiegesetz.

## Befunde

* **Halbe Anpassung (`asvg_b19_halbe_anpassung`):** Der besondere Steigerungsbetrag wird jedes Jahr nur um die halbe
  Erhöhung des Anpassungsfaktors erhöht.

## Annahmen und Lesarten

* Der Abgang ist der in der versicherungstechnischen Bilanz, die Summe die bilanzierte.
* § 480 und § 481 sagen nichts zur Rundung des vervielfachten Betrags: `anpassungAb` und `anpassungAuf` geben beide
  Richtungen. Der Anpassungsfaktor ist Eingabe; für 2027 weicht § 823 bei der Pensionsanpassung ab, der Wortlaut hier
  nennt den Anpassungsfaktor.
* Ob die ‚Versicherungsanstalt für Eisenbahnen und Bergbau‘ heute die Versicherungsanstalt öffentlich Bediensteter,
  Eisenbahnen und Bergbau ist, ist nicht geprüft.

* §§ 484 und 485 nennen den Tag des Erlöschens nicht (‚damit‘, mit der Übertragung); gerechnet wird erst ab 2014.

## Geltung

§§ 480 bis 483 gelten laut RIS in dieser Gestalt ab 2012, §§ 484 bis 489 ab 2013 oder 2014 (nach ihrem Inhalt Übergang
2013). § 479 ab 1. Jänner 2020.

## Mutation

Vertauschte Konjunktionsglieder sind gleichwertig.

## Nicht modelliert

* @nicht-modelliert 10008147/p479/abs1: Bestand und Rechtsform der beiden Pensionsinstitute und ihre Aufsicht (Organisation).
* @nicht-modelliert 10008147/p479/abs2/satz1: Regelung durch Satzung bis zu einem besonderen Bundesgesetz.
* @nicht-modelliert 10008147/p479/abs2/z1-3: Katalog der sinngemäß anzuwendenden Bestimmungen; sie stehen bei den genannten Paragraphen.
* @nicht-modelliert 10008147/p480/z2/satz2: Bescheid zum Stichtag 31. Dezember 2011 (erledigt).
* @nicht-modelliert 10008147/p481/z2: Beiträge zur Höherversicherung vom Institut an den Träger (Verrechnung zwischen Stellen).
* @nicht-modelliert 10008147/p481/z3: Aufwertung nach § 248 Abs 4 mit dem Überweisungstag (Verrechnung).
* @nicht-modelliert 10008147/p481/z4/satz2: Bescheid zum Stichtag 31. Dezember 2011 (erledigt).
* @nicht-modelliert 10008147/p482/t1: Kapitalübertragung bis längstens 30. November 2012 (erledigtes Übergangsrecht zwischen Stellen).
* @nicht-modelliert 10008147/p483/abs1/satz2: Geltungsbereich nach § 38 der Satzung 2006 (Satzungsrecht).
* @nicht-modelliert 10008147/p484/abs1/satz1: Übertragung der Vermögensanteile, Frist 30. November 2013 (erledigt; das Erlöschen ist gerechnet).
* @nicht-modelliert 10008147/p484/abs1/z1-3: Zielformen der Übertragung (erledigt).
* @nicht-modelliert 10008147/p484/abs1/s1/satz1: Auswahl durch den Dienstgeber bis 31. Oktober 2013 (erledigt).
* @nicht-modelliert 10008147/p484/abs2: Übertragung ohne Auswahl (erledigt).
* @nicht-modelliert 10008147/p484/abs3: Verlangen bis 30. November 2013 (erledigt).
* @nicht-modelliert 10008147/p485/t1/satz1: Übertragung der Anwartschaften, 2013 erledigt (das Erlöschen ist gerechnet).
* @nicht-modelliert 10008147/p485/z1-3: Zielformen der Übertragung (erledigt).
* @nicht-modelliert 10008147/p485/s1/satz1: Auswahl durch den Dienstgeber (erledigt).
* @nicht-modelliert 10008147/p485/s1/satz3: § 484 Abs 2 sinngemäß (erledigt).
* @nicht-modelliert 10008147/p486: Ausschreibung bis 30. September 2013 (erledigt).
* @nicht-modelliert 10008147/p488: Aufnahmeantrag bis 31. Juli 2013 (erledigt).
* @nicht-modelliert 10008147/p489: Übernahme der Verwaltung mit 1. Jänner 2014 (Organisation, erledigt).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 479 bis 489 ASVG, OGH RS0129136 | `asvg_b19_leistungsfaehig`, `asvg_b19_halbe_anpassung`, `asvg_b19_haftung`

namespace AustrianLawLean.ASVG.Pensionsinstitut479

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.ASVG.Aufsicht448 (aufwandsentschaedigung)

/-- § 479 Abs 2 Z 4: Aufwandsentschädigung der Aufsicht für die Pensionsinstitute in Zehntel Prozent: statt
    14 % und 7 % (§ 448 Abs 3) 5,6 % und 2,8 %.
    @key 10008147/p479/abs2/z4 -/
def aufsichtEntschaedigungZehntel (stellvertreterJeTaetigkeit : List Bool) : Nat :=
  aufwandsentschaedigung stellvertreterJeTaetigkeit * 4

theorem asvg_b19_aufsicht_saetze :
    aufsichtEntschaedigungZehntel [false] = 56 ∧ aufsichtEntschaedigungZehntel [true] = 28 ∧
    aufsichtEntschaedigungZehntel [true, false] = 56 := by decide

/-- § 479 Abs 2 Z 4: Ein Beschluss über Satzungsänderungen zu Beiträgen und Leistungen oder über die Auflösung
    braucht in jeder der beiden Gruppen zwei Drittel der abgegebenen Stimmen; fehlt das, ist er ungültig, mit
    Mehrheit ist die übrige Gültigkeit offen. Paare: (Ja-Stimmen, abgegebene Stimmen). -/
def beschlussGueltig (betrifftBeitraegeLeistungenOderAufloesung : Bool) (dienstnehmer dienstgeber : Nat × Nat) :
    Wertung :=
  if betrifftBeitraegeLeistungenOderAufloesung &&
      !(decide (2 * dienstnehmer.2 ≤ 3 * dienstnehmer.1) && decide (2 * dienstgeber.2 ≤ 3 * dienstgeber.1))
    then .nein else .offen

theorem asvg_b19_zwei_drittel :
    beschlussGueltig true (6, 9) (4, 6) = .offen ∧ beschlussGueltig true (5, 9) (4, 6) = .nein ∧
    beschlussGueltig true (6, 9) (3, 6) = .nein ∧ beschlussGueltig false (0, 9) (0, 6) = .offen := by decide

/-- § 479 Abs 3: Unfallversicherung nach § 8 Abs 1 Z 3 lit e der in die Verwaltungskörper berufenen
    Versicherungsvertreter und der Mitglieder der Beiräte.
    @key 10008147/p479/abs3 -/
def unfallversichert (inVerwaltungskoerperBerufen beiratsMitglied : Bool) : Wertung :=
  if inVerwaltungskoerperBerufen || beiratsMitglied then .ja else .offen

theorem asvg_b19_uv :
    unfallversichert true false = .ja ∧ unfallversichert false true = .ja ∧
    unfallversichert false false = .offen := by decide

/-- § 479 Abs 4 Satz 1: finanzielle Leistungsfähigkeit, wenn der Abgang 5 % der bilanzierten Summe nicht
    überschreitet.
    @key 10008147/p479/abs4/satz1 -/
def leistungsfaehig (abgang summe : Nat) : Bool := decide (abgang * 20 ≤ summe)

/-- § 479 Abs 4 Satz 2: Bei Überschreiten sind die Leistungen zu vermindern oder die Beiträge zu erhöhen.
    @key 10008147/p479/abs4/satz2 -/
def deckungsmassnahmeNoetig (abgang summe : Nat) : Bool := !leistungsfaehig abgang summe

theorem asvg_b19_leistungsfaehig :
    leistungsfaehig 500 10000 = true ∧ leistungsfaehig 501 10000 = false ∧
    deckungsmassnahmeNoetig 501 10000 = true ∧ deckungsmassnahmeNoetig 0 10000 = false := by decide

/-- Stand zum 31. Dezember 2011: Anspruch, Anwartschaft oder nichts aus dem leistungsorientierten System. -/
inductive Stand2011 where
  /-- Anspruch auf eine Zuschussleistung: ihre Höhe an diesem Tag. -/
  | anspruch (zuschuss : Nat)
  /-- Anwartschaft: Ruhegenuss-Zuschuss zum Regelpensionsalter bei angenommenem Leistungsfall an diesem Tag. -/
  | anwartschaft (fiktiverZuschuss : Nat)
  | weder
  deriving DecidableEq, Repr

/-- §§ 480 Z 1 und 481 Z 1: Höhe (Ausgangsbetrag) des besonderen Steigerungsbetrags, der an die Stelle der
    Zuschussleistung tritt; `none`: §§ 480 und 481 sagen nichts.
    @key 10008147/p480/t1/satz1
    @key 10008147/p480/z1
    @key 10008147/p481/t1/satz1
    @key 10008147/p481/z1 -/
def ausgangsbetrag : Stand2011 → Option Nat
  | .anspruch z => some z
  | .anwartschaft z => some z
  | .weder => none

theorem asvg_b19_ausgangsbetrag :
    ausgangsbetrag (.anspruch 30000) = some 30000 ∧ ausgangsbetrag (.anwartschaft 25000) = some 25000 ∧
    ausgangsbetrag .weder = none := by decide

/-- §§ 480 Z 2 und 481 Z 4: Vervielfachung mit nur der halben Erhöhung des Anpassungsfaktors (Faktor in
    Tausendsteln), abgerundet; bei Faktor unter 1 nichts.
    @key 10008147/p480/z2/satz1
    @key 10008147/p481/z4/satz1 -/
def anpassungAb (betrag faktor : Nat) : Option Nat :=
  if faktor < 1000 then none else some (betrag * (1000 + faktor) / 2000)

/-- Wie `anpassungAb`, aufgerundet. -/
def anpassungAuf (betrag faktor : Nat) : Option Nat :=
  if faktor < 1000 then none else some ((betrag * (1000 + faktor) + 1999) / 2000)

/-- **Bei einem Faktor 1,027 steigt der Betrag um 1,35 %**, nicht um 2,7 %. -/
theorem asvg_b19_halbe_anpassung :
    anpassungAb 100000 1027 = some 101350 ∧ anpassungAuf 100000 1027 = some 101350 ∧
    anpassungAb 101 1027 = some 102 ∧ anpassungAuf 101 1027 = some 103 ∧
    anpassungAb 100000 1000 = some 100000 ∧ anpassungAb 100000 999 = none ∧
    anpassungAuf 100000 999 = none ∧ anpassungAuf 100000 1000 = some 100000 ∧
    anpassungAuf 1 1001 = some 2 ∧ anpassungAb 1 1001 = some 1 := by decide

/-- § 483 Abs 1 Sätze 1 und 3: Ab 2012 verfährt das Institut nur beitragsorientiert; die Beitragspflicht endet
    mit Ablauf des 31. Dezember 2013. Davor richtet sie sich nach der Satzung (offen).
    @key 10008147/p483/abs1/satz1
    @key 10008147/p483/abs1/satz3 -/
def beitragspflicht (tag : Datum) : Wertung :=
  if Datum.lt ⟨2013, 12, 31⟩ tag then .nein else .offen

theorem asvg_b19_beitragspflicht_ende :
    beitragspflicht ⟨2014, 1, 1⟩ = .nein ∧ beitragspflicht ⟨2013, 12, 31⟩ = .offen := by decide

/-- § 483 Abs 2: Ab 2012 kann für Ansprüche aus dem leistungsorientierten System weder ein Pfandrecht am
    Vermögen des Instituts begründet noch Exekution geführt werden.
    @key 10008147/p483/abs2 -/
def exekutionZulaessig (tag : Datum) (anspruchAusLeistungsorientiertemSystem : Bool) : Wertung :=
  if Datum.lt ⟨2011, 12, 31⟩ tag && anspruchAusLeistungsorientiertemSystem then .nein else .offen

theorem asvg_b19_exekution :
    exekutionZulaessig ⟨2012, 1, 1⟩ true = .nein ∧ exekutionZulaessig ⟨2011, 12, 31⟩ true = .offen ∧
    exekutionZulaessig ⟨2026, 1, 1⟩ false = .offen := by decide

/-- § 484 Abs 1 Schlussteil: Ist der Vermögensanteil eines Anspruchs auf eine Zuschussleistung aus dem
    beitragsorientierten System übertragen (keine Kapitalabfindung bis 30. November 2013), erlischt jeglicher
    Leistungsanspruch gegen das Institut. Gerechnet ab 2014; sonst sagt der Paragraph nichts.
    @key 10008147/p484/abs1/s1/satz2 -/
def leistungsanspruchGegenInstitut (tag : Datum) (anspruchBeitragsorientiert abgefunden : Bool) : Wertung :=
  if Datum.lt ⟨2013, 12, 31⟩ tag && anspruchBeitragsorientiert && !abgefunden then .nein else .offen

/-- § 485 Schlussteil: Dasselbe für eine Anwartschaft, die am 30. November 2013 bestand.
    @key 10008147/p485/s1/satz2 -/
def anwartschaftGegenInstitut (tag : Datum) (anwartschaftAm30112013 abgefunden : Bool) : Wertung :=
  if Datum.lt ⟨2013, 12, 31⟩ tag && anwartschaftAm30112013 && !abgefunden then .nein else .offen

/-- **Die Übertragung von 2013 wirkt bis heute**: Gegen das Institut besteht daraus nichts mehr. -/
theorem asvg_b19_erloschen :
    leistungsanspruchGegenInstitut ⟨2026, 1, 1⟩ true false = .nein ∧
    leistungsanspruchGegenInstitut ⟨2014, 1, 1⟩ true false = .nein ∧
    leistungsanspruchGegenInstitut ⟨2013, 12, 31⟩ true false = .offen ∧
    leistungsanspruchGegenInstitut ⟨2026, 1, 1⟩ true true = .offen ∧
    leistungsanspruchGegenInstitut ⟨2026, 1, 1⟩ false false = .offen ∧
    anwartschaftGegenInstitut ⟨2026, 1, 1⟩ true false = .nein ∧
    anwartschaftGegenInstitut ⟨2014, 1, 1⟩ true false = .nein ∧
    anwartschaftGegenInstitut ⟨2013, 12, 31⟩ true false = .offen ∧
    anwartschaftGegenInstitut ⟨2026, 1, 1⟩ true true = .offen ∧
    anwartschaftGegenInstitut ⟨2026, 1, 1⟩ false false = .offen := by decide

/-- § 487 Abs 1: Mit 1. Jänner 2015 tritt die Versicherungsanstalt in die anhängigen Verfahren ein, in denen
    das Institut Partei ist.
    @key 10008147/p487/abs1 -/
def anstaltTrittEin (tag : Datum) (verfahrenAnhaengigMitInstitut : Bool) : Bool :=
  Datum.lt ⟨2014, 12, 31⟩ tag && verfahrenAnhaengigMitInstitut

theorem asvg_b19_eintritt :
    anstaltTrittEin ⟨2015, 1, 1⟩ true = true ∧ anstaltTrittEin ⟨2014, 12, 31⟩ true = false ∧
    anstaltTrittEin ⟨2016, 1, 1⟩ false = false := by decide

/-- § 487 Abs 2: Haftung für Verbindlichkeiten des Instituts bis zur Höhe der übertragenen Vermögenswerte.
    @key 10008147/p487/abs2 -/
def haftung (verbindlichkeit uebertrageneWerte : Nat) : Nat := min verbindlichkeit uebertrageneWerte

theorem asvg_b19_haftung :
    haftung 1000 600 = 600 ∧ haftung 500 600 = 500 ∧ haftung 600 600 = 600 ∧ haftung 1000 0 = 0 := by decide

end AustrianLawLean.ASVG.Pensionsinstitut479
