import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.LiegTeilG.Uebergangsrecht

/-!
# Liegenschaftsteilungsgesetz: der Teilungsplan (§§ 1, 2 und 3a)

Fassung: RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0. Liegenschaftsteilungsgesetz, BGBl. Nr. 3/1930 (Gesetzesnummer `10001787`):
§ 1 (`NOR12023807`), § 2 (`NOR40138411`; Fassung 2009 bis April 2012 `NOR40099956`, sie hat nur Satz 1), § 3a (`NOR40138418`).

Modelliert ist, wer einen für die grundbücherliche Teilung geeigneten Plan verfassen darf (§ 1), dass ein Plan nur zur Gänze und je Antrag nur einer durchgeführt werden darf
und worauf der Antrag hinzuweisen hat (§ 2), und was bei fehlender Angabe zu einer Grunddienstbarkeit des herrschenden Grundstücks geschieht (§ 3a). § 1 gilt in dieser Fassung seit
1. 7. 1975, § 2 in der geltenden Fassung seit 1. 5. 2012 (davor die Fassungen ab 1. 1. 1969 und 1. 1. 2009), § 3a seit 1. 11. 2012.

Zitate:
* **§ 1 Abs 1 Satz 1:** „Die grundbücherliche Teilung eines Grundstückes kann nur auf Grund eines Planes durchgeführt werden, der“
* **§ 1 Abs 1 Z 1:** „von einem Ingenieurkonsulenten für Vermessungswesen,“
* **§ 1 Abs 1 Z 2:** „von einer Vermessungsbehörde,“
* **§ 1 Abs 1 Z 3:** „innerhalb ihres Wirkungsbereiches von einer Dienststelle des Bundes oder eines Landes, die über einen Bediensteten verfügt, der das Studium für Vermessungswesen an einer wissenschaftlichen Hochschule vollendet hat und eine praktische Betätigung durch mindestens zwei Jahre auf dem Gebiet der Grenzvermessungen für alle Zwecke der grundbücherlichen Teilungen, Ab- und Zuschreibungen nachweist, oder“
* **§ 1 Abs 1 Z 4:** „innerhalb ihres Wirkungsbereiches von einer Agrarbehörde verfaßt worden ist.“
* **§ 1 Abs 2:** „Durch Verordnung können nach Einholung eines Gutachtens der beteiligten Ingenieurkammern auch die für Zwecke des eigenen Dienstbereiches verfaßten Pläne anderer Behörden und Ämter, die über mindestens einen Bediensteten verfügen, der das Studium für Vermessungswesen an einer wissenschaftlichen Hochschule vollendet hat, und eine praktische Betätigung durch mindestens zwei Jahre auf dem Gebiet der Grenzvermessungen für alle Zwecke der grundbücherlichen Teilungen, Ab- und Zuschreibungen nachweist, als geeignet erklärt werden, zur Grundlage grundbücherlicher Teilungen zu dienen.“
* **§ 1 Abs 3:** „Die durch eine Verordnung gemäß Abs. 2 verliehene Berechtigung erlischt, wenn kein Bediensteter, der die genannten Voraussetzungen aufweist, dieser Dienststelle mehr angehört.“
* **§ 2 Abs 1 Satz 1:** „Ein Plan im Sinn des § 1 darf nur zur Gänze grundbücherlich durchgeführt werden.“
* **§ 2 Abs 1 Satz 2:** „In einem Grundbuchsantrag darf nur die Durchführung eines Plans begehrt werden.“
* **§ 2 Abs 2 Satz 1:** „Im Grundbuchsantrag ist auf die Speicherung des Plans und der Bescheinigung nach § 39 VermG im Geschäftsregister der Vermessungsbehörde hinzuweisen.“
* **§ 2 Abs 2 Satz 2:** „Diese Urkunden sind dem Antrag nicht beizulegen.“
* **§ 3a Satz 1:** „Bei einer Abschreibung von einem herrschenden Grundstück hat der Antragsteller anzugeben, ob sich die Grunddienstbarkeit auch auf das Trennstück bezieht.“
* **§ 3a Satz 2:** „Fehlt diese Angabe, so hat die Eintragung der Grunddienstbarkeit in Bezug auf das Trennstück zu unterbleiben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz und VwGH zu §§ 1, 2, 3a; VfGH: null Rechtssätze). Zu § 3a gibt es einen VwGH-Rechtssatz, der nur auf § 3a verweist.

