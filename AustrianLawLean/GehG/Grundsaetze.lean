import AustrianLawLean.GehG.Bezuege
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# GehG 1956 §§ 1, 2, 4, 5, 6, 13, 13a, 13b: Anwendungsbereich, Kinderzuschuss, Suspendierung, Rückersatz, Verjährung

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gehaltsgesetz 1956 (GehG 1956, Gesetzesnummer `10008163`) § 1 (`NOR12094257`), § 2 (`NOR40256454`), § 4 (`NOR40213828`), § 5 (`NOR40172390`), § 6 (`NOR40145383`), § 13 (`NOR40031043`), § 13a (`NOR40103624`), § 13b (`NOR12096521`).

Zitate:
* **§ 1 GehG** (`p1/abs1`): „Dieses Bundesgesetz findet auf alle Bundesbeamten des Dienststandes Anwendung.“
* **§ 1 GehG** (`p1/abs3`): „Der Abschnitt I dieses Bundesgesetzes findet auf alle Beamten Anwendung, soweit nicht in den folgenden Abschnitten etwas anderes bestimmt ist.“
* **§ 5 GehG** (`p5/t1`): „Folgende Bestimmungen dieses Bundesgesetzes sind auf eingetragene Partnerinnen und Partner von Beamtinnen oder Beamten nach dem Bundesgesetz über die eingetragene Partnerschaft (Eingetragene Partnerschaft-Gesetz – EPG), BGBl. I Nr. 135/2009, sinngemäß anzuwenden: § 10 Abs. 4 Z 1 lit. c, § 21a Z 7, § 21d Z 3, § 21g Abs. 11, § 26 Abs. 3 und § 112e Abs. 3.“
* **§ 4 GehG** (`p4/abs2`): „Für ein Kind, das seit dem Zeitpunkt, in dem der Anspruch auf den Kinderzuschuss nach Abs. 1 wegfällt, infolge Krankheit oder Behinderung erwerbsunfähig ist, gebührt der Kinderzuschuss, wenn weder das Kind noch dessen Ehegattin oder Ehegatte oder eingetragene Partnerin oder eingetragener Partner über eigene Einkünfte gemäß § 2 Abs. 3 des Einkommensteuergesetzes 1988, BGBl. Nr. 400, verfügt, die den Betrag nach § 5 Abs. 2 erster Satz des Allgemeinen Sozialversicherungsgesetzes (ASVG), BGBl. Nr. 189/1955, monatlich übersteigen.“
* **§ 4 GehG** (`p4/abs8`): „Abweichend von Abs. 1 gebührt Beamtinnen und Beamten, die nach § 21 im Ausland verwendet werden oder innerhalb der letzten vier Jahre im Ausland verwendet wurden, für jedes Kind ein Kinderzuschuss, wenn für dieses Kind lediglich aufgrund des Aufenthaltsortes des Kindes, der Beamtin oder des Beamten oder der Ehegattin oder des Ehegatten oder der eingetragenen Partnerin oder des eingetragenen Partners keine Familienbeihilfe bezogen wird.“
* **§ 6 GehG** (`p6/abs3/satz2`): „Maßgebend ist, wenn die Änderungen keiner bescheidmäßigen Verfügung bedürfen, der Tag des die Änderung bewirkenden Ereignisses, wenn sie durch Bescheid verfügt werden, der im Bescheid festgesetzte Tag oder, wenn ein solcher nicht festgesetzt ist, der Tag des Eintrittes der Rechtskraft des Bescheides.“
* **§ 13 GehG** (`p13/s1`): „Treffen diese Voraussetzungen nicht zu, so sind die infolge der Kürzung einbehaltenen Beträge dem Beamten nachzuzahlen.“
* **§ 13b GehG** (`p13b/abs1`): „Der Anspruch auf Leistungen verjährt, wenn er nicht innerhalb von drei Jahren geltend gemacht wird, nachdem die anspruchsbegründende Leistung erbracht worden oder der anspruchsbegründende Aufwand entstanden ist.“
* **§ 13b GehG** (`p13b/abs2`): „Das Recht auf Rückforderung zu Unrecht entrichteter Leistungen (§ 13a) verjährt nach drei Jahren ab ihrer Entrichtung.“
* **§ 13b GehG** (`p13b/abs4`): „Die Bestimmungen des bürgerlichen Rechtes über die Hemmung und Unterbrechung der Verjährung sind mit der Maßgabe anzuwenden, daß die Geltendmachung eines Anspruches im Verwaltungsverfahren einer Klage gleichzuhalten ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Die Module `GehG.Bezuege` (§§ 3, 4, 6, 7, 13a) und `BDG.Disziplinar` (Suspendierung und Bezugskürzung) ergänzen dieses Modul; dessen Rechnungen werden dort nicht wiederholt.

