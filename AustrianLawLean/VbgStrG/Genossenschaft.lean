import AustrianLawLean.VbgStrG.Zustimmung

/-!
# Vorarlberger Straßengesetz: Straßengenossenschaften (§§ 23, 25 bis 27, 29)

Fassung: RIS, Landesrecht Vorarlberg, Stichtag 28. Dezember 2026 (CC BY 4.0), Gesetzesnummer 20000752. § 23 `LVB40009685`, § 25
`LVB40009687`, § 26 `LVB40009688`, § 29 `LVB40009690` (gültig ab 1. 1. 2013), § 27 `LVB40009716` (ab 1. 1. 2014; die Fassung
`LVB40025551` von 2013 weicht bei den hier gerechneten Absätzen in Abs 4 ab: Dort entscheidet die Behörde ohne ‚mit Bescheid‘;
`behoerdeEntscheidetStreit` fragt nur, ob sie entscheidet).
Zitate (RIS):
* **§ 23 Abs 2:** „Eine Erklärung gemäß Abs. 1 bedarf eines mit einer Mehrheit von zwei Dritteln aller Stimmen gefassten Beschlusses der Mitglieder der Genossenschaft. Eine solche Erklärung ist der Behörde binnen zwei Wochen mitzuteilen.“
* **§ 25 Abs 3 Satz 3:** „Vor Erlassung eines solchen Bescheides hat die Behörde insbesondere auch zu prüfen, ob jene Personen, welche den Antrag gestellt oder diesem zugestimmt haben, die Mehrheit bilden, wobei die Mehrheit dieser Personen nach dem Einheitswert ihrer zum Genossenschaftsgebiet gehörenden Grundstücke zu berechnen ist.“
* **§ 26 Abs 3 lit b:** „nach Ablauf von sechs Jahren seit der Zahlung dieses Betrages ist ein Rückersatz nicht mehr zu leisten.“
* **§ 27 Abs 1 Satz 3:** „Besteht die Genossenschaft aus weniger als 20 Mitgliedern, so kann anstelle des Ausschusses ein Geschäftsführer, der die Aufgaben des Ausschusses und des Obmannes in sich vereinigt, mit einem Stellvertreter gewählt werden.“
* **§ 29 Abs 1 Sätze 1 und 2:** „Die Auflösung einer Genossenschaft kann durch Beschluss der nach den Satzungen erforderlichen Mehrheit unter der Voraussetzung erfolgen, dass die Verbindlichkeiten gegenüber Dritten sichergestellt sind. Falls nicht eine Bewilligung zur Auflassung der Straße gemäß § 23 Abs. 4 vorliegt, darf die Genossenschaft nur aufgelöst werden, wenn die weitere Erhaltung der Straße sichergestellt ist.“

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

RIS-Normsuche vom 28. 12. 2026, `LStG Vlbg 2013` §§ 23, 25, 26 und 27 (VwGH, OGH, LVwG): je 0 Treffer.

## Geltungsbeginn

Die Funktionen nehmen den Tag und sagen vor dem 1. 1. 2013 `none`. Das frühere Recht (LGBl. Nr. 8/1969) ist nicht ausgewertet; für
Zufahrtsstraßen zu Eisenbahnen bleibt nach § 63 Abs 4 die alte Organisation als Satzung in Geltung.

## Befunde

* **Die Mehrheit für den Zwangsbeitritt zählt nach dem Einheitswert, nicht nach Köpfen: Eine Person mit mehr als der Hälfte des
  Werts kann den Antrag allein stellen, auch gegen alle übrigen Eigentümer (`eine_person_kann_die_mehrheit_sein`).**

## Nicht modelliert

* § 23 Abs 1 und 3 (Begriff, Verzeichnis), Abs 5 (Straßenerhalter ist die Genossenschaft); § 25 Abs 1 Satz 5 (Kundmachung) und
  Abs 2 Sätze 1 und 2 (Zeitpunkte zu den Satzungen).
