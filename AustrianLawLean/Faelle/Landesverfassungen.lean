import AustrianLawLean.Landesverfassung.Wien
import AustrianLawLean.Landesverfassung.Wahlrecht
import AustrianLawLean.Landesverfassung.Aufloesung
import AustrianLawLean.Landesverfassung.Volksrechte
import AustrianLawLean.Landesverfassung.Untersuchung

/-!
# Fall: Ein Volksbegehren, zwei Anträge und eine Auflösung in vier Ländern

**Fiktiver Fall.** Alle Personen, Initiativen, Zahlen und Daten sind erfunden; es gibt keinen Bezug zu einem wirklichen Fall. Der Fall ist **kein Praxisfall**: Es gibt keine gefestigte
Rechtsprechung mit Zahlen zu den Quoren der Landesverfassungen. Fristen nach Tagen sind Lesarten (die Landesverfassungen ordnen keine Fristberechnung an), siehe die Dateiköpfe der Module.

## Sachverhalt

Die erfundene Initiative „Auwiese bleibt“ sammelt in Wien 58 000 Unterschriften für ein Landesgesetz. Bei der letzten Wahl zum Wiener Landtag waren 1 220 000 Personen wahlberechtigt. Eine Schwesterinitiative in Oberösterreich sammelt 25 000 Unterschriften für ein
gleichartiges Anliegen; dort waren bei der letzten Landtagswahl 1 150 000 Personen wahlberechtigt. Im Wiener Landtag (100 Mitglieder) wollen 27 Abgeordnete der Opposition einen Untersuchungsausschuss beantragen, drei von ihnen haben in dieser Gesetzgebungsperiode schon zwei Anträge
unterstützt, auf Grund derer ein Untersuchungsausschuss eingesetzt wurde. Im Landtag von Niederösterreich (56 Mitglieder) verlangen 18 Abgeordnete einen Untersuchungsausschuss. Im Tiroler Landtag (36 Mitglieder) liegt seit Dienstag, dem 2. März 2027, ein Antrag auf Auflösung vor; die Abgeordnete Marlene Beispiel
möchte schon am Montag, dem 8. März, abstimmen lassen, es zeichnen sich 24 Ja-Stimmen gegen 12 Nein-Stimmen ab. Die Tochter Lena einer Tiroler Abgeordneten ist am 25. April 2011 geboren und möchte bei der Neuwahl am Sonntag, dem 25. April 2027, wählen.

1. Reichen die 58 000 Unterschriften in Wien, reichen die 25 000 in Oberösterreich, und was folgt in Oberösterreich, wenn der Landtag nichts beschließt?
2. Können die 27 Wiener Abgeordneten den Untersuchungsausschuss beantragen?
3. Können die 18 niederösterreichischen Abgeordneten einen Untersuchungsausschuss verlangen?
4. Kann der Tiroler Landtag am 8. März die Auflösung beschließen, und bis wann ist die Neuwahl auszuschreiben?
5. Darf Lena am 25. April 2027 bei der Tiroler Landtagswahl wählen?

## Was der Fall zeigt

* **Volksbegehren (`fall_volksbegehren`):** In Wien braucht ein Volksbegehren 5 v. H. der bei der letzten Landtagswahl Wahlberechtigten (§ 131b Abs 1 WStV), das sind 61 000; 58 000 reichen nicht. In Oberösterreich genügen 2 % der für die vorangegangene Landtagswahl Wahlberechtigten
  (Art 59 Abs 3 Oö. L-VG), das sind 23 000; die 25 000 Unterschriften reichen also. Die zweite Stufe (Befragung, wenn der Landtag in sechs Monaten nichts beschließt) beginnt in Oberösterreich erst ab 4 %, das sind 46 000; die 25 000 reichen dafür nicht (`fall_stufe2`). Ein
  Volksbegehren in Wien hat keine zweite Stufe.
