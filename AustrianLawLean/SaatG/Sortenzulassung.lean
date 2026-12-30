import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ARG.Feiertage
import AustrianLawLean.Grundlagen.Fristende

/-!
# Saatgutgesetz 1997: Dauer, Verlängerung und Ende der Sortenzulassung, Einwendungen (§§ 55, 59, 60)

RIS, Saatgutgesetz 1997 (Gesetzesnummer `10011033`), geltende Fassung am 30. Dezember 2026.

## Geltungsbeginn

Das Gesetz tritt am 1. Juli 1997 in Kraft (§ 80 Abs 1).

Fassung: § 59 (`NOR12140879`), Saatgutgesetz 1997 (Gesetzesnummer `10011033`), seit 1. Juli 1997 unverändert.

Fassung: § 60 (`NOR40033481`), Saatgutgesetz 1997 (Gesetzesnummer `10011033`), seit 20. Juli 2002. Die Fassungen 2000 und
1997 sind gelesen (Abs 3: 2000 „zwei Jahre“, 1997 „ein Jahr“); das Modell rechnet nur ab 20. Juli 2002, jeder Stichtag davor gibt `offen`.

Fassung: § 55 (`NOR40033476`), Saatgutgesetz 1997 (Gesetzesnummer `10011033`), seit 20. Juli 2002. Die Fassung 1997 ist
gelesen: derselbe Fristwortlaut, nur die Behörde heißt Sortenzulassungsbehörde; gleiche Regel wie bei § 60.

Übergangsrecht: §§ 74 bis 76 (Übergang, darunter die nach dem Pflanzenzuchtgesetz und dem Saatgutgesetz 1937
zugelassenen Sorten) sind nicht gelesen. `endeOhneVerlaengerung` gibt für Zulassungsjahre vor 1998 `none` aus. § 80 Abs 3
betrifft den Strafrahmen des § 71 (`SaatG/Strafen.lean`).

Frühjahr 2020: Berührt die Einwendungsfrist des § 55 die Zeit vom 22. März bis 30. April 2020, ist der Ausgang nach dem
rechnerischen Ende `offen` (`einwendungAusgang`). Ob § 1 (Unterbrechung) oder § 2 (Nichteinrechnung) COVID-19-VwBG diese
Frist erfasst, ist nicht geprüft. Für den Antrag nach § 60 Abs 3 ändert sich nichts: das Fristende ist ein 31. Dezember.

## Was der Text sagt und Annahmen

Ein Fristende auf einem Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember: Der Text des Saatgutgesetzes regelt
die Verschiebung nicht. Ob § 33 Abs 2 AVG gilt, ist nicht entschieden. Bei einer Frist, die vor dem Ereignis zählt
(Antrag „spätestens zwei Jahre vor Ablauf“), gilt nur der frühere Werktag als sicher rechtzeitig, bis zum nächsten Werktag
ist der Ausgang `offen`. Bei einer Frist nach dem Ereignis (Einwendung) ist er bis zum nächsten Werktag `offen`. Der
24. Dezember gilt hier in allen Jahren als frei (§ 33 Abs 2 AVG nennt ihn erst seit März 2013; das macht nur das `offen`
breiter).

Der Eingang zählt: Ob eine rechtzeitige Aufgabe zur Post genügt (§ 33 Abs 3 AVG), ist bei §§ 55 und 60 nicht geprüft.

Zählweise der Einwendungsfrist (§ 55 Abs 1, „innerhalb von drei Monaten nach Veröffentlichung“): Annahme, dass der
Tag der Veröffentlichung nicht mitzählt und das Ende der Tag im dritten Monat danach ist (`Datum.plusMonate`; fehlt
der Tag, der letzte des Monats; § 32 Abs 2 AVG als Lesart).

## Nicht modelliert

* § 60 Abs 1 Z 1 und Z 2 (Voraussetzungen der Verlängerung: unterscheidbar, homogen, beständig; Anbau- und Marktbedeutung)
  und § 60 Abs 2 (Erbkomponenten): Sie werden unterstellt, nicht geprüft.
* § 60 Abs 4 („Die Sortenzulassung gilt bis zur rechtskräftigen Erledigung des Antrages weiter.“): nicht modelliert; er
  verschiebt den Ablauf über das Datum des § 59 Abs 1 hinaus.
* §§ 55, 60: der Postlauf (§ 33 Abs 3 AVG); §§ 74 bis 76 (Übergang).
* § 61, § 62, § 64 (Aufhebung der Bezeichnung und der Zulassung): nur der Erlöschensgrund „Aufhebung von Amts wegen“ in
  `letzteAbgabe`, ohne Frist.