* § 26 Abs 3 lit b im Übrigen (Höhe des Rückersatzes).
* § 27 Abs 2 Sätze 1 und 3 und Abs 3 (Voranschlag, Einbringung, Verzeichnis), § 28 (Aufsicht mit Entbindung, Beiträgen und
  Sachwalter), § 29 Abs 2 (Kundmachung).
-/

-- Modultabelle: §§ 23, 25, 26, 27, 29 Vorarlberger Straßengesetz (Straßengenossenschaften: Mehrheiten, Fristen, Rückersatz, Auflösung) | `eine_person_kann_die_mehrheit_sein`, `beschluss_genau_zwei_drittel`

namespace AustrianLawLean.VbgStrG.Genossenschaft

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigAvgOderArt5)
open AustrianLawLean.VbgStrG.Zustimmung (seit ab2013)

/-! ## Beschlüsse und Mitteilungen (§§ 23, 27) -/

/-- **§ 23 Abs 2 Satz 1** (und Abs 4 Satz 2 für die Auflassung): Ist der Beschluss mit zwei Dritteln aller Stimmen gefasst?
    Gezählt wird gegen alle Stimmen der Mitglieder, nicht gegen die abgegebenen.
    @key 20000752/p23@LVB40009685/abs2/satz1
    @key 20000752/p23@LVB40009685/abs4/satz2
    @nicht-modelliert 20000752/p23@LVB40009685/abs1: Begriff: von einer Straßengenossenschaft als solche erklärte Straßen.
    @nicht-modelliert 20000752/p23@LVB40009685/abs3: Verzeichnis der Behörde, Einsicht für jedermann.
    @nicht-modelliert 20000752/p23@LVB40009685/abs5: Straßenerhalter ist die Genossenschaft. -/
def beschlussZweiDrittel (stichtag : Datum) (jaStimmen alleStimmen : Nat) : Option Bool :=
  if alleStimmen < jaStimmen then none
  else seit ab2013 stichtag (decide (0 < alleStimmen ∧ 2 * alleStimmen ≤ 3 * jaStimmen))

/-- **§ 23 Abs 2 Satz 2**: Ist die Erklärung am `tag` der Behörde rechtzeitig mitgeteilt? Binnen zwei Wochen ab der Erklärung; ob
    ein Ende an einem freien Tag rückt, ist zwischen § 33 AVG und dem Europäischen Fristenübereinkommen offen
    (`Grundlagen.Fristende.rechtzeitigAvgOderArt5`).
    @key 20000752/p23@LVB40009685/abs2/satz2 -/
def erklaerungRechtzeitig (erklaerung tag : Datum) : Option Wertung :=
  seit ab2013 erklaerung (rechtzeitigAvgOderArt5 (erklaerung.plusTage 14) tag)

/-- **§ 23 Abs 4 Sätze 1 bis 3**: Muss die Behörde die Auflassung der Genossenschaftsstraße bewilligen? Mit Beschluss nach Abs 2 und
    wenn bedeutende öffentliche Verkehrsinteressen nicht beeinträchtigt werden. Werden sie beeinträchtigt, sagt der Text nur, wann zu
    bewilligen ist, nicht, dass abzuweisen ist (`offen`). Ohne Beschluss `nein`.
    @key 20000752/p23@LVB40009685/abs4/satz1
    @key 20000752/p23@LVB40009685/abs4/satz3 -/
def auflassungZuBewilligen (stichtag : Datum) (beschluss : Bool) (interessenBeeintraechtigt : Wertung) : Option Wertung :=
  seit ab2013 stichtag (if beschluss then (match interessenBeeintraechtigt with | .nein => .ja | _ => .offen) else .nein)

/-- **§ 27 Abs 1 Satz 3**: Darf statt des Ausschusses ein Geschäftsführer mit Stellvertreter gewählt werden? Bei weniger als 20
    Mitgliedern.
    @key 20000752/p27/abs1/satz3
    @nicht-modelliert 20000752/p27/abs1/satz2: Obmannwahl aus dem Ausschuss, ohne Mehrheitsregel. -/
def geschaeftsfuehrerMoeglich (stichtag : Datum) (mitglieder : Nat) : Option Bool :=
  seit ab2013 stichtag (decide (mitglieder < 20))

