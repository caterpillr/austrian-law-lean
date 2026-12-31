import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Theaterarbeitsgesetz: Kündigung, Nichtverlängerung und Freizeit (§ 25 Abs 1, 3; § 26; § 27)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Theaterarbeitsgesetz (Gesetzesnummer `20007012`), Stand 29. Dezember 2026, abgerufen am 28. Dezember 2026.
Dokumentnummern: § 25 `NOR40123176` (seit 1. 1. 2011), § 26 `NOR40123177` (seit 1. 1. 2011), § 27 `NOR40123178` (seit 1. 3. 2011;
§ 46 Abs 2).

Zitate (Wortlaut der Fassung):
* **§ 25 Abs 1:** „Die Kündigung kann nur für das Ende einer Spielzeit vereinbart werden und muss spätestens am 15. Februar des
  Jahres erklärt werden, in dem diese Spielzeit endet.“
* **§ 25 Abs 3:** „Kündigungen müssen bei sonstiger Unwirksamkeit schriftlich erklärt werden.“
* **§ 26 Abs 1:** „dem Mitglied auf Verlangen eine angemessene freie Zeit in der Gesamtdauer von mindestens acht Tagen auf einmal
  oder geteilt zu gewähren.“
* **§ 27 Abs 1:** „dem Mitglied bis zum 31. Jänner des Jahres, in dem das Arbeitsverhältnis endet, schriftlich mitzuteilen, dass das
  Arbeitsverhältnis nicht verlängert wird.“

Die Fristen sind Kalendertage mit einem festen Datum. Ob ein Fristtag auf einen Samstag oder Sonntag fällt, regelt das Gesetz
nicht. § 40 TAG verweist hilfsweise auf die Bühnengewohnheit und das allgemeine bürgerliche Recht; ob danach § 903 Satz 3 ABGB
den Tag auf den nächsten Werktag verschiebt, ist eine offene Lesart. Deshalb ist ein Zugang bis zu diesem Montag `offen`, später `nein`. Feiertage fallen auf den
31. Jänner und den 15. Februar nie (gesetzliche Feiertage in Österreich).

Die Angabe „erklärt“ in § 25 Abs 1 liest das Modell als Zugang beim anderen Teil (Lesart). Die Module setzen einen Bühnenarbeitsvertrag
eines Mitglieds voraus, nicht einen Gastvertrag nach § 41 (dort gelten §§ 25 bis 27 nicht).

## Rechtsprechung

Abfrage im RIS (29. 12. 2026, Nachtabruf und Leser): OGH-Wortsuche „Theaterarbeitsgesetz“ 15 Treffer (ein Rechtssatz, RS0008979, 1990, und 14 Entscheidungen von 2008 bis 2025), VwGH und VfGH 0, BVwG 8 und LVwG 40 (nur gezählt).

Normsuche OGH für § 9, 15, 17, 25, 26, 27 und 44: je 0 Treffer. Von den zehn jüngsten wurden die Stellen zu den modellierten Paragraphen durchsucht; einschlägig sind 9 ObA 11/22s, 8 ObA 58/22w und 9 ObA 77/22x. Die übrigen sind nicht gelesen und können zu den Lesarten etwas sagen. Die Lesarten sind eigene Lesarten.

Frühere Fassung von § 41: Vor dem 1. September 2025 stand die Ausnahme für Gastverträge in § 41 Abs 2 (OGH 9 ObA 77/22x), ohne die Ausnahmen des heutigen Abs 5; für diese Zeit gelten die Verweise dieses Kopfs auf Abs 4 und 5 nicht.

## COVID-19 (Frühjahr 2020)

Die Fristen dieses Moduls enden am 31. Jänner oder am 15. Februar. Der Zeitraum der COVID-19-Hemmungen (22. 3. bis 30. 4. 2020) liegt nicht darin; deshalb ist hier keine Hemmung zu rechnen.

## Geltungsbeginn

§ 25 und § 26 gelten seit 1. 1. 2011. § 27 tritt nach § 46 Abs 2 am 1. 3. 2011 in Kraft: `nichtverlaengerungRechtzeitig` gibt für einen
Zugang davor `none`.

## Nicht modelliert

