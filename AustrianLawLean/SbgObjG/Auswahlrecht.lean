import AustrianLawLean.SbgObjG.Bewerbungsfrist
import AustrianLawLean.Grundlagen.Fristende

/-!
# Salzburger Objektivierungsgesetz 2017: Ausschreibung, Ausnahmen, Auswahlverfahren und Auskunft für Bewerberinnen und Bewerber

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, geltende Fassung am 1. Jänner 2027 (Gesetzesnummer `20001096`), § 3 (`LSB40032313`), § 7
(`LSB40025081`), § 8 (`LSB40029331`), § 9 (`LSB40029330`), § 13 (`LSB40029717`), § 14 (`LSB40029335`). § 3 in dieser Fassung
gilt vom 1. 1. 2027 bis 30. 6. 2027; die Fassung ab 1. 7. 2027 (`LSB40031329`) ist die zweite gerechnete.

## Die Fassung ab 1. Juli 2027

LGBl. Nr. 68/2026 Art. XIII (Begleitgesetz zum Salzburger Landesbedienstetengesetz), § 17 Abs 7: Die §§ 1 Abs 1, 2 Abs 2,
3 Abs 1, 3 und 8 und 10 Abs 1 treten mit 1. Juli 2027 in Kraft. LGBl. Nr. 134/2026 Art. II, § 17 Abs 8 hält den letzten Satz
des § 3 Abs 8 auch nach dem Inkrafttreten von LGBl. Nr. 68/2026 außer Kraft. Für das Modell ändert sich:

* § 3 Abs 3 Z 2 nennt jetzt auch die Leitung „einer Fachgruppe im Amt der Salzburger Landesregierung“: sie wird öffentlich
  ausgeschrieben (vorher intern, Abs 4).
* § 3 Abs 8 Z 1 verweist auf „§ 82 Abs 5 Z 4 LBG“ (vorher § 8 Abs 4 L-BG).
* § 3 Abs 8 Z 2 lit b: Bisher entfällt die Ausschreibung, wenn die frühere Funktion „aufgrund einer lediglich befristeten
  Bestellung gemäß § 6 Abs 6 oder in Folge einer Strukturreform nicht mehr ausgeübt wird“; ab 1. 7. 2027, wenn sie „aus einem
  anderen Grund als dem Auslaufen einer befristeten Bestellung gemäß § 6 Abs 5 nicht mehr ausgeübt wird“. Der Wortlaut des
  RIS zu § 6 (`LSB40032314`) nennt in Abs 5 die befristete Erstbestellung für fünf Jahre und in Abs 6 die Befristung, weil
  die Planstelle nicht dauernd verliehen werden kann.

Der maßgebliche Tag ist der Tag der Bestellung (Lesart: das Begleitgesetz hat dazu keine Übergangsregel).

Ergänzend gelesen, ohne eigene Rechnung: § 1, § 2 und § 12.

## Geltungsbeginn

Die Funktionen antworten für Tage ab dem 1. 1. 2027 (`imZeitraum`); davor `none`. §§ 7, 8, 9, 13 und 14 sind durch die
Novellen zum 1. 7. 2027 nicht geändert (RIS, Fassung vom 1. 7. 2027, gelesen am 1. Jänner 2027).

## Rechtsprechung

Abgefragt am 1. Jänner 2027 (LVwG und VwGH, Rechtssätze, Suchworte ‚Salzburger Objektivierungsgesetz‘): 0 Treffer. Andere Gerichte
und Suchen nach einzelnen Paragrafen nicht abgefragt.

## Befunde

* **Wer eine leitende Stelle im Salzburger Landesdienst besetzen will, muss sie ausschreiben (`sbgobjg_ausschreibung_fuehrung`):**
  bestimmte Spitzenfunktionen öffentlich, die übrigen intern; bei weniger als drei geeigneten internen Bewerbungen folgt eine
  zweite interne oder eine externe Ausschreibung.
* **Neuaufnahmen werden öffentlich ausgeschrieben (`sbgobjg_ausschreibung_aufnahme`):** außer bei den aufgezählten Ausnahmen,
  etwa befristeten Anstellungen bis neun Monate.
