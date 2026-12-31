import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Organisationsstatut für Heilpädagogische Kindergärten und Heilpädagogische Horte (Steiermark)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Organisationsstatut für Heilpädagogische Kindergärten und Heilpädagogische Horte (Steiermark), Gesetzesnummer `20000283`,
Fassung vom 31. Dezember 2026, CC BY 4.0.
Fassung: Gesetzesnummer `20000283`, § 2 (`LST40004189`), § 4 (`LST40004191`), § 6 (`LST40004193`), § 8 (`LST40004195`),
§ 12 (`LST40004199`); alle seit 1. August 2002.

Zitate (wörtlich, aus dem Volltext):

* **§ 2 Abs 2:** „Voraussetzung für die Aufnahme ist die Zumutbarkeit des Besuches einer der Organisationsformen sowohl für das Kind als
  auch für das Betreuungspersonal sowie das Vorhandensein eines Platzes in einer bewilligten Gruppe der jeweiligen Organisationsform.
  Bei Kindern mit besonderen Erziehungsansprüchen darüber hinaus die Vorlage eines rechtskräftigen Bescheides nach dem
  Steiermärkischen Behindertengesetz.“
* **§ 4 Abs 2 Satz 1:** „Sofern Sonderkindergartenpädagoginnen bzw. Sondererzieherinnen an Horten nicht zur Verfügung stehen, kann der
  Erhalter mit Bewilligung der Steiermärkischen Landesregierung Kindergartenpädagoginnen bzw. Erzieherinnen an Horten ohne
  Sonderausbildung befristet verwenden.“
* **§ 4 Abs 2 Satz 2:** „Weiters kann der Erhalter mit Bewilligung der Steiermärkischen Landesregierung, sofern
  Sonderkindergartenpädagoginnen bzw. Sondererzieherinnen an Horten nicht verpflichtet werden können, Kindergartenpädagoginnen bzw.
  Erzieherinnen an Horten mit einer zusätzlichen Ausbildung zur diplomierten Sozialpädagogin, mit dem Schwerpunkt ihrer Ausbildung auf
  Sonderpädagogik, unbefristet verwenden.“
* **§ 6 Abs 1 (Einleitung und lit a):** „Pro kooperativer Gruppe sowie pro Integrationsgruppe stehen a) für Tätigkeiten des ärztlichen
  Fachpersonals insgesamt 6 Stunden im Monat zur Verfügung;“ lit b: „… 6 Stunden pro Woche …“, lit c: „… 10 Stunden pro Woche …“
* **§ 6 Abs 2:** „Pro Team der Integrativen Zusatzbetreuung stehen a) … 6 Stunden monatlich …, b) … 10 Stunden pro Woche …,
  c) … 15 Stunden pro Woche … zur Verfügung;“
* **§ 8 Satz 2:** „Daher hat zur Wahrung und Förderung des Wohles und der Entwicklung der Kinder das gesamte Betreuungspersonal je Gruppe
  jeweils 2 Stunden im Monat zur interdisziplinären Zusammenarbeit zusammenzutreffen.“
* **§ 8 Satz 5:** „Diese Treffen haben für das pädagogische Fachpersonal während der Vorbereitungszeit stattzufinden.“
* **§ 12:** „Diese Verordnung tritt mit dem der Kundmachung folgenden Monatsersten, das ist der 1. August 2002, in Kraft.“

## Geltungsbeginn

Alle modellierten Bestimmungen gelten seit 1. August 2002 (§ 12). Nur die Funktionen mit Stichtag (`keinAufnahmehindernis`,
`besetztKooperativIntegration`, `innerhalbKontingent`) geben für einen Stichtag davor `none`; die übrigen sind für frühere Stichtage nicht zu
verwenden. Eine spätere Änderung ist im RIS nicht gefunden; die Fassung ist die vom 31. Dezember 2026.

## Rechtsprechung

Normabfragen `Organisationsstatut Heilpädagogische Kindergärten Stmk 2002` zu §§ 2, 4, 6, 8 und 12 (Vwgh, Lvwg, Vfgh, Justiz).
Zu § 4 ein Rechtssatz des Landesverwaltungsgerichts Steiermark, ECLI:AT:LVWGST:2025:LVwG.70.36.4802.2024 (1. August 2025,
LVwG 70.36-4802/2024), der sagt, was § 4 Abs 1 nicht hergibt: »Ein Anspruch auf eine individuelle Betreuungsperson in einem Heilpädagogischen
Kindergarten, Integrationsgruppe, kann nicht auf § 57 Abs 6 StKBBG 2019 iVm § 4 Abs 1 Organisationsstatut für Heilpädagogische Kindergärten
und Heilpädagogische Horte gestützt werden.« Das ist Auslegung über den Wortlaut hinaus; das Modell rechnet die Besetzung der Gruppe, nicht
einen Anspruch des Kindes. Zu §§ 2, 6, 8 und 12 keine Rechtssätze. Die Normabfrage zu § 4 nennt dieselbe Entscheidung zweimal (Text und Rechtssatz).

