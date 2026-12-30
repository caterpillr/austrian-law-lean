import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.AVG.Fristen

/-!
# Aufbewahrungsfristen der Staatsanwaltschaften (Art. 1 § 27 und § 28 StAG-DV)

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Art. 1 § 27 Abs 3 in der Fassung der Verordnung BGBl. II Nr. 388/2015 tritt nach dem Text der Verordnung mit dem der Kundmachung folgenden
Tag in Kraft; das RIS nennt dafür den 28. November 2015 (Gesetzesnummer `10000872`, `NOR40176365`; § 28 steht im Dokument `NOR40094367`). Die Übergangsbestimmungen der Verordnung
(§ 53 Abs 1 bis 10) sind gelesen; keine Übergangsregel betrifft die Aufbewahrung; § 53 Abs 4, 5, 6 und 8 nennen § 27 nur beim Inkrafttreten einzelner Änderungen. Ob die übrigen Absätze des § 27 (Abs 1 und 2) 2015 geändert
wurden, ist nicht geprüft. Deshalb gibt das Modell für Stichtage vor dem 28. November 2015 kein Ergebnis aus (`fassungNichtModelliert`,
`beispiel_fassung_aufbewahrung`). Die Vorfassung vom 1. Oktober 2010 ist nicht gelesen.

Fassung: RIS, in Kraft am 30. Dezember 2026.

Zitate:
* **§ 27 Abs 1:** „Sofern im folgenden nichts anderes bestimmt ist, sind Akten, Tagebücher, Behelfe und Unterlagen nach 30 Jahren auszuscheiden.“
* **§ 27 Abs 2 (Satz 2):** „Für alle Ermittlungsakten, Tagebücher, Behelfe und Unterlagen beginnen diese Fristen mit dem 1. Jänner des auf ihre Abgabe an das Aktenlager folgenden Jahres die nach Beendigung des Strafverfahrens zulässig ist.“
* **§ 27 Abs 3 Z 1:** „Nach 10 Jahren Tagebücher, Behelfe und Unterlagen über Strafsachen, wenn von der Einleitung eines Ermittlungsverfahrens abgesehen (§ 35c StAG) oder das Verfahren ohne Ermittlung der Staatsanwaltschaft eingestellt (§ 190 StPO) worden ist, und Akten der Oberstaatsanwaltschaften,“
* **§ 27 Abs 3 Z 2:** „nach 6 Jahren a) Tagebücher, Behelfe und Unterlagen des allgemeinen Sammelregisters NSt, b) Aktenstücke, deren Abschriften sich in gerichtlichen Strafakten befinden, c) periodische Berichte und Ausweise einschließlich der Geschäftsausweise, und d) Tagebücher, Akten, Behelfe und Unterlagen, die im Register „BAZ“ (§ 20a) angefallen sind.“
* **§ 28 Abs 1 Z 1:** „Von der Ausscheidung sind ausgenommen: 1. Ermittlungsakten, Tagebücher, Behelfe und Unterlagen, die wegen ihres Inhaltes oder wegen der beteiligten Personen von geschichtlichem, wissenschaftlichem oder politischem Interesse sind,“

Lesarten (nicht im Gesetz geregelt):
* **Zählweise.** „Nach 30 Jahren“ und „nach 10 Jahren“ heißt: am Tag, der die Jahre voll macht, mit dem Beginn gleich dem Tag des Jahresbeginns
  (Monatsrechnung wie `Grundlagen.Datum.plusJahre`; 29. Februar wird zum 28. Februar, eine Klemmregel, die der Text nicht nennt).
* **Beginn der Frist (Abs 2).** Der Satz nennt den 1. Jänner des auf die Abgabe folgenden Jahres; der Nebensatz „die nach Beendigung des
  Strafverfahrens zulässig ist“ bezieht sich auf die Abgabe, nicht auf den Beginn. Die Lesart: Der Beginn ist der 1. Jänner nach dem Jahr der
  Abgabe (Eingabe `abgabe`).
* **Art.** Ob eine Unterlage unter Abs 3 Z 1 oder Z 2 fällt, ist eine Eingabe (`Art`); das Modell prüft das nicht am Akteninhalt.
* **Ausnahme des § 28.** Die Ausnahme des § 28 Abs 1 Z 1 (historisches, wissenschaftliches oder politisches Interesse) ist eine Wertung und
  steht als Eingabe mit der Voreinstellung `offen`; solange sie offen ist, gibt das Modell kein festes Ausscheidedatum aus.

## Rechtsprechung

Keine Entscheidung im RIS zu dieser Verordnung gefunden: Die Fassung ist eine Verordnung des Bundesministers für Justiz, und eine Suche nach
„StAG-DV“ und „Aufbewahrung“ ist ohne Treffer geblieben (Stand 29. Dezember 2026).

## Befunde

* Eine Unterlage nach § 27 Abs 1 ist auszuscheiden, sobald 30 Jahre nach dem Beginn vergangen sind (`beispiel_abs1`). Davor darf nur
  bei Abs 3 ausgeschieden werden.