/-- **§ 27 Abs 1 Satz 1**: Ist mit einfacher Mehrheit der abgegebenen Stimmen gewählt?
    @key 20000752/p27/abs1/satz1 -/
def einfacheMehrheit (stichtag : Datum) (jaStimmen abgegebene : Nat) : Option Bool :=
  if abgegebene < jaStimmen then none
  else seit ab2013 stichtag (decide (abgegebene < 2 * jaStimmen))

/-- **§ 27 Abs 1 Satz 4**: Sind Namen und Anschriften der Gewählten der Behörde rechtzeitig bekanntgegeben? Innert einer Woche nach
    der Wahl, Ende wie bei `erklaerungRechtzeitig`.
    @key 20000752/p27/abs1/satz4 -/
def bekanntgabeRechtzeitig (wahl tag : Datum) : Option Wertung :=
  seit ab2013 wahl (rechtzeitigAvgOderArt5 (wahl.plusTage 7) tag)

/-- **§ 27 Abs 5** (mit § 25 Abs 2 lit c): Anteil eines Mitglieds an einer Verbindlichkeit der Genossenschaft, in Cent, im Verhältnis
    seines Anteils am Kostenschlüssel. `none` ohne Schlüssel (`gesamtAnteile = 0`).
    @key 20000752/p27/abs5 -/
def haftungsanteil (schuldCent anteil gesamtAnteile : Nat) : Option Rat :=
  if gesamtAnteile = 0 then none else some (mkRat (schuldCent * anteil) gesamtAnteile)

/-! ## Bildung (§ 25) -/

/-- **§ 25 Abs 1 Satz 2**: Ist die Anerkennung des Vertrags auszusprechen? Mindestens zwei Personen, und die Genossenschaft ermöglicht
    oder erleichtert den Bau oder die Erhaltung einer öffentlichen Straße.
    @key 20000752/p25/abs1/satz1
    @key 20000752/p25/abs1/satz2
    @key 20000752/p25/abs1/satz3 -/
def anerkennungAuszusprechen (stichtag : Datum) (personen : Nat) (ermoeglichtOderErleichtert : Wertung) : Option Wertung :=
  seit ab2013 stichtag (if 2 ≤ personen then ermoeglichtOderErleichtert else .nein)

/-- **§ 25 Abs 1**: Hat die Genossenschaft Rechtspersönlichkeit? Mit der Verfügung der Behörde oder, beim Vertrag, mit der Anerkennung.
    @key 20000752/p25/abs1/satz4
    @nicht-modelliert 20000752/p25/abs1/satz5: Kundmachung der Bildung im Amtsblatt. -/
def rechtspersoenlich (stichtag : Datum) (verfuegt vertragAnerkannt : Bool) : Option Bool :=
  seit ab2013 stichtag (verfuegt || vertragAnerkannt)

/-- **§ 25 Abs 3 Satz 3**: Bilden Antragsteller und Zustimmende die Mehrheit? Berechnet nach dem Einheitswert ihrer Grundstücke im
    Genossenschaftsgebiet (Cent), nicht nach Köpfen.
    @key 20000752/p25/abs3/satz3 -/
def mehrheitNachEinheitswert (stichtag : Datum) (zustimmendCent gesamtCent : Nat) : Option Bool :=
  if gesamtCent < zustimmendCent then none
  else seit ab2013 stichtag (decide (gesamtCent < 2 * zustimmendCent))

/-- **§ 25 Abs 3 Sätze 1 und 2**: Muss die Behörde die Bildung der Genossenschaft verfügen? Auf Antrag der Mehrheit, wenn die
    Voraussetzungen des Abs 1 vorliegen und die Straße offensichtlich auch der Minderheit zum Vorteil gereicht.
    @key 20000752/p25/abs3/satz1
    @key 20000752/p25/abs3/satz2 -/
def bildungZuVerfuegen (stichtag : Datum) (antrag mehrheit : Bool) (voraussetzungenAbs1 vorteilMinderheit : Wertung) : Option Wertung :=
  seit ab2013 stichtag (if antrag && mehrheit then Wertung.und voraussetzungenAbs1 vorteilMinderheit else .nein)

