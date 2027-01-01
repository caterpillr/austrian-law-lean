import AustrianLawLean.Grundlagen.Wertung

/-!
# Zuwendungen für Kinder: Schulstartpaket bei Sozialhilfe (§ 3b) und 300 Euro je Kind (§ 3c) nach dem LWA-G ab 2027

Lebenshaltungs- und Wohnkosten-Ausgleichs-Gesetz (LWA-G), Bundesgesetz; geändert durch BGBl. I Nr. 148/2026 Art 3, in Kraft ab
1. Jänner 2027. Es sind Sachzuwendungen des Bundes; auf die 300 Euro des § 3c besteht kein Rechtsanspruch.

Fassung: RIS, Fassung vom 1. Jänner 2027, CC BY 4.0, Lebenshaltungs- und Wohnkosten-Ausgleichs-Gesetz (Gesetzesnummer `20011950`):
§ 1 (`NOR40282969`), § 3b (`NOR40282970`), § 3c (`NOR40282975`), § 4 (`NOR40282971`), § 5 (`NOR40282972`), § 6 (`NOR40282973`).

Zitate:
* **§ 3b Abs 2 LWA-G:** „Die Zuwendung wird geleistet, wenn die Schülerin oder der Schüler in den Stichmonaten Juni oder Dezember des jeweiligen Kalenderjahres in einem Haushalt lebt, in dem zumindest eine Person im Bezug einer Sozialhilfe oder Mindestsicherung steht.“
* **§ 3c Abs 1 Satz 1 LWA-G:** „Mit den gemäß § 1 Abs. 3 bereitgestellten Mitteln leistet der Bund für Kinder und Jugendliche mit verringerten Teilhabechancen, die ihren Hauptwohnsitz im Bundesgebiet (Art. 6 Abs. 3 B-VG) und das 18. Lebensjahr noch nicht vollendet haben, eine Zuwendung in Höhe von 300 Euro jährlich.“
* **§ 3c Abs 1 Satz 2 LWA-G:** „Zuwendungen werden ab der Primarstufe (ab Vollendung des 6. Lebensjahres) bis zum Ende der Sekundarstufe 2, längstens jedoch bis zum Abschluss der Schulausbildung geleistet, sofern für diese Kinder oder Jugendlichen ein Anspruch auf Familienbeihilfe nach dem Familienlastenausgleichsgesetz 1967, BGBl. Nr. 376/1967, besteht, oder für den Fall der Teilnahme an Maßnahmen am Übergang von Schule, Ausbildung und Beruf.“
* **§ 3c Abs 1 Satz 3 und 4 LWA-G:** „Die Zuwendungen gebühren nicht, wenn die Voraussetzungen für eine Leistung gemäß § 3b erfüllt sind. Auf die Zuwendung besteht kein Rechtsanspruch.“
* **§ 3c Abs 5a LWA-G** (Beträge): „21 928 Euro bei einer unterhaltspflichtigen Person im Haushalt“ „32 891 Euro bei zwei unterhaltspflichtigen Personen im Haushalt“ „43 856 Euro bei zwei unterhaltspflichtigen Personen, die nicht im selben Haushalt leben.“
* **§ 4 Abs 1 LWA-G:** „Zuwendungen nach diesem Abschnitt gelten als Leistung im Sinne des § 7 Abs. 5a des Sozialhilfe-Grundsatzgesetzes“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt: § 3c gilt erst seit 1. Jänner 2027 und gewährt keinen Rechtsanspruch.

## Spannungen

### Vermerk des RIS zu § 4 Abs 1

**Art:** Novelle.
**Wortlaut:** § 4 Abs 1 LWA-G nennt im RIS weiter ‚BGBI. 1 Nr. 41/2019‘; ein Vermerk sagt, Art 3 Z 6 der Novelle 148/2026 habe nicht
durchgeführt werden können. Die Sache (nicht anrechenbar nach § 7 Abs 5a SH-GG) bleibt gleich.
**Rechtsprechung:** Keine (nicht abgefragt).
**Modell:** Die Rechtsfolge ist nur festgehalten, nicht gerechnet.