* § 25 Abs 1 erster Satz, Ende der Spielzeit: Die Spielzeit und ihr Ende sind eine Eingabe (das Jahr), nicht berechnet.
* § 25 Abs 1 zweiter Satz (bei ungleichen Fristen gilt für beide die längere): nicht geprüft. Vom dritten Satz ist der 15. Februar
  modelliert; `kuendigungWirksam` nimmt das Ende der Spielzeit als gegeben an und hat keinen Stichtag für Verträge von vor 2011.
  Ein vertraglich früherer Zugangstag ist eine Eingabe.
* § 26 Abs 1 („angemessene“ Zeit): die Dauer über acht Tage ist eine Wertung; Zeitpunkt und Verlangen sind Eingaben.
* § 25 Abs 2 (gesetzliche Kündigungsfristen des § 28 können nicht verkürzt werden): Verweis auf die Insolvenzfristen, nicht modelliert.
* § 26 Abs 2 (kein Anspruch auf Freizeit bei Pensionsanspruch mit Bescheinigung): als Eingabe in `freizeitAnspruch`, nicht geprüft, ob
  die Bescheinigung ausgestellt wurde.
* § 26 Abs 3 (abweichende Regeln durch Kollektivvertrag): ein Kollektivvertrag ist nicht eingegeben. § 27 Abs 3 (Vorverlegung der
  Zeitpunkte) ist die Eingabe `kvVorverlegt`; der frühere Tag selbst ist nicht gerechnet.
* § 27 Abs 1 zweiter Satz (Verlängerung um ein Jahr, wenn keine rechtzeitige Mitteilung erfolgt und das Mitglied nicht bis 15. Februar
  widerspricht): Die Verlängerung als Rechtsfolge ist nicht modelliert; `nichtverlaengerungRechtzeitig` sagt nur, ob die Mitteilung
  rechtzeitig ist.
* § 41 Abs 4 (auf Gastverträge finden §§ 25 bis 27 keine Anwendung): Die Funktionen setzen einen Bühnenarbeitsvertrag voraus; die Gastverträge des
  § 41 Abs 1 prüft `TAG.Gastvertrag.gastvertrag`, diese Funktionen aber nicht.
* § 33 und § 38 (Rechtsfolgen der vorzeitigen Auflösung, Ausschlussfrist von sechs Monaten für gerichtliche Geltendmachung): nicht gerechnet.
* § 28 (Insolvenz: Kündigung mit vier oder acht Wochen Frist) und § 29 (Schließung der Bühne nach einem Monat): Insolvenz- und Elementarfälle
  sind nicht modelliert.

## Befunde

* **Ein Fristtag am Wochenende lässt nur den folgenden Montag offen (`rechtzeitig`):** Fällt der 31. Jänner oder 15. Februar auf
  einen Samstag oder Sonntag, ist ein Zugang bis zum Montag darauf `offen`, ein späterer `nein`.
* **Ein Vertrag über genau zwölf Monate lässt keine vereinbarte Kündigung zu (`kuendigungsvereinbarungVoraussetzungen`):** Die Vereinbarung muss für
  länger als ein Jahr geschlossen sein (ohne sie gilt der Vertrag bis zum Ende der Zeit, §§ 24, 28 und 30 bleiben unberührt). Das ist eine Lesart von „Jahr“ als zwölf Monate.
* **Freizeit ab fünf Monaten Dauer (`freizeitAnspruch`):** Es zählt die längere der beiden Zeiten (Vertrag oder Arbeitsverhältnis), weil
  der Text „oder“ sagt.
-/

-- Modultabelle: § 25 Abs 1, 3, § 26 Abs 1, 2, § 27 Abs 1, 2 TAG | `rechtzeitig`, `kuendigungsvereinbarungVoraussetzungen`, `nichtverlaengerungRechtzeitig`, `freizeitAnspruch`

namespace AustrianLawLean.TAG.Kuendigung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Samstag oder Sonntag (Wochentag: Montag 0 bis Sonntag 6). -/
def wochenende (d : Datum) : Bool :=
  decide (5 ≤ d.wochentag)

/-- Der Montag nach einem Samstag oder Sonntag, sonst der Tag selbst. Die Fristtage 31. Jänner und 15. Februar haben keinen
Feiertag am folgenden Montag. -/
def naechsterWerktag (d : Datum) : Datum :=
  if d.wochentag = 5 then d.plusTage 2 else if d.wochentag = 6 then d.plusTage 1 else d

