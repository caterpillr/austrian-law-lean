import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.LandesProstitution.Gemeinsam
import AustrianLawLean.OoeProstG.Querschnitt

/-!
# Oö. Sexualdienstleistungsgesetz – Oö. SDLG (Verfahren: Erlöschen, Widerruf, Schließung, Überprüfung, Freiheitsstrafen, Übergang)

Fassung: RIS, Landesrecht konsolidiert Oberösterreich, „Fassung vom 25.12.2026“; Gesetzesnummer 20000696. Dokumentnummern:
§ 8 LOO40018709, § 10 LOO40012553, § 11 LOO40018711 (Fassung LGBl. Nr. 27/2018), § 15 LOO40012558, § 17 LOO40018712, § 19 LOO40012562.
Abgefragt am 25. Dezember 2026.

§ 8 Abs 2 Z 5 lit b Oö. SDLG: „unverzüglich die Beendigung der Ausübung der Sexualdienstleistung oder des Dienstverhältnisses, sofern es
sich nicht um eine vorübergehende Abwesenheit von bis zu zwei Wochen handelt;“

§ 10 Abs 1 Z 4 Oö. SDLG: „bei Nichtaufnahme des Bordellbetriebs innerhalb eines Jahres nach Eintritt der Rechtskraft des
Bewilligungsbescheids“

§ 10 Abs 1 Z 5 Oö. SDLG: „bei Unterbrechung des Bordellbetriebs für mehr als sechs Monate.“

§ 10 Abs 2 Oö. SDLG: „Die Bewilligung ist von der Gemeinde zu widerrufen, wenn die Voraussetzungen gemäß § 5 nicht mehr gegeben sind.“

§ 11 Abs 2 Oö. SDLG: „Die Gemeinde hat (Z 1 bis 3) bzw. kann (Z 4) die Schließung des gesamten Bordells mit Bescheid zu verfügen“

§ 11 Abs 2 Oö. SDLG: „Im § 6 Abs. 1 Z 1 genannte nachträglich entstandene Einrichtungen bilden keinen Schließungsgrund.“

§ 11 Abs 3 Oö. SDLG: „Über die Schließung des Bordells ist innerhalb von vier Wochen ein schriftlicher Bescheid zu erlassen. Wird diese
Frist nicht eingehalten, gelten die getroffenen Maßnahmen als aufgehoben.“

§ 15 Abs 2 Oö. SDLG: „Die Gemeinde hat Bordelle und Peep-Shows auf das Vorliegen der Voraussetzungen gemäß den §§ 5 und 6 in
regelmäßigen Abständen, mindestens jedoch alle zwei Jahre, beginnend mit dem Eintritt der Rechtskraft der Bewilligung, zu
überprüfen.“

§ 19 Abs 4 Oö. SDLG: „Bis zum Inkrafttreten dieses Landesgesetzes erworbene Berechtigungen, Bewilligungen oder Kenntnisnahmen durch die
Gemeinde nach dem Oö. Polizeistrafgesetz gelten im Rahmen ihres Umfangs und ihrer zeitlichen Befristung, längstens jedoch für die
Dauer von 18 Monaten nach Inkrafttreten dieses Landesgesetzes, als Berechtigungen oder Bewilligungen im Sinn dieses
Landesgesetzes.“

§ 19 Abs 4 Oö. SDLG: „Für ein zum Zeitpunkt des Inkrafttretens dieses Landesgesetzes bestehendes Bordell ist die Erfüllung der
sachlichen Voraussetzung nach § 6 Abs. 1 Z 1 für die Erteilung einer Bewilligung nach diesem Landesgesetz nicht erforderlich.“

§ 19 Abs 6 Oö. SDLG: „Die Inhaberin bzw. der Inhaber eines zum Zeitpunkt des Inkrafttretens dieses Landesgesetzes bestehenden Bordells
hat binnen drei Monaten nach Inkrafttreten dieses Landesgesetzes eine verantwortliche Person im Sinn des § 9 zu bestellen und der
Gemeinde anzuzeigen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* Rechtssätze des VwGH unter ‚SDLG OÖ 2012 §10‘ und ‚§11‘ gibt es im RIS nicht (Abfrage am 25. Dezember 2026, je 0 Treffer).
  Die Volltextsuche (VwGH ‚Oö. Sexualdienstleistungsgesetz‘) ergab VwGH Ro 2014/04/0060 (Normzeile: §§ 1, 2 und 3 des
  Gesetzes) und Ra 2016/08/0048 (ASVG); die zwei Treffer beim LVwG (‚Sexualdienstleistungsgesetz‘) nennen in der Normzeile
  nicht das oberösterreichische Gesetz.

