import AustrianLawLean.BAO.Fristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Datenschutzrechte im Abgabenverfahren und Videokonferenz (§§ 48e bis 48j BAO)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0. BAO § 48e (`NOR40271075`), § 48f (`NOR40271076`), § 48g (`NOR40271077`),
§ 48h (`NOR40271078`), § 48i (`NOR40271079`), § 48j (`NOR40271080`), Gesetzesnummer `10003940`. §§ 48e bis 48i galten zuerst seit 25. Mai 2018
(§ 323 Abs 53), § 48j seit 1. Juli 2022 (§ 323 Abs 73).

Zitate:
* **§ 48e Abs 1 Z 1 Satz 1:** „die ordnungsgemäße Erfüllung der Aufgaben der Abgabenbehörde oder ein Finanzstrafverfahren oder ein
  abgabenrechtliches Verwaltungsstrafverfahren gefährdet wären und das Interesse an der Nichterteilung der Information die Interessen der
  betroffenen Person überwiegt,“
* **§ 48e Abs 2:** „Fällt der Grund für die Nichterteilung der Information weg, ist die Erteilung der Information ohne unnötigen Aufschub
  nachzuholen, sofern das nicht unmöglich oder mit einem unverhältnismäßigen Aufwand verbunden ist.“
* **§ 48f Abs 2 Satz 1:** „Soweit personenbezogene Daten in einem Akt enthalten sind, besteht für die betroffene Person das Recht auf Auskunft
  gemäß Art. 15 DSGVO ausschließlich nach Maßgabe der §§ 90 und 90a.“
* **§ 48g Abs 3:** „Wird die Richtigkeit personenbezogener Daten bestritten und lässt sich bei der Überprüfung der Richtigkeit durch die
  Abgabenbehörde weder die Richtigkeit noch die Unrichtigkeit der personenbezogenen Daten feststellen, besteht ab diesem Zeitpunkt für die
  betroffene Person kein Recht mehr auf Einschränkung der Verarbeitung gemäß Art. 18 Abs. 1 lit. a DSGVO.“
* **§ 48i:** „Sofern gesetzlich nicht ausdrücklich anderes angeordnet ist, sind Protokolldaten über tatsächlich durchgeführte
  Verarbeitungsvorgänge, wie insbesondere Änderungen, Abfragen und Übermittlungen, zumindest drei Jahre lang aufzubewahren.“
* **§ 48j Abs 1:** „Mündliche Verhandlungen, Erörterungstermine, Vernehmungen, (Schluss-)Besprechungen, Nachschauen, Außenprüfungen,
  Augenscheine und sonstige Beweisaufnahmen können unter Verwendung geeigneter technischer Einrichtungen zur Wort- und Bildübertragung
  durchgeführt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **VfGH E3249/2016** (`ECLI:AT:VFGH:2017:E3249.2016`, 12. Dezember 2017): Die Weigerung, Papierakten beim Finanzamt zu löschen oder
  zu vernichten, hat Art 8 EMRK verletzt. Zur Löschung von Akten rechnet das Modul nichts; die Auskunft nach § 48f ist davon nicht
  berührt. Gelesen ist der Rechtssatz.

Suche beim VfGH zu § 48a: außer E3249/2016 und UA16/2024 nur UA2/2015. VwGH zu §§ 48e bis 48j nicht abgefragt. Justiz: null
Rechtssätze unter „BAO §48e“ bis „§48j“.

## Befunde

* **Befund:** Aus einem Akt gibt es die Auskunft nur über die Akteneinsicht (`bao_auskunft_aus_akt`).
* **Befund:** Wer beim Auskunftsverfahren nicht mitwirkt, bekommt keine Auskunft, soweit die Mitwirkung fehlt
  (`bao_auskunft_mitwirkung`).

**Annahmen:** §§ 48e bis 48i gelten seit 25. Mai 2018, § 48j seit 1. Juli 2022; für frühere Tage antwortet das Modell nicht.
‚Gefährdet‘, ‚überwiegt‘, ‚unverhältnismäßig‘ und ‚zumutbar‘ sind Wertungen. Die drei Jahre der Protokolldaten sind eine
Mindestdauer, ein bloßer Zeitablauf ohne Verschiebung auf einen Werktag (Lesart).

