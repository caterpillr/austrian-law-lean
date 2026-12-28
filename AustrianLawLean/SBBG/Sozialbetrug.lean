import AustrianLawLean.Grundlagen.Fristende

/-!
# Sozialbetrugsbekämpfungsgesetz (SBBG): Widerspruch gegen die Mitteilung, Nicht-Abwicklung von Geldtransaktionen, Löschung, Veröffentlichung

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Gesetzesnummer 20009245, Fassung vom 28. Dezember 2026 (Abruf für diese Sitzung), CC BY 4.0. Dokumentnummern (NOR):
§ 5 `NOR40263075`, § 8 `NOR40273380`, § 8a `NOR40273381`, § 9 `NOR40263079`, § 12 `NOR40280116`.

## Geltungsbeginn

Nach § 12 gilt das Gesetz seit dem 1. Jänner 2016 (Abs 1). Nach § 12 Abs 5 (BGBl. I Nr. 108/2024) gelten § 5 Abs 1, 2, 5 und 7, § 8 Abs 1
bis 5, 7 und 10 sowie § 8a seit dem 1. September 2024 in dieser Fassung. Die Fassungen davor sind nicht abgerufen. Das Modell antwortet
deshalb für Sachverhalte vor dem 1. September 2024 mit `none`, nie mit „nicht zulässig“. Nach § 12 Abs 7 (BGBl. I Nr. 62/2026) gilt
ab dem 1. Jänner 2027 eine neue Fassung von § 5 Abs 2, § 7, § 9 und § 9a; die Regeln dieses Moduls sind davon nicht berührt.

## Rechtsprechung

Die Abfrage „SBBG“ in den Entscheidungstexten des VwGH ergab vier Treffer: Ra 2025/13/0086 (2. Juli 2026, ECLI:AT:VWGH:2026:RA2025130086.L00),
Ra 2023/13/0022 (26. März 2025, ECLI:AT:VWGH:2025:RA2023130022.L00), Ra 2020/13/0065 (18. Jänner 2021,
ECLI:AT:VWGH:2021:RA2020130065.L00; betrifft § 8 Abs 12 in Verbindung mit der BAO) und Ro 2019/08/0016 (20. November 2019,
ECLI:AT:VWGH:2019:RO2019080016.J00; betrifft § 8 und § 9 neben dem ASVG). Die Entscheidungstexte wurden in dieser Sitzung nicht
gelesen; deshalb stützt sich keine Aussage dieses Moduls auf sie. Justiz: die Abfrage warnte, dass in der Justiz-Suche neuere
Entscheidungen fehlen; nicht ausgewertet.

## Lesarten

* Widerspruch gegen die Mitteilung (§ 8 Abs 4 und 7, Satz 1): „binnen einer Woche ab Zustellung“. Das Gesetz verweist in § 8 Abs 12 auf die
  BAO „sinngemäß“. Ob die Verschiebung nach § 108 Abs 3 BAO auf den nächsten Werktag gilt, ist eine Lesart. Das Modell rechnet beide Enden.
* Die Frist des § 8 Abs 12 Z 2 (Beschwerde nach § 243 BAO) ist nicht modelliert.
* Ablauf einer Frist nach fünf Jahren (§ 5 Abs 7, § 8 Abs 10): Lesart, dass der Jahrestag selbst noch zählt und die Löschung ab dem Tag
  danach zu erfolgen hat.
* § 5 Abs 7: Für verurteilte Personen gilt neben der Fünf-Jahres-Frist für den Verdacht die Zehn-Jahres-Frist ab der Verurteilung. Der Text
  sagt nicht eindeutig, ob die Fünf-Jahres-Frist für diese Personen wegfällt. Das Modell rechnet beide Regeln getrennt und entscheidet nicht.
* § 8 Abs 10: Die Löschungspflicht betrifft nur Veröffentlichungen über natürliche Personen. Für juristische Personen sagt der Text nichts;
  das Modell gibt `none` (nicht geregelt), nie „zulässig“.

