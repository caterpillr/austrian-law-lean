import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Grundverkehr: Fristen (§ 11 Abs 2, § 14, § 16, § 23 Abs 1 TGVG 1996)

Fassung: RIS, geltende Fassung am 13. Dezember 2026, Tiroler Grundverkehrsgesetz 1996, Gesetzesnummer `20000005`:
§ 11 (`LTI40053274`, in Kraft seit 14. Oktober 2025), § 14 (`LTI40051959`, seit 1. Jänner 2026), § 16 (`LTI40038842`, seit 1. Oktober 2016),
§ 23 (`LTI40050736`, seit 2. Juli 2024).

Zitate (gekürzt mit „[…]“):
* **§ 11 Abs 2 TGVG:** „Ein unbebautes Baugrundstück ist innerhalb folgender Fristen dem der Flächenwidmung entsprechenden Verwendungszweck
  zuzuführen: a) wenn der Rechtserwerb an einem unbebauten Baugrundstück im Gewerbe- und Industriegebiet im Sinn des § 39 des Tiroler
  Raumordnungsgesetzes 2022 oder in jenen Teilen von Mischgebieten, für die eine Festlegung nach § 40 Abs. 6 des Tiroler
  Raumordnungsgesetzes 2022 vorliegt, zum Zweck der Erweiterung einer gewerblichen oder industriellen Anlage erfolgt und das Grundstück
  hierfür geeignet ist, eine hierfür angemessene Fläche aufweist und an ein Grundstück im Eigentum des Erwerbers unmittelbar angrenzt
  oder zumindest in der unmittelbaren Nähe zu diesem liegt, innerhalb von 20 Jahren, b) wenn der Rechtserwerb an einem unbebauten
  Baugrundstück durch eine als gemeinnützig anerkannte Bauvereinigung erfolgt, innerhalb von 20 Jahren, c) in allen anderen Fällen
  innerhalb von zehn Jahren. Die Fristen nach lit. a, b und c beginnen ab dem Eingang der Anzeige nach § 23 Abs. 1 bei der
  Grundverkehrsbehörde zu laufen, im Fall des Rechtserwerbs an Grundstücken, die innerhalb der im örtlichen Raumordnungskonzept nach § 31
  Abs. 1 lit. d und e des Tiroler Raumordnungsgesetzes 2022 […] festgelegten baulichen Entwicklungsbereiche liegen, jedoch erst mit dem
  Vorliegen der entsprechenden Flächenwidmung. Zeiträume, in denen es aufgrund raumordnungsrechtlicher Bestimmungen nicht zulässig ist, das
  Grundstück dem der Flächenwidmung entsprechenden Verwendungszweck zuzuführen, sind in diese Fristen nicht einzurechnen. Ist das Grundstück
  nach der entsprechenden Flächenwidmung mit einem Gebäude zu bebauen, so gilt die Errichtung eines Gebäudes von untergeordneter Bedeutung
  im Sinn des § 2 Abs. 3 zweiter Satz nicht als Bebauung.“
* **§ 14 Abs 2 lit b TGVG:** „Soweit im Abs. 2a nichts anderes bestimmt ist, sind Gemeinden jedenfalls zu Vorbehaltsgemeinden zu erklären,
  wenn […] b) der Anteil der sich aus dem Verzeichnis der Freizeitwohnsitze nach § 14 Abs. 1 des Tiroler Raumordnungsgesetzes 2022 ergebenden
  Freizeitwohnsitze zuzüglich der Anzahl jener Freizeitwohnsitze, die darüber hinaus aufgrund einer Festlegung im Flächenwidmungsplan nach
  § 13 Abs. 3 zweiter Satz des Tiroler Raumordnungsgesetzes 2022 neu geschaffen werden dürfen, an der Gesamtzahl der Wohnungen entsprechend
  dem endgültigen Ergebnis der jeweils letzten Gebäude- und Wohnungszählung 8 v. H. übersteigt.“ **Abs 2a:** „Nicht zu Vorbehaltsgemeinden zu
  erklären sind Gemeinden, die nach § 31d Abs. 4 des Tiroler Raumordnungsgesetzes 2022 von der Verpflichtung zur (weiteren) Fortschreibung des
  örtlichen Raumordnungskonzepts befreit wurden, auch wenn a) in der betreffenden Gemeinde die Voraussetzungen nach Abs. 2 lit. b vorliegen
  oder b) deren Nebenwohnsitzquote über dem Landesdurchschnitt liegt.“ **Abs 5:** „Die Landesregierung hat eine Verordnung nach Abs. 1
  periodisch, im Abstand von höchstens drei Jahren, zu evaluieren und bei Bedarf entsprechend zu ändern. Änderungen sind zum 1. Jänner eines
  Jahres in Kraft zu setzen.“
