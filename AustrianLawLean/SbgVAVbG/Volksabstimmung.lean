import AustrianLawLean.Grundlagen.GrundverkehrFrist
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.ARG.Feiertage
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Landesverfassung.Volksrechte

/-!
# Salzburger Volksabstimmung: Anlässe, Einsicht, Stimmzettel, Ergebnis und Einspruch (§§ 6, 7, 11, 12, 14, 16, 17, 20 Sbg. VAVbG)

Fassung: RIS, Landesrecht in der geltenden Fassung am 25. Dezember 2026 (abgefragt über die Programmierschnittstelle), CC BY 4.0.
Salzburger Volksabstimmungs- und Volksbegehrengesetz, LGBl. Nr. 61/1985, zuletzt geändert durch LGBl. Nr. 106/2013 (Gesetzesnummer
`10000485`). Dokumentnummern: § 6 `LSB40009710`, § 7 `LSB40009711`, § 11 `LSB12005717`, § 12 `LSB12005718`, § 14 `LSB12005720`,
§ 16 `LSB40015260`, § 17 `LSB40009717`, § 20 `LSB12005726`, § 23 `LSB40012612`, Art 5 L-VG `LSB40018519`.

Zitate:
* **§ 6 Z 1 lit b Sbg. VAVbG:** „dieser eine Teiländerung der Landesverfassung darstellt und die Volksabstimmung von wenigstens einem Drittel
  der Mitglieder des Landtages verlangt wird“
* **§ 6 Z 1 lit c Sbg. VAVbG:** „der Landtag es beschließt oder die Mehrheit seiner Mitglieder es verlangt“
* **§ 7 Abs 5 Sbg. VAVbG (Satz 3):** „Den Stimmberechtigten muß durch zehn Tage, jeweils wenigstens vier Stunden am Tag, die Einsicht möglich sein.“
* **§ 11 Abs 1 Sbg. VAVbG (Satz 2):** „Der Stimmzettel muß, sofern im Abs. 2 nicht anderes bestimmt ist, aus weißlichem Papier sein und ein
  Ausmaß von ungefähr 9,5 bis 10,5 cm in der Länge und von 6,5 bis 7,5 cm in der Breite aufweisen.“
* **§ 11 Abs 5 Sbg. VAVbG:** „Enthält ein Stimmkuvert mehrere Stimmzettel, die den sonstigen Erfordernissen für einen gültigen Stimmzettel
  entsprechen, so zählen sie jeweils für einen gültigen Stimmzettel, wenn alle auf "ja" oder auf "nein" lauten oder wenn mindestens ein
  Stimmzettel gültig ausgefüllt ist und sich aus der Bezeichnung der übrigen Stimmzettel kein diesbezüglicher Zweifel ergibt […].“
* **§ 12 Abs 2 Sbg. VAVbG:** „Enthält ein Stimmkuvert mehrere Stimmzettel, so zählen sie, wenn sich ihre Ungültigkeit nicht schon aus anderen
  Gründen ergibt, als ein ungültiger Stimmzettel, wenn sie teils auf "ja" und teils auf "nein" lauten.“
* **§ 12 Abs 3 Sbg. VAVbG:** „Leere Stimmzettel sind ungültig. Auch leere Stimmkuverts zählen als ungültige Stimmzettel.“
* **§ 16 Abs 2 Sbg. VAVbG (Satz 2 und 3):** „Die Einspruchsfrist beträgt zwei Wochen. Sie läuft im ersten Fall ab der Verlautbarung an der
  Amtstafel der Landesregierung, im zweiten Fall ab der Zustellung des Bescheides.“
* **§ 17 Abs 1 Sbg. VAVbG:** „Wird bei einer Volksabstimmung nach § 6 Z. 1 die Frage, ob der Gesetzesbeschluß des Landtages Gesetzeskraft
  erlangen soll, überwiegend bejaht, so hat der Landeshauptmann unter Beachtung des Art 24 Abs 2 L-VG die Kundmachung des Gesetzesbeschlusses
  im Landesgesetzblatt zu veranlassen; andernfalls hat die Kundmachung zu unterbleiben und ist darüber dem Landtag zu berichten.“
* **§ 20 Abs 2 Sbg. VAVbG:** „Die Tage des Postlaufes werden in die Frist eingerechnet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 6, § 16 Abs 2 und § 17 Abs 1 gelten in der jetzigen Fassung seit dem 1. September 2008 (§ 23 Abs 4, LGBl. Nr. 63/2008); §§ 11, 12 und 20
gelten im RIS seit dem 1. September 1985. Die früheren Fassungen der drei erstgenannten sind nicht gelesen: `ausschreibungspflicht`,
`wirkung` und `einspruchRechtzeitig` nehmen einen Stichtag und geben davor `none`.

## Rechtsprechung

Abgefragt am 25. Dezember 2026 im RIS beim Verfassungsgerichtshof, beim Verwaltungsgerichtshof und bei den Landesverwaltungsgerichten
(Rechtssätze) mit ‚Volksabstimmung‘ UND ‚Stimmzettel‘ UND ‚ungültig‘: keine Entscheidung zum Salzburger Gesetz gelesen oder gefunden.