## Befunde

* `nichtAbwicklung_grenze`: Eine Nicht-Abwicklung nach § 8a Abs 1 Z 2 (Vermögen, das aus einem festgestellten oder mitgeteilten Unternehmen
  stammt) darf 30 Tage nicht überschreiten. Nur nach Z 1 (die Transaktion betrifft das rechtskräftig festgestellte Unternehmen selbst)
  ist eine Verlängerung auf höchstens 90 Tage möglich. Der 30. und der 31. Tag liegen je auf einer Seite der Grenze.
* `nichtAbwicklung_fassung`: Ein Bescheid vor dem 1. September 2024 ist ohne Antwort (`none`), nicht „nicht zulässig“.
* `widerspruch_bao_grenze`: Fällt der siebte Tag nach der Zustellung auf den Feiertag 8. Dezember, endet der Widerspruch nach der
  BAO-Lesart am 9. Dezember: am 8. Dezember `ja`, am 9. Dezember `offen`, am 10. Dezember `nein`.
* `verdachtsdaten_grenze`, `verurteiltendaten_grenze`: Die Aufbewahrung ist bis zum Jahrestag zulässig, danach nicht mehr. Ein nicht
  bestätigter Verdacht ist sofort zu löschen (`unbestaetigt`, Eingabe).

## Nicht modelliert

* § 1 bis § 4 (Zweck, Anwendungsbereich, Kooperationsstellen, Zusammenarbeit, Beirat): Zuständigkeiten und Pflichten ohne Zahl oder
  Frist, die ein Ergebnis in einem Einzelfall festlegen.
* § 2 (Sozialbetrug, Tatbestände): Wertung („Vorsatz“, „gewerbsmäßig“), als Tatfrage nicht formalisiert.
* § 5 Abs 1 bis 6 (Datenbank, Datenaustausch, Verantwortliche): Organisation.
* § 6 bis § 7 (Ermittlungsbefugnisse, Privatbeteiligung): Befugnisse ohne Zahl oder Frist.
* § 8 Abs 1 bis 6, 8, 9, 11 (Scheinunternehmen, Verdacht nach „berechtigten Zweifeln“, Mitteilung, Bescheid, Zustellung): Wertungen und
  Zustellfragen; die Mitteilung nach Abs 4 ist nicht als Ergebnis modelliert.
* § 8 Abs 12 Z 1 und 3 bis 5 (Wiedereinsetzung zwei Wochen, Frist nach § 309 BAO sechs Wochen, Beschwerde an das Bundesfinanzgericht,
  Beschwerdevorentscheidung) und Z 2 (Beschwerde nach § 243 BAO, eine Woche): nicht modelliert.
* § 8a Abs 1 (Anordnung der Nicht-Abwicklung, Ausnahme des Entgelts für Arbeitnehmer) und Abs 4, 5: Wertungen und Verfahren.
* § 5 Abs 7 Satz 3 (unverzüglich zu löschen, wenn der Verdacht sich nicht bestätigt): als Eingabe `unbestaetigt` modelliert, die Frage der
  Bestätigung selbst ist nicht formalisiert.
* § 9 (Haftung für Entgelt, Bürgschaft nach § 1357 ABGB): Ob der Zeitpunkt der Auftragserteilung vor oder nach der Feststellung zählt, ist
  nach dem Text offen. Nicht modelliert, bis die Lesart feststeht.
* § 9a und die Fassung ab 1. Jänner 2027 (§ 12 Abs 7): nicht geprüft.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5, 8, 8a, 12 SBBG (Widerspruch gegen die Mitteilung, Nicht-Abwicklung von Geldtransaktionen, Löschung, Veröffentlichung) | `nichtAbwicklung_grenze`, `widerspruch_bao_grenze`

