import AustrianLawLean.StmkVolksrechteG.Initiative

/-!
# Steiermärkisches Volksrechtegesetz: Gemeindeversammlung, Eingaben und Beschwerden (§§ 177 bis 186)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Steiermärkisches Volksrechtegesetz (Gesetzesnummer 20000542), Gesamtfassung am 29. Dezember 2026, CC BY 4.0. Fassung je
Bestimmung: § 177 `LST40009139`, § 178 `LST40021361`, § 179 `LST40009141`, § 181 `LST40035194`, § 182 `LST40009145`, § 185 `LST40035199`,
§ 186 `LST40035196`.

Wortlaut (Auszug):

* § 177 Abs 2: „Gemeindeversammlungen sind mindestens jährlich und jedenfalls auf Antrag von mindestens 5 v.H. der für die Wahl zum Gemeinderat
  Stimmberechtigten vom Bürgermeister abzuhalten.“
* § 177 Abs 3: „Der Antrag muß von mindestens 5 v.H., jedoch nicht weniger als 15 der für die Wahl zum Gemeinderat Stimmberechtigten gestellt
  werden, die im betroffenen Teil der Gemeinde ihren Hauptwohnsitz haben.“
* § 179 Abs 1: „Liegt ein hinreichend unterstützter Antrag der Gemeindebürger vor, ist die Gemeindeversammlung innerhalb von vier Wochen
  abzuhalten.“
* § 181 Abs 2: „Die Eingabe muß ein Begehren oder eine Anregung allgemeiner Art zum Gegenstand haben. Hiebei sind Name und Adresse anzugeben.
  Anonyme Eingaben und solche, die ein Begehren nicht erkennen lassen, sind nicht zu behandeln.“
* § 182 Abs 2: „Bei schriftlichen Eingaben, die nicht umgehend behandelt werden können, ist dem Unterzeichner der Eingabe innerhalb von zwei
  Wochen schriftlich mitzuteilen, daß seine Eingabe eingelangt ist, wer der Sachbearbeiter ist und wo dieser erreicht werden kann.“
* § 185 Abs 2: „Beschwerden können schriftlich oder mündlich vorgebracht werden. Hiebei sind Name und Adresse anzugeben. Anonyme Beschwerden
  sind nicht zu behandeln.“
* § 186 Abs 5: „Gibt der Beschwerdeführer binnen einer von dem mit der Beschwerde befaßten Organ festzusetzenden, angemessenen, mindestens aber
  zweiwöchigen Frist keine Erläuterung, so ist das Organ nicht verpflichtet, die Beschwerde weiter zu behandeln.“

## Geltungsbeginn

Nach dem RIS gelten § 177 seit 19. Oktober 1995, § 178 seit 1. September 2017, §§ 179 und 182 seit 1. Jänner 1987. Die Dokumente der §§ 181,
185 und 186 gelten seit 1. September 2025 (LGBl. Nr. 69/2025, § 195 Abs 12). Die früheren Fassungen wurden verglichen: § 181
(`LST40009144`, seit 1. Jänner 1987) und § 185 Abs 1 und 2 (`LST40009148`) lauten gleich, ebenso § 186 Abs 5 seit 12. Oktober 1990
(`LST40009149`); dort stand in § 186 Abs 1 die ‚Amtsverschwiegenheit‘ statt der Geheimhaltungspflichten. Die mit `…Ab` bezeichneten Funktionen
geben vor dem jeweils ersten dieser Tage `none`.

## Lesarten

* **„Mindestens jährlich“ (§ 177 Abs 2):** Kalenderjahr oder Abstand von höchstens einem Jahr. Im Abstand bis zu einem Jahr ist die Pflicht
  nach beiden Lesarten nicht verletzt, ab einem ganz verstrichenen Kalenderjahr nach beiden, dazwischen `offen`.
* **Vorlaufzeiten und Frühjahr 2020:** Die Woche der Verlautbarung und die 48 Stunden vor der Versammlung (§ 179 Abs 2, 3) sowie das
  „jährlich“ sind keine Fristen, die die COVID-19-Begleitgesetze unterbrochen hätten (Lesart); die Vierwochenfrist läuft über die Bausteine
  mit dem Frühjahr 2020.