* Die Fassungen von § 55 und § 60 vor 20. Juli 2002 sind gelesen, aber nicht modelliert.

## Befunde

* Das Ende zählt nach Kalenderjahren, nicht nach dem Tag der Zulassung (Lesart des § 59 Abs 1; Beispiel
  `endeOhneVerlaengerung_zehn_jahre`).
* Lesart: Die rückwärts gezählte Antragsfrist wird an einem Sonntag nicht still auf den Werktag davor oder danach gelegt;
  dazwischen ist der Ausgang `offen` (Beispiel `antragsfrist_zwei_jahre`).

## Rechtsprechung

Norm- und Wortsuche im RIS am 30. Dezember 2026 (Justiz, VwGH, VfGH, BVwG, LVwG): keine Entscheidung gefunden, die
§ 55, § 59 oder § 60 Saatgutgesetz 1997 auslegt. BVwG 29. 1. 2018, W147 2147175-1 (ECLI:AT:BVWG:2018:W147.2147175.1.00),
gibt den Wortlaut in einer Sache über eine Sortenzulassung (§§ 46 ff) wieder. Materialien wurden nicht gelesen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 55 Abs 1, § 59 Abs 1 bis 3, § 60 Abs 1 (Höchstdauer) und 3 Saatgutgesetz 1997 | `endeOhneVerlaengerung_zehn_jahre`, `antragsfrist_zwei_jahre`, `verlaengerung_hoechstens_zehn`, `letzteAbgabe_ausser_aufhebung_grenze`, `einwendung_drei_monate_ausgang`, `einwendung_covid_2020`

namespace AustrianLawLean.SaatG.Sortenzulassung

open AustrianLawLean.Grundlagen

/-- Beginn der Fassung von § 55 und § 60 (20. Juli 2002). -/
def fassungBeginn : Datum := ⟨2002, 7, 20⟩

/-- Kein Werktag im Sinn des § 33 Abs 2 AVG (Lesart, siehe Kopf): Samstag (Wochentag 5), Sonntag (6), Feiertag
    (`ARG/Feiertage.lean`), Karfreitag oder 24. Dezember. -/
def nichtWerktag (d : Datum) : Bool :=
  decide (5 ≤ d.wochentag) || ARG.Feiertage.istFeiertag d ||
    Grundlagen.Fristende.istKarfreitag (AVG.Fristen.tagNr d.jahr d.monat d.tag) || (d.monat == 12 && d.tag == 24)

/-- Der nächste Werktag ab `d`, nach höchstens `n` Schritten. -/
def naechsterWerktag : Nat → Datum → Datum
  | 0, d => d
  | n + 1, d => if nichtWerktag d then naechsterWerktag n (Datum.folgetag d) else d

/-- Der vorangehende Werktag ab `d`, nach höchstens `n` Schritten rückwärts. -/
def vorherigerWerktag : Nat → Datum → Datum
  | 0, d => d
  | n + 1, d => if nichtWerktag d then vorherigerWerktag n (Datum.vortag d) else d

/-- Ausgang einer Eingabe nach dem Tag des Eingangs. -/
inductive Ausgang where
  /-- Der Eingang liegt bis zum Fristende. -/
  | rechtzeitig
  /-- Der Eingang liegt nach dem Fristende, auch nach einer möglichen Verschiebung auf den nächsten Werktag. -/
  | verspaetet
  /-- Der Eingang liegt in dem Bereich, in dem der Text die Verschiebung nicht entscheidet. -/
  | offen
  deriving DecidableEq, Repr

/-- Ausgang einer Eingabe mit Fristende `ende` (vorwärts gezählte Frist) und Eingang am
    Tag `eingang`. Liegt der Stichtag `stichtag` vor dem Beginn der Fassung, ist der Ausgang `offen`. -/
def ausgang (stichtag ende eingang : Datum) : Ausgang :=
  if Datum.lt stichtag fassungBeginn then .offen
  else if Datum.le eingang ende then .rechtzeitig
  else if Datum.le eingang (naechsterWerktag 6 ende) then .offen
  else .verspaetet

/-- § 59 Abs 1 Satz 1: „bis zum Ende des zehnten auf die Zulassung folgenden Kalenderjahres“. Die Zulassung im Jahr
    `zulassungsjahr` gilt bis zum 31. Dezember des Jahres `zulassungsjahr + 10`. Das Tagesdatum der Zulassung spielt
    keine Rolle (Lesart der Kalenderjahre). Für Zulassungsjahre vor 1998 `none` (Übergangsrecht nicht gelesen).

    @key 10011033/p59/abs1 -/
