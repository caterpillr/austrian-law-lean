import AustrianLawLean.SbgObjG.Bewerbungsfrist
import AustrianLawLean.Grundlagen.Fristende

/-!
# Salzburger Objektivierungsgesetz 2017: Ausschreibung, Ausnahmen, Auswahlverfahren und Auskunft für Bewerberinnen und Bewerber

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, geltende Fassung am 1. Jänner 2027 (Gesetzesnummer `20001096`), § 3 (`LSB40032313`), § 7
(`LSB40025081`), § 8 (`LSB40029331`), § 9 (`LSB40029330`), § 13 (`LSB40029717`), § 14 (`LSB40029335`). § 3 in dieser Fassung
gilt vom 1. 1. 2027 bis 30. 6. 2027.

Ergänzend gelesen, ohne eigene Rechnung: § 1, § 2 und § 12.

## Geltungsbeginn

Die Funktionen antworten für Tage vom 1. 1. 2027 bis 30. 6. 2027 (`imZeitraum`); sonst `none`.

## Rechtsprechung

Abgefragt am 1. Jänner 2027 (LVwG und VwGH, Rechtssätze, Suchworte ‚Salzburger Objektivierungsgesetz‘): 0 Treffer. Andere Gerichte
und Suchen nach einzelnen Paragrafen nicht abgefragt.

## Befunde

* **Wer eine leitende Stelle im Salzburger Landesdienst besetzen will, muss sie ausschreiben (`sbgobjg_ausschreibung_fuehrung`):**
  bestimmte Spitzenfunktionen öffentlich, die übrigen intern; bei weniger als drei geeigneten internen Bewerbungen folgt eine
  zweite interne oder eine externe Ausschreibung.
* **Neuaufnahmen werden öffentlich ausgeschrieben (`sbgobjg_ausschreibung_aufnahme`):** außer bei den aufgezählten Ausnahmen,
  etwa befristeten Anstellungen bis neun Monate.
* **Sechs Wochen für die Auskunft (`sbgobjg_auskunft_frist`):** wer nicht genommen wurde, kann binnen sechs Wochen nach der
  Verständigung Auskunft über das Ergebnis und die eigene Beurteilung verlangen.

## Annahmen und Lesarten

* Die Sechswochenfrist zählt ab Erhalt der Verständigung; ein Ende auf einem freien Tag bleibt offen.
* ‚Nur jene‘ (§ 9 Abs 1) ist eine notwendige Bedingung: wer sie erfüllt, ist damit noch nicht sicher einbezogen.
* Die Befristung bis zu neun Monaten (§ 8 Abs 2 Z 2) zählt in ganzen Monaten; Bruchteile sind Eingabe.
* Der Vermerk des RIS nach § 8 Abs 2 Z 2 (‚aufgehoben mit 31.12.2023‘) betrifft die frühere Z 2a: nur sie ist nach § 17 Abs 3 außer
  Kraft getreten (LGBl. Nr. 48/2022). Z 2 gilt weiter; § 8 Abs 4 verweist auf sie.

## Mutation

`tools/mutiere.py`: 127 Mutanten, 114 gültig, 112 getötet; die zwei Überlebenden (Grenztage des Zeitraums) sind durch
Beispiele geschlossen.

## Nicht modelliert

* Die Vorschlagskommission (§§ 4 bis 6), die Auswahlkommission (§§ 10, 11) und die Anstellungsentscheidung (§ 12): Zusammensetzung
  und Beschlüsse der Organe, keine Fristen oder Rechte der Bewerbenden.
* Die Anforderungsprofile (§ 3 Abs 5 und 6, § 8 Abs 5) und die Verschwiegenheit (§ 2): Inhalt und Organisation, ohne Zahl.
* Die Vorauswahl und die Endauswahl als Verfahrensablauf (§ 9 Abs 2 und 3): Ermessen und Verfahrensgestaltung.
* Die Übermittlungen an die Gleichbehandlungsbeauftragte oder den Gleichbehandlungsbeauftragten (§ 13 Abs 2): Organrechte.
* Die Übergangsbestimmungen (§§ 16 und 17).

