import AustrianLawLean.BTVG.Ratenplan
import AustrianLawLean.BTVG.Ruecktritt

/-!
# Fall: Die Neubauwohnung vom Bauträger, Rücktritt, Raten und Mängel

## Sachverhalt

Eine Käuferin (Verbraucherin) kauft 2026 (nach dem 30. Juni 2008, `BTVG.Uebergang.regime`) von einer Bauträgerin eine noch zu errichtende Eigentumswohnung mit 85,40 m²
Nutzfläche um 420 000 Euro. Vereinbart sind die Zahlung nach Ratenplan B und die grundbücherliche Sicherstellung durch
Anmerkung der Einräumung von Wohnungseigentum; die Gewährleistung ist nicht durch Garantie oder Versicherung gesichert. Der
Fall nimmt an, dass die Sicherung vollständig vorliegt (auch die Lastenfreiheit nach § 9 Abs 3 BTVG und die übrigen
Voraussetzungen: die Anmerkung allein genügt nach OGH RS0132311 nicht); ohne sie wäre nach § 7 Abs 4 BTVG nichts fällig, ohne die
eingetragene Anmerkung auch nach § 37 Abs 1 WEG 2002 nicht. Den
vollständigen Vertragsinhalt hatte die Käuferin vier Tage vor ihrer Unterschrift bekommen, die schriftliche Belehrung über das
Rücktrittsrecht aber erst 20 Tage nach dem Zustandekommen des Vertrags.

Drei Fragen stellen sich nacheinander:

1. Am 30. Tag nach Vertragsschluss überlegt die Käuferin, zurückzutreten. Geht das noch?
2. Sie bleibt beim Vertrag. Nach Fertigstellung von Rohbau und Dach verlangt die Bauträgerin, dass insgesamt 180 000 Euro
   gezahlt sind, und die Käuferin zahlt. Erst 50 Tage später sind auch die Rohinstallationen fertig. Was kann sie
   zurückfordern, wenn sie das nach 120 Tagen merkt?
3. Nach Fertigstellung der Gesamtanlage sind 98 vom Hundert fällig, die Bauträgerin behebt aber erhebliche Mängel in der
   Wohnung nicht, obwohl die Käuferin die Behebung zulässt.
   Muss die Käuferin die bei Fertigstellung der Gesamtanlage fällige Rate (lit f) jetzt zahlen?

## Was der Fall zeigt

* **Geltungsbereich:** Maßgeblich sind die Zahlungen vor der Fertigstellung. Nach Ratenplan B sind bis zur
  Bezugsfertigstellung 89 vom Hundert vereinbart, 373 800 Euro; das liegt weit über 150 Euro je m² (bei 85,40 m² 12 810 Euro).
  Das BTVG gilt (§ 1 Abs 1, `kaeuferin_btvg`).
* **Rücktritt:** Vier Tage Vorlauf sind weniger als eine Woche, das Rücktrittsrecht nach § 5 Abs 1 entsteht. Die Frist
  beginnt erst mit der Belehrung an Tag 20 und läuft bis Tag 34 (Zählung nach § 902 ABGB, Lesart); an Tag 30 ist der Rücktritt
  rechtzeitig. An Tag 35 bis 38 hängt es davon ab, ob Tag 34 ein freier Tag ist und sich das Ende verschiebt (das Modell
  entscheidet es nicht); an Tag 39 wäre er jedenfalls verspätet (`kaeuferin_ruecktritt`).
* **Verfrühte Zahlung:** Nach Rohbau und Dach sind nach Plan B höchstens 40 vom Hundert fällig, also 168 000 Euro; 180 000 Euro
  sind verfrüht (`kaeuferin_verfrueht`, OGH RS0132450). Dass nur der Teil über dem Höchstbetrag, 12 000 Euro, verfrüht ist, ist die
  Rechnung des Modells (Anwendung, nicht Aussage des Rechtssatzes; die Höhe des zurückzufordernden Betrags ist nicht modelliert).
  Weil die nächste Rate inzwischen (nach 50 Tagen) fällig geworden ist,
  bleibt nach OGH RS0129152 kein Kapitalanspruch, aber Zinsen (Basiszinssatz plus acht Prozentpunkte, § 14 Abs 1) auf diesen
  Teil für die 50 Tage bis zur Fälligkeit (`kaeuferin_rueckforderung`, rechnet nur die Tage und das Kapital, nicht den Betrag). Nach den Rohinstallationen wären 60 vom Hundert, 252 000 Euro,
  fällig; die 180 000 Euro liegen dann darunter.
