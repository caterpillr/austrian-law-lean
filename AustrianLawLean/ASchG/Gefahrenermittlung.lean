/-!
# Ermittlung und Beurteilung der Gefahren, Sicherheits- und Gesundheitsschutzdokumente (§§ 4, 5 ASchG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. ArbeitnehmerInnenschutzgesetz (ASchG)
§ 4 (`NOR40144391`), § 5 (`NOR12108902`); für die Strafziffern § 130 (`NOR40196065`). Eine künftige Fassung dieser beiden Paragraphen ist im RIS
nicht angekündigt (abgefragt mit `--datum 2027-07-01`).

Zitate:
* **§ 4 Abs 1 Satz 1 ASchG:** „Arbeitgeber sind verpflichtet, die für die Sicherheit und Gesundheit der
  Arbeitnehmer bestehenden Gefahren zu ermitteln und zu beurteilen.“
* **§ 4 Abs 2 Satz 1 ASchG:** „Bei der Ermittlung und Beurteilung der Gefahren sind auch besonders
  gefährdete oder schutzbedürftige Arbeitnehmer sowie die Eignung der Arbeitnehmer im Hinblick auf
  Konstitution, Körperkräfte, Alter und Qualifikation (§ 6 Abs. 1) zu berücksichtigen.“
* **§ 4 Abs 3 Satz 1 ASchG:** „Auf Grundlage der Ermittlung und Beurteilung der Gefahren gemäß Abs. 1
  und 2 sind die durchzuführenden Maßnahmen zur Gefahrenverhütung festzulegen.“
* **§ 4 Abs 4 Satz 1 ASchG:** „Die Ermittlung und Beurteilung der Gefahren ist erforderlichenfalls zu
  überprüfen und sich ändernden Gegebenheiten anzupassen.“
* **§ 4 Abs 5 ASchG:** „Eine Überprüfung und erforderlichenfalls eine Anpassung im Sinne des Abs. 4 hat
  insbesondere zu erfolgen: 1. nach Unfällen, 2. bei Auftreten von Erkrankungen, wenn der begründete
  Verdacht besteht, daß sie arbeitsbedingt sind, 2a. nach Zwischenfällen mit erhöhter arbeitsbedingter
  psychischer Fehlbeanspruchung, 3. bei sonstigen Umständen oder Ereignissen, die auf eine Gefahr für
  Sicherheit oder Gesundheit der Arbeitnehmer schließen lassen, 4. bei Einführung neuer Arbeitsmittel,
  Arbeitsstoffe oder Arbeitsverfahren, 5. bei neuen Erkenntnissen im Sinne des § 3 Abs. 2 und 6. auf
  begründetes Verlangen des Arbeitsinspektorates.“
