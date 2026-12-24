import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.LandesProstitution.Gemeinsam

/-!
# Oö. Sexualdienstleistungsgesetz – Oö. SDLG (Querschnitt: Verbote, Bordellbewilligung, Abstand, Strafen)

Fassung: RIS, Landesrecht konsolidiert Oberösterreich, „Fassung vom 23.12.2026“; Gesetzesnummer 20000696;
StF LGBl. Nr. 80/2012, Änderungen LGBl. Nr. 4/2013, 90/2013, 27/2018 (letzte). Abgefragt am 23. Dezember 2026.
Dokumentnummern: § 1 LOO40012544, § 2 LOO40018704, § 3 LOO40018705, § 4 LOO40012547, § 5 LOO40018706,
§ 6 LOO40018707, § 7 LOO40018708, § 8 LOO40018709, § 9 LOO40018710, § 10 LOO40012553, § 11 LOO40018711,
§ 17 LOO40018712, § 19 LOO40012562. Die Übergangsbestimmungen des § 19 Abs 4 bis 6 sind nicht modelliert (siehe unten).

Modelliert sind das Mindestalter des § 3 Abs 1 Z 1, der Abstand nach § 6 Abs 1 Z 1 je Einrichtung, die Geldstrafen des § 17 Abs 3 und 4 und die Verlässlichkeit nach § 5 Abs 2 (als Lesart). Die Bewilligungspflicht des § 4 Abs 1 geht nur als Tatbestand der Strafe ein.

§ 3 Abs 1 Z 1 Oö. SDLG: „Die Sexualdienstleistung darf von Personen nicht angebahnt oder ausgeübt werden, […] die das 18. Lebensjahr
noch nicht vollendet haben;“

§ 3 Abs 3 Z 1 Oö. SDLG: „Verboten sind: 1. die Anbahnung der Sexualdienstleistung außerhalb behördlich bewilligter Bordelle;“

§ 4 Abs 1 Oö. SDLG: „Ein Bordell darf nur mit Bewilligung der Gemeinde betrieben werden (Bordellbewilligung).“

§ 6 Abs 1 Z 1 Oö. SDLG: „sich im Umkreis von 150 m um den beantragten Standort keine der folgenden Einrichtungen befindet:
Kindergärten; Schulen; Kinder-, Jugend- und Schülerheime; Kinderbetreuungseinrichtungen; Jugendzentren; öffentliche
Spielplätze; Sportstätten; Gebäude, die religiösen Zwecken gewidmet sind; Amtsgebäude. Von diesem Schutzbereich ausgenommen
ist der Fall, dass sich zwischen Schutzobjekt und dem Standort des Bordellbetriebs eine Abgrenzung befindet, die innerhalb
des Schutzbereichs keine direkten Verbindungswege und keine Sichtverbindung zum Schutzobjekt ermöglicht, wie insbesondere
eine Bahntrasse oder eine Einfriedungsmauer;“

§ 17 Abs 1 Z 1 Oö. SDLG: „Eine Verwaltungsübertretung begeht, wer 1. ein Bordell ohne Bewilligung betreibt;“

§ 17 Abs 3 Oö. SDLG: „Verwaltungsübertretungen gemäß Abs. 1 Z 1 und 2 sind mit Geldstrafe bis 10.000 Euro oder mit
Freiheitsstrafe bis zu vier Wochen, im Wiederholungsfall mit Geldstrafe bis 20.000 Euro oder mit Freiheitsstrafe bis zu
sechs Wochen zu bestrafen.“