* **Ab Juli 2027 andere Ausnahmen (`sbgobjg_wegfall_grund`):** wer eine befristete Erstbestellung auslaufen lässt, kann
  sich darauf nicht stützen; andere Gründe, die frühere Funktion nicht mehr auszuüben, genügen jetzt.
* **Sechs Wochen für die Auskunft (`sbgobjg_auskunft_frist`):** wer nicht genommen wurde, kann binnen sechs Wochen nach der
  Verständigung Auskunft über das Ergebnis und die eigene Beurteilung verlangen.

## Annahmen und Lesarten

* Die Sechswochenfrist zählt ab Erhalt der Verständigung; ein Ende auf einem freien Tag bleibt offen.
* ‚Nur jene‘ (§ 9 Abs 1) ist eine notwendige Bedingung: wer sie erfüllt, ist damit noch nicht sicher einbezogen.
* Die Befristung bis zu neun Monaten (§ 8 Abs 2 Z 2) zählt in ganzen Monaten; Bruchteile sind Eingabe.
* Der Vermerk des RIS nach § 8 Abs 2 Z 2 (‚aufgehoben mit 31.12.2023‘) betrifft die frühere Z 2a: nur sie ist nach § 17 Abs 3 außer
  Kraft getreten (LGBl. Nr. 48/2022). Z 2 gilt weiter; § 8 Abs 4 verweist auf sie.

## Mutation

`tools/mutiere.py` (1. Jänner 2027): 148 Mutanten, 132 gültig, 132 getötet.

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
@nicht-modelliert 20001096/p6: wer bestellt und für wie lange; Abs 5 und 6 kommen nur als Wegfallgründe vor (`Wegfall`).
@nicht-modelliert 20001096/p3@LSB40032313/abs5b/satz3-4: Fortbestand der Bewerbungen und Wiederholung externer Ausschreibungen.
@nicht-modelliert 20001096/p3@LSB40032313/abs6: Organisation des Anforderungsprofils.
@nicht-modelliert 20001096/p8/abs5: Inhalt der Ausschreibung; ohne Frist und ohne Zahl.
@nicht-modelliert 20001096/p9/abs1/satz2: Prüfung durch die Personalstelle; Organisation.
@nicht-modelliert 20001096/p9/abs2-3: Ablauf des Auswahlverfahrens; Gestaltung durch die Personalstelle.
@nicht-modelliert 20001096/p13/abs2: Übermittlung an Gleichbehandlungsbeauftragte; Organrechte.
-/

-- Modultabelle: §§ 3, 7, 8, 9, 13, 14 Salzburger Objektivierungsgesetz 2017 | `sbgobjg_ausschreibung_fuehrung`, `sbgobjg_fachgruppe_ab_juli_2027`, `sbgobjg_wegfall_grund`, `sbgobjg_ausschreibung_aufnahme`, `sbgobjg_auskunft_frist`

set_option autoImplicit false

namespace AustrianLawLean.SbgObjG.Auswahlrecht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Liegt der Tag im gelesenen Zeitraum? -/
def imZeitraum (tag : Datum) : Bool := Datum.le giltAb tag

/-- Beginn der Fassung des § 3 nach LGBl. Nr. 68/2026 (§ 17 Abs 7). -/
def fassungJuli2027 : Datum := ⟨2027, 7, 1⟩

/-! ## Führungskräfte (§ 3) -/

/-- Welche Führungsfunktion wird bestellt? -/
inductive Funktion where
  /-- § 3 Abs 3 Z 1 bis 6: Landesamtsdirektion, Abteilungsleitung, Bezirkshauptleute, SALK-Leitungen und Abteilungsärzte. -/
  | spitzenfunktion
  /-- Leitung einer Fachgruppe im Amt der Salzburger Landesregierung: seit 1. 7. 2027 in § 3 Abs 3 Z 2, davor sonstige
      Führungskraft. -/
  | fachgruppenleitung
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