## Stellen

@nicht-modelliert 20001096/p3@LSB40032313/abs1/satz2-4: Begriff der Führungskraft (Verweis auf LB-GG); Eingabe.
@nicht-modelliert 20001096/p3@LSB40032313/abs5: Ausschreibungstext und Anforderungsprofil; ohne Frist und ohne Zahl.
@nicht-modelliert 20001096/p3@LSB40032313/abs5a: intern vor öffentlich; dieselbe Regel steht in der Verordnung (`SbgObjV.Auswahl.externAusschreibenZulaessig`).
@nicht-modelliert 20001096/p3@LSB40032313/abs5b/satz3-4: Fortbestand der Bewerbungen und Wiederholung externer Ausschreibungen.
@nicht-modelliert 20001096/p3@LSB40032313/abs6: Organisation des Anforderungsprofils.
@nicht-modelliert 20001096/p8/abs5: Inhalt der Ausschreibung; ohne Frist und ohne Zahl.
@nicht-modelliert 20001096/p9/abs1/satz2: Prüfung durch die Personalstelle; Organisation.
@nicht-modelliert 20001096/p9/abs2-3: Ablauf des Auswahlverfahrens; Gestaltung durch die Personalstelle.
@nicht-modelliert 20001096/p13/abs2: Übermittlung an Gleichbehandlungsbeauftragte; Organrechte.
-/

-- Modultabelle: §§ 3, 7, 8, 9, 13, 14 Salzburger Objektivierungsgesetz 2017 | `sbgobjg_ausschreibung_fuehrung`, `sbgobjg_ausschreibung_aufnahme`, `sbgobjg_auskunft_frist`

set_option autoImplicit false

namespace AustrianLawLean.SbgObjG.Auswahlrecht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Liegt der Tag im gelesenen Zeitraum? -/
def imZeitraum (tag : Datum) : Bool := Datum.le giltAb tag && Datum.le tag giltBis

/-! ## Führungskräfte (§ 3) -/

/-- Welche Führungsfunktion wird bestellt? -/
inductive Funktion where
  /-- § 3 Abs 3 Z 1 bis 6: Landesamtsdirektion, Abteilungsleitung, Bezirkshauptleute, SALK-Leitungen und Abteilungsärzte. -/
  | spitzenfunktion
  /-- § 3 Abs 4: sonstige Führungskräfte. -/
  | sonstige
  /-- § 3 Abs 2 Satz 1: Landtagsdirektion; der 2. Abschnitt gilt nicht. -/
  | landtagsdirektion
  /-- § 3 Abs 2 Satz 2: Führungskräfte im Mitarbeiterstab der Landtagsklubs und der Mitglieder der Landesregierung. -/
  | mitarbeiterstab
  deriving DecidableEq, Repr

/-- Wie auszuschreiben ist. -/
inductive Ausschreibungsart where
  | oeffentlich
  | intern
  /-- Keine Ausschreibung nach diesem Gesetz nötig. -/
  | keine
  /-- Der 2. Abschnitt gilt nicht; andere Regeln sind nicht gelesen. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Gründe, aus denen Ausschreibung und Auswahlverfahren entfallen (§ 3 Abs 8). -/
structure Verwendungsaenderung where
  /-- Z 1: Verwendungsänderung nach § 8 Abs 4 L-BG. -/
  nachLbg : Bool
  /-- Z 2 lit a: Verwendungsänderung oder Versetzung in eine Funktion derselben Wertigkeit wie bisher. -/
  gleicheWertigkeit : Bool
  /-- Z 2 lit b: dieselbe oder geringere Wertigkeit wie eine frühere, durch Auswahlverfahren erlangte Funktion, die wegen einer
      Befristung nach § 6 Abs 6 oder einer Strukturreform nicht mehr ausgeübt wird. -/
  fruehereFunktion : Bool
  deriving DecidableEq, Repr

