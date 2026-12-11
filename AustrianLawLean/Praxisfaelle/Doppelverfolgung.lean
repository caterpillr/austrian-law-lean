import AustrianLawLean.EMRK.Doppelbestrafung

/-!
# Praxisfall 21: Neues Straferkenntnis mit anderem Tatort nach rechtskräftiger Einstellung: Doppelverfolgungsverbot (Art 4 Abs 1 7. ZP EMRK)

Der VfGH stellt fest, dass die Beschwerdeführerin im Recht verletzt wurde, wegen derselben Sache nicht zweimal verfolgt zu werden: Das Landesverwaltungsgericht hatte das Verwaltungsstrafverfahren wegen eines Verstoßes gegen § 19 TSchG (entlaufene Pferde, Tatzeit 30. 8. 2023, 6:38 Uhr) wegen des unrichtig angegebenen Tatortes rechtskräftig eingestellt; die Behörde erließ danach ein neues Straferkenntnis mit dem richtigen Tatort, und dasselbe Gericht bestätigte es in diesem Punkt (der Kostenbeitrag wurde auf 100 Euro herabgesetzt, ein weiterer Vorwurf eingestellt). Beiden Verfahren liegt dieselbe strafbare Handlung zugrunde, auch der „nunmehr angenommene Tatort“ stand schon beim ersten Erkenntnis fest. Das Modell kommt mit denselben Wertungen auf `verboten` (`Doppelbestrafung.pruefeVerfolgung`).

## Entscheidung

* **Gericht, Geschäftszahl, Datum:** VfGH E3995/2024, 25. 2. 2025 (Erkenntnis)
* **ECLI:** ECLI:AT:VFGH:2025:E3995.2024
* **RIS-Dokumentnummer:** JFT_20250225_24E03995_00 (Rechtssatz: JFR_20250225_24E03995_01)
* **Angewandter Rechtssatz:** VfGH E3995/2024, 25. 2. 2025, Rechtssatz: „Beiden Erkenntnissen des LVwG Nö liegt mit dem Verstoß gegen §19 TSchG durch die Beschwerdeführerin am 30.08.2023, 6:38 Uhr, dieselbe strafbare Handlung zugrunde; auch der nunmehr angenommene Tatort (D.straße 23 statt 21) stand bereits zum Zeitpunkt der Erlassung des ersten Erkenntnisses des LVwG Nö vom 03.05.2024 fest, mit dem jedoch das diesbezügliche Verwaltungsstrafverfahren – rechtskräftig – eingestellt worden ist.“
* **Tragende Stelle (RIS-Volltext, Begründung III. 2. und 3.):** „Art4 Abs1 7. ZPEMRK verbietet die Wiederholung eines Strafverfahrens, welches mit einer endgültigen Entscheidung beendet worden ist. Eine Entscheidung – Freispruch oder Verurteilung – ist dann als endgültig ("final") anzusehen, wenn sie die Wirkung einer res iudicata erlangt hat. Das ist der Fall, wenn sie unwiderruflich ist, dh wenn keine ordentlichen Rechtsmittel mehr vorhanden sind, alle Rechtsmittel ergriffen wurden oder Rechtsmittelfristen ergebnislos verstrichen sind“. Und: „Zudem sind Erkenntnisse von Verwaltungsgerichten endgültige Entscheidungen iSd Art4 Abs1 7. ZPEMRK, weil keine ordentlichen Rechtsmittel gegen diese mehr ergriffen werden können“ (die Revision an den VwGH und die Beschwerde nach Art 144 B-VG gelten nicht als ordentliche Rechtsmittel).

## Sachverhalt