/-- Rechtzeitig bis zu einem festen Fristtag: `ja`, wenn der Zugang bis dahin liegt. Liegt der Zugang danach und fällt der
Fristtag auf ein Wochenende und liegt der Zugang spätestens am folgenden Montag, ist es `offen` (offene Lesart: Ob § 903 ABGB
über § 40 TAG den Tag verschiebt, sagt das TAG nicht). Sonst `nein`. -/
def rechtzeitig (zugang frist : Datum) : Wertung :=
  if Datum.le zugang frist = true then .ja
  else if wochenende frist && Datum.le zugang (naechsterWerktag frist) then .offen
  else .nein

/-- Die zwei Voraussetzungen des § 25 Abs 1 erster Satz für eine Kündigungsvereinbarung: eine Laufzeit von mehr als zwölf Monaten (ein Jahr,
Lesart) und gleiches Recht für beide Teile. Sie sind notwendig („nur dann wirksam, wenn“): `false` heißt unwirksam, `true` belegt die
Wirksamkeit nicht allein. -/
def kuendigungsvereinbarungVoraussetzungen (laufzeitMonate : Nat) (gleichesRecht : Bool) : Bool :=
  decide (12 < laufzeitMonate) && gleichesRecht

/-- Nichtverlängerung eines befristeten Bühnenarbeitsvertrags (§ 27 Abs 1 und 2): `none`, wenn der Zugang oder der Fristtag
31. Jänner vor dem 1. 3. 2011 liegt (§ 46 Abs 2) oder die Befristung nicht mindestens ein Jahr dauert (dann regelt § 27 nichts). Sonst:
nicht schriftlich ist `nein`; schriftlich wird nach `rechtzeitig` bis 31. Jänner des Endejahres beurteilt. `kvVorverlegt` (§ 27 Abs 3):
ob ein Kollektivvertrag den Zeitpunkt vorverlegt. Bei `ja` und `offen` ist ein Zugang bis zum 31. Jänner nur `offen`, weil der frühere Tag
nicht eingegeben ist; ein Zugang nach dem 31. Jänner ist bei `ja` jedenfalls verspätet. Beispiel für eine Vorverlegung: § 10 Abs 2 des
Bundestheater-Ballett-Kollektivvertrags verlangt nach mehr als fünf Jahren den Zugang bis 15. Oktober der Spielzeit (OGH 9 ObA 11/22s,
8 ObA 58/22w). -/
def nichtverlaengerungRechtzeitig (befristetMindestensEinJahr schriftlich : Bool) (kvVorverlegt : Wertung) (zugang : Datum) (endeJahr : Nat) :
    Option Wertung :=
  let stichtag : Datum := ⟨2011, 3, 1⟩
  if Datum.lt zugang stichtag = true || Datum.lt ⟨endeJahr, 1, 31⟩ stichtag = true then none
  else if befristetMindestensEinJahr = false then none
  else if schriftlich = false then some .nein
  else
    let r := rechtzeitig zugang ⟨endeJahr, 1, 31⟩
    some (match kvVorverlegt with
      | .nein => r
      | .ja => if Datum.le zugang ⟨endeJahr, 1, 31⟩ then .offen else .nein
      | .offen => if r = .nein then .nein else .offen)

/-- Freizeit während der Beendigungsfrist (§ 26 Abs 1 und 2): „nach der Kündigung oder in der letzten Spielzeit“ (`nachKuendigungOderLetzteSpielzeit`)
und „auf Verlangen“ (`verlangt`), ab mindestens fünf Monaten Vertrags- oder Arbeitsdauer (das längere von beiden, „oder“), ausgenommen bei einem
Pensionsanspruch mit Bescheinigung der vorläufigen Krankenversicherung (`pensionMitBescheinigung`). Alle Eingaben sind Pflichtfelder.
`nein`, wo der Paragraph nichts gibt. Ein abweichender Kollektivvertrag (§ 26 Abs 3) ist nicht eingegeben. -/
def freizeitAnspruch (vertragMonate arbeitsverhaeltnisMonate : Nat) (nachKuendigungOderLetzteSpielzeit verlangt pensionMitBescheinigung : Bool) :
    Wertung :=
  if nachKuendigungOderLetzteSpielzeit = false || verlangt = false then .nein
  else if pensionMitBescheinigung then .nein
  else if decide (5 ≤ max vertragMonate arbeitsverhaeltnisMonate) then .ja
  else .nein