## Befunde

* **300 Euro oder Schulstartpaket, nie beides (`lwag_sozialhilfe_schliesst_3c_aus`):** Sind die Voraussetzungen des § 3b erfüllt, gebühren
  die 300 Euro des § 3c nicht.
* **Kein Rechtsanspruch (`lwag_nie_ein_anspruch`):** Auch wenn alle Voraussetzungen erfüllt sind, gibt es keinen Anspruch.
* **Alter (`lwag_sechs_bis_siebzehn`):** Ohne Maßnahme am Übergang von Schule zu Beruf zählen Kinder von 6 bis 17; mit ihr bis 23.
* **Maßnahmen im AMS-Auftrag brauchen die Einkommensprüfung, NEBA nicht (`lwag_neba_ohne_einkommenspruefung`).**

## Annahmen und Lesarten

* ‚Verringerte Teilhabechancen‘ sind die Fälle der Abs 3 bis 6 (Leistungsbezug, NEBA, Einkommensprüfung).
* Die Beträge des § 3c Abs 5a stehen im Gesetz; ab wann die Vervielfachung nach Abs 7 mit dem Faktor nach § 108f ASVG zum ersten Mal
  wirkt, sagt es nicht. Das Modell rechnet die Beträge für 2027.
* § 3c Abs 5a erhöht die Grenze ‚für jedes‘ unterhaltsberechtigte Kind; das begünstigte Kind zählt deshalb mit. Bei eigenem Haushalt
  (Abs 6) gilt die Grenze nach Z 1; ob sie sich für eigene Kinder der begünstigten Person erhöht, ist eine Lesart (das Modell erhöht).
* Alter in vollendeten Jahren; ‚ab Vollendung des 6. Lebensjahres‘ ist 6, ‚noch nicht vollendet‘ beim 18. Geburtstag ist 17.

## Nicht modelliert