§ 17 Abs 4 Oö. SDLG: „Verwaltungsübertretungen gemäß Abs. 1 Z 3 bis 9 sind mit Geldstrafe bis 5.000 Euro oder mit
Freiheitsstrafe bis zu zwei Wochen, im Wiederholungsfall mit Geldstrafe bis 10.000 Euro oder mit Freiheitsstrafe bis zu
vier Wochen zu bestrafen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* LVwG Oberösterreich, LVwG-850015/4/BMa/AK, 11. 3. 2014 (Rechtssatz, `ECLI:AT:LVWGOB:2014:LVwG.850015.4.BMa.AK`, Schlagwort ‚Abgrenzung: konventionelle Massage –
  Sexualdienstleistung‘): »Die Ausübung von Prostitution im Rahmen der erteilten Gewerbeberechtigung gemäß § 94 Z 48 GewO 1994
  ist als schwerwiegender Verstoß gegen die Wahrung des Ansehens des Berufsstandes der gewerblichen Masseure zu werten, ist doch
  Prostitution i.S. des Oö. Sexualdienstleistungsgesetzes nicht vom Umfang der erteilten Gewerbeberechtigung erfasst …«
  Der Satz betrifft die Gewerberechtsfolge und wird im Modell nicht angewandt.
* VfGH und VwGH: Suche nach ‚Prostitution‘ und ‚Sexualdienstleistung‘ in der Judikatur des RIS ergab für dieses Gesetz keine
  Entscheidung zu den hier modellierten Paragraphen (Suchstand 23. 12. 2026; Treffer mit Oberösterreich betreffen andere Fragen).
  Eine Suche nach der Wortfolge ‚Umkreis von 150 m‘ ist nicht durchgeführt; eine Entscheidung zur Grenze 150 Meter ist nicht bekannt.

## Geltungsbeginn

* Das Gesetz tritt nach § 19 Abs 1 „mit Ablauf des Tages seiner Kundmachung im Landesgesetzblatt für Oberösterreich in Kraft“.
  Im RIS stehen §§ 4 und 19 mit Fassungsbeginn 29. September 2012, §§ 2, 3, 5, 6 und 17 in der Fassung LGBl. Nr. 27/2018 mit
  Fassungsbeginn 30. März 2018. Die Fassungen davor sind nicht gelesen.
* Die Funktionen mit Stichtag (`mindestalterVerbotAb`, `abstandAb`, `geldstrafeAb`, `verlaesslichkeitAb`) geben vor dem 30. März 2018
  `none`; die Funktionen ohne Stichtag rechnen die Fassung ab diesem Tag.
* Die Übergangsbestimmungen des § 19 Abs 5 und 6 (Bordelle, die beim Inkrafttreten bestehen) sind nicht gerechnet, siehe
  ‚Nicht modelliert‘.

## Befunde

* **Der Abstand ist eine Grenze, und genau an ihr bleibt die Frage offen:** Eine Einrichtung in mehr als 150 Metern schließt den
  Standort nicht aus, eine in weniger als 150 Metern schon (`oo_abstand_150_grenze`). Ob genau 150 Meter noch im Umkreis liegen,
  sagt der Text nicht; das Modell führt die Lesart als Eingabe (`offen`, wenn sie nicht entschieden ist).
* **Abgrenzung hebt den Schutz für dieses eine Schutzobjekt auf, unabhängig vom Abstand:** Liegt eine Bahntrasse oder Einfriedungsmauer dazwischen (ohne Verbindungswege und Sichtverbindung), reicht
  auch ein Abstand unter 150 Metern (`oo_abgrenzung_hebt_schutz`). Die Abgrenzung ist eine Tatsache der Eingabe.
* **Mindestalter ist ein Verbot:** Wer das 18. Lebensjahr nicht vollendet hat, darf die Sexualdienstleistung
  nicht anbahnen oder ausüben (§ 3 Abs 1 Z 1). Die Rechnung über das Geburtsdatum liegt in `LandesProstitution.Gemeinsam.unter18`.
* **Wiederholung verdoppelt den Geldstrafenhöchstbetrag, bei Bordellen ohne Bewilligung wie bei den übrigen Verstößen** (§ 17 Abs 3 und 4;
  `oo_wiederholung_verdoppelt`). Was der Text unter „Wiederholungsfall“ versteht, sagt er nicht; das Modell nimmt es als Eingabe.
  Die Höchstbeträge sind in Cent angegeben (10.000 Euro = 1 000 000 Cent).
