import AustrianLawLean.LandesVergabe.Nachpruefung

/-!
# Steiermärkisches Vergaberechtsschutzgesetz 2018: Fristen der Nachprüfung und Entscheidungsfristen (§§ 6, 11)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, Gesetzesnummer 20001432, Gesamtfassung vom 23. Dezember 2026 (StVergRG 2018). Dokumentnummern:
§ 6 `LST40022650`, § 11 `LST40022655`, § 17 `LST40022661` (einstweilige Verfügung). Die übrigen Zitate stehen im Modul
`LandesVergabe.Nachpruefung` (Kopf).

**§ 6 Abs 1 StVergRG 2018** (Auszug): „Anträge auf Nachprüfung einer gesondert anfechtbaren Entscheidung sind bei einer Übermittlung
der Entscheidung auf elektronischem Weg sowie bei einer Bekanntmachung der Entscheidung binnen zehn Tagen einzubringen, bei einer
postalischen oder einer anderen geeigneten Übermittlung binnen 15 Tagen.“

**§ 6 Abs 1 Z 4** (Auszug): „… soweit die Entscheidung weder an die Antragstellerin/den Antragsteller übermittelt (Z 1) oder dieser/diesem bereitgestellt (Z 2) wurde und auch keine Bekanntmachung der Entscheidung (Z 3) erfolgte, ab dem Zeitpunkt, in dem die Antragstellerin/der Antragsteller von der gesondert anfechtbaren Entscheidung Kenntnis erlangt hat oder erlangen hätte können.“

**§ 6 Abs 2 StVergRG 2018** (Auszug): Ausschreibungen können bis spätestens sieben Tage vor Ablauf der Angebotsfrist angefochten
werden, „sofern diese Frist mehr als 17 Tage beträgt“; bei nicht elektronisch bereitgestellten Unterlagen erst, wenn sie mehr als
22 Tage beträgt.

**§ 11 Abs 1 StVergRG 2018**: „Über Anträge auf Nichtigerklärung von Entscheidungen einer Auftraggeberin/eines Auftraggebers ist
unverzüglich, spätestens aber binnen zwei Monaten ab Einlangen des Antrages zu entscheiden.“

**§ 11 Abs 2 StVergRG 2018** (Auszug): Bei einem Verhandlungsverfahren ohne vorherige Bekanntmachung aus dringlichen, zwingenden
Gründen oder einem beschleunigten Verfahren bei Dringlichkeit ist „spätestens sechs Wochen nach Einlangen des Antrages zu
entscheiden, sofern das Landesverwaltungsgericht in diesem Nachprüfungsverfahren eine einstweilige Verfügung erlassen hat.“

## Geltungsbeginn

Das Gesetz gilt seit dem 10. Juli 2018 (§ 37: der Tag nach der Kundmachung). Auf Vergabeverfahren, die bei seinem Inkrafttreten liefen, ist
das StVergRG 2012 anzuwenden, ebenso auf Verfahren, die beim Landesverwaltungsgericht anhängig waren (§ 36). Die Novelle LGBl. Nr. 43/2019
hat nach § 37a das Inhaltsverzeichnis, § 4 und die Anlage 1 betroffen; § 6 nennt die Vorschrift nicht. Vor dem 10. Juli 2018 gibt das
Modell kein Ergebnis (`none`).

## Lesarten

* **Kenntnis als Beginn (§ 6 Abs 1 Z 4):** Läuft die Frist ab Kenntnis, nennt der Wortlaut keine Zahl. Das Modell zeigt beide Zahlen
  des Abs 1 als Spanne (`kenntnisEnden`: zehn und 15 Tage); welche gilt, entscheidet es nicht.
* **Entscheidungsfrist des § 11 Abs 2 (Bedingung):** Die sechs Wochen gelten nur, wenn beide Bedingungen zusammentreffen (Verfahrensart
  und erlassene einstweilige Verfügung). Fehlt eine davon, gilt die Frist des Abs 1 (zwei Monate). Die Bedingungen sind Tatsachen-Eingaben.
* **Ordnungsfrist:** Die Entscheidungsfristen haben keine Rechtsfolge im Gesetz; das Modell stellt nur fest, ob die Entscheidung
  innerhalb liegt.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 (Lvwg, Suchworte ‚VergRG Stmk‘ und ‚Vergaberechtsschutz Steiermark‘; VwGH, Normname „LVergRG Stmk 2018“
ohne Treffer): Die Lvwg-Treffer betreffen ein älteres Gesetz (LVergRG Stmk 2012, § 24) oder das BVergG. Keine Entscheidung zu § 6 oder § 11 dieses
Gesetzes im Treffer. Die Fristen sind nach dem Wortlaut gelesen.

## Befunde

* **Sechs Wochen nur bei der Dringlichkeit (`stmk_sechs_wochen_nur_dringlich`):** Die kürzere Frist der Steiermark gilt nur in den beiden
  Verfahrensarten mit einstweiliger Verfügung. Im Regelfall läuft die Entscheidungsfrist zwei Monate, wie in Kärnten (§ 20 K-VergRG 2018).