* @nicht-modelliert 20011950/p1/abs1/satz1: Zweck des Gesetzes.
* @nicht-modelliert 20011950/p1/abs1/satz2: Aufzählung der Maßnahmen.
* @nicht-modelliert 20011950/p1/abs1/z1: Unterstützung beim Wohnen (§ 2), Bundesmittel an Abwicklungsstellen, nicht gerechnet.
* @nicht-modelliert 20011950/p1/abs1/z2: Verweis auf § 3b.
* @nicht-modelliert 20011950/p1/abs1/z3: Verweis auf § 3c.
* @nicht-modelliert 20011950/p1/abs2: Budgetbeträge des Bundes, kein Anspruch.
* @nicht-modelliert 20011950/p1/abs3: Budgetbeträge des Bundes (60 Millionen Euro 2027, 65 ab 2028), kein Anspruch.
* @nicht-modelliert 20011950/p3b/abs1/satz1: Rahmen (ESF+), Inhalt in `schulstartpaketCent`.
* @nicht-modelliert 20011950/p3b/abs3: Sachleistung, Verwendungszweck.
* @nicht-modelliert 20011950/p3c/abs2/satz1: Form als Sachleistung.
* @nicht-modelliert 20011950/p3c/abs2/satz2: Verwendungszweck.
* @nicht-modelliert 20011950/p3c/abs7: jährliche Aufwertung mit dem Faktor nach § 108f ASVG, erster Zeitpunkt offen.
* @nicht-modelliert 20011950/p3c/abs8/satz1: Einkommensermittlung über die Transparenzdatenbank, Verfahren.
* @nicht-modelliert 20011950/p3c/abs8/satz2: Abfrageberechtigung.
* @nicht-modelliert 20011950/p3c/abs8/satz3: Verarbeitung besonderer Datenkategorien.
* @nicht-modelliert 20011950/p3c/abs9: Nachweis durch Unterlagen, Verfahren.
* @nicht-modelliert 20011950/p4/abs1/satz1: Rechtsfolge: die Zuwendungen sind nicht als Einkommen zu berücksichtigen (§ 7 Abs 5a SH-GG), ohne eigene Rechnung.
* @nicht-modelliert 20011950/p4/abs2/satz1: Rechtsfolge: nicht pfändbar, ohne eigene Rechnung.
* @nicht-modelliert 20011950/p4/abs1/satz2: Bruchstück des RIS-Textes (Zitat der früheren Fassung).
* @nicht-modelliert 20011950/p4/abs1/satz3: Fortsetzung von Satz 1.
* @nicht-modelliert 20011950/p4/abs1/satz4: RIS-Vermerk.
* @nicht-modelliert 20011950/p4/abs2/satz2: RIS-Anmerkung.
* @nicht-modelliert 20011950/p4/abs2/satz3: RIS-Anmerkung.
* @nicht-modelliert 20011950/p5/abs1/satz1: Abwicklung durch geeignete Stellen, Verwaltung.
* @nicht-modelliert 20011950/p5/abs1/satz2: Beratungseinrichtungen ‚können‘.
* @nicht-modelliert 20011950/p5/abs2: Wohnunterstützung nur auf Antrag; § 2 nicht modelliert.
* @nicht-modelliert 20011950/p5/abs3/satz1: Abfrageberechtigung der Abwicklungsstellen.
* @nicht-modelliert 20011950/p5/abs3/z1: Meldeabfrage.
* @nicht-modelliert 20011950/p5/abs3/z2: Meldeabfrage.
* @nicht-modelliert 20011950/p5/abs3/s1: Zeitpunkt der Abfrage.
* @nicht-modelliert 20011950/p5/abs4: Löschung nach spätestens sieben Jahren, Pflicht der Stellen.
* @nicht-modelliert 20011950/p5/abs5: Mittelbereitstellung.
* @nicht-modelliert 20011950/p5/abs6: Rückflüsse an den Bund.
* @nicht-modelliert 20011950/p5/abs7: Abwicklung durch das Sozialministeriumservice ‚kann‘.
* @nicht-modelliert 20011950/p6/abs1/satz1: Richtlinien für § 1 Abs 1 Z 1 (Wohnen).
* @nicht-modelliert 20011950/p6/abs1/satz2: Inhalt der Richtlinien.
* @nicht-modelliert 20011950/p6/abs1/z1: Inhalt der Richtlinien.
* @nicht-modelliert 20011950/p6/abs1/z2: Inhalt der Richtlinien.
* @nicht-modelliert 20011950/p6/abs1/z3: Inhalt der Richtlinien.
* @nicht-modelliert 20011950/p6/abs1/z4: Inhalt der Richtlinien.
* @nicht-modelliert 20011950/p6/abs1/z5: Inhalt der Richtlinien.
* @nicht-modelliert 20011950/p6/abs1/z6: Inhalt der Richtlinien.
* @nicht-modelliert 20011950/p6/abs1/z7: Inhalt der Richtlinien.
* @nicht-modelliert 20011950/p6/abs1/z8: Inhalt der Richtlinien.
* @nicht-modelliert 20011950/p6/abs2: Einvernehmen mit dem Finanzminister.
* § 3e (Datenschutz) und die Anlage (welche Einkünfte zählen) sind nicht gerechnet.

## Mutation

`tools/mutiere.py`: alle gültigen Mutanten bis auf einen getötet. Der Überlebende `einkommensgrenze 0` statt `1` ist gleichwertig (`≤ 1`). Der Satz
`lwag_nie_ein_anspruch` hat keinen brechenden Mutanten: Das Ergebnis kennt nur diese zwei Werte.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 3b, 3c, 4 bis 6 LWA-G ab 1. 1. 2027 (300 Euro je Kind, Schulstartpaket, Einkommensgrenzen) | `lwag_sozialhilfe_schliesst_3c_aus`, `lwag_nie_ein_anspruch`, `lwag_sechs_bis_siebzehn`, `lwag_neba_ohne_einkommenspruefung`, `lwag_betraege`

set_option autoImplicit false

namespace AustrianLawLean.LWAG.Zuwendungen

/-- § 3c Abs 1: die jährliche Zuwendung in Cent.
    @key 20011950/p3c/abs1/satz1 -/