## Spannungen

Keine.

## Befunde

* Ein Kind mit besonderen Erziehungsansprüchen kann ohne rechtskräftigen Bescheid nach dem Steiermärkischen Behindertengesetz nicht
  aufgenommen werden (`keinAufnahmehindernisW`, Tatsache schlägt Wertung).
* Die Zumutbarkeit ist eine Wertung und kann einen fehlenden Platz nicht ausgleichen: Ohne Platz ist es `nein`, auch wenn die
  Zumutbarkeit ja ist.
* Eine befristete Verwendung ohne Sonderausbildung (§ 4 Abs 2 Satz 1) braucht die Bewilligung und die Nichtverfügbarkeit einer
  Sonderpädagogin; eine unbefristete mit zusätzlicher Ausbildung (Satz 2) braucht zusätzlich die Nichtverpflichtbarkeit
  (`befristetW`, `unbefristetW`).
* Die Betreuungszeit des Fachpersonals ist eine Obergrenze je Gruppe und Zeitraum; Monat und Woche werden nicht umgerechnet
  (`innerhalbKontingentW`).
* Die Besetzung nach § 4 Abs 1 ist eine Pflicht der Gruppe. Sie gibt nach dem Rechtssatz des Landesverwaltungsgerichts keinen Anspruch
  eines einzelnen Kindes auf eine individuelle Betreuungsperson; das Modell rechnet dazu nichts (`besetztKooperativIntegrationW`).
* Das Steiermärkische Kinderbildungs- und -betreuungsgesetz 2019 (StKBBG 2019) nennt die Organisationsformen in § 57 Abs 1
  bis 3 (kooperative Gruppen, Integrationsgruppen, Integrative Zusatzbetreuung), § 57 Abs 6 ermächtigt zur Verordnung. §§ 1
  und 2 Abs 4 des Statuts verweisen noch auf das Gesetz LGBl. Nr. 22/2000; das Modell stützt sich nicht darauf.

## Annahmen

* Die Eingaben zu Platz, Bescheid, Fachpersonal, Bewilligung und Vorbereitungszeit sind Tatsachen.
* „Zumutbarkeit“ (§ 2 Abs 2) ist eine Wertung, die das Modell nicht trifft; sie wird als Eingabe übergeben.
* „Ja“ bei § 2 heißt nur: der Aufnahme steht kein Hindernis entgegen. Die Aufnahme entscheidet der Erhalter nach Anhörung der Leiterin
  (§ 2 Abs 3), das Modell rechnet diese Entscheidung nicht.
* „Stunden … zur Verfügung“ (§ 6) wird als Höchstmenge gelesen: Mehr Stunden als das Kontingent sind nicht vorgesehen. Der Text sagt das
  nicht ausdrücklich (Lesart).
* ‚2 Stunden im Monat … zusammenzutreffen‘ (§ 8 Satz 2) wird als Mindestumfang gelesen, die genaue Dauer ist nicht ausdrücklich bestimmt.

## Nicht modelliert

* **Gruppengrößen (§ 14 StKBBG 2019, `LST40036576`), nicht in diesem Statut:** je Gruppe höchstens sechs Kinder mit
  besonderen Erziehungsansprüchen (kooperative Gruppe) oder fünf und dreizehn ohne (Integrationsgruppe), Mindestzahlen vier
  bzw. vier und sechs (Abs 5), in der Integrativen Zusatzbetreuung fünf. Die Funktion zur Aufnahme nimmt den freien
  Platz als Eingabe. Das Personal regelt nach § 17 Abs 3 lit f die Verordnung nach § 57 Abs 6 lit b.
