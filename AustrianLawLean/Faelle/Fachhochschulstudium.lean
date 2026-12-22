import AustrianLawLean.FHG.Zugang
import AustrianLawLean.FHG.Beitrag
import AustrianLawLean.FHG.Anerkennung
import AustrianLawLean.FHG.Pruefungen

/-!
# Fall 2.22: Drei Bewerbungen an der Fachhochschule (fiktiver Fall)

## Sachverhalt

An einer Fachhochschule bewerben sich drei Personen (alle Namen erfunden). **Marie** hat ein österreichisches Reifezeugnis und will
den Bachelorstudiengang beginnen. **Tarek** hat eine Lehre und zehn Jahre Berufserfahrung, aber keine Matura; sein Studiengang
verlangt von Studienanfängern ohne Matura Zusatzprüfungen, weil es das Ausbildungsziel erfordert; der Studiengang ist berufsbegleitend
organisiert, und das Curriculum sieht die längere Frist vor. **Ida** hat an einer ausländischen Hochschule ein sechssemestriges
Bachelorstudium abgeschlossen (Zulassung dort nur mit Matura, im Sitzstaat anerkannt) und bewirbt sich für den Masterstudiengang; die
Studiengangsleitung hält das Studium für grundsätzlich gleichwertig, nur einzelne Ergänzungen fehlen. Dazu: Tarek möchte sich 45 ECTS aus
Prüfungen einer Höheren Technischen Lehranstalt und 50 ECTS aus beruflichen Kompetenzen anerkennen lassen. Maries Studienbeitrag soll
363,36 Euro je Semester betragen; Ida kommt aus einem Drittstaat, fällt nicht unter die Personengruppenverordnung, hat eine
Aufenthaltsberechtigung für Studierende; die Kosten betragen 4 000 Euro je Semester. Marie fällt bei einer Lehrveranstaltungsprüfung
zweimal durch.

## Was der Fall zeigt

* Marie hat die Reife; ihre berufliche Qualifikation ist gleichgültig (`marie_zugang`, feststehend schlägt offen).
* Tarek kommt über die berufliche Qualifikation mit Zusatzprüfungen; der Nachweis ist im dritten Semester noch innerhalb der Höchstfrist, weil das Studium
  berufsbegleitend ist und die Verlängerung vorgesehen ist, im vierten nicht (`tarek_zugang`, `tarek_frist`).
* Ida erhält den Zugang zum Master mit der Auflage, Prüfungen während des Masterstudiums abzulegen (`ida_zugang`).
* Tareks Anerkennung von 45 und 50 ECTS (zusammen 95) übersteigt die Summengrenze von 90 (`tarek_anerkennung`); mit 40 ECTS wäre sie zulässig.
* Der Beitrag: für Marie 363,36 Euro zulässig, für Ida nach der Kostendeckung bis 4 000 Euro (`beitrag_marie`, `beitrag_ida`).
* Nach zwei negativen Antritten steht Marie die zweite Wiederholung zu, die kommissionell ist; danach sieht § 18 keine weitere vor (`marie_wiederholung`).

## Verwendete Normen

RIS, Fassung vom 13. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: FHG § 2 (`NOR40278441`), § 3 (`NOR40278442`),
§ 4 (`NOR40278443`), § 12 (`NOR40278446`), § 18 (`NOR40225393`).

## Nicht modelliert

* Alles, was die Module unter „Nicht modelliert“ nennen; vor allem, ob die berufliche Qualifikation „einschlägig“ ist, und das Aufnahmeverfahren.
* Dass der Fall ausgedacht ist: Die Wertungen (Gleichwertigkeit, Einschlägigkeit) sind als entschieden angenommen, wie in den Sätzen unten angegeben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 2.22: Drei Bewerbungen an der Fachhochschule (fiktiv; FHG) | `marie_zugang`, `tarek_zugang`, `ida_zugang`, `tarek_anerkennung`

namespace AustrianLawLean.Faelle.Fachhochschulstudium