## Befunde

* **Gleichstand: Die Kundmachung unterbleibt (`gleichstand_keine_kundmachung`).** § 17 Abs 1 veranlasst die Kundmachung nur, wenn die Frage
  „überwiegend bejaht“ wird. Art 5 Abs 4 L-VG verlangt dafür die „unbedingte Mehrheit der gültig abgegebenen Stimmen“; die Tabelle
  `Volksrechte.abstimmungsfolge` gibt für Salzburg bei Gleichstand ebenfalls ‚abgelehnt‘.
* **Ein Kuvert mit ‚ja‘ und ‚nein‘ zählt als eine ungültige Stimme (`kuvert_ja_nein_ungueltig`)**, gleich viele Zettel es sonst enthält und in
  welcher Reihenfolge (`kuvert_reihenfolge`).
* **Ein gültiger Zettel neben einem Zettel, dessen Bezeichnung Zweifel weckt, ist offen (`kuvert_zweifel_offen`):** § 11 Abs 5 zählt dann nicht,
  § 12 Abs 2 erfasst den Fall nicht.

**Annahmen (Lesarten):**
(1) „überwiegend bejaht“ heißt: mehr gültige Stimmen mit ‚ja‘ als mit ‚nein‘ (so Art 5 Abs 4 L-VG: unbedingte Mehrheit der gültig abgegebenen
Stimmen).
(2) ‚Bezeichnung‘ in § 12 Abs 1 lit c ist der Kreis oder das Wort: Ist weder ‚ja‘ noch ‚nein‘ angezeichnet, ist der Zettel ungültig.
(3) Sind alle Zettel eines Kuverts ungültig, zählt das Kuvert als ein ungültiger Stimmzettel (§ 12 Abs 3 sagt es nur für das leere Kuvert).
(4) Die Einspruchsfrist von zwei Wochen endet am vierzehnten Tag nach dem Ereignis. Ein Ende an einem Sonntag oder Feiertag wird nicht
verschoben (§ 20 Abs 1); ein Samstag, der Feiertag ist, ebenso nicht. Für ein Ende an einem anderen Samstag, am Karfreitag oder am
24. Dezember (in § 33 Abs 2 AVG seit 1. März 2013) sagt das Gesetz nichts; ob dann § 33 Abs 2 AVG oder die Landtagswahlordnung (§ 96,
„sinngemäß“) eine Verschiebung bringt, ist nicht gelesen. Gerechnet werden beide Lesarten: bis zum Ende ‚ja‘, nach dem nächsten Tag, der
nach § 33 Abs 2 AVG nicht frei ist, ‚nein‘, dazwischen `offen`.

## Nicht modelliert

* Die Verordnung nach § 7 Abs 1 bis 4 (Inhalt der Ausschreibung außer dem Abstimmungstag, der in `Volksbegehren` steht), der Ort der
  Einsichtnahme (§ 7 Abs 5 Satz 4 und 5) und §§ 5, 8 bis 10, 13, 15 (Behörden, Stimmverzeichnis, Stimmkarten, sinngemäße Geltung der LTWO).
* Die Farbe des Stimmzettels (§ 11 Abs 1 und 2) und der Aufdruck (§ 11 Abs 3).
* Die Summe der Stimmberechtigten laut den Stimmverzeichnissen (§ 14 Abs 1 lit a): § 17 knüpft keine Folge an sie, `Summen` führt nur
  die Stimmen.
* Die Wirkung eines Einspruchs und das Verfahren (§ 96 LTWO 1998 sinngemäß), Art 23 L-VG (was eine Gesamtänderung ist: Eingabe), § 17 Abs 3
  außer der Gelegenheit zur Stellungnahme.
* Die Hemmung von Fristen im Frühjahr 2020 (COVID-19-Gesetze) ist nicht geprüft.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 7, 11, 12, 14, 16, 17 Sbg. VAVbG (Volksabstimmung) | `kuvert_ja_nein_ungueltig`, `gleichstand_keine_kundmachung`, `zaehle_append`, `ausschreibung_grenzen_sbg`

namespace AustrianLawLean.SbgVAVbG.Volksabstimmung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Landesverfassung

/-- § 23 Abs 4: Beginn der jetzigen Fassung von § 6, § 16 Abs 2 und § 17 Abs 1. -/
def geltungsbeginn : Datum := ⟨2008, 9, 1⟩

/-! ## Anlässe (§ 6) -/

/-- Worüber abgestimmt wird: über einen Gesetzesbeschluss des Landtages (§ 6 Z 1) oder über ein Volksbegehren (§ 6 Z 2). -/
inductive Art where
  | gesetzesbeschluss
  | volksbegehren
  deriving DecidableEq, Repr