* **OGH RS0019927** (`ECLI:AT:OGH0002:1964:RS0019927`, 5Ob146/64): »§ 1 LiegTeilG schließt nicht aus, daß schon vor der Herstellung eines Teilungsplanes wirksame Verträge über Eigentumsübertragungen an Teilen von Parzellen geschlossen werden.«
* **OGH RS0087600** (`ECLI:AT:OGH0002:1995:RS0087600`, 1Ob40/95): »Die teilweise Durchführung eines Teilungsplans im Grundbuch wird durch das Gesetz nicht ausgeschlossen, es sei denn die Bescheinigung gemäß § 39 Abs 1 VermG wäre nur unter der Bedingung der gänzlichen Durchführung eines Teilungsplans erteilt worden.« Die Entscheidung ist von 1995, also vor dem 2009 eingefügten § 2 Abs 1.
* **VwGH** (`ECLI:AT:VWGH:1997:1996060155.X01`, 96/06/0155): »Die Aufzählung in § 1 Abs 1 LiegTeilG ist taxativ. Dies ergibt sich unmißverständlich aus dem Wortlaut dieses Absatzes im Einklang mit der Struktur des gesamten Paragraphen.«
* **VwGH** (`ECLI:AT:VWGH:1997:1996060155.X02`, 96/06/0155): »Die nach § 1 Abs 2 LiegTeilG vorgesehene Eignungserklärung ist auf Pläne beschränkt, die diese Behörden und Ämter für Zwecke des eigenen Dienstbereiches verfassen, demnach nicht für darüberhinausgehende Zwecke, insbesondere nicht, wie typischerweise bei einem Vermessungsbüro zwecks Teilnahme am allgemeinen Wirtschaftsverkehr.«
* **VwGH** (`ECLI:AT:VWGH:2018:RO2016060015.J02`, Ro 2016/06/0015): »Aus § 1 LiegTeilG 1929, der bestimmt, dass die grundbücherliche Teilung eines Grundstückes nur auf Grund eines Planes, der von den in den Z 1 bis 4 Genannten verfasst wurde, durchgeführt werden könne, in Zusammenhalt mit § 39 Abs. 1 VermG 1968, wonach die Bescheinigung des Vermessungsamtes Voraussetzung für die grundbücherliche Durchführung eines Planes der in § 1 Z 1, 3 und 4 LiegTeilG 1929 bezeichneten Personen oder Dienststellen ist, ergibt sich ganz allgemein, dass die Erteilung der Planbescheinigung als Grundlage für die grundbücherliche Durchführung des Teilungsplanes durch das Grundbuchsgericht dient (vgl. VwGH 22.1.2015, Ra 2014/06/0005).«

Die weiteren Treffer zu §§ 1 und 2 betreffen die Planbescheinigung nach § 39 VermG, das Grundstücksteilungsrecht der Länder und Abgaben; keiner widerspricht dem Modell.

## Spannungen

* **OGH RS0087600 gegen § 2 Abs 1 Satz 1:** Der Rechtssatz lässt die Teildurchführung zu, außer die Bescheinigung war an die Gänze gebunden; seit 2009 verbietet sie das Gesetz. Das Modell
  nimmt den Rechtssatz nur für die alte Rechtslage.

## Befunde

* **Die Aufzählung der Planverfasser ist abschließend (`andere_verfasser_nie`):** VwGH 96/06/0155.
* **Ein Plan allein macht die Teilung nicht durchführbar (`plan_nur_notwendig`):** Das Gesetz sagt ‚nur auf Grund eines Planes‘.

## Annahmen

* ‚Mindestens zwei Jahre‘ Praxis sind als 24 Monate gerechnet.
* Maßgeblich für die Fassung des § 2 ist der Tag des Antrags; § 39 Abs 3 und 4 knüpfen an Bescheinigung und Speicherung an (`Uebergangsrecht`).