## Nicht modelliert

* Die weiteren Ausnahmen der Art 13 Abs 4 und 14 Abs 5 DSGVO und die Rechtsbehelfe nach der DSGVO und dem DSG.

## Stellen

@nicht-modelliert p48f/abs2/satz2: Verfahren der Einsicht nach diesem Bundesgesetz: Verweis auf § 90.
@nicht-modelliert p48g/abs1/satz2: Die Berichtigung folgt den Abgabenvorschriften: Verweis.
@nicht-modelliert p48j/abs3/satz1: Bei Videodurchführung genügt die Unterschrift des Leiters: eine Voraussetzung ohne Rechnung.
@nicht-modelliert p48j/abs3/satz2: Mitschnitt statt Tonträger nach § 87 Abs 6: Verweis.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 48e bis 48j BAO | `bao_auskunft_aus_akt`, `bao_protokolldaten`, `bao_video_teilnahme`

namespace AustrianLawLean.BAO.Datenschutz48e

open AustrianLawLean.AVG.Fristen (Tag)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.BAO.Fristen (Frist rohEnde)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Liegt der Tag vor dem 25. Mai 2018, gab es die §§ 48e bis 48i noch nicht (§ 323 Abs 53). -/
def vorDsgvo (tag : Datum) : Bool := Datum.lt tag ⟨2018, 5, 25⟩

/-! ## Informationspflicht (§ 48e) -/

/-- Die Gründe, aus denen die Information unterbleibt (§ 48e Abs 1). -/
structure Gruende where
  /-- Z 1: Aufgabenerfüllung oder Straf- und Verwaltungsstrafverfahren gefährdet (lit a bis c: Beeinträchtigung, Risikomanagement,
      Prüfungsmaßnahmen). -/
  gefaehrdet : Wertung
  /-- Z 1: Das Interesse an der Nichterteilung überwiegt die Interessen der betroffenen Person. -/
  ueberwiegt : Wertung
  /-- Z 2: öffentliche Sicherheit oder Ordnung gefährdet. -/
  sicherheit : Wertung
  /-- Z 3: zivilrechtliche Ansprüche des Rechtsträgers beeinträchtigt und keine zivilrechtliche Informationspflicht. -/
  zivilansprueche : Wertung
  /-- Z 4: Offenbarungszweck (Verfahren, gesetzliche Pflicht, zwingendes öffentliches Interesse) vereitelt oder beeinträchtigt. -/
  offenbarungszweck : Wertung
  /-- Z 5: gesetzliche Verschwiegenheit verletzt. -/
  verschwiegenheit : Wertung
  /-- Z 6: überwiegende berechtigte Interessen Dritter geschädigt. -/
  dritte : Wertung

/-- § 48e Abs 1: Entfällt die Information nach der BAO (neben den Ausnahmen der DSGVO)? Die Ziffern stehen mit ‚oder‘ nebeneinander,
    innerhalb der Z 1 braucht es Gefährdung und Überwiegen.
    @key p48e/abs1/satz1, p48e/abs1/z1, p48e/abs1/z2, p48e/abs1/z3, p48e/abs1/z4, p48e/abs1/z5, p48e/abs1/z6 -/
def informationEntfaellt (tag : Datum) (g : Gruende) : Option Wertung :=
  if vorDsgvo tag then none
  else some (Wertung.oder (Wertung.und g.gefaehrdet g.ueberwiegt)
    (Wertung.oder g.sicherheit (Wertung.oder g.zivilansprueche
      (Wertung.oder g.offenbarungszweck (Wertung.oder g.verschwiegenheit g.dritte)))))

/-- Kein Grund (Beispiel). -/
def musterGruende : Gruende := ⟨.nein, .nein, .nein, .nein, .nein, .nein, .nein⟩