def betrag3c : Nat := 30000

/-- § 3b Abs 1: Aufstockung auf 150 Euro im zweiten Halbjahr (Z 1) und weitere 150 Euro im ersten (Z 2), in Cent.
    @key 20011950/p3b/abs1/z1
    @key 20011950/p3b/abs1/z2 -/
def schulstartpaketCent : Nat := 15000 + 15000

/-- § 3b Abs 1 und 2: Voraussetzungen: Primarstufe bis Ende Sekundarstufe 2, unter 24, im Juni oder Dezember in einem Haushalt mit
    Sozialhilfe oder Mindestsicherung.
    @key 20011950/p3b/abs2 -/
def erfuellt3b (alter : Nat) (schuelerPrimarBisSek2 haushaltMitSozialhilfeImJuniOderDezember : Bool) : Bool :=
  schuelerPrimarBisSek2 && decide (alter < 24) && haushaltMitSozialhilfeImJuniOderDezember

/-- Die Angaben zum Kind für § 3c. Alle Beträge in Cent im letztverfügbaren Kalenderjahr. -/
structure Kind where
  /-- Vollendete Lebensjahre. -/
  alter : Nat
  /-- Hauptwohnsitz im Bundesgebiet. -/
  hauptwohnsitzImInland : Bool
  /-- Primarstufe bis Ende Sekundarstufe 2, Schulausbildung noch nicht abgeschlossen. -/
  inSchule : Bool
  /-- Anspruch auf Familienbeihilfe. -/
  familienbeihilfe : Bool
  /-- Effektive Teilnahme an einer AMS-Maßnahme (Abs 4 Z 1). -/
  amsMassnahme : Bool
  /-- Effektive Teilnahme an einem NEBA-Angebot (Abs 4 Z 2). -/
  nebaAngebot : Bool
  /-- Tage der Teilnahme innerhalb der letzten sechs Monate. -/
  teilnahmeTage : Nat
  /-- Voraussetzungen des § 3b erfüllt. -/
  erfuellt3b : Bool
  /-- Ausgleichszulage, Kinderzuschlag oder Schülerbeihilfe im laufenden oder letzten Kalenderjahr (Abs 3), für das Kind oder die
      Unterhaltspflichtigen. -/
  leistungsbezug : Bool
  /-- Eigener Haushalt oder Haushalt mit Dritten (Abs 6). -/
  eigenerHaushalt : Bool
  /-- Gemeinsamer Haushalt mit mindestens einem Unterhaltspflichtigen, von denen einer Erwerbseinkünfte hatte (Abs 5). -/
  mitUnterhaltspflichtigemMitErwerb : Bool
  /-- Zahl der Unterhaltspflichtigen im Haushalt (1 oder 2). -/
  unterhaltspflichtigeImHaushalt : Nat
  /-- Zwei Unterhaltspflichtige, die nicht im selben Haushalt leben (Abs 5a Z 3). -/
  getrenntLebend : Bool
  /-- Zahl der anderen Kinder unter 14, die denselben Personen gegenüber unterhaltsberechtigt sind (das begünstigte Kind zählt
      `hoechsteinkommen` selbst dazu). -/
  weitereKinderUnter14 : Nat
  /-- Zahl solcher anderer Kinder ab 14. -/
  weitereKinderAb14 : Nat
  /-- Maßgebliches Jahres-Nettoeinkommen der Unterhaltspflichtigen (beziehungsweise selbst erwirtschaftetes bei eigenem Haushalt). -/
  jahresNetto : Nat

/-- § 3c Abs 5a Schlussteil: Erhöhung je unterhaltsberechtigtem Kind unter 14, in Cent. -/
def jeKindUnter14 : Nat := 657800

/-- § 3c Abs 5a Schlussteil: Erhöhung je unterhaltsberechtigtem Kind ab 14, in Cent. -/
def jeKindAb14 : Nat := 1096400