/-- Die Tatsachen zu einem Gesetzesbeschluss oder Volksbegehren (§ 6); keine Voreinstellungen. -/
structure Anlass where
  /-- Der Beschluss bedeutet eine Gesamtänderung der Landesverfassung. -/
  gesamtaenderung : Bool
  /-- Der Beschluss stellt eine Teiländerung der Landesverfassung dar. -/
  teilaenderung : Bool
  /-- Abgeordnete, die die Volksabstimmung verlangen. -/
  verlangende : Nat
  /-- Mitglieder des Landtages. -/
  mitglieder : Nat
  /-- Der Landtag hat die Volksabstimmung beschlossen. -/
  landtagBeschliesst : Bool
  /-- Ein Volksbegehren liegt vor (§ 19 Abs 2). -/
  volksbegehrenLiegtVor : Bool

/-- § 6 Z 1 lit a bis c und Z 2: ist eine Volksabstimmung auszuschreiben? Ein Drittel: `mitglieder ≤ 3 · verlangende`; Mehrheit:
    `mitglieder < 2 · verlangende`. -/
def auszuschreiben (a : Anlass) : Bool :=
  a.gesamtaenderung || (a.teilaenderung && decide (a.mitglieder ≤ 3 * a.verlangende)) || a.landtagBeschliesst
    || decide (a.mitglieder < 2 * a.verlangende) || a.volksbegehrenLiegtVor

/-- § 6 am Stichtag: `none` vor dem 1. September 2008 (frühere Fassung), bei mehr Verlangenden als Mitgliedern und bei einem Landtag ohne
    Mitglieder. -/
def ausschreibungspflicht (stichtag : Datum) (a : Anlass) : Option Bool :=
  if Datum.le geltungsbeginn stichtag && decide (a.verlangende ≤ a.mitglieder) && decide (0 < a.mitglieder) then
    some (auszuschreiben a) else none

/-- Ohne Verfassungsänderung und ohne Volksbegehren: genau Beschluss oder Mehrheit der Mitglieder (§ 6 Z 1 lit c). -/
theorem nur_litc (v m : Nat) (b : Bool) :
    auszuschreiben ⟨false, false, v, m, b, false⟩ = true ↔ b = true ∨ m < 2 * v := by
  simp [auszuschreiben]

/-- § 6 Z 1 lit c stimmt mit Art 22 Abs 4 L-VG in der Tabelle `Volksrechte.volksabstimmung` überein (Landtagsbeschluss oder Mehrheit der
    Mitglieder). -/
theorem litc_wie_landesverfassung (v m : Nat) (b : Bool) :
    (auszuschreiben ⟨false, false, v, m, b, false⟩ = true) ↔
      Volksrechte.volksabstimmungUrteil .salzburg { landtagsmitglieder := m, abgeordnete := v, landtagBeschliesst := b }
        ≠ .nichtErreicht := by
  rw [nur_litc]
  unfold Volksrechte.volksabstimmungUrteil Volksrechte.pruefe
  by_cases hb : b = true <;> by_cases h : m < 2 * v <;>
    simp [Volksrechte.volksabstimmung, Volksrechte.erreicht, List.find?, hb, h, Tabelle.zelle]

/-- Grenzfälle bei 36 Abgeordneten: Teiländerung braucht 12 (nicht 11), die Mehrheit 19 (nicht 18); vor dem 1. September 2008 `none`. -/
theorem ausschreibung_grenzen_sbg :
    ausschreibungspflicht ⟨2027, 1, 4⟩ ⟨false, true, 12, 36, false, false⟩ = some true ∧
    ausschreibungspflicht ⟨2027, 1, 4⟩ ⟨false, true, 11, 36, false, false⟩ = some false ∧
    ausschreibungspflicht ⟨2027, 1, 4⟩ ⟨false, false, 19, 36, false, false⟩ = some true ∧
    ausschreibungspflicht ⟨2027, 1, 4⟩ ⟨false, false, 18, 36, false, false⟩ = some false ∧
    ausschreibungspflicht ⟨2008, 8, 31⟩ ⟨true, false, 0, 36, false, false⟩ = none ∧
    ausschreibungspflicht ⟨2008, 9, 1⟩ ⟨true, false, 0, 36, false, false⟩ = some true ∧
    ausschreibungspflicht ⟨2027, 1, 4⟩ ⟨false, false, 37, 36, false, false⟩ = none := by
  decide +kernel

/-! ## Einsicht (§ 7 Abs 5) -/

/-- § 7 Abs 5 Satz 3: zehn Tage mit je wenigstens vier Stunden Einsicht. `stunden`: Stunden je Tag, an dem Einsicht möglich war. Satz 2 verlangt die Auflage nur, wenn die Länge des Gesetzesantrages einen
    Anschlag nicht zulässt; ob das so ist, prüft die Funktion nicht. -/
def einsichtReicht (stunden : List Nat) : Bool :=
  decide (10 ≤ (stunden.filter (fun h => decide (4 ≤ h))).length)

/-- Zehn Tage zu vier Stunden reichen; neun Tage oder ein Tag mit nur drei Stunden unter zehn nicht. -/
theorem einsicht_grenzen :
    einsichtReicht (List.replicate 10 4) = true ∧ einsichtReicht (List.replicate 9 24) = false ∧
    einsichtReicht (3 :: List.replicate 9 4) = false := by
  decide