* **Die Verlässlichkeit ist nur bei den genannten Fällen geklärt:** Die Fälle in § 5 Abs 2 Z 1 bis 3 nennt der Text mit
  „insbesondere“. Das Modell nimmt sie als hinreichend für „nicht verlässlich“ (`nein`) und sonst als `offen` (Lesart).

## Nicht modelliert

* § 17 Abs 3 und 4 Freiheitsstrafe (vier beziehungsweise sechs Wochen, zwei beziehungsweise vier Wochen): nicht modelliert, nur die Geldstrafe ist gerechnet.
* § 19 Abs 4: Berechtigungen nach dem Oö. Polizeistrafgesetz gelten bis höchstens 18 Monate nach Inkrafttreten; für ein bestehendes Bordell ist § 6 Abs 1 Z 1 bei der Erteilung nicht erforderlich. Nicht modelliert.
* § 11 Abs 2 Z 4 letzter Satz: nachträglich entstandene Einrichtungen sind kein Schließungsgrund. Nicht modelliert.
* § 3 Abs 1 Z 2 bis 4 (pflegschaftsbehördliche Bedenken, Gesundheitsbuch, Tuberkulose-Reihenuntersuchung): Tatsachen, die nicht
  als Rechnung geführt werden; sie gehen in die Eingaben der Bewilligung ein, ohne Modell.
* § 3 Abs 2 bis 4 im Übrigen (Mitführen des Gesundheitsbuchs, Überlassung von Räumen, Bewerbungsverbote, Verordnung über
  Nutzung nach Abs 4): nur die Strafbarkeit der Verbote in § 17 ist mit den Strafrahmen verbunden.
* § 5 Abs 1 Z 1 (Eigenberechtigung), Z 2 (Staatsangehörigkeit und Aufenthaltstitel), Abs 3 und 4 (juristische Personen, Geschäftsführung): Eingaben.
* § 6 Abs 1 Z 2 bis 6 (Verordnungen der Gemeinde, Verkehr und Nachbarschaft, Gebäudenutzung, Sicherheit, Hygiene) und Abs 2
  (Verordnung der Landesregierung).
* § 7 bis § 11 (Verfahren, Verantwortung, Erlöschen, Mängelbehebung, Schließung), § 12 (Peep-Shows), § 13 (Hausbesuche),
  § 15 und § 16 (Überprüfung, Mitwirkung der Sicherheitsorgane), § 17 Abs 1 Z 3 bis 9 und Abs 2 (Versuch), Abs 5.
* § 18 (Verweisungen) und § 19 Abs 2 bis 6 (Außerkrafttreten des Oö. Polizeistrafgesetzes, Übergangsfristen für bestehende Bordelle
  mit drei und sechs Monaten): nicht gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 3 Abs 1 Z 1, § 5 Abs 2, § 6 Abs 1 Z 1, § 17 Abs 3 und 4 Oö. SDLG | ausgewiesene Sätze zu Abstand, Abgrenzung und Geldstrafe

namespace AustrianLawLean.OoeProstG.Querschnitt

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.LandesProstitution.Gemeinsam (unter18 abstandAusreichend)

/-- § 3 Abs 1 Z 1: Die Anbahnung und Ausübung ist für Personen verboten, die das 18. Lebensjahr noch nicht vollendet haben.
Eingaben: Geburtsdatum und Stichtag. `some true` = das Verbot greift, `none` = eine Zeitfolge, die es nicht gibt. -/
def mindestalterVerbot (geburt stichtag : Datum) : Option Bool :=
  unter18 geburt stichtag

/-- Die Fassung LGBl. Nr. 27/2018 (§§ 2, 3, 5, 6 und 17, Fassungsbeginn im RIS: 30. 3. 2018) gilt für den Stichtag.
Davor gibt es kein Ergebnis: die heutige Fassung ist für frühere Sachverhalte nicht geprüft (siehe Geltungsbeginn im Dateikopf). -/
def fassung2018Gilt (stichtag : Datum) : Bool :=
  AustrianLawLean.LandesProstitution.Gemeinsam.zeitfolge ⟨2018, 3, 30⟩ stichtag

