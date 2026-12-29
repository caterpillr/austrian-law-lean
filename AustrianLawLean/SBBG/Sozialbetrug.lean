import AustrianLawLean.Grundlagen.Fristende

/-!
# Sozialbetrugsbekämpfungsgesetz (SBBG): Widerspruch gegen die Mitteilung, Haftung des Auftraggebers, Nicht-Abwicklung von Geldtransaktionen, Löschung, Veröffentlichung

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Gesetzesnummer 20009245, Fassung vom 28. Dezember 2026 (Abruf für diese Sitzung), CC BY 4.0. Dokumentnummern (NOR):
§ 5 `NOR40263075`, § 8 `NOR40273380`, § 8a `NOR40273381`, § 9 `NOR40263079`, § 12 `NOR40280116`; § 9 in der Fassung ab 1. Jänner 2027 laut BGBl. I Nr. 62/2026.

## Geltungsbeginn

Nach § 12 gilt das Gesetz seit dem 1. Jänner 2016 (Abs 1). Nach § 12 Abs 5 (BGBl. I Nr. 108/2024) gelten § 5 Abs 1, 2, 5 und 7, § 8 Abs 1
bis 5, 7 und 10 sowie § 8a seit dem 1. September 2024 in dieser Fassung. Die Fassungen davor sind nicht abgerufen. Das Modell antwortet
deshalb für Sachverhalte vor dem 1. September 2024 mit `none`, nie mit „nicht zulässig“. Nach § 12 Abs 7 (BGBl. I Nr. 62/2026) gilt
ab dem 1. Jänner 2027 eine neue Fassung von § 5 Abs 2, § 7, § 9 und § 9a. § 9 nennt dann auch die Beiträge zur Krankenversicherung
und sagt: ‚Die Haftung wird mit der rechtskräftigen Feststellung des Scheinunternehmens begründet und umfasst den Zeitraum ab
Beauftragung.‘ § 12 Abs 7 enthält keine Übergangsregel für frühere Aufträge; für Ansprüche ab 2027 aus Aufträgen davor gibt das
Modell `none`.

## Rechtsprechung

Die Abfrage ‚SBBG‘ in den Entscheidungstexten des VwGH ergab vier Treffer; keiner ändert ein hier modelliertes Ergebnis.

* Ra 2025/13/0086 (2. Juli 2026, ECLI:AT:VWGH:2026:RA2025130086.L00): Zurückweisung einer Revision zur Wiedereinsetzung nach versäumtem
  Widerspruch. Das Bundesfinanzgericht hatte einen schriftlich überreichten Widerspruch für nicht gesetzmäßig gehalten.
* Ra 2023/13/0022 (26. März 2025, ECLI:AT:VWGH:2025:RA2023130022.L00): zur Feststellung nach § 8.
* Ra 2020/13/0065 (18. Jänner 2021, ECLI:AT:VWGH:2021:RA2020130065.L00): beiläufig zu § 8 Abs 12 (keine Verlängerung der Rechtsmittelfrist).
* Ro 2019/08/0016 (20. November 2019, ECLI:AT:VWGH:2019:RO2019080016.J00): Pflichtversicherung nach dem ASVG (§ 35a ASVG).

Justiz (29. Dezember 2026): Rechtssätze zu ‚SBBG §9‘ und mit den Suchworten ‚Scheinunternehmen UND wissen musste‘ je 0 Treffer. Die
Volltexte sind nicht durchsucht; die Abfrage warnte, dass in der Justiz-Suche neuere Entscheidungen fehlen; nicht ausgewertet.

## Lesarten

* Widerspruch gegen die Mitteilung (§ 8 Abs 4 und 7): ‚binnen einer Woche ab Zustellung‘. § 8 Abs 12 erklärt die BAO für sinngemäß
  anwendbar und nimmt § 108 Abs 3 BAO nicht aus; das Modell verschiebt deshalb ein Ende an einem freien Tag auf den nächsten Werktag.