/-! ## Satzungen (§ 25 Abs 2) -/

/-- Die Gegenstände, zu denen die Satzungen Bestimmungen enthalten müssen (lit a bis g). -/
inductive Satzungsinhalt where
  | nameSitzZweck
  | rechteUndPflichten
  | grundstueckeUndSchluessel
  | organe
  | vertretung
  | voranschlagUndPruefung
  | aufloesung
  deriving DecidableEq, Repr

/-- **§ 25 Abs 2 Satz 5**: Enthalten die Satzungen alle Gegenstände?
    @key 20000752/p25/abs2/satz5
    @key 20000752/p25/abs2/lita
    @key 20000752/p25/abs2/litb
    @key 20000752/p25/abs2/litc
    @key 20000752/p25/abs2/litd
    @key 20000752/p25/abs2/lite
    @key 20000752/p25/abs2/litf
    @key 20000752/p25/abs2/litg -/
def satzungVollstaendig (stichtag : Datum) (enthaelt : Satzungsinhalt → Bool) : Option Bool :=
  seit ab2013 stichtag (enthaelt .nameSitzZweck && enthaelt .rechteUndPflichten && enthaelt .grundstueckeUndSchluessel &&
    enthaelt .organe && enthaelt .vertretung && enthaelt .voranschlagUndPruefung && enthaelt .aufloesung)

/-- **§ 25 Abs 2 Sätze 3 bis 5**: Ist die Genehmigung der Satzungen (auch einer Änderung) zu erteilen? Wenn sie den gesetzlichen
    Vorschriften entsprechen: alle Gegenstände der lit a bis g (`satzungVollstaendig`) und die übrigen Vorschriften.
    @key 20000752/p25/abs2/satz3
    @key 20000752/p25/abs2/satz4
    @nicht-modelliert 20000752/p25/abs2/satz1: Pflicht zum Beschluss der Satzungen mit dem Vertrag bzw. vor dem Antrag, Zeitpunkt ohne genannte Rechtsfolge.
    @nicht-modelliert 20000752/p25/abs2/satz2: Die Genehmigung erfolgt gleichzeitig mit Verfügung oder Anerkennung. -/
def satzungGenehmigungPflicht (stichtag : Datum) (enthaelt : Satzungsinhalt → Bool) (uebrigeGesetzmaessig : Wertung) :
    Option Wertung :=
  (satzungVollstaendig stichtag enthaelt).map (fun v => Wertung.und (.ofBool v) uebrigeGesetzmaessig)

/-! ## Mitgliedschaft und Ausscheiden (§ 26) -/

/-- **§ 26 Abs 1**: Ist der Erwerber eines Grundstücks im Genossenschaftsgebiet Mitglied und zu den Leistungen verpflichtet? Ja, die
    Verpflichtung ist eine Grundlast, die erst mit dem ordnungsmäßigen Ausscheiden des Grundstücks oder der Auflösung erlischt.
    @key 20000752/p26/abs1 -/
def erwerberVerpflichtet (stichtag : Datum) (ausgeschieden aufgeloest : Bool) : Option Bool :=
  seit ab2013 stichtag (!ausgeschieden && !aufgeloest)

/-- Ergebnis zum Rückersatz von Baukosten nach § 26 Abs 3 lit b. -/
inductive Rueckersatz where
  /-- Sechs Jahre seit der Zahlung waren beim Antrag sicher schon um: kein Rückersatz. -/
  | ausgeschlossen
  /-- Die Frist läuft noch; ob und wie viel, bestimmt die Behörde. -/
  | behoerdeBestimmt
  /-- Offen: Der Antrag kam rechtzeitig und die Frist ist beim Bescheid um (welcher Tag zählt, sagt der Text nicht), oder der
  Antrag fällt zwischen das rechnerische und das auf einen Werktag verschobene Fristende. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 26 Abs 3 lit b letzter Halbsatz**: Rückersatz des geleisteten Baukostenbetrags beim Ausscheiden auf Antrag. Die Frist von sechs
    Jahren läuft seit der Zahlung. Ob ein Ende an einem freien Tag rückt, sagt der Text nicht: Zwischen rechnerischem und
    verschobenem Ende (`Grundlagen.Fristende.rechtzeitigAvgOderArt5`) ist das Ergebnis `offen`.
    @key 20000752/p26/abs3/litb -/