* **Mängel:** Die bei Fertigstellung der Gesamtanlage fällige Rate (lit f) ist fällig, die Käuferin darf sie als
  Verbraucherin nach OGH RS0129938 trotzdem zurückhalten (`kaeuferin_maengel`). Angenommen ist die Wertung, dass die Mängel
  ins Gewicht fallen und das Zurückhalten keine Schikane ist (OGH 1 Ob 121/14x, 4 Ob 128/23m).

## Verwendete Normen

§§ 1, 5, 7, 9, 10, 14 BTVG; § 37 Abs 1 WEG 2002; § 902 ABGB (Lesart zur Fristberechnung); OGH RS0129938 mit 1 Ob 121/14x und 4 Ob 128/23m, RS0129152,
RS0132450, RS0132311. Wortlaut und Quellen in
`BTVG/Ratenplan.lean` und `BTVG/Ruecktritt.lean`.

## Nicht modelliert

Die Höhe der Zinsen in Euro (der Basiszinssatz ist Eingabe); ob die Mängel ins Gewicht fallen und ob die Zurückbehaltung zur
Schikane ausartet, ist die Wertung, die der Fall mit `ja` annimmt; wie viel zurückbehalten werden darf,
ob sich ein Fristende von einem Samstag, Sonntag oder Feiertag verschiebt (§ 903 Satz 3 ABGB, Art 5 des Fristenübereinkommens; `pruefen` lässt die vier
Tage danach ohne Kalender offen, `pruefenKalender` entscheidet nach Art 5), die Folgen eines Rücktritts.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Neubauwohnung vom Bauträger (BTVG) | `kaeuferin_ruecktritt`, `kaeuferin_verfrueht`, `kaeuferin_rueckforderung`, `kaeuferin_maengel`

namespace AustrianLawLean.Faelle.Neubauwohnung

open BTVG.Ratenplan

/-- Preis in Cent. -/
def preis : Nat := 42000000

/-- § 1 Abs 1: Bei 85,40 m² (8 540 Hundertstel m²) liegt die Schwelle bei 12 810 Euro; die 373 800 Euro, die vor der
    Bezugsfertigstellung zu zahlen sind, liegen darüber, 12 810 Euro genau nicht, ein Cent mehr schon. -/
theorem kaeuferin_btvg :
    anwendbar 37380000 8540 = true ∧ anwendbar 1281000 8540 = false ∧ anwendbar 1281001 8540 = true := by decide

/-- § 5 Abs 1 und 2: vier Tage Vorlauf, Belehrung an Tag 20, Rücktritt an Tag 30 rechtzeitig, rechnerische Frist bis Tag 34;
    Tag 35 offen (ohne Kalender weiß das Modell nicht, ob Tag 34 ein freier Tag ist; mit Kalender `BTVG.Ruecktritt.pruefenKalender`), Tag 39 verspätet. -/
theorem kaeuferin_ruecktritt :
    BTVG.Ruecktritt.pruefen (some 4) (some 20) 30 = .rechtzeitig ∧
    BTVG.Ruecktritt.pruefen (some 4) (some 20) 34 = .rechtzeitig ∧
    BTVG.Ruecktritt.pruefen (some 4) (some 20) 35 = .offen ∧
    BTVG.Ruecktritt.pruefen (some 4) (some 20) 39 = .verspaetet := by decide

/-- § 10 Abs 2 Z 2 lit a und b: 180 000 Euro nach Rohbau und Dach sind verfrüht, 168 000 Euro wären die Grenze; nach den
    Rohinstallationen liegen die 180 000 Euro im Rahmen. -/
theorem kaeuferin_verfrueht :
    pruefen (gesichert .b preis 18000000 .rohbauDach) = .ueberschritten ∧
    pruefen (gesichert .b preis 16800000 .rohbauDach) = .eingehalten ∧
    pruefen (gesichert .b preis 18000000 .rohinstallationen) = .eingehalten := by decide

/-- § 14 Abs 1 mit OGH RS0129152: Zahlung an Tag 0, Fälligkeit an Tag 50, geltend gemacht an Tag 120: kein Kapital, 50 Zinstage. -/
theorem kaeuferin_rueckforderung : rueckforderung 0 120 (some 50) = { kapital := false, zinsTage := 50 } := by decide

/-- OGH RS0129938: Die Rate nach lit f (98 vom Hundert erreicht) ist fällig, aber zurückzuhalten, solange die Mängel nicht behoben
    sind (Wertung `ja`: ins Gewicht fallende Mängel, keine Schikane). -/
theorem kaeuferin_maengel :
    pruefen (gesichert .b preis 41160000 .gesamtanlage) = .eingehalten ∧
    zahlungVerlangbar (pruefen (gesichert .b preis 41160000 .gesamtanlage)) true .ja true = .zurueckbehaltung := by decide

end AustrianLawLean.Faelle.Neubauwohnung