## Rechtsprechung

Abgefragt (nur Rechtssätze): `ris.py judikatur "GehG §13b" --gericht Vwgh` (nicht mit Text gelesen). **VwGH Ra 2021/12/0041 (ECLI:AT:VWGH:2023:RA2021120041.L02)** (Treffer zu § 13e): »Der Eintritt der Verjährung führt - wie sich aus § 13b Abs. 3 GehG 1956 ergibt - nicht zum Erlöschen eines Anspruches, sondern bewirkt lediglich, dass sich dieser in eine Naturalobligation verwandelt.« Das Modell spricht deshalb vom Verjähren, nicht vom Erlöschen. Zu §§ 1, 2, 4, 5, 13: nicht abgefragt.

## Spannungen

**Wortlaut:** § 13b Abs 4 wendet die bürgerlich-rechtlichen Bestimmungen über Hemmung und Unterbrechung an, ohne sie aufzuzählen; das Modell führt sie als Eingabe.

## Befunde

* Wird die Frist am Wochenende beendet, ist der nächste Werktag offen (`gehg_verjaehrung_drei_jahre`).
* Eine Nachzahlung nach der Suspendierung gibt es erst nach Abschluss aller Verfahren (`gehg_suspendierung_nachzahlung`).

## Annahmen

Für §§ 1 bis 6 sind die Personen Beamtinnen und Beamte des Bundes (Dienststand); für andere antworten die Funktionen `offen` oder `nichtGeregelt`. Bei § 4 Abs 8 verlangt das Modell die Kindeseigenschaft nach Abs 1 Satz 2 (**Lesart**).

## Nicht modelliert

* Die Fristenunterbrechungen des Jahres 2020 (COVID-19) sind bei der Verjährung nicht eingerechnet; kommt eine in Betracht, ist `hemmungOderUnterbrechung`
  mit `offen` einzugeben.
* § 2 ist nur als Aufzählung modelliert; welche Bezüge je Gruppe gebühren, steht in den besonderen Abschnitten.
* Die Geringfügigkeitsgrenze nach § 5 Abs 2 ASVG ist Eingabe, ebenso die Entscheidung, welche Person vorgeht (`GehG.Bezuege.gehtVor`).
* Keine Rechnung zur Höhe der Nachzahlung nach § 13.
@nicht-modelliert p13a/abs2/satz2: die Rücksicht auf die wirtschaftlichen Verhältnisse bei der Ratenhöhe ist Ermessen; die Rate ist Eingabe
@nicht-modelliert p6/abs3/satz3: Anmerkung zu den aufgehobenen Abs 4 und 5, kein Normtext

Mutation: 72 von 72 gültigen Mutanten getötet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2, 4, 5, 6 Abs 3, 13, 13a, 13b GehG 1956, VwGH Ra 2021/12/0041 | `gehg_kinderzuschuss_voraussetzungen`, `gehg_massgebender_tag`, `gehg_suspendierung_nachzahlung`, `gehg_verjaehrung_drei_jahre`

namespace AustrianLawLean.GehG.Grundsaetze

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-! ## Anwendungsbereich, Einteilung, eingetragene Partnerschaft (§§ 1, 2, 5) -/