## Geltungsbeginn

* Das Gesetz gilt seit 29. September 2012 (§ 19 Abs 1: mit Ablauf des Tages der Kundmachung). §§ 10, 15 und 19 gelten in der
  Stammfassung; §§ 8, 11 und 17 in der Fassung LGBl. Nr. 27/2018 (Fassungsbeginn im RIS: 30. März 2018). Die Fassungen davor
  sind nicht gelesen; die Funktionen mit Stichtag geben dort `none`.

## Befunde

* **Ein bestehendes Bordell braucht den Abstand von 150 Metern nicht einzuhalten** (§ 19 Abs 4 Satz 3): Die Ausnahme ändert das
  Ergebnis der Abstandsprüfung (`bestand_abstand_entbehrlich`).
* **Die Übergangsfrist von 18 Monaten lässt sich nicht auf den Tag festlegen:** Je nachdem, ob vom Tag der Kundmachung oder vom
  ersten Tag der Geltung gezählt wird, ist der 29. März 2014 noch gedeckt oder nicht (`altberechtigung_grenze`, Lesart).
* **Nachträglich entstandene Schulen und Kindergärten führen nicht zur Schließung** (§ 11 Abs 2 letzter Satz).

## Nicht modelliert

* § 11 Abs 4 (Wirkung der Schließung: kein Betrieb trotz Bewilligung; Aufhebung bei Wegfall des Grundes), § 17 Abs 2 (der
  Versuch ist strafbar).
* § 8 Abs 2 außer Z 5 lit b, § 9 (Vertretung), § 11 Abs 1 (Mängelauftrag, „angemessene Frist“) und Abs 3 Satz 1 (Sofortmaßnahmen),
  § 12 (Peep-Shows), § 13 (Hausbesuche), § 19 Abs 2, 3 und 5 (Verordnungen, Anpassung binnen sechs Monaten nach Inkrafttreten der
  Verordnung nach § 6 Abs 2, deren Datum hier nicht gelesen ist).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8, 10, 11, 15, 17, 19 Oö. SDLG | `bestand_abstand_entbehrlich`, `altberechtigung_grenze`, `schliessung_nachtraeglich`

namespace AustrianLawLean.OoeProstG.Verfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Fassung LGBl. Nr. 27/2018 gilt am Stichtag (§§ 8, 11, 17). -/
abbrev ab2018 (t : Datum) : Bool := OoeProstG.Querschnitt.fassung2018Gilt t

/-- Das Gesetz gilt am Stichtag (seit 29. September 2012, § 19 Abs 1). -/
def abInkrafttreten (t : Datum) : Bool := LandesProstitution.Gemeinsam.zeitfolge ⟨2012, 9, 29⟩ t

/-- § 8 Abs 2 Z 5 lit b: Ist die Beendigung einer Ausübung oder eines Dienstverhältnisses zu melden? Keine Meldung bei einer bloß
vorübergehenden Abwesenheit von bis zu zwei Wochen (Eingabe: Dauer in Tagen; `vorübergehend` ist eine Tatsache). Dass eine längere vorübergehende Abwesenheit als Beendigung zu melden
ist, ist ein Schluss aus der Ausnahme (Lesart). `none` vor der
Fassung 2018. -/
def abmeldungNoetig (stichtag : Datum) (vorubergehend : Bool) (abwesenheitTage : Nat) : Option Bool :=
  if ab2018 stichtag then some (!(vorubergehend && decide (abwesenheitTage ≤ 14))) else none

example : abmeldungNoetig ⟨2026, 1, 1⟩ true 14 = some false := by decide
example : abmeldungNoetig ⟨2026, 1, 1⟩ true 15 = some true := by decide
example : abmeldungNoetig ⟨2026, 1, 1⟩ false 3 = some true := by decide