theorem bao_information_gruende :
    informationEntfaellt ⟨2026, 3, 1⟩ musterGruende = some .nein ∧
    informationEntfaellt ⟨2026, 3, 1⟩ { musterGruende with gefaehrdet := .ja } = some .nein ∧
    informationEntfaellt ⟨2026, 3, 1⟩ { musterGruende with gefaehrdet := .ja, ueberwiegt := .ja } = some .ja ∧
    informationEntfaellt ⟨2026, 3, 1⟩ { musterGruende with sicherheit := .ja } = some .ja ∧
    informationEntfaellt ⟨2026, 3, 1⟩ { musterGruende with zivilansprueche := .ja } = some .ja ∧
    informationEntfaellt ⟨2026, 3, 1⟩ { musterGruende with offenbarungszweck := .ja } = some .ja ∧
    informationEntfaellt ⟨2026, 3, 1⟩ { musterGruende with verschwiegenheit := .ja } = some .ja ∧
    informationEntfaellt ⟨2018, 5, 25⟩ { musterGruende with dritte := .ja } = some .ja ∧
    informationEntfaellt ⟨2018, 5, 24⟩ { musterGruende with dritte := .ja } = none ∧
    informationEntfaellt ⟨2026, 3, 1⟩ { musterGruende with dritte := .offen } = some .offen := by decide

/-- § 48e Abs 2: Ist der Grund weggefallen, muss die Information nachgeholt werden, außer das ist unmöglich oder unverhältnismäßig.
    @key p48e/abs2 -/
def nachholen (tag : Datum) (grundWeggefallen unmoeglich : Bool) (unverhaeltnismaessig : Wertung) : Option Wertung :=
  if vorDsgvo tag then none
  else some (if !grundWeggefallen || unmoeglich then .nein else Wertung.nicht unverhaeltnismaessig)

theorem bao_information_nachholen :
    nachholen ⟨2026, 3, 1⟩ true false .nein = some .ja ∧ nachholen ⟨2026, 3, 1⟩ true false .ja = some .nein ∧
    nachholen ⟨2026, 3, 1⟩ true true .nein = some .nein ∧ nachholen ⟨2026, 3, 1⟩ false false .nein = some .nein ∧
    nachholen ⟨2018, 5, 25⟩ true false .offen = some .offen ∧ nachholen ⟨2018, 5, 24⟩ true false .nein = none := by decide

/-! ## Auskunft (§§ 48f, 48h) -/

/-- Auf welchem Weg die Auskunft zu haben ist. -/
inductive Auskunftsweg where
  /-- Keine Auskunft, soweit ein Grund nach § 48e Abs 1 vorliegt. -/
  | keine
  /-- Keine Auskunft, weil die Mitwirkung nach Abs 3 fehlt. -/
  | mitwirkungFehlt
  /-- Nur über die Akteneinsicht (§§ 90, 90a). -/
  | akteneinsicht
  /-- Auskunft nach Art 15 DSGVO. -/
  | dsgvo
  /-- Offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 48f Abs 1 bis 3: `grund` das Ergebnis aus § 48e Abs 1; `mitgewirkt`: die betroffene Person hat im zumutbaren Ausmaß mitgewirkt
    (insbesondere präzisiert); `imAkt`: die Daten stehen in einem Akt.
    @key p48f/abs1/satz1, p48f/abs1/z1, p48f/abs1/z2, p48f/abs2/satz1, p48f/abs3/satz1, p48f/abs3/satz2 -/
def auskunft (tag : Datum) (grund : Wertung) (mitgewirkt imAkt : Bool) : Option Auskunftsweg :=
  if vorDsgvo tag then none
  else some (if grund = .ja then .keine
    else if !mitgewirkt then .mitwirkungFehlt
    else if grund = .offen then .offen
    else if imAkt then .akteneinsicht else .dsgvo)

theorem bao_auskunft_aus_akt :
    auskunft ⟨2026, 3, 1⟩ .nein true true = some .akteneinsicht ∧ auskunft ⟨2026, 3, 1⟩ .nein true false = some .dsgvo ∧
    auskunft ⟨2026, 3, 1⟩ .ja true true = some .keine ∧ auskunft ⟨2026, 3, 1⟩ .offen true true = some .offen ∧
    auskunft ⟨2018, 5, 25⟩ .nein true true = some .akteneinsicht ∧ auskunft ⟨2018, 5, 24⟩ .nein true true = none := by decide

theorem bao_auskunft_mitwirkung :
    auskunft ⟨2026, 3, 1⟩ .nein false false = some .mitwirkungFehlt ∧
    auskunft ⟨2026, 3, 1⟩ .nein false true = some .mitwirkungFehlt ∧
    auskunft ⟨2026, 3, 1⟩ .offen false true = some .mitwirkungFehlt ∧ auskunft ⟨2026, 3, 1⟩ .ja false true = some .keine := by decide