namespace AustrianLawLean.SBBG.Sozialbetrug

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Grundlage der Nicht-Abwicklung nach § 8a Abs 1: Z 1 betrifft die Transaktion eines rechtskräftig als Scheinunternehmen festgestellten
    Unternehmens; Z 2 betrifft Vermögen, das aus einem festgestellten oder mitgeteilten Unternehmen herrührt. -/
inductive Grund where
  | transaktion
  | herkunft

/-- Der Tag, ab dem die Regeln dieses Moduls in der heutigen Fassung gelten (§ 12 Abs 5 BGBl. I Nr. 108/2024). -/
def stichtag2024 : Datum := ⟨2024, 9, 1⟩

/-- § 8a Abs 2: höchstens 30 Tage; nach Z 1 auf höchstens 90 Tage verlängerbar. -/
def nichtAbwicklungHoechstTage : Grund → Nat
  | .transaktion => 90
  | .herkunft => 30

/-- § 8a Abs 2 für einen Bescheid vom Tag `bescheidTag`: `some true`, wenn die Dauer von `tage` innerhalb der Grenze liegt. `none`,
    wenn § 8a an dem Tag noch nicht in dieser Fassung galt (das heißt nicht ‚nicht zulässig‘). -/
def nichtAbwicklungZulaessig (bescheidTag : Datum) (g : Grund) (tage : Nat) : Option Bool :=
  if Datum.lt bescheidTag stichtag2024 then none
  else some (decide (tage ≤ nichtAbwicklungHoechstTage g))

/-- § 8 Abs 7 Satz 1: Widerspruch binnen einer Woche ab Zustellung der Mitteilung (der siebte Tag nach der Zustellung ist der letzte).
    Lesart: ob § 108 Abs 3 BAO den Tag verschiebt, ist offen (beide Enden, dazwischen `offen`). Zustellungen vor dem 1. September 2024: `none`. -/
def widerspruchRechtzeitig (zustellung tag : Datum) : Option Wertung :=
  if Datum.lt zustellung stichtag2024 then none
  else some (Fristende.rechtzeitigMitOderOhneVerschiebungBao (Datum.plusTage zustellung 7) tag)

/-- § 5 Abs 7 Satz 2, erster Halbsatz: Verdachtsdaten sind fünf Jahre nach der ersten Verarbeitung zu löschen. Lesart: Der Jahrestag
    zählt noch. Ein nicht bestätigter Verdacht (`unbestaetigt`, Eingabe) ist sofort zu löschen (Satz 3). -/
def verdachtsdatenAufbewahrt (ersteVerarbeitung tag : Datum) (unbestaetigt : Bool) : Option Bool :=
  if Datum.lt tag stichtag2024 then none
  else if unbestaetigt then some false
  else some (Datum.le tag (Datum.plusJahre ersteVerarbeitung 5))

/-- § 5 Abs 7 Satz 2, zweiter Halbsatz: Daten von Verurteilten sind zehn Jahre ab der Verurteilung zu löschen (gleiche Lesart). -/
def verurteiltendatenAufbewahrt (verurteilung tag : Datum) : Option Bool :=
  if Datum.lt tag stichtag2024 then none
  else some (Datum.le tag (Datum.plusJahre verurteilung 10))

/-- § 8 Abs 10: Veröffentlichungen über natürliche Personen sind nach fünf Jahren zu löschen (gleiche Lesart). Für juristische Personen
    sagt der Text nichts: `none` (nicht geregelt), nie ‚zulässig‘. -/
def veroeffentlichungZulaessig (veroeffentlicht tag : Datum) (natuerlichePerson : Bool) : Option Bool :=
  if Datum.lt tag stichtag2024 then none
  else if !natuerlichePerson then none
  else some (Datum.le tag (Datum.plusJahre veroeffentlicht 5))

