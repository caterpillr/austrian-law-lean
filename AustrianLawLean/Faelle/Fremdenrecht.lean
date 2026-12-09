import AustrianLawLean.FPG.Aufenthalt
import AustrianLawLean.FPG.Rueckkehr
import AustrianLawLean.FPG.Ausreisefrist
import AustrianLawLean.FPG.Einreiseverbot
import AustrianLawLean.FPG.Abschiebung
import AustrianLawLean.FPG.EWRMassnahmen
import AustrianLawLean.FPG.Schubhaft
import AustrianLawLean.FPG.SchubhaftDauer
import AustrianLawLean.FPG.Strafen
import AustrianLawLean.BFAVG.Privatleben
import AustrianLawLean.BFAVG.Beschwerde
import AustrianLawLean.BFAVG.Schubhaftkontrolle

/-!
# Fall: Drei Personen im Fremdenpolizeirecht (Rückkehrentscheidung, Schubhaft, Aufenthaltsverbot)

**Fiktiver Fall.** Alle Personen, Behörden und Zahlen sind erfunden; es gibt keinen Bezug zu einem wirklichen Fall. Die Fristen sind nach den Regeln der Module gerechnet (siehe die Dateiköpfe von `FPG.Ausreisefrist`, `FPG.SchubhaftDauer`, `BFAVG.Beschwerde` und `BFAVG.Schubhaftkontrolle`; die Berechnung nach §§ 32 und 33 AVG ist dort als Lesart
ausgewiesen). Wertungen wie Fluchtgefahr, Gefährdung und Interessenabwägung sind im Fall als gegeben angenommen.

## Sachverhalt

**Teil A.** Person A ist Drittstaatsangehörige und lebt seit vier Jahren in Österreich. Ihr Aufenthaltstitel ist am 30. September 2026 abgelaufen; einen Verlängerungsantrag hat sie nicht gestellt, sie ist nicht geduldet, hat keine Frist für die freiwillige Ausreise erhalten und hat keinen Antrag auf internationalen Schutz gestellt.
Fragen:

1. Hält sich Person A am 9. Dezember 2026 rechtmäßig im Bundesgebiet auf?
2. Welchen Strafrahmen hat die Verwaltungsübertretung des nicht rechtmäßigen Aufenthalts, was ändert eine frühere Bestrafung, und kann die Behörde mit Organstrafverfügung 500 Euro verlangen?
3. Das Bundesamt prüft eine Rückkehrentscheidung. Die Abwägung nach § 9 BFA-VG ergibt, dass der Eingriff in ihr Privatleben dringend geboten ist. Ist die Rückkehrentscheidung zu erlassen? Und was wäre, wenn die Abwägung zu ihren Gunsten ausginge und die Umstände dauerhaft wären?
4. Der Bescheid wird Person A am Dienstag, 3. November 2026, zugestellt. Bis wann kann sie Beschwerde erheben, und ist eine Übergabe an die Post am 1. Dezember rechtzeitig? Am 2. Dezember?
5. Hat die Beschwerde aufschiebende Wirkung, wenn keine Gefährdung und keine Fluchtgefahr vorliegen, und was ändert Fluchtgefahr?
6. Das Bundesverwaltungsgericht weist die Beschwerde ab; das Erkenntnis wird am Montag, 14. Dezember 2026, rechtskräftig. Bis wann hat Person A freiwillig auszureisen, und was gälte, wenn das Bundesamt zugleich ein Einreiseverbot nach § 53 Abs 2 FPG erlassen hätte?
7. Person A reist nicht aus. Das Bundesamt erlässt deshalb ein Einreiseverbot. Wie lange darf es höchstens dauern, und wie lange, wenn sie zudem wegen einer Verwaltungsübertretung mit einer Geldstrafe von 1 500 Euro rechtskräftig bestraft worden ist?
8. Person A wird am Dienstag, 12. Jänner 2027, festgenommen. Es besteht Fluchtgefahr, die Schubhaft ist verhältnismäßig und zur Sicherung der Abschiebung notwendig; sie stimmt der erkennungsdienstlichen Behandlung nicht zu. Wird Schubhaft angeordnet oder ein gelinderes Mittel?
9. Bis wann darf die Schubhaft höchstens dauern, und bis wann, wenn einer der Gründe nach § 80 Abs 4 FPG vorliegt?
10. Wann müsste das Bundesverwaltungsgericht die Schubhaft von Amts wegen überprüfen, wenn Person A nicht schon früher abgeschoben wird, und bis wann sind die Akten vorzulegen?
11. Wird Person A abgeschoben, und was gälte, wenn ihr im einzigen Zielstaat Folter drohte? Wie lange gilt dann die Karte für Geduldete, wenn sie am 9. März 2027 ausgestellt wird?
12. Person A wird am Montag, 1. März 2027, abgeschoben. Wann endet ein Einreiseverbot von drei Jahren?

