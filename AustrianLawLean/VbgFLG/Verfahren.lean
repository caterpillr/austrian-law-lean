import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Flurverfassung.Zustimmung
import AustrianLawLean.Flurverfassung.Fassung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Vorarlberger Flurverfassungsgesetz: Zustimmung nach Fläche, Einzelteilung, Antragsfrist des Naturschutzanwalts

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Flurverfassungsgesetz (Vorarlberg; Gesetzesnummer 20000588), Gesamtfassung abgerufen am 24. Dezember 2026, Stammfassung
(Vorarlberg) 6. Februar 1979. Dokumentnummern: § 15 `LVB40007694`, § 16a `LVB40045101`, § 16b `LVB40045093`, § 22 `LVB40007761`,
§ 40 `LVB40007708`; Vorfassung § 16a `LVB40042417`. Agrarverfahrensgesetz § 1 `NOR40151826`, AVG § 33 `NOR40254631`.

Wortlaut (Auszug):

* § 22 Abs 1 lit d: „mindestens zwei Drittel der Parteien, gewichtet nach der Fläche ihrer Abfindungsgrundstücke, der vorläufigen
  Übernahme zugestimmt haben, wobei diejenigen, die keine Erklärung abgeben, als zustimmend zu werten sind.“
* § 40 Abs 3: „mindestens ein Drittel, bei Waldgrundstücken mindestens zwei Drittel der bekannten Teilgenossen hiefür erklären.“
* § 16b Abs 2 Satz 1: „Der Naturschutzanwalt kann innerhalb von sechs Wochen ab Zustellung die Feststellung beantragen, ob für
  das Vorhaben eine Umweltverträglichkeitsprüfung nach diesem Gesetz durchzuführen ist.“
* Agrarverfahrensgesetz § 1: „Im Verfahren in den Angelegenheiten der Bodenreform vor der Agrarbehörde gilt, soweit im Folgenden
  nichts anderes bestimmt ist, das Allgemeine Verwaltungsverfahrensgesetz 1991, BGBl. Nr. 51/1991, mit Ausnahme des § 78.“

Modelliert werden drei Stellen: das Zustimmungsquorum zur vorläufigen Übernahme, gewichtet nach der Fläche (§ 22 Abs 1 lit d),
das Quorum der Einzelteilung (§ 40 Abs 3) und die Frist des Naturschutzanwalts für den Antrag auf Feststellung der UVP-Pflicht
(§ 16b Abs 2). Die Umlage nach dem Wert der Abfindungsansprüche (§ 15 Abs 2) und die UVP-Schwellen (§ 16a Abs 2) sind nicht modelliert.

## Geltungsbeginn

Nach RIS „ab“: § 15, § 40 seit der Stammfassung vom 6. Februar 1979; § 22 in der geltenden Fassung seit 1. Jänner 2014 (davor
`offen`, Funktion `zustimmungFlaecheAm`); § 16a und § 16b seit 16. Juli 2025 (Anmerkung bei § 16a: zuletzt geändert durch LGBl. Nr. 37/2025;
davor `offen`, Funktion `antragInFristAm`). Gelesen: § 111 (Inkrafttreten, Übergang vom Gesetz von 1921), § 113 Abs 1 (Novelle
LGBl. Nr. 4/2022, in Kraft 1. Juli 2022), § 109 Abs 1 (Übertretungen) und § 92 (Übergangsverfügungen). Verglichen am 24. Dezember 2026: Die bis 25. Juni 2002 und bis 31. Dezember 2013 geltenden Fassungen des § 22 enthalten die Gewichtung nach der Fläche im
selben Wortlaut; `zustimmungFlaecheAm` gibt vor 2014 dennoch `offen`, weil diese Fassungen nicht im Ganzen modelliert sind. Vor dem
16. Juli 2025 stand das Antragsrecht in § 16a Abs 4 (gelesen in der am 15. Juli 2025 geltenden Fassung, `LVB40042417`): „Der
Naturschutzanwalt kann innerhalb von sechs Wochen ab Zustellung die Feststellung beantragen, ob für das Vorhaben eine
Umweltverträglichkeitsprüfung durchzuführen ist.“ Diese Vorfassung ist nicht modelliert, deshalb `offen`; ältere Fassungen von
§ 16a sind nicht gelesen. Zu § 40 zeigt das RIS keine frühere Fassung.

## Lesarten

* **Gewicht Fläche (Lesart):** „gewichtet nach der Fläche ihrer Abfindungsgrundstücke“ wird so gelesen, dass jede Partei mit der
  Fläche ihrer Abfindungsgrundstücke zählt (in Ar), nicht mit einer Stimme.
* **Teilgenossen gezählt nach Köpfen (Lesart):** „der bekannten Teilgenossen“ wird als Zahl der Personen gelesen, die bekannt sind;
  das Gesetz sagt nicht, ob Miteigentümer einzeln zählen.