## Nicht modelliert

* Die Planbescheinigung des Vermessungsamtes nach § 39 VermG und das Verfahren dazu (anderes Gesetz).
* Die Einholung des Gutachtens der Ingenieurkammern vor der Verordnung nach § 1 Abs 2.

**Mutation (23. 12. 2026), geänderte Definitionen `planzahlZulaessig`:** 11 Mutanten, 10 gültig, 10 getötet, 1 ungültig.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2, 3a LiegTeilG, OGH RS0019927, RS0087600, VwGH 96/06/0155, Ro 2016/06/0015 | `andere_verfasser_nie`, `plan_nur_notwendig`, `ganzheit_seit_2009`, `hinweis_statt_abschrift`

namespace AustrianLawLean.LiegTeilG.Teilungsplan

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.LiegTeilG

/-! ## § 1: Verfasser -/

/-- Wer den Plan verfasst hat. -/
inductive Verfasser where
  | ingenieurkonsulent
  | vermessungsbehoerde
  /-- § 1 Abs 1 Z 3: eine Dienststelle des Bundes oder eines Landes. -/
  | dienststelle (imWirkungsbereich studiumVermessung : Bool) (praxisMonate : Nat)
  | agrarbehoerde (imWirkungsbereich : Bool)
  /-- § 1 Abs 2: eine andere Behörde oder ein anderes Amt, gegebenenfalls durch Verordnung als geeignet erklärt. -/
  | andereBehoerde (verordnung eigenerDienstbereich bediensteter : Bool)
  | sonstige
  deriving DecidableEq, Repr

/-- § 1: Taugt der Plan dieses Verfassers zur Grundlage einer grundbücherlichen Teilung? Bei einer Verordnung nur für den eigenen Dienstbereich (VwGH 96/06/0155), und nur solange ein Bediensteter mit den
    Voraussetzungen der Dienststelle angehört (Abs 3).
    @key 10001787/p1/abs1/z1
    @key 10001787/p1/abs1/z2
    @key 10001787/p1/abs1/z3
    @key 10001787/p1/abs1/z4
    @key 10001787/p1/abs2
    @key 10001787/p1/abs3 -/
def geeignet : Verfasser → Bool
  | .ingenieurkonsulent | .vermessungsbehoerde => true
  | .dienststelle w s m => w && s && decide (24 ≤ m)
  | .agrarbehoerde w => w
  | .andereBehoerde v e b => v && e && b
  | .sonstige => false

/-- § 1 Abs 1: Kann eine Teilung im Grundbuch auf diesem Plan durchgeführt werden? Ohne Plan oder mit ungeeignetem Verfasser nein; mit geeignetem Verfasser ist die Frage offen, weil das Gesetz
    weitere Voraussetzungen kennt. Für die Fassung vor dem 1. 7. 1975 offen.
    @key 10001787/p1/abs1/satz1 -/
def durchfuehrbarGrund (tag : Datum) (plan : Option Verfasser) : Wertung :=
  if !Uebergangsrecht.neuesRecht .juli1975 tag then .offen
  else match plan with
    | none => .nein
    | some v => if geeignet v then .offen else .nein

/-- **Satz (VwGH 96/06/0155):** Ein sonstiger Verfasser liefert nie eine Grundlage, und auch eine Behörde ohne Verordnung nicht. -/
theorem andere_verfasser_nie (tag : Datum) (h : Uebergangsrecht.neuesRecht .juli1975 tag = true) (e b : Bool) :
    durchfuehrbarGrund tag (some .sonstige) = .nein ∧ durchfuehrbarGrund tag (some (.andereBehoerde false e b)) = .nein ∧
    durchfuehrbarGrund tag none = .nein := by
  simp [durchfuehrbarGrund, geeignet, h]