/-- § 1 Abs 1 und 2 GehG: Das Gesetz gilt für Bundesbeamtinnen und Bundesbeamte des Dienststandes. Für alle anderen (Vertragsbedienstete, Landes- und
    Gemeindebedienstete, Ruhestand) antwortet das Gesetz nicht: `offen`.
    @key p1/abs1 @key p1/abs2 -/
def anwendbar (bundesbeamterDesDienststandes : Bool) : Wertung := if bundesbeamterDesDienststandes then .ja else .offen

example : anwendbar true = .ja ∧ anwendbar false = .offen := by decide

/-- § 1 Abs 3 GehG: Der Abschnitt I gilt für alle Beamtinnen und Beamten, soweit die folgenden Abschnitte nichts anderes bestimmen. Ob ein besonderer
    Abschnitt etwas anderes bestimmt, ist Eingabe; dann geht dieser vor.
    @key p1/abs3 -/
def abschnittEinsGilt (beamter abweichungImBesonderenAbschnitt : Bool) : Wertung :=
  if !beamter then .offen else .ofBool (!abweichungImBesonderenAbschnitt)

example : abschnittEinsGilt true false = .ja ∧ abschnittEinsGilt true true = .nein ∧ abschnittEinsGilt false false = .offen := by decide

/-- § 2 GehG: Die Besoldungsgruppen, nach deren Zugehörigkeit sich die Bezüge richten. `verwaltungsdienstAlt` (Z 1 lit b) sind die Beamten der
    Allgemeinen Verwaltung und in handwerklicher Verwendung.
    @key p2/t1/satz1 @key p2/z1/lita @key p2/z1/litb @key p2/z2 @key p2/z3 @key p2/z3a @key p2/z4 @key p2/z5/lita @key p2/z5/litb
    @key p2/z6/lita @key p2/z6/litb @key p2/z7/lita @key p2/z7/litb @key p2/z8 @key p2/z9 @key p2/z10 -/
inductive Besoldungsgruppe where
  | allgemeinerVerwaltungsdienst | verwaltungsdienstAlt | richterUndStaatsanwaelte | universitaetslehrer | hochschullehrpersonen | lehrer
  | schulqualitaetsmanagement | inspektoren | exekutivdienst | wachebeamte | militaerischerDienst | berufsoffiziere | postUndFernmeldewesen
  | krankenpflege | fernmeldebehoerde
  deriving DecidableEq, Repr

/-- § 2: Die Ziffer der Aufzählung, aus der die Besoldungsgruppe stammt. -/
def ziffer : Besoldungsgruppe → String
  | .allgemeinerVerwaltungsdienst => "1a" | .verwaltungsdienstAlt => "1b" | .richterUndStaatsanwaelte => "2" | .universitaetslehrer => "3"
  | .hochschullehrpersonen => "3a" | .lehrer => "4" | .schulqualitaetsmanagement => "5a" | .inspektoren => "5b" | .exekutivdienst => "6a"
  | .wachebeamte => "6b" | .militaerischerDienst => "7a" | .berufsoffiziere => "7b" | .postUndFernmeldewesen => "8" | .krankenpflege => "9"
  | .fernmeldebehoerde => "10"

example : ([.allgemeinerVerwaltungsdienst, .verwaltungsdienstAlt, .richterUndStaatsanwaelte, .universitaetslehrer, .hochschullehrpersonen, .lehrer,
    .schulqualitaetsmanagement, .inspektoren, .exekutivdienst, .wachebeamte, .militaerischerDienst, .berufsoffiziere, .postUndFernmeldewesen,
    .krankenpflege, .fernmeldebehoerde] : List Besoldungsgruppe).map ziffer =
    ["1a", "1b", "2", "3", "3a", "4", "5a", "5b", "6a", "6b", "7a", "7b", "8", "9", "10"] := by decide