* **Vier Wochen (§ 179 Abs 1):** ab dem Tag, an dem der hinreichend unterstützte Antrag vorliegt.
* **Ergänzung (§ 178 Abs 5):** Der Text nennt keinen Beginn der sechs Wochen; er ist eine Eingabe.
* **Erläuterung zu Eingaben (§ 182 Abs 3):** Der Text nennt keine Frist. Ob feststeht, dass keine Erläuterung kommt, ist eine Wertung.
* **„Allgemeiner Art“ (§ 181 Abs 2):** Satz 3 nennt nur anonyme Eingaben und solche ohne erkennbares Begehren. Ob ein erkennbares Begehren,
  das nicht allgemeiner Art ist (Satz 1), unbehandelt bleiben darf, lässt das Modell `offen`.
* **Frist zur Erläuterung (§ 186 Abs 5):** Die Befreiung des Organs setzt eine mindestens zweiwöchige Frist voraus, die abgelaufen ist, ohne
  dass rechtzeitig erläutert wurde; vorher bleibt die Pflicht bestehen.
* **Eine Woche vorher (§ 179 Abs 2):** rückwärts gerechnet und nicht verschoben, auch wenn der Tag ein Samstag, Sonntag oder Feiertag ist.
* **Name und Adresse (§ 181 Abs 2, § 185 Abs 2):** „Nicht zu behandeln“ ordnet der Text nur für anonyme Schreiben an (bei Eingaben auch
  für solche ohne erkennbares Begehren). Wer nicht anonym ist, aber Name oder Adresse nicht vollständig angibt: `offen`.
* **Fehlender Hinweis (§ 182 Abs 3 Satz 3, § 186 Abs 5 Satz 3):** Die Folge eines fehlenden Hinweises nennt der Text nicht: `offen`.

## Rechtsprechung

Zu §§ 177 bis 186 keine Rechtssätze in der Abfrage vom 28. Dezember 2026.

## Befunde

* **Versammlung im Ortsteil:** In einem Ortsteil reichen 15 Unterschriften erst ab 15 Stimmberechtigten dort; bis 300 sind es genau 15
  (`versammlung_teil_bis_300`).
* **Anonym:** Eine anonyme Eingabe ist nie zu behandeln, gleich was sie begehrt (`stmkvolksrechteg_anonym_nie`).

## Nicht modelliert

* § 180 (Vorsitz), § 180a (Kinder und Jugendliche, Soll-Bestimmung ohne Rechtsfolge), § 181 Abs 3, § 182 Abs 1 („umgehend“), § 183
  (Jahresbericht), § 186 Abs 1 Satz 2 und 3 (Weiterleitung), Abs 2 und 3 (Hinweis auf Maßnahmen, keine Gemeindeverwaltungsabgaben).
  § 180 gibt dem Bürgermeister auch das Recht, Rednern das Wort zu entziehen; diese Rechtsfolge ist nicht modelliert.
* Bei § 179 Abs 2 prüft das Modell nur den Zeitpunkt der Verlautbarung, nicht ihren Inhalt (Tag, Zeit, Ort, Gegenstand) und nicht die
  ortsübliche Bekanntmachung.
* @nicht-modelliert 20000542/p177/abs1: Zweck der Gemeindeversammlung.
* @nicht-modelliert 20000542/p178/abs2: Form der einzelnen Eintragung.
* @nicht-modelliert 20000542/p178/abs3: einmal eintragen; dieselbe Zählregel wie `unterstuetzungen`.
* @nicht-modelliert 20000542/p178/abs4: Adressat des Antrags (Bürgermeister).
* @nicht-modelliert 20000542/p181/abs1: Eingaberecht für jedermann, ohne Voraussetzung.
* @nicht-modelliert 20000542/p181/abs3: Verwaltungsrecht bleibt unberührt.
* @nicht-modelliert 20000542/p182/abs1: „umgehend“ ohne Frist in Zahlen.
* @nicht-modelliert 20000542/p186/abs2: Hinweis auf getroffene Maßnahmen in der Aufklärung.
* @nicht-modelliert 20000542/p186/abs3: keine Gemeindeverwaltungsabgaben, ohne Rechenregel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 177 bis 179, 181, 182, 185 und 186 Stmk VolksrechteG (Gemeindeversammlung, Eingaben, Beschwerden) | `versammlung_teil_bis_300`, `erlaeuterung_beschwerde_grenze`