* **§ 16 Abs 1 und 2 TGVG:** „(1) Ein Erbe, der durch Einantwortung ein zum Nachlass gehörendes Grundstück oder Recht an einem Grundstück erwirbt, hat
  binnen sechs Monaten ab Rechtskraft der Einantwortung a) dem Verlassenschaftsgericht die Entscheidung über die Feststellung, dass der
  Rechtserwerb keiner grundverkehrsbehördlichen Genehmigung bedarf (§ 24 Abs. 1), oder die Entscheidung über die Erteilung der
  grundverkehrsbehördlichen Genehmigung für den Rechtserwerb (§ 25 Abs. 1) oder die grundverkehrsbehördliche Bestätigung, dass der Rechtserwerb
  nicht der Erklärungspflicht unterliegt (§ 25a Abs. 1), oder die grundverkehrsbehördliche Bestätigung des Eingangs der Anzeige des
  Rechtserwerbes (§ 25a Abs. 2) vorzulegen oder b) […]. (2) Ist sechs Monate nach Rechtskraft der Einantwortung das Verfahren über den nach § 23
  angezeigten Rechtserwerb noch vor der Grundverkehrsbehörde anhängig, so endet die Frist zur Vorlage der im Abs. 1 genannten Entscheidungen oder
  Bestätigungen nicht vor dem Ablauf eines Monats ab dem rechtskräftigen Abschluss dieses Verfahrens.“
* **§ 23 Abs 1 TGVG:** „Jedes Rechtsgeschäft und jeder Rechtsvorgang, das (der) nach den §§ 4, 9, 12 Abs. 1 und 14a Abs. 1 der
  Genehmigungspflicht bzw. der Erklärungspflicht unterliegt, ist vom Rechtserwerber binnen acht Wochen nach Abschluss des betreffenden
  Rechtsgeschäftes oder Rechtsvorganges der Grundverkehrsbehörde, in deren Sprengel das betreffende Grundstück liegt, schriftlich anzuzeigen;
  dies gilt nicht im Fall des § 15 erster Satz. Die Anzeige kann auch durch den Veräußerer erfolgen. Bei Rechtserwerben, die eines Notariatsaktes
  bedürfen, obliegt die Anzeigepflicht dem Notar.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 13. 12. 2026 (`ris.py judikatur "GVG Tir 1996 §11" --gericht Vwgh --text`, 30 Treffer; die Rechtssätze zu Ra 2024/11/0039 gelesen;
`"GVG Tir 1996 §16"` und `"GVG Tir 1996 §14"` beim VwGH: je 0 Treffer; `"GVG Tir 1996 §23"` beim VwGH: 9 Treffer, darunter Ra 2024/11/0039 (ECLI …L11, § 23 Abs 2 lit f
mit § 11), zur Frist des § 23 Abs 1 selbst nichts gelesen).