* § 1: Anwendungsbereich (Verweis auf § 47 Abs 1 des Steiermärkischen Kinderbetreuungsgesetzes): Geltung, keine Rechtsfolge.
* @nicht-modelliert 20000283/p2/abs1: Aufnahme- und Beratungsgespräche und Rücksprache mit dem Fachpersonal (Verfahren).
* @nicht-modelliert 20000283/p2/abs3: Entscheidung des Erhalters nach Anhörung der Leiterin (Zuständigkeit; die Entscheidung selbst ist nicht gerechnet).
* @nicht-modelliert 20000283/p2/abs4: Aufnahme ohne besondere Erziehungsansprüche in Integrationsgruppen: verweist auf das Kinderbetreuungsgesetz.
* § 3: Übertritt während des Betriebsjahres: wendet § 2 an (Verweis, keine eigene Regel).
* § 5 Abs 1: Begriffe des ärztlichen, psychologischen und therapeutischen Fachpersonals: ohne eigene Rechtsfolge, im Modell als Gesamtheit (`fachpersonalDa`).
* § 5 Abs 2: Auswahl des Fachpersonals nach Abklärung des Bedarfs (Verfahren).
* § 7 Abs 1: Aufgaben des Betreuungspersonals (Wahrnehmung, Förderung, Arbeit nach dem Stand der Heil- und Sonderpädagogik).
* § 7 Abs 2: Verlaufsdokumentation und Betreuungsberichte am Ende des Betriebsjahres.
* § 7 Abs 3: Einsatzpläne der Integrativen Zusatzbetreuung und ihre Vorlage bei der Landesregierung.
* § 7 Abs 4: Arbeitszeitbestätigungen der Integrativen Zusatzbetreuung.
* @nicht-modelliert 20000283/p8/t1/satz1: Zusammenarbeit aller Fachdisziplinen als Voraussetzung (Grundsatz ohne Zahl).
* @nicht-modelliert 20000283/p8/t1/satz3: Förder- und Therapiepläne und ihre regelmäßige Überprüfung.
* @nicht-modelliert 20000283/p8/t1/satz4: Information und Einbeziehung der Eltern.
* § 9: Verpflegung der Kinder (Pflicht des Erhalters, ohne Zahl oder Frist).
* § 10 Abs 1: Einnahmen und Beiträge; die Beträge stehen in anderen Gesetzen und Verordnungen.
* § 10 Abs 2: Zusatzbetrag auf Antrag bei begründetem Mehrbedarf (Ermessen des Landes).
* § 11: Geschlechtsspezifische Bezeichnungen (Auslegungsregel).
-/

-- Modultabelle: §§ 2, 4, 6 und 8 des Organisationsstatuts Heilpädagogische Kindergärten und Horte (Steiermark) | `keinAufnahmehindernisW`, `innerhalbKontingentW`, `zusammenkunftW`

namespace AustrianLawLean.StmkHeilpaed.Organisation

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Geltungsbeginn der Verordnung (§ 12): der Monatserste nach der Kundmachung, 1. August 2002.
    @key p12 -/
def beginn : Datum := ⟨2002, 8, 1⟩

/-- Die Antwort `x` nur, wenn der Stichtag nicht vor dem Geltungsbeginn liegt. -/
def seit {α : Type} (stichtag : Datum) (x : α) : Option α :=
  if Datum.le beginn stichtag then some x else none

/-- Aufnahme eines Kindes (§ 2 Abs 2): kein Hindernis, wenn Zumutbarkeit (eine Wertung, zwei Kriterien: für das Kind und für das
Betreuungspersonal), ein Platz in einer bewilligten Gruppe und bei einem besonderen Erziehungsanspruch ein rechtskräftiger Bescheid
vorliegen. Fehlen Platz oder Bescheid, steht fest, dass es nicht geht: `nein`. Für Kinder ohne besonderen Erziehungsanspruch in einer
Integrationsgruppe verweist § 2 Abs 4 auf das Kinderbetreuungsgesetz: `offen`, nicht gerechnet.
`ja` heißt nur, dass der Aufnahme nichts entgegensteht; die Entscheidung trifft der Erhalter (§ 2 Abs 3).
    @key p2/abs2 @key p2/abs4 -/
def keinAufnahmehindernisW (zumutbar : Wertung) (platz besondererAnspruch bescheid integrationOhneAnspruch : Bool) : Wertung :=
  if integrationOhneAnspruch then .offen
  else if !platz then .nein
  else if besondererAnspruch && !bescheid then .nein
  else zumutbar

/-- Aufnahme mit Geltungsbeginn; davor `none`. -/
def keinAufnahmehindernis (stichtag : Datum) (zumutbar : Wertung) (platz besondererAnspruch bescheid integrationOhneAnspruch : Bool) :
    Option Wertung :=
  seit stichtag (keinAufnahmehindernisW zumutbar platz besondererAnspruch bescheid integrationOhneAnspruch)