def endeOhneVerlaengerung (zulassungsjahr : Nat) : Option Datum :=
  if 1998 ≤ zulassungsjahr then some ⟨zulassungsjahr + 10, 12, 31⟩ else none

/-- § 60 Abs 3: „spätestens zwei Jahre vor Ablauf der Sortenzulassung“ (Lesart: Ablauf ist der 31. Dezember des Jahres
    `ablaufJahr`, also ist der Antrag spätestens am 31. Dezember des Jahres `ablaufJahr - 2` einzubringen). Gilt für
    `ablaufJahr ≥ 2`.

    @key 10011033/p60/abs3
    @nicht-modelliert 10011033/p60/abs1/z1: Sorte noch unterscheidbar, homogen und beständig; Prüfung durch die Behörde.
    @nicht-modelliert 10011033/p60/abs1/z2: Anbau- und Marktbedeutung; Wertung der Behörde.
    @nicht-modelliert 10011033/p60/abs2: Ausnahme für Erbkomponenten von Abs 1 Z 2, das nicht modelliert ist.
    @nicht-modelliert 10011033/p60/abs4: Weitergelten bis zur rechtskräftigen Erledigung; kein Datum. -/
def antragsfrist (ablaufJahr : Nat) : Datum := ⟨ablaufJahr - 2, 12, 31⟩

/-- Ausgang eines Verlängerungsantrags, der am Tag `eingang` beim Bundesamt eingeht, für eine Zulassung mit Ablauf im
    Jahr `ablaufJahr`. Die Frist ist rückwärts gezählt („zwei Jahre vor Ablauf“). Fällt das Fristende auf einen
    Nicht-Werktag, sind drei Enden möglich: der vorangehende Werktag (rückwärts verschoben), das Fristende selbst (nicht
    verschoben) und der nächste Werktag (Verschiebung nach vorn wie nach § 33 Abs 2 AVG, Lesart). Bis zum vorangehenden
    Werktag ist der Antrag `rechtzeitig`, bis zum nächsten Werktag `offen`, danach `verspaetet`. Liegt die Frist vor
    dem Beginn der Fassung, ist der Ausgang `offen`. -/
def antragAusgang (ablaufJahr : Nat) (eingang : Datum) : Ausgang :=
  let frist := antragsfrist ablaufJahr
  if Datum.lt frist fassungBeginn || Datum.lt eingang fassungBeginn then .offen
  else if Datum.le eingang (vorherigerWerktag 6 frist) then .rechtzeitig
  else if Datum.le eingang (naechsterWerktag 6 frist) then .offen
  else .verspaetet

/-- § 60 Abs 1 Satz 1: Die Verlängerung erfolgt „um jeweils höchstens zehn Jahre“. Eine Verlängerung um mehr als zehn
    Jahre ist nicht zulässig, eine Verlängerung um null Jahre keine.

    @key 10011033/p60/abs1/satz1 -/
def verlaengerungZulaessig (um : Nat) : Bool := decide (1 ≤ um) && decide (um ≤ 10)

/-- Ende der Sortenzulassung nach einer Verlängerung um `um` Jahre, wenn die Verlängerung zulässig ist (Lesart: die
    Verlängerung stellt den Ablauf auf den 31. Dezember des Jahres `ablaufJahr + um`; die Voraussetzungen des § 60
    Abs 1 werden unterstellt). Sonst `none`, weil der Text eine solche Verlängerung nicht vorsieht. -/
def endeNachVerlaengerung (ablaufJahr um : Nat) : Option Datum :=
  if verlaengerungZulaessig um then some ⟨ablaufJahr + um, 12, 31⟩ else none

/-- Gründe, aus denen eine Sortenzulassung erlischt (§ 59 Abs 2 und 3). Mit „Verzicht“ ist die Verzichtserklärung des
    letzten eingetragenen Züchters gemeint (§ 59 Abs 2 Z 3; Lesart für Abs 3 Z 3). -/
inductive ErloeschenGrund where
  /-- Zeitablauf (§ 59 Abs 2 Z 1, Abs 3 Z 1). -/
  | zeitablauf
  /-- Abweisung eines Antrags auf Verlängerung (§ 59 Abs 3 Z 2). -/
  | abweisungVerlaengerung
  /-- Verzicht (§ 59 Abs 2 Z 3, Abs 3 Z 3). -/
  | verzicht
  /-- Aufhebung von Amts wegen (§ 59 Abs 2 Z 2): der Schlussteil des Abs 3 erfasst sie nicht. -/
  | aufhebungVonAmtsWegen
  deriving DecidableEq, Repr