/-- § 48f Abs 4: Die Begründung der Unterrichtung unterbleibt, soweit sie den Zweck der Nichterteilung (nach Abs 1 Z 1) vereitelt.
    @key p48f/abs4 -/
def begruendungUnterbleibt (tag : Datum) (verweigertNachZiffer1 begruendungSchadet : Bool) : Option Bool :=
  if vorDsgvo tag then none else some (verweigertNachZiffer1 && begruendungSchadet)

/-- § 48h: §§ 48e bis 48g gelten auch für Verantwortliche, denen abgabenrechtliche Aufgaben übertragen sind.
    @key p48h -/
def regelnGelten (tag : Datum) (abgabenbehoerde verantwortlicher aufgabenUebertragen : Bool) : Option Bool :=
  if vorDsgvo tag then none else some (abgabenbehoerde || (verantwortlicher && aufgabenUebertragen))

theorem bao_begruendung_und_dritte :
    begruendungUnterbleibt ⟨2026, 3, 1⟩ true true = some true ∧ begruendungUnterbleibt ⟨2026, 3, 1⟩ true false = some false ∧
    begruendungUnterbleibt ⟨2026, 3, 1⟩ false true = some false ∧ regelnGelten ⟨2026, 3, 1⟩ true false false = some true ∧
    regelnGelten ⟨2026, 3, 1⟩ false true true = some true ∧ regelnGelten ⟨2026, 3, 1⟩ false true false = some false ∧
    regelnGelten ⟨2018, 5, 25⟩ false false true = some false := by decide

/-! ## Berichtigung (§ 48g) -/

/-- Wie eine Berichtigung zu geschehen hat. -/
inductive Berichtigung where
  /-- Nur nach den Vorschriften für den Bescheid usw. (Abs 1), soweit dort vorgesehen. -/
  | nachAbgabenvorschrift
  /-- Ergänzender Vermerk (Abs 2 Satz 1). -/
  | vermerk
  /-- Die Berichtigung ist unmöglich: Das wird vermerkt (Abs 2 Satz 2). -/
  | vermerkUnmoeglich
  /-- Änderung der Daten selbst. -/
  | aendern
  deriving DecidableEq, Repr

/-- § 48g Abs 1 und 2: `inErledigung`: die Daten stehen in einem Bescheid, Beschluss, Erkenntnis oder einer Selbstberechnung;
    `dokumentationszweck`: eine nachträgliche Änderung ist mit dem Dokumentationszweck unvereinbar (und nichts anderes bestimmt).
    @key p48g/abs1/satz1, p48g/abs2/satz1, p48g/abs2/satz2 -/
def berichtigung (tag : Datum) (inErledigung dokumentationszweck moeglich : Bool) : Option Berichtigung :=
  if vorDsgvo tag then none
  else some (if inErledigung then .nachAbgabenvorschrift
    else if !moeglich then .vermerkUnmoeglich
    else if dokumentationszweck then .vermerk else .aendern)

/-- § 48g Abs 3: Endet das Recht auf Einschränkung nach Art 18 Abs 1 lit a DSGVO? `some false`: es besteht nicht mehr. `weder`:
    Weder Richtigkeit noch Unrichtigkeit lässt sich bei der Überprüfung feststellen. `none`: § 48g Abs 3 nimmt das Recht nicht (ob
    es besteht, richtet sich nach der DSGVO), oder der Tag liegt vor dem 25. Mai 2018.
    @key p48g/abs3 -/
def einschraenkungsrechtNach48g (tag : Datum) (bestritten weder : Bool) : Option Bool :=
  if vorDsgvo tag then none else if bestritten && weder then some false else none