* **§ 5 ASchG:** „Arbeitgeber sind verpflichtet, in einer der Anzahl der Beschäftigten und den Gefahren
  entsprechenden Weise die Ergebnisse der Ermittlung und Beurteilung der Gefahren sowie die
  durchzuführenden Maßnahmen zur Gefahrenverhütung schriftlich festzuhalten (Sicherheits- und
  Gesundheitsschutzdokumente).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "ASchG §4" --gericht Vwgh` (8 Rechtssätze).
* **VwGH Ra 2015/02/0145** (24. 1. 2017, ECLI:AT:VWGH:2017:RA2015020145.L02): »Es genügt zur Erfüllung
  des Tatbildes des § 4 ASchG 1994 die Feststellung der Missachtung der Verpflichtung des Arbeitgebers
  zur Ermittlung und Beurteilung bestehender Gefahren«; welche konkreten Gefahren verabsäumt wurden,
  muss nicht vorgeworfen werden. Gleich VwGH 2013/02/0047 (11. 9. 2013). Das Modell setzt das so um,
  dass der Mangel „keine Ermittlung“ unabhängig von konkreten Gefahren eintritt.
* **VwGH Ra 2015/02/0131** (20. 11. 2015, ECLI:AT:VWGH:2015:RA2015020131.L01 und L02): „besonders
  gefährdete oder schutzbedürftige Arbeitnehmer“ ist nicht definiert; nach den Materialien zählen
  schwangere und stillende Arbeitnehmerinnen, Jugendliche und Behinderte dazu. Wer als Mensch mit
  Behinderung nach dem Stmk. BehindertenG 2004 gilt und dafür einen Lohnkostenzuschuss erhält, ist
  jedenfalls „Behinderter“ im Sinn des § 4 Abs 2. Der Begriff ist im Modell ein Parameter.

## Befunde

* **Mängelliste (`maengel_leer_iff`):** Die Evaluierung ist im Modell nur dann ohne Mangel, wenn die
  Gefahren ermittelt (Abs 1), besonders Schutzbedürftige berücksichtigt (Abs 2), Maßnahmen festgelegt
  (Abs 3), alles schriftlich festgehalten (§ 5) und kein Überprüfungsanlass nach Abs 5 offen ist.
* **Jeder Anlass nach Abs 5 verlangt die Überprüfung (`jeder_anlass_verlangt_ueberpruefung`):** Ist
  sonst alles in Ordnung, macht jeder der sieben Anlässe des Abs 5 (Z 1, 2, 2a, 3, 4, 5, 6) die
  Evaluierung zu einer, die zu überprüfen ist; der Mangel ist dann genau `ueberpruefung`.
* **Strafziffern (`strafziffern_nur_5_6_7`):** Nur drei der fünf Mängel ordnet das Modell einer
  Ziffer des § 130 Abs 1 zu (Z 5 Ermittlung, Z 6 Maßnahmen, Z 7 Dokumente). Für die Schutzbedürftigen
  (Abs 2) und die Überprüfung (Abs 4 und 5) ordnet es keine Ziffer zu (`none`: nicht entschieden); sie
  nennt der Wortlaut des § 130 nicht eigens, sie können aber als Teil der „Verpflichtung zur Ermittlung
  und Beurteilung der Gefahren“ (Z 5) gelten. Das heißt nicht, dass sie straflos wären.

**Annahmen:** Die Gefahrenermittlung, Maßnahmen und Dokumentation sind je ein Ja oder Nein; ob sie
inhaltlich genügen („der Anzahl der Beschäftigten und den Gefahren entsprechenden Weise“, § 5), ist
ein Parameter.

## Nicht modelliert

* @nicht-modelliert 10008910/p4/abs1/satz2: Verweis auf die Grundsätze des § 7.
* @nicht-modelliert 10008910/p4/abs1/satz3: Inhalt der Beurteilung.
* @nicht-modelliert 10008910/p4/abs1/z1: Inhalt der Beurteilung.
* @nicht-modelliert 10008910/p4/abs1/z2: Inhalt der Beurteilung.
* @nicht-modelliert 10008910/p4/abs1/z3: Inhalt der Beurteilung.
* @nicht-modelliert 10008910/p4/abs1/z4: Inhalt der Beurteilung.
* @nicht-modelliert 10008910/p4/abs1/z5: Inhalt der Beurteilung.
* @nicht-modelliert 10008910/p4/abs1/z6: Inhalt der Beurteilung.
* @nicht-modelliert 10008910/p4/abs1/z7: Inhalt der Beurteilung.
* @nicht-modelliert 10008910/p4/abs2/satz2: besonderer Personenschutz an bestimmten Arbeitsplätzen.
* @nicht-modelliert 10008910/p4/abs3/satz2: Vorkehrungen für Störungen und Notfälle.
* @nicht-modelliert 10008910/p4/abs3/satz3: Einbeziehen aller Führungsebenen.
* @nicht-modelliert 10008910/p4/abs3/satz4: Wirksamkeit bei menschlichem Fehlverhalten.
* @nicht-modelliert 10008910/p4/abs4/satz2: Überprüfen der Wirksamkeit.
* @nicht-modelliert 10008910/p4/abs6: Heranziehen von Fachleuten.
* @nicht-modelliert 10008910/p5/t1/satz2: arbeitsplatzbezogene Dokumentation.
* Dokumentationsvorgaben für Kleinbetriebe durch Verordnung. §§ 6 und 7: `ASchG.Arbeitgeberpflichten`.
* Wer als Täter haftet (verantwortliche Beauftragte nach § 9 VStG, siehe `VStG/`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 5 ASchG, VwGH Ra 2015/02/0145, Ra 2015/02/0131 | `maengel_leer_iff`, `jeder_anlass_verlangt_ueberpruefung`, `strafziffern_nur_5_6_7`

namespace AustrianLawLean.ASchG.Gefahrenermittlung

/-- Anlass für die Überprüfung der Evaluierung nach § 4 Abs 5 ASchG (Z 1 bis 6, mit Z 2a).
    * @key 10008910/p4/abs5/satz1
    * @key 10008910/p4/abs5/z1
    * @key 10008910/p4/abs5/z2
    * @key 10008910/p4/abs5/z2a
    * @key 10008910/p4/abs5/z3
    * @key 10008910/p4/abs5/z4
    * @key 10008910/p4/abs5/z5
    * @key 10008910/p4/abs5/z6 -/
inductive Anlass where
  /-- Z 1: nach Unfällen. -/
  | unfall
  /-- Z 2: Erkrankungen mit begründetem Verdacht auf Arbeitsbedingtheit. -/
  | verdachtArbeitsbedingteErkrankung
  /-- Z 2a: Zwischenfälle mit erhöhter arbeitsbedingter psychischer Fehlbeanspruchung. -/
  | psychischeFehlbeanspruchung
  /-- Z 3: sonstige Umstände oder Ereignisse, die auf eine Gefahr schließen lassen. -/
  | sonstigeGefahrenanzeichen
  /-- Z 4: Einführung neuer Arbeitsmittel, Arbeitsstoffe oder Arbeitsverfahren. -/
  | neueArbeitsmittelStoffeVerfahren
  /-- Z 5: neue Erkenntnisse im Sinn des § 3 Abs 2. -/
  | neueErkenntnisse
  /-- Z 6: begründetes Verlangen des Arbeitsinspektorates. -/
  | verlangenArbeitsinspektorat
  deriving DecidableEq, Repr

/-- Stand der Evaluierung an einer Arbeitsstätte (alle Felder sind Beurteilungen, die der Aufrufer
    trifft). -/
structure Stand where
  /-- § 4 Abs 1: Die Gefahren sind ermittelt und beurteilt. -/
  gefahrenErmittelt : Bool
  /-- § 4 Abs 2: Besonders gefährdete oder schutzbedürftige Arbeitnehmer sind berücksichtigt. -/
  schutzbeduerftigeBeruecksichtigt : Bool
  /-- § 4 Abs 3: Die Maßnahmen zur Gefahrenverhütung sind festgelegt. -/
  massnahmenFestgelegt : Bool
  /-- § 5: Ergebnisse und Maßnahmen sind schriftlich festgehalten. -/
  schriftlichFestgehalten : Bool
  /-- § 4 Abs 5: Ein Anlass ist eingetreten und die Überprüfung ist noch nicht erfolgt. -/
  offenerAnlass : Option Anlass := none
  deriving DecidableEq, Repr

/-- Mängel der Evaluierung. -/
inductive Mangel where
  /-- § 4 Abs 1: Gefahren nicht ermittelt und beurteilt. -/
  | keineErmittlung
  /-- § 4 Abs 2: Schutzbedürftige nicht berücksichtigt. -/
  | schutzbeduerftigeVergessen
  /-- § 4 Abs 3: Maßnahmen nicht festgelegt. -/
  | keineMassnahmen
  /-- § 5: nicht schriftlich festgehalten. -/
  | keineDokumente
  /-- § 4 Abs 4 und 5: Überprüfung nach einem Anlass offen. -/
  | ueberpruefungOffen
  deriving DecidableEq, Repr

/-- Die Mängel einer Evaluierung (§ 4 Abs 1 bis 5, § 5).
    * @key 10008910/p4/abs1/satz1
    * @key 10008910/p4/abs2/satz1
    * @key 10008910/p4/abs3/satz1
    * @key 10008910/p4/abs4/satz1
    * @key 10008910/p5/t1/satz1 -/
def maengel (s : Stand) : List Mangel :=
  (if s.gefahrenErmittelt then [] else [Mangel.keineErmittlung]) ++
  (if s.schutzbeduerftigeBeruecksichtigt then [] else [Mangel.schutzbeduerftigeVergessen]) ++
  (if s.massnahmenFestgelegt then [] else [Mangel.keineMassnahmen]) ++
  (if s.schriftlichFestgehalten then [] else [Mangel.keineDokumente]) ++
  (match s.offenerAnlass with | none => [] | some _ => [Mangel.ueberpruefungOffen])

/-- Die Evaluierung ist im Modell ohne Mangel. -/
def evaluierungGenuegt (s : Stand) : Bool := (maengel s).isEmpty

/-- Ziffer des § 130 Abs 1 ASchG, die den Mangel nach dem Wortlaut trifft: Z 5 („die Verpflichtung zur
    Ermittlung und Beurteilung der Gefahren verletzt“), Z 6 („die durchzuführenden Schutzmaßnahmen
    nicht festlegt“), Z 7 („die Verpflichtungen betreffend die Sicherheits- und
    Gesundheitsschutzdokumente verletzt“). `none`: das Modell ordnet keine Ziffer zu.
    * @key 10008910/p130/abs1/z5
    * @key 10008910/p130/abs1/z6
    * @key 10008910/p130/abs1/z7 -/
def strafziffer : Mangel → Option Nat
  | .keineErmittlung => some 5
  | .keineMassnahmen => some 6
  | .keineDokumente => some 7
  | .schutzbeduerftigeVergessen => none
  | .ueberpruefungOffen => none

/-- § 4 Abs 5: Jeder der Anlässe führt, wenn sonst alles in Ordnung ist, zum Mangel „Überprüfung
    offen“ und zu keinem anderen. -/
theorem jeder_anlass_verlangt_ueberpruefung (a : Anlass) :
    maengel { gefahrenErmittelt := true, schutzbeduerftigeBeruecksichtigt := true,
              massnahmenFestgelegt := true, schriftlichFestgehalten := true, offenerAnlass := some a }
      = [Mangel.ueberpruefungOffen] := by
  cases a <;> rfl

/-- Die Evaluierung ist genau dann ohne Mangel, wenn alle vier Pflichten erfüllt sind und kein
    Anlass offen ist. -/
theorem maengel_leer_iff (s : Stand) :
    maengel s = [] ↔ (s.gefahrenErmittelt = true ∧ s.schutzbeduerftigeBeruecksichtigt = true ∧
      s.massnahmenFestgelegt = true ∧ s.schriftlichFestgehalten = true ∧ s.offenerAnlass = none) := by
  rcases s with ⟨a, b, c, d, e⟩
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> simp [maengel]

/-- Das Modell ordnet Mängel höchstens den Ziffern 5, 6 und 7 des § 130 Abs 1 zu. -/
theorem strafziffern_nur_5_6_7 (m : Mangel) (z : Nat) (h : strafziffer m = some z) :
    z = 5 ∨ z = 6 ∨ z = 7 := by
  cases m <;> simp [strafziffer] at h <;> omega

/-- Jeder Mangel kommt vor: Beispiele für alle Ausgänge. -/
example :
    maengel { gefahrenErmittelt := true, schutzbeduerftigeBeruecksichtigt := true,
              massnahmenFestgelegt := true, schriftlichFestgehalten := true } = [] ∧
    maengel { gefahrenErmittelt := false, schutzbeduerftigeBeruecksichtigt := true,
              massnahmenFestgelegt := true, schriftlichFestgehalten := true }
      = [Mangel.keineErmittlung] ∧
    maengel { gefahrenErmittelt := true, schutzbeduerftigeBeruecksichtigt := false,
              massnahmenFestgelegt := true, schriftlichFestgehalten := true }
      = [Mangel.schutzbeduerftigeVergessen] ∧
    maengel { gefahrenErmittelt := true, schutzbeduerftigeBeruecksichtigt := true,
              massnahmenFestgelegt := false, schriftlichFestgehalten := true }
      = [Mangel.keineMassnahmen] ∧
    maengel { gefahrenErmittelt := true, schutzbeduerftigeBeruecksichtigt := true,
              massnahmenFestgelegt := true, schriftlichFestgehalten := false }
      = [Mangel.keineDokumente] ∧
    evaluierungGenuegt { gefahrenErmittelt := true, schutzbeduerftigeBeruecksichtigt := true,
                         massnahmenFestgelegt := true, schriftlichFestgehalten := true,
                         offenerAnlass := some .unfall } = false := by
  decide

end AustrianLawLean.ASchG.Gefahrenermittlung