/-- Die Bestimmungen, die § 5 auf eingetragene Partnerinnen und Partner sinngemäß anwendet. -/
inductive Paragraf5Stelle where
  | p10abs4z1litc | p21az7 | p21dz3 | p21gabs11 | p26abs3 | p112eabs3
  /-- Eine andere Bestimmung des Gesetzes. -/
  | andere
  deriving DecidableEq, Repr

/-- § 5 GehG: Ist die Bestimmung auf eingetragene Partnerinnen und Partner von Beamtinnen oder Beamten sinngemäß anzuwenden? Für nicht aufgezählte
    Bestimmungen sagt § 5 nichts (`offen`, kein Umkehrschluss).
    @key p5/t1 -/
def partnerschaftSinngemaess (s : Paragraf5Stelle) : Wertung := match s with
  | .andere => .offen
  | _ => .ja

example : partnerschaftSinngemaess .p10abs4z1litc = .ja ∧ partnerschaftSinngemaess .p21az7 = .ja ∧ partnerschaftSinngemaess .p21dz3 = .ja ∧
    partnerschaftSinngemaess .p21gabs11 = .ja ∧ partnerschaftSinngemaess .p26abs3 = .ja ∧ partnerschaftSinngemaess .p112eabs3 = .ja ∧
    partnerschaftSinngemaess .andere = .offen := by decide

/-! ## Kinderzuschuss: wer als Kind zählt und wann er gebührt (§ 4) -/

/-- Art des Kindes (§ 4 Abs 1 Satz 2). -/
inductive Kindart where
  | eigenes | legitimiertes | wahlkind
  /-- Sonstiges Kind: zählt nur mit Haushaltszugehörigkeit und überwiegender Kostentragung. -/
  | sonstiges (haushalt ueberwiegendeKosten : Bool)
  deriving DecidableEq, Repr

/-- § 4 Abs 1 Z 1 bis 4: Zählt das Kind als Kind im Sinne des Gesetzes?
    @key p4/abs1/satz2 @key p4/abs1/z1 @key p4/abs1/z2 @key p4/abs1/z3 @key p4/abs1/z4 -/
def istKind : Kindart → Bool
  | .eigenes | .legitimiertes | .wahlkind => true
  | .sonstiges h k => h && k

/-- § 4 Abs 4 Satz 1 und 2 GehG: Haushaltszugehörigkeit: gemeinsame Wohnung bei einheitlicher Wirtschaftsführung unter der Leitung der Beamtin oder des
    Beamten, oder auswärtige Unterbringung wegen Erziehung, Ausbildung, Krankheit oder Behinderung. Der Präsenz-, Ausbildungs- oder Zivildienst
    berührt sie nicht (`gehoerteVorDienst`).
    @key p4/abs4/satz1 @key p4/abs4/satz2 -/
def gehoertZumHaushalt (teiltWohnungUnterLeitung auswaertsAusGrund wehrOderZivildienst gehoerteVorDienst : Bool) : Bool :=
  teiltWohnungUnterLeitung || auswaertsAusGrund || (wehrOderZivildienst && gehoerteVorDienst)

example : gehoertZumHaushalt true false false false = true ∧ gehoertZumHaushalt false true false false = true ∧
    gehoertZumHaushalt false false true true = true ∧ gehoertZumHaushalt false false true false = false ∧
    gehoertZumHaushalt false false false true = false := by decide