**Teil B.** Person B ist Staatsbürgerin eines anderen EWR-Staates, seit elf Jahren in Österreich, nach einer Verurteilung ist die Erlassung eines Aufenthaltsverbots im Raum. Das Bundesamt kommt zum Ergebnis, dass sie eine tatsächliche, gegenwärtige und erhebliche Gefahr darstellt. Fragen:

13. Darf ein Aufenthaltsverbot erlassen werden, wenn die öffentliche Sicherheit durch ihren Verbleib nicht nachhaltig und maßgeblich gefährdet wird? Und wenn doch?
14. Das Aufenthaltsverbot wird am Freitag, 15. Jänner 2027, erlassen. Bis wann ist ihr ein Durchsetzungsaufschub zu erteilen, und wann nicht?

**Teil C.** Person K, ein Kind von Person A, ist elf Jahre alt (unmündig) und war mit festgenommen worden. Frage:

15. Darf Schubhaft gegen Person K angeordnet werden?

## Was der Fall zeigt

* **Aufenthalt (Frage 1):** Mit abgelaufenem Titel, ohne Duldung und Ausreisefrist ist der Aufenthalt nicht rechtmäßig; Duldung und Ausreisefrist ändern daran allein nichts (`aufenthalt_a`).
* **Strafe (Frage 2):** 500 bis 2 500 Euro, Ersatzfreiheitsstrafe bis zu 14 Tagen, im Wiederholungsfall 2 500 bis 7 500 Euro oder Freiheitsstrafe bis zu vier Wochen; die Organstrafverfügung von 500 Euro ist zulässig, 501 Euro nicht (`strafe_a`).
* **Rückkehrentscheidung (Frage 3):** Mit einem nicht rechtmäßigen Aufenthalt und einer Abwägung zulasten der Person ist sie zu erlassen; mit einer Abwägung zugunsten der Person bei dauerhaften Umständen unterbleibt sie, und das führt zur Prüfung eines Titels nach § 55 AsylG (`rueckkehr_a`).
* **Beschwerdefrist (Frage 4):** Vier Wochen, Ende Dienstag, 1. Dezember 2026; die Übergabe an die Post am 1. Dezember ist rechtzeitig, am 2. Dezember nicht (`beschwerde_a`).
* **Aufschiebende Wirkung (Frage 5):** Ohne Aberkennungsgrund hat die Beschwerde die aufschiebende Wirkung; bei Fluchtgefahr ist sie abzuerkennen (`wirkung_a`).
* **Ausreisefrist (Frage 6):** Durchsetzbar am 14. Dezember mit Rechtskraft (§ 52 Abs 8 Z 4 FPG), vierzehn Tage später ist Montag, 28. Dezember 2026, ein Werktag; mit einem Einreiseverbot nach § 53 Abs 2 FPG gäbe es keine Frist (`ausreisefrist_a`).
* **Einreiseverbot (Frage 7):** Wegen der Verletzung der Ausreisepflicht höchstens drei Jahre; mit der Geldstrafe von 1 500 Euro (§ 53 Abs 2 Z 2 FPG) höchstens fünf (`einreiseverbot_a`). Das Modell nennt dann `muss (jahre 5)`: Die Pflicht zur Erlassung stammt aus Abs 4, die fünf Jahre sind die Grenze nach Abs 2 („kann“); ob die Behörde auch über drei Jahre erlassen muss, sagt der Wortlaut nicht (Lesart).
* **Schubhaft (Frage 8):** Ohne Zustimmung zur erkennungsdienstlichen Behandlung kann das gelindere Mittel nicht angeordnet werden (§ 77 Abs 2 FPG), also Schubhaft (`schubhaft_a`).
* **Höchstdauer (Frage 9):** Sechs Monate ab 12. Jänner 2027: bis 12. Juli 2027; mit einem Grund nach § 80 Abs 4 FPG 18 Monate: bis 12. Juli 2028 (`dauer_a`).
* **Überprüfung (Frage 10):** Der erste Termin liegt am Tag nach dem Ende des vierten Monats, Donnerstag, 13. Mai 2027, der zweite vier Wochen später, Donnerstag, 10. Juni 2027; die Akten sind eine Woche vorher vorzulegen, für den ersten Termin am 6. Mai 2027 (`kontrolle_a`). Der 6. Mai 2027 ist Christi Himmelfahrt, ein Feiertag; das Modell verschiebt die Aktenvorlage nicht (kein Werktag-Aufschub, Lesart).
* **Abschiebung und Duldung (Frage 11):** Ohne Hindernis wird abgeschoben, mit Folter im einzigen Zielstaat (§ 50 Abs 1 FPG, Art 3 EMRK) wird geduldet; die Karte vom 9. März 2027 gilt bis 8. März 2028 (`abschiebung_a`).
* **Ende des Verbots (Frage 12):** Das Verbot beginnt am Tag nach der Ausreise und endet nach drei Jahren am 1. März 2030 (nach dem Modell, Lesart); der erste Tag ohne Verbot ist der 2. März 2030 (`verbot_ende_a`).
* **Aufenthaltsverbot (Frage 13):** Nach zehn Jahren Aufenthalt nur bei nachhaltiger und maßgeblicher Gefährdung der öffentlichen Sicherheit; fehlt sie, ist es unzulässig (`aufenthaltsverbot_b`).
* **Durchsetzungsaufschub (Frage 14):** Ein Monat von Amts wegen, ab 15. Jänner 2027 bis 15. Februar 2027; keiner, wenn die sofortige Ausreise im Interesse der öffentlichen Ordnung oder Sicherheit erforderlich ist (`aufschub_b`). Wann der Monat zu laufen beginnt, sagt § 70 Abs 3 FPG nicht; das Beispiel nimmt den 15. Jänner 2027 als Beginn (Lesart des Aufrufs).
* **Unmündiges Kind (Frage 15):** Unmündige Minderjährige dürfen nicht in Schubhaft angehalten werden (`schubhaft_kind`).