/-- § 3 Abs 8: Entfallen Ausschreibung und Auswahlverfahren? Ohne einen der Fälle sagt Abs 8 nichts.
    @key 20001096/p3@LSB40032313/abs8 -/
def ausschreibungEntfaellt (v : Verwendungsaenderung) : Wertung :=
  if v.nachLbg || v.gleicheWertigkeit || v.fruehereFunktion then .ja else .offen

/-- § 3 Abs 1 bis 4: Wie ist die Bestellung auszuschreiben? Die Ausnahmen des Abs 8 gehen vor.
    @key 20001096/p3@LSB40032313/abs1/satz1
    @key 20001096/p3@LSB40032313/abs2
    @key 20001096/p3@LSB40032313/abs3
    @key 20001096/p3@LSB40032313/abs4 -/
def ausschreibungFuehrung (tag : Datum) (f : Funktion) (v : Verwendungsaenderung) : Option Ausschreibungsart :=
  if !imZeitraum tag then none
  else some (
    if f == .landtagsdirektion then .nichtGeregelt
    else if f == .mitarbeiterstab || ausschreibungEntfaellt v == .ja then .keine
    else if f == .spitzenfunktion then .oeffentlich else .intern)

/-- Was nach zu wenigen internen Bewerbungen zu geschehen hat. -/
inductive Nachschritt where
  | keiner
  /-- Zweite interne Ausschreibung mit eingeschränktem Profil oder externe. -/
  | zweiteInterneOderExterne
  | externe
  deriving DecidableEq, Repr

/-- § 3 Abs 5b: Bei weniger als drei Bewerbungen, die das Anforderungsprofil erfüllen.
    @key 20001096/p3@LSB40032313/abs5b/satz1
    @key 20001096/p3@LSB40032313/abs5b/satz2 -/
def nachInternerAusschreibung (tag : Datum) (zweite : Bool) (geeignete : Nat) : Option Nachschritt :=
  if !imZeitraum tag then none
  else some (if 3 ≤ geeignete then .keiner else if zweite then .externe else .zweiteInterneOderExterne)

def keineAenderung : Verwendungsaenderung := ⟨false, false, false⟩

theorem sbgobjg_ausschreibung_fuehrung :
    ausschreibungFuehrung ⟨2027, 1, 4⟩ .spitzenfunktion keineAenderung = some .oeffentlich ∧
    ausschreibungFuehrung ⟨2027, 1, 4⟩ .sonstige keineAenderung = some .intern ∧
    ausschreibungFuehrung ⟨2027, 1, 4⟩ .landtagsdirektion keineAenderung = some .nichtGeregelt ∧
    ausschreibungFuehrung ⟨2027, 1, 4⟩ .mitarbeiterstab keineAenderung = some .keine ∧
    ausschreibungFuehrung ⟨2027, 1, 4⟩ .sonstige ⟨true, false, false⟩ = some .keine ∧
    ausschreibungFuehrung ⟨2027, 1, 4⟩ .spitzenfunktion ⟨false, true, false⟩ = some .keine ∧
    ausschreibungFuehrung ⟨2027, 1, 4⟩ .spitzenfunktion ⟨false, false, true⟩ = some .keine ∧
    ausschreibungFuehrung ⟨2026, 12, 31⟩ .sonstige keineAenderung = none ∧
    ausschreibungFuehrung ⟨2027, 1, 1⟩ .sonstige keineAenderung = some .intern ∧
    ausschreibungFuehrung ⟨2027, 6, 30⟩ .sonstige keineAenderung = some .intern ∧
    ausschreibungFuehrung ⟨2027, 7, 1⟩ .sonstige keineAenderung = none ∧
    ausschreibungEntfaellt keineAenderung = offen ∧
    nachInternerAusschreibung ⟨2027, 2, 1⟩ false 2 = some .zweiteInterneOderExterne ∧
    nachInternerAusschreibung ⟨2027, 2, 1⟩ false 3 = some .keiner ∧
    nachInternerAusschreibung ⟨2027, 2, 1⟩ true 2 = some .externe ∧
    nachInternerAusschreibung ⟨2027, 7, 1⟩ true 2 = none := by decide +kernel