/-- Ordentliche Kündigung eines Bühnenarbeitsvertrags (§ 25 Abs 1 und 3): ohne wirksame Kündigungsvereinbarung
(`vereinbarungWirksam`, § 25 Abs 1 Satz 1, siehe `kuendigungsvereinbarungVoraussetzungen`) oder ohne Schriftform `nein`. Sonst muss der Zugang sowohl
den gesetzlichen 15. Februar des Jahres, in dem die Spielzeit endet (§ 25 Abs 1 Satz 3, „spätestens“), als auch den vertraglichen letzten
Zugangstag wahren (`vertragLetzterTag`; ohne frühere Vereinbarung der 15. Februar; `none`, wenn nicht bekannt, dann höchstens `offen`).
Die längere von ungleichen Fristen (§ 25 Abs 1 Satz 2) ist in diesem Tag zu berücksichtigen. Annahme: das Ende der Spielzeit ist `endeJahr`, der Vertrag ist ein Bühnenarbeitsvertrag nach diesem Gesetz; die Kündigung in der
Insolvenz (§ 28) ist eine andere Regel. -/
def kuendigungWirksam (vereinbarungWirksam schriftlich : Bool) (vertragLetzterTag : Option Datum) (zugang : Datum) (endeJahr : Nat) :
    Wertung :=
  if vereinbarungWirksam = false || schriftlich = false then .nein
  else Wertung.und (rechtzeitig zugang ⟨endeJahr, 2, 15⟩)
    (match vertragLetzterTag with | some t => rechtzeitig zugang t | none => .offen)

/-- Die Mindestdauer der Freizeit: acht Tage, auf einmal oder geteilt (§ 26 Abs 1). -/
def freizeitMindestTage : Nat := 8

/-! ## Beispiele an den Grenzen -/

/-- Samstag 31. 1. 2026 und Sonntag 15. 2. 2026. -/
example : wochenende ⟨2026, 1, 31⟩ = true := by decide
example : wochenende ⟨2026, 2, 16⟩ = false := by decide
example : wochenende ⟨2026, 2, 15⟩ = true := by decide

/-- Am Tag der Frist (Sonntag 15. 2. 2026) ist die Kündigung rechtzeitig. -/
example : rechtzeitig ⟨2026, 2, 15⟩ ⟨2026, 2, 15⟩ = .ja := by decide
/-- Am Montag danach, bei einer Frist am Sonntag: nicht geregelt, daher `offen`. -/
example : rechtzeitig ⟨2026, 2, 16⟩ ⟨2026, 2, 15⟩ = .offen := by decide

/-- Weit nach dem Montag ist die Frist in jeder Lesart versäumt. -/
example : rechtzeitig ⟨2026, 2, 17⟩ ⟨2026, 2, 15⟩ = .nein := by decide
example : rechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 2, 15⟩ = .nein := by decide
/-- Fristtag Samstag 31. 1. 2026: offen bis Montag 2. 2. -/
example : rechtzeitig ⟨2026, 2, 2⟩ ⟨2026, 1, 31⟩ = .offen ∧ rechtzeitig ⟨2026, 2, 3⟩ ⟨2026, 1, 31⟩ = .nein := by decide

/-- Montag 15. 2. 2027 als Fristtag: am Dienstag danach ist es versäumt. -/
example : rechtzeitig ⟨2027, 2, 16⟩ ⟨2027, 2, 15⟩ = .nein := by decide
example : rechtzeitig ⟨2027, 2, 15⟩ ⟨2027, 2, 15⟩ = .ja := by decide

example : kuendigungWirksam true false (some ⟨2027, 2, 15⟩) ⟨2027, 2, 15⟩ 2027 = .nein := by decide
example : kuendigungWirksam false true (some ⟨2027, 2, 15⟩) ⟨2027, 2, 15⟩ 2027 = .nein := by decide
example : kuendigungWirksam true true (some ⟨2027, 2, 15⟩) ⟨2027, 2, 15⟩ 2027 = .ja := by decide
/-- Ein vertraglich früherer Tag (31. 12. 2026) ist zu wahren; er ändert den 15. Februar nicht nach oben. -/
example : kuendigungWirksam true true (some ⟨2026, 12, 31⟩) ⟨2026, 12, 31⟩ 2027 = .ja ∧
    kuendigungWirksam true true (some ⟨2026, 12, 31⟩) ⟨2027, 1, 4⟩ 2027 = .nein ∧
    kuendigungWirksam true true (some ⟨2027, 6, 30⟩) ⟨2027, 2, 16⟩ 2027 = .nein := by decide