* Form (§ 8 Abs 7 Satz 2 und 3): Der Widerspruch kann nur durch persönliche Vorsprache des Rechtsträgers oder organschaftlichen
  Vertreters erfolgen, nicht durch den Insolvenzverwalter. `widerspruchRechtzeitig` prüft nur die Zeit. Bei versäumter Frist gibt es die
  Wiedereinsetzung (§ 8 Abs 12 Z 3, § 308 BAO); sie ist nicht modelliert.
* Die Frist des § 8 Abs 12 Z 2 (Beschwerde nach § 243 BAO) ist nicht modelliert.
* Ablauf einer Frist nach fünf Jahren (§ 5 Abs 7, § 8 Abs 10): Lesart, dass der Jahrestag selbst noch zählt und die Löschung ab dem Tag
  danach zu erfolgen hat.
* § 5 Abs 7: Für verurteilte Personen gilt neben der Fünf-Jahres-Frist für den Verdacht die Zehn-Jahres-Frist ab der Verurteilung. Der Text
  sagt nicht eindeutig, ob die Fünf-Jahres-Frist für diese Personen wegfällt. Das Modell rechnet beide Regeln getrennt und entscheidet nicht.
* § 8 Abs 10: Die Löschungspflicht betrifft nur Veröffentlichungen über natürliche Personen. Für juristische Personen sagt der Text nichts;
  das Modell gibt `none` (nicht geregelt), nie „zulässig“.

* **Haftung des Auftraggebers (§ 9):** Sie tritt „ab der rechtskräftigen Feststellung des Scheinunternehmens“ ein, wenn der
  Auftraggeber „zum Zeitpunkt der Auftragserteilung wusste oder wissen musste“, dass es sich um ein Scheinunternehmen handelt, und
  er haftet als Bürge und Zahler (§ 1357 ABGB) für das gesetzliche, verordnete oder kollektivvertragliche Entgelt der Arbeit im
  Rahmen des Auftrags, auch für die Arbeitnehmer weiterer beauftragter Unternehmen (Abs 2). Ob Wissen oder Wissenmüssen ist eine
  Wertung des Gerichts. Wurde der Auftrag vor der Feststellung erteilt, sagt die Fassung bis 2026 nicht, ob das genügt: außer bei
  fehlendem Wissen `offen`. Die Fassung ab 2027 regelt das (Haftung ab Beauftragung).

## Befunde

* `nichtAbwicklung_grenze`: Eine Nicht-Abwicklung nach § 8a Abs 1 Z 2 (Vermögen, das aus einem festgestellten oder mitgeteilten Unternehmen
  stammt) darf 30 Tage nicht überschreiten. Nur nach Z 1 (die Transaktion betrifft das rechtskräftig festgestellte Unternehmen selbst)
  kann die Dauer auf höchstens 90 Tage verlängert werden (ohne Verlängerung bleibt es bei 30). Der 30. und der 31. Tag liegen je auf einer Seite der Grenze.
* `nichtAbwicklung_fassung`: Ein Bescheid vor dem 1. September 2024 ist ohne Antwort (`none`), nicht „nicht zulässig“.
* `widerspruch_bao_grenze`: Fällt der siebte Tag nach der Zustellung auf den Feiertag 8. Dezember, endet die Frist am 9. Dezember:
  am 9. Dezember `ja`, am 10. Dezember `nein`.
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
* § 9 Abs 3 bis 5 der Fassung ab 2027, § 9a und § 12 Abs 7 im Übrigen: nicht geprüft.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5, 8, 8a, 9, 12 SBBG (Haftung des Auftraggebers, Widerspruch gegen die Mitteilung, Nicht-Abwicklung von Geldtransaktionen, Löschung, Veröffentlichung) | `haftung_auftraggeber`, `nichtAbwicklung_grenze`, `widerspruch_bao_grenze`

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