/-- Mindestalter wie `mindestalterVerbot`, aber nur für Stichtage ab der Fassung 2018; sonst `none`. -/
def mindestalterVerbotAb (geburt stichtag : Datum) : Option Bool :=
  if fassung2018Gilt stichtag then mindestalterVerbot geburt stichtag else none

/-- Beispiel: ein Stichtag am 29. 3. 2018 gibt kein Ergebnis, am 30. 3. 2018 gilt die Fassung. -/
example : mindestalterVerbotAb ⟨2000, 1, 1⟩ ⟨2018, 3, 29⟩ = none := by decide
example : mindestalterVerbotAb ⟨2009, 3, 1⟩ ⟨2027, 2, 28⟩ = some true := by decide
example : mindestalterVerbotAb ⟨2009, 3, 1⟩ ⟨2027, 3, 1⟩ = some false := by decide

/-- § 6 Abs 1 Z 1: Abstand zu einer der genannten Einrichtungen von 150 Metern. Die Eingaben: die Lesart für genau 150 Meter
(`ja`: noch im Umkreis; `nein`: nicht im Umkreis; `offen`: der Text sagt es nicht), die Tatsache der Abgrenzung nach § 6 Abs 1 Z 1
(`true`: eine Abgrenzung, etwa Bahntrasse oder Einfriedungsmauer, die innerhalb des Schutzbereichs keine direkten
Verbindungswege und keine Sichtverbindung zum Schutzobjekt ermöglicht) und der Abstand zum betrachteten Schutzobjekt in Metern (`none`:
nicht angegeben). Gilt je Schutzobjekt: Ist für dieses eine Abgrenzung da, besteht der Schutzbereich für dieses Objekt nicht; sonst gilt der Abstand.
Der Standort ist erst zulässig, wenn jedes Schutzobjekt im Umkreis so abgegrenzt ist oder einen ausreichenden Abstand hat (ein Aufruf je Objekt). -/
def abstandOoe (lesart : Wertung) (abgegrenzt : Bool) (abstandMeter : Option Nat) : Wertung :=
  if abgegrenzt then .ja else abstandAusreichend 150 lesart abstandMeter

/-- Am Beispiel (ausgewiesen): 149 m `nein`, 151 m `ja`, genau 150 m folgt der Lesart, ohne Angabe `offen`. -/
theorem oo_abstand_150_grenze :
    abstandOoe .offen false (some 149) = .nein ∧ abstandOoe .offen false (some 151) = .ja ∧
    abstandOoe .offen false (some 150) = .offen ∧ abstandOoe .nein false (some 150) = .ja ∧
    abstandOoe .ja false (some 150) = .nein ∧ abstandOoe .offen false none = .offen := by
  decide

/-- Die Abgrenzung (ohne direkte Verbindungswege und ohne Sichtverbindung, § 6 Abs 1 Z 1) hebt den Schutz für dieses
Schutzobjekt auf, auch bei 10 Metern (ausgewiesen). -/
theorem oo_abgrenzung_hebt_schutz (lesart : Wertung) (m : Option Nat) :
    abstandOoe lesart true m = .ja := by
  simp [abstandOoe]

/-- Beispiel für die Abgrenzung: 10 Meter, aber durch eine Einfriedungsmauer getrennt, reicht der Abstand. -/
example : abstandOoe .offen true (some 10) = .ja := by decide

/-- Geldstrafe in Cent nach § 17 Abs 3 (Bordell oder Peep-Show ohne Bewilligung, Abs 1 Z 1 und 2) und § 17 Abs 4 (Z 3 bis 9).
Der Wiederholungsfall ist eine Eingabe; der Text nennt ihn nicht näher. -/
def geldstrafeHoechstCent (ohneBewilligung wiederholt : Bool) : Nat :=
  match ohneBewilligung, wiederholt with
  | true, false => 1000000
  | true, true => 2000000
  | false, false => 500000
  | false, true => 1000000