/-- § 10 Abs 1 Z 1 bis 5: Erlöschen der Bewilligung. Die Eingaben `tod`, `untergang`, `verzicht` sind Tatsachen (Z 1 bis 3); die
Nichtaufnahme innerhalb eines Jahres und die Unterbrechung von mehr als sechs Monaten rechnet
`LandesProstitution.Gemeinsam.erloschen` (Z 4 und 5). `unterbrochenSeit` ist nur die laufende Unterbrechung; eine schon
beendete Unterbrechung von mehr als sechs Monaten erfasst die Funktion nicht. Stehen Z 1 bis 3 fest, ist die Bewilligung erloschen, auch wenn die Daten der
Z 4 und 5 keine Antwort geben (feststehend schlägt offen). `none`: keine mögliche Zeitfolge und keiner der Fälle Z 1 bis 3, oder ein
Stichtag vor dem Inkrafttreten. -/
def erloschen (rechtskraft : Datum) (aufnahme unterbrochenSeit : Option Datum) (heute : Datum) (tod untergang verzicht : Bool) :
    Option Wertung :=
  if !abInkrafttreten heute then none
  else if tod || untergang || verzicht then some .ja
  else LandesProstitution.Gemeinsam.erloschen rechtskraft aufnahme unterbrochenSeit heute

/-- Am Beispiel: Rechtskraft am 2. März 2026, nie aufgenommen: am 2. März 2027 noch nicht erloschen, am 3. März 2027 erloschen. -/
theorem erloeschen_jahr_grenze :
    erloschen ⟨2026, 3, 2⟩ none none ⟨2027, 3, 2⟩ false false false = some .nein ∧
    erloschen ⟨2026, 3, 2⟩ none none ⟨2027, 3, 3⟩ false false false = some .ja := by decide +kernel

/-- Der Verzicht reicht, gleich wie die Daten liegen (ausgewiesen). -/
theorem ooe_verzicht_erloescht (r h : Datum) (a u : Option Datum) (hh : abInkrafttreten h = true) :
    erloschen r a u h false false true = some .ja := by
  simp [erloschen, hh]

example : erloschen ⟨2026, 3, 2⟩ none none ⟨2026, 4, 1⟩ false false true = some .ja := by decide +kernel
example : erloschen ⟨2012, 1, 1⟩ none none ⟨2012, 9, 28⟩ true false false = none := by decide

/-- § 10 Abs 2: Widerruf. `voraussetzungen5` ist die Wertung, ob die Voraussetzungen des § 5 (noch) gegeben sind. -/
def widerruf (voraussetzungen5 : Wertung) : Wertung := Wertung.nicht voraussetzungen5

example : widerruf .nein = .ja := by decide
example : widerruf .offen = .offen := by decide
example : widerruf .ja = .nein := by decide

/-- Die Lage für eine Schließung nach § 11 Abs 2. -/
structure Schliessungslage where
  /-- Z 1: Betrieb ohne rechtskräftige Bewilligung. -/
  ohneBewilligung : Bool
  /-- Z 2: Dem Auftrag nach § 11 Abs 1 wurde nicht fristgerecht entsprochen. -/
  auftragVersaeumt : Bool
  /-- Z 3: Zutritt nicht ermöglicht oder Auskunft nicht erteilt. -/
  zutrittVerweigert : Bool
  /-- Z 4: Verstoß beim Betrieb gegen Gesetz, Verordnung oder Bescheid. -/
  verstossBetrieb : Bool
  /-- Der Verstoß der Z 4 besteht nur darin, dass eine Einrichtung des § 6 Abs 1 Z 1 nachträglich entstanden ist. -/
  nurNachtraeglicheEinrichtung : Bool

/-- Was die Gemeinde bei der Schließung zu tun hat. -/
inductive Schliessung where
  /-- Die Schließung ist zu verfügen (Z 1 bis 3). -/
  | muss
  /-- Die Schließung kann verfügt werden (Z 4). -/
  | kann
  /-- Kein Schließungsgrund aus dieser Lage. -/
  | keinGrund
  deriving DecidableEq

/-- § 11 Abs 2: gebundene Schließung (Z 1 bis 3) vor dem Ermessen (Z 4); nachträglich entstandene Einrichtungen sind für sich kein
Schließungsgrund nach Z 4; wurde ein Auftrag nach Abs 1 versäumt (Z 2), bleibt es bei `muss` (Lesart). `none` vor der Fassung 2018. -/
def schliessung (stichtag : Datum) (l : Schliessungslage) : Option Schliessung :=
  if ab2018 stichtag then
    some (if l.ohneBewilligung || l.auftragVersaeumt || l.zutrittVerweigert then .muss
          else if l.verstossBetrieb && !l.nurNachtraeglicheEinrichtung then .kann
          else .keinGrund)
  else none

/-- Muster: nichts liegt vor. -/
def beispielLage : Schliessungslage :=
  { ohneBewilligung := false, auftragVersaeumt := false, zutrittVerweigert := false, verstossBetrieb := false,
    nurNachtraeglicheEinrichtung := false }