* **VwGH 27. 5. 2025, Ra 2024/11/0039** (ECLI:AT:VWGH:2025:RA2024110039.L06, Normen §§ 9, 11 TGVG): „Ebenso wenig wie die ausnahmsweise Erklärungsfreiheit eines
  nachfolgenden Rechtserwerbs eine bestehende Bebauungsverpflichtung und die bezüglich dieser Verpflichtung bereits laufende Frist gemäß § 11 TGVG unmittelbar
  berührt, kann eine gemäß § 9 Abs. 1 TGVG bestehende Erklärungspflicht eines nachfolgenden Rechtserwerbs, der nicht der Ausnahmebestimmung des § 10 TGVG
  unterliegt, Einfluss auf eine bereits bestehende Bebauungsverpflichtung und den betreffenden Fristenlauf haben.“ Und (ECLI …L07): Dem Gesetz kann nicht entnommen
  werden, „dass im Fall von mehreren „parallelen“ Verpflichtungserklärungen durch die jeweils zeitlich letzte Erklärung ein Neubeginn aller Fristen im Sinn von § 11
  TGVG erfolgen würde.“ **Satz zur Rechtsprechung** `parallele_fristen_unabhaengig`: Jede Verpflichtung hat ihre eigene Frist; das Modell rechnet deshalb
  `bebauungsfristEnde` je Verpflichtung aus ihren eigenen Daten und kennt keine Wechselwirkung zwischen zwei Verpflichtungen. (Der Satz selbst entfaltet nur diese
  Bauart und ist insoweit ausgewiesen; der Rechtsprechungsgehalt liegt in der Entscheidung.)

## Befunde

* **Zehn Jahre, zwanzig bei Gewerbeerweiterung und gemeinnütziger Bauvereinigung (`frist_jahre_beispiele`):** Gewerbliche Erweiterung und gemeinnützige Bauvereinigung haben 20
  Jahre, alle anderen zehn.
* **Beginn mit der Anzeige, im Entwicklungsbereich erst mit der Widmung (`beginn_entwicklungsbereich`):** Liegt ein Grundstück im Entwicklungsbereich und fehlt die Widmung,
  läuft die Frist nicht (`none`); ist die Widmung früher als die Anzeige, zählt die Anzeige.
* **Bebauungsfrist Ende (`bebauungsfrist_grenze`):** Anzeige am 15. 3. 2024: Frist von zehn Jahren, am 15. 3. 2034 noch rechtzeitig, am 16. 3. 2034 nicht mehr; nicht
  eingerechnete Zeiträume verlängern um ihre Tage (`verlaengerung_ende`).
* **Vorlagefrist des Erben (`vorlage_grenze`, `vorlage_verlaengert`):** Sechs Monate ab Rechtskraft; war das Verfahren zu diesem Zeitpunkt noch anhängig, endet die Frist einen Monat
  nach seinem Abschluss; ein früherer Abschluss verlängert nicht (Lesart zur Grenze: siehe unten).
* **Acht Wochen für die Anzeige (`anzeige_grenze`):** Der 56. Tag nach Abschluss ist noch rechtzeitig, der 57. nicht.
* **Vorbehaltsgemeinde (`vorbehaltsgemeinde_8_prozent`, `vorbehaltsgemeinde_ausnahme`):** Mehr als 8 v. H. Freizeitwohnsitze führen zwingend zur Erklärung (8 von 100 Wohnungen
  noch nicht, 9 von 100 ja), aber nicht, wenn die Gemeinde nach Abs 2a befreit ist (feststehend schlägt offen).

**Annahmen (Lesarten):** (1) Das Ende einer Frist von `n` Jahren, Monaten oder Wochen liegt am Tag der gleichen Zahl (`Datum.plusJahre`, `plusMonate`, `plusTage` mit der Klemmregel
der Grundlagen); ob das Ende auf einen Samstag, Sonntag oder Feiertag verschoben wird, ist nicht modelliert (Rechtsfrage, siehe `Grundlagen/Fristende.lean`). (2) Die nicht eingerechneten
Zeiträume des § 11 Abs 2 verlängern die Frist um ihre Gesamtzahl an Tagen (`plusTage`); der Wortlaut sagt nur „nicht einzurechnen“. (3) § 16 Abs 2: „sechs Monate nach Rechtskraft … noch
anhängig“ heißt im Modell: Der Abschluss liegt nicht vor dem Tag, an dem die sechs Monate enden (ein Abschluss genau an diesem Tag verlängert, `vorlage_grenze`). (4) § 14 Abs 2 lit b:
„8 v. H. übersteigt“ ist echt größer (`100 * (fws + neu) > 8 * wohnungen`); Zahlen sind Eingaben der Zählung und der Verordnung.

## Nicht modelliert