/-- Die Tatsachen, aus denen die Besetzung einer kooperativen oder Integrationsgruppe folgt (§ 4 Abs 1 lit a). Alle Angaben sind
Eingaben, keine Voreinstellung. -/
structure Besetzung where
  /-- Vollbeschäftigte Sonderkindergartenpädagogin bzw. Sondererzieherin. -/
  sonderVollzeit : Bool
  /-- Weitere vollbeschäftigte (Sonder-)Kindergartenpädagogin bzw. (Sonder-)Erzieherin. -/
  weitereVollzeit : Bool
  /-- Kinderbetreuerin, während der gesamten Öffnungszeit anwesend. -/
  kinderbetreuerinImDienst : Bool
  /-- Ärztliches, psychologisches und therapeutisches Fachpersonal ist vorhanden. -/
  fachpersonalDa : Bool

/-- Besetzung einer kooperativen oder Integrationsgruppe (§ 4 Abs 1 lit a): alle vier Teile sind nötig. Statt der vollbeschäftigten
Sonderpädagogin genügt eine Ersatzverwendung nach § 4 Abs 2 (`ersatzZulaessig`, siehe `befristetW` und `unbefristetW`).
    @key p4/abs1/lita @key p4/abs1/satz1 @key p4/abs2 -/
def besetztKooperativIntegrationW (b : Besetzung) (ersatzZulaessig : Bool) : Wertung :=
  Wertung.ofBool ((b.sonderVollzeit || ersatzZulaessig) && b.weitereVollzeit && b.kinderbetreuerinImDienst && b.fachpersonalDa)

/-- Besetzung der Integrativen Zusatzbetreuung (§ 4 Abs 1 lit b): eine vollbeschäftigte Sonderkindergartenpädagogin (oder eine Ersatzverwendung
nach § 4 Abs 2) und das Fachpersonal.
    @key p4/abs1/litb -/
def besetztZusatzW (b : Besetzung) (ersatzZulaessig : Bool) : Wertung :=
  Wertung.ofBool ((b.sonderVollzeit || ersatzZulaessig) && b.fachpersonalDa)

/-- Befristete Verwendung ohne Sonderausbildung (§ 4 Abs 2 Satz 1): Bewilligung der Landesregierung und Nichtverfügbarkeit einer
Sonderpädagogin.
    @key p4/abs2/satz1 -/
def befristetW (bewilligt sonderNichtVerfuegbar : Bool) : Wertung :=
  Wertung.ofBool (bewilligt && sonderNichtVerfuegbar)

/-- Unbefristete Verwendung mit Zusatzausbildung zur diplomierten Sozialpädagogin mit Schwerpunkt Sonderpädagogik (§ 4 Abs 2 Satz 2):
Bewilligung, Nichtverpflichtbarkeit und die Zusatzausbildung.
    @key p4/abs2/satz2 -/
def unbefristetW (bewilligt nichtVerpflichtbar zusatzAusbildung : Bool) : Wertung :=
  Wertung.ofBool (bewilligt && nichtVerpflichtbar && zusatzAusbildung)

/-- Gruppenarten der Verordnung. -/
inductive Gruppe where
  | kooperativ
  | integration
  /-- Team der Integrativen Zusatzbetreuung (§ 6 Abs 2). -/
  | zusatzTeam
  deriving DecidableEq, Repr

/-- Fachpersonal nach § 6: ärztlich, psychologisch, therapeutisch. -/
inductive Fach where
  | arzt
  | psycho
  | therapie
  deriving DecidableEq, Repr

/-- Zeitraum, auf den sich eine Stundenzahl bezieht. -/
inductive Zeitraum where
  | monat
  | woche
  deriving DecidableEq, Repr

/-- Kontingent der Stunden je Gruppe und Fach (§ 6 Abs 1 und 2): Stundenzahl und Zeitraum, wörtlich aus dem Text. -/
def kontingent : Gruppe → Fach → Nat × Zeitraum
  | .kooperativ, .arzt => (6, .monat)
  | .kooperativ, .psycho => (6, .woche)
  | .kooperativ, .therapie => (10, .woche)
  | .integration, .arzt => (6, .monat)
  | .integration, .psycho => (6, .woche)
  | .integration, .therapie => (10, .woche)
  | .zusatzTeam, .arzt => (6, .monat)
  | .zusatzTeam, .psycho => (10, .woche)
  | .zusatzTeam, .therapie => (15, .woche)