/-- § 3c Abs 5a: höchstzulässiges Jahres-Nettoeinkommen in Cent (Beträge 2027 aus dem Gesetz).
    @key 20011950/p3c/abs5a/satz1
    @key 20011950/p3c/abs5a/z1
    @key 20011950/p3c/abs5a/z2
    @key 20011950/p3c/abs5a/z3
    @key 20011950/p3c/abs5a/s1 -/
def einkommensgrenze (unterhaltspflichtige : Nat) (getrennt : Bool) (kinderUnter14 kinderAb14 : Nat) : Nat :=
  (if getrennt then 4385600 else if unterhaltspflichtige ≤ 1 then 2192800 else 3289100) +
    jeKindUnter14 * kinderUnter14 + jeKindAb14 * kinderAb14

/-- § 3c Abs 5a mit Schlussteil und Abs 6: die Grenze für dieses Kind. Der Schlussteil erhöht sie ‚für jedes‘ unterhaltsberechtigte Kind;
    im Haushalt mit Unterhaltspflichtigen zählt daher auch das begünstigte Kind selbst. Bei eigenem Haushalt gilt Z 1. -/
def hoechsteinkommen (k : Kind) : Nat :=
  if k.eigenerHaushalt then einkommensgrenze 1 false k.weitereKinderUnter14 k.weitereKinderAb14
  else einkommensgrenze k.unterhaltspflichtigeImHaushalt k.getrenntLebend
    (k.weitereKinderUnter14 + (if k.alter < 14 then 1 else 0)) (k.weitereKinderAb14 + (if k.alter < 14 then 0 else 1))

/-- § 3c Abs 3, 4 Z 2, 5 und 6: ‚verringerte Teilhabechancen‘: Leistungsbezug oder NEBA ohne Einkommensprüfung; sonst die Prüfung.
    @key 20011950/p3c/abs3/satz1
    @key 20011950/p3c/abs3/z1
    @key 20011950/p3c/abs3/z2
    @key 20011950/p3c/abs3/z3
    @key 20011950/p3c/abs5/satz1
    @key 20011950/p3c/abs5/satz2
    @key 20011950/p3c/abs6/satz1
    @key 20011950/p3c/abs6/satz2 -/
def bedarfNachgewiesen (k : Kind) : Bool :=
  k.leistungsbezug || (k.nebaAngebot && decide (91 ≤ k.teilnahmeTage)) ||
    ((k.eigenerHaushalt || k.mitUnterhaltspflichtigemMitErwerb) && decide (k.jahresNetto ≤ hoechsteinkommen k))

/-- § 3c Abs 4: Teilnahme am Übergang von Schule zu Ausbildung und Beruf, mindestens 91 Tage in den letzten sechs Monaten, bis 24.
    @key 20011950/p3c/abs4/satz1
    @key 20011950/p3c/abs4/z1
    @key 20011950/p3c/abs4/z2 -/
def uebergangsTeilnahme (k : Kind) : Bool :=
  (k.amsMassnahme || k.nebaAngebot) && decide (91 ≤ k.teilnahmeTage) && decide (k.alter < 24)

/-- Ergebnis nach § 3c. Einen Anspruch gibt es nie. -/
inductive Ergebnis where
  /-- Voraussetzungen erfüllt; ‚leistet der Bund‘, ohne Rechtsanspruch, als Sachzuwendung. -/
  | voraussetzungenErfuellt
  /-- Eine Voraussetzung fehlt oder § 3b geht vor. -/
  | keineZuwendung
  deriving DecidableEq, Repr

/-- § 3c: Voraussetzungen der Zuwendung von 300 Euro jährlich.
    @key 20011950/p3c/abs1/satz2
    @key 20011950/p3c/abs1/satz3
    @key 20011950/p3c/abs1/satz4 -/
def pruefen3c (k : Kind) : Ergebnis :=
  let alterGewoehnlich := decide (6 ≤ k.alter) && decide (k.alter < 18) && k.inSchule && k.familienbeihilfe
  if k.hauptwohnsitzImInland && !k.erfuellt3b && (alterGewoehnlich || uebergangsTeilnahme k) && bedarfNachgewiesen k
  then .voraussetzungenErfuellt else .keineZuwendung

