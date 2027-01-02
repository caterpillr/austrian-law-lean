import AustrianLawLean.Grundlagen.Datum

/-!
# Wiener Antidiskriminierungsgesetz: Schadenersatz und Geltendmachung (§ 4 Abs 1, § 4a)

Gesetz: Wiener Antidiskriminierungsgesetz, Landesrecht Wien, Gesetzesnummer 20000171 (RIS).

Quellen und Fassungen:
* § 4 Abs 1 in der Fassung vom 2026-12-16 (LWI40018511) und in der Fassung bis 2026-12-15 (LWI40003251):
  der Mindestbetrag „mindestens jedoch auf 1.000 Euro“ steht in beiden Fassungen.
* § 4a in der Fassung vom 2026-12-16 (LWI40018512) und in der Fassung bis 2026-12-15 (LWI40003252). Abs 1, 2, 4
  und 5 sind wortgleich. Abs 3 ändert sich: bis 2026-12-15 verjährte eine Belästigung in einem Jahr und jeder
  andere Anspruch in drei Jahren; ab 2026-12-16 verjährt jeder Anspruch in drei Jahren.
* § 12 Abs 2 des Gesetzestextes (Stammfassung) setzt das In-Kraft-Treten auf den Tag nach der Kundmachung; der Stichtag
  16.12.2026 ist das Datum, ab dem die RIS-Fassung LWI40018512 gilt. Übergangsbestimmungen: keine im Gesetzestext.

## Geltungsbeginn

Änderungsgesetz LGBl. Nr. 58/2026, kundgemacht am 2026-12-15 (Fundstelle laut `gazette.py`). Das Datum 2026-12-16 ist der
Tag, ab dem die RIS-Fassung gilt. Der Wortlaut des Änderungsgesetzes (sein eigenes In-Kraft-Treten und eine mögliche
Übergangsbestimmung) ist hier nicht gelesen; das ist offen. Die Funktionen unten kennen daher einen Stichtag: vor dem 2026-12-16 antworten sie `none` (offen), wo die alte und die neue Frist verschieden sind.

## Nicht modelliert

Beträge und Verfahren im Einzelnen: § 2 (Begriffe und Gründe), § 3 (Belästigung nach Abs 3 ist `belaestigung`; die sexuelle
Belästigung nach § 3 Abs 4 ist keiner der beiden Arten zugeordnet: offen), § 4 Abs 1 Satz 3 (Anspruchsgegner), § 4 Abs 2 und 2a
(Vertretung durch Organisationen, Teilnahme am Gerichtsverfahren), § 4 Abs 3 (Benachteiligungsverbot), § 4a Abs 4
(Hemmung: nur die Grenzen der Hemmung, kein Fristende), § 5 (Beweislast), § 6 (Verwaltungsstrafen), § 7a (Ablauf des
Schlichtungsverfahrens).
Der AHG-Vorbehalt (§ 4a Abs 1) betrifft nur die Schlichtungspflicht; ob Abs 2 für AHG-Fälle gilt, regelt das Gesetz nicht.

Lesarten:
* Beginn der Verjährung: die Eingabe `stichtag` ist der Tag der Entstehung des Anspruchs. Wann die Frist nach
  ABGB zu laufen beginnt, ist hier nicht geprüft.
* Für Ansprüche, die vor dem 2026-12-16 entstanden sind, trifft das Gesetz keine Übergangsregel. Ob die neue Frist
  auch für sie gilt, ist offen: `verjaehrungJahre` antwortet dort `none`, wo die alte und die neue Frist verschieden sind.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 4 Abs 1 (Mindestbetrag), § 4a Abs 1 bis 3 und 5 (Schlichtung, Klage, Verjährung) Wiener ADG | `belaestigung_vor_aenderung_offen`, `klage_nach_einigung_unzulaessig`

set_option autoImplicit false

namespace AustrianLawLean.WienADG.Geltendmachung

open AustrianLawLean.Grundlagen (Datum)