/-- **Satz:** Auch der Plan eines Ingenieurkonsulenten macht die Durchführung nicht allein möglich; die Grenze bei der Praxis liegt zwischen 23 und 24 Monaten. -/
theorem plan_nur_notwendig :
    durchfuehrbarGrund ⟨2026, 1, 1⟩ (some .ingenieurkonsulent) = .offen ∧
    durchfuehrbarGrund ⟨2026, 1, 1⟩ (some (.dienststelle true true 24)) = .offen ∧
    durchfuehrbarGrund ⟨2026, 1, 1⟩ (some (.dienststelle true true 23)) = .nein ∧
    durchfuehrbarGrund ⟨2026, 1, 1⟩ (some (.dienststelle false true 24)) = .nein ∧
    durchfuehrbarGrund ⟨2026, 1, 1⟩ (some (.dienststelle true false 24)) = .nein ∧
    durchfuehrbarGrund ⟨2026, 1, 1⟩ (some (.agrarbehoerde false)) = .nein ∧
    durchfuehrbarGrund ⟨2026, 1, 1⟩ (some (.andereBehoerde true false true)) = .nein ∧
    durchfuehrbarGrund ⟨2026, 1, 1⟩ (some (.andereBehoerde true true false)) = .nein ∧
    durchfuehrbarGrund ⟨1975, 6, 30⟩ (some .ingenieurkonsulent) = .offen ∧
    durchfuehrbarGrund ⟨1975, 6, 30⟩ none = .offen := by decide

/-! ## § 2: zur Gänze, ein Plan je Antrag -/

/-- § 2 Abs 1 Satz 1 und § 39 Abs 3 und 4: Darf nur ein Teil des Plans durchgeführt werden? `bedingt`: die Bescheinigung wurde nur unter der Bedingung der gänzlichen Durchführung erteilt
    (OGH RS0087600, für die alte Rechtslage). Seit 2009 nein, außer der Plan ist vorher bescheinigt oder noch nicht gespeichert.
    @key 10001787/p2/abs1/satz1 -/
def teildurchfuehrungZulaessig (antrag bescheinigt : Datum) (gespeichert bedingt : Bool) : Wertung :=
  if Uebergangsrecht.fassungGilt .p2 antrag != .vorher && Uebergangsrecht.ganzheitsgebotFuerPlan bescheinigt
      && !Uebergangsrecht.altesRechtPlan antrag gespeichert then .nein
  else if bedingt then .nein else .ja

/-- **Satz:** Die Ganzheit gilt für Anträge ab 2009 auf gespeicherte, ab 2009 bescheinigte Pläne; davor, bei älterer Bescheinigung oder ohne Speicherung kommt es auf die Bedingung der Bescheinigung an. -/
theorem ganzheit_seit_2009 :
    teildurchfuehrungZulaessig ⟨2009, 1, 1⟩ ⟨2009, 1, 1⟩ true false = .nein ∧
    teildurchfuehrungZulaessig ⟨2008, 12, 31⟩ ⟨2008, 1, 1⟩ true false = .ja ∧
    teildurchfuehrungZulaessig ⟨2010, 1, 1⟩ ⟨2008, 12, 31⟩ true false = .ja ∧
    teildurchfuehrungZulaessig ⟨2010, 1, 1⟩ ⟨2010, 1, 1⟩ false false = .ja ∧
    teildurchfuehrungZulaessig ⟨2008, 12, 31⟩ ⟨2008, 1, 1⟩ true true = .nein := by decide

/-- § 2 Abs 1 Satz 2: Dürfen in diesem Antrag mehrere Pläne begehrt werden? Den Satz gibt es seit 1. 5. 2012 (BGBl. I Nr. 30/2012); davor und im Anwendungsbereich des alten § 2 sagt das Gesetz nichts.
    @key 10001787/p2/abs1/satz2 -/
def planzahlZulaessig (antrag : Datum) (gespeichert : Bool) (plaene : Nat) : Wertung :=
  if Uebergangsrecht.fassungGilt .p2 antrag != .novelle2012 || Uebergangsrecht.altesRechtPlan antrag gespeichert then .offen
  else if 1 < plaene then .nein else .offen

/-- Ein oder zwei Pläne, beidseits des 1. 5. 2012 (Beginn des Satzes 2). -/
theorem ein_plan_je_antrag :
    planzahlZulaessig ⟨2012, 5, 1⟩ true 2 = .nein ∧ planzahlZulaessig ⟨2012, 5, 1⟩ true 1 = .offen ∧
    planzahlZulaessig ⟨2012, 4, 30⟩ true 2 = .offen ∧ planzahlZulaessig ⟨2009, 1, 1⟩ true 2 = .offen ∧
    planzahlZulaessig ⟨2012, 5, 1⟩ false 2 = .offen := by decide

