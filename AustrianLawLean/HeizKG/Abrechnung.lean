import AustrianLawLean.WEG.Frist
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.HeizKG.Aufteilung
import AustrianLawLean.HeizKG.Uebergang

/-!
# Heizkosten: Abrechnung, Fristen und Einwendungen (§§ 16 bis 24 HeizKG)

Fassung: RIS, HeizKG (Gesetzesnummer `10007277`), geltende Fassung am 5. Dezember 2026, Stand der Überarbeitung am 22. Dezember 2026. Vorfassung zum Vergleich: § 16
(`NOR12078888`), § 17 (`NOR12078889`), § 21 (`NOR12078893`), § 22 (`NOR12078894`), § 23 (`NOR12078895`), am 1. Juni 2021 in
Geltung. HeizKG § 16 (`NOR40234275`), § 17 (`NOR40234276`),
§ 19 (`NOR40234278`), § 20 (`NOR40234279`), § 21 (`NOR40234280`), § 22 (`NOR40234281`), § 23
(`NOR40234282`), § 24 (`NOR40234283`).

Zitate:
* **§ 16 Abs 1 HeizKG:** „Die gesamten Versorgungskosten sowie die Verbrauchsanteile sind für einen
  Zeitraum von zwölf Monaten zu ermitteln (Abrechnungsperiode). Ein Abweichen von diesem Zeitraum ist nur
  aus sachlich gerechtfertigten Gründen, wie etwa in der Erstbezugsphase, bei baulichen Veränderungen,
  Änderungen der gemeinsamen Versorgungsanlage oder der Verbrauchsermittlung, zulässig. Beginn und Ende
  der Abrechnungsperiode hat der Abgeber festzulegen, wobei die Dauer von 16 Monaten nicht überschritten
  werden darf.“
* **§ 16 Abs 2 HeizKG:** „Die Ablesung ist fristgerecht, wenn sie innerhalb der Heiz- oder Kühlperiode in einem Zeitraum von
  zwei Wochen vor bis zwei Wochen nach und außerhalb der Heiz- oder Kühlperiode in einem Zeitraum von drei Wochen vor bis drei
  Wochen nach dem dem letztjährigen Hauptablesetermin entsprechenden Zeitpunkt durchgeführt wird.“
* **§ 17 Abs 2 HeizKG:** „Die Abrechnung hat alle in der Abrechnungsperiode fällig gewordenen Versorgungskosten zu umfassen.“
* **§ 17 Abs 3 HeizKG:** „Sind die fällig gewordenen Versorgungskosten überwiegend einer anderen Abrechnungsperiode zuzuordnen,
  so darf der Abgeber eine Rechnungsabgrenzung vornehmen. Bei Energieträgern mit Bevorratung (beispielsweise Öl oder Biomasse)
  hat immer eine Rechnungsabgrenzung zu erfolgen. Die derart abgegrenzten Kosten sind in der Abrechnung ersichtlich zu machen.“
* **§ 17 Abs 1 HeizKG:** „Über die einer Abrechnungsperiode (§ 16) zugeordneten gesamten
  Versorgungskosten hat der Abgeber spätestens sechs Monate nach Ablauf der Abrechnungsperiode eine
  schriftliche Abrechnung zu erstellen, jeden Abnehmer nach § 18 zu informieren und ihm Einsicht in die
  Abrechnung und die Belege zu gewähren. Für die Rechtzeitigkeit der Legung der Abrechnung ist der Beginn
  der Auflagefrist (§ 19 Abs. 3) maßgeblich.“
* **§ 19 Abs 3 HeizKG:** „Die Abrechnung samt der Belegsammlung ist an einer geeigneten Stelle zur
  Einsicht durch die Abnehmer aufzulegen. Der Zeitraum für die Einsicht muß mindestens vier Wochen
  betragen.“
* **§ 20 HeizKG:** „Wird die Abrechnung nicht gehörig gelegt oder die Einsicht in die Belege nicht
  gewährt (§§ 16 bis 19), so ist der Abgeber auf Antrag eines Abnehmers (Anm. 1) vom Gericht dazu unter
  Androhung einer Geldstrafe bis zu 10.000 Euro zu verhalten.“
* **§ 21 Abs 3 bis 6 HeizKG:** „Ergibt sich aus der Abrechnung ein Überschuß zugunsten des Abnehmers
  (Anm. 1) , so hat der Abgeber den Überschußbetrag binnen zwei Monaten ab der Abrechnung
  zurückzuerstatten. Diese Frist beginnt spätestens mit dem Zeitpunkt, zu dem die Abrechnung hätte gelegt
  werden müssen.“, „Ergibt sich aus der Abrechnung ein Überschuß von mehr als 10 vH zugunsten des
  Abnehmers (Anm. 1) und wird die Information über die Abrechnung nicht fristgerecht übersendet, so ist
  der Überschußbetrag ab dem Ablauf der Abrechnungsperiode mit einem Zinssatz von 6 vH über dem jeweils
  geltenden Zinsfuß für Eskontierungen der Oesterreichischen Nationalbank (Anm.: Basiszinssatz) zu
  verzinsen.“, „Ergibt sich aus der Abrechnung ein Fehlbetrag zu Lasten des Abnehmers (Anm. 1) , so hat
  ihn der Abnehmer binnen zwei Monaten ab der Abrechnung nachzuzahlen.“ und „Die Nachforderung an
  Versorgungskosten ist binnen einer Ausschlußfrist von einem Jahr nach Ablauf der Abrechnungsperiode
  geltend zu machen.“
* **§ 22 HeizKG:** „Ergibt sich aus der Berichtigung für keinen der Abnehmer eine Abweichung von mehr
  als 5 vH von den auf ihn gemäß der Abrechnung entfallenden Versorgungskosten, so kann der Abgeber die
  Berichtigung auch erst bei der nächsten Abrechnung vornehmen.“ (Abs 3)
* **§ 23 Abs 5 HeizKG:** „Fehlbeträge, die sich aus der Abrechnung ergeben, sind von demjenigen
  nachzuzahlen, in dessen Nutzungszeitraum der jeweilige Fehlbetrag angefallen ist. Überschüsse kann nur
  derjenige zurückfordern, in dessen Nutzungszeitraum der jeweilige Überschuss angefallen ist. Wird bei
  einem Abnehmerwechsel keine Zwischenermittlung vorgenommen, so ist der Verbrauch nach gleich hohen
  monatlichen Anteilen und nur insoweit zu berücksichtigen, als der Abnehmerwechsel während der der
  Rechnungslegung unmittelbar vorangegangenen Abrechnungsperiode eingetreten ist.“