/-- Anspruch nach § 4a Abs 3: eine Belästigung oder ein anderer Anspruch nach dem Gesetz. -/
inductive Anspruchsart where
  | belaestigung
  | andere
  deriving DecidableEq, Repr

/-- Der Tag, ab dem die RIS-Fassung LWI40018512 gilt (laut RIS-Liste; das In-Kraft-Treten des Änderungsgesetzes ist nicht gelesen). -/
def fassungNeu : Datum := ⟨2026, 12, 16⟩

/-- Verjährungsfrist in Jahren nach § 4a Abs 3 in der Fassung ab 2026-12-16: drei Jahre für jeden Anspruch.
@key 20000171/p4a/abs3 -/
def jahreNeu : Anspruchsart → Nat
  | .belaestigung => 3
  | .andere => 3

/-- Verjährungsfrist in Jahren nach § 4a Abs 3 in der Fassung bis 2026-12-15: ein Jahr für eine Belästigung,
drei Jahre für alle anderen Ansprüche.
@key 20000171/p4a/abs3 -/
def jahreAlt : Anspruchsart → Nat
  | .belaestigung => 1
  | .andere => 3

/-- Verjährungsfrist in Jahren für einen Anspruch, der am Tag `stichtag` entstanden ist (Lesart: dieser Tag
gilt als Beginn). Ist die alte Frist gleich der neuen, gilt sie ohne Zweifel. Sonst antwortet die Funktion vor
dem 2026-12-16 mit `none` (offen), weil das Gesetz keine Übergangsregel trifft.
@key 20000171/p4a/abs3 -/
def verjaehrungJahre (art : Anspruchsart) (stichtag : Datum) : Option Nat :=
  if stichtag.lt fassungNeu then
    (if jahreAlt art = jahreNeu art then some (jahreNeu art) else none)
  else
    some (jahreNeu art)

/-- Andere Ansprüche verjähren in drei Jahren, vor wie nach der Änderung. -/
theorem andere_drei_jahre (entstanden : Datum) : verjaehrungJahre .andere entstanden = some 3 := by
  unfold verjaehrungJahre
  split <;> simp [jahreAlt, jahreNeu]

/-- Eine Belästigung, entstanden vor dem 2026-12-16, hat keine sichere Frist: die alte (ein Jahr) und die neue
(drei Jahre) Frist weichen ab, und das Gesetz sagt nicht, welche gilt. -/
theorem belaestigung_vor_aenderung_offen :
    verjaehrungJahre .belaestigung ⟨2026, 6, 1⟩ = none := by decide

/-- Eine Belästigung, entstanden am ersten Tag der neuen Fassung: drei Jahre. -/
theorem belaestigung_ab_aenderung :
    verjaehrungJahre .belaestigung ⟨2026, 12, 16⟩ = some 3 := by decide

/-- Letzter Tag der alten Fassung: Belästigung noch offen. -/
example : verjaehrungJahre .belaestigung ⟨2026, 12, 15⟩ = none := by decide

/-- Ab dem Tag der Fassung gilt für jeden Anspruch die Frist von drei Jahren (ein allgemeiner Satz, kein Beispiel). -/
theorem ab_fassung_drei (art : Anspruchsart) (stichtag : Datum)
    (h : fassungNeu.le stichtag = true) :
    verjaehrungJahre art stichtag = some 3 := by
  have h2 : stichtag.lt fassungNeu = false := Datum.lt_eq_false_of_le stichtag fassungNeu h
  simp only [verjaehrungJahre, h2]
  cases art <;> simp [jahreNeu]

/-- Ergebnis der Klagevoraussetzungen nach § 4a Abs 1 und 2. -/
inductive Klage where
  | zulaessig
  | unzulaessig
  | offen
  deriving DecidableEq, Repr