/-! ## § 2 Abs 2: Hinweis statt Beilage -/

/-- Ein Mangel des Antrags nach § 2 Abs 2. -/
inductive Mangel2 where
  | hinweisFehlt
  | urkundeBeigelegt
  /-- Alte Fassung: die beglaubigte Kopie und die Bescheinigung fehlen. -/
  | beilageFehlt
  deriving DecidableEq, Repr

/-- § 2 Abs 2: Welche Mängel hat der Antrag? `none` vor dem 1. 1. 1969 (frühere Fassung nicht abgerufen). Seit 2009 ist auf die Speicherung hinzuweisen und die Urkunden sind nicht beizulegen; im
    Anwendungsbereich des alten § 2 sind sie beizulegen. Welche Folge ein Mangel hat, sagt § 2 nicht.
    @key 10001787/p2/abs2/satz1
    @key 10001787/p2/abs2/satz2 -/
def maengel2 (antrag : Datum) (gespeichert hinweis beigelegt : Bool) : Option (List Mangel2) :=
  if !Uebergangsrecht.neuesRecht .jaenner1969 antrag then none
  else if Uebergangsrecht.fassungGilt .p2 antrag == .vorher || Uebergangsrecht.altesRechtPlan antrag gespeichert then
    some (if beigelegt then [] else [.beilageFehlt])
  else some ((if hinweis then [] else [.hinweisFehlt]) ++ (if beigelegt then [.urkundeBeigelegt] else []))

/-- **Satz:** Seit 2009 ist der Hinweis geboten und die Beilage mangelhaft, davor und bei ungespeichertem Plan umgekehrt. -/
theorem hinweis_statt_abschrift :
    maengel2 ⟨2026, 1, 1⟩ true true false = some [] ∧ maengel2 ⟨2026, 1, 1⟩ true false true = some [.hinweisFehlt, .urkundeBeigelegt] ∧
    maengel2 ⟨2008, 12, 31⟩ true false true = some [] ∧ maengel2 ⟨2008, 12, 31⟩ true true false = some [.beilageFehlt] ∧
    maengel2 ⟨2026, 1, 1⟩ false true false = some [.beilageFehlt] ∧ maengel2 ⟨1968, 12, 31⟩ true true false = none ∧
    maengel2 ⟨1969, 1, 1⟩ true true false = some [.beilageFehlt] := by decide

/-! ## § 3a: Grunddienstbarkeit des herrschenden Grundstücks -/

/-- § 3a: Hat die Eintragung der Grunddienstbarkeit beim Trennstück zu unterbleiben? Nur bei der Abschreibung von einem herrschenden Grundstück (`none`: § 3a ist nicht anwendbar), und bei fehlender Angabe: ja. Ist
    angegeben, ob sie sich auf das Trennstück bezieht, sagt § 3a nichts; vor dem 1. 11. 2012 offen.
    @key 10001787/p3a/t1/satz1
    @key 10001787/p3a/t1/satz2 -/
def eintragungUnterbleibt (antrag : Datum) (herrschend : Bool) (angabe : Option Bool) : Option Wertung :=
  if !herrschend then none
  else if Uebergangsrecht.fassungGilt .p3a antrag == .vorher then some .offen
  else match angabe with
    | none => some .ja
    | some _ => some .offen

/-- § 3a an den Grenztagen und bei jeder Eingabe. -/
theorem fehlende_angabe :
    eintragungUnterbleibt ⟨2012, 11, 1⟩ true none = some .ja ∧ eintragungUnterbleibt ⟨2012, 10, 31⟩ true none = some .offen ∧
    eintragungUnterbleibt ⟨2012, 11, 1⟩ true (some false) = some .offen ∧ eintragungUnterbleibt ⟨2012, 11, 1⟩ false none = none := by decide

end AustrianLawLean.LiegTeilG.Teilungsplan