/-- Angaben zum Kind für den Kinderzuschuss. -/
structure Kinderfall where
  /-- Bundesbeamtin oder Bundesbeamter des Dienststandes. -/
  beamter : Bool
  art : Kindart
  /-- Familienbeihilfe wird für das Kind bezogen. -/
  familienbeihilfe : Bool
  /-- Nur wegen einer gleichartigen ausländischen Beihilfe wird keine Familienbeihilfe bezogen. -/
  nurAuslaendischeBeihilfe : Bool
  /-- Abs 8: Auslandsverwendung nach § 21 derzeit oder innerhalb der letzten vier Jahre. -/
  auslandsverwendung : Bool
  /-- Abs 8: Keine Familienbeihilfe lediglich wegen des Aufenthaltsortes des Kindes, der Beamtin oder des Beamten oder der Ehegattin, des Ehegatten
      oder der eingetragenen Partnerperson. -/
  nurAufenthaltsortFehlt : Bool
  /-- Abs 2: Der Anspruch nach Abs 1 ist weggefallen, und das Kind ist seit diesem Zeitpunkt wegen Krankheit oder Behinderung erwerbsunfähig. -/
  erwerbsunfaehigSeitWegfall : Bool
  /-- Abs 2: Das Kind oder dessen Ehe- oder Partnerperson hat eigene Einkünfte über dem Betrag nach § 5 Abs 2 ASVG (Geringfügigkeitsgrenze). -/
  eigeneEinkuenfteUeberGrenze : Bool
  /-- Abs 3: Mehrere Personen hätten Anspruch, und dieser Person geht eine andere vor (`Bezuege.gehtVor`). -/
  andererGehtVor : Bool
  /-- Abs 7: Der Monatsbezug entfällt zur Gänze. -/
  bezugEntfaellt : Bool

/-- Ergebnis beim Kinderzuschuss. -/
inductive Zuschuss where
  | gebuehrt
  | gebuehrtNicht
  /-- Das Gesetz regelt den Personenkreis nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 4 Abs 1, 2, 3, 7 und 8 GehG: Gebührt der Kinderzuschuss für dieses Kind? Abs 1: Familienbeihilfe oder nur wegen ausländischer Beihilfe nicht.
    Abs 2: nach dem Wegfall für das seitdem erwerbsunfähige Kind ohne zu hohe eigene Einkünfte. Abs 8: bei Auslandsverwendung trotz fehlender
    Familienbeihilfe allein wegen des Aufenthaltsortes. Abs 3: nur einmal. Abs 7: Entfall mit dem Monatsbezug. Der Betrag ist
    `Bezuege.kinderzuschussJeKind`. Ob Abs 8 auch die Kindeseigenschaft nach Abs 1 Satz 2 verlangt, ist **Lesart** (ja).
    @key p4/abs1/satz1 @key p4/abs2 @key p4/abs3/satz1 @key p4/abs8 -/
def kinderzuschussGebuehrt (f : Kinderfall) : Zuschuss :=
  if !f.beamter then .nichtGeregelt
  else if f.andererGehtVor || f.bezugEntfaellt || !istKind f.art then .gebuehrtNicht
  else if f.familienbeihilfe || f.nurAuslaendischeBeihilfe || (f.auslandsverwendung && f.nurAufenthaltsortFehlt) ||
      (f.erwerbsunfaehigSeitWegfall && !f.eigeneEinkuenfteUeberGrenze) then .gebuehrt
  else .gebuehrtNicht

/-- Muster: eigenes Kind mit Familienbeihilfe, sonst nichts Besonderes. -/
def musterKind : Kinderfall :=
  { beamter := true, art := .eigenes, familienbeihilfe := true, nurAuslaendischeBeihilfe := false, auslandsverwendung := false,
    nurAufenthaltsortFehlt := false, erwerbsunfaehigSeitWegfall := false, eigeneEinkuenfteUeberGrenze := false, andererGehtVor := false,
    bezugEntfaellt := false }

/-- Befund: Ohne Familienbeihilfe und ohne eine der Ausnahmen (ausländische Beihilfe, Auslandsverwendung, Erwerbsunfähigkeit) gebührt er nicht; er
    gebührt nur einmal und entfällt mit dem Monatsbezug. -/