* Die Gebäude von untergeordneter Bedeutung (§ 11 Abs 2 letzter Satz, § 2 Abs 3 zweiter Satz) und die Ausnahme der nicht zugänglichen Grundstücke (§ 11 Abs 1): als Eingabe (das Modell fragt nur, ob die Zuführung am Tag `tag` liegt).
* Die Zwangsversteigerung bei Fristablauf (§ 11 Abs 3, Härteklausel), die Frist für Auftrag und Versteigerung bei Freizeitwohnsitzen (§ 14a Abs 3 bis 5), die Anhörung (§ 14 Abs 3), die Mitteilung
  an die Grundbuchsgerichte (§ 14 Abs 4) und die Kriterien des § 14 Abs 1 und 1a (Wohnungsmarkt; Wertung `offen`).
* Die Frist für den Antrag auf Eintragung in das Grundbuch (§ 16 Abs 3 mit § 182 Abs 2 AußStrG), der Fall des § 16 Abs 1 lit b (Überlassung durch Vertrag) und § 15 erster Satz (gesetzliche Erben,
  keine Anzeige).
* Der Fristbeginn bei „Abschluss“ des Rechtsgeschäfts (§ 23 Abs 1): als Datum Eingabe; Notarsakt und Anzeige durch den Veräußerer ändern die Frist nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 11, 14, 16, 23 TGVG, VwGH Ra 2024/11/0039 | `bebauungsfrist_grenze`, `parallele_fristen_unabhaengig`, `vorlage_grenze`

namespace AustrianLawLean.TGVG.Fristen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## § 11 Abs 2: Bebauungsfrist -/

/-- Der Fall des § 11 Abs 2: lit a (Gewerbe- und Industriegebiet, Erweiterung einer Anlage), lit b (gemeinnützige Bauvereinigung) oder lit c (alle anderen).
    Die Tatsachen der lit a (geeignet, angemessene Fläche, angrenzend oder in unmittelbarer Nähe) sind in `gewerbeerweiterung` zusammengefasst. -/
inductive Bebauungsfall where
  /-- lit a: Erweiterung einer gewerblichen oder industriellen Anlage; `alleVoraussetzungen`: alle Bedingungen der lit a erfüllt (Tatsache). -/
  | gewerbeerweiterung (alleVoraussetzungen : Bool)
  /-- lit b: Erwerb durch eine als gemeinnützig anerkannte Bauvereinigung. -/
  | gemeinnuetzigeBauvereinigung
  /-- lit c: alle anderen Fälle. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 11 Abs 2: Die Frist in Jahren: 20 bei lit a (wenn alle Voraussetzungen vorliegen) und lit b, sonst zehn (lit c). -/
def fristJahre : Bebauungsfall → Nat
  | .gewerbeerweiterung true => 20
  | .gewerbeerweiterung false => 10
  | .gemeinnuetzigeBauvereinigung => 20
  | .sonstige => 10

/-- § 11 Abs 2 Satz 2: Der Beginn der Frist. `eingang`: Eingang der Anzeige nach § 23 Abs 1 bei der Grundverkehrsbehörde. `entwicklungsbereich`: Das Grundstück liegt im baulichen
    Entwicklungsbereich nach dem örtlichen Raumordnungskonzept; dann beginnt die Frist erst mit dem Vorliegen der Flächenwidmung (`widmung`). `none` heißt: Die Frist hat
    nicht begonnen (die Widmung liegt noch nicht vor). Liegt die Widmung vor der Anzeige, beginnt die Frist mit der Anzeige (Lesart: „erst mit dem Vorliegen“ heißt nicht früher als die Anzeige). -/
def fristBeginn (eingang : Datum) (entwicklungsbereich : Bool) (widmung : Option Datum) : Option Datum :=
  if entwicklungsbereich then
    match widmung with
    | none => none
    | some w => if Datum.le eingang w then some w else some eingang
  else some eingang

/-- § 11 Abs 2: Der letzte Tag der Bebauungsfrist. `nichtEingerechneteTage`: die Zahl der Tage, in denen es aus raumordnungsrechtlichen Gründen nicht zulässig war, das Grundstück
    dem Verwendungszweck zuzuführen (Lesart: Sie verlängern die Frist um ihre Tage). -/