/-- § 8a Abs 2: höchstens 30 Tage; nur nach Z 1 auf höchstens 90 Tage verlängerbar. `verlaengert`: Das Amt hat nach Beurteilung der
    Notwendigkeit und Verhältnismäßigkeit verlängert (Eingabe). -/
def nichtAbwicklungHoechstTage : Grund → Bool → Nat
  | .transaktion, true => 90
  | .transaktion, false => 30
  | .herkunft, _ => 30

/-- § 8a Abs 2 für einen Bescheid vom Tag `bescheidTag`: `some true`, wenn die Dauer von `tage` innerhalb der Grenze liegt. `none`,
    wenn § 8a an dem Tag noch nicht in dieser Fassung galt (das heißt nicht ‚nicht zulässig‘). -/
def nichtAbwicklungZulaessig (bescheidTag : Datum) (g : Grund) (verlaengert : Bool) (tage : Nat) : Option Bool :=
  if Datum.lt bescheidTag stichtag2024 then none
  else some (decide (tage ≤ nichtAbwicklungHoechstTage g verlaengert))

/-- § 8 Abs 7 Satz 1: Widerspruch binnen einer Woche ab Zustellung der Mitteilung (der siebte Tag nach der Zustellung ist der letzte),
    mit der Verschiebung nach § 108 Abs 3 BAO (§ 8 Abs 12). Geprüft wird nur die Zeit; die Form (persönliche Vorsprache, Satz 2) ist
    vorausgesetzt. Zustellungen vor dem 1. September 2024 und Tage vor der Zustellung (unmögliche Eingabe): `none`. -/
def widerspruchRechtzeitig (zustellung tag : Datum) : Option Wertung :=
  if Datum.lt zustellung stichtag2024 || Datum.lt tag zustellung then none
  else some (Wertung.ofBool (Datum.le tag (Fristende.fristendeBao108 (Datum.plusTage zustellung 7))))

/-- § 5 Abs 7 Satz 1: Verdachtsdaten sind fünf Jahre nach der ersten Verarbeitung zu löschen. Lesart: Der Jahrestag
    zählt noch. Ein nicht bestätigter Verdacht (`unbestaetigt`, Eingabe) ist sofort zu löschen (Satz 3). -/
def verdachtsdatenAufbewahrt (ersteVerarbeitung tag : Datum) (unbestaetigt : Bool) : Option Bool :=
  if Datum.lt tag stichtag2024 || Datum.lt tag ersteVerarbeitung then none
  else if unbestaetigt then some false
  else some (Datum.le tag (Datum.plusJahre ersteVerarbeitung 5))

/-- § 5 Abs 7 Satz 2: Daten von Verurteilten sind zehn Jahre ab der Verurteilung zu löschen (gleiche Lesart). -/
def verurteiltendatenAufbewahrt (verurteilung tag : Datum) : Option Bool :=
  if Datum.lt tag stichtag2024 || Datum.lt tag verurteilung then none
  else some (Datum.le tag (Datum.plusJahre verurteilung 10))

/-- § 8 Abs 10: Veröffentlichungen über natürliche Personen sind nach fünf Jahren zu löschen (gleiche Lesart). Für juristische Personen
    sagt der Text nichts: `none` (nicht geregelt), nie ‚zulässig‘. -/
def veroeffentlichungZulaessig (veroeffentlicht tag : Datum) (natuerlichePerson : Bool) : Option Bool :=
  if Datum.lt tag stichtag2024 || Datum.lt tag veroeffentlicht then none
  else if !natuerlichePerson then none
  else some (Datum.le tag (Datum.plusJahre veroeffentlicht 5))