/-! ## Stimmzettel (§§ 11, 12) -/

/-- § 11 Abs 1: Maße in Millimetern. Im genannten Bereich `ja`, außerhalb `offen`, weil das Gesetz „ungefähr“ sagt. -/
def formatPasst (laengeMm breiteMm : Nat) : Wertung :=
  if 95 ≤ laengeMm ∧ laengeMm ≤ 105 ∧ 65 ≤ breiteMm ∧ breiteMm ≤ 75 then .ja else .offen

/-- Grenzen des Formats: 95 × 65 mm und 105 × 75 mm passen, 106 mm Länge ist offen. -/
theorem format_grenzen :
    formatPasst 95 65 = .ja ∧ formatPasst 105 75 = .ja ∧ formatPasst 106 70 = .offen ∧ formatPasst 100 64 = .offen := by
  decide

/-- Ein einzelner Stimmzettel. -/
structure Zettel where
  amtlich : Bool
  /-- § 12 Abs 1 lit b: durch Abreißen so beeinträchtigt, dass der Wille nicht mehr unzweideutig zu sehen ist. -/
  abgerissenUnklar : Bool
  jaAngezeichnet : Bool
  neinAngezeichnet : Bool
  /-- § 12 Abs 1 lit c, Abs 4: Worte, Zeichen oder Streichungen, die den Willen zweideutig machen. -/
  zweideutig : Bool

/-- Ausgang eines einzelnen Zettels. -/
inductive Stimme where
  | ja
  | nein
  | ungueltig
  deriving DecidableEq, Repr

/-- § 11 Abs 4 und § 12 Abs 1 und 3: der amtliche, ganze Zettel mit genau einer Bezeichnung und ohne Zweideutigkeit. -/
def lies (z : Zettel) : Stimme :=
  if !z.amtlich || z.abgerissenUnklar || z.zweideutig then .ungueltig
  else match z.jaAngezeichnet, z.neinAngezeichnet with
    | true, false => .ja
    | false, true => .nein
    | _, _ => .ungueltig

/-- Ein Zettel zählt nur dann als ‚ja‘, wenn er amtlich ist, nicht unklar abgerissen, nicht zweideutig und genau ‚ja‘ angezeichnet ist. -/
theorem lies_ja_gdw (z : Zettel) :
    lies z = .ja ↔ z.amtlich = true ∧ z.abgerissenUnklar = false ∧ z.zweideutig = false ∧ z.jaAngezeichnet = true ∧
      z.neinAngezeichnet = false := by
  obtain ⟨a, b, c, d, e⟩ := z
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> decide

/-- Beide, keine, nicht amtlich: ungültig; genau ‚nein‘: nein. -/
example : lies ⟨true, false, true, true, false⟩ = .ungueltig ∧ lies ⟨true, false, false, false, false⟩ = .ungueltig ∧
    lies ⟨false, false, true, false, false⟩ = .ungueltig ∧ lies ⟨true, false, false, true, false⟩ = .nein ∧
    lies ⟨true, true, true, false, false⟩ = .ungueltig := by
  decide

/-- Ein Zettel im Kuvert: ein gültiges ‚ja‘ oder ‚nein‘, ein ungültiger ohne Zweifel (etwa leer oder beeinträchtigt, § 11 Abs 5) oder ein
    ungültiger, dessen Bezeichnung Zweifel weckt. -/
inductive Imkuvert where
  | ja
  | nein
  | ungueltigOhneZweifel
  | ungueltigMitZweifel
  deriving DecidableEq, Repr

/-- Ausgang eines Kuverts. `offenJa`/`offenNein`: ob das Kuvert zählt, lässt der Text offen. -/
inductive Kuvert where
  | ja
  | nein
  | ungueltig
  | offenJa
  | offenNein
  deriving DecidableEq, Repr

/-- § 11 Abs 5 und § 12 Abs 2 und 3: das Kuvert mit den Zetteln `l` (leer: ein ungültiger Stimmzettel). -/
def kuvert (l : List Imkuvert) : Kuvert :=
  if l.contains .ja && l.contains .nein then .ungueltig
  else if l.contains .ja then (if l.contains .ungueltigMitZweifel then .offenJa else .ja)
  else if l.contains .nein then (if l.contains .ungueltigMitZweifel then .offenNein else .nein)
  else .ungueltig

/-- § 12 Abs 2: Liegen ‚ja‘ und ‚nein‘ im Kuvert, zählt es als ungültig. -/
theorem kuvert_ja_nein_ungueltig (l : List Imkuvert) (hj : Imkuvert.ja ∈ l) (hn : Imkuvert.nein ∈ l) :
    kuvert l = .ungueltig := by
  simp [kuvert, hj, hn]

/-- § 12 Abs 2 am Beispiel. -/
example : kuvert [.ja, .ungueltigOhneZweifel, .nein] = .ungueltig := by decide

