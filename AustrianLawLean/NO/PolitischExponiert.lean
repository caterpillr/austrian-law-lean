import AustrianLawLean.NO.Wirkungskreis
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Notare: politisch exponierte Personen (§ 36f NO)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, Notariatsordnung (NO, Gesetzesnummer `10001677`): § 36f (`NOR40196783`)

Zitate:
* **§ 36f NO:**
  * § 36f Abs 1 Satz 1: „Bei Vorliegen eines der in § 36a Abs. 1 angeführten Geschäfte hat der Notar im Rahmen seiner Identifizierungspflicht zu prüfen, ob die Partei eine politisch exponierte Person im Sinne von Abs. 2, ein Familienmitglied einer solchen Person (Abs. 3) oder eine einer solchen Person bekanntermaßen nahestehende Person (Abs. 4) ist.“
  * § 36f Abs 1 Satz 2: „Zu diesem Zweck muss er über angemessene, risikobasierte Verfahren verfügen, an Hand derer dies bestimmt werden kann.“
  * § 36f Abs 2 Satz 1: „Politisch exponierte Personen sind natürliche Personen, die wichtige öffentliche Ämter ausüben oder ausgeübt haben; dazu zählen insbesondere:“
  * § 36f Abs 2 Z 1: „Staatschefs, Regierungschefs, Minister, stellvertretende Minister und Staatssekretäre; im Inland betrifft dies insbesondere den Bundespräsidenten, den Bundeskanzler und die Mitglieder der Bundesregierung und der Landesregierungen;“
  * § 36f Abs 2 Z 2: „Parlamentsabgeordnete oder Mitglieder vergleichbarer Gesetzgebungsorgane; im Inland betrifft dies insbesondere die Abgeordneten des Nationalrates und des Bundesrates;“
  * § 36f Abs 2 Z 3: „Mitglieder der Führungsgremien politischer Parteien; im Inland betrifft dies insbesondere Mitglieder der Führungsgremien von im Nationalrat vertretenen politischen Parteien;“
  * § 36f Abs 2 Z 4: „Mitglieder von obersten Gerichtshöfen, Verfassungsgerichtshöfen oder sonstigen hohen Gerichten, gegen deren Entscheidungen, von außergewöhnlichen Umständen abgesehen, kein Rechtsmittel mehr eingelegt werden kann; im Inland betrifft dies insbesondere Richter des Verfassungsgerichtshofs, des Verwaltungsgerichtshofs und des Obersten Gerichtshofs;“
  * § 36f Abs 2 Z 5: „Mitglieder von Rechnungshöfen oder der Leitungsorgane von Zentralbanken; im Inland betrifft dies insbesondere den Präsidenten des Rechnungshofs sowie die Direktoren der Landesrechnungshöfe und Mitglieder des Direktoriums der Oesterreichischen Nationalbank;“
  * § 36f Abs 2 Z 6: „Botschafter, Geschäftsträger und hochrangige Offiziere der Streitkräfte; im Inland sind hochrangige Offiziere der Streitkräfte insbesondere Militärpersonen ab dem Dienstgrad Generalleutnant;“
  * § 36f Abs 2 Z 7 Satz 1: „Mitglieder der Verwaltungs-, Leitungs- oder Aufsichtsorgane staatseigener Unternehmen; im Inland betrifft dies insbesondere Unternehmen, bei denen der Bund mit mindestens 50 vH des Stamm-, Grund- oder Eigenkapitals beteiligt ist oder die der Bund alleine betreibt oder die der Bund durch finanzielle oder sonstige wirtschaftliche oder organisatorische Maßnahmen tatsächlich beherrscht; bei Unternehmen an denen ein Land mit mindestens 50 vH des Stamm-, Grund- oder Eigenkapitals beteiligt ist oder die ein Land alleine betreibt oder die ein Land durch finanzielle oder sonstige wirtschaftliche oder organisatorische Maßnahmen tatsächlich beherrscht – sofern der jährliche Gesamtumsatz eines solchen Unternehmens 1 000 000 Euro übersteigt – der Vorstand bzw. die Geschäftsführung.“
  * § 36f Abs 2 Z 7 Satz 2: „Der jährliche Gesamtumsatz bestimmt sich nach den jährlichen Umsatzerlösen aus dem letzten festgestellten Jahresabschluss.“
  * § 36f Abs 2 Z 8: „Direktoren, stellvertretende Direktoren und Mitglieder des Leitungsorgans oder eine vergleichbare Funktion bei einer internationalen Organisation.“
  * § 36f Abs 2 Schlussteil: „Keine der unter Z 1 bis 8 angeführten öffentlichen Funktionen umfasst Funktionsträger mittleren oder niedrigeren Ranges.“
  * § 36f Abs 3 Satz 1: „Familienmitglieder politisch exponierter Personen sind insbesondere:“
  * § 36f Abs 3 Z 1: „der Ehegatte einer politisch exponierten Person, eine dem Ehegatten einer politisch exponierten Person gleichgestellte Person oder der Lebensgefährte im Sinn von § 72 Abs. 2 StGB;“
  * § 36f Abs 3 Z 2: „die Kinder (einschließlich Wahl- und Pflegekinder) einer politisch exponierten Person und deren Ehegatten, den Ehegatten gleichgestellte Personen oder Lebensgefährten im Sinn von § 72 Abs. 2 StGB;“
  * § 36f Abs 3 Z 3: „die Eltern einer politisch exponierten Person.“
  * § 36f Abs 4 Satz 1: „Politisch exponierten Personen bekanntermaßen nahestehende Personen sind“
  * § 36f Abs 4 Z 1: „natürliche Personen, die bekanntermaßen gemeinsam mit einer politisch exponierten Person wirtschaftliche Eigentümer von juristischen Personen oder vergleichbar vereinbarten Strukturen sind oder sonstige enge Geschäftsbeziehungen zu einer politisch exponierten Person unterhalten, oder“
  * § 36f Abs 4 Z 2: „natürliche Personen, die alleiniger wirtschaftlicher Eigentümer einer juristischen Person oder einer vergleichbar vereinbarten Struktur sind, welche bekanntermaßen de facto zugunsten einer politisch exponierten Person errichtet wurde.“
  * § 36f Abs 5 Satz 1: „Ein Auftragsverhältnis mit einer politisch exponierten Person darf nur nach vorheriger Zustimmung eines Notars oder Notariatssubstituten eingegangen werden.“
  * § 36f Abs 5 Satz 2: „Ist die Partei oder der wirtschaftliche Eigentümer eine politisch exponierte Person, so hat der Notar angemessene Maßnahmen zu ergreifen, um die Herkunft der Mittel zu prüfen, die im Rahmen der Geschäftsbeziehung oder der Transaktion eingesetzt werden, und die Geschäftsbeziehung einer verstärkten fortlaufenden Überwachung zu unterziehen.“
  * § 36f Abs 5 Satz 3: „Eine entsprechende Verpflichtung des Notars besteht auch dann, wenn die Partei oder der wirtschaftliche Eigentümer innerhalb der letzten zwölf Monate vor Anknüpfung der Geschäftsbeziehung eine politisch exponierte Person war.“
  * § 36f Abs 6: „Abs. 5 erster und zweiter Satz gilt entsprechend für Familienmitglieder politisch exponierter Personen und für politisch exponierten Personen bekanntermaßen nahestehende Personen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz unter ‚NO §36f‘: 0 Treffer. Nicht abgefragt: VwGH, VfGH.