/-- § 3c Abs 10: Wer darf beantragen? Jede unterhaltspflichtige Person oder das Kind ab 14.
    @key 20011950/p3c/abs10 -/
def darfBeantragen (unterhaltspflichtig : Bool) (beguenstigtSelbst : Bool) (alter : Nat) : Bool :=
  unterhaltspflichtig || (beguenstigtSelbst && decide (14 ≤ alter))

/-- Muster: 10 Jahre, in der Schule, Familienbeihilfe, mit einer unterhaltspflichtigen Person, die 20 000 Euro netto hatte. -/
def muster : Kind :=
  { alter := 10, hauptwohnsitzImInland := true, inSchule := true, familienbeihilfe := true, amsMassnahme := false,
    nebaAngebot := false, teilnahmeTage := 0, erfuellt3b := false, leistungsbezug := false, eigenerHaushalt := false,
    mitUnterhaltspflichtigemMitErwerb := true, unterhaltspflichtigeImHaushalt := 1, getrenntLebend := false,
    weitereKinderUnter14 := 0, weitereKinderAb14 := 0, jahresNetto := 2000000 }

/-- Beispiele: jede Voraussetzung und Grenze beidseitig. -/
example :
    pruefen3c muster = .voraussetzungenErfuellt ∧
    pruefen3c { muster with hauptwohnsitzImInland := false } = .keineZuwendung ∧
    pruefen3c { muster with familienbeihilfe := false } = .keineZuwendung ∧
    pruefen3c { muster with inSchule := false } = .keineZuwendung ∧
    pruefen3c { muster with erfuellt3b := true } = .keineZuwendung ∧
    pruefen3c { muster with jahresNetto := 2850600 } = .voraussetzungenErfuellt ∧
    pruefen3c { muster with jahresNetto := 2850601 } = .keineZuwendung ∧
    pruefen3c { muster with jahresNetto := 2850601, leistungsbezug := true } = .voraussetzungenErfuellt ∧
    pruefen3c { muster with mitUnterhaltspflichtigemMitErwerb := false } = .keineZuwendung ∧
    pruefen3c { muster with eigenerHaushalt := true, mitUnterhaltspflichtigemMitErwerb := false } = .voraussetzungenErfuellt ∧
    pruefen3c { muster with eigenerHaushalt := true, jahresNetto := 2192801 } = .keineZuwendung ∧
    einkommensgrenze 2 false 1 1 = 5043300 ∧ einkommensgrenze 2 true 0 0 = 4385600 ∧ einkommensgrenze 1 false 1 0 = 2850600 ∧
    erfuellt3b 10 true true = true ∧ erfuellt3b 24 true true = false ∧ erfuellt3b 23 true true = true ∧
    erfuellt3b 10 false true = false ∧ erfuellt3b 10 true false = false ∧
    darfBeantragen true false 5 = true ∧ darfBeantragen false true 14 = true ∧ darfBeantragen false true 13 = false := by
  decide

/-- Wer die Voraussetzungen des § 3b erfüllt, bekommt die 300 Euro nach § 3c nicht, wie alt oder arm auch immer. -/
theorem lwag_sozialhilfe_schliesst_3c_aus (k : Kind) (h : k.erfuellt3b = true) : pruefen3c k = .keineZuwendung := by
  simp [pruefen3c, h]

/-- Auf die Zuwendung besteht kein Rechtsanspruch; das Ergebnis ist nur ‚Voraussetzungen erfüllt‘ oder ‚keine Zuwendung‘. -/
theorem lwag_nie_ein_anspruch (k : Kind) :
    pruefen3c k = .voraussetzungenErfuellt ∨ pruefen3c k = .keineZuwendung := by
  cases pruefen3c k
  · exact Or.inl rfl
  · exact Or.inr rfl