example : kuendigungWirksam true true none ⟨2027, 2, 15⟩ 2027 = .offen ∧
    kuendigungWirksam true true none ⟨2027, 2, 16⟩ 2027 = .nein := by decide
example : kuendigungsvereinbarungVoraussetzungen 12 true = false := by decide
example : kuendigungsvereinbarungVoraussetzungen 13 true = true := by decide
example : kuendigungsvereinbarungVoraussetzungen 13 false = false := by decide

example : nichtverlaengerungRechtzeitig true true .nein ⟨2011, 2, 28⟩ 2011 = none := by decide
/-- Der Fristtag 31. 1. 2011 liegt vor dem Inkrafttreten des § 27 am 1. 3. 2011: `none`, auch bei späterem Zugang. -/
example : nichtverlaengerungRechtzeitig true true .nein ⟨2011, 3, 1⟩ 2011 = none := by decide
example : nichtverlaengerungRechtzeitig true false .nein ⟨2026, 1, 20⟩ 2027 = some .nein := by decide
example : nichtverlaengerungRechtzeitig false true .nein ⟨2026, 1, 20⟩ 2027 = none := by decide

example : nichtverlaengerungRechtzeitig true true .nein ⟨2027, 1, 29⟩ 2027 = some .ja ∧
    nichtverlaengerungRechtzeitig true true .ja ⟨2027, 1, 29⟩ 2027 = some .offen ∧
    nichtverlaengerungRechtzeitig true true .offen ⟨2027, 1, 29⟩ 2027 = some .offen ∧
    nichtverlaengerungRechtzeitig true true .ja ⟨2027, 2, 2⟩ 2027 = some .nein ∧
    nichtverlaengerungRechtzeitig true true .offen ⟨2027, 2, 2⟩ 2027 = some .nein := by decide
/-- Fristtag Sonntag 31. 1. 2027, Zugang am Montag: ohne Vorverlegung offen, mit Vorverlegung verspätet. -/
example : nichtverlaengerungRechtzeitig true true .nein ⟨2027, 2, 1⟩ 2027 = some .offen ∧
    nichtverlaengerungRechtzeitig true true .ja ⟨2027, 2, 1⟩ 2027 = some .nein ∧
    nichtverlaengerungRechtzeitig true true .offen ⟨2027, 2, 1⟩ 2027 = some .offen := by decide

example : freizeitAnspruch 4 4 true true false = .nein := by decide
example : freizeitAnspruch 5 0 false true false = .nein ∧ freizeitAnspruch 5 0 true false false = .nein := by decide
example : freizeitAnspruch 5 0 true true false = .ja := by decide
example : freizeitAnspruch 2 6 true true false = .ja := by decide
/-- Pensionsanspruch mit Bescheinigung schließt die Freizeit aus. -/
example : freizeitAnspruch 12 12 true true true = .nein := by decide

/-- Eine Mitteilung am Tag der Frist ist immer rechtzeitig. -/
theorem rechtzeitig_am_tag (f : Datum) : rechtzeitig f f = .ja := by
  unfold rechtzeitig
  have h : Datum.le f f = true := by
    unfold Datum.le
    simp
  simp [h]

/-! ## Grenzen (Mutationsprüfung)

Überlebende mit anderem Jahr, Monat oder Tag im Vergleich des Fristtags `⟨endeJahr, 1, 31⟩` mit dem 1. 3. 2011 sind gleichwertig: Das
Ergebnis hängt dort nur am Jahr. Ebenso gleichwertig ist der 32. Jänner als Schranke bei `kvVorverlegt = ja`, weil es diesen Tag nicht gibt. -/

example : wochenende ⟨2026, 2, 13⟩ = false := by decide
example : nichtverlaengerungRechtzeitig true true .nein ⟨2011, 2, 28⟩ 2012 = none ∧
    nichtverlaengerungRechtzeitig true true .nein ⟨2011, 3, 1⟩ 2012 = some .ja := by decide
example : nichtverlaengerungRechtzeitig true true .nein ⟨2028, 1, 31⟩ 2028 = some .ja ∧
    nichtverlaengerungRechtzeitig true true .ja ⟨2028, 1, 31⟩ 2028 = some .offen ∧
    nichtverlaengerungRechtzeitig true true .ja ⟨2028, 2, 1⟩ 2028 = some .nein := by decide
example : freizeitMindestTage = 8 := by decide

end AustrianLawLean.TAG.Kuendigung