example : schliessung ⟨2026, 1, 1⟩ { beispielLage with ohneBewilligung := true } = some .muss := by decide
example : schliessung ⟨2026, 1, 1⟩ { beispielLage with auftragVersaeumt := true } = some .muss := by decide
example : schliessung ⟨2026, 1, 1⟩ { beispielLage with zutrittVerweigert := true } = some .muss := by decide
example : schliessung ⟨2026, 1, 1⟩ { beispielLage with verstossBetrieb := true } = some .kann := by decide
example : schliessung ⟨2018, 3, 29⟩ { beispielLage with ohneBewilligung := true } = none := by decide

/-- Eine nachträglich entstandene Schule allein ist kein Schließungsgrund, ein Betrieb ohne Bewilligung bleibt es trotzdem. -/
theorem schliessung_nachtraeglich :
    schliessung ⟨2026, 1, 1⟩ { beispielLage with verstossBetrieb := true, nurNachtraeglicheEinrichtung := true } = some .keinGrund ∧
    schliessung ⟨2026, 1, 1⟩ { beispielLage with ohneBewilligung := true, nurNachtraeglicheEinrichtung := true } = some .muss := by
  decide

/-- § 11 Abs 3: Der schriftliche Bescheid nach einer Sofortschließung ist innerhalb von vier Wochen (28 Tagen) zu erlassen; ob ein
Ende auf einem freien Tag verschoben wird, ist offen (Lesart). `none`: unmögliche Zeitfolge oder Maßnahme vor der Fassung 2018. -/
def bescheidInVierWochen (massnahme bescheid : Datum) : Option Wertung :=
  if ab2018 massnahme && LandesProstitution.Gemeinsam.zeitfolge massnahme bescheid then
    some (Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusTage massnahme 28) bescheid)
  else none

/-- Am Beispiel: Maßnahme am Montag, 2. März 2026; der 30. März ist der letzte Tag, der 31. März zu spät. -/
theorem vierwochen_grenze :
    bescheidInVierWochen ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ = some .ja ∧
    bescheidInVierWochen ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ = some .nein := by decide +kernel

/-- § 15 Abs 2: Überprüfung mindestens alle zwei Jahre, beginnend mit der Rechtskraft. Eingaben: die Rechtskraft, die letzte
Überprüfung (`none`: noch keine) und der Tag der Beurteilung. `ja`: überfällig. Ob das Ende auf einem freien Tag verschoben wird,
ist offen (am Ende hängt eine Handlung der Behörde). -/
def pruefungUeberfaellig (rechtskraft : Datum) (letzte : Option Datum) (heute : Datum) : Option Wertung :=
  let von := letzte.getD rechtskraft
  if abInkrafttreten rechtskraft && LandesProstitution.Gemeinsam.zeitfolge rechtskraft von &&
      LandesProstitution.Gemeinsam.zeitfolge von heute then
    some (Wertung.nicht (LandesProstitution.Gemeinsam.bisFristende (Datum.plusJahre von 2) heute))
  else none

example : pruefungUeberfaellig ⟨2024, 5, 6⟩ none ⟨2026, 5, 6⟩ = some .nein := by decide +kernel
example : pruefungUeberfaellig ⟨2024, 5, 6⟩ none ⟨2026, 5, 7⟩ = some .ja := by decide +kernel
/- Ende am Samstag, 9. Mai 2026: am Montag, 11. Mai, offen. -/
example : pruefungUeberfaellig ⟨2024, 5, 9⟩ none ⟨2026, 5, 11⟩ = some .offen := by decide +kernel
example : pruefungUeberfaellig ⟨2024, 5, 6⟩ (some ⟨2026, 1, 5⟩) ⟨2026, 5, 7⟩ = some .nein := by decide +kernel

/-- § 17 Abs 3 und 4: Höchstdauer der Freiheitsstrafe in Wochen (statt der Geldstrafe). `ohneBewilligung`: Abs 1 Z 1 oder 2.
`none` vor der Fassung 2018. -/
def freiheitsstrafeWochen (tat : Datum) (ohneBewilligung wiederholt : Bool) : Option Nat :=
  if ab2018 tat then
    some (match ohneBewilligung, wiederholt with
      | true, false => 4
      | true, true => 6
      | false, false => 2
      | false, true => 4)
  else none

