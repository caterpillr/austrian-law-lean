import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ARG.Feiertage
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.GrundverkehrFrist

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

Übergangsrecht: §§ 74 bis 76 (Stammfassung 1997) standen in der Stammfassung und sind seit 20. Juli 2002
außer Kraft; sie sind gelesen. Nach § 74 Abs 1 galten die früher eingetragenen Sorten als zugelassene Sorten, nach § 74 Abs 2
galt die Zulassung bis zum 31. Dezember des vierten Jahres nach dem Inkrafttreten des Gesetzes (also bis 31. Dezember
2001). § 75 ließ anhängige Anträge nach diesem Gesetz erledigen, § 76 Bescheide weitergelten und alte Kennzeichnung zwei
Jahre abverkaufen. Keine dieser Regeln ändert ein hier gerechnetes Ergebnis: Eine Zulassung nach diesem Gesetz gibt es ab
1. Juli 1997 (§ 80 Abs 1), `endeOhneVerlaengerung` gibt für frühere Tage `none`. § 80 Abs 3 betrifft den Strafrahmen des
§ 71 (`SaatG/Strafen.lean`).

## Verfahrensrechtliche und materiellrechtliche Fristen

Die Einwendung (§ 55 Abs 1) rechnet das Modell als **verfahrensrechtliche** Frist (Lesart: die Einwendung ist ein Anbringen
im Verfahren des Bundesamts; sie erwirbt dem Einwender kein eigenes Recht): Die Aufgabe zur Post oder die Versendung am
Tag bis zum Fristende genügt (§ 33 Abs 3 AVG), und ein Fristende auf einem Samstag, Sonntag, Feiertag, Karfreitag oder
24. Dezember (seit März 2013) endet erst am nächsten Werktag (§ 33 Abs 2 AVG). Annahme: Das AVG gilt im Verfahren des
Bundesamts.

Der Verlängerungsantrag (§ 60 Abs 3) wird rückwärts vom Ablauf gerechnet; ob er eine verfahrensrechtliche oder eine
materiellrechtliche Frist wahrt, sagt das Gesetz nicht. Ein Antrag auf Verlängerung, dessen rechtzeitige Stellung die
Geltung weiterlaufen lässt (§ 60 Abs 4), liegt nach dem VwGH im Aufenthaltsrecht (**Analogie**, siehe Rechtsprechung) näher
an der materiellrechtlichen Frist, für die der Postlauf nicht gilt. Das Modell entscheidet es nicht: Ein Antrag, der nach dem
Ende eingeht, ist `offen`, wenn die Aufgabe rechtzeitig oder unbekannt ist, und erst `verspaetet`, wenn auch die Aufgabe
danach liegt. Ebenso bleibt das Ende an einem freien Tag bei § 60 Abs 3 `offen` (früherer Werktag bis nächster Werktag):
Der Text regelt die Verschiebung einer rückwärts gezählten Frist nicht.

Frühjahr 2020: Berührt die Einwendungsfrist die Zeit vom 22. März bis 30. April 2020, ist der Ausgang bis zum spätesten
möglichen Ende `offen` und danach `verspaetet`. Spätestes Ende ist der Neubeginn am 1. Mai 2020 (§ 1 Abs 1 COVID-19-VwBG,
`NOR40222502`) samt drei Monaten, nach § 33 Abs 2 AVG der 3. August 2020; die Nichteinrechnung (§ 2 Abs 1 Z 1, `NOR40222503`)
endet nie später. Welcher Paragraph die Einwendungsfrist erfasst, ist nicht entschieden. Für § 60 Abs 3 ändert sich nichts:
das Fristende ist ein 31. Dezember.

## Was der Text sagt und Annahmen

Zählweise der Einwendungsfrist (§ 55 Abs 1, „innerhalb von drei Monaten nach Veröffentlichung“): Annahme, dass der
Tag der Veröffentlichung nicht mitzählt und das Ende der Tag im dritten Monat danach ist (`Datum.plusMonate`; fehlt
der Tag, der letzte des Monats; § 32 Abs 2 AVG als Lesart).

Der Aufgabetag (`aufgabe`) ist der Tag der Übergabe an die Post oder der Versendung; wer persönlich abgibt, hat ihn am Tag
des Einlangens. `none` heißt: unbekannt.

