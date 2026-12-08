import AustrianLawLean.LandesAbg.JagdFischerei
import AustrianLawLean.LandesAbg.Verwaltungsabgaben
import AustrianLawLean.LandesAbg.Umlagen
import AustrianLawLean.LandesAbg.Dienstgeberabgabe

/-!
# Fragen: Landesabgaben, Rest, Teil 2 (Jagd und Fischerei, Verwaltungsabgaben, Umlagen, Wiener Dienstgeberabgabe)

Beispielfragen an die Module von AP 128b. Die Antworten gelten im Modell (siehe Dateikopf der Module). Wo ein geltender Wert nicht gelesen wurde oder kein Landesgesetz gefunden wurde, steht das Modell
auf „nicht gelesen“ oder „nicht gefunden“, nicht auf „gibt es nicht“. Stand 7.12.2026; Änderungen ab 1.1.2027 sind als eigene Fassung oder als eigenes Jahr modelliert. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Landesabgaben2

/-! ## Die Wiener Dienstgeberabgabe bei zehn Wochenstunden -/

open LandesAbg.Dienstgeberabgabe in
/-- **Frage:** Muss ein Wiener Dienstgeber die Dienstgeberabgabe („U-Bahn-Steuer“) für einen 35-jährigen Dienstnehmer zahlen, der genau zehn Stunden in der Woche arbeitet?
    **Antwort:** Nein: Dienstverhältnisse, bei denen die wöchentliche Arbeitszeit das Ausmaß von zehn Stunden nicht übersteigt, sind befreit (§ 3 lit e des Wiener Dienstgeberabgabegesetzes).
    Bei zehn Stunden und einer Minute wären es 2 Euro je angefangene Woche (§ 5), bei zehn abgabepflichtigen Wochen also 20 Euro. -/
theorem frage_wien_zehn_stunden :
    abgabe ⟨false, false⟩ ⟨true, 35, 600, false, false, false⟩ 10 = 0 ∧
    abgabe ⟨false, false⟩ ⟨true, 35, 601, false, false, false⟩ 10 = 2000 := by
  decide

/-! ## Die Steirische Jagdkarte im Jagdjahr 2026/27 -/

open LandesAbg.JagdFischerei in
/-- **Frage:** Kostet die Steirische Jagdkartenabgabe im Jagdjahr 2026/27 schon 38,40 Euro?
    **Antwort:** Nein: Im Jagdjahr 2026/27 gelten noch 27,50 Euro (Jagdkarte), 209,00 Euro (Angehörige von Staaten außerhalb von EU und EWR) und 13,00 Euro (ermäßigte Karte).
    38,40 Euro nennt das Gesetz erst für das Jagdjahr, das am 1. 4. 2027 beginnt; der geltende Wert dafür ist im Modell nicht gelesen. -/
theorem frage_stmk_jagdkarte :
    jagdkartenabgabe .steiermark 2026 .geltend .jahreskarte = .cent 2750 ∧
    jagdkartenabgabe .steiermark 2027 .grundbetrag .jahreskarte = .cent 3840 ∧
    jagdkartenabgabe .steiermark 2027 .geltend .jahreskarte = .geltenderWertNichtGelesen := by
  decide

/-! ## Die Kärntner Verwaltungsabgabe von 1.500 Euro im Einzelfall -/

open LandesAbg.Verwaltungsabgaben in
/-- **Frage:** Darf in Kärnten für einen einzelnen Antrag eine Verwaltungsabgabe von 1.500 Euro vorgeschrieben werden, obwohl das Gesetz den Höchstbetrag mit 872 Euro nennt?
    **Antwort:** Ja, im Rahmen des geltenden Höchstbetrags: Der Betrag des Gesetzes (872 Euro) ist nach der Verordnung LGBl. Nr. 75/2025 auf 1.567 Euro angehoben; 1.500 Euro liegen darunter, 1.568 Euro wären zu viel.
    Ob für den Antrag ein Tarifposten 1.500 Euro vorsieht, sagt das Modell nicht (die Frage betrifft nur den Rahmen). -/
theorem frage_ktn_hoechstbetrag :
    hoechstbetrag .kaernten .stichtag2026 .grundbetrag = .cent 87200 ∧
    hoechstbetrag .kaernten .stichtag2026 .geltend = .cent 156700 ∧
    150000 ≤ 156700 ∧ 156701 > 156700 := by
  decide

/-! ## Die Kärntner Landesumlage 2027 -/

open LandesAbg.Umlagen in
/-- **Frage:** Beträgt die Kärntner Landesumlage der Gemeinden 2027 noch 7 % der ungekürzten Ertragsanteile?
    **Antwort:** Nein: Das Kärntner Gesetz nennt 7,0 %, vermindert um einen Abschlag, der schrittweise ausläuft (2025: 4,2 %, 2026: 4,9 %, 2027: 5,6 %, 2028: 6,3 %); erst ab 2029 sind es 7,0 %.
    Bei Ertragsanteilen von 10 Mio. Euro sind das 2027 560.000 Euro (erfundene Zahl). -/
theorem frage_ktn_landesumlage :
    landesumlageSatz .kaernten 2027 = .hundertstelProzent 560 ∧
    landesumlageSatz .kaernten 2029 = .hundertstelProzent 700 ∧
    landesumlage .kaernten 2027 1000000000 = some 56000000 := by
  decide

/-! ## Die Kärntner Jagdabgabe für Drittstaatsangehörige -/

open LandesAbg.JagdFischerei in
/-- **Frage:** Zahlt ein Jagdpächter, der nicht EU- oder EWR-Bürger ist und keine Eigenjagd hat, in Kärnten dieselbe Jagdabgabe wie ein EU-Bürger mit Hauptwohnsitz im Inland?
    **Antwort:** Nein: Der Satz beträgt in Kärnten 22 vH, für diesen Pächter 30 vH des Jagdwerts. Bei einem Pachtzins von 12.000 Euro (erfundene Zahl) sind das 3.600 statt 2.640 Euro, also 960 Euro mehr. -/
theorem frage_ktn_jagdabgabe :
    jagdabgabe .kaernten ⟨true, true, false⟩ 1200000 = some 264000 ∧
    jagdabgabe .kaernten ⟨false, false, false⟩ 1200000 = some 360000 := by
  decide

end AustrianLawLean.Fragen.Landesabgaben2