def bebauungsfristEnde (fall : Bebauungsfall) (beginn : Datum) (nichtEingerechneteTage : Nat) : Datum :=
  Datum.plusTage (Datum.plusJahre beginn (fristJahre fall)) nichtEingerechneteTage

/-- Ist eine Zuführung (Bebauung) am Tag `tag` noch innerhalb der Frist? -/
def rechtzeitigBebaut (fall : Bebauungsfall) (beginn : Datum) (nichtEingerechneteTage : Nat) (tag : Datum) : Bool :=
  Datum.le tag (bebauungsfristEnde fall beginn nichtEingerechneteTage)

/-! ## § 16: Vorlagefrist des Erben -/

/-- § 16 Abs 1: Das Ende der sechs Monate ab Rechtskraft der Einantwortung. -/
def vorlageEnde6 (rechtskraft : Datum) : Datum := Datum.plusMonate rechtskraft 6

/-- Das Verfahren über den nach § 23 angezeigten Rechtserwerb (§ 16 Abs 2): keines, noch anhängig oder rechtskräftig abgeschlossen am Tag `a`. -/
inductive Verfahren where
  | keines
  | anhaengig
  | abgeschlossen (a : Datum)
  deriving DecidableEq, Repr

/-- § 16 Abs 1 und 2: Das Ende der Vorlagefrist. Ohne Verfahren (`keines`) enden die sechs Monate; `anhaengig`: das Verfahren läuft noch. Liegt der Abschluss
    nicht vor dem Ende der sechs Monate (das Verfahren war an diesem Tag noch anhängig), endet die Frist nicht vor einem Monat nach dem Abschluss. Ist das Verfahren noch anhängig,
    steht das Ende nicht fest (`none`). Ein Abschluss vor dem Ende der sechs Monate ändert die Frist nicht. -/
def vorlageEnde (rechtskraft : Datum) : Verfahren → Option Datum
  | .keines => some (vorlageEnde6 rechtskraft)
  | .anhaengig => none
  | .abgeschlossen a =>
      if Datum.lt a (vorlageEnde6 rechtskraft) then some (vorlageEnde6 rechtskraft)
      else some (Datum.plusMonate a 1)

/-! ## § 23 Abs 1: Anzeige binnen acht Wochen -/

/-- § 23 Abs 1: Der letzte Tag, an dem die Anzeige noch rechtzeitig ist: acht Wochen (56 Tage) nach Abschluss des Rechtsgeschäfts. -/
def anzeigeEnde (abschluss : Datum) : Datum := Datum.plusTage abschluss 56

/-- Ist die Anzeige am Tag `tag` noch rechtzeitig? -/
def anzeigeRechtzeitig (abschluss tag : Datum) : Bool := Datum.le tag (anzeigeEnde abschluss)

/-! ## § 14: Vorbehaltsgemeinden -/

/-- § 14 Abs 2 lit b: Der Anteil der Freizeitwohnsitze (aus dem Verzeichnis `fws` zuzüglich der darüber hinaus aufgrund einer Festlegung im Flächenwidmungsplan neu zulässigen `neu`) an der
    Gesamtzahl der Wohnungen `wohnungen` übersteigt 8 v. H.: `100 * (fws + neu) > 8 * wohnungen`. -/
def uebersteigtAchtProzent (fws neu wohnungen : Nat) : Bool :=
  decide (8 * wohnungen < 100 * (fws + neu))

/-- § 14 Abs 2 und 2a: Ist die Gemeinde „jedenfalls“ zur Vorbehaltsgemeinde zu erklären? `ja` bei lit a (`festlegungFoerderbau`: Festlegung nach § 31a Abs 1 erster Satz ROG oder deren Unterbleiben ausschließlich mangels verfügbarer Flächen, Tatsache) oder lit b ohne Befreiung nach Abs 2a; `nein` bei Befreiung nach Abs 2a
    (auch bei lit b); sonst `offen`: dann entscheiden die Kriterien des Abs 1 und 1a (Wertung, nicht modelliert). -/