/-- Warum die frühere, durch Auswahlverfahren erlangte Funktion nicht mehr ausgeübt wird (§ 3 Abs 8 Z 2 lit b). -/
inductive Wegfall where
  /-- Auslaufen einer befristeten Bestellung nach § 6 Abs 5 (erstmalige Bestellung für fünf Jahre). -/
  | befristungErstbestellung
  /-- Befristung, weil die Planstelle nicht dauernd verliehen werden kann (§ 6 Abs 6). -/
  | befristungPlanstelle
  | strukturreform
  /-- Jeder andere Grund. -/
  | anderer
  deriving DecidableEq, Repr

/-- Gründe, aus denen Ausschreibung und Auswahlverfahren entfallen (§ 3 Abs 8). -/
structure Verwendungsaenderung where
  /-- Z 1: Verwendungsänderung nach der dort genannten Bestimmung (bis 30. 6. 2027 § 8 Abs 4 L-BG, danach § 82 Abs 5 Z 4
      LBG). -/
  nachLbg : Bool
  /-- Z 2 lit a: Verwendungsänderung oder Versetzung in eine Funktion derselben Wertigkeit wie bisher. -/
  gleicheWertigkeit : Bool
  /-- Z 2 lit b: Wird in eine Funktion derselben oder geringerer Wertigkeit wie eine frühere, durch Auswahlverfahren erlangte
      Funktion bestellt, warum wird die frühere nicht mehr ausgeübt? `none`: lit b liegt aus anderem Grund nicht vor. -/
  fruehereFunktion : Option Wegfall
  deriving DecidableEq, Repr

/-- § 3 Abs 8 Z 2 lit b: Reicht dieser Wegfallgrund am Tag der Bestellung? -/
def wegfallGenuegt (tag : Datum) (w : Wegfall) : Bool :=
  if Datum.lt tag fassungJuli2027 then w == .befristungPlanstelle || w == .strukturreform
  else w != .befristungErstbestellung

/-- § 3 Abs 8: Entfallen Ausschreibung und Auswahlverfahren? Ohne einen der Fälle sagt Abs 8 nichts; vor dem 1. 1. 2027
    `offen`.
    @key 20001096/p3@LSB40032313/abs8 -/
def ausschreibungEntfaellt (tag : Datum) (v : Verwendungsaenderung) : Wertung :=
  if !imZeitraum tag then .offen
  else if v.nachLbg || v.gleicheWertigkeit || v.fruehereFunktion.any (wegfallGenuegt tag) then .ja else .offen

/-- § 3 Abs 1 bis 4: Wie ist die Bestellung auszuschreiben? Die Ausnahmen des Abs 8 gehen vor.
    @key 20001096/p3@LSB40032313/abs1/satz1
    @key 20001096/p3@LSB40032313/abs2
    @key 20001096/p3@LSB40032313/abs3
    @key 20001096/p3@LSB40032313/abs4 -/
def ausschreibungFuehrung (tag : Datum) (f : Funktion) (v : Verwendungsaenderung) : Option Ausschreibungsart :=
  if !imZeitraum tag then none
  else some (
    if f == .landtagsdirektion then .nichtGeregelt
    else if f == .mitarbeiterstab || ausschreibungEntfaellt tag v == .ja then .keine
    else if f == .spitzenfunktion || (f == .fachgruppenleitung && !Datum.lt tag fassungJuli2027) then .oeffentlich
    else .intern)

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

def keineAenderung : Verwendungsaenderung := ⟨false, false, none⟩