/-- Der Ausgang hängt nur davon ab, welche Arten von Zetteln im Kuvert liegen, nicht von Reihenfolge und Anzahl. -/
theorem kuvert_reihenfolge (a b : List Imkuvert) (h : ∀ z, z ∈ a ↔ z ∈ b) : kuvert a = kuvert b := by
  have hc : ∀ z, a.contains z = b.contains z := by
    intro z
    rw [Bool.eq_iff_iff]
    simp [h z]
  simp only [kuvert, hc]

/-- Vertauschen und Verdoppeln ändert nichts. -/
example : kuvert [.ungueltigOhneZweifel, .ja, .ja] = kuvert [.ja, .ungueltigOhneZweifel] :=
  kuvert_reihenfolge _ _ (by intro z; cases z <;> decide)

/-- Leeres Kuvert und lauter ungültige Zettel: ungültig; ein gültiger neben einem leeren zählt; neben einem zweifelhaften ist er offen. -/
theorem kuvert_zweifel_offen :
    kuvert [] = .ungueltig ∧ kuvert [.ungueltigOhneZweifel, .ungueltigMitZweifel] = .ungueltig ∧
    kuvert [.ja, .ungueltigOhneZweifel] = .ja ∧ kuvert [.nein, .nein] = .nein ∧
    kuvert [.ja, .ungueltigMitZweifel] = .offenJa ∧ kuvert [.nein, .ungueltigMitZweifel] = .offenNein := by
  decide

/-! ## Zählung (§§ 14, 15) -/

/-- Die Summen einer Zählstelle; offene Kuverts werden getrennt geführt. -/
structure Summen where
  ja : Nat
  nein : Nat
  ungueltig : Nat
  offenJa : Nat
  offenNein : Nat
  deriving DecidableEq, Repr

/-- § 14 Abs 1 bis 3: Zusammenfassen zweier Zählstellen. -/
def Summen.plus (x y : Summen) : Summen :=
  ⟨x.ja + y.ja, x.nein + y.nein, x.ungueltig + y.ungueltig, x.offenJa + y.offenJa, x.offenNein + y.offenNein⟩

/-- Die Summen der leeren Zählstelle. -/
def Summen.leer : Summen := ⟨0, 0, 0, 0, 0⟩

/-- Ein Kuvert als Summe. -/
def Summen.von : Kuvert → Summen
  | .ja => ⟨1, 0, 0, 0, 0⟩
  | .nein => ⟨0, 1, 0, 0, 0⟩
  | .ungueltig => ⟨0, 0, 1, 0, 0⟩
  | .offenJa => ⟨0, 0, 0, 1, 0⟩
  | .offenNein => ⟨0, 0, 0, 0, 1⟩

/-- Die Zählung der Kuverts einer Zählstelle. -/
def zaehle : List Kuvert → Summen
  | [] => Summen.leer
  | k :: l => (Summen.von k).plus (zaehle l)

/-- § 14 Abs 1 lit b: abgegebene gültige und ungültige Stimmen (offene Kuverts mitgezählt). -/
def Summen.abgegeben (s : Summen) : Nat := s.ja + s.nein + s.ungueltig + s.offenJa + s.offenNein

/-- Jedes Kuvert zählt in der Summe genau einmal. -/
theorem zaehle_abgegeben (l : List Kuvert) : (zaehle l).abgegeben = l.length := by
  induction l with
  | nil => rfl
  | cons k l ih =>
    cases k <;> simp only [zaehle, Summen.von, Summen.plus, Summen.abgegeben, List.length_cons] at ih ⊢ <;> omega

/-- § 14 Abs 1 bis 3: Sprengel, Gemeinde, Bezirk, Land ergeben dieselben Summen wie eine einzige Zählung. -/
theorem zaehle_append (a b : List Kuvert) : zaehle (a ++ b) = (zaehle a).plus (zaehle b) := by
  induction a with
  | nil => simp [zaehle, Summen.leer, Summen.plus]
  | cons k a ih =>
    rw [List.cons_append, zaehle, ih, zaehle]
    simp only [Summen.plus, Summen.mk.injEq]
    omega

/-- Beispiel: zwei Sprengel, zusammengefasst. -/
example : zaehle ([.ja, .nein] ++ [.ja, .ungueltig, .offenJa]) = ⟨2, 1, 1, 1, 0⟩ ∧
    (zaehle [.ja, .nein, .ja, .ungueltig, .offenJa]).abgegeben = 5 := by
  decide

/-! ## Ergebnis und Wirkung (§ 17) -/

/-- § 17 Abs 1 und 2: die Frage wird überwiegend bejaht (Annahme 1). Offene Kuverts zählen nur, wenn sie nichts ändern. -/
def bejaht (s : Summen) : Wertung :=
  if s.nein + s.offenNein < s.ja then .ja
  else if s.ja + s.offenJa ≤ s.nein then .nein
  else .offen

/-- Ist das Ergebnis `ja` oder `nein`, so bleibt es, gleich welche der offenen Kuverts mitgezählt werden. -/
theorem bejaht_robust (s : Summen) (j n : Nat) (hj : j ≤ s.offenJa) (hn : n ≤ s.offenNein) :
    (bejaht s = .ja → s.nein + n < s.ja + j) ∧ (bejaht s = .nein → s.ja + j ≤ s.nein + n) := by
  unfold bejaht
  by_cases h1 : s.nein + s.offenNein < s.ja
  · simp [h1]; omega
  · by_cases h2 : s.ja + s.offenJa ≤ s.nein
    · simp [h1, h2]; omega
    · simp [h1, h2]