* Unterlagen nach Abs 3 Z 1 oder Z 2 dürfen früher ausgeschieden werden, aber nicht müssen (`beispiel_abs3`).
* Ist eine Ausnahme des § 28 Abs 1 Z 1 festgestellt, bleibt die Unterlage dauernd (`beispiel_ausnahme`).
* Für Stichtage vor dem 28. November 2015 gibt das Modell kein Ergebnis aus (`beispiel_fassung_aufbewahrung`).

## Nicht modelliert

* § 27 Abs 4 (schriftliche Unterlagen, die elektronisch aufbewahrt werden, sind nicht weiter aufzubewahren; Löschung nach § 75 StPO): nicht modelliert; die Aussagen dieses Moduls gelten nur für schriftliche Unterlagen, die nicht auch elektronisch aufbewahrt werden.
* § 27 Abs 2 Satz 1 (Personalakten: Beginn mit dem Ausscheiden aus dem Dienst): die Eingabe `beginn` deckt das ab, es gibt keine eigene Regel.
* § 27 Abs 2 Satz 3 (Unterlagen über bedingte Entlassungen: erst nach der Entlassung an das Aktenlager): ein Beginn-Fall, keine eigene Frist.
* § 28 Abs 1 Z 2 bis 4 (allgemeine Weisungen, Register, Standesausweise) und § 28 Abs 2 (Fahndungsvermerk: keine Abgabe an das Aktenlager):
  die Ausnahmen der Z 2 bis 4 sind als Tatfrage in `ausgenommen` eingegeben; der Vermerk verschiebt die Abgabe, die Eingabe `abgabe` ist
  der tatsächliche Tag der Abgabe.
* § 51 (Generalprokuratur: 50 Jahre für Personalakten, 30 Jahre für Behelfe, Beginn am 1. Jänner nach der Erledigung): eine eigene Regel,
  hier nicht modelliert.
* § 27 Abs 3 Z 3 (aufgehoben durch BGBl. II Nr. 330/2010) und die Schlussbestimmungen des Art. 1 und Art. 2.
* Die Aufbewahrung selbst (Aktenlager, Vernichtung, Archivierung) und die Anordnung des Ausscheidens.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. 1 § 27 und § 28 StAG-DV (Aufbewahrungsfristen der Staatsanwaltschaften: 30 Jahre, vorzeitig nach 10 oder 6 Jahren; dauernd aufzubewahrende Unterlagen) | `beispiel_abs1`, `beispiel_abs3`, `beispiel_ausnahme`, `beispiel_fassung_aufbewahrung`

namespace AustrianLawLean.StAGDV.Aufbewahrung

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Art der Unterlage nach Art. 1 § 27 Abs 1 und Abs 3. -/
inductive Art where
  /-- Abs 1: alle Akten, Tagebücher, Behelfe und Unterlagen, die nicht unter Abs 3 fallen. -/
  | allgemein
  /-- Abs 3 Z 1: Tagebücher, Behelfe und Unterlagen über Strafsachen, bei denen von einem Ermittlungsverfahren abgesehen oder ohne Ermittlung eingestellt wurde, sowie Akten der Oberstaatsanwaltschaften. Die Ermittlungsakten der Staatsanwaltschaft nennt Z 1 nicht; für sie gilt Abs 1. -/
  | zehnJahre
  /-- Abs 3 Z 2: Sammelregister NSt, Abschriften in Strafakten, periodische Berichte, Register BAZ. -/
  | sechsJahre
  deriving DecidableEq, Repr

/-- Das Ergebnis: auszuscheiden (Abs 1), ausscheidbar (Abs 3), dauernd aufzubewahren (§ 28), offen oder ohne Ergebnis für den Stichtag. -/
inductive Ausscheiden where
  /-- Auszuscheiden ab diesem Tag (Abs 1: nach 30 Jahren). -/
  | pflichtAb (tag : Datum)
  /-- Ausscheidbar ab diesem Tag, vor der Frist des Abs 1 (Abs 3). -/
  | erlaubtAb (tag : Datum)
  /-- Dauernd aufzubewahren: eine Ausnahme des § 28 Abs 1 steht fest. -/
  | dauernd
  /-- Offen: die Ausnahme des § 28 Abs 1 Z 1 ist nicht geklärt, daher kein festes Ausscheidedatum. -/
  | offen
  /-- Das Modell gibt für diesen Stichtag kein Ergebnis aus: die Vorgängerfassung ist nicht gelesen. -/
  | fassungNichtModelliert
  deriving DecidableEq, Repr

/-- Die Fassung gilt seit 28. November 2015 (Art. 1 § 27, `NOR40176365`). -/
def fassungBeginn : Tag := tagNr 2015 11 28

/-- Beginn der Fristen für Ermittlungsakten, Tagebücher, Behelfe und Unterlagen (Abs 2 Satz 2, Lesart): der 1. Jänner des auf die
Abgabe an das Aktenlager folgenden Jahres.

@key 10000872/art1p27/abs2/satz2 -/
def beginnAktenlager (abgabe : Datum) : Datum := ⟨abgabe.jahr + 1, 1, 1⟩