## Verwendete Normen

RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: FPG §§ 15a, 31, 46, 46a, 50, 52, 53, 55, 59, 60, 66, 67, 70, 76, 77, 80, 81, 120 (`NOR40278231` und folgende); BFA-VG §§ 9, 16, 18, 22a (`NOR40278181` und folgende);
NAG §§ 51, 53, 55; VwGVG § 7 und AVG §§ 32, 33 (Fristenrechnung, Lesart); die NOR-Nummern stehen in den Dateiköpfen der Module `FPG.*` und `BFAVG.*`.

## Nicht modelliert

* Ob Fluchtgefahr, Gefährdung, nachhaltige und maßgebliche Gefährdung und die Abwägung nach § 9 BFA-VG im Einzelfall vorliegen (Wertungen, im Fall als gegeben angenommen), die Rückkehrberatung (§ 52a BFA-VG), das Verfahren vor dem Bundesamt und vor dem Bundesverwaltungsgericht im Einzelnen,
  die Verfahrensverordnung und die Asyl- und Migrationsmanagementverordnung, die Haftbedingungen, die Verhältnismäßigkeit der einzelnen Anhaltung, Rechtsmittel gegen die Abschiebung und der Verlängerungsantrag nach dem NAG.
* Rechtsprechung zur Praxis: Ein gefestigter Rechtssatz mit Zahlen, der als Praxisfall taugt, wurde nicht gefunden (die Rechtssätze zu §§ 18, 76, 80 FPG und BFA-VG betreffen großteils die Fassung vor dem 12. Juni 2026).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Fremdenrecht

open AustrianLawLean.AVG.Fristen (tagNr)

/-- Frage 1: Ohne Titel, Duldung und Ausreisefrist hält sich Person A nicht rechtmäßig im Bundesgebiet auf; Duldung und Ausreisefrist änderten daran allein nichts. -/
theorem aufenthalt_a :
    FPG.Aufenthalt.rechtmaessig ⟨false, false, false, false, false, false, false, false, false⟩ = false ∧
    FPG.Aufenthalt.nichtRechtmaessig ⟨false, false, false, false, false, false, false, true, true⟩ = true := by
  decide

