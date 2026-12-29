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
nicht; deshalb sagt das Modell bei einem späten Zugang an einem Wochenende `offen` und nicht `nein`. Feiertage fallen auf den
31. Jänner und den 15. Februar nie (gesetzliche Feiertage in Österreich).

Die Angabe „erklärt“ in § 25 Abs 1 liest das Modell als Zugang beim anderen Teil (Lesart).

## Rechtsprechung

Abfrage im RIS (28. 12. 2026): kein Rechtssatz zum Theaterarbeitsgesetz (Vwgh, Lvwg, Vfgh). Die Lesarten sind eigene Lesarten.

## COVID-19 (Frühjahr 2020)

Die Fristen dieses Moduls enden am 31. Jänner oder am 15. Februar. Der Zeitraum der COVID-19-Hemmungen (22. 3. bis 30. 4. 2020) liegt nicht darin; deshalb ist hier keine Hemmung zu rechnen. Die Hemmungen der COVID-19-Gesetze betreffen Fristen in Verfahren, nicht die Kündigungsfristen des Vertrags.

## Geltungsbeginn

§ 25 und § 26 gelten seit 1. 1. 2011. § 27 tritt nach § 46 Abs 2 am 1. 3. 2011 in Kraft: `nichtverlaengerungRechtzeitig` gibt für einen
Zugang davor `none`.

## Nicht modelliert

* § 25 Abs 1 erster Satz, Ende der Spielzeit: Die Spielzeit und ihr Ende sind eine Eingabe (das Jahr), nicht berechnet.
* § 25 Abs 2 (gesetzliche Kündigungsfristen des § 28 können nicht verkürzt werden): Verweis auf die Insolvenzfristen, nicht modelliert.
* § 26 Abs 2 (kein Anspruch auf Freizeit bei Pensionsanspruch mit Bescheinigung): als Eingabe in `freizeitAnspruch`, nicht geprüft, ob
  die Bescheinigung ausgestellt wurde.
* § 26 Abs 3 und § 27 Abs 3 (abweichende Regeln durch Kollektivvertrag, Vorverlegung der Zeitpunkte): ein Kollektivvertrag ist nicht eingegeben.
* § 27 Abs 1 zweiter Satz (Verlängerung um ein Jahr, wenn keine rechtzeitige Mitteilung erfolgt und das Mitglied nicht bis 15. Februar
  widerspricht): Die Verlängerung als Rechtsfolge ist nicht modelliert; `nichtverlaengerungRechtzeitig` sagt nur, ob die Mitteilung
  rechtzeitig ist.
* § 41 Abs 4 (auf Gastverträge finden §§ 25 bis 27 keine Anwendung): Die Funktionen setzen einen Bühnenarbeitsvertrag voraus; die Gastverträge des
  § 41 Abs 1 sind nicht geprüft.
* § 33 und § 38 (Rechtsfolgen der vorzeitigen Auflösung, Ausschlussfrist von sechs Monaten für gerichtliche Geltendmachung): nicht gerechnet.
* § 28 (Insolvenz: Kündigung mit vier oder acht Wochen Frist) und § 29 (Schließung der Bühne nach einem Monat): Insolvenz- und Elementarfälle
  sind nicht modelliert.

## Befunde

* **Zu spät ist nicht immer „nein“ (`rechtzeitig`):** Liegt der Zugang nach dem 31. Jänner oder 15. Februar und fällt der Tag auf einen
  Samstag oder Sonntag, ist die Frist nach dem Gesetz nicht eindeutig: `offen`. Auf einem Werktag ist sie versäumt: `nein`.
* **Ein Vertrag über genau zwölf Monate lässt keine Kündigung zu (`kuendigungsvereinbarungWirksam`):** Die Vereinbarung muss für länger
  als ein Jahr geschlossen sein. Das ist eine Lesart von „Jahr“ als zwölf Monate.
* **Freizeit ab fünf Monaten Dauer (`freizeitAnspruch`):** Es zählt die längere der beiden Zeiten (Vertrag oder Arbeitsverhältnis), weil
  der Text „oder“ sagt.
-/

-- Modultabelle: § 25 Abs 1, 3, § 26 Abs 1, 2, § 27 Abs 1, 2 TAG | `rechtzeitig`, `kuendigungsvereinbarungWirksam`, `nichtverlaengerungRechtzeitig`, `freizeitAnspruch`