/-- § 9: Wessen Ansprüche und welche. -/
inductive Anspruch where
  /-- Entgelt (gesetzlich, verordnet, kollektivvertraglich) der beim Scheinunternehmen beschäftigten Arbeitnehmer (Abs 1). -/
  | entgeltScheinunternehmen
  /-- Entgelt der Arbeitnehmer eines weiteren beauftragten Unternehmens (Abs 2). -/
  | entgeltNachfolger
  /-- Beiträge und Umlagen an die Krankenversicherung (erst ab 2027 erfasst). -/
  | beitraege
  /-- Andere Forderungen. Lohnsteuer und Umsatzsteuer erfasst ab 2027 § 9a, der nicht modelliert ist. -/
  | anderes
  deriving DecidableEq, Repr

/-- Die neue Fassung des § 9 (BGBl. I Nr. 62/2026) gilt ab diesem Tag (§ 12 Abs 7). -/
def stichtag2027 : Datum := ⟨2027, 1, 1⟩

/-- § 9 Abs 1 und 2: Haftet die auftraggebende Unternehmerin am Tag `tag` als Bürgin und Zahlerin? `feststellung`: Tag der
    Rechtskraft der Feststellung als Scheinunternehmen (`none`: keine). `wissen`: Wusste sie bei der Auftragserteilung oder musste sie
    wissen, dass Auftragnehmer oder ein nachfolgend beauftragtes Unternehmen Scheinunternehmen sind (Wertung). `imRahmen`: Arbeit im
    Rahmen dieses Auftrags. Vor dem 1. September 2024, und ab 2027 bei Aufträgen aus der Zeit davor, `none`.
 -/
def auftraggeberHaftung (auftrag : Datum) (feststellung : Option Datum) (tag : Datum) (wissen : Wertung) (anspruch : Anspruch)
    (imRahmen : Bool) : Option Wertung :=
  if Datum.lt tag stichtag2024 || (!Datum.lt tag stichtag2027 && Datum.lt auftrag stichtag2027) then none
  else match feststellung with
    | none => some .nein
    | some f =>
      if Datum.lt tag f || !imRahmen then some .nein
      else if anspruch = .anderes then some (if Datum.lt tag stichtag2027 then .nein else Wertung.und wissen .offen)
      else if anspruch = .beitraege && Datum.lt auftrag stichtag2027 then some .nein
      else if Datum.lt auftrag stichtag2027 && Datum.le auftrag f then some (Wertung.und wissen .offen)
      else some wissen

/-- § 9: Auftrag nach der Feststellung mit Wissen: Haftung. Vor der Feststellung: keine. Auftrag davor: `offen` oder `nein`. -/
theorem haftung_auftraggeber :
    auftraggeberHaftung ⟨2026, 5, 1⟩ (some ⟨2026, 3, 1⟩) ⟨2026, 6, 1⟩ .ja .entgeltScheinunternehmen true = some .ja ∧
    auftraggeberHaftung ⟨2026, 5, 1⟩ (some ⟨2026, 3, 1⟩) ⟨2026, 6, 1⟩ .ja .entgeltNachfolger true = some .ja ∧
    auftraggeberHaftung ⟨2026, 5, 1⟩ (some ⟨2026, 3, 1⟩) ⟨2026, 6, 1⟩ .nein .entgeltScheinunternehmen true = some .nein ∧
    auftraggeberHaftung ⟨2026, 1, 1⟩ (some ⟨2026, 3, 1⟩) ⟨2026, 6, 1⟩ .ja .entgeltScheinunternehmen true = some .offen ∧
    auftraggeberHaftung ⟨2026, 5, 1⟩ (some ⟨2026, 8, 1⟩) ⟨2026, 6, 1⟩ .ja .entgeltScheinunternehmen true = some .nein ∧
    auftraggeberHaftung ⟨2026, 5, 1⟩ none ⟨2026, 6, 1⟩ .ja .entgeltScheinunternehmen true = some .nein ∧
    auftraggeberHaftung ⟨2026, 5, 1⟩ (some ⟨2026, 3, 1⟩) ⟨2026, 6, 1⟩ .ja .beitraege true = some .nein ∧
    auftraggeberHaftung ⟨2026, 5, 1⟩ (some ⟨2026, 3, 1⟩) ⟨2027, 6, 1⟩ .ja .entgeltScheinunternehmen true = none ∧
    auftraggeberHaftung ⟨2027, 2, 1⟩ (some ⟨2027, 3, 1⟩) ⟨2027, 6, 1⟩ .ja .beitraege true = some .ja ∧
    auftraggeberHaftung ⟨2026, 5, 1⟩ (some ⟨2026, 3, 1⟩) ⟨2026, 6, 1⟩ .ja .entgeltScheinunternehmen false = some .nein := by
  decide +kernel

