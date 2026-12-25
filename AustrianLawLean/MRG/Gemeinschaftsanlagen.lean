import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.MRG.Hauptmietzinserhoehung

/-!
# Gemeinschaftsanlagen im Mietrecht (§ 24 MRG)

Fassung: RIS, geltende Fassung vom 25. Dezember 2026, CC BY 4.0, Mietrechtsgesetz (MRG, Gesetzesnummer `10002531`): § 24 (`NOR12040719`).

Zitate:
* **§ 24 Abs 1 MRG:** „Ist der Hauptmieter eines Mietgegenstandes auf Grund des Mietvertrags oder einer anderen Vereinbarung berechtigt, eine der gemeinsamen Benützung der Bewohner dienende Anlage des Hauses, wie einen Personenaufzug, eine gemeinsame Wärmeversorgungsanlage oder eine zentrale Waschküche zu benützen, so bestimmt sich sein Anteil an den Gesamtkosten des Betriebes dieser Anlage – soweit nicht das Heizkostenabrechnungsgesetz anzuwenden ist – nach den Grundsätzen des § 17.“
* **§ 24 Abs 2 MRG:** „Zu den besonderen Aufwendungen im Sinn des Abs. 1 zählen auch die Kosten für die Betreuung von Grünanlagen sowie für den Betrieb von sonstigen Gemeinschaftsanlagen, die allen Mietern zur Verfügung stehen.“
* **§ 24 Abs 2a MRG:** „Können bei Gemeinschaftsanlagen die Energiekosten den Benützern zugeordnet werden, so dürfen diese Energiekosten in pauschalierter Form (zum Beispiel durch Münzautomaten) von den Benützern eingehoben werden. Diese Entgelte sind in der Abrechnung als Einnahmen auszuweisen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Verhältnis zu anderen Modulen

Ob das HeizKG die Heiz- und Warmwasserkosten regelt, rechnet `HeizKG.Verhaeltnis`; dann gibt § 24 Abs 1 keinen Anteil. Der Anteil nach Nutzflächen ist der des § 17 Abs 1 (`MRG.Hauptmietzinserhoehung.kostenanteil`).

## Rechtsprechung

Abfrage am 25. 12. 2026, Justiz: `ris.py judikatur "MRG § 24"`, 40 Treffer, die ersten 20 gelistet. Nicht abgefragt: die übrigen Treffer, VwGH und VfGH.
* **OGH RS0069987:** Kriterium einer Gemeinschaftsanlage sei, dass es jedem Mieter rechtlich freisteht, sie gegen Beteiligung an den Betriebskosten zu benützen.
* **OGH RS0070297** (Anlagen, die schon nach ihrer Art der gemeinsamen Benützung dienen; keine Gemeinschaftsanlage, wenn einzelne Mieter ein darüber hinausgehendes Entgelt verlangen oder andere ausschließen dürfen).
* **OGH RS0070271** (bei Abs 2 kommt es auf eine Benützungsvereinbarung nicht an, wenn alle Mieter die Einrichtung in Anspruch nehmen können).
* **OGH RS0143705** (2026: Die Gesamtnutzfläche umfasst die Mietgegenstände mit objektiver Nutzungsmöglichkeit, auch vom Vermieter benützte oder leerstehende).

## Spannungen

Der Wortlaut des Abs 1 verweist nur auf die Grundsätze des § 17, dessen Abs 1 alle vermieteten, vom Vermieter benützten oder trotz Vermietbarkeit nicht vermieteten Gegenstände zählt. RS0143705 beschränkt die Gesamtfläche auf die Gegenstände mit objektiver Nutzungsmöglichkeit. Das Modell verlangt die Gesamtfläche als Eingabe; sie ist nach RS0143705 zu bilden.

## Befunde

* **§ 24 Abs 1: Der Mieter trägt seinen Anteil nach Nutzfläche nur, wenn er die Anlage benützen darf; unter dem HeizKG gibt § 24 keinen Anteil (`ohne_berechtigung_kein_anteil`, `heizkg_geht_vor`, `aufzug_beispiel`).**
* **§ 24 Abs 2: Grünanlagen und Anlagen, die allen Mietern zur Verfügung stehen, gehören auch ohne eigene Vereinbarung dazu (`fuer_alle_ohne_vereinbarung`).**
* **§ 24 Abs 2a: Zuordenbare Energiekosten dürfen pauschal eingehoben werden (`muenzautomat_zulaessig`).**

**Annahmen:** (1) Ob die Anlage der gemeinsamen Benützung dient und jedem Mieter rechtlich freisteht, sind Eingaben. (2) Die Gesamtfläche wird als Eingabe vorgegeben. (3) Der Anteil wird auf den Cent abgerundet.