def jedenfallsVorbehaltsgemeinde (festlegungFoerderbau : Bool) (fws neu wohnungen : Nat) (befreitNach2a : Bool) : Wertung :=
  if befreitNach2a then .nein
  else if festlegungFoerderbau || uebersteigtAchtProzent fws neu wohnungen then .ja
  else .offen

/-- § 14 Abs 5: Änderungen sind zum 1. Jänner eines Jahres in Kraft zu setzen. -/
def inkrafttretenOk (d : Datum) : Bool := decide (d.monat = 1 ∧ d.tag = 1)

/-- § 14 Abs 5: Die nächste Evaluierung ist spätestens drei Jahre nach der letzten fällig (`Datum.plusJahre`). -/
def evaluierungRechtzeitig (letzte naechste : Datum) : Bool := Datum.le naechste (Datum.plusJahre letzte 3)

/-! ## Sätze -/

/-- § 11 Abs 2: Die Frist beträgt 20 Jahre bei der gemeinnützigen Bauvereinigung und bei der Gewerbeerweiterung mit allen Voraussetzungen, in allen anderen Fällen zehn (auch bei
    einer Gewerbeerweiterung, der eine Voraussetzung fehlt). -/
theorem frist_jahre_beispiele :
    fristJahre (.gewerbeerweiterung true) = 20 ∧ fristJahre .gemeinnuetzigeBauvereinigung = 20 ∧
    fristJahre (.gewerbeerweiterung false) = 10 ∧ fristJahre .sonstige = 10 := by decide

/-- Die Frist ist nie kürzer als zehn Jahre und nie länger als 20 (für jeden Fall). -/
theorem frist_jahre_schranken (f : Bebauungsfall) : 10 ≤ fristJahre f ∧ fristJahre f ≤ 20 := by
  cases f with
  | gewerbeerweiterung b => cases b <;> simp [fristJahre]
  | gemeinnuetzigeBauvereinigung => simp [fristJahre]
  | sonstige => simp [fristJahre]

/-- § 11 Abs 2 Satz 2: Im Entwicklungsbereich ohne Widmung läuft die Frist nicht; mit späterer Widmung beginnt sie mit dieser, mit früherer Widmung mit der Anzeige; außerhalb des
    Entwicklungsbereichs immer mit der Anzeige. -/
theorem beginn_entwicklungsbereich :
    fristBeginn ⟨2024, 3, 15⟩ true none = none ∧
    fristBeginn ⟨2024, 3, 15⟩ true (some ⟨2025, 1, 10⟩) = some ⟨2025, 1, 10⟩ ∧
    fristBeginn ⟨2024, 3, 15⟩ true (some ⟨2023, 12, 1⟩) = some ⟨2024, 3, 15⟩ ∧
    fristBeginn ⟨2024, 3, 15⟩ false none = some ⟨2024, 3, 15⟩ := by decide

/-- § 11 Abs 2 lit c: Anzeige am 15. 3. 2024: Das Ende der Zehnjahresfrist ist der 15. 3. 2034; am 15. 3. 2034 ist die Bebauung noch rechtzeitig, am 16. 3. 2034 nicht mehr. -/
theorem bebauungsfrist_grenze :
    bebauungsfristEnde .sonstige ⟨2024, 3, 15⟩ 0 = ⟨2034, 3, 15⟩ ∧
    rechtzeitigBebaut .sonstige ⟨2024, 3, 15⟩ 0 ⟨2034, 3, 15⟩ = true ∧
    rechtzeitigBebaut .sonstige ⟨2024, 3, 15⟩ 0 ⟨2034, 3, 16⟩ = false := by decide +kernel

/-- § 11 Abs 2 lit b: Eine gemeinnützige Bauvereinigung hat 20 Jahre: am 15. 3. 2044 rechtzeitig, am 16. 3. 2044 nicht. -/
theorem bebauungsfrist_bauvereinigung :
    rechtzeitigBebaut .gemeinnuetzigeBauvereinigung ⟨2024, 3, 15⟩ 0 ⟨2044, 3, 15⟩ = true ∧
    rechtzeitigBebaut .gemeinnuetzigeBauvereinigung ⟨2024, 3, 15⟩ 0 ⟨2044, 3, 16⟩ = false := by decide +kernel