/-- Für jede Tat ab der Fassung 2018: Die Wiederholung erhöht die Höchstdauer um genau zwei Wochen. -/
theorem freiheitsstrafe_wiederholung (t : Datum) (b : Bool) (n : Nat) (h : freiheitsstrafeWochen t b false = some n) :
    freiheitsstrafeWochen t b true = some (n + 2) := by
  unfold freiheitsstrafeWochen at *
  split at h
  · cases b <;> simp_all <;> omega
  · exact absurd h (by simp)

example : freiheitsstrafeWochen ⟨2026, 1, 1⟩ true false = some 4 := by decide
example : freiheitsstrafeWochen ⟨2026, 1, 1⟩ false true = some 4 := by decide

/-- § 19 Abs 4 Satz 1: Gilt eine vor dem Gesetz erworbene Berechtigung nach dem Oö. Polizeistrafgesetz am Stichtag noch als
Berechtigung nach diesem Gesetz? Eingaben: der Stichtag und ob ihr eigener Umfang und ihre Befristung den Stichtag decken
(`nachAltemRecht`). Die Höchstdauer von 18 Monaten endet je nach Zählweise am 28. oder am 29. März 2014 (Lesart); am 29. März
2014 bleibt das Ergebnis `offen`. `none`: Stichtag vor dem Inkrafttreten. -/
def altberechtigungGilt (stichtag : Datum) (nachAltemRecht : Bool) : Option Wertung :=
  if !abInkrafttreten stichtag then none
  else if !nachAltemRecht then some .nein
  else if Datum.le stichtag ⟨2014, 3, 28⟩ then some .ja
  else if Datum.le stichtag ⟨2014, 3, 29⟩ then some .offen
  else some .nein

theorem altberechtigung_grenze :
    altberechtigungGilt ⟨2014, 3, 28⟩ true = some .ja ∧ altberechtigungGilt ⟨2014, 3, 29⟩ true = some .offen ∧
    altberechtigungGilt ⟨2014, 3, 30⟩ true = some .nein ∧ altberechtigungGilt ⟨2012, 9, 28⟩ true = none := by decide

example : altberechtigungGilt ⟨2013, 1, 1⟩ false = some .nein := by decide

/-- § 19 Abs 4 Satz 3 mit § 6 Abs 1 Z 1: Bestand das Bordell beim Inkrafttreten (29. September 2012), ist der Abstand von 150 Metern
für die Erteilung der Bewilligung nicht erforderlich; sonst gilt `OoeProstG.Querschnitt.abstandAb`. `none` vor der Fassung 2018. -/
def abstandMitBestand (stichtag : Datum) (bestehtSeitInkrafttreten : Bool) (lesart : Wertung) (abgegrenzt : Bool)
    (abstandMeter : Option Nat) : Option Wertung :=
  if ab2018 stichtag && bestehtSeitInkrafttreten then some .ja
  else OoeProstG.Querschnitt.abstandAb stichtag lesart abgegrenzt abstandMeter

/-- Dieselbe Schule in 20 Metern: Für ein neues Bordell steht der Abstand der Bewilligung entgegen, für ein bestehendes nicht. -/
theorem bestand_abstand_entbehrlich :
    abstandMitBestand ⟨2026, 1, 1⟩ false .offen false (some 20) = some .nein ∧
    abstandMitBestand ⟨2026, 1, 1⟩ true .offen false (some 20) = some .ja := by decide

/-- § 19 Abs 6: Bestellung und Anzeige einer verantwortlichen Person binnen drei Monaten nach dem Inkrafttreten (nur für beim
Inkrafttreten bestehende Bordelle). Vom Tag der Kundmachung gezählt endet die Frist am 28. Dezember 2012, vom ersten Tag der
Geltung gezählt am Samstag, 29. Dezember 2012, verschoben auf Montag, 31. Dezember 2012; dazwischen `offen` (Lesarten).
`none`: Anzeige vor dem Inkrafttreten. -/
def verantwortlicheRechtzeitig (anzeige : Datum) : Option Wertung :=
  if !abInkrafttreten anzeige then none
  else some (if Datum.le anzeige ⟨2012, 12, 28⟩ then .ja else if Datum.le anzeige ⟨2012, 12, 31⟩ then .offen else .nein)

theorem verantwortliche_grenze :
    verantwortlicheRechtzeitig ⟨2012, 12, 28⟩ = some .ja ∧ verantwortlicheRechtzeitig ⟨2012, 12, 31⟩ = some .offen ∧
    verantwortlicheRechtzeitig ⟨2013, 1, 1⟩ = some .nein := by decide

end AustrianLawLean.OoeProstG.Verfahren