/-- Ohne Maßnahme zählen 6 bis 17 Jahre; mit NEBA-Angebot (91 Tage) auch 18 bis 23, nicht 24. -/
theorem lwag_sechs_bis_siebzehn :
    pruefen3c { muster with alter := 5 } = .keineZuwendung ∧
    pruefen3c { muster with alter := 6 } = .voraussetzungenErfuellt ∧
    pruefen3c { muster with alter := 17 } = .voraussetzungenErfuellt ∧
    pruefen3c { muster with alter := 18 } = .keineZuwendung ∧
    pruefen3c { muster with alter := 23, inSchule := false, familienbeihilfe := false, nebaAngebot := true, teilnahmeTage := 91 }
      = .voraussetzungenErfuellt ∧
    pruefen3c { muster with alter := 24, inSchule := false, familienbeihilfe := false, nebaAngebot := true, teilnahmeTage := 91 }
      = .keineZuwendung ∧
    pruefen3c { muster with alter := 23, inSchule := false, familienbeihilfe := false, nebaAngebot := true, teilnahmeTage := 90 }
      = .keineZuwendung := by
  decide

/-- NEBA-Teilnehmende brauchen keine Einkommensprüfung, Teilnehmende an AMS-Maßnahmen schon. -/
theorem lwag_neba_ohne_einkommenspruefung :
    pruefen3c { muster with alter := 20, nebaAngebot := true, teilnahmeTage := 91, jahresNetto := 100000000 }
      = .voraussetzungenErfuellt ∧
    pruefen3c { muster with alter := 20, amsMassnahme := true, teilnahmeTage := 91, jahresNetto := 100000000 }
      = .keineZuwendung := by
  decide


/-- Die Beträge: 300 Euro je Kind, 300 Euro Schulstartpaket. -/
theorem lwag_betraege : betrag3c = 30000 ∧ schulstartpaketCent = 30000 := by
  decide

/-- Kinderzuschläge zur Grenze, Teilnahmedauer beim NEBA-Angebot und Grenzwert bei eigenem Haushalt. -/
example :
    einkommensgrenze 1 false 2 0 = 3508400 ∧ einkommensgrenze 1 false 0 2 = 4385600 ∧
    pruefen3c { muster with nebaAngebot := true, teilnahmeTage := 90, jahresNetto := 100000000 } = .keineZuwendung ∧
    pruefen3c { muster with nebaAngebot := true, teilnahmeTage := 91, jahresNetto := 100000000 } = .voraussetzungenErfuellt ∧
    pruefen3c { muster with eigenerHaushalt := true, jahresNetto := 2192800 } = .voraussetzungenErfuellt ∧
    pruefen3c { muster with weitereKinderUnter14 := 1, jahresNetto := 3508400 } = .voraussetzungenErfuellt ∧
    pruefen3c { muster with weitereKinderUnter14 := 1, jahresNetto := 3508401 } = .keineZuwendung := by
  decide

/-- Das begünstigte Kind zählt bei der Grenze selbst mit: unter 14 mit 6 578 Euro, ab 14 mit 10 964 Euro; bei eigenem Haushalt nicht. -/
theorem lwag_eigenes_kind_zaehlt_mit :
    hoechsteinkommen muster = 2850600 ∧ hoechsteinkommen { muster with alter := 13 } = 2850600 ∧
    hoechsteinkommen { muster with alter := 14 } = 3289200 ∧
    hoechsteinkommen { muster with unterhaltspflichtigeImHaushalt := 2, weitereKinderAb14 := 1 } = 5043300 ∧
    hoechsteinkommen { muster with unterhaltspflichtigeImHaushalt := 2, getrenntLebend := true } = 5043400 ∧
    hoechsteinkommen { muster with alter := 17, eigenerHaushalt := true } = 2192800 ∧
    hoechsteinkommen { muster with alter := 17, eigenerHaushalt := true, weitereKinderUnter14 := 1 } = 2850600 ∧
    hoechsteinkommen { muster with alter := 17, eigenerHaushalt := true, weitereKinderAb14 := 1 } = 3289200 ∧
    hoechsteinkommen { muster with alter := 14, weitereKinderAb14 := 1, weitereKinderUnter14 := 1 } = 5043400 := by
  decide

end AustrianLawLean.LWAG.Zuwendungen