* **Wiener Untersuchungsausschuss (`fall_untersuchung_wien`):** Der Antrag braucht mindestens 25 Mitglieder des Landtages (§ 129c Abs 2). Wer schon zwei Anträge unterstützt hat, auf Grund derer ein Untersuchungsausschuss eingesetzt wurde, darf keinen weiteren unterstützen (jede Unterstützung eines Antrags, der zur Einsetzung führt, zählt, auch Anträge auf
  eine Untersuchungskommission des Gemeinderates). Von den 27 Abgeordneten bleiben 24 wirksam: zu wenige.
* **Niederösterreich (`fall_untersuchung_noe`):** Art 33 Abs 1 NÖ LV 1979 verlangt ein Drittel der Mitglieder des Landtages, 18⅔ von 56, also 19; 18 reichen nicht.
* **Tiroler Auflösung (`fall_aufloesung_tirol`):** Art 28 Abs 1 lässt den Beschluss frühestens am siebenten Tag nach dem Einlangen des Antrags zu (Lesart: 9. März 2027), nicht am 8. März. Die zwei Drittel der abgegebenen Stimmen wären mit 24 gegen 12 erreicht. Nach der Auflösung am 9. März 2027 ist die
  Neuwahl binnen drei Wochen auszuschreiben (Lesart: bis 30. März 2027, einschließlich dieses Tages); eine Frist für den Wahltag nennt Tirol nicht.
* **Wahlalter (`fall_wahlalter`):** Art 17 Abs 2 lit a der Tiroler Landesordnung verlangt, dass Lena „spätestens am Tag der Wahl das 16. Lebensjahr vollendet“; am 25. April 2027 vollendet sie es (Lesart: Mit Beginn des Geburtstags), sie darf wählen. Einen Tag früher noch nicht; kandidieren darf
  sie nach Art 17 Abs 3 erst mit 18.

## Verwendete Normen

RIS, geltende Fassung am 9. Dezember 2026. Der Wortlaut steht in den importierten Modulen `Landesverfassung.Volksrechte` (§ 131b WStV, Art 59 Oö. L-VG), `Landesverfassung.Wien` (§ 129c WStV), `Landesverfassung.Untersuchung` (Art 33 NÖ LV 1979), `Landesverfassung.Aufloesung` (Art 28 Tiroler Landesordnung 1989, Art 100 Abs 2 B-VG)
und `Landesverfassung.Wahlrecht` (Art 17 Tiroler Landesordnung 1989, Art 95 B-VG).

## Nicht modelliert

* Die Zulässigkeit der Volksbegehren und die Gültigkeit der Unterschriften, die Landesgesetze zu den Volksrechten und die Wahlordnungen; ob das Anliegen ein Landesgesetz betrifft.
* Der Antrag der Wiener Abgeordneten im Einzelnen (Darlegung des Missstandes, Fristen), die Entscheidung über die Einsetzung, Beschlussfähigkeit des Tiroler Landtages nach der Geschäftsordnung, die Berechnung der Tage nach Werktagen.
* Kein Praxisfall angelegt: Sachverhalt und Zahlen dieses Falls sind erfunden.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Landesverfassungen

open AustrianLawLean.Landesverfassung

/-- **Frage:** Reichen die Unterschriften in Wien und Oberösterreich? **Antwort:** Wien nein (58 000 von 61 000 nötigen), Oberösterreich ja (25 000 von 23 000 nötigen). -/
theorem fall_volksbegehren :
    Volksrechte.volksbegehrenUrteil .wien { wahlberechtigte := 1220000, unterstuetzer := 58000 } = .nichtErreicht ∧
    Volksrechte.volksbegehrenUrteil .oberoesterreich { wahlberechtigte := 1150000, unterstuetzer := 25000 } = .erreichtDurch (.prozent 2) := by
  decide