* **Ende der sechs Wochen (Lesart):** Das rechnerische Ende ist der gleiche Wochentag sechs Wochen nach der Zustellung. Über
  § 1 Agrarverfahrensgesetz gilt das AVG: Fällt dieses Ende auf einen Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember,
  endet die Frist am nächsten Tag, der keiner dieser Tage ist (§ 33 Abs 2 AVG). Den Postlauf rechnet § 33 Abs 3 AVG nicht ein:
  Es genügt, den Antrag rechtzeitig zur Post zu geben.
* **Miteigentum und Teilübernahme (Lesart):** Wie Miteigentümer einer Abfindung zählen und ob bei einer teilweisen Übernahme nur
  über die betroffene Fläche gezählt wird, ist offen; der Aufrufer gibt die Flächen an.
* **Wald und anderes gemischt (Lesart):** § 40 Abs 3 regelt nicht, welches Quorum für ein Grundstück gilt, das nur teilweise Wald
  ist; der Aufrufer entscheidet `wald`.

## Rechtsprechung

Abgefragt: `ris.py judikatur "Flurverfassungsgesetz" --gericht Lvwg` (0 Treffer) und `judikatur "Flurverfassungs-Landesgesetz" --gericht Vwgh` (0 Treffer). Zu § 16b Abs 2, § 22 Abs 1 lit d und § 40 Abs 3 gibt es also keine Entscheidung unter diesen Abfragen. Die Wortsuche ‚Flurverfassung‘ beim Verwaltungsgerichtshof
(RIS-Webseite, 24. Dezember 2026) ist nicht durchgesehen. Nach der Norm ‚FlVfLG Vlbg 1979‘
gesucht: zu § 16b und § 22 keine Treffer; zu § 40 zwei Rechtssätze (1990, 1996) zur Parteistellung eines Proponentenkomitees,
keiner zum Quorum nach Abs 3. Das Modell folgt dem Wortlaut.

## Befunde

* **Gewichtung ändert das Ergebnis (`flaeche_nicht_koepfe`):** Eine Partei mit 70 von 100 Ar erreicht das Quorum nach Fläche
  allein; nach Köpfen (eins von drei) wäre es verfehlt. Die Zählweise entscheidet.
* **Einzelteilung mit einem Drittel (`einzelteilung_grenze`):** Bei sechs bekannten Teilgenossen genügen zwei Erklärungen, eine nicht;
  im Wald genügen vier, drei nicht (zwei Drittel).
* **Ende an einem freien Tag (`antrag_frist_samstag`):** Zum Beispiel: Fällt das Ende der sechs Wochen auf Samstag, den 18. April 2026,
  ist ein Antrag am folgenden Montag noch rechtzeitig, am Dienstag nicht mehr.

## Nicht modelliert

* § 16b Abs 2 Satz 2 (die Behörde entscheidet binnen drei Monaten) und § 16b Abs 1 (Information der Behörden): nicht modelliert.
  Die drei Monate sind eine Monatsfrist ohne Fristende-Baustein im Modell.
* § 22 Abs 1 lit a bis c und § 22 Abs 2 (Abstecken, Erläuterung der Abfindungen): nicht modelliert.
* § 40 Abs 1 und 2 (Verweis auf § 36 Abs 3, die wirtschaftlichen Voraussetzungen der Einzelteilung): nicht modelliert.
* § 40 Abs 3 Satz 2 (Ausscheidung einzelner Mitglieder: der Antrag der Ausscheidenden genügt): nicht modelliert; die Funktion
  `einzelteilungZustimmung` gilt nur für die Auflösung.
* § 62 (Ausgleichung nicht berücksichtigter Verhältnisse) und § 73 (Satzungen der Agrargemeinschaften): nicht modelliert.
* Frühere Fassungen: außer den unter Geltungsbeginn genannten nicht untersucht; das Modell gilt für die Fassung vom 24. Dezember 2026.
* § 15 Abs 2 (Aufbringung des Grundes nach den Abfindungsansprüchen) und § 16a Abs 2 (UVP-Schwellen, auch bei Änderung oder Erweiterung
  eines Plans): nicht modelliert.
* § 16b Abs 2 Satz 3 (Feststellung von Amts wegen): nicht modelliert.
* Sinngemäße Anwendung des § 22 in Flurbereinigung (§ 29) und Teilung (§ 50 Abs 1, § 67): nicht modelliert.
-/

-- Modultabelle: § 22 Abs 1 lit d, § 40 Abs 3, § 16b Abs 2 Vbg. FlurverfassungsG (Zustimmung nach Fläche, Einzelteilung, Antragsfrist) | `flaeche_nicht_koepfe`, `einzelteilung_grenze`, `antrag_frist_samstag`