/-- Beispiele: Ein Vorsprung trägt offene Gegenstimmen; ohne Vorsprung ist offen; sicher nein bei Rückstand. -/
example : bejaht ⟨10, 8, 0, 0, 1⟩ = .ja ∧ bejaht ⟨10, 9, 0, 0, 1⟩ = .offen ∧ bejaht ⟨9, 10, 0, 1, 0⟩ = .nein ∧
    bejaht ⟨10, 10, 3, 1, 0⟩ = .offen := by
  decide

/-- Folge der Volksabstimmung. -/
inductive Folge where
  /-- § 17 Abs 1: Der Landeshauptmann veranlasst die Kundmachung. -/
  | kundmachung
  /-- § 17 Abs 1: Die Kundmachung unterbleibt, Bericht an den Landtag. -/
  | keineKundmachung
  /-- § 17 Abs 2: Die Landesregierung leitet den Gesetzesantrag als Gesetzesvorlage zu. -/
  | gesetzesvorlage
  /-- § 17 Abs 2: Bericht an den Landtag über Volksbegehren und Abstimmung. -/
  | berichtVolksbegehren
  /-- Die offenen Kuverts entscheiden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 17 Abs 1 und 2 am Abstimmungstag; `none` vor dem 1. September 2008. -/
def wirkung (abstimmungstag : Datum) (art : Art) (s : Summen) : Option Folge :=
  if Datum.le geltungsbeginn abstimmungstag then
    some (match art, bejaht s with
      | .gesetzesbeschluss, .ja => .kundmachung
      | .gesetzesbeschluss, .nein => .keineKundmachung
      | .volksbegehren, .ja => .gesetzesvorlage
      | .volksbegehren, .nein => .berichtVolksbegehren
      | _, .offen => .offen)
  else none

/-- § 17 Abs 3: Bei einem Volksbegehren, das keinen Gesetzentwurf, sondern nur eine genaue Darstellung enthält (§ 18 Abs 2), hat der
    bevollmächtigte Vertreter Gelegenheit zur Stellungnahme, wenn die Gesetzesvorlage erstellt wird. -/
def stellungnahmeGelegenheit (f : Folge) (nurDarstellung : Bool) : Bool :=
  decide (f = .gesetzesvorlage) && nurDarstellung

/-- Beispiele: die vier Folgen, Stichtag und die Stellungnahme nur bei Vorlage aus einer Darstellung. -/
theorem wirkung_beispiele_sbg :
    wirkung ⟨2027, 6, 6⟩ .gesetzesbeschluss ⟨2, 1, 0, 0, 0⟩ = some .kundmachung ∧
    wirkung ⟨2027, 6, 6⟩ .gesetzesbeschluss ⟨1, 2, 0, 0, 0⟩ = some .keineKundmachung ∧
    wirkung ⟨2027, 6, 6⟩ .volksbegehren ⟨2, 1, 0, 0, 0⟩ = some .gesetzesvorlage ∧
    wirkung ⟨2027, 6, 6⟩ .volksbegehren ⟨1, 2, 0, 0, 0⟩ = some .berichtVolksbegehren ∧
    wirkung ⟨2027, 6, 6⟩ .volksbegehren ⟨2, 2, 0, 1, 0⟩ = some .offen ∧
    wirkung ⟨2008, 8, 31⟩ .volksbegehren ⟨2, 1, 0, 0, 0⟩ = none ∧
    stellungnahmeGelegenheit .gesetzesvorlage true = true ∧ stellungnahmeGelegenheit .gesetzesvorlage false = false ∧
    stellungnahmeGelegenheit .berichtVolksbegehren true = false := by
  decide +kernel

/-- § 17 Abs 1 bei Gleichstand: keine Kundmachung, wie nach Art 5 Abs 4 L-VG in der Verfassungstabelle. -/
theorem gleichstand_keine_kundmachung (n u : Nat) :
    bejaht ⟨n, n, u, 0, 0⟩ = .nein ∧
    wirkung ⟨2027, 6, 6⟩ .gesetzesbeschluss ⟨n, n, u, 0, 0⟩ = some .keineKundmachung ∧
    Volksrechte.abstimmungsfolge .salzburg { stimmberechtigte := 0, teilgenommen := 0, dafuer := n, dagegen := n }
      = .abgelehnt := by
  have hb : bejaht ⟨n, n, u, 0, 0⟩ = .nein := by simp [bejaht, Nat.lt_irrefl n]
  refine ⟨hb, ?_, ?_⟩
  · have hd : Datum.le geltungsbeginn ⟨2027, 6, 6⟩ = true := by decide
    simp [wirkung, hd, hb]
  · simp [Volksrechte.abstimmungsfolge, Volksrechte.abstimmungsregel, Tabelle.zelle, Nat.lt_irrefl n]