/-- Frage 2: Der Strafrahmen des Aufenthalts, im Wiederholungsfall, und die Organstrafverfügung von 500 Euro. -/
theorem strafe_a :
    FPG.Strafen.ergebnis ⟨.aufenthalt, false, false, false, false, false, false, false, false⟩ = .strafbar ⟨50000, 250000, some 14, none⟩ ∧
    FPG.Strafen.ergebnis ⟨.aufenthalt, true, false, false, false, false, false, false, false⟩ = .strafbar ⟨250000, 750000, none, some 28⟩ ∧
    FPG.Strafen.organstrafverfuegung .aufenthalt 50000 = true ∧ FPG.Strafen.organstrafverfuegung .aufenthalt 50100 = false := by
  decide

open FPG.Rueckkehr in
/-- Frage 3: Die Rückkehrentscheidung ist zu erlassen; mit Abwägung zugunsten der Person und dauerhaften Umständen unterbleibt sie und führt zur Prüfung des Titels nach § 55 AsylG. -/
theorem rueckkehr_a :
    ergebnis { Sachverhalt.leer with nichtRechtmaessigJetzt := true, niedergelassen := ⟨48, false, false⟩, abwaegung := ⟨true, true, false, false⟩ } = .erlassen ∧
    ergebnis { Sachverhalt.leer with nichtRechtmaessigJetzt := true, abwaegung := ⟨true, false, true, false⟩ } = .unterbleibt .unzulaessigAufDauer ∧
    BFAVG.Privatleben.folge (BFAVG.Privatleben.ausspruch ⟨true, false, true, false⟩) = .titelNachAsylG55Pruefen := by
  decide

open BFAVG.Beschwerde in
/-- Frage 4: Vier Wochen ab Zustellung am 3. November 2026 enden am Dienstag, 1. Dezember 2026; die Übergabe an die Post an diesem Tag ist rechtzeitig, am Tag danach nicht. -/
theorem beschwerde_a :
    fristende (beschwerdefrist .sonstigerBescheid) (tagNr 2026 11 3) = tagNr 2026 12 1 ∧
    rechtzeitig .sonstigerBescheid (tagNr 2026 11 3) (tagNr 2026 12 1) = true ∧
    rechtzeitig .sonstigerBescheid (tagNr 2026 11 3) (tagNr 2026 12 2) = false := by
  decide

open BFAVG.Beschwerde in
/-- Frage 5: Die aufschiebende Wirkung der Beschwerde gegen die Rückkehrentscheidung: ohne Grund hat sie die Wirkung, mit Fluchtgefahr ist sie abzuerkennen. -/
theorem wirkung_a :
    wirkung ⟨.rueckkehrentscheidung, false, false, false, false, false⟩ = .hatWirkung ∧
    wirkung ⟨.rueckkehrentscheidung, false, false, false, true, false⟩ = .abzuerkennen := by
  decide

open FPG.Ausreisefrist in
/-- Frage 6: Durchsetzbar mit der Rechtskraft am 14. Dezember 2026, vierzehn Tage später ist Montag, 28. Dezember; mit einem Einreiseverbot nach § 53 Abs 2 FPG gibt es keine Frist (§ 55 Abs 4 Satz 2 FPG). -/
theorem ausreisefrist_a :
    durchsetzbarAb 0 (.mitRechtskraft (tagNr 2026 12 14)) = tagNr 2026 12 14 ∧
    frist ⟨false, false, false, false, false, false, 0⟩ = .tage 14 ∧
    ausreiseRoh (beginn (tagNr 2026 12 14) none) 14 = tagNr 2026 12 28 ∧
    ausreiseVerschoben (beginn (tagNr 2026 12 14) none) 14 = tagNr 2026 12 28 ∧
    frist ⟨false, false, false, true, false, false, 0⟩ = .keine := by
  decide

open FPG.Einreiseverbot in
/-- Frage 7: Wegen der verletzten Ausreisepflicht höchstens drei Jahre (Abs 4), mit einer Geldstrafe von 1 500 Euro (Abs 2 Z 2) höchstens fünf. -/
theorem einreiseverbot_a :
    ergebnis { leer with ausreiseNichtFristgerecht := true } = .muss (.jahre 3) ∧
    ergebnis { leer with ausreiseNichtFristgerecht := true, geldstrafeCent := 150000 } = .muss (.jahre 5) := by
  decide