/-! ## Erstaufnahmen (§ 8) -/

/-- § 8 Abs 2: die Ausnahmen von der Ausschreibungspflicht, mit den Werten, auf die der Text abstellt. -/
inductive Anstellung where
  /-- Keine Ausnahme. -/
  | regulaer
  /-- Z 1: Mitarbeiterstab der Landtagsklubs, des Landtagspräsidiums oder der Landesregierung. -/
  | mitarbeiterstab
  /-- Z 2: befristet, mit der Höchstdauer in Monaten. -/
  | befristet (monate : Nat)
  /-- Z 3: Führungskraft nach § 3 Abs 3. -/
  | spitzenfunktion
  /-- Z 4: Patientinnen und Patienten der Psychiatrie in Rehabilitation. -/
  | rehabilitation
  /-- Z 5: Richterinnen und Richter des Landesverwaltungsgerichts. -/
  | richter
  /-- Z 6: befristet auf die Dauer einer Refundierung durch Dritte. -/
  | refundiert
  /-- Z 7: Entlohnung unter der Geringfügigkeitsgrenze. -/
  | geringfuegig
  /-- Z 8: schon in einem Lehrverhältnis zum Land aufgrund eines Verfahrens nach diesem Gesetz. -/
  | ausLehre
  /-- Z 9: arbeitsmarktpolitisch mit dem AMS. -/
  | arbeitsmarktpolitisch
  /-- Z 10: Landesbeamtin oder Landesbeamter im Ruhestand, befristet, mit überwiegendem Interesse des Landes. -/
  | ruhestand (monate : Nat) (ueberwiegendesInteresse : Bool)
  /-- Z 11: nur Auslandstätigkeit, Lebensmittelpunkt im Ausland. -/
  | ausland
  /-- Z 12: nach einem Ausbildungsvertrag. -/
  | ausbildungsvertrag
  deriving DecidableEq, Repr

/-- § 8 Abs 2: Ist die Anstellung ausgenommen? Bei der Befristung (Z 2 und Z 10) nur innerhalb der Höchstdauer. -/
def ausgenommen : Anstellung → Bool
  | .regulaer => false
  | .befristet m => decide (m ≤ 9)
  | .ruhestand m interesse => decide (m ≤ 24) && interesse
  | _ => true

/-- § 8 Abs 1 und 2: Muss vor der Erstaufnahme öffentlich ausgeschrieben werden?
    @key 20001096/p8/abs1
    @key 20001096/p8/abs2 -/
def ausschreibungAufnahme (tag : Datum) (a : Anstellung) : Option Wertung :=
  if !imZeitraum tag then none
  else some (if ausgenommen a then .nein else .ja)

/-- § 8 Abs 3: Müssen sich ohne Auswahlverfahren Aufgenommene später einem Verfahren mit Ausschreibung unterziehen? Z 1, 4 und 6
    nur bei weniger als drei Dienstjahren (bei Z 1 und 6 beim Wechsel auf einen nicht ausgenommenen Dienstposten, bei Z 4 nach
    Ende der Rehabilitation), Z 7 bei jedem Wechsel auf einen unbefristeten anderen Dienstposten. Andere Fälle regelt Abs 3 nicht.
    @key 20001096/p8/abs3 -/
def nachholverfahren (tag : Datum) (a : Anstellung) (wechselOderEnde : Bool) (dienstjahre : Nat)
    (zielAusgenommen zielBefristet : Bool) :
    Option Wertung :=
  if !imZeitraum tag then none
  else some (match a with
    | .mitarbeiterstab | .refundiert =>
        if wechselOderEnde && !zielAusgenommen && decide (dienstjahre < 3) then .ja else .offen
    | .rehabilitation => if wechselOderEnde && decide (dienstjahre < 3) then .ja else .offen
    | .geringfuegig => if wechselOderEnde && !zielBefristet then .ja else .offen
    | _ => .offen)