/-- § 59 Abs 3 samt Schlussteil: Erlischt die Sortenzulassung durch Zeitablauf, Abweisung eines
    Verlängerungsantrags oder Verzicht, so ist die Anerkennung oder Zulassung und das Inverkehrbringen von Saatgut dieser
    Sorte „bis längstens 30. Juni des dritten Jahres nach Erlöschen der Sortenzulassung“ zulässig. Bei Aufhebung von
    Amts wegen sagt der Text nichts: `none`. Annahme: Die Zulassung erlischt unter dem geltenden Gesetz (ab 1. Juli
    1997); ein früheres Jahr weist die Funktion nicht ab.

    @key 10011033/p59/abs2
    @key 10011033/p59/abs3 -/
def letzteAbgabe (g : ErloeschenGrund) (erloeschenJahr : Nat) : Option Datum :=
  match g with
  | .zeitablauf => some ⟨erloeschenJahr + 3, 6, 30⟩
  | .abweisungVerlaengerung => some ⟨erloeschenJahr + 3, 6, 30⟩
  | .verzicht => some ⟨erloeschenJahr + 3, 6, 30⟩
  | .aufhebungVonAmtsWegen => none

/-- § 55 Abs 1: „innerhalb von drei Monaten nach Veröffentlichung der Sortenbezeichnung im Sorten- und Saatgutblatt“.
    Lesart der Monatsrechnung: der Tag im dritten Monat danach, fehlt er, der letzte Tag dieses Monats. -/
def einwendungsEnde (veroeffentlicht : Datum) : Datum := Datum.plusMonate veroeffentlicht 3

/-- @nicht-modelliert 10011033/p55/abs2: Aufforderung zu einer neuen Bezeichnung in „angemessener Frist“; keine Zahl.

    Die Frist des § 55 Abs 1 berührt den Zeitraum 22. März bis 30. April 2020 (Verfahrensfristen nach dem COVID-19-VwBG).
    Wie sich ihr Ende dann verschiebt, ist nicht gerechnet. -/
def covidBeruehrt (veroeffentlicht : Datum) : Bool :=
  Datum.le ⟨2020, 3, 22⟩ (naechsterWerktag 6 (einwendungsEnde veroeffentlicht)) && Datum.le veroeffentlicht ⟨2020, 4, 30⟩

/-- Ausgang einer Einwendung gegen die Sortenbezeichnung, eingebracht am Tag `eingang`. Eine Einwendung vor oder am Tag
    der Veröffentlichung nennt § 55 Abs 1 nicht (`offen`). Liegt der Eingang nach dem
    Ende und hat die Frist den Zeitraum im Frühjahr 2020 berührt, ist der Ausgang `offen`: die verschobene Frist ist hier
    nicht gerechnet. Ein Eingang vor dem 20. Juli 2002 gibt `offen` (die Fassung 1997 ist nicht modelliert).

    @key 10011033/p55/abs1 -/
def einwendungAusgang (veroeffentlicht eingang : Datum) : Ausgang :=
  if Datum.le eingang veroeffentlicht then .offen
  else if covidBeruehrt veroeffentlicht && Datum.lt (einwendungsEnde veroeffentlicht) eingang then .offen
  else ausgang eingang (einwendungsEnde veroeffentlicht) eingang

/-- Beispiel zur Definition: Zehn Jahre Verlängerung sind zulässig, elf nicht. -/
theorem verlaengerung_hoechstens_zehn :
    verlaengerungZulaessig 10 = true ∧ verlaengerungZulaessig 11 = false := by
  decide

/-- Beispiel zur Definition: Eine Verlängerung um zehn Jahre ab dem Ablauf 2036 endet (Lesart) am 31. Dezember 2046;
    elf Jahre sind nicht zulässig. -/
theorem endeNachVerlaengerung_beispiel :
    endeNachVerlaengerung 2036 10 = some ⟨2046, 12, 31⟩ ∧ endeNachVerlaengerung 2036 11 = none := by
  decide

/-- § 59 Abs 1: Eine Zulassung im Jahr 2026 endet am 31. Dezember 2036, auch wenn sie am 31. Dezember 2026 erteilt
    wurde: das sind zehn Kalenderjahre danach, nicht zehn Jahre nach dem Tag. Beispiel zur Definition. -/
theorem endeOhneVerlaengerung_zehn_jahre :
    endeOhneVerlaengerung 2026 = some ⟨2036, 12, 31⟩ ∧ endeOhneVerlaengerung 1985 = none := by
  decide