/-- **Frage:** Was folgt in Oberösterreich, wenn der Landtag nichts beschließt? **Antwort:** Keine Befragung: Die zweite Stufe beginnt erst ab 4 % (46 000 Unterschriften); mit 46 000 Unterschriften würde das Verlangen der zustellungsbevollmächtigten Person eine Befragung auslösen, in Wien gibt es keine zweite Stufe. -/
theorem fall_stufe2 :
    Volksrechte.stufe2Urteil .oberoesterreich { wahlberechtigte := 1150000, unterstuetzer := 25000 } false = .schwelleNichtErreicht ∧
    Volksrechte.stufe2Urteil .oberoesterreich { wahlberechtigte := 1150000, unterstuetzer := 46000 } false = .ausgeloest .volksbefragung ∧
    Volksrechte.stufe2Urteil .wien { wahlberechtigte := 1220000, unterstuetzer := 58000 } false = .nichtGeregelt := by
  decide

/-- **Frage:** Können die 27 Wiener Abgeordneten den Untersuchungsausschuss beantragen? **Antwort:** Nein, drei von ihnen haben schon zwei zählende Anträge unterstützt (§ 129c Abs 2 Satz 3 und 4 WStV), es bleiben 24 wirksame Unterstützer von 25 nötigen; ohne diese Einschränkung wären 27 genug. -/
theorem fall_untersuchung_wien :
    Wien.antragsurteil ⟨27, 3, false⟩ = .zuWenigeUnterstuetzer ∧
    Wien.antragsurteil ⟨27, 0, false⟩ = .zahlGenuegt := by
  decide

/-- **Frage:** Können die 18 niederösterreichischen Abgeordneten einen Untersuchungsausschuss verlangen? **Antwort:** Nein, nötig ist ein Drittel der 56 Mitglieder, also 19. -/
theorem fall_untersuchung_noe :
    Untersuchung.urteilMitTabelle .niederoesterreich { unterstuetzer := 18 } = .nichtErreicht ∧
    Untersuchung.urteilMitTabelle .niederoesterreich { unterstuetzer := 19 } = .erreichtDurch (.bruchteil 1 3) := by
  decide

/-- **Frage:** Kann der Tiroler Landtag am 8. März die Auflösung beschließen, und bis wann ist auszuschreiben? **Antwort:** Nein, frühestens am 9. März 2027 (Lesart); mit 24 gegen 12 wäre das Quorum erreicht; die Neuwahl ist dann bis 30. März 2027 auszuschreiben. -/
theorem fall_aufloesung_tirol :
    Aufloesung.wartefristUrteil .tirol ⟨2027, 3, 2⟩ ⟨2027, 3, 8⟩ = .verfehlt ∧
    Aufloesung.wartefristUrteil .tirol ⟨2027, 3, 2⟩ ⟨2027, 3, 9⟩ = .gewahrt ∧
    Aufloesung.aufloesungsquorum .tirol ⟨36, 36, 24, 12⟩ = .erfuellt ∧
    Aufloesung.ausschreibungUrteil .tirol .selbstaufloesung ⟨2027, 3, 9⟩ ⟨2027, 3, 30⟩ = .gewahrt ∧
    Aufloesung.ausschreibungUrteil .tirol .selbstaufloesung ⟨2027, 3, 9⟩ ⟨2027, 3, 31⟩ = .verfehlt := by
  decide +kernel

/-- **Frage:** Darf Lena am 25. April 2027 in Tirol wählen? **Antwort:** Ja, sie vollendet das 16. Lebensjahr am Wahltag (Lesart: mit Beginn des Geburtstags); einen Tag früher nicht, und kandidieren darf sie erst mit 18. -/
theorem fall_wahlalter :
    Wahlrecht.aktivesWahlrecht .tirol ⟨2011, 4, 25⟩ ⟨2027, 4, 25⟩ = .ja ∧
    Wahlrecht.aktivesWahlrecht .tirol ⟨2011, 4, 25⟩ ⟨2027, 4, 24⟩ = .nein ∧
    Wahlrecht.passivesWahlrecht .tirol ⟨2011, 4, 25⟩ ⟨2027, 4, 25⟩ = .nein := by
  decide

end AustrianLawLean.Faelle.Landesverfassungen