/-- § 8 Abs 4: Wird bei einer befristet besetzten Stelle (Abs 2 Z 2) ein längerer Bedarf bekannt, ist unverzüglich öffentlich
    auszuschreiben.
    @key 20001096/p8/abs4 -/
def unverzueglichAusschreiben (befristetNachZ2 bedarfUeberBefristungBekannt : Bool) : Wertung :=
  if befristetNachZ2 && bedarfUeberBefristungBekannt then .ja else .offen

theorem sbgobjg_ausschreibung_aufnahme :
    ausschreibungAufnahme ⟨2027, 1, 4⟩ .regulaer = some ja ∧ ausschreibungAufnahme ⟨2027, 1, 4⟩ (.befristet 9) = some nein ∧
    ausschreibungAufnahme ⟨2027, 1, 4⟩ (.befristet 10) = some ja ∧
    ausschreibungAufnahme ⟨2027, 1, 4⟩ (.ruhestand 24 true) = some nein ∧
    ausschreibungAufnahme ⟨2027, 1, 4⟩ (.ruhestand 25 true) = some ja ∧
    ausschreibungAufnahme ⟨2027, 1, 4⟩ (.ruhestand 12 false) = some ja ∧
    ausschreibungAufnahme ⟨2027, 1, 4⟩ .geringfuegig = some nein ∧ ausschreibungAufnahme ⟨2027, 1, 4⟩ .ausLehre = some nein ∧
    ausschreibungAufnahme ⟨2027, 7, 1⟩ .regulaer = none ∧
    nachholverfahren ⟨2027, 1, 4⟩ .mitarbeiterstab true 2 false true = some ja ∧
    nachholverfahren ⟨2027, 1, 4⟩ .refundiert true 3 false false = some offen ∧
    nachholverfahren ⟨2027, 1, 4⟩ .mitarbeiterstab true 2 true false = some offen ∧
    nachholverfahren ⟨2027, 1, 4⟩ .rehabilitation true 2 true true = some ja ∧
    nachholverfahren ⟨2027, 1, 4⟩ .rehabilitation true 3 false false = some offen ∧
    nachholverfahren ⟨2027, 1, 4⟩ .geringfuegig true 10 true false = some ja ∧
    nachholverfahren ⟨2027, 1, 4⟩ .geringfuegig true 10 false true = some offen ∧
    nachholverfahren ⟨2027, 1, 4⟩ .geringfuegig false 10 false false = some offen ∧
    nachholverfahren ⟨2027, 1, 4⟩ (.befristet 6) true 1 false false = some offen ∧
    unverzueglichAusschreiben true true = ja ∧ unverzueglichAusschreiben true false = offen ∧
    unverzueglichAusschreiben false true = offen := by decide +kernel

/-- § 8 Abs 6: Die Bewerbungsfrist der Aufnahme ist wie bei Führungskräften zwei Wochen.
    @key 20001096/p8/abs6 -/
def aufnahmeBewerbungsfristGenuegt (erschienen : List Datum) (ende : Datum) : Wertung :=
  bewerbungsfristGenuegt erschienen ende

/-! ## Auswahlverfahren und Auskunft (§§ 7, 9, 13, 14) -/

/-- § 9 Abs 1: Darf die Bewerbung in das Auswahlverfahren einbezogen werden? Nur bei fristgerechter Bewerbung und erfüllten oder
    bis zum Beschäftigungsbeginn voraussichtlich erfüllten zwingenden Erfordernissen; allein daraus folgt kein `ja`.
    @key 20001096/p9/abs1/satz1 -/
def einbeziehbar (tag : Datum) (fristgerecht : Bool) (erfuellt voraussichtlichBisBeginn : Wertung) : Option Wertung :=
  if !imZeitraum tag then none
  else some (
    if !fristgerecht || (erfuellt.oder voraussichtlichBisBeginn) == .nein then .nein else .offen)