namespace AustrianLawLean.StmkVolksrechteG

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Gemeindeversammlung (§§ 177 bis 179) -/

/-- § 177 Abs 2: 5 v.H. der Wahlberechtigten, aufgerundet.
    @key 20000542/p177/abs2 -/
def versammlungSchwelle (stimmberechtigte : Nat) : Nat := (stimmberechtigte + 19) / 20

/-- § 177 Abs 3 Satz 2: im Teil 5 v.H., mindestens 15.
    @key 20000542/p177/abs3 -/
def versammlungSchwelleTeil (stimmberechtigteImTeil : Nat) : Nat := Nat.max (versammlungSchwelle stimmberechtigteImTeil) 15

/-- § 177 Abs 2: genug Unterschriften; `unterschriften` zählt verschiedene Personen (§ 178 Abs 3). -/
def versammlungAntragGenug (stimmberechtigte unterschriften : Nat) : Option Bool :=
  if stimmberechtigte = 0 ∨ stimmberechtigte < unterschriften then none
  else some (decide (versammlungSchwelle stimmberechtigte ≤ unterschriften))

/-- § 177 Abs 3: dasselbe für einen Teil der Gemeinde, wieder mit verschiedenen Personen. -/
def versammlungAntragTeilGenug (stimmberechtigteImTeil unterschriften : Nat) : Option Bool :=
  if stimmberechtigteImTeil = 0 ∨ stimmberechtigteImTeil < unterschriften then none
  else some (decide (versammlungSchwelleTeil stimmberechtigteImTeil ≤ unterschriften))

/-- Bis 300 Wahlberechtigte im Teil entscheidet die Untergrenze 15. -/
theorem versammlung_teil_bis_300 (n : Nat) (h : n ≤ 300) : versammlungSchwelleTeil n = 15 := by
  simp only [versammlungSchwelleTeil, versammlungSchwelle, Nat.max_def]
  split <;> omega

/-- Eine Versammlung verlangt nie mehr Unterschriften als eine Befragung oder Initiative derselben Größe, solange 10.000 nicht greifen. -/
theorem versammlung_leichter_als_initiative (n : Nat) (h : n ≤ 100000) : versammlungSchwelle n ≤ schwelleGemeinde n := by
  simp only [versammlungSchwelle, schwelleGemeinde, zehnProzent, Nat.min_def]
  split <;> omega

theorem versammlung_schwellen_grenze :
    versammlungAntragGenug 3000 150 = some true ∧ versammlungAntragGenug 3000 149 = some false ∧
    versammlungSchwelle 3001 = 151 ∧ versammlungAntragTeilGenug 100 15 = some true ∧ versammlungAntragTeilGenug 100 14 = some false ∧
    versammlungAntragTeilGenug 400 20 = some true ∧ versammlungAntragTeilGenug 400 19 = some false ∧
    versammlungAntragTeilGenug 14 14 = some false ∧ versammlungAntragGenug 100 101 = none ∧
    versammlungAntragTeilGenug 0 0 = none := by decide

/-- § 177 Abs 2 Halbsatz 1: „mindestens jährlich“: seit der letzten Versammlung.
    @key 20000542/p177/abs2 -/
def jaehrlichErfuellt (letzte heute : Datum) : Wertung :=
  if Datum.le heute (Datum.plusJahre letzte 1) then .ja
  else if letzte.jahr + 1 < heute.jahr then .nein
  else .offen

/-- Ein Jahr Abstand genügt, ein ganzes Kalenderjahr ohne Versammlung nicht, dazwischen offen. -/
theorem jaehrlich_grenze :
    jaehrlichErfuellt ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ = .ja ∧ jaehrlichErfuellt ⟨2027, 3, 1⟩ ⟨2028, 3, 2⟩ = .offen ∧
    jaehrlichErfuellt ⟨2027, 3, 1⟩ ⟨2028, 12, 31⟩ = .offen ∧ jaehrlichErfuellt ⟨2027, 3, 1⟩ ⟨2029, 1, 1⟩ = .nein := by
  decide +kernel