/-- Im Wiederholungsfall verdoppelt sich der Höchstbetrag der Geldstrafe, in beiden Gruppen der Tatbestände (ausgewiesen). -/
theorem oo_wiederholung_verdoppelt :
    geldstrafeHoechstCent true true = 2 * geldstrafeHoechstCent true false ∧
    geldstrafeHoechstCent false true = 2 * geldstrafeHoechstCent false false := by
  decide

/-- Beispiel: ein Bordell ohne Bewilligung, zum zweiten Mal bestraft, bis 20 000 Euro. -/
example : geldstrafeHoechstCent true true = 2000000 := by decide

/-- Beispiel: ein Verstoß nach § 17 Abs 1 Z 3 bis 9, erstmals: bis 5 000 Euro. -/
example : geldstrafeHoechstCent false false = 500000 := by decide

/-- § 5 Abs 2 (Verlässlichkeit): Ist einer der Fälle Z 1 bis 3 gegeben, ist die Verlässlichkeit ausgeschlossen (Lesart: der Text
sagt „insbesondere“); sonst bleibt sie `offen`. Eingaben sind die Tatsachen der drei Fälle
mit ihren Einschränkungen (Z 1: noch nicht getilgte Verurteilung; Z 2: schwerwiegender Verstoß; Z 3: innerhalb der im Gesetz
genannten Frist in der Insolvenzdatei). -/
def verlaesslichkeitOoe (z1Verurteilt z2Verstoss z3Konkurs : Bool) : Wertung :=
  if z1Verurteilt || z2Verstoss || z3Konkurs then .nein else .offen

/-- Ein Fall reicht: nicht verlässlich. -/
example : verlaesslichkeitOoe false true false = .nein := by decide

/-- Ohne Fall bleibt die Verlässlichkeit offen, sie wird nicht unterstellt. -/
example : verlaesslichkeitOoe false false false = .offen := by decide

/-- `abstandOoe` für einen Stichtag: vor der Fassung 2018 `none` (nicht geprüft). -/
def abstandAb (stichtag : Datum) (lesart : Wertung) (abgegrenzt : Bool) (abstandMeter : Option Nat) : Option Wertung :=
  if fassung2018Gilt stichtag then some (abstandOoe lesart abgegrenzt abstandMeter) else none

/-- `geldstrafeHoechstCent` für den Tag der Tat: vor der Fassung 2018 `none` (nicht geprüft). -/
def geldstrafeAb (tat : Datum) (ohneBewilligung wiederholt : Bool) : Option Nat :=
  if fassung2018Gilt tat then some (geldstrafeHoechstCent ohneBewilligung wiederholt) else none

/-- `verlaesslichkeitOoe` für einen Stichtag: vor der Fassung 2018 `none` (nicht geprüft). -/
def verlaesslichkeitAb (stichtag : Datum) (z1Verurteilt z2Verstoss z3Konkurs : Bool) : Option Wertung :=
  if fassung2018Gilt stichtag then some (verlaesslichkeitOoe z1Verurteilt z2Verstoss z3Konkurs) else none

/-- Beispiele an der Grenze der Fassung: am 29. März 2018 keine Antwort, am 30. März 2018 die Antwort der Fassung. -/
example : abstandAb ⟨2018, 3, 29⟩ .offen false (some 120) = none ∧
    abstandAb ⟨2018, 3, 30⟩ .offen false (some 120) = some .nein := by decide

example : geldstrafeAb ⟨2018, 3, 29⟩ true false = none ∧ geldstrafeAb ⟨2018, 3, 30⟩ true false = some 1000000 := by decide

example : verlaesslichkeitAb ⟨2018, 3, 29⟩ true false false = none ∧
    verlaesslichkeitAb ⟨2018, 3, 30⟩ true false false = some .nein := by decide

end AustrianLawLean.OoeProstG.Querschnitt