/-- § 9 Abs 4: Bleibt eine Leistungsniveau-Schwelle für die Endauswahl zulässig? Sie darf nicht dazu führen, dass weniger als drei
    Bewerberinnen und Bewerber die Endauswahl erreichen. Dass die Schwelle sonst zulässig ist, sagt der Text nicht (`offen`).
    @key 20001096/p9/abs4 -/
def schwelleZulaessig (ohneSchwelle mitSchwelle : Nat) : Wertung :=
  if mitSchwelle < 3 && mitSchwelle < ohneSchwelle then .nein else .offen

/-- § 14 Abs 1: Werden Teilergebnisse übernommen, ist das strukturierte Gespräch jedenfalls zu wiederholen.
    @key 20001096/p14/abs1 -/
def gespraechZuWiederholen (teilergebnisseUebernommen : Bool) : Wertung := if teilergebnisseUebernommen then .ja else .offen

/-- § 14 Abs 2: Darf auf die Ergebnisse eines früheren Verfahrens mit demselben Profil zurückgegriffen werden? Nicht, wenn dessen
    Abschluss länger als 18 Monate zurückliegt oder das Profil abweicht; der Rückgriff steht im Ermessen.
    @key 20001096/p14/abs2 -/
def fruehereErgebnisseNutzbar (gleichesProfil : Bool) (abschluss tag : Datum) : Wertung :=
  if !gleichesProfil || Datum.lt (abschluss.plusMonate 18) tag then .nein else .ja

/-- § 7 und § 13 Abs 1: Bis wann kann Auskunft verlangt werden? Sechs Wochen ab Erhalt der Verständigung, dass man nicht in den
    Vorschlag aufgenommen (§ 7) oder nicht berücksichtigt (§ 13) wurde. `ja` am oder vor dem Ende, am Wochenende offen.
    @key 20001096/p7/t1
    @key 20001096/p13/abs1 -/
def auskunftRechtzeitig (verstaendigung verlangen : Datum) : Option Wertung :=
  if !imZeitraum verstaendigung then none
  else some (AustrianLawLean.Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung (verstaendigung.plusTage 42) verlangen)

theorem sbgobjg_auskunft_frist :
    auskunftRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 12⟩ = some ja ∧ auskunftRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 13⟩ = some nein ∧
    auskunftRechtzeitig ⟨2027, 3, 6⟩ ⟨2027, 4, 19⟩ = some offen ∧ auskunftRechtzeitig ⟨2027, 7, 1⟩ ⟨2027, 7, 2⟩ = none := by
  decide +kernel

theorem sbgobjg_auswahlverfahren :
    einbeziehbar ⟨2027, 1, 4⟩ true ja nein = some offen ∧ einbeziehbar ⟨2027, 1, 4⟩ true nein ja = some offen ∧
    einbeziehbar ⟨2027, 1, 4⟩ true nein nein = some nein ∧ einbeziehbar ⟨2027, 1, 4⟩ false ja ja = some nein ∧
    einbeziehbar ⟨2026, 12, 31⟩ true ja ja = none ∧ schwelleZulaessig 5 2 = nein ∧ schwelleZulaessig 5 3 = offen ∧
    schwelleZulaessig 2 2 = offen ∧ gespraechZuWiederholen true = ja ∧ gespraechZuWiederholen false = offen ∧
    fruehereErgebnisseNutzbar true ⟨2025, 7, 5⟩ ⟨2027, 1, 5⟩ = ja ∧
    fruehereErgebnisseNutzbar true ⟨2025, 7, 4⟩ ⟨2027, 1, 5⟩ = nein ∧
    fruehereErgebnisseNutzbar false ⟨2026, 7, 4⟩ ⟨2027, 1, 5⟩ = nein := by decide +kernel

theorem sbgobjg_aufnahme_frist :
    aufnahmeBewerbungsfristGenuegt [⟨2027, 3, 1⟩] ⟨2027, 3, 15⟩ = ja ∧
    aufnahmeBewerbungsfristGenuegt [⟨2027, 3, 1⟩] ⟨2027, 3, 14⟩ = nein := by decide +kernel

end AustrianLawLean.SbgObjG.Auswahlrecht