/-- § 11 Abs 2 Satz 3 (Lesart: Verlängerung um die nicht eingerechneten Tage): 30 Tage, in denen die Bebauung raumordnungsrechtlich unzulässig war, verschieben das Ende vom 15. 3. 2034
    auf den 14. 4. 2034; der 14. 4. 2034 ist rechtzeitig, der 15. 4. 2034 nicht. -/
theorem verlaengerung_ende :
    bebauungsfristEnde .sonstige ⟨2024, 3, 15⟩ 30 = ⟨2034, 4, 14⟩ ∧
    rechtzeitigBebaut .sonstige ⟨2024, 3, 15⟩ 30 ⟨2034, 4, 14⟩ = true ∧
    rechtzeitigBebaut .sonstige ⟨2024, 3, 15⟩ 30 ⟨2034, 4, 15⟩ = false := by decide +kernel

/-- **Satz zur Rechtsprechung (VwGH 27. 5. 2025, Ra 2024/11/0039; ausgewiesen in seiner Bauart):** Zwei parallele Verpflichtungen am selben Grundstück haben je ihre Frist; die später entstandene
    ersetzt die frühere nicht. Beispiel: Anzeigen am 15. 3. 2024 und am 1. 7. 2026 (beide Fall lit c) enden am 15. 3. 2034 und am 1. 7. 2036; der Zeitpunkt 1. 7. 2035 liegt für die erste
    Verpflichtung außerhalb der Frist, für die zweite innerhalb. -/
theorem parallele_fristen_unabhaengig :
    bebauungsfristEnde .sonstige ⟨2024, 3, 15⟩ 0 = ⟨2034, 3, 15⟩ ∧
    bebauungsfristEnde .sonstige ⟨2026, 7, 1⟩ 0 = ⟨2036, 7, 1⟩ ∧
    rechtzeitigBebaut .sonstige ⟨2024, 3, 15⟩ 0 ⟨2035, 7, 1⟩ = false ∧
    rechtzeitigBebaut .sonstige ⟨2026, 7, 1⟩ 0 ⟨2035, 7, 1⟩ = true := by decide +kernel

/-- § 16 Abs 1: Rechtskraft 10. 1. 2026: Die sechs Monate enden am 10. 7. 2026. Ohne Verfahren oder bei Abschluss vor dem 10. 7. (etwa am 5. 6. 2026) bleibt das Ende; bei Abschluss am 10. 7. 2026
    selbst (genau am Ende der sechs Monate, Lesart) endet die Frist einen Monat danach (10. 8. 2026); noch anhängig: kein Ende feststehend. -/
theorem vorlage_grenze :
    vorlageEnde6 ⟨2026, 1, 10⟩ = ⟨2026, 7, 10⟩ ∧
    vorlageEnde ⟨2026, 1, 10⟩ .keines = some ⟨2026, 7, 10⟩ ∧
    vorlageEnde ⟨2026, 1, 10⟩ (.abgeschlossen ⟨2026, 6, 5⟩) = some ⟨2026, 7, 10⟩ ∧
    vorlageEnde ⟨2026, 1, 10⟩ (.abgeschlossen ⟨2026, 7, 9⟩) = some ⟨2026, 7, 10⟩ ∧
    vorlageEnde ⟨2026, 1, 10⟩ (.abgeschlossen ⟨2026, 7, 10⟩) = some ⟨2026, 8, 10⟩ ∧
    vorlageEnde ⟨2026, 1, 10⟩ .anhaengig = none := by decide

/-- § 16 Abs 2: War das Verfahren nach den sechs Monaten noch anhängig (Abschluss am 20. 9. 2026), endet die Frist am 20. 10. 2026; bei Abschluss am 31. 7. 2026 am 31. 8. 2026. -/
theorem vorlage_verlaengert :
    vorlageEnde ⟨2026, 1, 10⟩ (.abgeschlossen ⟨2026, 9, 20⟩) = some ⟨2026, 10, 20⟩ ∧
    vorlageEnde ⟨2026, 1, 10⟩ (.abgeschlossen ⟨2026, 7, 31⟩) = some ⟨2026, 8, 31⟩ := by decide