namespace AustrianLawLean.VbgFLG.Verfahren

open AustrianLawLean.Flurverfassung.Zustimmung (zweiDrittelZustimmung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Ende Regel Fristfunktion argKalender)

/-- § 22 Abs 1 lit d Vbg.: mindestens zwei Drittel, gewichtet nach der Fläche der Abfindungsgrundstücke (Lesart: Fläche in Ar).
`flaecheZustimmend` ist die Fläche der zustimmenden und schweigenden Parteien, `flaecheGesamt` die aller Übernehmenden (Lesart: die Bestimmung spricht von „der Parteien“ und nennt keine Übernehmenden). -/
def zweiDrittelFlaeche (flaecheZustimmend flaecheGesamt : Nat) : Bool :=
  decide (0 < flaecheGesamt ∧ flaecheZustimmend ≤ flaecheGesamt ∧ 2 * flaecheGesamt ≤ 3 * flaecheZustimmend)

/-- Zustimmung nach Fläche für einen Stichtag (§ 22 Abs 1 lit d): die geltende Fassung gilt ab dem
1. Jänner 2014 (RIS „ab“ von § 22); davor `offen`, auch wenn frühere Fassungen dieselbe Gewichtung enthalten. -/
def zustimmungFlaecheAm (stichtag flaecheZustimmend flaecheGesamt : Nat) : AustrianLawLean.Grundlagen.Wertung.Wertung :=
  AustrianLawLean.Flurverfassung.Fassung.ausFassung 20140101 stichtag
    (AustrianLawLean.Grundlagen.Wertung.Wertung.ofBool (zweiDrittelFlaeche flaecheZustimmend flaecheGesamt))

/-- § 40 Abs 3 Vbg., nur das Quorum (die übrigen Voraussetzungen der §§ 40 und 41 sind nicht geprüft): mindestens ein Drittel der bekannten Teilgenossen erklärt die Auflösung
(`3 · erklaert ≥ bekannt`). Bei Waldgrundstücken zwei Drittel (`wald`). -/
def einzelteilungZustimmung (erklaert bekannt : Nat) (wald : Bool) : Bool :=
  decide (0 < bekannt ∧ erklaert ≤ bekannt) &&
    (if wald then decide (2 * bekannt ≤ 3 * erklaert) else decide (bekannt ≤ 3 * erklaert))

/-- Stichtag vor 2014: die Gewichtung nach Fläche ist offen, auch wenn 70 von 100 Ar genügen würden. -/
theorem zustimmung_flaeche_vor_2014 : zustimmungFlaecheAm 20131231 70 100 = .offen :=
  AustrianLawLean.Flurverfassung.Fassung.ausFassung_vor _

/-- Am 1. Jänner 2014 gilt die Gewichtung nach Fläche: 70 von 100 Ar genügen. -/
theorem zustimmung_flaeche_ab_2014 : zustimmungFlaecheAm 20140101 70 100 = .ja := by
  decide

/-- Gewicht nach Fläche (§ 22 Abs 1 lit d): eine Partei mit 70 von 100 Ar genügt allein, nach Köpfen (eins von drei) nicht. -/
theorem flaeche_nicht_koepfe :
    zweiDrittelFlaeche 70 100 = true ∧ zweiDrittelZustimmung 1 2 0 = false := by
  decide

/-- Gewicht nach Fläche, Grenze: 66 von 100 Ar genügen nicht (2 · 100 > 3 · 66), 67 genügen (2 · 100 ≤ 3 · 67 = 201). -/
theorem vbg_flur_flaeche_grenze :
    zweiDrittelFlaeche 66 100 = false ∧ zweiDrittelFlaeche 67 100 = true := by
  decide

/-- Einzelteilung (§ 40 Abs 3): sechs bekannte Teilgenossen, zwei Erklärungen genügen, eine nicht; im Wald vier, drei nicht. -/
theorem einzelteilung_grenze :
    einzelteilungZustimmung 2 6 false = true ∧ einzelteilungZustimmung 1 6 false = false ∧
    einzelteilungZustimmung 4 6 true = true ∧ einzelteilungZustimmung 3 6 true = false := by
  decide

/-- Ende der Frist des § 16b Abs 2 Satz 1 Vbg. (sechs Wochen ab Zustellung): der rechnerische Tag (gleicher Wochentag sechs Wochen
später), an einem Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember der nächste andere Tag (§ 33 Abs 2 AVG, anwendbar nach
§ 1 Agrarverfahrensgesetz). `none` für eine Zustellung vor 2000 (der Kalender zählt sie nicht). -/
def antragsfristEnde (zustellung : Datum) : Option Ende :=
  if zustellung.jahr < 2000 then none
  else some ((Fristfunktion.handlung Regel.avg33).ende argKalender (zustellung.toTag + 42))