theorem bao_berichtigung :
    berichtigung ⟨2026, 3, 1⟩ true true true = some .nachAbgabenvorschrift ∧
    berichtigung ⟨2026, 3, 1⟩ false true true = some .vermerk ∧ berichtigung ⟨2026, 3, 1⟩ false false true = some .aendern ∧
    berichtigung ⟨2026, 3, 1⟩ false false false = some .vermerkUnmoeglich ∧ berichtigung ⟨2018, 5, 24⟩ false false true = none ∧
    begruendungUnterbleibt ⟨2018, 5, 24⟩ true true = none ∧ regelnGelten ⟨2018, 5, 24⟩ true false false = none ∧
    einschraenkungsrechtNach48g ⟨2026, 3, 1⟩ true true = some false ∧ einschraenkungsrechtNach48g ⟨2026, 3, 1⟩ true false = none ∧
    einschraenkungsrechtNach48g ⟨2026, 3, 1⟩ false true = none ∧ einschraenkungsrechtNach48g ⟨2018, 5, 25⟩ true true = some false ∧
    einschraenkungsrechtNach48g ⟨2018, 5, 24⟩ true true = none := by decide

/-! ## Protokolldaten (§ 48i) -/

/-- § 48i: Ist die Mindestdauer der Aufbewahrung am `loeschtag` vorbei? Drei Jahre ab dem Verarbeitungsvorgang. `some true` heißt nur:
    § 48i hindert das Löschen nicht mehr; eine Erlaubnis gibt die Bestimmung nicht. `none`: gesetzlich ist etwas anderes angeordnet,
    oder der Tag liegt vor dem 25. Mai 2018.
    @key p48i -/
def aufbewahrungNach48iBeendet (vorgang loeschtag : Datum) (andersAngeordnet : Bool) : Option Bool :=
  if andersAngeordnet || vorDsgvo loeschtag then none else some (decide (rohEnde (.jahre 3) vorgang < loeschtag.toTag))

theorem bao_protokolldaten :
    aufbewahrungNach48iBeendet ⟨2023, 3, 1⟩ ⟨2026, 3, 1⟩ false = some false ∧
    aufbewahrungNach48iBeendet ⟨2023, 3, 1⟩ ⟨2026, 3, 2⟩ false = some true ∧
    aufbewahrungNach48iBeendet ⟨2023, 3, 1⟩ ⟨2026, 3, 2⟩ true = none ∧
    aufbewahrungNach48iBeendet ⟨2015, 3, 1⟩ ⟨2018, 5, 24⟩ false = none ∧
    aufbewahrungNach48iBeendet ⟨2015, 3, 1⟩ ⟨2018, 5, 25⟩ false = some true := by decide

/-! ## Video (§ 48j) -/

/-- Was eine Partei ohne technische Einrichtung erreichen kann. -/
inductive Teilnahme where
  /-- Teilnahme über Video. -/
  | video
  /-- Antrag, von der Videoschaltung abzusehen (ohne Zusage). -/
  | antragAufAbsehen
  /-- Amtshandlung in Abwesenheit mit sonstiger Gelegenheit, ihre Rechte auszuüben. -/
  | abwesendAndereGelegenheit
  deriving DecidableEq, Repr

/-- § 48j Abs 1 und 2: Bei Videodurchführung (kann) ist Gelegenheit zur Teilnahme zu geben; ohne Gerät kann die Partei das Absehen
    beantragen, sonst findet die Amtshandlung in ihrer Abwesenheit statt, mit anderer Gelegenheit zur Mitwirkung. `none`: vor dem
    1. Juli 2022 gab es § 48j nicht (§ 323 Abs 73).
    @key p48j/abs1, p48j/abs2/satz1, p48j/abs2/satz2, p48j/abs2/satz3 -/
def teilnahme (tag : Datum) (geraetVorhanden antragGestellt : Bool) : Option Teilnahme :=
  if Datum.lt tag ⟨2022, 7, 1⟩ then none
  else some (if geraetVorhanden then .video else if antragGestellt then .antragAufAbsehen else .abwesendAndereGelegenheit)

theorem bao_video_teilnahme :
    teilnahme ⟨2026, 3, 1⟩ true false = some .video ∧ teilnahme ⟨2026, 3, 1⟩ true true = some .video ∧
    teilnahme ⟨2026, 3, 1⟩ false true = some .antragAufAbsehen ∧
    teilnahme ⟨2022, 7, 1⟩ false false = some .abwesendAndereGelegenheit ∧ teilnahme ⟨2022, 6, 30⟩ true false = none := by decide

end AustrianLawLean.BAO.Datenschutz48e