## Spannungen

**Wortlautfragen:**
* § 36f Abs 2 Satz 1 zählt auch zu den exponierten Personen, die ein Amt ‚ausgeübt haben‘, ohne Frist; Abs 5 Satz 3 nennt daneben eigens die letzten zwölf Monate. Ob eine länger zurückliegende Funktion die Pflichten des Abs 5 auslöst, lässt der Text offen.
* § 36f Abs 6 erstreckt nur Abs 5 Satz 1 und 2 auf Familie und nahestehende Personen; zur früheren Funktion einer Bezugsperson sagt er nichts.

## Befunde

* **Ausweis- und Herkunftsfragen:** Bei einer amtierenden politisch exponierten Person, ihrer Familie oder nahestehenden Personen braucht der Auftrag die Zustimmung eines Notars und die Prüfung, woher die Mittel stammen (`no_pep_pflichten_beispiele`).

## Annahmen

* Mittlere und niedrigere Ränge sind ausgenommen; welcher Rang vorliegt, ist Eingabe.
* Lebensgefährten und gleichgestellte Personen (§ 72 Abs 2 StGB) sind als Beziehung Eingabe.

## Nicht modelliert

* @nicht-modelliert p36f/abs1/satz2: Verfahren zur Feststellung, ohne Rechenregel.
* @nicht-modelliert p36f/abs2/z7/satz2: Der Umsatz des Jahresabschlusses ist Eingabe (`umsatzEuro`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 36f NO (Ämter, Familie, Nahestehende, Zustimmung und Herkunft der Mittel) | `no_pep_amt_beispiele`, `no_pep_familie_beispiele`, `no_pep_pflichten_beispiele`

namespace AustrianLawLean.NO.PolitischExponiert

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.NO.Wirkungskreis (abFassung)

/-! ## § 36f Abs 2: Die Ämter -/

/-- Das öffentliche Amt. -/
inductive Amt36f where
  /-- Z 1. -/
  | regierung
  /-- Z 2. -/
  | parlament
  /-- Z 3. -/
  | parteifuehrung
  /-- Z 4: hohes Gericht, gegen dessen Entscheidungen (außer unter außergewöhnlichen Umständen) kein Rechtsmittel mehr möglich ist. -/
  | hoechstgericht
  /-- Z 5: Rechnungshof oder Leitungsorgan einer Zentralbank. -/
  | rechnungshofZentralbank
  /-- Z 6: Botschafter, Geschäftsträger. -/
  | diplomat
  /-- Z 6: Offizier der Streitkräfte; `generalleutnantOderHoeher` für das Inland. -/
  | offizier (inland hochrangig generalleutnantOderHoeher : Bool)
  /-- Z 7: Organ eines staatseigenen Unternehmens: Bundesanteil bzw. alleiniger Betrieb oder Beherrschung; Land mit Umsatz; `vorstandOderGf`: Vorstand oder Geschäftsführung. -/
  | staatsunternehmen (bund land vorstandOderGf : Bool) (umsatzEuro : Nat)
  /-- Z 8: Direktor, stellvertretender Direktor oder Leitungsorgan einer internationalen Organisation. -/
  | internationaleOrganisation
  | sonstiges
  deriving DecidableEq, Repr

/-- **§ 36f Abs 2:** Ist dies ein wichtiges öffentliches Amt? Mittlere und niedrigere Ränge nie; außer der Aufzählung offen (‚insbesondere‘). Ein Offizier im Inland ist es jedenfalls ab Generalleutnant, sonst bei hohem Rang offen. Ein Unternehmen des Bundes: Verwaltungs-,
    Leitungs- und Aufsichtsorgane. Bei einem Landesunternehmen über 1 000 000 Euro Umsatz nennt Z 7 im Inland den Vorstand oder die Geschäftsführung; ‚insbesondere‘ (Satz 1 und Z 7) schließt andere Organe und kleinere Unternehmen nicht aus, dort offen.
    * @key p36f/abs2/satz1
    * @key p36f/abs2/z1
    * @key p36f/abs2/z2
    * @key p36f/abs2/z3
    * @key p36f/abs2/z4
    * @key p36f/abs2/z5
    * @key p36f/abs2/z6
    * @key p36f/abs2/z7/satz1
    * @key p36f/abs2/z8
    * @key p36f/abs2/s1 -/
def wichtigesAmt36f (mittlererOderNiedrigerRang : Bool) : Amt36f → Wertung
  | a =>
    if mittlererOderNiedrigerRang then .nein else
    match a with
    | .regierung | .parlament | .parteifuehrung | .hoechstgericht | .rechnungshofZentralbank | .diplomat | .internationaleOrganisation => .ja
    | .offizier inland hoch gl => if inland && gl then .ja else if hoch then (if inland then .offen else .ja) else .offen
    | .staatsunternehmen bund land vorstand umsatz =>
      if bund then .ja else if land && 1000000 < umsatz && vorstand then .ja else .offen
    | .sonstiges => .offen

theorem no_pep_amt_beispiele :
    wichtigesAmt36f false .regierung = .ja ∧ wichtigesAmt36f false .parlament = .ja ∧ wichtigesAmt36f false .parteifuehrung = .ja ∧ wichtigesAmt36f false .hoechstgericht = .ja ∧
    wichtigesAmt36f false .rechnungshofZentralbank = .ja ∧ wichtigesAmt36f false .diplomat = .ja ∧ wichtigesAmt36f false .internationaleOrganisation = .ja ∧ wichtigesAmt36f true .regierung = .nein ∧
    wichtigesAmt36f false (.offizier true true true) = .ja ∧ wichtigesAmt36f false (.offizier true true false) = .offen ∧ wichtigesAmt36f false (.offizier false true false) = .ja ∧
    wichtigesAmt36f false (.offizier true false false) = .offen ∧ wichtigesAmt36f false (.offizier false false true) = .offen ∧
    wichtigesAmt36f false (.staatsunternehmen true false false 0) = .ja ∧ wichtigesAmt36f false (.staatsunternehmen false true true 1000001) = .ja ∧
    wichtigesAmt36f false (.staatsunternehmen false true true 1000000) = .offen ∧ wichtigesAmt36f false (.staatsunternehmen false true false 2000000) = .offen ∧
    wichtigesAmt36f false (.staatsunternehmen false false true 2000000) = .offen ∧ wichtigesAmt36f false .sonstiges = .offen := by decide

/-! ## § 36f Abs 3 und 4: Familie und Nahestehende -/

/-- Die Beziehung zu einer politisch exponierten Person. -/
inductive Beziehung36f where
  /-- Ehegatte, Gleichgestellter oder Lebensgefährte (§ 72 Abs 2 StGB). -/
  | partner
  /-- Kind (auch Wahl- oder Pflegekind). -/
  | kind
  /-- Ehegatte, Gleichgestellter oder Lebensgefährte eines Kindes. -/
  | partnerEinesKindes
  | elternteil
  /-- Abs 4 Z 1: bekanntermaßen gemeinsam wirtschaftlicher Eigentümer oder sonst enge Geschäftsbeziehung. -/
  | gemeinsameEigentuemerOderEngeGeschaefte
  /-- Abs 4 Z 2: alleiniger Eigentümer einer de facto für die exponierte Person errichteten Struktur. -/
  | strohstruktur
  | andere
  deriving DecidableEq, Repr

/-- **§ 36f Abs 3:** Familienmitglied? Die Aufzählung ist ‚insbesondere‘, außerhalb offen.
    * @key p36f/abs3/satz1
    * @key p36f/abs3/z1
    * @key p36f/abs3/z2
    * @key p36f/abs3/z3 -/
def familienmitglied36f : Beziehung36f → Wertung
  | .partner | .kind | .partnerEinesKindes | .elternteil => .ja
  | _ => .offen

/-- **§ 36f Abs 4:** Bekanntermaßen nahestehende Person? Abs 4 nennt abschließend zwei Fälle.
    * @key p36f/abs4/satz1
    * @key p36f/abs4/z1
    * @key p36f/abs4/z2 -/
def nahestehend36f : Beziehung36f → Bool
  | .gemeinsameEigentuemerOderEngeGeschaefte | .strohstruktur => true
  | _ => false

theorem no_pep_familie_beispiele :
    familienmitglied36f .partner = .ja ∧ familienmitglied36f .kind = .ja ∧ familienmitglied36f .partnerEinesKindes = .ja ∧ familienmitglied36f .elternteil = .ja ∧ familienmitglied36f .andere = .offen ∧
    familienmitglied36f .strohstruktur = .offen ∧ nahestehend36f .gemeinsameEigentuemerOderEngeGeschaefte = true ∧ nahestehend36f .strohstruktur = true ∧ nahestehend36f .partner = false ∧
    nahestehend36f .andere = false := by decide

/-! ## § 36f Abs 1, 5 und 6: Pflichten -/

/-- Wie die Bezugsperson (die exponierte Person, zu der die Partei gehört) zum Amt steht. -/
inductive Bezug36f where
  | amtsinhaber
  /-- Hat das Amt nicht mehr. -/
  | frueher
  deriving DecidableEq, Repr

/-- Wer die Partei oder der wirtschaftliche Eigentümer ist. -/
inductive Status36f where
  | amtsinhaber
  /-- Hat das Amt nicht mehr; Tag des Amtsendes. -/
  | frueher (amtsende : Datum)
  /-- Familienmitglied oder nahestehende Person; `bezug`: der Stand der Person, zu der der Bezug besteht. -/
  | familieOderNahestehend (bezug : Bezug36f)
  | keinBezug
  deriving DecidableEq, Repr

/-- Die Pflichten nach Abs 5. -/
structure Pflichten36f where
  /-- Abs 5 Satz 1: Zustimmung eines Notars oder Notariatssubstituten vor dem Eingehen des Auftragsverhältnisses. -/
  zustimmungNotar : Wertung
  /-- Abs 5 Satz 2 und 3: Herkunft der Mittel prüfen und verstärkt überwachen. -/
  herkunftUndUeberwachung : Wertung
  deriving DecidableEq, Repr

/-- **§ 36f Abs 5 und 6:** Welche Pflichten löst die Person aus? Amtsinhaber und Familie/Nahestehende eines Amtsinhabers: beide. Familie/Nahestehende eines Ehemaligen: offen (Abs 6 erstreckt nur Abs 5 Satz 1 und 2 und sagt zur früheren Funktion der Bezugsperson nichts). Ehemalige innerhalb von zwölf Monaten vor der Anknüpfung: Mittelherkunft und Überwachung; die Zustimmung und ein längeres Zurückliegen lässt
    der Text offen. `none` vor dem 16. September 2017.
    * @key p36f/abs5/satz1
    * @key p36f/abs5/satz2
    * @key p36f/abs5/satz3
    * @key p36f/abs6 -/
def pflichten36f (stichtag : Datum) (s : Status36f) (anknuepfung : Datum) : Option Pflichten36f :=
  abFassung ⟨2017, 9, 16⟩ stichtag <|
    match s with
    | .amtsinhaber | .familieOderNahestehend .amtsinhaber => ⟨.ja, .ja⟩
    | .familieOderNahestehend .frueher => ⟨.offen, .offen⟩
    | .frueher e => ⟨.offen, if Datum.le anknuepfung (Datum.plusMonate e 12) then .ja else .offen⟩
    | .keinBezug => ⟨.nein, .nein⟩

/-- **§ 36f Abs 1 Satz 1:** Bei Geschäften des § 36a Abs 1 ist die Exponierung zu prüfen.
    * @key p36f/abs1/satz1 -/
def pruefungNoetig36f (geschaeft36a : Bool) : Ausgang := if geschaeft36a then .besteht else .nichtGeregelt

theorem no_pep_pflichten_beispiele :
    pflichten36f ⟨2026, 12, 24⟩ .amtsinhaber ⟨2026, 12, 24⟩ = some ⟨.ja, .ja⟩ ∧ pflichten36f ⟨2026, 12, 24⟩ (.familieOderNahestehend .amtsinhaber) ⟨2026, 12, 24⟩ = some ⟨.ja, .ja⟩ ∧
    pflichten36f ⟨2026, 12, 24⟩ (.familieOderNahestehend .frueher) ⟨2026, 12, 24⟩ = some ⟨.offen, .offen⟩ ∧
    pflichten36f ⟨2026, 12, 24⟩ (.frueher ⟨2025, 12, 24⟩) ⟨2026, 12, 24⟩ = some ⟨.offen, .ja⟩ ∧ pflichten36f ⟨2026, 12, 24⟩ (.frueher ⟨2025, 12, 23⟩) ⟨2026, 12, 24⟩ = some ⟨.offen, .offen⟩ ∧
    pflichten36f ⟨2026, 12, 24⟩ .keinBezug ⟨2026, 12, 24⟩ = some ⟨.nein, .nein⟩ ∧ pflichten36f ⟨2017, 9, 15⟩ .amtsinhaber ⟨2017, 9, 15⟩ = none ∧
    pflichten36f ⟨2017, 9, 16⟩ .amtsinhaber ⟨2017, 9, 16⟩ = some ⟨.ja, .ja⟩ ∧ pruefungNoetig36f true = .besteht ∧ pruefungNoetig36f false = .nichtGeregelt := by decide

end AustrianLawLean.NO.PolitischExponiert