/-- Andere Forderungen: nach § 9 bis Ende 2026 keine Haftung; ab 2027 `offen`, weil § 9a (Lohnsteuer, Umsatzsteuer) nicht
    modelliert ist. -/
example :
    auftraggeberHaftung ⟨2026, 5, 1⟩ (some ⟨2026, 3, 1⟩) ⟨2026, 12, 31⟩ .ja .anderes true = some .nein ∧
    auftraggeberHaftung ⟨2027, 2, 1⟩ (some ⟨2027, 3, 1⟩) ⟨2027, 6, 1⟩ .ja .anderes true = some .offen ∧
    auftraggeberHaftung ⟨2027, 2, 1⟩ (some ⟨2027, 3, 1⟩) ⟨2027, 6, 1⟩ .nein .anderes true = some .nein := by decide +kernel

/-- Die Stichtage der Haftung: ab dem 1. September 2024; am 1. Jänner 2027 gilt für alte Aufträge nichts, für neue § 9 neu. Die
    Haftung beginnt am Tag der Rechtskraft; ein Auftrag an diesem Tag zählt nach alter Fassung noch als davor erteilt. -/
theorem haftung_stichtage :
    auftraggeberHaftung ⟨2024, 1, 1⟩ (some ⟨2024, 3, 1⟩) ⟨2024, 8, 31⟩ .ja .entgeltScheinunternehmen true = none ∧
    auftraggeberHaftung ⟨2024, 9, 1⟩ none ⟨2024, 9, 1⟩ .ja .entgeltScheinunternehmen true = some .nein ∧
    auftraggeberHaftung ⟨2027, 1, 1⟩ (some ⟨2027, 1, 1⟩) ⟨2027, 1, 1⟩ .ja .beitraege true = some .ja ∧
    auftraggeberHaftung ⟨2026, 12, 31⟩ none ⟨2027, 1, 1⟩ .ja .entgeltScheinunternehmen true = none ∧
    auftraggeberHaftung ⟨2026, 5, 1⟩ (some ⟨2026, 3, 1⟩) ⟨2026, 3, 1⟩ .ja .entgeltScheinunternehmen true = some .ja ∧
    auftraggeberHaftung ⟨2026, 3, 1⟩ (some ⟨2026, 3, 1⟩) ⟨2026, 6, 1⟩ .ja .entgeltScheinunternehmen true = some .offen ∧
    auftraggeberHaftung ⟨2027, 1, 1⟩ (some ⟨2027, 3, 1⟩) ⟨2027, 6, 1⟩ .ja .entgeltScheinunternehmen true = some .ja := by
  decide +kernel

/-- § 8a Abs 2: Der 30. Tag ist noch zulässig, der 31. ohne Verlängerung nicht; nach Z 1 mit Verlängerung ist der 90. Tag der letzte.
    Nach Z 2 hilft auch eine Verlängerung nicht. -/
theorem nichtAbwicklung_grenze :
    nichtAbwicklungZulaessig ⟨2026, 3, 2⟩ .herkunft false 30 = some true ∧
    nichtAbwicklungZulaessig ⟨2026, 3, 2⟩ .herkunft true 31 = some false ∧
    nichtAbwicklungZulaessig ⟨2026, 3, 2⟩ .transaktion false 31 = some false ∧
    nichtAbwicklungZulaessig ⟨2026, 3, 2⟩ .transaktion true 90 = some true ∧
    nichtAbwicklungZulaessig ⟨2026, 3, 2⟩ .transaktion true 91 = some false := by decide +kernel

