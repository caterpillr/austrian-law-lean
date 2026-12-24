import AustrianLawLean.RAO.Haftpflicht
import AustrianLawLean.RAO.Honorar
import AustrianLawLean.RAO.Verschwiegenheit
import AustrianLawLean.RAO.Fassung2028
import AustrianLawLean.NO.Disziplinar
import AustrianLawLean.WTBG.Berufsberechtigung
import AustrianLawLean.WTBG.Disziplinar

/-!
# Fall: Eine Rechtsanwältin, ein Notar und eine Steuerberaterin

**Fiktiver Fall.** Alle Personen, Orte und Zahlen sind erfunden; es gibt keinen Bezug zu einem wirklichen Fall und kein Aktenzeichen. Die Honorare, die Versicherungssummen, der Schaden und die Geldbußen sind Annahmen des Falles.
Die Sätze und Fristen sind die des Rechts am 9. Dezember 2026; die für 1. Jänner 2028 kundgemachte Fassung der RAO ist gesondert genannt.

## Sachverhalt

Berta ist Rechtsanwältin und führt eine Einzelkanzlei. Ihre Berufshaftpflichtversicherung hat eine Versicherungssumme von 350 000 Euro je Versicherungsfall. Sie überlegt, die Kanzlei in eine Rechtsanwalts-GmbH umzuwandeln, und hat dafür eine Versicherung mit 1 000 000 Euro je Fall angeboten bekommen.

1. Genügt ihre Versicherung als Einzelanwältin? Und für die GmbH? Wie weit haften die Gesellschafter bei einem Schaden von 2 000 000 Euro?
2. Berta vereinbart mit einem Mandanten, dass sie 30 % des ihm zugesprochenen Betrags von 30 000 Euro erhält (Tarif 5 400 Euro). Was kann sie fordern? Wie wäre es bei einem Pauschalhonorar von 4 800 Euro?
3. Im Jahr 2026 war sie als bestellte Verfahrenshelferin tätig: elf Verhandlungstage; ein anderes Mal zehn Verhandlungstage, 40 Verhandlungsstunden und zwei Wochen Verlängerung der Rechtsmittelfrist. Hat sie Anspruch auf Vergütung? Bis wann muss sie den Antrag stellen?
4. Ihre Berechtigung ruht ab 10. Jänner 2028, und die Rechtsanwaltskammer verständigt davon am 12. Jänner 2028. Wem muss die Rechtsanwaltskammer das mitteilen? Berta stellt am 15. Dezember 2027 einen Antrag auf Leistungen aus der Versorgungseinrichtung; wann endet die Entscheidungsfrist?

Cornelius ist Notar. Er verletzt am 15. Mai 2027 fahrlässig eine Berufspflicht; der Schaden, zu dem das geeignet war, beträgt 3 000 Euro.

5. Ist das eine Ordnungswidrigkeit oder ein Disziplinarvergehen? Er wurde schon einmal mit einer Geldbuße von 5 000 Euro bestraft, die am 1. Dezember 2025 rechtskräftig wurde. Und wenn die Bestrafung am 1. Dezember 2023 rechtskräftig geworden wäre?
6. Welche Strafen sind zulässig: eine Geldbuße von 12 000 Euro, eine Suspension von 13 Monaten? Bis wann muss das Verfahren eingeleitet sein, wenn die Verletzung am 15. Mai 2027 geendet hat?

Dagmar ist Steuerberaterin und übt den Beruf selbständig aus.