theorem gehg_kinderzuschuss_voraussetzungen :
    kinderzuschussGebuehrt musterKind = .gebuehrt ∧ kinderzuschussGebuehrt { musterKind with familienbeihilfe := false } = .gebuehrtNicht ∧
    kinderzuschussGebuehrt { musterKind with familienbeihilfe := false, nurAuslaendischeBeihilfe := true } = .gebuehrt ∧
    kinderzuschussGebuehrt { musterKind with familienbeihilfe := false, auslandsverwendung := true, nurAufenthaltsortFehlt := true } = .gebuehrt ∧
    kinderzuschussGebuehrt { musterKind with familienbeihilfe := false, auslandsverwendung := true } = .gebuehrtNicht ∧
    kinderzuschussGebuehrt { musterKind with familienbeihilfe := false, nurAufenthaltsortFehlt := true } = .gebuehrtNicht ∧
    kinderzuschussGebuehrt { musterKind with familienbeihilfe := false, erwerbsunfaehigSeitWegfall := true } = .gebuehrt ∧
    kinderzuschussGebuehrt { musterKind with familienbeihilfe := false, erwerbsunfaehigSeitWegfall := true, eigeneEinkuenfteUeberGrenze := true } = .gebuehrtNicht ∧
    kinderzuschussGebuehrt { musterKind with andererGehtVor := true } = .gebuehrtNicht ∧
    kinderzuschussGebuehrt { musterKind with bezugEntfaellt := true } = .gebuehrtNicht ∧
    kinderzuschussGebuehrt { musterKind with beamter := false } = .nichtGeregelt ∧
    kinderzuschussGebuehrt { musterKind with art := .sonstiges true false } = .gebuehrtNicht ∧
    kinderzuschussGebuehrt { musterKind with art := .sonstiges false true } = .gebuehrtNicht ∧
    kinderzuschussGebuehrt { musterKind with art := .sonstiges true true } = .gebuehrt ∧
    kinderzuschussGebuehrt { musterKind with art := .wahlkind } = .gebuehrt ∧
    kinderzuschussGebuehrt { musterKind with art := .legitimiertes } = .gebuehrt := by decide

/-! ## Maßgebender Tag einer Änderung (§ 6 Abs 3) -/

/-- Wodurch sich der Monatsbezug ändert. -/
inductive Aenderungsgrund where
  /-- Ohne bescheidmäßige Verfügung: das die Änderung bewirkende Ereignis. -/
  | ereignis (tag : Datum)
  /-- Durch Bescheid: der festgesetzte Tag, sonst der Tag der Rechtskraft. -/
  | bescheid (festgesetzt rechtskraft : Option Datum)
  deriving DecidableEq, Repr

/-- § 6 Abs 3 Satz 2 GehG: der maßgebende Tag; ohne festgesetzten Tag und ohne Rechtskraft gibt es noch keinen. Wirksam wird die Änderung dann nach
    `Bezuege.wirksamAb`.
    @key p6/abs3/satz2 -/
def massgebenderTag : Aenderungsgrund → Option Datum
  | .ereignis t => some t
  | .bescheid (some t) _ => some t
  | .bescheid none r => r

/-- Befund: Ein im Bescheid festgesetzter Tag geht der Rechtskraft vor; ohne ihn entscheidet die Rechtskraft. -/
theorem gehg_massgebender_tag :
    massgebenderTag (.ereignis ⟨2027, 3, 15⟩) = some ⟨2027, 3, 15⟩ ∧
    massgebenderTag (.bescheid (some ⟨2027, 2, 1⟩) (some ⟨2027, 4, 9⟩)) = some ⟨2027, 2, 1⟩ ∧
    massgebenderTag (.bescheid none (some ⟨2027, 4, 9⟩)) = some ⟨2027, 4, 9⟩ ∧ massgebenderTag (.bescheid none none) = none ∧
    (massgebenderTag (.bescheid none (some ⟨2027, 4, 9⟩))).map Bezuege.wirksamAb = some ⟨2027, 5, 1⟩ := by decide

/-! ## Bezüge bei Suspendierung (§ 13) -/