/-- § 178 Abs 1: der Antrag nennt den Gegenstand und erklärt das Verlangen.
    @key 20000542/p178/abs1 -/
def versammlungsantragVollstaendig (gegenstand erklaerung : Bool) : Bool := gegenstand && erklaerung

/-- § 178 Abs 5: Ergänzung innerhalb von sechs Wochen ab `beginn` (Eingabe), wenn aus formalen Gründen Unterstützungen fehlten.
    @key 20000542/p178/abs5 -/
def versammlungErgaenzung (formalZuWenig : Wertung) (beginn einbringung : Datum) : Wertung :=
  Wertung.und formalZuWenig (binnen beginn 42 einbringung)

/-- § 179 Abs 1: Abhaltung innerhalb von vier Wochen.
    @key 20000542/p179/abs1 -/
def versammlungRechtzeitig (antragLiegtVor versammlung : Datum) : Wertung := binnenBehoerde antragLiegtVor 28 versammlung

/-- § 179 Abs 2 und 3: Verlautbarung spätestens eine Woche vorher, Verständigung der Gemeinderatsmitglieder mindestens 48 Stunden vorher und
    „rechtzeitig“.
    @key 20000542/p179/abs2
    @key 20000542/p179/abs3 -/
def versammlungAngekuendigt (verlautbarung versammlung : Datum) (stundenGemeinderat : Nat) (rechtzeitig : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (decide (verlautbarung.toTag + 7 ≤ versammlung.toTag)))
    (verstaendigungGenuegt stundenGemeinderat rechtzeitig)

theorem versammlung_fristen_grenze :
    versammlungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = .ja ∧ versammlungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 2, 2⟩ = .nein ∧
    versammlungAngekuendigt ⟨2027, 1, 4⟩ ⟨2027, 1, 11⟩ 48 .ja = .ja ∧ versammlungAngekuendigt ⟨2027, 1, 5⟩ ⟨2027, 1, 11⟩ 48 .ja = .nein ∧
    versammlungAngekuendigt ⟨2027, 1, 4⟩ ⟨2027, 1, 11⟩ 47 .ja = .nein ∧
    versammlungErgaenzung .ja ⟨2027, 1, 4⟩ ⟨2027, 2, 15⟩ = .ja ∧ versammlungErgaenzung .ja ⟨2027, 1, 4⟩ ⟨2027, 2, 16⟩ = .nein ∧
    versammlungErgaenzung .nein ⟨2027, 1, 4⟩ ⟨2027, 2, 15⟩ = .nein ∧ versammlungsantragVollstaendig true false = false := by
  decide +kernel

/-! ## Eingaben (§§ 181, 182) -/

/-- § 181 Abs 2 und § 185 Abs 2: anonym heißt nein; nicht anonym, aber Name und Adresse unvollständig, heißt `offen`. -/
def mitNameUndAdresse (anonym nameUndAdresse : Bool) : Wertung :=
  if anonym then .nein else if nameUndAdresse then .ja else .offen

/-- § 181 Abs 2: zu behandeln ist eine Eingabe mit Name und Adresse, die ein Begehren oder eine Anregung allgemeiner Art erkennen lässt. Ein
    erkennbares Begehren, das nicht allgemeiner Art ist, gibt `offen`.
    @key 20000542/p181/abs2 -/
def eingabeZuBehandeln (anonym nameUndAdresse : Bool) (begehrenErkennbar allgemeineArt : Wertung) : Wertung :=
  Wertung.und (mitNameUndAdresse anonym nameUndAdresse) (Wertung.und begehrenErkennbar (Wertung.oder allgemeineArt .offen))

/-- § 182 Abs 2: Mitteilung über das Einlangen innerhalb von zwei Wochen; `none` heißt, dass keine solche Mitteilung geschuldet ist
    (mündlich, umgehend behandelt oder nicht zu behandeln, `zuBehandeln` aus `eingabeZuBehandeln`). Ist offen, ob die Eingabe zu
    behandeln ist, ist auch die Mitteilung `offen`.
    @key 20000542/p182/abs2 -/