7. Ihre Haftpflichtversicherung hat 70 000 Euro je Versicherungsfall. Genügt das? Was gilt bei 72 673 Euro?
8. Ihr Mitarbeiter Emil studiert mit 180 ECTS und arbeitet 36 Monate bei ihr, 20 Stunden die Woche (Vollzeit bei Wirtschaftstreuhändern 40 Stunden). Wird er zur Fachprüfung zugelassen? Und mit 35 Monaten?
9. Dagmar verletzt die Verschwiegenheit nach § 80 WTBG 2017 und verursacht einen schweren Schaden. Welche Geldbuße ist möglich (Rahmen)? Für welche Dauer ist die Ersatzuntersagung bei 22 000, bei 25 000 und bei 26 000 Euro festzusetzen?
10. Der Vorsitzende des Disziplinarrates verhängt wegen Geringfügigkeit eine Ordnungsstrafe von 1 000 Euro; der Bescheid wird ihr am Dienstag, 12. Jänner 2027 zugestellt. Bis wann kann sie Einspruch erheben?
11. Als Zeugin im Strafverfahren wird sie nach Tatsachen gefragt, die ihr in ihrer Berufseigenschaft bekannt wurden. Darf sie die Aussage verweigern? Wie im Abgabenverfahren?

## Was der Fall zeigt

* **Einzelanwältin und GmbH (Teil 1):** Die Mindestsumme für den Einzelanwalt beträgt 400 000 Euro; 350 000 Euro genügen nicht. Für die Rechtsanwalts-GmbH sind es 2 400 000 Euro; 1 000 000 Euro genügen nicht. Bei einem Schaden von 2 000 000 Euro ist nach der Lesart des Modells der Teil bis zur Mindestsumme, der nicht gedeckt ist, von den Gesellschaftern
  persönlich zu tragen: 1 000 000 Euro (`haftpflicht_berta`).
* **Honorar (Teil 2):** Die Quota litis ist nichtig, es gebührt nur der Tarif von 5 400 Euro; das Pauschalhonorar von 4 800 Euro ist frei vereinbar (`honorar_berta`).
* **Vergütung (Teil 3):** Elf Verhandlungstage genügen (mehr als zehn). Bei zehn Tagen und 40 Stunden kommen 20 gleichgehaltene Stunden für zwei Wochen Fristverlängerung dazu: 60 Stunden, mehr als 50. Der Antrag für Leistungen im Jahr 2026 ist bis 31. März 2027 zu stellen (`verguetung_berta`).
* **Fassung 2028 (Teil 4):** Ab 1. Jänner 2028 hat die Rechtsanwaltskammer auch die Versorgungseinrichtung zu verständigen, bis 31. Dezember 2027 nur den Rechtsanwaltskammertag; die Entscheidungsfrist endet nach der Lesart des Modells am 15. März 2028, in beiden Fassungen gleich (`fassung_berta`).
* **Notar (Teil 5):** Mit 3 000 Euro Schaden liegt die Verletzung unter der Grenze von 3 600 Euro; ohne Wiederholung bleibt es eine Ordnungswidrigkeit. Die Vorstrafe mit Geldbuße über 3 600 Euro zählt drei Jahre ab Rechtskraft: Tat im Mai 2027 liegt bei Rechtskraft Dezember 2025 innerhalb, bei Rechtskraft Dezember 2023
  außerhalb. Im ersten Fall (Rechtskraft Dezember 2025) ist die Verletzung ein Disziplinarvergehen, im zweiten eine Ordnungswidrigkeit (`notar_cornelius`).
* **Strafen und Verjährung (Teil 6):** Die Geldbuße von 12 000 Euro liegt im Rahmen bis 50 000 Euro, die Suspension von 13 Monaten über dem Höchstmaß von einem Jahr. Das Verfahren ist nach der kumulativen Lesart bis 15. Mai 2032 einzuleiten (fünf Jahre nach der Beendigung), am 16. Mai 2032 ist die Verfolgung ausgeschlossen
  (`strafe_cornelius`).