/-- Stand der Verfahren gegen die suspendierte Beamtin oder den suspendierten Beamten. -/
structure Suspendierungsfall where
  beamter : Bool
  /-- Z 1: strafgerichtlich verurteilt. -/
  strafgerichtlichVerurteilt : Bool
  /-- Z 2: im Disziplinarverfahren eine Geldstrafe oder die Entlassung verhängt. -/
  geldstrafeOderEntlassung : Bool
  /-- Z 3: Austritt aus dem Dienstverhältnis während des strafgerichtlichen oder des Disziplinarverfahrens. -/
  austrittImVerfahren : Bool
  /-- Alle strafgerichtlichen und Disziplinarverfahren sind beendet. -/
  verfahrenBeendet : Bool

/-- § 13 GehG: Bleibt die Kürzung wegen der Suspendierung endgültig (`some true`), ist nachzuzahlen (`some false`), oder steht es noch nicht fest
    (`none`)? Die Kürzung selbst regelt das BDG (`BDG.Disziplinar`). Für die Nachzahlung müssen die Verfahren beendet sein (**Lesart**: vorher steht
    nicht fest, dass keine Voraussetzung eintritt).
    @key p13/t1/satz1 @key p13/z1 @key p13/z2 @key p13/z3 @key p13/s1 -/
def kuerzungEndgueltig (f : Suspendierungsfall) : Option Bool :=
  if !f.beamter then none
  else if f.strafgerichtlichVerurteilt || f.geldstrafeOderEntlassung || f.austrittImVerfahren then some true
  else if f.verfahrenBeendet then some false else none

/-- Muster: Verfahren beendet, keine der drei Folgen. -/
def musterSuspendierung : Suspendierungsfall :=
  { beamter := true, strafgerichtlichVerurteilt := false, geldstrafeOderEntlassung := false, austrittImVerfahren := false, verfahrenBeendet := true }

/-- Befund: Nachzuzahlen ist nur, wenn keine der drei Folgen eingetreten ist und die Verfahren beendet sind; ein Verweis oder eine Geldbuße ist weder
    Geldstrafe noch Entlassung. -/
theorem gehg_suspendierung_nachzahlung :
    kuerzungEndgueltig musterSuspendierung = some false ∧ kuerzungEndgueltig { musterSuspendierung with strafgerichtlichVerurteilt := true } = some true ∧
    kuerzungEndgueltig { musterSuspendierung with geldstrafeOderEntlassung := true } = some true ∧
    kuerzungEndgueltig { musterSuspendierung with austrittImVerfahren := true, verfahrenBeendet := false } = some true ∧
    kuerzungEndgueltig { musterSuspendierung with verfahrenBeendet := false } = none ∧
    kuerzungEndgueltig { musterSuspendierung with beamter := false } = none := by decide

/-! ## Rückersatz: Verfahren (§ 13a Abs 2 bis 4) -/

/-- Wie ein rückforderbarer Übergenuss hereingebracht wird. -/
inductive Hereinbringung where
  /-- Abzug von den aus dem Bundesdienstverhältnis gebührenden Leistungen. -/
  | abzug
  /-- Die ersatzpflichtige Person wird zum Ersatz verhalten. -/
  | zumErsatzVerhalten
  /-- Zwangsweise nach dem VVG. -/
  | vvg
  deriving DecidableEq, Repr

/-- § 13a Abs 2 Satz 1, 3 und 4 GehG: Abzug, wenn möglich; sonst zum Ersatz verhalten; wer nicht leistet, nach dem VVG.
    @key p13a/abs2/satz3 @key p13a/abs2/satz4 -/
def hereinbringung (abzugMoeglich leistetErsatz : Bool) : Hereinbringung :=
  if abzugMoeglich then .abzug else if leistetErsatz then .zumErsatzVerhalten else .vvg

/-- § 13a Abs 3 GehG: Die Ersatzpflicht ist auf Verlangen mit Bescheid festzustellen; ohne Verlangen sagt das Gesetz nichts.
    @key p13a/abs3 -/
def bescheidNoetig (verlangen : Bool) : Wertung := if verlangen then .ja else .offen

/-- § 13a Abs 4 GehG: Beim Abzug geht die Forderung des Bundes den Forderungen anderer vor.
    @key p13a/abs4 -/