def rueckersatz (zahlung antrag bescheid : Datum) : Option Rueckersatz :=
  if antrag.lt zahlung || bescheid.lt antrag then none
  else seit ab2013 antrag (
    if (zahlung.plusJahre 6).lt antrag then
      (if rechtzeitigAvgOderArt5 (zahlung.plusJahre 6) antrag = .nein then .ausgeschlossen else .offen)
    else if (zahlung.plusJahre 6).lt bescheid then .offen
    else .behoerdeBestimmt)

/-- **§ 26 Abs 2**: Kann das Grundstück nachträglich einbezogen werden? Durch anerkannten Vertrag (er muss auch Kostenanteil und
    Stimmenzahl regeln) oder auf Antrag der Genossenschaft durch Verfügung, wenn die Voraussetzungen des § 25 Abs 3 erst nachträglich
    entstanden sind.
    @key 20000752/p26/abs2 -/
def einbeziehungMoeglich (stichtag : Datum) (vertragMitAnteilUndStimmen anerkannt antragGenossenschaft : Bool)
    (nachtraeglichEntstanden : Wertung) : Option Wertung :=
  seit ab2013 stichtag (Wertung.oder (.ofBool (vertragMitAnteilUndStimmen && anerkannt))
    (if antragGenossenschaft then nachtraeglichEntstanden else .nein))

/-- **§ 26 Abs 3**: Kann das Grundstück ausscheiden? Durch anerkannten Vertrag oder auf Antrag der Genossenschaft oder des Mitglieds durch
    Verfügung, wenn die Voraussetzungen des § 25 Abs 3 nachträglich weggefallen sind.
    @key 20000752/p26/abs3 -/
def ausscheidenMoeglich (stichtag : Datum) (vertrag anerkannt antrag : Bool) (nachtraeglichWeggefallen : Wertung) : Option Wertung :=
  seit ab2013 stichtag (Wertung.oder (.ofBool (vertrag && anerkannt)) (if antrag then nachtraeglichWeggefallen else .nein))

/-! ## Umlage und Streit (§ 27 Abs 2 bis 4) -/

/-- **§ 27 Abs 2 Satz 2**: Auf die Mitglieder umzulegende Kosten in Cent: soweit sie nicht anderweitig gedeckt werden können.
    @key 20000752/p27/abs2/satz2
    @nicht-modelliert 20000752/p27/abs2/satz1: Pflicht zum Voranschlag je Geschäftsjahr, ohne genannte Rechtsfolge.
    @nicht-modelliert 20000752/p27/abs2/satz3: Befugnis zur Einbringung im Verwaltungsweg; das Verfahren steht in anderen Gesetzen.
    @nicht-modelliert 20000752/p27/abs3: Verzeichnis der Genossenschaften, Einsicht für jedermann, Bescheinigung auf Antrag. -/
def umzulegen (stichtag : Datum) (kostenCent anderweitigGedecktCent : Nat) : Option Nat :=
  seit ab2013 stichtag (kostenCent - anderweitigGedecktCent)

/-- **§ 27 Abs 4**: Entscheidet die Behörde mit Bescheid über einen Streit aus dem Genossenschaftsverhältnis? Ja, außer über
    Schadenersatzansprüche.
    @key 20000752/p27/abs4 -/
def behoerdeEntscheidetStreit (stichtag : Datum) (ausVerhaeltnis schadenersatz : Bool) : Option Bool :=
  seit ab2013 stichtag (ausVerhaeltnis && !schadenersatz)

/-! ## Auflösung (§ 29) -/