Mutation (`tools/mutiere.py`): Überlebende bleiben nur in `antragAusgang`, alle gleichwertig: Das Fristende ist ein
31. Dezember und nie der 20. Juli 2002, und um diesen Tag gibt es höchstens zwei freie Tage in Folge, sodass die Schrittgrenze
der Werktagssuche (5, 6 oder 7) nichts ändert.

## Nicht modelliert

* § 60 Abs 1 Z 1 und Z 2 (Voraussetzungen der Verlängerung: unterscheidbar, homogen, beständig; Anbau- und Marktbedeutung)
  und § 60 Abs 2 (Erbkomponenten): Sie werden unterstellt, nicht geprüft.
* §§ 74 bis 76 (Übergang, 2002 aufgehoben): gelesen, nicht gerechnet.
* § 61, § 62, § 64 (Aufhebung der Bezeichnung und der Zulassung): nur der Erlöschensgrund „Aufhebung von Amts wegen“ in
  `letzteAbgabe`, ohne Frist.
* Erhaltungssorten (§ 7 Z 8, § 5 Abs 4 Z 2): nicht modelliert.
* Die Fassungen von § 55 und § 60 vor 20. Juli 2002 sind gelesen, aber nicht modelliert.

## Befunde

* Das Ende zählt nach Kalenderjahren, nicht nach dem Tag der Zulassung (Lesart des § 59 Abs 1; Beispiel
  `endeOhneVerlaengerung_zehn_jahre`).
* Lesart: Die rückwärts gezählte Antragsfrist wird an einem Sonntag nicht still auf den Werktag davor oder danach gelegt;
  dazwischen ist der Ausgang `offen` (Beispiel `antragsfrist_zwei_jahre`).
* Die Einwendung ist als verfahrensrechtliche Frist auch bei Aufgabe bis zum Fristende rechtzeitig; beim
  Verlängerungsantrag bleibt ein später Eingang trotz rechtzeitiger Aufgabe `offen` (`einwendung_postlauf`,
  `antrag_saatg_postlauf`).

## Rechtsprechung

Norm- und Wortsuche im RIS am 30. Dezember 2026 (Justiz, VwGH, VfGH, BVwG, LVwG): keine Entscheidung gefunden, die
§ 55, § 59 oder § 60 Saatgutgesetz 1997 auslegt. BVwG 29. 1. 2018, W147 2147175-1 (ECLI:AT:BVWG:2018:W147.2147175.1.00),
gibt den Wortlaut in einer Sache über eine Sortenzulassung (§§ 46 ff) wieder. Materialien wurden nicht gelesen.

Zum Postlauf (andere Gesetze, **Analogie**; gesucht im VwGH, Rechtssätze zu § 33 Abs 3 AVG mit dem Suchwort ‚materiell*‘, 19
Treffer):
* VwGH 31. 8. 1995, 95/19/0137 (ECLI:AT:VWGH:1995:1995190137.X01), zum Verlängerungsantrag nach dem Aufenthaltsgesetz:
  »Der Verlängerungsantrag ist nicht bloß auf die Auslösung prozessualer Rechtswirkungen gerichtet, sondern dient der
  Durchsetzung eines materiell-rechtlichen Anspruches des Fremden«.
* VwGH 10. 12. 2021, Ra 2021/03/0137 (ECLI:AT:VWGH:2021:RA2021030137.L01), zu § 33 EpidemieG: »eine materiell-rechtliche
  Frist, bei der das Postlaufprivileg nach § 33 Abs. 3 AVG nicht zu Anwendung kommt«.

## Spannungen

### § 60 Abs 3: verfahrensrechtliche oder materiellrechtliche Frist
**Art:** Analogie

**Wortlaut:** „Der Antrag ist spätestens zwei Jahre vor Ablauf der Sortenzulassung beim Bundesamt für Ernährungssicherheit
einzubringen.“ (§ 60 Abs 3). Ob der Postlauf zählt, steht dort nicht.

**Rechtsprechung:** VwGH 95/19/0137 (oben) sieht den Verlängerungsantrag, der die Geltung weiterlaufen lässt, als
materiellrechtlich; zu § 60 Saatgutgesetz 1997 keine Entscheidung.