def eingangsmitteilung (zuBehandeln : Wertung) (schriftlich umgehendBehandelt : Bool) (eingang mitteilung : Datum) : Option Wertung :=
  if !(schriftlich && !umgehendBehandelt) then none
  else match zuBehandeln with
    | .nein => none
    | .ja => some (binnenBehoerde eingang 14 mitteilung)
    | .offen => some .offen

/-- § 182 Abs 3: Gibt der eingeladene Unterzeichner keine Erläuterung, ist das Organ nicht verpflichtet, weiterzubehandeln. `ja` heißt:
    nicht mehr verpflichtet. `bleibtAus`: ob feststeht, dass keine Erläuterung kommt (der Text nennt keine Frist).
    @key 20000542/p182/abs3 -/
def eingabeBehandlungEntfaellt (erforderlich eingeladen mitHinweis : Bool) (bleibtAus : Wertung) : Wertung :=
  if !(erforderlich && eingeladen) then .nein
  else Wertung.und bleibtAus (if mitHinweis then .ja else .offen)

/-- Eine anonyme Eingabe ist nicht zu behandeln (entfaltet die Definition). -/
theorem stmkvolksrechteg_anonym_nie (n : Bool) (b a : Wertung) : eingabeZuBehandeln true n b a = .nein := by
  cases n <;> cases b <;> cases a <;> rfl

theorem eingabe_grenze :
    eingabeZuBehandeln false true .ja .ja = .ja ∧ eingabeZuBehandeln false true .nein .ja = .nein ∧
    eingabeZuBehandeln false true .ja .nein = .offen ∧ eingabeZuBehandeln false false .ja .ja = .offen ∧
    eingangsmitteilung .ja false false ⟨2027, 1, 4⟩ ⟨2027, 1, 18⟩ = none ∧ eingangsmitteilung .ja true true ⟨2027, 1, 4⟩ ⟨2027, 1, 18⟩ = none ∧
    eingangsmitteilung .nein true false ⟨2027, 1, 4⟩ ⟨2027, 1, 18⟩ = none ∧
    eingangsmitteilung .offen true false ⟨2027, 1, 4⟩ ⟨2027, 1, 18⟩ = some .offen ∧
    eingangsmitteilung .ja true false ⟨2027, 1, 4⟩ ⟨2027, 1, 18⟩ = some .ja ∧
    eingangsmitteilung .ja true false ⟨2027, 1, 4⟩ ⟨2027, 1, 19⟩ = some .nein ∧
    eingabeBehandlungEntfaellt true true true .ja = .ja ∧ eingabeBehandlungEntfaellt true true false .ja = .offen ∧
    eingabeBehandlungEntfaellt true true true .nein = .nein ∧ eingabeBehandlungEntfaellt true true true .offen = .offen ∧
    eingabeBehandlungEntfaellt false true true .ja = .nein := by
  decide +kernel

/-! ## Beschwerden (§§ 185, 186) -/

/-- § 185 Abs 1 und 2: eine Beschwerde in Angelegenheiten des selbständigen Wirkungsbereiches, mit Name und Adresse, ist zu behandeln;
    schriftlich oder mündlich.
    @key 20000542/p185 -/
def beschwerdeZuBehandeln (anonym nameUndAdresse : Bool) (selbstaendigerWirkungsbereich : Wertung) : Wertung :=
  Wertung.und (mitNameUndAdresse anonym nameUndAdresse) selbstaendigerWirkungsbereich

/-- § 186 Abs 1 Satz 1, je Punkt der Beschwerde: Ein Punkt ist aufzuklären, soweit ihm keine Geheimhaltungspflicht oder andere Bestimmung
    entgegensteht. Gerechnet wird je Punkt.
    @key 20000542/p186/abs1/satz1 -/
def punktAufzuklaeren (entgegenstehend : Wertung) : Wertung := Wertung.nicht entgegenstehend

/-- § 186 Abs 4: Mitteilung innerhalb von zwei Wochen, wenn nicht umgehend aufgeklärt wird; `none` heißt: keine Mitteilung geschuldet.
    @key 20000542/p186/abs4 -/
def beschwerdeMitteilung (umgehendAufgeklaert : Bool) (eingang mitteilung : Datum) : Option Wertung :=
  if umgehendAufgeklaert then none else some (binnenBehoerde eingang 14 mitteilung)