open AustrianLawLean.FHG
open AustrianLawLean.Grundlagen (Datum)

/-- Marie: Reifezeugnis (Z 1), keine weitere Urkunde. -/
def marieUrkunden : Zugang.Urkunden where
  reifezeugnis := true
  studienberechtigung := false
  auslaendischGleichwertig := .nein
  postsekundaerAbschluss := false

/-- Marie: Zugang zum Bachelorstudiengang. Annahme: Ob ihre berufliche Qualifikation einschlägig ist, ist offen; es kommt nicht darauf an. -/
theorem marie_zugang :
    Zugang.bachelor (Zugang.universitaetsreife marieUrkunden) .offen true = .ohneAuflage := by decide

/-- Tarek: keine Urkunde nach Abs 5, kein ausländisches Zeugnis. -/
def tarekUrkunden : Zugang.Urkunden where
  reifezeugnis := false
  studienberechtigung := false
  auslaendischGleichwertig := .nein
  postsekundaerAbschluss := false

/-- Tarek: Zugang mit Zusatzprüfungen. Annahme: Die Einschlägigkeit seiner beruflichen Qualifikation ist festgestellt (`.ja`); das Ausbildungsziel erfordert Zusatzprüfungen. -/
theorem tarek_zugang :
    Zugang.bachelor (Zugang.universitaetsreife tarekUrkunden) .ja true = .mitZusatzpruefungen := by decide

/-- Tarek: Der Nachweis der Zusatzprüfungen liegt im dritten Semester (berufsbegleitend, Verlängerung vorgesehen) noch innerhalb der Höchstfrist, im vierten nicht. -/
theorem tarek_frist :
    Zugang.innerhalbHoechstfrist true true 3 = true ∧ Zugang.innerhalbHoechstfrist true true 4 = false := by decide

/-- Ida: Der Weg über ein anderes Studium. Annahme: Die Studiengangsleitung stellt ‚grundsätzlich gleichwertig, Ergänzungen fehlen‘ fest. -/
theorem ida_zugang :
    Zugang.master .nein (Zugang.andereStudium (Zugang.postsekundaer 6 true true) .ergaenzungenFehlen) = .mitAuflage := by decide

/-- Tarek: 45 ECTS aus HTL-Prüfungen (lit b) und 50 ECTS aus Kompetenzen (zusammen 95) übersteigen die Gesamtgrenze von 90; mit 40 und 50 ECTS ginge es. -/
theorem tarek_anerkennung :
    Anerkennung.liegtImRahmen [⟨.bhs, 45⟩] 50 = false ∧ Anerkennung.liegtImRahmen [⟨.bhs, 40⟩] 50 = true := by decide

/-- Der Beitrag für Marie (EWR-Studierende): Die Fachhochschule darf höchstens 363,36 Euro einheben. -/
theorem beitrag_marie :
    Beitrag.pruefe Beitrag.beispielInland 36336 = .zulaessig ∧ Beitrag.pruefe Beitrag.beispielInland 36337 = .unzulaessig := by decide

/-- Ida: Der Beitrag für die Drittstaatengruppe ist bis zu den Kosten zulässig (400 000 Cent), darüber nicht. -/
theorem beitrag_ida :
    let ida : Beitrag.Fall :=
      { studierende := .ordentlich, drittstaatOhnePersonengruppe := true, aufenthaltStudierende := true,
        kostenCent := 400000, ausschliesslichDrittstaat := false }
    Beitrag.pruefe ida 400000 = .zulaessig ∧ Beitrag.pruefe ida 400001 = .unzulaessig := by decide

/-- Marie fällt zweimal durch: nach zwei negativen Antritten (ohne Satzungsregel) die zweite Wiederholung; nach dem dritten negativen Antritt sieht § 18 keine weitere vor. -/
theorem marie_wiederholung :
    Pruefungen.lage 2 0 = .zweiteWiederholung ∧ Pruefungen.lage 3 0 = .keineMehr := by decide

end AustrianLawLean.Faelle.Fachhochschulstudium