def bundGehtVor (durchAbzug : Bool) : Wertung := if durchAbzug then .ja else .offen

example : hereinbringung true false = .abzug ∧ hereinbringung false true = .zumErsatzVerhalten ∧ hereinbringung false false = .vvg ∧
    bescheidNoetig true = .ja ∧ bescheidNoetig false = .offen ∧ bundGehtVor true = .ja ∧ bundGehtVor false = .offen := by decide

/-! ## Verjährung (§ 13b) -/

/-- § 13b Abs 1, 2 und 4 GehG: Ist der Anspruch am Tag der Geltendmachung noch nicht verjährt? Drei Jahre ab `beginn` (Abs 1: ab Erbringung der anspruchsbegründenden Leistung oder
    Entstehen des Aufwands; Abs 2, Rückforderung zu Unrecht entrichteter Leistungen: ab Entrichtung). Fällt der letzte Tag auf einen
    freien Tag, ist die Geltendmachung bis zum nächsten Werktag `offen` (keine stille Verschiebung). Vor `beginn` ist die Antwort `offen`: Ob eine
    Geltendmachung vor der Leistung zählt, sagt das Gesetz nicht. Abs 4 wendet Hemmung und Unterbrechung des
    bürgerlichen Rechts an; ob eine solche vorliegt, ist Eingabe: nur ein verneintes Merkmal macht den Ablauf sicher. Die Geltendmachung im
    Verwaltungsverfahren steht einer Klage gleich.
    @key p13b/abs1 @key p13b/abs2 @key p13b/abs4 -/
def nichtVerjaehrt (beginn geltendGemacht : Datum) (hemmungOderUnterbrechung : Wertung) : Wertung :=
  let ende := plusJahre beginn 3
  if lt geltendGemacht beginn then .offen
  else if le geltendGemacht ende then .ja
  else if le geltendGemacht (fristendeAvg33 ende) then .offen
  else match hemmungOderUnterbrechung with
    | .nein => .nein
    | _ => .offen

/-- Befund: Der letzte Tag der drei Jahre ist noch rechtzeitig; fällt er auf einen freien Tag, ist der nächste Werktag offen; später ist der Anspruch
    nur dann sicher verjährt, wenn Hemmung und Unterbrechung verneint sind. -/
theorem gehg_verjaehrung_drei_jahre :
    nichtVerjaehrt ⟨2024, 3, 1⟩ ⟨2027, 3, 1⟩ .nein = .ja ∧ nichtVerjaehrt ⟨2024, 3, 1⟩ ⟨2027, 3, 2⟩ .nein = .nein ∧
    nichtVerjaehrt ⟨2024, 3, 1⟩ ⟨2027, 3, 2⟩ .ja = .offen ∧ nichtVerjaehrt ⟨2024, 3, 1⟩ ⟨2027, 3, 2⟩ .offen = .offen ∧
    nichtVerjaehrt ⟨2024, 1, 2⟩ ⟨2027, 1, 2⟩ .nein = .ja ∧ nichtVerjaehrt ⟨2024, 1, 2⟩ ⟨2027, 1, 4⟩ .nein = .offen ∧
    nichtVerjaehrt ⟨2024, 1, 2⟩ ⟨2027, 1, 5⟩ .nein = .nein ∧ nichtVerjaehrt ⟨2024, 3, 1⟩ ⟨2024, 2, 29⟩ .nein = .offen := by decide +kernel

/-- § 13b Abs 3 GehG: Was trotz Verjährung geleistet wurde, kann nicht zurückgefordert werden.
    @key p13b/abs3 -/
def zurueckforderbarNachVerjaehrterLeistung (verjaehrt : Bool) : Wertung := if verjaehrt then .nein else .offen

example : zurueckforderbarNachVerjaehrterLeistung true = .nein ∧ zurueckforderbarNachVerjaehrterLeistung false = .offen := by decide

end AustrianLawLean.GehG.Grundsaetze