/-- § 186 Abs 5: `ja` heißt, das Organ ist nicht mehr verpflichtet: Erläuterung war erforderlich, eingeladen mit Hinweis, die Frist von
    mindestens 14 Tagen (und angemessen) ist abgelaufen und es wurde nicht rechtzeitig erläutert.
    @key 20000542/p186/abs5 -/
def beschwerdeBehandlungEntfaellt (erforderlich eingeladen mitHinweis fristgerechtErlaeutert fristAbgelaufen : Bool) (fristTage : Nat)
    (angemessen : Wertung) : Wertung :=
  if !(erforderlich && eingeladen) || fristgerechtErlaeutert || !fristAbgelaufen || decide (fristTage < 14) then .nein
  else Wertung.und angemessen (if mitHinweis then .ja else .offen)

/-- Mit einer Frist unter zwei Wochen entfällt die Pflicht nie. -/
theorem kurze_frist_keine_befreiung (e v h x l : Bool) (t : Nat) (a : Wertung) (ht : t < 14) :
    beschwerdeBehandlungEntfaellt e v h x l t a = .nein := by
  unfold beschwerdeBehandlungEntfaellt
  simp [ht]

theorem erlaeuterung_beschwerde_grenze :
    beschwerdeBehandlungEntfaellt true true true false true 14 .ja = .ja ∧
    beschwerdeBehandlungEntfaellt true true true false true 13 .ja = .nein ∧
    beschwerdeBehandlungEntfaellt true true true false false 14 .ja = .nein ∧
    beschwerdeBehandlungEntfaellt true true false false true 14 .ja = .offen ∧
    beschwerdeBehandlungEntfaellt true true true true true 14 .ja = .nein ∧
    beschwerdeBehandlungEntfaellt true false true false true 14 .ja = .nein ∧
    beschwerdeZuBehandeln true true .ja = .nein ∧ beschwerdeZuBehandeln false true .ja = .ja ∧
    beschwerdeZuBehandeln false false .ja = .offen ∧ punktAufzuklaeren .ja = .nein ∧
    punktAufzuklaeren .nein = .ja ∧
    beschwerdeMitteilung true ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = none ∧
    beschwerdeMitteilung false ⟨2027, 1, 4⟩ ⟨2027, 1, 18⟩ = some .ja ∧
    beschwerdeMitteilung false ⟨2027, 1, 4⟩ ⟨2027, 1, 19⟩ = some .nein := by decide +kernel

/-! ## Fassungsgrenzen -/

/-- § 181 Abs 2, gleichlautend seit 1. Jänner 1987. -/
def eingabeZuBehandelnAb (stichtag : Datum) (anonym nameUndAdresse : Bool) (begehrenErkennbar allgemeineArt : Wertung) : Option Wertung :=
  mitFassung ⟨1987, 1, 1⟩ stichtag (eingabeZuBehandeln anonym nameUndAdresse begehrenErkennbar allgemeineArt)

/-- § 186 Abs 5, gleichlautend seit 12. Oktober 1990. -/
def beschwerdeBehandlungEntfaelltAb (stichtag : Datum) (erforderlich eingeladen mitHinweis fristgerechtErlaeutert fristAbgelaufen : Bool)
    (fristTage : Nat) (angemessen : Wertung) : Option Wertung :=
  mitFassung ⟨1990, 10, 12⟩ stichtag
    (beschwerdeBehandlungEntfaellt erforderlich eingeladen mitHinweis fristgerechtErlaeutert fristAbgelaufen fristTage angemessen)

theorem eingaben_fassung_grenze :
    eingabeZuBehandelnAb ⟨1986, 12, 31⟩ false true .ja .ja = none ∧ eingabeZuBehandelnAb ⟨1987, 1, 1⟩ false true .ja .ja = some .ja ∧
    beschwerdeBehandlungEntfaelltAb ⟨1990, 10, 11⟩ true true true false true 14 .ja = none ∧
    beschwerdeBehandlungEntfaelltAb ⟨1990, 10, 12⟩ true true true false true 14 .ja = some .ja := by decide +kernel

end AustrianLawLean.StmkVolksrechteG