open FPG.Schubhaft in
/-- Frage 8: Ohne Zustimmung zur erkennungsdienstlichen Behandlung ist das gelindere Mittel nicht anordenbar: Schubhaft. Mit Zustimmung (und wenn das gelindere Mittel reicht) wäre es das gelindere Mittel. -/
theorem schubhaft_a :
    ergebnis { leer with gelindereMittelReichen := true, edBehandlung := false } = .schubhaft ∧
    ergebnis { leer with gelindereMittelReichen := true, edBehandlung := true } = .gelindereMittel := by
  decide

open FPG.SchubhaftDauer in
/-- Frage 9: Sechs Monate ab 12. Jänner 2027 enden am 12. Juli 2027, 18 Monate am 12. Juli 2028. -/
theorem dauer_a :
    hoechstEnde (gewoehnlich ⟨2027, 1, 12⟩) = tagNr 2027 7 12 ∧
    hoechstEnde { gewoehnlich ⟨2027, 1, 12⟩ with abs4 := true } = tagNr 2028 7 12 := by
  decide

open BFAVG.Schubhaftkontrolle in
/-- Frage 10: Der erste Termin der Überprüfung liegt am Donnerstag, 13. Mai 2027, der zweite am Donnerstag, 10. Juni 2027; die Akten sind jeweils eine Woche vorher vorzulegen (erster Termin: 6. Mai 2027). -/
theorem kontrolle_a :
    ersterTermin ⟨2027, 1, 12⟩ = tagNr 2027 5 13 ∧
    termin ⟨2027, 1, 12⟩ 1 = tagNr 2027 6 10 ∧
    aktenvorlageSpaetestens (ersterTermin ⟨2027, 1, 12⟩) = tagNr 2027 5 6 := by
  decide

open FPG.Abschiebung in
/-- Frage 11: Ohne Hindernis wird abgeschoben; mit Folter im einzigen Zielstaat wird geduldet; die Karte vom 9. März 2027 gilt bis 8. März 2028. -/
theorem abschiebung_a :
    ergebnis ⟨true, false, true, false, false, false, false, [⟨false, false, false, false, false, false, false, false⟩]⟩ = .abschiebung ∧
    ergebnis ⟨true, false, true, false, false, false, false, [⟨true, false, false, false, false, false, false, false⟩]⟩ = .geduldet .z1z3 ∧
    kartenEnde ⟨2027, 3, 9⟩ 0 = tagNr 2028 3 8 := by
  decide

open FPG.Einreiseverbot in
/-- Frage 12: Ausreise am 1. März 2027, das Verbot beginnt am Tag danach und endet nach drei Jahren am 1. März 2030; der erste Tag ohne Verbot ist der 2. März 2030. -/
theorem verbot_ende_a :
    verbotBeginn ⟨2027, 3, 1⟩ = tagNr 2027 3 2 ∧
    verbotEnde ⟨2027, 3, 1⟩ 3 = ⟨2030, 3, 1⟩ ∧
    ersterFreierTag ⟨2027, 3, 1⟩ 3 = tagNr 2030 3 2 := by
  decide

open FPG.EWRMassnahmen in
/-- Frage 13: Nach zehn Jahren Aufenthalt nur bei nachhaltiger und maßgeblicher Gefährdung. -/
theorem aufenthaltsverbot_b :
    aufenthaltsverbot ⟨true, false, false, true, false, false, true, false, false, false⟩ = .unzulaessig .zehnJahreOhneNachhaltige ∧
    aufenthaltsverbot ⟨true, false, false, true, false, false, true, false, true, false⟩ = .zulaessig := by
  decide

open FPG.EWRMassnahmen in
/-- Frage 14: Ein Monat Durchsetzungsaufschub ab 15. Jänner 2027 bis 15. Februar 2027; keiner bei erforderlicher sofortiger Ausreise. -/
theorem aufschub_b :
    durchsetzungsaufschub ⟨2027, 1, 15⟩ false = .bis (tagNr 2027 2 15) ∧
    durchsetzungsaufschub ⟨2027, 1, 15⟩ true = .keiner := by
  decide

open FPG.Schubhaft in
/-- Frage 15: Unmündige dürfen nicht in Schubhaft angehalten werden, auch mit Fluchtgefahr. -/
theorem schubhaft_kind :
    ergebnis { leer with alter := .unmuendig } = .unzulaessig .unmuendig := by
  decide

end AustrianLawLean.Faelle.Fremdenrecht