/-- Ohne offene Kuverts führt § 17 Abs 1 genau zur Abstimmungsregel der Verfassungstabelle. -/
theorem wie_abstimmungsregel (j n u : Nat) :
    bejaht ⟨j, n, u, 0, 0⟩ = .ja ↔
      Volksrechte.abstimmungsfolge .salzburg { stimmberechtigte := 0, teilgenommen := 0, dafuer := j, dagegen := n }
        = .angenommen := by
  by_cases h1 : n < j
  · simp [bejaht, Volksrechte.abstimmungsfolge, Volksrechte.abstimmungsregel, Tabelle.zelle, h1]
  · have h3 : j ≤ n := by omega
    simp [bejaht, Volksrechte.abstimmungsfolge, Volksrechte.abstimmungsregel, Tabelle.zelle, h1, h3]

/-- Eine einzige ja-Stimme mehr genügt, ohne Mindestbeteiligung. -/
example : bejaht ⟨1, 0, 1000, 0, 0⟩ = .ja ∧ wirkung ⟨2027, 6, 6⟩ .gesetzesbeschluss ⟨1, 0, 1000, 0, 0⟩ = some .kundmachung := by
  decide +kernel

/-! ## Einspruch (§ 16 Abs 2, § 20) -/

/-- Wer den Einspruch erhebt. -/
inductive Einspruchsfuehrer where
  | landtagspartei
  | bevollmaechtigterVertreter
  | sonstige
  deriving DecidableEq, Repr

/-- § 16 Abs 2 Satz 1: bei einem Gesetzesbeschluss die im Landtag vertretenen Parteien, bei einem Volksbegehren der bevollmächtigte
    Vertreter. -/
def einspruchsberechtigt : Art → Einspruchsfuehrer → Bool
  | .gesetzesbeschluss, .landtagspartei => true
  | .volksbegehren, .bevollmaechtigterVertreter => true
  | _, _ => false

/-- § 16 Abs 2 Satz 3: Beginn der Frist: Anschlag an der Amtstafel oder Zustellung des Bescheids. -/
def fristBeginn (art : Art) (anschlag zustellung : Datum) : Datum :=
  match art with
  | .gesetzesbeschluss => anschlag
  | .volksbegehren => zustellung

/-- Tag, an dem § 33 Abs 2 AVG ein Fristende weiterrücken lässt: Samstag, Sonntag, Feiertag, Karfreitag und seit dem 1. März 2013 auch der
    24. Dezember. -/
def freiNachAvg (t : Nat) : Bool :=
  let d := Datum.ofTag t
  decide (5 ≤ Datum.wochentag d) || ARG.Feiertage.istFeiertag d || Fristende.istKarfreitag t
    || (Fristende.istHeiligerAbend t && Datum.le ⟨2013, 3, 1⟩ d)

/-- Fristende, zu dem § 20 Abs 1 schweigt, § 33 Abs 2 AVG aber eine Verschiebung anordnete: frei nach AVG, aber weder Sonntag noch Feiertag. -/
def verschiebbar (ende : Datum) : Bool :=
  freiNachAvg ende.toTag && Datum.wochentag ende != 6 && !ARG.Feiertage.istFeiertag ende

/-- § 16 Abs 2 und § 20: ist der Einspruch, der am Tag `einlangen` bei der Behörde ist, rechtzeitig? § 20 Abs 2 rechnet den Postlauf ein, es
    zählt also das Einlangen. Ende an einem Samstag, Karfreitag oder 24. Dezember, der kein Sonntag oder Feiertag ist: bis zum nächsten nach
    § 33 Abs 2 AVG nicht freien Tag `offen` (Annahme 4). `none`, wenn die Frist vor dem 1. September 2008 beginnt oder das Einlangen vor ihrem
    Beginn liegt. Berührt die Frist die Zeit vom 22. März bis 30. April 2020, ist die Antwort offen (COVID-19-Hemmung nicht geprüft). -/
def einspruchRechtzeitig (art : Art) (anschlag zustellung einlangen : Datum) : Option Wertung :=
  let beginn := fristBeginn art anschlag zustellung
  let ende := beginn.plusTage 14
  if !Datum.le geltungsbeginn beginn || Datum.lt einlangen beginn then none
  else if GrundverkehrFrist.beruehrt2020 beginn ende then some .offen
  else if verschiebbar ende then
    some ((Fristende.Ende.aus ende.toTag (Fristende.verschiebeP freiNachAvg AVG.Fristen.maxVerschiebung ende.toTag)).rechtzeitig einlangen.toTag)
  else some (if Datum.le einlangen ende then .ja else .nein)