/-- **§ 29 Abs 1**: Ist die Auflösung zu genehmigen? Beschluss der nach den Satzungen erforderlichen Mehrheit, Verbindlichkeiten
    gegenüber Dritten sichergestellt, und entweder die Auflassung der Straße bewilligt oder ihre weitere Erhaltung sichergestellt.
    @key 20000752/p29/abs1
    @nicht-modelliert 20000752/p29/abs2: Kundmachung der Auflösung im Amtsblatt. -/
def aufloesungZuGenehmigen (stichtag : Datum) (beschluss verbindlichkeitenGesichert auflassungBewilligt erhaltungGesichert : Bool) :
    Option Bool :=
  seit ab2013 stichtag (beschluss && verbindlichkeitenGesichert && (auflassungBewilligt || erhaltungGesichert))

/-! ## Sätze -/

/-- **Genau zwei Drittel aller Stimmen genügen, eine Stimme weniger nicht.** Allgemein für 3n Stimmen. -/
theorem beschluss_genau_zwei_drittel (stichtag : Datum) (h : stichtag.lt ab2013 = false) (n : Nat) (hn : 0 < n) :
    beschlussZweiDrittel stichtag (2 * n) (3 * n) = some true ∧ beschlussZweiDrittel stichtag (2 * n - 1) (3 * n) = some false := by
  have h1 : ¬ 3 * n < 2 * n := by omega
  have h2 : ¬ 3 * n < 2 * n - 1 := by omega
  simp only [beschlussZweiDrittel, seit, h, h1, h2, Bool.false_eq_true, ite_false, Option.some.injEq, decide_eq_true_eq,
    decide_eq_false_iff_not]
  omega

example : beschlussZweiDrittel ⟨2026, 1, 1⟩ 20 30 = some true ∧ beschlussZweiDrittel ⟨2026, 1, 1⟩ 19 30 = some false :=
  beschluss_genau_zwei_drittel _ (by decide) 10 (by decide)

/-- **Eine Person mit mehr als der Hälfte des Einheitswerts bildet allein die Mehrheit.** -/
theorem eine_person_kann_die_mehrheit_sein (stichtag : Datum) (h : stichtag.lt ab2013 = false) (eigen uebrige : Nat) (hm : uebrige < eigen) :
    mehrheitNachEinheitswert stichtag eigen (eigen + uebrige) = some true := by
  have : eigen + uebrige < 2 * eigen := by omega
  simp [mehrheitNachEinheitswert, seit, h, this]

-- Eine Person mit 60 000 Euro Einheitswert gegen neun mit zusammen 40 000 Euro.
example : mehrheitNachEinheitswert ⟨2026, 1, 1⟩ 6000000 (6000000 + 4000000) = some true :=
  eine_person_kann_die_mehrheit_sein _ (by decide) _ _ (by decide)

example : mehrheitNachEinheitswert ⟨2026, 1, 1⟩ 5000000 10000000 = some false ∧
    mehrheitNachEinheitswert ⟨2012, 1, 1⟩ 1 1 = none := by decide
example : beschlussZweiDrittel ⟨2026, 1, 1⟩ 0 0 = some false := by decide
-- Erklärung am Freitag, 6. 3. 2026: 14 Tage enden Freitag, 20. 3.; Wahl am 2. 3. 2026: eine Woche endet am 9. 3.
example : erklaerungRechtzeitig ⟨2026, 3, 6⟩ ⟨2026, 3, 20⟩ = some .ja ∧
    erklaerungRechtzeitig ⟨2026, 3, 6⟩ ⟨2026, 3, 21⟩ = some .nein ∧
    bekanntgabeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ = some .ja ∧
    bekanntgabeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 10⟩ = some .nein ∧
    erklaerungRechtzeitig ⟨2012, 3, 2⟩ ⟨2012, 3, 3⟩ = none := by decide +kernel
-- Ende am Samstag (14. 3. 2026): Der Montag genügt, der Dienstag nicht.
example : erklaerungRechtzeitig ⟨2026, 2, 28⟩ ⟨2026, 3, 16⟩ = some .ja ∧
    erklaerungRechtzeitig ⟨2026, 2, 28⟩ ⟨2026, 3, 17⟩ = some .nein := by decide +kernel