/-- Rechtzeitigkeit des Antrags des Naturschutzanwalts (§ 16b Abs 2 Satz 1 Vbg.) für einen Stichtag (Fassung ab 16. Juli 2025,
davor `offen`; ebenso für Daten vor 2000, die der Kalender nicht zählt): `ja` bis zum Ende der Frist, danach `nein`.
`antrag` ist der für die Rechtzeitigkeit maßgebliche Tag: bei Postsendung die Übergabe an den Zustelldienst, nicht das Einlangen
(§ 33 Abs 3 AVG). Ein Tag vor der Zustellung ergibt `ja` (Lesart: ein früher gestellter Antrag ist nicht verspätet). -/
def antragInFristAm (stichtag : Nat) (zustellung antrag : Datum) : AustrianLawLean.Grundlagen.Wertung.Wertung :=
  if antrag.jahr < 2000 then .offen
  else match antragsfristEnde zustellung with
    | none => .offen
    | some e => AustrianLawLean.Flurverfassung.Fassung.ausFassung 20250716 stichtag (e.rechtzeitig antrag.toTag)

/-- Stichtag vor dem 16. Juli 2025: die Frist ist offen, auch am Tag nach der Zustellung. -/
theorem antrag_frist_vor_2025 :
    antragInFristAm 20250715 ⟨2025, 7, 1⟩ ⟨2025, 7, 2⟩ = .offen := by
  decide

/-- Frist des Naturschutzanwalts, Ende an einem Werktag: Zustellung am Montag, 2. März 2026, Ende am Montag, 13. April 2026;
an diesem Tag rechtzeitig, am 14. April nicht mehr. -/
theorem vbg_antrag_frist_grenze :
    antragInFristAm 20260302 ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ = .ja ∧
    antragInFristAm 20260302 ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ = .nein := by
  decide

/-- Am 16. Juli 2025 gilt die neue Fassung: ein Antrag am Tag nach der Zustellung ist rechtzeitig. -/
theorem antrag_frist_ab_2025 :
    antragInFristAm 20250716 ⟨2025, 7, 1⟩ ⟨2025, 7, 2⟩ = .ja := by
  decide

/-- Ende an einem Samstag: Zustellung am Samstag, 7. März 2026, rechnerisches Ende am Samstag, 18. April 2026; die Frist endet am
Montag, 20. April. -/
theorem antrag_frist_samstag :
    antragInFristAm 20260307 ⟨2026, 3, 7⟩ ⟨2026, 4, 20⟩ = .ja ∧
    antragInFristAm 20260307 ⟨2026, 3, 7⟩ ⟨2026, 4, 21⟩ = .nein := by
  decide

/-- Ende an einem Sonntag: Zustellung am Sonntag, 8. März 2026, rechnerisches Ende am Sonntag, 19. April; die Frist endet am
Montag, 20. April. -/
theorem antrag_frist_sonntag :
    antragInFristAm 20260308 ⟨2026, 3, 8⟩ ⟨2026, 4, 20⟩ = .ja ∧
    antragInFristAm 20260308 ⟨2026, 3, 8⟩ ⟨2026, 4, 21⟩ = .nein := by
  decide

/-- Ende an einem Feiertag: Zustellung am Freitag, 20. März 2026, rechnerisches Ende am Staatsfeiertag, Freitag, 1. Mai; die Frist
endet am Montag, 4. Mai. -/
theorem antrag_frist_feiertag :
    antragInFristAm 20260320 ⟨2026, 3, 20⟩ ⟨2026, 5, 4⟩ = .ja ∧
    antragInFristAm 20260320 ⟨2026, 3, 20⟩ ⟨2026, 5, 5⟩ = .nein := by
  decide

/-- Ränder der Quoren: die ganze Fläche und genau zwei Drittel genügen; ohne Fläche oder Teilgenossen nichts. -/
theorem vbg_quoren_raender :
    zweiDrittelFlaeche 1 1 = true ∧
    zweiDrittelFlaeche 2 3 = true ∧
    zweiDrittelFlaeche 0 0 = false ∧
    einzelteilungZustimmung 1 1 false = true ∧
    einzelteilungZustimmung 0 0 false = false ∧
    einzelteilungZustimmung 1 4 false = false := by
  decide

/-- Daten vor 2000 zählt der Kalender nicht (`offen`), ab 2000 rechnet er. -/
theorem vbg_antrag_kalender :
    antragInFristAm 20250716 ⟨1999, 12, 1⟩ ⟨2000, 1, 3⟩ = .offen ∧
    antragInFristAm 20250716 ⟨2000, 1, 3⟩ ⟨1999, 12, 31⟩ = .offen ∧
    antragInFristAm 20250716 ⟨2000, 1, 3⟩ ⟨2000, 1, 4⟩ = .ja := by
  decide

end AustrianLawLean.VbgFLG.Verfahren