**Modell:** offen. Ein später Eingang ist nur `verspaetet`, wenn auch die Aufgabe zu spät war (`antragAusgang`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 55 Abs 1, § 59 Abs 1 bis 3, § 60 Abs 1 (Höchstdauer), 3 und 4 Saatgutgesetz 1997, § 33 Abs 2 und 3 AVG | `endeOhneVerlaengerung_zehn_jahre`, `antragsfrist_zwei_jahre`, `antrag_saatg_postlauf`, `verlaengerung_hoechstens_zehn`, `geltung_bis_erledigung`, `letzteAbgabe_ausser_aufhebung_grenze`, `einwendung_drei_monate_ausgang`, `einwendung_postlauf`, `einwendung_covid_2020`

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
  /-- Zu spät: nach dem Fristende, auch nach Verschiebung auf den nächsten Werktag und auch nach dem Aufgabetag. -/
  | verspaetet
  /-- Der Text entscheidet es nicht (Verschiebung, Postlauf, Aufgabetag unbekannt, Fassung). -/
  | offen
  deriving DecidableEq, Repr

/-- § 59 Abs 1 Satz 1: „bis zum Ende des zehnten auf die Zulassung folgenden Kalenderjahres“. Eine Zulassung am Tag
    `zulassung` gilt bis zum 31. Dezember des zehnten Jahres danach; der Monat und der Tag spielen keine Rolle (Lesart der
    Kalenderjahre). Vor dem 1. Juli 1997 (Inkrafttreten, § 80 Abs 1) `none`: dort galt früheres Recht.

    @key 10011033/p59/abs1 -/
def endeOhneVerlaengerung (zulassung : Datum) : Option Datum :=
  if Datum.le ⟨1997, 7, 1⟩ zulassung then some ⟨zulassung.jahr + 10, 12, 31⟩ else none

/-- § 60 Abs 3: „spätestens zwei Jahre vor Ablauf der Sortenzulassung“ (Lesart: Ablauf ist der 31. Dezember des Jahres
    `ablaufJahr`, also ist der Antrag spätestens am 31. Dezember des Jahres `ablaufJahr - 2` einzubringen). Ein
    `ablaufJahr` unter 2 gibt es nicht (`none`).

    @key 10011033/p60/abs3
    @nicht-modelliert 10011033/p60/abs1/z1: Sorte noch unterscheidbar, homogen und beständig; Prüfung durch die Behörde.
    @nicht-modelliert 10011033/p60/abs1/z2: Anbau- und Marktbedeutung; Wertung der Behörde.
    @nicht-modelliert 10011033/p60/abs2: Ausnahme für Erbkomponenten von Abs 1 Z 2, das nicht modelliert ist. -/
def antragsfrist (ablaufJahr : Nat) : Option Datum :=
  if 2 ≤ ablaufJahr then some ⟨ablaufJahr - 2, 12, 31⟩ else none

/-- Ausgang eines Verlängerungsantrags, der am Tag `eingang` beim Bundesamt einlangt und am Tag `aufgabe` aufgegeben oder
    versendet wurde (`none`: unbekannt), für eine Zulassung mit Ablauf im Jahr `ablaufJahr`. Die Frist ist rückwärts
    gezählt. Fällt ihr Ende auf einen Nicht-Werktag, sind drei Enden möglich: der vorangehende Werktag, das Fristende
    selbst und der nächste Werktag. Langt der Antrag bis zum vorangehenden Werktag ein, ist er `rechtzeitig`. Später ist er
    `verspaetet`, wenn er auch erst nach dem nächsten Werktag aufgegeben wurde; sonst `offen`, weil weder die Verschiebung
    noch der Postlauf (§ 33 Abs 3 AVG) geregelt ist. `offen` auch bei Frist oder Einlangen vor dem Beginn der
    Fassung und bei einer Aufgabe nach dem Einlangen. -/
def antragAusgang (ablaufJahr : Nat) (eingang : Datum) (aufgabe : Option Datum) : Ausgang :=
  match antragsfrist ablaufJahr with
  | none => .offen
  | some frist =>
    if Datum.lt frist fassungBeginn || Datum.lt eingang fassungBeginn || aufgabe.any (fun a => Datum.lt eingang a) then .offen
    else if Datum.le eingang (vorherigerWerktag 6 frist) then .rechtzeitig
    else match aufgabe with
      | none => .offen
      | some a => if Datum.le a (naechsterWerktag 6 frist) then .offen else .verspaetet

/-- Wie lange eine Zulassung gilt. -/
inductive Geltung where
  /-- Bis zu diesem Tag. -/
  | bis (tag : Datum)
  /-- Mindestens bis zu diesem Tag, darüber hinaus bis zur rechtskräftigen Erledigung des Antrags (§ 60 Abs 4). -/
  | bisZurErledigung (mindestensBis : Datum)
  /-- Nicht entschieden, ob der anhängige Antrag die Geltung verlängert. -/
  | offen
  deriving DecidableEq, Repr

/-- § 60 Abs 4: „Die Sortenzulassung gilt bis zur rechtskräftigen Erledigung des Antrages weiter.“ `ablauf` ist das
    gewöhnliche Ende, `antrag` der Ausgang eines anhängigen Verlängerungsantrags (`none`: keiner anhängig). Ohne Antrag
    endet die Zulassung an `ablauf`. Ist ein rechtzeitiger Antrag anhängig, gilt sie weiter. Ob ein verspäteter oder
    zweifelhafter Antrag sie verlängert, sagt der Text nicht: `offen`.

    @key 10011033/p60/abs4 -/
def geltungBis (ablauf : Datum) (antrag : Option Ausgang) : Geltung :=
  match antrag with
  | none => .bis ablauf
  | some .rechtzeitig => .bisZurErledigung ablauf
  | some _ => .offen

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
    Rechnerisches Ende (Monatsrechnung: der Tag im dritten Monat danach, fehlt er, der letzte Tag dieses Monats), ohne
    Verschiebung. -/
def einwendungsEnde (veroeffentlicht : Datum) : Datum := Datum.plusMonate veroeffentlicht 3

/-- Letzter Tag der Einwendungsfrist nach § 33 Abs 2 AVG (verfahrensrechtliche Frist, Lesart). -/
def einwendungsLetzterTag (veroeffentlicht : Datum) : Datum :=
  Fristende.fristendeAvg33 (einwendungsEnde veroeffentlicht)

/-- Spätestes mögliches Ende einer vom Frühjahr 2020 berührten Einwendungsfrist: Neubeginn am 1. Mai 2020 (§ 1 Abs 1
    COVID-19-VwBG), drei Monate, nach § 33 Abs 2 AVG. Die Nichteinrechnung nach § 2 Abs 1 Z 1 endet nie später. -/
def einwendungsSpaetestesEnde : Datum :=
  Fristende.fristendeAvg33 (Datum.plusMonate GrundverkehrFrist.covidNeubeginn 3)

/-- @nicht-modelliert 10011033/p55/abs2: Aufforderung zu einer neuen Bezeichnung in „angemessener Frist“; keine Zahl.

    Die Frist des § 55 Abs 1 berührt den Zeitraum 22. März bis 30. April 2020. -/
def covidBeruehrt (veroeffentlicht : Datum) : Bool :=
  GrundverkehrFrist.beruehrt2020 veroeffentlicht (einwendungsLetzterTag veroeffentlicht)

/-- Ausgang einer Einwendung gegen die Sortenbezeichnung, die am Tag `eingang` einlangt und am Tag `aufgabe` aufgegeben oder
    versendet wurde (`none`: unbekannt). Rechtzeitig ist sie, wenn sie bis zum letzten Tag der Frist einlangt oder nach der
    Veröffentlichung bis dahin aufgegeben wurde (§ 33 Abs 3 AVG). Danach ist sie `verspaetet`, wenn auch die Aufgabe
    danach lag, `offen`, wenn die Aufgabe unbekannt ist. Berührt die Frist das Frühjahr 2020, ist eine Aufgabe nach dem
    Fristende bis zum spätesten möglichen Ende `offen`. `offen` auch bei Einlangen am oder vor dem Tag der
    Veröffentlichung, vor dem 20. Juli 2002 (Fassung 1997 nicht modelliert), bei Aufgabe nach dem Einlangen und bei
    Aufgabe am oder vor dem Tag der Veröffentlichung mit Einlangen nach der Frist.

    @key 10011033/p55/abs1 -/
def einwendungAusgang (veroeffentlicht eingang : Datum) (aufgabe : Option Datum) : Ausgang :=
  if Datum.le eingang veroeffentlicht || Datum.lt eingang fassungBeginn || aufgabe.any (fun a => Datum.lt eingang a) then .offen
  else if Datum.le eingang (einwendungsLetzterTag veroeffentlicht) then .rechtzeitig
  else match aufgabe with
    | none => .offen
    | some a =>
      if Datum.le a veroeffentlicht then .offen
      else if Datum.le a (einwendungsLetzterTag veroeffentlicht) then .rechtzeitig
      else if covidBeruehrt veroeffentlicht && Datum.le a (einwendungsSpaetestesEnde) then .offen
      else .verspaetet

/-- Beispiel zur Definition: Zehn Jahre Verlängerung sind zulässig, elf nicht. -/
theorem verlaengerung_hoechstens_zehn :
    verlaengerungZulaessig 10 = true ∧ verlaengerungZulaessig 11 = false := by
  decide +kernel

/-- Beispiel zur Definition: Eine Verlängerung um zehn Jahre ab dem Ablauf 2036 endet (Lesart) am 31. Dezember 2046;
    elf Jahre sind nicht zulässig. -/
theorem endeNachVerlaengerung_beispiel :
    endeNachVerlaengerung 2036 10 = some ⟨2046, 12, 31⟩ ∧ endeNachVerlaengerung 2036 11 = none := by
  decide +kernel

/-- § 59 Abs 1: Eine Zulassung im Jahr 2026 endet am 31. Dezember 2036, ob am 1. Jänner oder am 31. Dezember erteilt: das
    sind zehn Kalenderjahre danach, nicht zehn Jahre nach dem Tag. Am 1. Juli 1997 beginnt die Zählung (Ende 2007), am Tag
    davor gibt das Modell kein Ende. Beispiel zur Definition. -/
theorem endeOhneVerlaengerung_zehn_jahre :
    endeOhneVerlaengerung ⟨2026, 1, 1⟩ = some ⟨2036, 12, 31⟩ ∧ endeOhneVerlaengerung ⟨2026, 12, 31⟩ = some ⟨2036, 12, 31⟩ ∧
    endeOhneVerlaengerung ⟨1997, 7, 1⟩ = some ⟨2007, 12, 31⟩ ∧ endeOhneVerlaengerung ⟨1997, 6, 30⟩ = none := by
  decide +kernel

/-- § 60 Abs 3: Für einen Ablauf am 31. Dezember 2036 ist der Antrag spätestens am 31. Dezember 2034 einzubringen.
    Dieser Tag ist ein Sonntag. Langt er bis Freitag, 29. Dezember 2034, ein, ist er `rechtzeitig`; am 31. Dezember 2034 und
    am 2. Jänner 2035 (der 1. Jänner ist Feiertag) `offen`, weil die Verschiebung auf einen Werktag nicht geregelt ist. Wird er
    erst am 3. Jänner 2035 aufgegeben, ist er `verspaetet`. -/
theorem antragsfrist_zwei_jahre :
    antragsfrist 2036 = some ⟨2034, 12, 31⟩ ∧ antragsfrist 1 = none ∧ antragsfrist 2 = some ⟨0, 12, 31⟩ ∧
    antragAusgang 2036 ⟨2034, 12, 29⟩ none = .rechtzeitig ∧
    antragAusgang 2036 ⟨2034, 12, 31⟩ (some ⟨2034, 12, 31⟩) = .offen ∧
    antragAusgang 2036 ⟨2035, 1, 2⟩ (some ⟨2035, 1, 2⟩) = .offen ∧
    antragAusgang 2036 ⟨2035, 1, 3⟩ (some ⟨2035, 1, 3⟩) = .verspaetet ∧
    antragAusgang 2006 ⟨2002, 7, 19⟩ none = .offen ∧ antragAusgang 2006 ⟨2002, 7, 20⟩ none = .rechtzeitig ∧
    antragAusgang 1 ⟨2035, 1, 3⟩ none = .offen ∧ antragAusgang 2000 ⟨2035, 1, 3⟩ (some ⟨2035, 1, 3⟩) = .offen := by
  decide +kernel

/-- Ein am 3. Jänner 2035 einlangender Antrag, der am 27. Dezember 2034 aufgegeben wurde oder dessen Aufgabetag
    unbekannt ist, ist `offen`, nicht `verspaetet`: ob der Postlauf zählt, sagt das Gesetz nicht. Eine Aufgabe nach dem
    Einlangen gibt es nicht (`offen`). -/
theorem antrag_saatg_postlauf :
    antragAusgang 2036 ⟨2035, 1, 3⟩ (some ⟨2034, 12, 27⟩) = .offen ∧
    antragAusgang 2036 ⟨2035, 1, 3⟩ none = .offen ∧
    antragAusgang 2036 ⟨2035, 1, 3⟩ (some ⟨2035, 1, 2⟩) = .offen ∧
    antragAusgang 2036 ⟨2034, 12, 29⟩ (some ⟨2034, 12, 30⟩) = .offen := by
  decide +kernel

/-- § 60 Abs 4: Ohne anhängigen Antrag endet die Zulassung am Ablauftag; ein rechtzeitiger anhängiger Antrag lässt sie
    weitergelten; bei verspätetem oder zweifelhaftem Antrag ist es `offen`. -/
theorem geltung_bis_erledigung :
    geltungBis ⟨2036, 12, 31⟩ none = .bis ⟨2036, 12, 31⟩ ∧
    geltungBis ⟨2036, 12, 31⟩ (some .rechtzeitig) = .bisZurErledigung ⟨2036, 12, 31⟩ ∧
    geltungBis ⟨2036, 12, 31⟩ (some .verspaetet) = .offen ∧
    geltungBis ⟨2036, 12, 31⟩ (some .offen) = .offen := by
  decide +kernel

/-- Karfreitag und 24. Dezember: Endet die Einwendungsfrist rechnerisch am Karfreitag, 26. März 2027, oder am
    24. Dezember 2027, läuft sie bis zum nächsten Werktag (30. März 2027 und 27. Dezember 2027); am Tag danach ist sie vorbei. -/
theorem einwendung_karfreitag_heiligabend :
    einwendungAusgang ⟨2026, 12, 26⟩ ⟨2027, 3, 30⟩ none = .rechtzeitig ∧
    einwendungAusgang ⟨2026, 12, 26⟩ ⟨2027, 3, 31⟩ (some ⟨2027, 3, 31⟩) = .verspaetet ∧
    einwendungAusgang ⟨2027, 9, 24⟩ ⟨2027, 12, 27⟩ none = .rechtzeitig ∧
    einwendungAusgang ⟨2027, 9, 24⟩ ⟨2027, 12, 28⟩ (some ⟨2027, 12, 28⟩) = .verspaetet := by
  decide +kernel

/-- § 59 Abs 3 Schlussteil: Erlischt die Zulassung 2040 durch Zeitablauf, ist das Inverkehrbringen bis 30. Juni 2043
    zulässig. Bei Aufhebung von Amts wegen gibt es keine solche Frist (`none`). -/
theorem letzteAbgabe_ausser_aufhebung_grenze :
    letzteAbgabe .zeitablauf 2040 = some ⟨2043, 6, 30⟩ ∧
    letzteAbgabe .verzicht 2040 = some ⟨2043, 6, 30⟩ ∧
    letzteAbgabe .aufhebungVonAmtsWegen 2040 = none := by
  decide +kernel

/-- Jeder Erlöschensgrund außer der Aufhebung von Amts wegen hat eine Frist für die Abgabe (allgemeiner Satz). -/
theorem letzteAbgabe_ausser_aufhebung (g : ErloeschenGrund) (h : g ≠ .aufhebungVonAmtsWegen) (j : Nat) :
    ∃ d, letzteAbgabe g j = some d := by
  cases g with
  | zeitablauf => exact ⟨_, rfl⟩
  | abweisungVerlaengerung => exact ⟨_, rfl⟩
  | verzicht => exact ⟨_, rfl⟩
  | aufhebungVonAmtsWegen => exact absurd rfl h

/-- § 55 Abs 1 mit § 33 Abs 2 AVG: Bei Veröffentlichung am 14. August 2027 ist der 14. November 2027 ein Sonntag, die Frist
    läuft bis Montag, 15. November; am 16. ist sie vorbei. Bei Veröffentlichung am 31. August 2027 ist sie bis 30. November
    2027 zu rechnen (Monatsende-Regel). Am Tag der Veröffentlichung und am Tag davor sagt der Text nichts. -/
theorem einwendung_drei_monate_ausgang :
    einwendungsEnde ⟨2027, 8, 14⟩ = ⟨2027, 11, 14⟩ ∧ einwendungsLetzterTag ⟨2027, 8, 14⟩ = ⟨2027, 11, 15⟩ ∧
    einwendungAusgang ⟨2027, 8, 14⟩ ⟨2027, 11, 15⟩ none = .rechtzeitig ∧
    einwendungAusgang ⟨2027, 8, 14⟩ ⟨2027, 11, 16⟩ (some ⟨2027, 11, 16⟩) = .verspaetet ∧
    einwendungsEnde ⟨2027, 8, 31⟩ = ⟨2027, 11, 30⟩ ∧
    einwendungAusgang ⟨2027, 8, 31⟩ ⟨2027, 12, 1⟩ (some ⟨2027, 12, 1⟩) = .verspaetet ∧
    einwendungAusgang ⟨2027, 8, 14⟩ ⟨2027, 8, 14⟩ none = .offen ∧
    einwendungAusgang ⟨2027, 8, 14⟩ ⟨2027, 8, 15⟩ none = .rechtzeitig ∧
    einwendungAusgang ⟨2002, 3, 1⟩ ⟨2002, 7, 19⟩ none = .offen ∧ einwendungAusgang ⟨2002, 3, 1⟩ ⟨2002, 7, 22⟩ none = .offen ∧
    einwendungAusgang ⟨2002, 5, 1⟩ ⟨2002, 7, 19⟩ none = .offen ∧ einwendungAusgang ⟨2002, 5, 1⟩ ⟨2002, 7, 20⟩ none = .rechtzeitig := by
  decide +kernel

/-- § 33 Abs 3 AVG: Bei Fristende Montag, 15. November 2027, genügt die Aufgabe an diesem Tag, auch wenn die Einwendung erst
    am 22. einlangt; aufgegeben am 16. ist sie `verspaetet`; ohne Aufgabetag bleibt ein später Eingang `offen`. -/
theorem einwendung_postlauf :
    einwendungAusgang ⟨2027, 8, 14⟩ ⟨2027, 11, 22⟩ (some ⟨2027, 11, 15⟩) = .rechtzeitig ∧
    einwendungAusgang ⟨2027, 8, 14⟩ ⟨2027, 11, 22⟩ (some ⟨2027, 11, 16⟩) = .verspaetet ∧
    einwendungAusgang ⟨2027, 8, 14⟩ ⟨2027, 11, 22⟩ none = .offen ∧
    einwendungAusgang ⟨2027, 8, 14⟩ ⟨2027, 11, 15⟩ (some ⟨2027, 11, 16⟩) = .offen ∧
    einwendungAusgang ⟨2027, 8, 14⟩ ⟨2027, 11, 22⟩ (some ⟨2027, 8, 14⟩) = .offen ∧
    einwendungAusgang ⟨2027, 8, 14⟩ ⟨2027, 11, 22⟩ (some ⟨2027, 8, 15⟩) = .rechtzeitig := by
  decide +kernel

/-- Frühjahr 2020: Die Einwendungsfrist zu einer am 15. Jänner 2020 veröffentlichten Sortenbezeichnung endet rechnerisch
    am 15. April 2020; spätestens endet sie am Montag, 3. August 2020 (Neubeginn am 1. Mai, drei Monate, 1. August ist ein
    Samstag). Bis 15. April ist die Einwendung rechtzeitig, bis 3. August `offen`, danach `verspaetet`. Ohne Aufgabetag bleibt
    ein späterer Eingang `offen`. Eine Frist, die am 21. März 2020 abgelaufen ist, bleibt unberührt. -/
theorem einwendung_covid_2020 :
    covidBeruehrt ⟨2020, 1, 15⟩ = true ∧ einwendungsSpaetestesEnde = ⟨2020, 8, 3⟩ ∧
    einwendungAusgang ⟨2020, 1, 15⟩ ⟨2020, 4, 15⟩ none = .rechtzeitig ∧
    einwendungAusgang ⟨2020, 1, 15⟩ ⟨2020, 4, 16⟩ (some ⟨2020, 4, 16⟩) = .offen ∧
    einwendungAusgang ⟨2020, 1, 15⟩ ⟨2020, 8, 3⟩ (some ⟨2020, 8, 3⟩) = .offen ∧
    einwendungAusgang ⟨2020, 1, 15⟩ ⟨2020, 8, 4⟩ (some ⟨2020, 8, 4⟩) = .verspaetet ∧
    einwendungAusgang ⟨2020, 1, 15⟩ ⟨2025, 1, 4⟩ (some ⟨2025, 1, 4⟩) = .verspaetet ∧
    einwendungAusgang ⟨2020, 1, 15⟩ ⟨2025, 1, 4⟩ none = .offen ∧
    covidBeruehrt ⟨2019, 12, 19⟩ = false ∧ covidBeruehrt ⟨2020, 5, 1⟩ = false := by
  decide +kernel

end AustrianLawLean.SaatG.Sortenzulassung