example : auflassungZuBewilligen ⟨2026, 1, 1⟩ true .nein = some .ja ∧ auflassungZuBewilligen ⟨2026, 1, 1⟩ true .ja = some .offen ∧
    auflassungZuBewilligen ⟨2026, 1, 1⟩ false .nein = some .nein := by decide
example : geschaeftsfuehrerMoeglich ⟨2026, 1, 1⟩ 19 = some true ∧ geschaeftsfuehrerMoeglich ⟨2026, 1, 1⟩ 20 = some false ∧
    einfacheMehrheit ⟨2026, 1, 1⟩ 6 10 = some true ∧ einfacheMehrheit ⟨2026, 1, 1⟩ 5 10 = some false := by decide
example : haftungsanteil 100000 1 4 = some 25000 ∧ haftungsanteil 100 1 3 = some (mkRat 100 3) ∧ haftungsanteil 100 1 0 = none := by
  decide +kernel
example : anerkennungAuszusprechen ⟨2026, 1, 1⟩ 2 .ja = some .ja ∧ anerkennungAuszusprechen ⟨2026, 1, 1⟩ 1 .ja = some .nein ∧
    anerkennungAuszusprechen ⟨2026, 1, 1⟩ 5 .nein = some .nein := by decide
example : rechtspersoenlich ⟨2026, 1, 1⟩ true false = some true ∧ rechtspersoenlich ⟨2026, 1, 1⟩ false true = some true ∧
    rechtspersoenlich ⟨2026, 1, 1⟩ false false = some false := by decide
example : bildungZuVerfuegen ⟨2026, 1, 1⟩ true true .ja .ja = some .ja ∧ bildungZuVerfuegen ⟨2026, 1, 1⟩ true false .ja .ja = some .nein ∧
    bildungZuVerfuegen ⟨2026, 1, 1⟩ false true .ja .ja = some .nein ∧ bildungZuVerfuegen ⟨2026, 1, 1⟩ true true .ja .nein = some .nein ∧
    bildungZuVerfuegen ⟨2026, 1, 1⟩ true true .nein .ja = some .nein := by decide
example : erwerberVerpflichtet ⟨2026, 1, 1⟩ false false = some true ∧ erwerberVerpflichtet ⟨2026, 1, 1⟩ true false = some false ∧
    erwerberVerpflichtet ⟨2026, 1, 1⟩ false true = some false := by decide
-- Zahlung am 2. 3. 2020: die sechs Jahre enden am 2. 3. 2026.
example : rueckersatz ⟨2020, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = some .behoerdeBestimmt ∧
    rueckersatz ⟨2020, 3, 2⟩ ⟨2026, 3, 3⟩ ⟨2026, 4, 1⟩ = some .ausgeschlossen ∧
    rueckersatz ⟨2020, 3, 2⟩ ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ = some .offen ∧
    rueckersatz ⟨2005, 3, 2⟩ ⟨2012, 3, 1⟩ ⟨2012, 3, 1⟩ = none := by decide +kernel
-- Zahlung am 1. 3. 2020: Die sechs Jahre enden am Sonntag, 1. 3. 2026.
example : rueckersatz ⟨2020, 3, 1⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ = some .offen ∧
    rueckersatz ⟨2020, 3, 1⟩ ⟨2026, 3, 3⟩ ⟨2026, 4, 1⟩ = some .ausgeschlossen := by decide +kernel
example : aufloesungZuGenehmigen ⟨2026, 1, 1⟩ true true true false = some true ∧
    aufloesungZuGenehmigen ⟨2026, 1, 1⟩ true true false true = some true ∧
    aufloesungZuGenehmigen ⟨2026, 1, 1⟩ true true false false = some false ∧
    aufloesungZuGenehmigen ⟨2026, 1, 1⟩ true false true true = some false ∧
    aufloesungZuGenehmigen ⟨2026, 1, 1⟩ false true true true = some false := by decide