* **Die Antragsfrist ist im Land gleich wie in Kärnten (`stmk_frist_wie_kaernten`):** zehn Tage elektronisch, 15 Tage auf dem Postweg,
  und die Schwelle der Ausschreibung von 17 bzw. 22 Tagen.

## Nicht modelliert

* Der Inhalt des Antrags (§ 7), Bekanntmachungen und Verständigungen (§ 8), Parteien (§ 9), die Nichtigerklärung (§ 10) mit ihren Folgen.
* Die einstweilige Verfügung (§§ 12 bis 17, Entscheidungsfrist § 17) und die aufschiebende Wirkung (§ 14).
* Das Feststellungsverfahren (§ 18 ff, Frist § 19: sechs Wochen ab Kenntnis) und die Gebühren.
-/

-- Modultabelle: § 6 Abs 1 und 2, § 11 Abs 1 und 2 StVergRG 2018: Nachprüfungsfristen, Kenntnis-Beginn, Entscheidungsfrist zwei Monate, sechs Wochen bei Dringlichkeit | `stmk_frist_wie_kaernten`, `stmk_sechs_wochen_nur_dringlich`

namespace AustrianLawLean.StmkVergRSG.Nachpruefung

open AustrianLawLean.Grundlagen
open AustrianLawLean.LandesVergabe.Nachpruefung

/-- Geltungsbeginn (§ 37 StVergRG 2018): die Fristen des § 6 gelten für Vergabeverfahren, die ab dem 10. Juli 2018 eingeleitet wurden
(`stichtag`); davor gibt das Modell kein Ergebnis. -/
def antragsfristFuer (stichtag : Datum) (w : Zustellweg) : Option Nat :=
  antragsfristAb ⟨2018, 7, 10⟩ stichtag w


/-- § 11 Abs 1 StVergRG 2018: zwei Monate ab Einlangen (Regelfall). -/
def entscheidungsfristRegelMonate : Nat := 2

/-- § 11 Abs 1 und 2 StVergRG 2018, als Ergebnis: Sind Dringlichkeit und einstweilige Verfügung beide gegeben (Tatsachen, Eingaben),
gilt die Frist von sechs Wochen (42 Tage, § 11 Abs 2); sonst die Regelfrist von zwei Monaten (§ 11 Abs 1). Das Ergebnis ist `true`,
wenn die Entscheidung am Tag `entscheidung` innerhalb der Frist liegt, die im Fall gilt. -/
def innerhalbStmk (einlangen entscheidung : Datum) (dringlich einstweilig : Bool) : Bool :=
  if dringlich && einstweilig then innerhalbTage einlangen entscheidung 42
  else innerhalbMonate einlangen entscheidung entscheidungsfristRegelMonate

/-- § 6 Abs 1 Z 4 (Lesart, siehe Kopf): Ist die Entscheidung weder übermittelt, bereitgestellt noch bekannt gemacht, läuft die Frist ab der
Kenntnis `kenntnisTag`. Das Ergebnis ist die Spanne aus den Zahlen des Abs 1: zehn Tage und 15 Tage. -/
def kenntnisEnden (kenntnisTag : Datum) : Fristende.Ende × Fristende.Ende :=
  (fristende kenntnisTag 10, fristende kenntnisTag 15)

/-- § 11 Abs 2 (Bedingung): Ohne die beiden Bedingungen gilt nicht die Sechs-Wochen-Frist, sondern die Regelfrist. Beide Fälle, in
denen nur eine Bedingung erfüllt ist, führen zur Regelfrist. -/
theorem stmk_sechs_wochen_nur_dringlich (einlangen entscheidung : Datum) :
    innerhalbStmk einlangen entscheidung false true = innerhalbMonate einlangen entscheidung 2 ∧
    innerhalbStmk einlangen entscheidung true false = innerhalbMonate einlangen entscheidung 2 := by
  constructor <;> simp [innerhalbStmk, entscheidungsfristRegelMonate]

/-- § 6 Abs 1 und 2 StVergRG 2018: dieselben Zahlen wie im Kärntner Gesetz (zehn Tage elektronisch, 15 Tage Post). -/
theorem stmk_frist_wie_kaernten :
    antragsfristTage .elektronischOderBekanntmachung = 10 ∧ antragsfristTage .postOderAnders = 15 ∧
    verlaengerungsSchwelle true = 17 ∧ verlaengerungsSchwelle false = 22 := by
  decide

/-- Beispiele: Einlangen am 2. März 2026. Das Ende der zwei Monate ist der 2. Mai 2026, ein Samstag; § 33 Abs 2 AVG rückt es auf Montag,
4. Mai 2026 (innerhalb am 4. Mai, nicht am 5. Mai). Mit Dringlichkeit und einstweiliger Verfügung ist der 14. April 2026 (nach sechs
Wochen, 42 Tagen) nicht mehr innerhalb. -/
example : innerhalbStmk ⟨2026, 3, 2⟩ ⟨2026, 5, 4⟩ false false = true ∧
    innerhalbStmk ⟨2026, 3, 2⟩ ⟨2026, 5, 5⟩ false false = false ∧
    innerhalbStmk ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ true true = false := by
  decide +kernel

end AustrianLawLean.StmkVergRSG.Nachpruefung