namespace AustrianLawLean.TAG.Kuendigung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Samstag oder Sonntag (Wochentag: Montag 0 bis Sonntag 6). -/
def wochenende (d : Datum) : Bool :=
  decide (5 ≤ d.wochentag)

/-- Rechtzeitig bis zu einem festen Fristtag: `ja`, wenn der Zugang bis dahin liegt. Liegt der Zugang danach und fällt der
Fristtag auf ein Wochenende, ist es `offen` (das Gesetz verschiebt den Tag nicht ausdrücklich). Sonst `nein`. -/
def rechtzeitig (zugang frist : Datum) : Wertung :=
  if Datum.le zugang frist = true then .ja
  else if wochenende frist then .offen
  else .nein

/-- Eine Vereinbarung, dass ein Vertrag durch Kündigung gelöst werden kann (§ 25 Abs 1 erster Satz): nur wirksam bei einer
Laufzeit von mehr als zwölf Monaten (ein Jahr, Lesart) und gleichem Recht für beide Teile. -/
def kuendigungsvereinbarungWirksam (laufzeitMonate : Nat) (gleichesRecht : Bool) : Bool :=
  decide (12 < laufzeitMonate) && gleichesRecht

/-- Nichtverlängerung eines befristeten Bühnenarbeitsvertrags (§ 27 Abs 1 und 2): `none`, wenn der Zugang vor dem
1. 3. 2011 liegt (§ 46 Abs 2) oder die Befristung nicht mindestens ein Jahr dauert (dann regelt § 27 nichts). Sonst:
nicht schriftlich ist `nein`; schriftlich wird nach `rechtzeitig` bis 31. Jänner des Endejahres beurteilt. -/
def nichtverlaengerungRechtzeitig (befristetMindestensEinJahr schriftlich : Bool) (zugang : Datum) (endeJahr : Nat) :
    Option Wertung :=
  let stichtag : Datum := ⟨2011, 3, 1⟩
  if Datum.lt zugang stichtag = true then none
  else if befristetMindestensEinJahr = false then none
  else if schriftlich = false then some .nein
  else some (rechtzeitig zugang ⟨endeJahr, 1, 31⟩)

/-- Freizeit während der Beendigungsfrist (§ 26 Abs 1 und 2): ab mindestens fünf Monaten Vertrags- oder Arbeitsdauer (das
längere von beiden, „oder“), ausgenommen bei einem Pensionsanspruch mit Bescheinigung der vorläufigen Krankenversicherung
(`pensionMitBescheinigung`, Pflichtfeld). `nein`, wo der Paragraph nichts gibt. -/
def freizeitAnspruch (vertragMonate arbeitsverhaeltnisMonate : Nat) (pensionMitBescheinigung : Bool) : Wertung :=
  if pensionMitBescheinigung then .nein
  else if decide (5 ≤ max vertragMonate arbeitsverhaeltnisMonate) then .ja
  else .nein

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
/-- Am Werktag 17. 2. 2025 (Montag) ist die Frist mit dem 18. 2. 2025 versäumt: `nein`. -/
example : rechtzeitig ⟨2025, 2, 18⟩ ⟨2025, 2, 17⟩ = .nein := by decide
example : rechtzeitig ⟨2025, 2, 17⟩ ⟨2025, 2, 17⟩ = .ja := by decide

example : kuendigungsvereinbarungWirksam 12 true = false := by decide
example : kuendigungsvereinbarungWirksam 13 true = true := by decide
example : kuendigungsvereinbarungWirksam 13 false = false := by decide

example : nichtverlaengerungRechtzeitig true true ⟨2011, 2, 28⟩ 2011 = none := by decide
example : nichtverlaengerungRechtzeitig true false ⟨2026, 1, 20⟩ 2027 = some .nein := by decide
example : nichtverlaengerungRechtzeitig false true ⟨2026, 1, 20⟩ 2027 = none := by decide

example : freizeitAnspruch 4 4 false = .nein := by decide
example : freizeitAnspruch 5 0 false = .ja := by decide
example : freizeitAnspruch 2 6 false = .ja := by decide
/-- Pensionsanspruch mit Bescheinigung schließt die Freizeit aus. -/
example : freizeitAnspruch 12 12 true = .nein := by decide

/-- Eine Mitteilung am Tag der Frist ist immer rechtzeitig. -/
theorem rechtzeitig_am_tag (f : Datum) : rechtzeitig f f = .ja := by
  unfold rechtzeitig
  have h : Datum.le f f = true := by
    unfold Datum.le
    simp
  simp [h]

end AustrianLawLean.TAG.Kuendigung