/-- Tatsachen für § 4a Abs 1 und 2. Alle Felder sind Pflichtangaben, keine Voreinstellung. -/
structure Sachlage where
  /-- Der Anspruch ist nach dem Amtshaftungsgesetz zu entscheiden (§ 4a Abs 1 Halbsatz 1); dann entfällt nur die Schlichtungspflicht. -/
  nachAHG : Bool
  /-- Ein Schlichtungsverfahren nach § 7a wurde vor der Klage durchgeführt (§ 4a Abs 1 Halbsatz 2). Lesart: eingeleitet und mit
  der Bestätigung abgeschlossen; ein noch laufendes Verfahren ohne Bestätigung ergibt `offen` (dann fehlt noch die Bestätigung). -/
  schlichtungEingeleitet : Bool
  /-- Innerhalb von drei Monaten ab Einleitung wurde eine gütliche Einigung erzielt (§ 4a Abs 2 Satz 1). -/
  einigungInnerhalbDreiMonate : Bool
  /-- Die Bestätigung, dass keine Einigung zustande kam, liegt der Klage bei (§ 4a Abs 2 Satz 2). -/
  bestaetigungVorhanden : Bool
  deriving Repr

/-- Klagevoraussetzungen nach § 4a Abs 1 und 2. Nach dem Amtshaftungsgesetz entfällt nur die Schlichtungspflicht
(Abs 1); ob Abs 2 dann gilt, regelt das Gesetz nicht, daher `offen`. Ohne Schlichtungsverfahren ist die Klage
unzulässig; eine Einigung innerhalb von drei Monaten macht sie unzulässig. Ohne beiliegende Bestätigung gibt das
Gesetz keine Folge an, daher `offen`.
Die Verjährung nach Abs 3 ist hier nicht geprüft.
@key 20000171/p4a/abs1
@key 20000171/p4a/abs2 -/
def klagevoraussetzungen (s : Sachlage) : Klage :=
  if s.nachAHG then .offen
  else if !s.schlichtungEingeleitet then .unzulaessig
  else if s.einigungInnerhalbDreiMonate then .unzulaessig
  else if s.bestaetigungVorhanden then .zulaessig
  else .offen

/-- Ohne Schlichtungsverfahren (und ohne Amtshaftungsfall) ist die Klage unzulässig. -/
theorem ohne_schlichtung_unzulaessig (s : Sachlage) (h1 : s.nachAHG = false)
    (h2 : s.schlichtungEingeleitet = false) :
    klagevoraussetzungen s = .unzulaessig := by
  simp [klagevoraussetzungen, h1, h2]

/-- Eine Einigung innerhalb von drei Monaten schließt die Klage aus, auch mit beiliegender Bestätigung. -/
theorem einigung_schliesst_klage_aus (s : Sachlage) (h1 : s.nachAHG = false)
    (h2 : s.schlichtungEingeleitet = true) (h3 : s.einigungInnerhalbDreiMonate = true) :
    klagevoraussetzungen s = .unzulaessig := by
  simp [klagevoraussetzungen, h1, h2, h3]

/-- Beispiel: Schlichtung eingeleitet, keine Einigung, Bestätigung liegt bei. -/
example : klagevoraussetzungen
    { nachAHG := false, schlichtungEingeleitet := true,
      einigungInnerhalbDreiMonate := false, bestaetigungVorhanden := true } = .zulaessig := by
  decide

/-- Beispiel: Einigung innerhalb von drei Monaten. -/
example : klagevoraussetzungen
    { nachAHG := false, schlichtungEingeleitet := true,
      einigungInnerhalbDreiMonate := true, bestaetigungVorhanden := false } = .unzulaessig := by
  decide

/-- Beispiel: Keine Bestätigung bei der Klage. Das Gesetz sagt nicht, was daraus folgt: `offen`. -/
example : klagevoraussetzungen
    { nachAHG := false, schlichtungEingeleitet := true,
      einigungInnerhalbDreiMonate := false, bestaetigungVorhanden := false } = .offen := by
  decide