* **Versicherung (Teil 7):** Mindestens 72 673 Euro, ein Cent weniger genügt nicht; für Wirtschaftstreuhänder ist die Mindestsumme weit unter der der Anwälte (`versicherung_dagmar`).
* **Fachprüfung (Teil 8):** Bei halber Arbeitszeit zählen 36 Monate wie 18 Monate Vollzeit; mit 35 Monaten fehlt es (`fachpruefung_emil`).
* **Strafrahmen und Lücke (Teil 9):** Bei schwerem Schaden gilt der Rahmen 2 000 bis 30 000 Euro. Die Ersatzuntersagung beträgt bei 22 000 Euro zwei Monate, bei 26 000 Euro drei Monate; für genau 25 000 Euro regelt das Gesetz keine Dauer (`strafe_dagmar`).
* **Einspruch (Teil 10):** Die Ordnungsstrafe von 1 000 Euro ist zulässig (bis 1 500 Euro). Die Frist von zwei Wochen endet am Dienstag, 26. Jänner 2027 (`einspruch_dagmar`).
* **Zeugin (Teil 11):** Im Strafverfahren darf sie verweigern; im Abgabenverfahren hat sie nach § 80 Abs 3 WTBG 2017 dieselben Rechte wie ein Rechtsanwalt (`zeugin_dagmar`).

## Verwendete Normen

RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Der Wortlaut und die NOR-Nummern stehen in den Dateiköpfen der importierten Module: `RAO.Haftpflicht`, `RAO.Honorar`, `RAO.Verschwiegenheit`, `RAO.Fassung2028`, `NO.Disziplinar`, `WTBG.Berufsberechtigung`, `WTBG.Disziplinar`.
Für § 21 Abs 3 und § 54 RAO ist eine Fassung ab 1. Jänner 2028 kundgemacht; beide Fassungen sind gegenübergestellt und nicht vermischt. Für die übrigen Paragraphen ist keine künftige Fassung kundgemacht. Rechtsprechung: nur die in den Dateiköpfen mit Rechtssatznummer zitierte.

## Nicht modelliert