/-- Grenzen: Zustellung Mittwoch, 16. Juni 2027: letzter Tag 30. Juni. Beim Gesetzesbeschluss zählt der Anschlag, nicht die Zustellung.
    Ende am Sonntag (Anschlag 13. Juni 2027, Ende 27. Juni) wird nicht verschoben; Ende am Samstag (12. Juni, Ende 26. Juni) ist am Montag
    offen und am Dienstag verspätet. Ende Samstag, 25. Dezember 2027 (Feiertag): nicht verschoben, am 27. Dezember verspätet. Ende Freitag,
    24. Dezember 2027: am 27. Dezember offen, am 28. verspätet; ebenso Karfreitag, 26. März 2027, am 29. März (Ostermontag) und 30. März offen,
    am 31. März verspätet. Ende 24. Dezember 2010 (vor März 2013 kein freier Tag nach AVG): am 27. verspätet. Ein Einlangen vor Fristbeginn gibt
    `none`. -/
theorem einspruch_grenzen_sbg :
    einspruchRechtzeitig .volksbegehren ⟨2027, 6, 1⟩ ⟨2027, 6, 16⟩ ⟨2027, 6, 30⟩ = some .ja ∧
    einspruchRechtzeitig .volksbegehren ⟨2027, 6, 1⟩ ⟨2027, 6, 16⟩ ⟨2027, 7, 1⟩ = some .nein ∧
    einspruchRechtzeitig .gesetzesbeschluss ⟨2027, 6, 1⟩ ⟨2027, 6, 16⟩ ⟨2027, 6, 30⟩ = some .nein ∧
    einspruchRechtzeitig .gesetzesbeschluss ⟨2027, 6, 13⟩ ⟨2027, 6, 13⟩ ⟨2027, 6, 28⟩ = some .nein ∧
    einspruchRechtzeitig .gesetzesbeschluss ⟨2027, 6, 12⟩ ⟨2027, 6, 12⟩ ⟨2027, 6, 26⟩ = some .ja ∧
    einspruchRechtzeitig .gesetzesbeschluss ⟨2027, 6, 12⟩ ⟨2027, 6, 12⟩ ⟨2027, 6, 28⟩ = some .offen ∧
    einspruchRechtzeitig .gesetzesbeschluss ⟨2027, 6, 12⟩ ⟨2027, 6, 12⟩ ⟨2027, 6, 29⟩ = some .nein ∧
    einspruchRechtzeitig .gesetzesbeschluss ⟨2027, 12, 11⟩ ⟨2027, 12, 11⟩ ⟨2027, 12, 27⟩ = some .nein ∧
    einspruchRechtzeitig .gesetzesbeschluss ⟨2027, 12, 11⟩ ⟨2027, 12, 11⟩ ⟨2027, 12, 28⟩ = some .nein ∧
    einspruchRechtzeitig .gesetzesbeschluss ⟨2008, 8, 31⟩ ⟨2008, 8, 31⟩ ⟨2008, 9, 1⟩ = none ∧
    einspruchRechtzeitig .gesetzesbeschluss ⟨2020, 3, 16⟩ ⟨2020, 3, 16⟩ ⟨2020, 5, 4⟩ = some .offen ∧
    einspruchRechtzeitig .gesetzesbeschluss ⟨2027, 12, 10⟩ ⟨2027, 12, 10⟩ ⟨2027, 12, 24⟩ = some .ja ∧
    einspruchRechtzeitig .gesetzesbeschluss ⟨2027, 12, 10⟩ ⟨2027, 12, 10⟩ ⟨2027, 12, 27⟩ = some .offen ∧
    einspruchRechtzeitig .gesetzesbeschluss ⟨2027, 12, 10⟩ ⟨2027, 12, 10⟩ ⟨2027, 12, 28⟩ = some .nein ∧
    einspruchRechtzeitig .gesetzesbeschluss ⟨2027, 3, 12⟩ ⟨2027, 3, 12⟩ ⟨2027, 3, 26⟩ = some .ja ∧
    einspruchRechtzeitig .gesetzesbeschluss ⟨2027, 3, 12⟩ ⟨2027, 3, 12⟩ ⟨2027, 3, 30⟩ = some .offen ∧
    einspruchRechtzeitig .gesetzesbeschluss ⟨2027, 3, 12⟩ ⟨2027, 3, 12⟩ ⟨2027, 3, 31⟩ = some .nein ∧
    einspruchRechtzeitig .gesetzesbeschluss ⟨2010, 12, 10⟩ ⟨2010, 12, 10⟩ ⟨2010, 12, 27⟩ = some .nein ∧
    einspruchRechtzeitig .gesetzesbeschluss ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ = some .ja ∧
    einspruchRechtzeitig .gesetzesbeschluss ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ ⟨2027, 5, 31⟩ = none ∧
    einspruchsberechtigt .gesetzesbeschluss .landtagspartei = true ∧
    einspruchsberechtigt .gesetzesbeschluss .bevollmaechtigterVertreter = false ∧
    einspruchsberechtigt .volksbegehren .bevollmaechtigterVertreter = true ∧
    einspruchsberechtigt .volksbegehren .sonstige = false := by
  decide +kernel

/-- Beginnt die Frist am 1. September 2008, gibt es eine Antwort. -/
example : einspruchRechtzeitig .gesetzesbeschluss ⟨2008, 9, 1⟩ ⟨2008, 9, 1⟩ ⟨2008, 9, 1⟩ = some .ja := by decide +kernel

end AustrianLawLean.SbgVAVbG.Volksabstimmung