## Nicht modelliert

* § 24 Abs 3 (Verweis auf § 21 Abs 3 bis 5: Abrechnung und Pauschale), abweichende Verteilungsschlüssel, die Abrechnung selbst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 24 MRG (Gemeinschaftsanlagen), OGH RS0069987, RS0070271, RS0143705 | `heizkg_geht_vor`, `fuer_alle_ohne_vereinbarung`, `aufzug_beispiel`

namespace AustrianLawLean.MRG.Gemeinschaftsanlagen

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.MRG.Hauptmietzinserhoehung (kostenanteil)

/-- RS0069987: Gemeinschaftsanlage ist eine Anlage zur gemeinsamen Benützung der Bewohner, die jedem Mieter gegen
    Kostenbeteiligung rechtlich freisteht. -/
def istGemeinschaftsanlage (dientGemeinsamerBenuetzung jedemMieterGegenKostenFrei : Wertung) : Wertung :=
  dientGemeinsamerBenuetzung.und jedemMieterGegenKostenFrei

/-- § 24 Abs 1 und 2: Trägt der Mieter Kosten der Anlage? Nach Abs 1, wenn er vertraglich berechtigt ist; nach Abs 2 bei
    Grünanlagen und anderen Anlagen, die allen Mietern zur Verfügung stehen, auch ohne Vereinbarung (RS0070271).
    * @key 10002531/p24/abs2 -/
def traegtKosten (vertraglichBerechtigt fuerAlleVerfuegbar : Bool) : Bool := vertraglichBerechtigt || fuerAlleVerfuegbar

/-- § 24 Abs 1: Anteil an den Betriebskosten der Anlage in Cent: kein Anteil ohne Beitragspflicht; unter dem HeizKG und bei
    anderem Schlüssel `none`.
    * @key 10002531/p24/abs1 -/
def anteil (heizKG vertraglichBerechtigt fuerAlleVerfuegbar andererSchluessel : Bool)
    (nutzflaeche gesamtNutzflaeche gesamtkostenCent : Nat) : Option Nat :=
  if heizKG then none
  else if traegtKosten vertraglichBerechtigt fuerAlleVerfuegbar then
    kostenanteil nutzflaeche gesamtNutzflaeche gesamtkostenCent andererSchluessel
  else some 0

/-- **Befund:** Ohne Berechtigung und ohne Zugang für alle kein Anteil. -/
theorem ohne_berechtigung_kein_anteil (n g k : Nat) : anteil false false false false n g k = some 0 := by
  simp [anteil, traegtKosten]

/-- **Befund:** Unter dem HeizKG gibt § 24 keinen Anteil. -/
theorem heizkg_geht_vor (v f a : Bool) (n g k : Nat) : anteil true v f a n g k = none := by simp [anteil]

/-- **Befund (§ 24 Abs 2):** Für die Grünanlage, die allen offensteht, zahlt auch, wer nichts vereinbart hat. -/
theorem fuer_alle_ohne_vereinbarung : traegtKosten false true = true ∧ traegtKosten false false = false := by decide

/-- **Befund (Beispiel):** Aufzug, 3 000 Euro im Jahr, 60 m² von 600 m²: 300 Euro. -/
theorem aufzug_beispiel : anteil false true false false 60 600 300000 = some 30000 := by decide

/-- § 24 Abs 2a Satz 1: Dürfen Energiekosten pauschal von den Benützern eingehoben werden? Wenn sie ihnen zugeordnet
    werden können; sonst sagt der Satz nichts (`offen`).
    * @key 10002531/p24/abs2a/satz1
    * @nicht-modelliert 10002531/p24/abs2a/satz2: Ausweis in der Abrechnung.
    * @nicht-modelliert 10002531/p24/abs3: Verweis auf § 21 Abs 3 bis 5. -/
def pauschaleEinhebbar (energiekostenZuordenbar : Bool) : Wertung := if energiekostenZuordenbar then .ja else .offen

/-- **Befund:** Münzautomat bei zuordenbaren Kosten. -/
theorem muenzautomat_zulaessig : pauschaleEinhebbar true = .ja ∧ pauschaleEinhebbar false = .offen := by decide

/-- **Befund (RS0069987):** Gemeinsame Benützung allein genügt nicht, sie muss jedem Mieter freistehen. -/
theorem nur_beides_ist_gemeinschaftsanlage :
    istGemeinschaftsanlage .ja .ja = .ja ∧ istGemeinschaftsanlage .ja .nein = .nein ∧ istGemeinschaftsanlage .nein .ja = .nein := by
  decide

end AustrianLawLean.MRG.Gemeinschaftsanlagen