* Ob die Versicherung der Einzelanwältin als „nicht aufrechterhalten“ gilt, wenn die Summe zu niedrig ist, und das Verfahren der Untersagung (siehe `RAO.Haftpflicht`).
* Das Disziplinarrecht der Rechtsanwälte (Disziplinarstatut), die Bemessung der Strafe nach § 159 NO, der Tarif der Honorare, die Frage, ob eine bestimmte Handlung eine Standespflichtverletzung oder ein Berufsvergehen ist, und die Frage, ob der Schaden „schwer“ ist.
* Die tatsächliche Höhe der Beträge und der Tarife sowie die Wochenarbeitszeit, die bei Wirtschaftstreuhändern festgesetzt ist (hier mit 40 Stunden angenommen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fiktiver Fall: Rechtsanwältin, Notar und Steuerberaterin (elf Teile mit Zahlen) | `haftpflicht_berta`, `notar_cornelius`, `strafe_dagmar`, `einspruch_dagmar`

namespace AustrianLawLean.Faelle.Rechtsberufe

/-! ## Rechtsanwältin Berta -/

open RAO.Haftpflicht in
/-- Teil 1: Die Mindestsumme des Einzelanwalts (400 000 Euro) wird mit 350 000 Euro verfehlt; die GmbH braucht 2 400 000 Euro; bei 2 000 000 Euro Schaden und 1 000 000 Euro Versicherung bleibt 1 000 000 Euro (Lesart). -/
theorem haftpflicht_berta :
    genuegt .einzelanwaltOderPartnerschaft 35000000 = false ∧ genuegt .einzelanwaltOderPartnerschaft 40000000 = true ∧
    genuegt .kapitalgesellschaft 100000000 = false ∧ persoenlicheHaftung .kapitalgesellschaft 100000000 200000000 = 100000000 := by
  decide

open RAO.Honorar in
/-- Teil 2: Quota litis: nur der Tarif von 5 400 Euro; Pauschalhonorar: das Vereinbarte (4 800 Euro). -/
theorem honorar_berta :
    anspruchCent .anteilAmZuerkannten 900000 540000 = some 540000 ∧ anspruchCent .zeitOderPauschale 480000 540000 = some 480000 := by
  decide

open RAO.Honorar in
/-- Teil 3: Vergütung bei elf Verhandlungstagen und bei zehn Tagen mit 40 Stunden und zwei Wochen Fristverlängerung (20 gleichgehaltene Stunden); zehn Tage und 30 Stunden mit einer Woche wären 40 Stunden, zu wenig.
    Der Antrag für Leistungen im Jahr 2026 ist bis 31. März 2027 zulässig, am 1. April 2027 nicht. -/
theorem verguetung_berta :
    verguetungsanspruch 11 0 0 0 = true ∧ verguetungsanspruch 10 40 2 0 = true ∧ verguetungsanspruch 10 30 1 0 = false ∧
    antragRechtzeitig 2026 ⟨2027, 3, 31⟩ = true ∧ antragRechtzeitig 2026 ⟨2027, 4, 1⟩ = false := by
  decide

open RAO.Fassung2028 in
/-- Teil 4: Mitteilung der Kammer am 12. Jänner 2028: Fassung ab 2028, die Versorgungseinrichtung ist mitzuverständigen, bis 2027 nicht. Der Antrag vom 15. Dezember 2027 wird nach beiden Fassungen mit gleichem Fristende (15. März 2028, Lesart) behandelt. -/
theorem fassung_berta :
    fassungAm ⟨2028, 1, 12⟩ = .ab2028 ∧ Stelle.versorgungseinrichtung ∈ mitteilungsempfaenger .ab2028 ∧
    Stelle.versorgungseinrichtung ∉ mitteilungsempfaenger .bis2027 ∧ fassungAm ⟨2027, 12, 15⟩ = .bis2027 ∧
    entscheidungsfristEnde .bis2027 ⟨2027, 12, 15⟩ = ⟨2028, 3, 15⟩ ∧ entscheidungsfristEnde .ab2028 ⟨2027, 12, 15⟩ = ⟨2028, 3, 15⟩ := by
  decide

/-! ## Notar Cornelius -/

open NO.Disziplinar in
/-- Teil 5: Fahrlässig, Schaden 3 000 Euro: ohne Vorstrafe Ordnungswidrigkeit; mit der Geldbuße über 3 600 Euro (Rechtskraft 1. Dezember 2025) Wiederholung, daher Disziplinarvergehen;
    bei Rechtskraft 1. Dezember 2023 zählt sie am 15. Mai 2027 nicht mehr (mehr als drei Jahre). -/
theorem notar_cornelius :
    beurteile ⟨true, false, false, false, true, 300000, false, false⟩ [] ⟨2027, 5, 15⟩ = .ordnungswidrigkeit ∧
    beurteile ⟨true, false, false, false, true, 300000, false, false⟩ [⟨.geldbusseUeber3600, ⟨2025, 12, 1⟩⟩] ⟨2027, 5, 15⟩ = .disziplinarvergehen ∧
    beurteile ⟨true, false, false, false, true, 300000, false, false⟩ [⟨.geldbusseUeber3600, ⟨2023, 12, 1⟩⟩] ⟨2027, 5, 15⟩ = .ordnungswidrigkeit := by
  decide

open NO.Disziplinar in
/-- Teil 6: Geldbuße von 12 000 Euro im Rahmen, Suspension von 13 Monaten nicht; Verjährung bei einem Disziplinarvergehen, das am 15. Mai 2027 geendet hat: Einleitung am 15. Mai 2032 wahrt die Frist, am 16. Mai 2032 nicht. -/
theorem strafe_cornelius :
    imRahmen ⟨2027, 5, 15⟩ .notar .keiner (.geldbusse 1200000) = some true ∧ imRahmen ⟨2027, 5, 15⟩ .notar .keiner (.suspension 13) = some false ∧
    verfolgbarkeit ⟨.disziplinarvergehen, ⟨2027, 6, 1⟩, ⟨2027, 5, 15⟩, some ⟨2032, 5, 15⟩, false, none, 0, false⟩ ⟨2032, 6, 1⟩ = .nochVerfolgbar ∧
    verfolgbarkeit ⟨.disziplinarvergehen, ⟨2027, 6, 1⟩, ⟨2027, 5, 15⟩, some ⟨2032, 5, 16⟩, false, none, 0, false⟩ ⟨2032, 6, 1⟩ = .ausgeschlossen .z2 := by
  decide

/-! ## Steuerberaterin Dagmar -/

open WTBG.Berufsberechtigung in
/-- Teil 7: 70 000 Euro genügen nicht, 72 673 Euro genau, 72 672,99 Euro nicht. -/
theorem versicherung_dagmar :
    entspricht ⟨7000000, false, false, false⟩ = false ∧ entspricht ⟨7267300, false, false, false⟩ = true ∧
    entspricht ⟨7267299, false, false, false⟩ = false := by
  decide

open WTBG.Berufsberechtigung in
/-- Teil 8: Studium mit 180 ECTS, 36 Monate bei 20 von 40 Wochenstunden: zugelassen; mit 35 Monaten nicht. -/
theorem fachpruefung_emil :
    zulassung ⟨180, 36, 20, 0, 0, false, 0, 0, false⟩ 40 = .zugelassen .berufsanwaerter ∧
    zulassung ⟨180, 35, 20, 0, 0, false, 0, 0, false⟩ 40 = .nichtZugelassen := by
  decide

open WTBG.Disziplinar in
/-- Teil 9: Rahmen bei schwerem Schaden 2 000 bis 30 000 Euro; Ersatzuntersagung bei 22 000 Euro zwei Monate, bei 26 000 Euro drei Monate, bei genau 25 000 Euro nicht geregelt. -/
theorem strafe_dagmar :
    geldbusseImRahmen .verschwiegenheit true 200000 = true ∧ geldbusseImRahmen .verschwiegenheit true 3000000 = true ∧
    geldbusseImRahmen .verschwiegenheit true 3000001 = false ∧
    ersatzuntersagung 2200000 = .monate 2 ∧ ersatzuntersagung 2600000 = .monate 3 ∧ ersatzuntersagung 2500000 = .nichtGeregelt := by
  decide

open WTBG.Disziplinar AVG.Fristen in
/-- Teil 10: Ordnungsstrafe von 1 000 Euro zulässig, 1 600 Euro nicht; Zustellung am Dienstag, 12. Jänner 2027, Einspruch bis Dienstag, 26. Jänner 2027 (Postaufgabe am 26. Jänner rechtzeitig, am 27. Jänner nicht). -/
theorem einspruch_dagmar :
    ordnungsstrafeZulaessig true 100000 = true ∧ ordnungsstrafeZulaessig true 160000 = false ∧
    einspruchFristEnde kalender2026 (tagNr 2027 1 12) = tagNr 2027 1 26 ∧
    einspruchRechtzeitig kalender2026 (tagNr 2027 1 12) (tagNr 2027 1 26) = true ∧
    einspruchRechtzeitig kalender2026 (tagNr 2027 1 12) (tagNr 2027 1 27) = false := by
  decide

open RAO.Verschwiegenheit in
/-- Teil 11: Im Strafverfahren darf die Wirtschaftstreuhänderin verweigern, wenn sie es in ihrer Berufseigenschaft erfahren hat; im Abgabenverfahren hat sie dieselben Rechte wie ein Rechtsanwalt. -/
theorem zeugin_dagmar :
    aussagerecht .wirtschaftstreuhaender .strafverfahren ⟨true, true, false, false⟩ = .darfVerweigern ∧
    aussagerecht .wirtschaftstreuhaender .abgabenverfahren ⟨true, true, false, false⟩ = .wieRechtsanwaltImAbgabenverfahren := by
  decide

end AustrianLawLean.Faelle.Rechtsberufe