/-- Die Ausnahme des § 28 Abs 1: `historisch` ist Z 1 (Interesse, Wertung), `ausgenommen` die Tatfragen der Z 2 bis 4 (Weisungen, Register,
Standesausweise). Feststehend schlägt offen: ein `ja` entscheidet.

@key 10000872/art1p28/abs1 -/
def ausnahme (historisch : Wertung) (ausgenommen : Bool) : Wertung :=
  Wertung.oder historisch (Wertung.ofBool ausgenommen)

/-- Das Ergebnis der Aufbewahrungsregel für eine Unterlage der Art `a` mit dem Beginn `beginn` (Eingabe) am Stichtag `stichtag`.

@key 10000872/art1p27/abs1
@key 10000872/art1p27/abs3
@nicht-modelliert 10000872/art1p27/abs2/satz1: bei Personalakten beginnt die Frist mit dem Ausscheiden aus dem Dienst; der Beginn ist Eingabe
@nicht-modelliert 10000872/art1p27/abs2/satz3: wann Unterlagen über bedingte Entlassungen abgegeben werden: Ordnungsvorschrift ohne Frist
@nicht-modelliert 10000872/art1p27/abs4: betrifft die Papierfassung neben einer elektronischen Aufbewahrung; an der Dauer der Aufbewahrung ändert sich nichts
@nicht-modelliert 10000872/art1p28/abs2: Sperre der Abgabe an das Aktenlager bei Vermerken nach § 8a: Tatsachenfrage vor Fristbeginn -/
def ausscheiden (stichtag : Tag) (a : Art) (beginn : Datum) (historisch : Wertung) (ausgenommen : Bool) : Ausscheiden :=
  if stichtag < fassungBeginn then .fassungNichtModelliert
  else match ausnahme historisch ausgenommen with
    | .ja => .dauernd
    | .offen => .offen
    | .nein => match a with
      | .allgemein => .pflichtAb (Datum.plusJahre beginn 30)
      | .zehnJahre => .erlaubtAb (Datum.plusJahre beginn 10)
      | .sechsJahre => .erlaubtAb (Datum.plusJahre beginn 6)

/-! ## Beispiele -/

/-- Ein Tagebuch oder Behelf über eine Strafsache, abgegeben im Mai 2016: der Beginn ist der 1. Jänner 2017; auszuscheiden ist sie am
1. Jänner 2047 (30 Jahre), vorzeitig nach einer Einstellung ohne Ermittlung am 1. Jänner 2027 (10 Jahre). Keine Ausnahme. -/
theorem beispiel_abs1 :
    ausscheiden (tagNr 2026 12 29) .allgemein (beginnAktenlager ⟨2016, 5, 10⟩) .nein false = .pflichtAb ⟨2047, 1, 1⟩ ∧
    ausscheiden (tagNr 2026 12 29) .zehnJahre (beginnAktenlager ⟨2016, 5, 10⟩) .nein false = .erlaubtAb ⟨2027, 1, 1⟩ := by
  decide

/-- Eine Unterlage nach Abs 3 Z 2 (periodischer Bericht, Beginn 1. Jänner 2017) darf ab dem 1. Jänner 2023 ausgeschieden werden; Abs 3 gilt
nicht für `allgemein`, dort steht nur die Abs 1-Frist (2047). -/
theorem beispiel_abs3 :
    ausscheiden (tagNr 2026 12 29) .sechsJahre ⟨2017, 1, 1⟩ .nein false = .erlaubtAb ⟨2023, 1, 1⟩ ∧
    ausscheiden (tagNr 2026 12 29) .allgemein ⟨2017, 1, 1⟩ .nein false = .pflichtAb ⟨2047, 1, 1⟩ := by
  decide

/-- Eine Ausnahme des § 28 Abs 1 Z 2 bis 4 (hier: ein Register) macht die Unterlage dauernd; ist die Ausnahme Z 1 offen, gibt es kein
Ausscheidedatum. -/
theorem beispiel_ausnahme :
    ausscheiden (tagNr 2026 12 29) .allgemein ⟨2016, 5, 10⟩ .nein true = .dauernd ∧
    ausscheiden (tagNr 2026 12 29) .zehnJahre ⟨2016, 5, 10⟩ .offen false = .offen := by
  decide

/-- Vor dem 28. November 2015 gibt das Modell kein Ergebnis aus; am 28. November 2015 gilt die Fassung. -/
theorem beispiel_fassung_aufbewahrung :
    ausscheiden (tagNr 2015 11 27) .allgemein ⟨2000, 1, 1⟩ .nein false = .fassungNichtModelliert ∧
    ausscheiden (tagNr 2015 11 28) .allgemein ⟨2000, 1, 1⟩ .nein false = .pflichtAb ⟨2030, 1, 1⟩ := by
  decide

/-- Klemmregel: ein 29. Februar als Beginn wird nach zehn Jahren zum 28. Februar (Lesart, siehe Kopf). -/
theorem beispiel_schalttag :
    ausscheiden (tagNr 2026 12 29) .zehnJahre ⟨2000, 2, 29⟩ .nein false = .erlaubtAb ⟨2010, 2, 28⟩ := by
  decide

end AustrianLawLean.StAGDV.Aufbewahrung