Die Bezirkshauptmannschaft verhängte mit Straferkenntnis vom 18. Jänner 2024 gegen die Beschwerdeführerin, eine Tierhalterin, wegen mehrerer Verwaltungsübertretungen nach dem Tierschutzgesetz Geldstrafen; unter anderem warf sie ihr vor, am 30. August 2023 um 6:38 Uhr seien Pferde aus der unzureichend gesicherten Haltungsanlage am Areal „D.straße 21“ auf öffentliche Straßen entlaufen (§ 19 TSchG). Das Landesverwaltungsgericht gab der Beschwerde mit Erkenntnis vom 3. Mai 2024 Folge, behob das Straferkenntnis und stellte das Verfahren nach § 45 Abs 1 VStG ein, weil die Pferde nicht aus der Anlage D.straße 21, sondern von einer Koppel in der D.straße 23 entkommen waren; das Erkenntnis blieb unangefochten und wurde rechtskräftig. Das Gericht wies darauf hin, es stehe der Behörde frei, innerhalb der Verfolgungsverjährungsfrist eine neue Tatanlastung mit dem tatsächlichen Tatort zu richten. Die Behörde erließ am 3. Juni 2024 ein neues Straferkenntnis (zwei Geldstrafen zu je 1.000 Euro, Kostenbeitrag 400 Euro), das die Tat mit dem Tatort D.straße 23 beschrieb. Das Landesverwaltungsgericht gab der Beschwerde am 6. September 2024 hinsichtlich dieses Vorwurfs keine Folge und verneinte den Einwand der Doppelverfolgung. Die Beschwerdeführerin erhob Beschwerde nach Art 144 B-VG.

## Wertungen des Gerichts

* **Dieselbe Tat:** Verstoß gegen § 19 TSchG durch dasselbe Verhalten am 30. 8. 2023 um 6:38 Uhr; der andere Tatort ändert daran nichts, weil er schon beim ersten Erkenntnis feststand. Das Modell setzt `dieselbeTat := ja` (**Wertung des VfGH**, nicht aus Zahlen abgeleitet).
* **Endgültig:** Das Erkenntnis des Landesverwaltungsgerichts vom 3. 5. 2024 ist unwiderruflich, weil keine ordentlichen Rechtsmittel mehr bestehen (`Doppelbestrafung.endgueltig`).
* **Strafverfahren:** Beide Verfahren sind Verwaltungsstrafverfahren und gelten für Art 4 des 7. ZP als Strafverfahren (die Erklärung Österreichs ist nach der Rechtsprechung ungültig, siehe `Doppelbestrafung.erklaerung_nicht_massgeblich`).
* **Kein Wiederaufnahmegrund, keine Komplementarität:** Das Gericht prüft beides nicht; die zweite Verfolgung beruht auf keinem neuen Beweis, sondern auf dem schon bekannten anderen Tatort. Das Modell nimmt `nein` an (**Annahme des Modells**, vom VfGH nicht ausdrücklich geprüft).

## Ergebnis

Spruch: Die Beschwerdeführerin ist durch das angefochtene Erkenntnis im Recht gemäß Art 4 Abs 1 7. ZP EMRK, wegen derselben Sache nicht zweimal verfolgt zu werden, verletzt worden; das Erkenntnis wird aufgehoben; das Land hat die Prozesskosten von 2.616 Euro zu ersetzen. Modell: Alle Voraussetzungen `ja`, beide Ausnahmen `nein`: `verboten` (`pruefeVerfolgung`); die Verfolgung ist damit nicht zulässig, gleich was die VStG-Regel sagt (`zweiteVerfolgungZulaessig`, `art4_geht_vor`).

## Verwendete Module

* `AustrianLawLean.EMRK.Doppelbestrafung`: `Verfolgung`, `pruefeVerfolgung`, `endgueltig`, `zweiteVerfolgungZulaessig`

## Nicht nachgerechnet

* Ob die zweite Verfolgung nach dem Verwaltungsstrafrecht noch innerhalb der Verfolgungsverjährungsfrist lag (§ 31 VStG), die Höhe der Strafen und der Kosten, die übrigen Spruchpunkte.
* Die Rechtsprechung des EGMR zum Begriff derselben Tat (nicht gelesen); der VfGH stützt sich hier auf die Identität der Tat nach Zeit, Handlung und Gesetzesverstoß.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Praxisfaelle.Doppelverfolgung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.EMRK.Doppelbestrafung