example : satzungVollstaendig ⟨2026, 1, 1⟩ (fun _ => true) = some true ∧
    satzungVollstaendig ⟨2026, 1, 1⟩ (fun i => i != .nameSitzZweck) = some false ∧
    satzungVollstaendig ⟨2026, 1, 1⟩ (fun i => i != .rechteUndPflichten) = some false ∧
    satzungVollstaendig ⟨2026, 1, 1⟩ (fun i => i != .grundstueckeUndSchluessel) = some false ∧
    satzungVollstaendig ⟨2026, 1, 1⟩ (fun i => i != .organe) = some false ∧
    satzungVollstaendig ⟨2026, 1, 1⟩ (fun i => i != .vertretung) = some false ∧
    satzungVollstaendig ⟨2026, 1, 1⟩ (fun i => i != .voranschlagUndPruefung) = some false ∧
    satzungVollstaendig ⟨2026, 1, 1⟩ (fun i => i != .aufloesung) = some false := by decide
example : satzungGenehmigungPflicht ⟨2026, 1, 1⟩ (fun _ => true) .ja = some .ja ∧
    satzungGenehmigungPflicht ⟨2026, 1, 1⟩ (fun _ => true) .nein = some .nein ∧
    satzungGenehmigungPflicht ⟨2026, 1, 1⟩ (fun i => i != .organe) .ja = some .nein ∧
    satzungGenehmigungPflicht ⟨2012, 1, 1⟩ (fun _ => true) .ja = none := by decide
example : einbeziehungMoeglich ⟨2026, 1, 1⟩ true true false .nein = some .ja ∧
    einbeziehungMoeglich ⟨2026, 1, 1⟩ true false false .ja = some .nein ∧
    einbeziehungMoeglich ⟨2026, 1, 1⟩ false true true .nein = some .nein ∧
    einbeziehungMoeglich ⟨2026, 1, 1⟩ false false true .ja = some .ja := by decide
example : ausscheidenMoeglich ⟨2026, 1, 1⟩ true true false .nein = some .ja ∧
    ausscheidenMoeglich ⟨2026, 1, 1⟩ true false false .ja = some .nein ∧
    ausscheidenMoeglich ⟨2026, 1, 1⟩ false false true .ja = some .ja ∧
    ausscheidenMoeglich ⟨2026, 1, 1⟩ false true true .offen = some .offen := by decide
example : umzulegen ⟨2026, 1, 1⟩ 1000 300 = some 700 ∧ umzulegen ⟨2026, 1, 1⟩ 1000 1200 = some 0 := by decide
example : behoerdeEntscheidetStreit ⟨2026, 1, 1⟩ true false = some true ∧ behoerdeEntscheidetStreit ⟨2026, 1, 1⟩ true true = some false ∧
    behoerdeEntscheidetStreit ⟨2026, 1, 1⟩ false false = some false := by decide

/-- Unmögliche Eingaben (mehr Ja-Stimmen als Stimmen, Antrag vor der Zahlung, Bescheid vor dem Antrag) werden nicht entschieden. -/
theorem unmoegliche_eingaben_genossenschaft :
    beschlussZweiDrittel ⟨2026, 1, 1⟩ 5 3 = none ∧ einfacheMehrheit ⟨2026, 1, 1⟩ 5 3 = none ∧
    mehrheitNachEinheitswert ⟨2026, 1, 1⟩ 5 3 = none ∧ rueckersatz ⟨2026, 1, 1⟩ ⟨2025, 1, 1⟩ ⟨2026, 2, 1⟩ = none ∧
    rueckersatz ⟨2025, 1, 1⟩ ⟨2026, 2, 1⟩ ⟨2026, 1, 1⟩ = none := by decide +kernel

/-- Alle Stimmen dafür ist die Grenze der möglichen Eingaben, auch bei einer einzigen Stimme. -/
theorem alle_stimmen_dafuer :
    beschlussZweiDrittel ⟨2026, 1, 1⟩ 1 1 = some true ∧ einfacheMehrheit ⟨2026, 1, 1⟩ 3 3 = some true := by decide +kernel

end AustrianLawLean.VbgStrG.Genossenschaft