/-- Stunden innerhalb des Kontingents (§ 6): Lesart, das Kontingent ist eine Höchstmenge im selben Zeitraum. Ein Wert in einem anderen
Zeitraum bleibt `offen`, weil der Text nicht umrechnet.
    @key p6/abs1 @key p6/abs2 -/
def innerhalbKontingentW (g : Gruppe) (f : Fach) (stunden : Nat) (zeitraum : Zeitraum) : Wertung :=
  if (kontingent g f).2 = zeitraum then Wertung.ofBool (decide (stunden ≤ (kontingent g f).1)) else .offen

/-- Zusammenkunft des gesamten Betreuungspersonals je Gruppe (§ 8 Satz 2 und 5): mindestens zwei Stunden im Monat. Die Vorbereitungszeit
(§ 8 Satz 5) bindet nach dem Wortlaut nur das pädagogische Fachpersonal; die Eingabe `inVorbereitungszeit` gilt hier für alle. Die
Zahl der Teilnehmenden ist nicht geprüft. Lesart: zwei Stunden sind das Mindestmaß.
    @key p8/t1/satz2 @key p8/t1/satz5 -/
def zusammenkunftW (stundenImMonat : Nat) (inVorbereitungszeit : Bool) : Wertung :=
  Wertung.ofBool (decide (2 ≤ stundenImMonat) && inVorbereitungszeit)

/-- Besetzung der kooperativen oder Integrationsgruppe mit Geltungsbeginn; davor `none`. -/
def besetztKooperativIntegration (stichtag : Datum) (b : Besetzung) (ersatzZulaessig : Bool) : Option Wertung :=
  seit stichtag (besetztKooperativIntegrationW b ersatzZulaessig)

/-- Stunden innerhalb des Kontingents mit Geltungsbeginn; davor `none`. -/
def innerhalbKontingent (stichtag : Datum) (g : Gruppe) (f : Fach) (stunden : Nat) (zeitraum : Zeitraum) : Option Wertung :=
  seit stichtag (innerhalbKontingentW g f stunden zeitraum)

/-- Beispiel: Ohne Platz ist die Aufnahme `nein`, auch bei zumutbarem Besuch. Ein Kind mit besonderem Anspruch braucht den Bescheid. -/
example : keinAufnahmehindernisW .ja false false true false = .nein ∧ keinAufnahmehindernisW .ja true true false false = .nein ∧
    keinAufnahmehindernisW .offen true false false false = .offen ∧ keinAufnahmehindernisW .ja true true true true = .offen := by
  decide +kernel

/-- Beispiel: Die Stunden des Fachpersonals in einer kooperativen Gruppe: sechs Stunden ärztlich im Monat genügen, sieben nicht; in der
Integrativen Zusatzbetreuung sind es fünfzehn Stunden therapeutisch pro Woche. Eine Monatszahl gegen eine Wochenzahl bleibt offen. -/
example : innerhalbKontingentW .kooperativ .arzt 6 .monat = .ja ∧ innerhalbKontingentW .kooperativ .arzt 7 .monat = .nein ∧
    innerhalbKontingentW .zusatzTeam .therapie 15 .woche = .ja ∧ innerhalbKontingentW .zusatzTeam .therapie 16 .woche = .nein ∧
    innerhalbKontingentW .kooperativ .arzt 6 .woche = .offen := by
  decide +kernel

/-- Beispiel: Eine befristete Verwendung ohne Sonderausbildung braucht die Bewilligung und die Nichtverfügbarkeit; ist die Sonderpädagogin
verfügbar, ist sie `nein`. -/
example : befristetW true true = .ja ∧ befristetW true false = .nein ∧ befristetW false true = .nein := by
  decide +kernel

/-- Beispiel: Zwei Stunden im Monat während der Vorbereitungszeit genügen; eine Stunde nicht; außerhalb der Vorbereitungszeit nicht. -/
example : zusammenkunftW 2 true = .ja ∧ zusammenkunftW 1 true = .nein ∧ zusammenkunftW 2 false = .nein := by
  decide +kernel

/-- Beispiel: Vor dem 1. August 2002 gibt es keine Antwort (`none`), am 1. August 2002 die Antwort. -/
example : keinAufnahmehindernis ⟨2002, 7, 31⟩ .ja true true true false = none ∧
    keinAufnahmehindernis ⟨2002, 8, 1⟩ .ja true true true false = some .ja := by
  decide +kernel

end AustrianLawLean.StmkHeilpaed.Organisation