* **§ 24 HeizKG:** „Soweit ein Abnehmer gegen die gehörig gelegte Abrechnung nicht spätestens sechs
  Monate nach Rechnungslegung schriftlich begründete Einwendungen erhebt, gilt die Abrechnung im
  Verhältnis zwischen Abnehmer und Abgeber als genehmigt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "HeizKG" --gericht Justiz` (32 Treffer, die ersten zehn gesichtet) und
`ris.py judikatur "HeizKG §17 Abs1" --gericht Justiz --text`. Zu § 24 HeizKG gab die Abfrage keinen Treffer.
* **RS0111294** (OGH 5 Ob 307/98b; 5 Ob 74/06b; 5 Ob 88/12w; 5 Ob 99/17w; 5 Ob 13/22f; 8 Ob 37/23h): »Die
  in § 17 Abs 1 HeizKG normierte Verpflichtung zur periodischen schriftlichen Abrechnung der Heizkosten
  trifft nur den Wärmeabgeber. Der nach § 14 Abs 1 Z 5, § 17 Abs 2 WEG bestellte
  Wohnungseigentumsverwalter scheidet als Adressat des im Verfahren nach § 25 Abs 1 Z 8 HeizKG
  durchzusetzenden gesetzlichen Rechnungslegungsanspruchs nach § 17 Abs 1, § 20 HeizKG aus.«
* **RS0107091** (`ECLI:AT:OGH0002:1996:RS0107091`, 4Ob2326/96d): »Die rechtzeitige Abrechnung und Vorlage der Belege ist für die Ausschlußfrist des § 21 Abs 6 HeizKG nicht von Bedeutung. Nur die zweimonatige Leistungsfrist für die Nachzahlung eines Fehlbetrags durch einen Wärmeabnehmer nach § 21 Abs 5 HeizKG beginnt erst mit der tatsächlichen Erfüllung der Pflichten gemäß den §§ 16 bis 19 HeizKG, also mit der ordnungsgemäßen und vollständigen Vorlage der Abrechnung.« Zur Vorfassung (gleicher Wortlaut der Abs 5 und 6): `nachforderungInFrist` kennt die Rechtzeitigkeit nicht, `nachzahlungBis` zählt ab der vollständigen Abrechnung.
* **RS0111295** (OGH 5 Ob 307/98b): »Übernimmt die Wohnungseigentümergemeinschaft in Wahrnehmung ihrer
  Geschäftsfähigkeit in Angelegenheiten der Verwaltung der Liegenschaft (§ 13c WEG) Wärme vom Erzeuger
  und gibt sie im eigenen Namen an die einzelnen Miteigentümer und Wohnungseigentümer weiter, dann ist
  der Anspruch auf Abrechnung der Heizkosten und Warmwasserkosten nach § 17 Abs 1 HeizKG gegen sie zu
  richten, weil sie dadurch zum Wärmeabgeber geworden und dessen Verbindlichkeiten, darunter die
  Rechnungslegungsverpflichtung, eingegangen ist.« Im Modell: `Rolle`, `istAdressat`.
* **OGH 5 Ob 39/18y** (10. 4. 2018, im Volltext gelesen; Rechtssatz RS0132061 in `HeizKG/Verfahren`): Nach § 20 Abs 3 WEG 2002 trifft
  »entgegen der vom Rekursgericht zitierten früheren Rechtsprechung (5 Ob 307/98b = immolex 1999/89) – nunmehr auch den Verwalter
  im Anwendungsbereich des HeizKG die persönliche Abrechnungspflicht, die sich inhaltlich nach den Regelungen des HeizKG
  richtet.« RS0111294 gilt daher nur für den Anspruch nach § 17 Abs 1 HeizKG selbst.

## Befunde

* **Abrechnungsperiode (`periode_beispiele`):** Zwölf Monate sind immer zulässig, ohne sachlichen Grund nichts anderes,
  höchstens 16 Monate (seit 5. Juni 2021; die Vorfassung hatte keine Höchstdauer). Ein sachlicher Grund ist Wertung.
* **Ablesefenster (`ablesung_beispiele`):** Zwei Wochen in der Heiz- oder Kühlperiode, sonst drei, jeweils beidseitig.
* **Fristende auf einem freien Tag:** Alle Handlungsfristen (Abrechnung, Rückzahlung, Nachzahlung, Nachforderung, Einwendung)
  rücken nach der Zivilrechtsregel (`Grundlagen.Fristende`, `Regel.zivilrecht`); der Kalender ist Eingabe.
* **Sechs Monate, Auflagebeginn zählt (`rechtzeitig_beispiele`):** Für die Periode 1. Jänner bis 31.
  Dezember 2026 muss die Auflage der Abrechnung spätestens am 30. Juni 2027 beginnen; am 1. Juli 2027
  ist sie verspätet (§ 17 Abs 1 Satz 2: Beginn der Auflagefrist ist maßgeblich). Eine Auflage vor dem Ablauf der
  Periode ist `offen`, nicht verspätet.
* **Späte Abrechnung verschiebt die Rückzahlung nicht (`massgebliche_abrechnung_hoechstens_frist`):**
  Für die Frist von zwei Monaten zur Rückerstattung zählt spätestens der Tag, an dem die Abrechnung hätte
  gelegt werden müssen (§ 21 Abs 3 Satz 2). Eine Abrechnung am 15. September 2027 lässt die zwei Monate
  schon am 30. August 2027 enden (`rueckzahlung_beispiele`).
* **Einwendungen binnen sechs Monaten (`genehmigung_beispiele`):** Solange die Frist am Stichtag läuft, ist noch
  offen (`nochOffen`); wer nach sechs Monaten oder ohne
  schriftliche Begründung einwendet, hat die Abrechnung nicht verhindert; sie gilt als genehmigt. Ist die
  Abrechnung nicht gehörig gelegt, gibt es keine Genehmigung.
* **Wechsel mitten in der Periode (`wechselanteile_summe_le`):** Gleich hohe Monatsanteile für den
  scheidenden und den neuen Abnehmer ergeben zusammen nie mehr als den Betrag.
* **Verwalter nur gegenüber Wohnungseigentümern (`verwalter_adressat_gdw`):** Nach RS0111294 richtet sich der
  Anspruch nach § 17 HeizKG nicht gegen den Verwalter. Den Wohnungseigentümern hat er aber nach § 20 Abs 3 WEG 2002
  selbst abzurechnen (5 Ob 39/18y); nach RS0111295 gegen die Eigentümergemeinschaft nur, wenn
  sie selbst Wärme übernimmt und im eigenen Namen weitergibt.
* **Kleine Berichtigungen dürfen warten (`berichtigung_beispiele`):** Weicht kein Abnehmer um mehr als 5 vH
  ab, kann der Abgeber bis zur nächsten Abrechnung warten (bei genau 5 vH ja, bei 6 vH nein).

**Annahmen:** Zeitpunkte sind Kalendertage; eine Frist von `n` Monaten endet mit dem gleichen Tag im Monat `n` Monate
später (sonst dem letzten Tag des Monats), ein so bestimmtes Ende auf einem freien Tag rückt (`Regel.zivilrecht`). Als
„Ablauf der Abrechnungsperiode“ gilt der letzte Tag der Periode. Vier Wochen sind 28 Tage. Eine Periode von zwölf
(sechzehn) Monaten ab dem Beginn endet am Vortag des gleichen Tags zwölf (sechzehn) Monate später. Die Abrechnung, die zur
Nachzahlungsfrist führt, ist die ordnungsgemäß und vollständig vorgelegte (RS0107091). Der sachliche Grund erlaubt die
Abweichung (der Wortlaut nennt ihn nur als Voraussetzung).

**Mutation** (`tools/mutiere.py`, 22. Dezember 2026, Stand nach der Behebung der Review-Befunde): geänderte Definitionen 49 gültige Mutanten, 44 getötet; die fünf überlebenden sind gleichwertig (vertauschte Summanden, vertauschte Anhängigkeit und Abschluss im Karfreitagszweig, `abrechnungsfrist` statt `einwendungsfrist`: beide sechs Monate).

## Nicht modelliert

* Die Verbrauchsinformationen, der Inhalt der Abrechnungsübersicht und die Belegsammlung (§ 17 Abs 4 und 5, §§ 18, 19;
  `HeizKG.AbrechnungInfo`), Vorauszahlungen, Berichtigung und Wechsel (§ 21 Abs 1 und 2, § 22 Abs 1 und 2, § 23;
  `HeizKG.Ausgleich`), das Gerichtsverfahren samt Hemmung (§ 25; `HeizKG.Verfahren` liefert die Hemmungsdauer).
* Das Gerichtsverfahren nach § 20 im Einzelnen (Geldstrafe nur als Höchstbetrag) und das Zinsrechnen selbst; modelliert ist
  der Zinssatz (6 vH über Basiszinssatz) und der Beginn der Verzinsung.
* § 29 Abs 7 und 8 (Altfälle) entscheidet `HeizKG.Verhaeltnis`; die Abrechnungsregeln selbst nach § 29 entscheidet
  `HeizKG.Uebergang`.
* Die Bezugsgröße der Grenze „mehr als 10 vH“ in § 21 Abs 4: Der Wortlaut nennt sie nicht. Das Modell
  nimmt als Annahme (keine Rechtsprechung gefunden) die geleisteten Vorauszahlungen und führt sie als Parameter.
  Die Erläuterungen (ErläutRV 716 BlgNR XVIII. GP, zu § 21, https://www.parlament.gv.at/dokument/XVIII/I/716/imfname_261840.pdf)
  nennen den Zweck der Regel („zur Vermeidung ungerechtfertigter Nachteile der Wärmeabnehmer für den Fall einer
  verspäteten Rechnungslegung“), sagen aber nichts zur Bezugsgröße der 10 vH. Sie beschreiben den Überschuss als
  Unterschied zwischen den „geleisteten Vorauszahlungen“ und der Abrechnung; das stützt die Annahme, entscheidet die
  Frage aber nicht.
  Abgefragt (Issue #61, Stand 9. 12. 2026): Justiz-Volltextsuche (Heizkostenabrechnung, Guthaben, Zinsen, Überschuß,
  Vorauszahlungen, HeizKG, Verzinsung) und Normsuche HeizKG §21: keine Entscheidung zur Bezugsgröße; einziger
  Treffer ist RS0107091 (Abs 5, 6). Parallelregeln in MRG und WEG und einzelne Entscheidungstexte wurden nicht gesucht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 16, 17, 19 bis 24 HeizKG, OGH RS0107091, RS0111294, RS0111295 | `periode_beispiele`, `ablesung_beispiele`, `massgebliche_abrechnung_hoechstens_frist`, `wechselanteile_summe_le`, `verwalter_adressat_gdw`, `rechtzeitige_einwendung_verhindert`, `berichtigung_ohne_abweichung`

namespace AustrianLawLean.HeizKG.Abrechnung

open AustrianLawLean.WEG.Frist
open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende Fristkalender Regel argKalender)
open AustrianLawLean.HeizKG.Uebergang (abrechnungsrecht Recht)

/-! ## Abrechnungsperiode, Ablesung (§ 16) -/

/-- Endet eine Periode, die am `beginn` beginnt, spätestens nach `monate` Monaten? (Letzter Tag: Vortag des gleichen
    Tags `monate` Monate später.) -/
def hoechstensMonate (beginn ende : Datum) (monate : Nat) : Bool :=
  Datum.le ende (Datum.vortag (Datum.plusMonate beginn monate))

/-- § 16 Abs 1: Zwölf Monate sind immer zulässig; eine andere Dauer nur aus sachlich gerechtfertigtem Grund (Wertung),
    höchstens 16 Monate. Die Vorfassung (Ende vor dem 5. Juni 2021) kannte keine Höchstdauer; für übergreifende Perioden
    ist die Höchstdauer offen.

    @key p16/abs1/satz1-3 -/
def periodeZulaessig (beginn ende : Datum) (sachlicherGrund : Wertung) : Wertung :=
  if ende = Datum.vortag (Datum.plusMonate beginn 12) then .ja
  else match sachlicherGrund with
    | .nein => .nein
    | g =>
      match abrechnungsrecht beginn ende with
      | .geltend => if hoechstensMonate beginn ende 16 then g else .nein
      | .vorfassung => g
      | .offen => if hoechstensMonate beginn ende 16 then g else .offen

/-- Zwölf, 14, 16 Monate und ein Tag mehr; ohne und mit Grund; die Vorfassung ohne Höchstdauer. -/
theorem periode_beispiele :
    periodeZulaessig ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ .nein = .ja ∧
    periodeZulaessig ⟨2025, 1, 1⟩ ⟨2026, 2, 28⟩ .nein = .nein ∧
    periodeZulaessig ⟨2025, 1, 1⟩ ⟨2026, 2, 28⟩ .ja = .ja ∧
    periodeZulaessig ⟨2025, 1, 1⟩ ⟨2026, 2, 28⟩ .offen = .offen ∧
    periodeZulaessig ⟨2025, 1, 1⟩ ⟨2026, 4, 30⟩ .ja = .ja ∧
    periodeZulaessig ⟨2025, 1, 1⟩ ⟨2026, 5, 1⟩ .ja = .nein ∧
    periodeZulaessig ⟨2025, 1, 1⟩ ⟨2025, 6, 30⟩ .ja = .ja ∧
    periodeZulaessig ⟨2019, 1, 1⟩ ⟨2020, 5, 1⟩ .ja = .ja ∧
    periodeZulaessig ⟨2021, 1, 1⟩ ⟨2022, 5, 1⟩ .ja = .offen ∧
    periodeZulaessig ⟨2021, 1, 1⟩ ⟨2022, 4, 30⟩ .ja = .ja := by
  decide

/-- § 16 Abs 2: Die Ablesung ist fristgerecht innerhalb von zwei (in der Heiz- oder Kühlperiode) bzw. drei Wochen
    vor und nach dem Zeitpunkt, der dem letztjährigen Hauptablesetermin entspricht. `none`: Die Vorfassung hatte kein
    Ablesefenster oder es ist offen, welche Fassung gilt.

    @key p16/abs2 -/
def ablesungFristgerecht (periodenBeginn periodenEnde : Datum) (inHeizOderKuehlperiode : Bool) (vergleichsTag ablesung : Datum) :
    Option Bool :=
  if abrechnungsrecht periodenBeginn periodenEnde ≠ .geltend then none
  else
    let tage := if inHeizOderKuehlperiode then 14 else 21
    some (decide (Datum.toTag vergleichsTag ≤ Datum.toTag ablesung + tage) &&
      decide (Datum.toTag ablesung ≤ Datum.toTag vergleichsTag + tage))

/-- Beidseitig: 14 und 15 Tage vor und nach dem Vergleichstag in der Periode, 21 und 22 Tage außerhalb. -/
theorem ablesung_beispiele :
    ablesungFristgerecht ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ true ⟨2025, 3, 15⟩ ⟨2025, 3, 1⟩ = some true ∧
    ablesungFristgerecht ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ true ⟨2025, 3, 15⟩ ⟨2025, 2, 28⟩ = some false ∧
    ablesungFristgerecht ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ true ⟨2025, 3, 15⟩ ⟨2025, 3, 29⟩ = some true ∧
    ablesungFristgerecht ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ true ⟨2025, 3, 15⟩ ⟨2025, 3, 30⟩ = some false ∧
    ablesungFristgerecht ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ false ⟨2025, 7, 22⟩ ⟨2025, 7, 1⟩ = some true ∧
    ablesungFristgerecht ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ false ⟨2025, 7, 22⟩ ⟨2025, 6, 30⟩ = some false ∧
    ablesungFristgerecht ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ false ⟨2025, 7, 22⟩ ⟨2025, 8, 12⟩ = some true ∧
    ablesungFristgerecht ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ false ⟨2025, 7, 22⟩ ⟨2025, 8, 13⟩ = some false ∧
    ablesungFristgerecht ⟨2020, 1, 1⟩ ⟨2020, 12, 31⟩ true ⟨2020, 3, 15⟩ ⟨2020, 3, 15⟩ = none := by
  decide

/-! ## Abrechnung (§ 17 Abs 1 bis 3) -/

/-- § 17 Abs 1 Satz 1: Das Ende der Frist für die Abrechnung: sechs Monate nach Ablauf der Periode
    (`periodenEnde` ist der letzte Tag der Periode), auf einem freien Tag der nächste Werktag.

    @key p17/abs1/satz1 -/
def abrechnungsfrist (k : Fristkalender) (periodenEnde : Tag) : Ende :=
  Regel.zivilrecht.ende k (Datum.toTag (Tag.fristende periodenEnde 6))

/-- § 17 Abs 1: Die Abrechnung ist rechtzeitig gelegt, wenn der Beginn der Auflagefrist (§ 19 Abs 3)
    innerhalb von sechs Monaten nach Ablauf der Periode liegt. „Spätestens“ sagt nichts über eine Abrechnung, die
    vor dem Ablauf der Periode aufgelegt wird: `offen`.

    @key p17/abs1/satz2 -/
def rechtzeitig (k : Fristkalender) (periodenEnde auflageBeginn : Tag) : Wertung :=
  if Datum.lt periodenEnde auflageBeginn then (abrechnungsfrist k periodenEnde).rechtzeitig (Datum.toTag auflageBeginn)
  else .offen

/-- § 17 Abs 2: Die Abrechnung umfasst, was in der Periode fällig wird (beide Grenztage).

    @key p17/abs2 -/
def gehoertInAbrechnung (beginn ende faellig : Datum) : Bool := Datum.le beginn faellig && Datum.le faellig ende

/-- Ausgang der Rechnungsabgrenzung. -/
inductive Abgrenzung where
  /-- Bevorratung: immer. -/
  | muss
  /-- Überwiegend einer anderen Periode zuzuordnen: erlaubt. -/
  | darf
  /-- Der Absatz gibt nichts vor. -/
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- § 17 Abs 3 Satz 1 und 2: die Bevorratungsregel gilt erst seit 5. Juni 2021 (die Vorfassung `NOR12078889` kannte
    nur Satz 1). Ob die Kosten überwiegend einer anderen
    Periode zuzuordnen sind, ist Wertung; ein Nein schließt die Abgrenzung nicht aus (der Satz sagt nicht „nur“).

    @key p17/abs3/satz1-2 -/
def rechnungsabgrenzung (periodenBeginn periodenEnde : Datum) (bevorratung : Bool) (ueberwiegendAndere : Wertung) : Abgrenzung :=
  let nachSatz1 : Abgrenzung :=
    match ueberwiegendAndere with
    | .ja => .darf
    | .nein => .nichtGeregelt
    | .offen => .offen
  if bevorratung then
    match abrechnungsrecht periodenBeginn periodenEnde with
    | .geltend => .muss
    | .vorfassung => nachSatz1
    | .offen => .offen
  else nachSatz1

/-- § 17 Abs 3 Satz 3: Abgegrenzte Kosten sind in der Abrechnung ersichtlich zu machen. `none`: nichts abgegrenzt.

    @key p17/abs3/satz3 -/
def abgrenzungAusgewiesen (abgegrenzt ausgewiesen : Bool) : Option Bool := if abgegrenzt then some ausgewiesen else none

/-- Grenztage, Bevorratung, Abgrenzung und Ausweis. -/
theorem abrechnung_umfang_beispiele :
    gehoertInAbrechnung ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ ⟨2025, 1, 1⟩ = true ∧
    gehoertInAbrechnung ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ ⟨2025, 12, 31⟩ = true ∧
    gehoertInAbrechnung ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ ⟨2024, 12, 31⟩ = false ∧
    gehoertInAbrechnung ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ ⟨2026, 1, 1⟩ = false ∧
    rechnungsabgrenzung ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ true .nein = .muss ∧
    rechnungsabgrenzung ⟨2020, 1, 1⟩ ⟨2020, 12, 31⟩ true .nein = .nichtGeregelt ∧
    rechnungsabgrenzung ⟨2020, 1, 1⟩ ⟨2020, 12, 31⟩ true .ja = .darf ∧
    rechnungsabgrenzung ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ false .ja = .darf ∧
    rechnungsabgrenzung ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ false .nein = .nichtGeregelt ∧
    rechnungsabgrenzung ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ false .offen = .offen ∧
    abgrenzungAusgewiesen true false = some false ∧ abgrenzungAusgewiesen true true = some true ∧
    abgrenzungAusgewiesen false false = none := by
  decide

/-- § 19 Abs 3 Satz 2: Die Einsicht muss mindestens vier Wochen (28 Tage) möglich sein.

    @key p19/abs3/satz2 -/
def auflageAusreichend (tage : Nat) : Bool := 28 ≤ tage

/-- § 20: Die gerichtliche Geldstrafe (Androhung) beträgt bis zu 10 000 Euro (in Cent).

    @key p20/t1 -/
def zwangsstrafeZulaessig (cent : Nat) : Bool := cent ≤ 1000000

/-- Wer in Beziehung zur Abrechnungspflicht steht. -/
inductive Rolle where
  /-- Der Abgeber im Sinn des § 2 Z 3 HeizKG. -/
  | abgeber
  /-- Der Wohnungseigentumsverwalter (RS0111294). -/
  | verwalter
  /-- Die Eigentümergemeinschaft (RS0111295). -/
  | eigentuemergemeinschaft
  deriving DecidableEq, Repr

/-- RS0111294, RS0111295 und 5 Ob 39/18y: Von wem kann die Abrechnung der Heizkosten verlangt werden? Vom Abgeber
    (§ 17 Abs 1, § 20); von der Eigentümergemeinschaft, wenn sie Wärme übernimmt und im eigenen Namen weitergibt
    (`gemeinschaftIstAbgeber`); vom Verwalter nur, wenn ein Wohnungseigentümer sie verlangt (`vonWohnungseigentuemer`,
    § 20 Abs 3 WEG 2002). -/
def istAdressat (r : Rolle) (gemeinschaftIstAbgeber vonWohnungseigentuemer : Bool) : Bool :=
  match r with
  | .abgeber => true
  | .verwalter => vonWohnungseigentuemer
  | .eigentuemergemeinschaft => gemeinschaftIstAbgeber

/-- Der Verwalter ist genau dann Adressat, wenn ein Wohnungseigentümer die Abrechnung verlangt, gleichgültig, ob die
    Gemeinschaft selbst Abgeber ist (RS0111294, § 20 Abs 3 WEG 2002 mit 5 Ob 39/18y). -/
theorem verwalter_adressat_gdw (g w : Bool) : istAdressat .verwalter g w = true ↔ w = true := Iff.rfl

/-- Periode 1. Jänner bis 31. Dezember 2026: Die Frist endet am 30. Juni 2027; Auflagebeginn am 30. Juni ist
    rechtzeitig, am 1. Juli nicht, vor dem Ende der Periode (am 1. Dezember) offen. Periode bis 31. Dezember 2028:
    der 30. Juni 2029 ist ein Samstag, die Frist endet am Montag, 2. Juli. Vier Wochen genügen, 27 Tage nicht. -/
theorem rechtzeitig_beispiele :
    abrechnungsfrist (argKalender .offen) ⟨2026, 12, 31⟩ = .am (Datum.toTag ⟨2027, 6, 30⟩) ∧
    rechtzeitig (argKalender .offen) ⟨2026, 12, 31⟩ ⟨2027, 6, 30⟩ = .ja ∧
    rechtzeitig (argKalender .offen) ⟨2026, 12, 31⟩ ⟨2027, 7, 1⟩ = .nein ∧
    rechtzeitig (argKalender .offen) ⟨2026, 12, 31⟩ ⟨2026, 12, 1⟩ = .offen ∧
    rechtzeitig (argKalender .offen) ⟨2028, 12, 31⟩ ⟨2029, 7, 2⟩ = .ja ∧
    rechtzeitig (argKalender .offen) ⟨2028, 12, 31⟩ ⟨2029, 7, 3⟩ = .nein ∧
    auflageAusreichend 28 = true ∧ auflageAusreichend 27 = false ∧
    zwangsstrafeZulaessig 1000000 = true ∧ zwangsstrafeZulaessig 1000001 = false := by
  decide

/-- Eine Auflage am letzten Tag der Periode ist noch keine nach ihrem Ablauf (offen, nicht verspätet); eine Periode von
    2021 mit Bevorratung bleibt beim Abgrenzen offen. -/
theorem rechtzeitig_und_abgrenzung_grenzen :
    rechtzeitig (argKalender .offen) ⟨2026, 12, 31⟩ ⟨2026, 12, 31⟩ = .offen ∧
    rechnungsabgrenzung ⟨2021, 1, 1⟩ ⟨2021, 12, 31⟩ true .nein = .offen := by decide

/-- Adressaten: Abgeber ja, Verwalter nur für Wohnungseigentümer, Eigentümergemeinschaft nur als Abgeber. -/
theorem adressat_beispiele :
    istAdressat .abgeber false false = true ∧ istAdressat .verwalter true false = false ∧ istAdressat .verwalter false true = true ∧
    istAdressat .eigentuemergemeinschaft true false = true ∧ istAdressat .eigentuemergemeinschaft false true = false := by
  decide

/-! ## Überschüsse, Fehlbeträge, Nachforderung (§ 21) -/

/-- § 21 Abs 3 Satz 2: Maßgeblich für die zwei Monate ist der Tag der Abrechnung, spätestens aber der Tag, an dem
    die Abrechnung hätte gelegt werden müssen (Ende der Frist des § 17 Abs 1), als Tageszahl. `karfreitagFrei`: ob der
    Karfreitag als freier Tag zählt.

    @key p21/abs3/satz3 -/
def massgeblicheAbrechnung (k : Fristkalender) (karfreitagFrei : Bool) (periodenEnde abrechnung : Tag) : Nat :=
  min (Datum.toTag abrechnung) (Regel.zivilrecht.verschiebe k karfreitagFrei (Datum.toTag (Tag.fristende periodenEnde 6)))

/-- § 21 Abs 3 Satz 1: Bis wann ein Überschuss zurückzuerstatten ist (zwei Monate ab der Abrechnung).

    @key p21/abs3/satz1-2 -/
def rueckzahlungBis (k : Fristkalender) (periodenEnde abrechnung : Tag) : Ende :=
  k.auswerten fun frei => Regel.zivilrecht.verschiebe k frei
    (Datum.toTag (Tag.fristende (Datum.ofTag (massgeblicheAbrechnung k frei periodenEnde abrechnung)) 2))

/-- Der maßgebliche Tag liegt nie nach dem Ende der Abrechnungsfrist: Eine verspätete Abrechnung
    verschiebt die Rückerstattung nicht. -/
theorem massgebliche_abrechnung_hoechstens_frist (k : Fristkalender) (frei : Bool) (periodenEnde abrechnung : Tag) :
    massgeblicheAbrechnung k frei periodenEnde abrechnung ≤
      Regel.zivilrecht.verschiebe k frei (Datum.toTag (Tag.fristende periodenEnde 6)) :=
  Nat.min_le_right _ _

/-- Rechtzeitige Abrechnung am 15. April 2027: Rückzahlung bis 15. Juni 2027. Verspätete Abrechnung am 15.
    September 2027: es zählt der 30. Juni, also bis 30. August 2027. -/
theorem rueckzahlung_beispiele :
    rueckzahlungBis (argKalender .offen) ⟨2026, 12, 31⟩ ⟨2027, 4, 15⟩ = .am (Datum.toTag ⟨2027, 6, 15⟩) ∧
    rueckzahlungBis (argKalender .offen) ⟨2026, 12, 31⟩ ⟨2027, 9, 15⟩ = .am (Datum.toTag ⟨2027, 8, 30⟩) := by
  decide

/-- § 21 Abs 5: Der Fehlbetrag ist binnen zwei Monaten ab der (vollständigen) Abrechnung nachzuzahlen.

    @key p21/abs5/satz1-2 -/
def nachzahlungBis (k : Fristkalender) (abrechnung : Tag) : Ende :=
  Regel.zivilrecht.ende k (Datum.toTag (Tag.fristende abrechnung 2))

/-- § 21 Abs 6 und § 25 Abs 4: Die Nachforderung ist binnen einer Ausschlussfrist von einem Jahr nach Ablauf der
    Periode geltend zu machen; ein Verfahren, das sie hemmt (`hemmung`: Anhängigkeit und Abschluss, aus
    `HeizKG.Verfahren.hemmung`), verlängert sie um seine Dauer, soweit es vor dem Ende der Frist anhängig wird; endet die
    Frist auf einem freien Tag, zählt das verschobene Ende (§ 903 ABGB). Ob der erste oder letzte Verfahrenstag mitzählt,
    sagt das Gesetz nicht: Zwischen den beiden Zählungen ist die Antwort `offen`. Vor dem Ablauf der Periode sagt Abs 6
    nichts.

    @key p21/abs6/satz1 -/
def nachforderungInFrist (k : Fristkalender) (periodenEnde geltendGemacht : Tag) (hemmung : Option (Tag × Tag)) : Wertung :=
  let basis := Datum.toTag (Tag.fristende periodenEnde 12)
  let bis (ende dauer : Nat) : Wertung := (Regel.zivilrecht.ende k (ende + dauer)).rechtzeitig (Datum.toTag geltendGemacht)
  let ohne : Wertung := bis basis 0
  let mit (anhaengig abschluss : Tag) : Wertung :=
    let ab := max basis (Datum.toTag anhaengig)
    let dauer := Datum.toTag abschluss - max (Datum.toTag anhaengig) (Datum.toTag periodenEnde + 1)
    let zusatz : Nat := if Datum.toTag periodenEnde < Datum.toTag abschluss then 1 else 0
    match bis ab dauer with
    | .ja => .ja
    | _ => match bis ab (dauer + zusatz) with
      | .nein => .nein
      | _ => .offen
  if Datum.le geltendGemacht periodenEnde then .offen
  else match hemmung with
    | none => ohne
    | some (anhaengig, abschluss) =>
      match (Regel.zivilrecht.ende k basis).rechtzeitig (Datum.toTag anhaengig) with
      | .ja => mit anhaengig abschluss
      | .nein => ohne
      | .offen => if mit anhaengig abschluss = ohne then ohne else .offen

/-- § 21 Abs 4: „ab dem Ablauf der Abrechnungsperiode“: der erste Zinstag ist der Tag nach dem letzten Tag der Periode.

    @key p21/abs4/satz2 -/
def zinsbeginn (periodenEnde : Tag) : Tag := Datum.folgetag periodenEnde

/-- § 21 Abs 4: Der Überschuss ist zu verzinsen, wenn er mehr als 10 vH beträgt (Bezugsgröße `bezug` als
    Parameter, siehe Dateikopf) und die Information nicht fristgerecht übersandt wurde.

    @key p21/abs4/satz1 -/
def verzinsung (ueberschuss bezug : Nat) (informationFristgerecht : Bool) : Bool :=
  bezug * 10 < ueberschuss * 100 && !informationFristgerecht

/-- § 21 Abs 4: Der Zinssatz in Hundertstel Prozent: 6 vH über dem Basiszinssatz (Hundertstel
    Prozent, kann negativ sein). -/
def zinssatz (basiszinssatz : Int) : Int := 600 + basiszinssatz

/-- Nachforderung am 31. Dezember 2027 (Freitag) noch in der Frist (Ende der Periode 31. Dezember 2026), am 1. Jänner
    2028 nicht mehr. Vor dem Ende der Periode sagt Abs 6 nichts. Zinsen bei 11 vH Überschuss und verspäteter Information
    ja, bei genau 10 vH oder bei fristgerechter Information nein. Zinssatz bei Basiszinssatz 3,5 vH: 9,5 vH. -/
theorem fristen_und_zinsen_beispiele :
    nachforderungInFrist (argKalender .offen) ⟨2026, 12, 31⟩ ⟨2027, 12, 31⟩ none = .ja ∧
    nachforderungInFrist (argKalender .offen) ⟨2026, 12, 31⟩ ⟨2028, 1, 1⟩ none = .nein ∧
    nachforderungInFrist (argKalender .offen) ⟨2026, 12, 31⟩ ⟨2026, 12, 31⟩ none = .offen ∧
    verzinsung 1100 10000 false = true ∧ verzinsung 1000 10000 false = false ∧
    verzinsung 1100 10000 true = false ∧ zinssatz 350 = 950 ∧ zinsbeginn ⟨2026, 12, 31⟩ = ⟨2027, 1, 1⟩ ∧
    nachzahlungBis (argKalender .offen) ⟨2027, 6, 30⟩ = .am (Datum.toTag ⟨2027, 8, 30⟩) := by
  decide

/-- Hemmung (§ 25 Abs 4) von 31 Tagen: Die Frist, die ohne Verfahren am 31. Dezember 2027 endet, endet bei einem Verfahren
    vom 1. März bis 1. April 2027 Ende Jänner 2028; zwischen den beiden Zählungen ist die Antwort offen. Ein Verfahren,
    das erst nach dem Fristende anhängig wird, ändert nichts. -/
theorem hemmung_beispiele :
    nachforderungInFrist (argKalender .offen) ⟨2026, 12, 31⟩ ⟨2028, 1, 31⟩ (some (⟨2027, 3, 1⟩, ⟨2027, 4, 1⟩)) = .ja ∧
    nachforderungInFrist (argKalender .offen) ⟨2026, 12, 31⟩ ⟨2028, 2, 1⟩ (some (⟨2027, 3, 1⟩, ⟨2027, 4, 1⟩)) = .offen ∧
    nachforderungInFrist (argKalender .offen) ⟨2026, 12, 31⟩ ⟨2028, 2, 2⟩ (some (⟨2027, 3, 1⟩, ⟨2027, 4, 1⟩)) = .nein ∧
    nachforderungInFrist (argKalender .offen) ⟨2026, 12, 31⟩ ⟨2028, 1, 3⟩ (some (⟨2028, 1, 1⟩, ⟨2028, 2, 1⟩)) = .nein := by
  decide

/-- Grenztage der Hemmung: Ein Verfahren vor Periodenende hemmt erst ab dem Tag danach (90 Tage); eines, das am
    letzten Tag der Frist anhängig wird, hemmt noch; eines, das mit der Periode endet, hemmt nicht. -/
theorem hemmung_grenztage :
    nachforderungInFrist (argKalender .offen) ⟨2026, 12, 31⟩ ⟨2028, 3, 30⟩ (some (⟨2026, 12, 1⟩, ⟨2027, 4, 1⟩)) = .ja ∧
    nachforderungInFrist (argKalender .offen) ⟨2026, 12, 31⟩ ⟨2028, 3, 31⟩ (some (⟨2026, 12, 1⟩, ⟨2027, 4, 1⟩)) = .offen ∧
    nachforderungInFrist (argKalender .offen) ⟨2026, 12, 31⟩ ⟨2028, 2, 1⟩ (some (⟨2027, 12, 31⟩, ⟨2028, 2, 1⟩)) = .ja ∧
    nachforderungInFrist (argKalender .offen) ⟨2026, 12, 31⟩ ⟨2028, 2, 2⟩ (some (⟨2027, 12, 31⟩, ⟨2028, 2, 1⟩)) = .offen ∧
    nachforderungInFrist (argKalender .offen) ⟨2026, 12, 31⟩ ⟨2028, 1, 1⟩ (some (⟨2026, 11, 1⟩, ⟨2026, 12, 31⟩)) = .nein := by
  decide

/-- Periode 2027: Die Frist endet rechnerisch am Sonntag, 31. Dezember 2028, tatsächlich am Dienstag, 2. Jänner 2029.
    Ein Verfahren, das an diesem Tag anhängig wird, hemmt noch; eines vom 3. Jänner nicht. -/
theorem hemmung_verschobenes_ende :
    nachforderungInFrist (argKalender .offen) ⟨2027, 12, 31⟩ ⟨2029, 2, 1⟩ (some (⟨2029, 1, 2⟩, ⟨2029, 2, 1⟩)) = .ja ∧
    nachforderungInFrist (argKalender .offen) ⟨2027, 12, 31⟩ ⟨2029, 2, 1⟩ (some (⟨2029, 1, 3⟩, ⟨2029, 2, 1⟩)) = .nein := by
  decide

/-- Periode bis 26. März 2026: Die Frist endet am Karfreitag, 26. März 2027, oder erst danach (offen). Ein Verfahren ab dem
    29. März lässt offen, ob es noch hemmt: Ändert das die Antwort, ist sie `offen`, sonst nicht. -/
theorem hemmung_karfreitag :
    nachforderungInFrist (argKalender .offen) ⟨2026, 3, 26⟩ ⟨2027, 5, 1⟩ (some (⟨2027, 3, 29⟩, ⟨2027, 6, 1⟩)) = .offen ∧
    nachforderungInFrist (argKalender .offen) ⟨2026, 3, 26⟩ ⟨2027, 3, 1⟩ (some (⟨2027, 3, 29⟩, ⟨2027, 6, 1⟩)) = .ja := by
  decide

/-- Beispiel aus Issue #61 mit beiden Bezugsgrößen nebeneinander. Vorauszahlungen 1700, Abrechnungssumme 1469,
    Überschuss 231: Bezug auf die Vorauszahlungen (13,6 vH) und auf die Abrechnungssumme (15,7 vH) ergeben beide
    Zinsen. Anders bei Vorauszahlungen 1000, Abrechnung 905, Überschuss 95: Bezug auf die Vorauszahlungen (9,5 vH)
    keine Zinsen, Bezug auf die Abrechnungssumme (10,5 vH) Zinsen. Die Bezugsgröße kann also entscheiden;
    das Modell nimmt die Vorauszahlungen an (keine Entscheidung gefunden). -/
theorem bezugsgroesse_beispiele :
    verzinsung 231 1700 false = true ∧ verzinsung 231 1469 false = true ∧
    verzinsung 95 1000 false = false ∧ verzinsung 95 905 false = true := by
  decide

/-- Knapp über 10 vH wird verzinst. -/
theorem verzinsung_knapp : verzinsung 101 1000 false = true ∧ verzinsung 100 1000 false = false := by decide

/-! ## Berichtigung (§ 22 Abs 3) -/

/-- Der Unterschied zweier Beträge. -/
def abstand (a b : Nat) : Nat := if a ≤ b then b - a else a - b

/-- § 22 Abs 3: Die Berichtigung darf bis zur nächsten Abrechnung warten, wenn für keinen Abnehmer die
    Abweichung mehr als 5 vH des abgerechneten Betrags beträgt. Je Abnehmer (abgerechnet, berichtigt).

    @key p22/abs3/satz1 -/
def berichtigungAufschiebbar (abnehmer : List (Nat × Nat)) : Bool :=
  abnehmer.all fun (alt, neu) => 100 * abstand alt neu ≤ 5 * alt

/-- Ohne Abweichung darf immer aufgeschoben werden. -/
theorem berichtigung_ohne_abweichung (l : List Nat) :
    berichtigungAufschiebbar (l.map fun a => (a, a)) = true := by
  induction l with
  | nil => rfl
  | cons a r ih =>
    simp only [List.map_cons, berichtigungAufschiebbar, List.all_cons, Bool.and_eq_true] at ih ⊢
    refine ⟨?_, ih⟩
    simp [abstand]

/-- Genau 5 vH (100 Euro von 2 000 Euro) dürfen warten, 6 vH nicht; ein einziger Abnehmer über 5 vH
    verhindert das Aufschieben für alle. -/
theorem berichtigung_beispiele :
    berichtigungAufschiebbar [(200000, 210000)] = true ∧ berichtigungAufschiebbar [(200000, 212000)] = false ∧
    berichtigungAufschiebbar [(200000, 190000), (100000, 100000)] = true ∧
    berichtigungAufschiebbar [(200000, 200000), (100000, 106000)] = false := by
  decide

/-- Knapp über 5 vH darf die Berichtigung nicht warten. -/
theorem berichtigung_knapp : berichtigungAufschiebbar [(200000, 210100)] = false := by decide

/-! ## Abnehmerwechsel (§ 23 Abs 5) -/

/-- § 23 Abs 5 Satz 3: Ohne Zwischenermittlung werden Kosten „nach gleich hohen monatlichen Anteilen“
    aufgeteilt: `monate` von `periodenMonate` Monaten (abgerundet auf Cent).

    @key p23/abs5/satz3 -/
def monatsanteil (betrag monate periodenMonate : Nat) : Nat := betrag * monate / periodenMonate

/-- Der scheidende Abnehmer trägt `monate` Monate, der neue den Rest der Periode. Zusammen wird nie
    mehr als der Betrag verteilt. -/
theorem wechselanteile_summe_le (betrag monate periode : Nat) (h : monate ≤ periode) :
    monatsanteil betrag monate periode + monatsanteil betrag (periode - monate) periode ≤ betrag := by
  unfold monatsanteil
  have h1 : betrag * monate / periode + betrag * (periode - monate) / periode
      ≤ (betrag * monate + betrag * (periode - monate)) / periode := Nat.div_add_div_le_add_div ..
  have h2 : betrag * monate + betrag * (periode - monate) = betrag * periode := by
    rw [← Nat.mul_add]
    congr 1
    omega
  rw [h2] at h1
  rcases Nat.eq_zero_or_pos periode with hp | hp
  · subst hp; simp
  · rw [Nat.mul_div_cancel _ hp] at h1
    exact h1

/-- Wechsel nach 5 von 12 Monaten bei 1 200 Euro Kosten: 500 Euro und 700 Euro. Bei 1 000 Euro und 5 von
    12 Monaten: 416,66 Euro und 583,33 Euro (ein Cent bleibt unverteilt). -/
theorem wechsel_beispiele :
    monatsanteil 120000 5 12 = 50000 ∧ monatsanteil 120000 7 12 = 70000 ∧
    monatsanteil 100000 5 12 = 41666 ∧ monatsanteil 100000 7 12 = 58333 := by
  decide

/-! ## Genehmigung (§ 24) -/

/-- Ergebnis der Prüfung nach § 24. -/
inductive Genehmigung where
  /-- Keine rechtzeitigen schriftlich begründeten Einwendungen: die Abrechnung gilt als genehmigt. -/
  | genehmigt
  /-- Rechtzeitige, schriftlich begründete Einwendungen: keine Genehmigung. -/
  | nichtGenehmigt
  /-- Die Abrechnung wurde nicht gehörig gelegt: § 24 setzt eine „gehörig gelegte“ Abrechnung voraus. -/
  | nichtGehoerigGelegt
  /-- Die sechs Monate laufen am Stichtag noch: Einwendungen sind noch möglich. -/
  | nochOffen
  /-- Das Fristende hängt vom Karfreitag ab. -/
  | offen
  deriving DecidableEq, Repr

/-- § 24: das Ende der sechs Monate ab Rechnungslegung. -/
def einwendungsfrist (k : Fristkalender) (rechnungslegung : Tag) : Ende :=
  Regel.zivilrecht.ende k (Datum.toTag (Tag.fristende rechnungslegung 6))

/-- § 24: `einwendung` ist der Tag der Einwendung (falls erhoben), `schriftlichBegruendet` die Form;
    `rechnungslegung` der Tag der Rechnungslegung (Beginn der Auflagefrist), `stichtag` der Tag, nach dem gefragt wird.
    Ohne wirksame Einwendung gilt die Abrechnung erst nach dem Ende der sechs Monate als genehmigt, vorher ist noch
    offen. Das Fristende auf einem freien Tag rückt.

    @key p24/t1 -/
def genehmigung (k : Fristkalender) (gehoerigGelegt : Bool) (rechnungslegung : Tag) (einwendung : Option Tag)
    (schriftlichBegruendet : Bool) (stichtag : Tag) : Genehmigung :=
  let ohneEinwendung : Genehmigung :=
    match (einwendungsfrist k rechnungslegung).rechtzeitig (Datum.toTag stichtag) with
    | .ja => .nochOffen
    | .nein => .genehmigt
    | .offen => .offen
  if !gehoerigGelegt then .nichtGehoerigGelegt
  else match einwendung with
    | none => ohneEinwendung
    | some t =>
      if !schriftlichBegruendet || !Datum.le rechnungslegung t then ohneEinwendung
      else match (einwendungsfrist k rechnungslegung).rechtzeitig (Datum.toTag t) with
        | .ja => .nichtGenehmigt
        | .nein => ohneEinwendung
        | .offen => .offen

/-- Rechnungslegung am 30. Juni 2027: Einwendung am 30. Dezember 2027 wahrt, am 31. Dezember nicht (sechs Monate sind
    der 30. Dezember); ohne Begründung nicht; ohne Einwendung gilt die Abrechnung nach dem Ende der Frist als genehmigt,
    am letzten Tag ist noch offen; nicht gehörig gelegte Abrechnung wird nicht genehmigt. Bei Rechnungslegung am
    15. Juli 2027 ist der 15. Jänner 2028 ein Samstag: Die Frist endet am Montag, 17. Jänner. -/
theorem genehmigung_beispiele :
    genehmigung (argKalender .offen) true ⟨2027, 6, 30⟩ (some ⟨2027, 12, 30⟩) true ⟨2028, 2, 1⟩ = .nichtGenehmigt ∧
    genehmigung (argKalender .offen) true ⟨2027, 6, 30⟩ (some ⟨2027, 12, 31⟩) true ⟨2028, 2, 1⟩ = .genehmigt ∧
    genehmigung (argKalender .offen) true ⟨2027, 6, 30⟩ (some ⟨2027, 12, 30⟩) false ⟨2028, 2, 1⟩ = .genehmigt ∧
    genehmigung (argKalender .offen) true ⟨2027, 6, 30⟩ (some ⟨2027, 6, 29⟩) true ⟨2028, 2, 1⟩ = .genehmigt ∧
    genehmigung (argKalender .offen) true ⟨2027, 6, 30⟩ none true ⟨2027, 12, 30⟩ = .nochOffen ∧
    genehmigung (argKalender .offen) true ⟨2027, 6, 30⟩ none true ⟨2027, 12, 31⟩ = .genehmigt ∧
    genehmigung (argKalender .offen) true ⟨2027, 6, 30⟩ (some ⟨2027, 7, 1⟩) false ⟨2027, 7, 2⟩ = .nochOffen ∧
    genehmigung (argKalender .offen) false ⟨2027, 6, 30⟩ none true ⟨2028, 2, 1⟩ = .nichtGehoerigGelegt ∧
    genehmigung (argKalender .offen) true ⟨2027, 7, 15⟩ (some ⟨2028, 1, 17⟩) true ⟨2028, 2, 1⟩ = .nichtGenehmigt ∧
    genehmigung (argKalender .offen) true ⟨2027, 7, 15⟩ (some ⟨2028, 1, 18⟩) true ⟨2028, 2, 1⟩ = .genehmigt := by
  decide

/-- Wer rechtzeitig und schriftlich begründet einwendet, verhindert die Genehmigung. -/
theorem rechtzeitige_einwendung_verhindert (k : Fristkalender) (r t s : Tag) (hr : Datum.le r t = true)
    (h : (einwendungsfrist k r).rechtzeitig (Datum.toTag t) = .ja) :
    genehmigung k true r (some t) true s = .nichtGenehmigt := by
  simp [genehmigung, hr, h]

end AustrianLawLean.HeizKG.Abrechnung