/-- Beispiel: Anspruch nach dem Amtshaftungsgesetz: die Schlichtungspflicht entfällt, Abs 2 ist nicht geregelt: `offen`. -/
example : klagevoraussetzungen
    { nachAHG := true, schlichtungEingeleitet := false,
      einigungInnerhalbDreiMonate := false, bestaetigungVorhanden := false } = .offen := by
  decide

/-- Mindestbetrag der Entschädigung nach § 4 Abs 1 („mindestens jedoch auf 1.000 Euro“), in Cent.
@key 20000171/p4@LWI40018511/abs1 -/
def mindestEntschaedigungCent : Nat := 100000

/-- Entschädigung für die persönliche Beeinträchtigung in Cent: mindestens der Mindestbetrag, sonst die
angemessene Höhe `angemessen` (eine Wertung des Einzelfalls, als Eingabe). Lesart: `max` bildet „mindestens“ ab.
Nicht modelliert: die Bemessung nach der Mehrfachdiskriminierung, die das Gesetz nur als Gesichtspunkt nennt.
@nicht-modelliert 20000171/p4@LWI40018511/abs2: Vertretung durch eine Organisation ist Verfahrensrecht, ohne Frist und Betrag.
@nicht-modelliert 20000171/p4@LWI40018511/abs2a: Teilnahme am Gerichtsverfahren ist Verfahrensrecht, ohne Frist und Betrag.
@nicht-modelliert 20000171/p4@LWI40018511/abs3: Das Benachteiligungsverbot ist Tatbestand der Eingabe, keine eigene Rechtsfolge im Modell.
@key 20000171/p4@LWI40018511/abs1 -/
def entschaedigung (angemessen : Nat) : Nat := max angemessen mindestEntschaedigungCent

/-- Der Anspruch insgesamt: der Vermögensschaden „neben“ der Entschädigung (§ 4 Abs 1 Satz 1). -/
def anspruchGesamt (vermoegensschaden angemessen : Nat) : Nat :=
  vermoegensschaden + entschaedigung angemessen

/-- Die Entschädigung ist nie unter dem Mindestbetrag. -/
theorem entschaedigung_mindestens (a : Nat) : mindestEntschaedigungCent ≤ entschaedigung a :=
  Nat.le_max_right _ _

/-- Liegt die angemessene Höhe über dem Mindestbetrag, bleibt sie unverändert. -/
theorem entschaedigung_unveraendert (a : Nat) (h : mindestEntschaedigungCent ≤ a) :
    entschaedigung a = a :=
  Nat.max_eq_left h

/-- Beispiel: 500 Euro angemessen, also 1.000 Euro. -/
example : entschaedigung 50000 = 100000 := by decide

/-- Beispiel: 2.500 Euro angemessen, also 2.500 Euro. -/
example : entschaedigung 250000 = 250000 := by decide

/-- Beispiel: 300 Euro Vermögensschaden neben 500 Euro angemessener Entschädigung, also 1.300 Euro. -/
example : anspruchGesamt 30000 50000 = 130000 := by decide

/-- Untergrenze nach § 4a Abs 5: nach der Zustellung der Bestätigung bleiben „zumindest noch“ drei Monate.
Das ist eine Untergrenze; eine Wochenend- oder Feiertagsverschiebung nach dem Fristenrecht kann das Ende nur
später setzen (Lesart, nicht nachgerechnet).
@nicht-modelliert 20000171/p4a/abs4: Die Hemmung durch das Schlichtungsverfahren nennt nur den Anfang und das Ende;
es fehlt die Zählweise der gehemmten Zeit, daher kein Fristende aus Abs 4.
@key 20000171/p4a/abs5 -/
def mindestEndeNachBestaetigung (zustellung : Datum) : Datum := zustellung.plusMonate 3

/-- Beispiel: Zustellung am 10. Jänner 2027, also frühestens am 10. April 2027. -/
example : mindestEndeNachBestaetigung ⟨2027, 1, 10⟩ = ⟨2027, 4, 10⟩ := by decide

end AustrianLawLean.WienADG.Geltendmachung