theorem sbgobjg_ausschreibung_fuehrung :
    ausschreibungFuehrung ⟨2027, 1, 4⟩ .spitzenfunktion keineAenderung = some .oeffentlich ∧
    ausschreibungFuehrung ⟨2027, 1, 4⟩ .sonstige keineAenderung = some .intern ∧
    ausschreibungFuehrung ⟨2027, 1, 4⟩ .landtagsdirektion keineAenderung = some .nichtGeregelt ∧
    ausschreibungFuehrung ⟨2027, 1, 4⟩ .mitarbeiterstab keineAenderung = some .keine ∧
    ausschreibungFuehrung ⟨2027, 1, 4⟩ .sonstige ⟨true, false, none⟩ = some .keine ∧
    ausschreibungFuehrung ⟨2027, 1, 4⟩ .spitzenfunktion ⟨false, true, none⟩ = some .keine ∧
    ausschreibungFuehrung ⟨2027, 1, 4⟩ .spitzenfunktion ⟨false, false, some .strukturreform⟩ = some .keine ∧
    ausschreibungFuehrung ⟨2026, 12, 31⟩ .sonstige keineAenderung = none ∧
    ausschreibungFuehrung ⟨2027, 1, 1⟩ .sonstige keineAenderung = some .intern ∧
    ausschreibungFuehrung ⟨2027, 6, 30⟩ .sonstige keineAenderung = some .intern ∧
    ausschreibungFuehrung ⟨2027, 7, 1⟩ .sonstige keineAenderung = some .intern ∧
    ausschreibungEntfaellt ⟨2027, 1, 4⟩ keineAenderung = offen ∧
    ausschreibungEntfaellt ⟨2026, 12, 31⟩ ⟨true, false, none⟩ = offen ∧
    nachInternerAusschreibung ⟨2027, 2, 1⟩ false 2 = some .zweiteInterneOderExterne ∧
    nachInternerAusschreibung ⟨2027, 2, 1⟩ false 3 = some .keiner ∧
    nachInternerAusschreibung ⟨2027, 2, 1⟩ true 2 = some .externe ∧
    nachInternerAusschreibung ⟨2027, 7, 1⟩ true 2 = some .externe ∧
    nachInternerAusschreibung ⟨2026, 12, 31⟩ true 2 = none := by decide +kernel

/-- Die Leitung einer Fachgruppe wird bis 30. Juni 2027 intern, ab 1. Juli 2027 öffentlich ausgeschrieben. -/
theorem sbgobjg_fachgruppe_ab_juli_2027 :
    ausschreibungFuehrung ⟨2027, 6, 30⟩ .fachgruppenleitung keineAenderung = some .intern ∧
    ausschreibungFuehrung ⟨2027, 7, 1⟩ .fachgruppenleitung keineAenderung = some .oeffentlich := by decide +kernel

/-- Warum die frühere Funktion weg ist, zählt: das Auslaufen der fünfjährigen Erstbestellung nie, die Planstellen-Befristung
    und die Strukturreform immer, ein anderer Grund erst ab 1. Juli 2027. -/
theorem sbgobjg_wegfall_grund :
    ausschreibungEntfaellt ⟨2027, 6, 30⟩ ⟨false, false, some .anderer⟩ = offen ∧
    ausschreibungEntfaellt ⟨2027, 7, 1⟩ ⟨false, false, some .anderer⟩ = ja ∧
    ausschreibungEntfaellt ⟨2027, 6, 30⟩ ⟨false, false, some .befristungPlanstelle⟩ = ja ∧
    ausschreibungEntfaellt ⟨2027, 7, 1⟩ ⟨false, false, some .befristungPlanstelle⟩ = ja ∧
    ausschreibungEntfaellt ⟨2027, 6, 30⟩ ⟨false, false, some .strukturreform⟩ = ja ∧
    ausschreibungEntfaellt ⟨2027, 7, 1⟩ ⟨false, false, some .strukturreform⟩ = ja ∧
    ausschreibungEntfaellt ⟨2027, 6, 30⟩ ⟨false, false, some .befristungErstbestellung⟩ = offen ∧
    ausschreibungEntfaellt ⟨2027, 7, 1⟩ ⟨false, false, some .befristungErstbestellung⟩ = offen := by decide +kernel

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
    ausschreibungAufnahme ⟨2027, 7, 1⟩ .regulaer = some ja ∧ ausschreibungAufnahme ⟨2026, 12, 31⟩ .regulaer = none ∧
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
    auskunftRechtzeitig ⟨2027, 3, 6⟩ ⟨2027, 4, 19⟩ = some offen ∧ auskunftRechtzeitig ⟨2026, 12, 31⟩ ⟨2027, 1, 2⟩ = none := by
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