/-- Die zweite Verfolgung im Fall: beide Verfahren Verwaltungsstrafverfahren, das erste ist endgültig beendet (keine ordentlichen Rechtsmittel mehr), dieselbe Tat (Wertung des VfGH), derselbe Staat, keine Wiederaufnahme, keine Komplementarität (Annahmen des Modells). -/
def fall : Verfolgung :=
  { erstes := .verwaltungsstraf, zweites := .verwaltungsstraf, endgueltig := endgueltig true false false,
    dieselbeTat := .ja, selberStaat := .ja, wiederaufnahme := .nein, komplementaer := .nein }

/-- **Frage:** Darf die Behörde nach dem rechtskräftigen Einstellungserkenntnis dieselbe Tat mit dem richtigen Tatort noch einmal verfolgen? **Antwort:** Nein: Beide Verwaltungsstrafverfahren betreffen dieselbe Tat (§ 19 TSchG, 30. 8. 2023, 6:38 Uhr), das erste ist endgültig beendet, und es greift keine Ausnahme: Art 4 Abs 1 des 7. ZP verbietet die zweite Verfolgung (VfGH E3995/2024), gleich was die VStG-Regel sagt. -/
theorem zweite_verfolgung_verboten :
    pruefeVerfolgung fall = .verboten ∧
    zweiteVerfolgungZulaessig .ja fall = .nein := by decide

/-- **Frage:** Wäre das Ergebnis dasselbe, wenn das erste Erkenntnis noch nicht endgültig gewesen wäre (offene Rechtsmittelfrist, kein Rechtsmittel ergriffen)? **Antwort:** Nein: Dann ist die Voraussetzung „endgültig“ feststehend nicht erfüllt, und Art 4 ist nicht erfasst (nicht: die Verfolgung ist zulässig, siehe `Doppelbestrafung.Ergebnis`). Sobald die Frist ergebnislos verstrichen ist, ist die Entscheidung endgültig, und das Verbot greift. Die Grenze gilt beidseitig. -/
theorem endgueltigkeit_grenze :
    endgueltig false false false = .nein ∧ endgueltig false false true = .ja ∧
    pruefeVerfolgung { fall with endgueltig := endgueltig false false false } = .nichtErfasst ∧
    pruefeVerfolgung { fall with endgueltig := endgueltig false false true } = .verboten := by decide

/-- **Frage:** Und wenn offen ist, ob es dieselbe Tat ist, und wenn feststeht, dass es eine andere Tat ist? **Antwort:** Ist es offen, ist das Ergebnis `offen`: weder verboten noch zulässig (`zweiteVerfolgungZulaessig` ist nie `ja`). Steht fest, dass es eine andere Tat ist (etwa eine andere Koppel zu einer anderen Zeit), ist Art 4 nicht erfasst. Der Tatort allein macht die Tat nicht zu einer anderen, wenn Zeit, Handlung und Verstoß dieselben sind (VfGH E3995/2024). -/
theorem dieselbe_tat_offen_oder_nein :
    pruefeVerfolgung { fall with dieselbeTat := .offen } = .offen ∧
    zweiteVerfolgungZulaessig .ja { fall with dieselbeTat := .offen } ≠ .ja ∧
    pruefeVerfolgung { fall with dieselbeTat := .nein } = .nichtErfasst := by decide

/-- **Frage:** Ändert sich etwas, wenn die Wiederaufnahme zulässig wäre (neue Tatsachen)? **Antwort:** Ja: Mit zulässiger Wiederaufnahme nach Art 4 Abs 2 ist die zweite Verfolgung nicht verboten (`ausgenommen`). Im Fall gibt es keine neue Tatsache, nur einen schon bekannten anderen Tatort. -/
theorem wiederaufnahme_aendert :
    pruefeVerfolgung { fall with wiederaufnahme := .ja } = .ausgenommen .wiederaufnahme ∧
    pruefeVerfolgung { fall with wiederaufnahme := .offen } = .offen := by decide

end AustrianLawLean.Praxisfaelle.Doppelverfolgung