/-- Vor dem 1. September 2024 ist die Antwort `none`, nicht „nicht zulässig“. -/
theorem nichtAbwicklung_fassung :
    nichtAbwicklungZulaessig ⟨2024, 8, 31⟩ .herkunft false 30 = none ∧
    nichtAbwicklungZulaessig ⟨2024, 9, 1⟩ .herkunft false 30 = some true := by decide +kernel

/-- Eine Zustellung am 1. Dezember 2026: der siebte Tag ist der 8. Dezember, ein Feiertag. Nach § 108 Abs 3 BAO endet die Frist am
    9. Dezember: am 9. Dezember `ja`, am 10. Dezember `nein`. -/
theorem widerspruch_bao_grenze :
    widerspruchRechtzeitig ⟨2026, 12, 1⟩ ⟨2026, 12, 9⟩ = some .ja ∧
    widerspruchRechtzeitig ⟨2026, 12, 1⟩ ⟨2026, 12, 10⟩ = some .nein ∧
    widerspruchRechtzeitig ⟨2024, 8, 31⟩ ⟨2024, 8, 31⟩ = none ∧
    widerspruchRechtzeitig ⟨2026, 12, 1⟩ ⟨2026, 11, 30⟩ = none ∧
    verurteiltendatenAufbewahrt ⟨2026, 1, 10⟩ ⟨2025, 1, 1⟩ = none ∧
    veroeffentlichungZulaessig ⟨2026, 1, 10⟩ ⟨2025, 1, 1⟩ true = none := by decide +kernel

/-- Verdachtsdaten: aufbewahrt bis zum Jahrestag der ersten Verarbeitung, danach nicht mehr (Lesart); ein nicht bestätigter Verdacht
    ist sofort zu löschen. -/
theorem verdachtsdaten_grenze :
    verdachtsdatenAufbewahrt ⟨2026, 1, 10⟩ ⟨2031, 1, 10⟩ false = some true ∧
    verdachtsdatenAufbewahrt ⟨2026, 1, 10⟩ ⟨2031, 1, 11⟩ false = some false ∧
    verdachtsdatenAufbewahrt ⟨2026, 1, 10⟩ ⟨2026, 6, 1⟩ true = some false ∧
    verdachtsdatenAufbewahrt ⟨2026, 1, 10⟩ ⟨2023, 1, 1⟩ false = none ∧
    verdachtsdatenAufbewahrt ⟨2026, 1, 10⟩ ⟨2026, 1, 9⟩ false = none := by decide +kernel

/-- Verurteiltendaten: zehn Jahre ab der Verurteilung. -/
theorem verurteiltendaten_grenze :
    verurteiltendatenAufbewahrt ⟨2026, 1, 10⟩ ⟨2036, 1, 10⟩ = some true ∧
    verurteiltendatenAufbewahrt ⟨2026, 1, 10⟩ ⟨2036, 1, 11⟩ = some false ∧
    verurteiltendatenAufbewahrt ⟨2026, 1, 10⟩ ⟨2031, 1, 11⟩ = some true := by decide +kernel

/-- Veröffentlichungen über natürliche Personen fallen nach fünf Jahren weg; über juristische Personen sagt der Text nichts (`none`). -/
theorem veroeffentlichung_juristisch :
    veroeffentlichungZulaessig ⟨2026, 1, 10⟩ ⟨2040, 1, 1⟩ false = none ∧
    veroeffentlichungZulaessig ⟨2026, 1, 10⟩ ⟨2040, 1, 1⟩ true = some false ∧
    veroeffentlichungZulaessig ⟨2026, 1, 10⟩ ⟨2030, 1, 1⟩ true = some true := by decide +kernel

end AustrianLawLean.SBBG.Sozialbetrug