/-- Klemmregel (Lesart 1): Anzeige am 29. 2. 2024: zehn Jahre enden am 28. 2. 2034; Rechtskraft am 31. 8. 2025: sechs Monate enden am 28. 2. 2026; Widmung genau am Tag der Anzeige: Beginn an diesem Tag;
    Gewerbeerweiterung mit allen Voraussetzungen: 20 Jahre. -/
theorem klemmregel_und_gewerbe :
    bebauungsfristEnde .sonstige ⟨2024, 2, 29⟩ 0 = ⟨2034, 2, 28⟩ ∧ vorlageEnde6 ⟨2025, 8, 31⟩ = ⟨2026, 2, 28⟩ ∧
    fristBeginn ⟨2024, 3, 15⟩ true (some ⟨2024, 3, 15⟩) = some ⟨2024, 3, 15⟩ ∧
    rechtzeitigBebaut (.gewerbeerweiterung true) ⟨2024, 3, 15⟩ 0 ⟨2044, 3, 15⟩ = true ∧
    rechtzeitigBebaut (.gewerbeerweiterung true) ⟨2024, 3, 15⟩ 0 ⟨2044, 3, 16⟩ = false := by decide +kernel

/-- § 23 Abs 1: Abschluss am 1. 3. 2026: Der 56. Tag (26. 4. 2026) ist noch rechtzeitig, der 57. (27. 4. 2026) nicht. -/
theorem anzeige_grenze :
    anzeigeEnde ⟨2026, 3, 1⟩ = ⟨2026, 4, 26⟩ ∧ anzeigeRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 4, 26⟩ = true ∧
    anzeigeRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 4, 27⟩ = false := by decide +kernel

/-- § 14 Abs 2 lit b: 8 Freizeitwohnsitze bei 100 Wohnungen übersteigen 8 v. H. nicht, 9 ja; mit den neu zulässigen zusammengerechnet 6 plus 3 ja (9 von 100). -/
theorem vorbehaltsgemeinde_8_prozent :
    uebersteigtAchtProzent 8 0 100 = false ∧ uebersteigtAchtProzent 9 0 100 = true ∧
    uebersteigtAchtProzent 6 3 100 = true ∧ uebersteigtAchtProzent 6 2 100 = false := by decide

/-- § 14 Abs 2 und 2a: Die Befreiung nach Abs 2a schlägt jede andere Voraussetzung (auch 20 von 100 Freizeitwohnsitzen und eine Festlegung für den geförderten Wohnbau); ohne Befreiung ist die
    Gemeinde mit lit a oder lit b jedenfalls Vorbehaltsgemeinde; sonst bleibt es offen. -/
theorem vorbehaltsgemeinde_ausnahme :
    jedenfallsVorbehaltsgemeinde true 20 0 100 true = .nein ∧
    jedenfallsVorbehaltsgemeinde true 20 0 100 false = .ja ∧
    jedenfallsVorbehaltsgemeinde false 9 0 100 false = .ja ∧
    jedenfallsVorbehaltsgemeinde false 8 0 100 false = .offen := by decide

/-- § 14 Abs 5: Der 1. 1. ist ein zulässiger Tag des Inkrafttretens, der 2. 1. und der 31. 12. nicht; die Evaluierung ist nach genau drei Jahren noch rechtzeitig, einen Tag später nicht. -/
theorem evaluierung_und_inkrafttreten :
    inkrafttretenOk ⟨2027, 1, 1⟩ = true ∧ inkrafttretenOk ⟨2027, 1, 2⟩ = false ∧ inkrafttretenOk ⟨2026, 12, 31⟩ = false ∧
    evaluierungRechtzeitig ⟨2023, 6, 1⟩ ⟨2026, 6, 1⟩ = true ∧ evaluierungRechtzeitig ⟨2023, 6, 1⟩ ⟨2026, 6, 2⟩ = false := by decide

end AustrianLawLean.TGVG.Fristen