/-- § 60 Abs 3: Für einen Ablauf am 31. Dezember 2036 ist der Antrag spätestens am 31. Dezember 2034 einzubringen.
    Dieser Tag ist ein Sonntag. Bis Freitag, 29. Dezember 2034, ist der Antrag `rechtzeitig`; am 31. Dezember 2034 und am
    2. Jänner 2035 (der 1. Jänner ist Feiertag) ist er `offen`, weil die Verschiebung auf einen Werktag nicht geregelt ist;
    am 3. Jänner 2035 ist er `verspaetet`. -/
theorem antragsfrist_zwei_jahre :
    antragsfrist 2036 = ⟨2034, 12, 31⟩ ∧
    antragAusgang 2036 ⟨2034, 12, 29⟩ = .rechtzeitig ∧
    antragAusgang 2036 ⟨2034, 12, 31⟩ = .offen ∧
    antragAusgang 2036 ⟨2035, 1, 2⟩ = .offen ∧
    antragAusgang 2036 ⟨2035, 1, 3⟩ = .verspaetet := by
  decide

/-- Karfreitag und 24. Dezember: Endet die Einwendungsfrist am Karfreitag, 26. März 2027, oder am 24. Dezember 2027,
    ist ein Eingang am nächsten Werktag `offen`, nicht `verspaetet`. -/
theorem einwendung_karfreitag_heiligabend :
    einwendungAusgang ⟨2026, 12, 26⟩ ⟨2027, 3, 30⟩ = .offen ∧
    einwendungAusgang ⟨2027, 9, 24⟩ ⟨2027, 12, 27⟩ = .offen := by
  decide

/-- § 59 Abs 3 Schlussteil: Erlischt die Zulassung 2040 durch Zeitablauf, ist das Inverkehrbringen bis 30. Juni 2043
    zulässig. Bei Aufhebung von Amts wegen gibt es keine solche Frist (`none`). -/
theorem letzteAbgabe_ausser_aufhebung_grenze :
    letzteAbgabe .zeitablauf 2040 = some ⟨2043, 6, 30⟩ ∧
    letzteAbgabe .verzicht 2040 = some ⟨2043, 6, 30⟩ ∧
    letzteAbgabe .aufhebungVonAmtsWegen 2040 = none := by
  decide

/-- Jeder Erlöschensgrund außer der Aufhebung von Amts wegen hat eine Frist für die Abgabe (allgemeiner Satz). -/
theorem letzteAbgabe_ausser_aufhebung (g : ErloeschenGrund) (h : g ≠ .aufhebungVonAmtsWegen) (j : Nat) :
    ∃ d, letzteAbgabe g j = some d := by
  cases g with
  | zeitablauf => exact ⟨_, rfl⟩
  | abweisungVerlaengerung => exact ⟨_, rfl⟩
  | verzicht => exact ⟨_, rfl⟩
  | aufhebungVonAmtsWegen => exact absurd rfl h

/-- § 55 Abs 1: Bei Veröffentlichung am 14. August 2027 endet die Einwendungsfrist am 14. November
    2027 (Sonntag, also `offen` bis zum nächsten Werktag am 15. November 2027). Bei Veröffentlichung am 31. August 2027 ist die Frist bis
    30. November 2027 zu rechnen (Monatsende-Regel); am 1. Dezember 2027 ist es verspätet. -/
theorem einwendung_drei_monate_ausgang :
    einwendungsEnde ⟨2027, 8, 14⟩ = ⟨2027, 11, 14⟩ ∧
    einwendungAusgang ⟨2027, 8, 14⟩ ⟨2027, 11, 14⟩ = .rechtzeitig ∧
    einwendungAusgang ⟨2027, 8, 14⟩ ⟨2027, 11, 15⟩ = .offen ∧
    einwendungsEnde ⟨2027, 8, 31⟩ = ⟨2027, 11, 30⟩ ∧
    einwendungAusgang ⟨2027, 8, 31⟩ ⟨2027, 12, 1⟩ = .verspaetet := by
  decide

/-- Frühjahr 2020: Die Einwendungsfrist zu einer am 15. Jänner 2020 veröffentlichten Sortenbezeichnung endet rechnerisch
    am 15. April 2020. Am 15. April ist sie rechtzeitig; danach ist der Ausgang `offen`, weil die
    verschobene Frist nicht gerechnet ist. -/
theorem einwendung_covid_2020 :
    covidBeruehrt ⟨2020, 1, 15⟩ = true ∧
    einwendungAusgang ⟨2020, 1, 15⟩ ⟨2020, 4, 15⟩ = .rechtzeitig ∧
    einwendungAusgang ⟨2020, 1, 15⟩ ⟨2020, 4, 16⟩ = .offen := by
  decide

end AustrianLawLean.SaatG.Sortenzulassung