/-- § 8a Abs 2: Der 30. Tag ist noch zulässig, der 31. nicht; nach Z 1 ist der 90. Tag der letzte. Vor dem 1. September 2024 gibt es keine Antwort. -/
theorem nichtAbwicklung_grenze :
    nichtAbwicklungZulaessig ⟨2026, 3, 2⟩ .herkunft 30 = some true ∧
    nichtAbwicklungZulaessig ⟨2026, 3, 2⟩ .herkunft 31 = some false ∧
    nichtAbwicklungZulaessig ⟨2026, 3, 2⟩ .transaktion 90 = some true ∧
    nichtAbwicklungZulaessig ⟨2026, 3, 2⟩ .transaktion 91 = some false := by decide

/-- Vor dem 1. September 2024 ist die Antwort `none`, nicht „nicht zulässig“. -/
theorem nichtAbwicklung_fassung :
    nichtAbwicklungZulaessig ⟨2024, 8, 31⟩ .herkunft 30 = none ∧
    nichtAbwicklungZulaessig ⟨2024, 9, 1⟩ .herkunft 30 = some true := by decide

/-- Eine Zustellung am 1. Dezember 2026: der siebte Tag ist der 8. Dezember, ein Feiertag. Die BAO-Lesart verschiebt auf den
    9. Dezember: am 8. Dezember `ja`, am 9. Dezember `offen`, am 10. Dezember `nein`. -/
theorem widerspruch_bao_grenze :
    widerspruchRechtzeitig ⟨2026, 12, 1⟩ ⟨2026, 12, 8⟩ = some .ja ∧
    widerspruchRechtzeitig ⟨2026, 12, 1⟩ ⟨2026, 12, 9⟩ = some .offen ∧
    widerspruchRechtzeitig ⟨2026, 12, 1⟩ ⟨2026, 12, 10⟩ = some .nein ∧
    widerspruchRechtzeitig ⟨2024, 8, 31⟩ ⟨2024, 8, 31⟩ = none := by decide

/-- Verdachtsdaten: aufbewahrt bis zum Jahrestag der ersten Verarbeitung, danach nicht mehr (Lesart); ein nicht bestätigter Verdacht
    ist sofort zu löschen. -/
theorem verdachtsdaten_grenze :
    verdachtsdatenAufbewahrt ⟨2026, 1, 10⟩ ⟨2031, 1, 10⟩ false = some true ∧
    verdachtsdatenAufbewahrt ⟨2026, 1, 10⟩ ⟨2031, 1, 11⟩ false = some false ∧
    verdachtsdatenAufbewahrt ⟨2026, 1, 10⟩ ⟨2026, 6, 1⟩ true = some false ∧
    verdachtsdatenAufbewahrt ⟨2026, 1, 10⟩ ⟨2023, 1, 1⟩ false = none := by decide

/-- Verurteiltendaten: zehn Jahre ab der Verurteilung. -/
theorem verurteiltendaten_grenze :
    verurteiltendatenAufbewahrt ⟨2026, 1, 10⟩ ⟨2036, 1, 10⟩ = some true ∧
    verurteiltendatenAufbewahrt ⟨2026, 1, 10⟩ ⟨2036, 1, 11⟩ = some false ∧
    verurteiltendatenAufbewahrt ⟨2026, 1, 10⟩ ⟨2031, 1, 11⟩ = some true := by decide

/-- Veröffentlichungen über natürliche Personen fallen nach fünf Jahren weg; über juristische Personen sagt der Text nichts (`none`). -/
theorem veroeffentlichung_juristisch :
    veroeffentlichungZulaessig ⟨2026, 1, 10⟩ ⟨2040, 1, 1⟩ false = none ∧
    veroeffentlichungZulaessig ⟨2026, 1, 10⟩ ⟨2040, 1, 1⟩ true = some false ∧
    veroeffentlichungZulaessig ⟨2026, 1, 10⟩ ⟨2030, 1, 1⟩ true = some true := by decide

end AustrianLawLean.SBBG.Sozialbetrug
