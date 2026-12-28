import AustrianLawLean.FSG.Erteilung
import AustrianLawLean.FSG.Pruefung
import AustrianLawLean.FSGGV.Sehen
import AustrianLawLean.FSGGV.Zucker
import AustrianLawLean.StVO.Unfall
import AustrianLawLean.KFG.Lenkerauskunft

/-!
# Fall 6.21: Führerschein nach Krankheit (fiktiver Fall)

**Dieser Fall ist erfunden.** Namen, Orte und Ereignisse sind nicht echt, und es gibt keine Aktenzahl und keinen Bescheid dazu. Er zeigt nur, wie die Module `FSG.Gutachten`,
`FSG.Erteilung`, `FSG.Pruefung`, `FSGGV.Eignung`, `FSGGV.Sehen` und `FSGGV.Zucker` (Führerscheingesetz, FSG, und FSG-Gesundheitsverordnung, FSG-GV) mit `StVO.Unfall` (StVO § 4) und
`KFG.Lenkerauskunft` (KFG § 103) an einem Sachverhalt zusammenspielen.

## Sachverhalt

Frau Aigner, 34 Jahre, muss ihren Diabetes mit Insulin behandeln. Auf Grund des amtsärztlichen Gutachtens vom 5. Juni 2021 hat sie eine Lenkberechtigung der Klasse B (Gruppe 1) für fünf Jahre
erhalten, mit der Auflage ärztlicher Kontrolluntersuchungen und einer amtsärztlichen Nachuntersuchung bei Ablauf der Befristung. Die Befristung endet nach dem Gutachten am 5. Juni 2026. Am 20. Mai
2026 stellt sie rechtzeitig den Antrag auf Verlängerung. Der Termin bei der Amtsärztin verzögert sich ohne ihr Verschulden. Am 14. Juli 2026 touchiert sie beim Rückwärtsausparken ein geparktes Auto
und verursacht einen Sachschaden; niemand ist anwesend. Am 20. Juli 2026 wird ihr als Zulassungsbesitzerin eine schriftliche Lenkeranfrage der Behörde zugestellt (Parkverstoß in der Nachbarstraße);
sie gibt am 29. Juli 2026 einen Brief zur Post, in dem sie sich als Lenkerin nennt (er langt am 31. Juli ein). Am 20. August 2026 erstellt die Amtsärztin das Gutachten: bedingt geeignet für die Klasse B,
befristet auf fünf Jahre, mit Kontrolluntersuchungen. Die Behörde entscheidet am 10. Dezember 2026.

**Annahmen des Falls** (sie stehen so in den Beispielen unten): Die fachärztliche Stellungnahme ist befürwortend, Frau Aigner versteht die Risiken der Hypoglykämie und beherrscht ihren Zustand;
in den letzten 12 Monaten ist keine schwere Hypoglykämie aufgetreten. Sie misst 168 cm, sieht und hört ausreichend. Die kraftfahrspezifische Leistungsfähigkeit bejaht die Amtsärztin. Frau Aigner ist
verkehrszuverlässig und hat die Unterweisung in lebensrettenden Sofortmaßnahmen früher nachgewiesen. Die Behörde nimmt an, dass sie die fachliche Befähigung noch besitzt (§ 10 Abs 4 FSG). Das Modell wendet dafür die Erleichterung des § 10 Abs 4 an, obwohl der Antrag (20. Mai 2026) *vor* dem Erlöschen (5. Juni 2026) gestellt wurde, der Wortlaut aber einen Antrag „seit dem Erlöschen“ nennt: eine Annahme des Falls, keine Auskunft (siehe „Nicht modelliert“).

Wie lange galt die Lenkberechtigung, wann endete die Befugnis, nach Fristablauf weiterzulenken, und durfte sie am 14. Juli noch fahren? Welche Pflichten hatte sie nach dem Sachschaden? Was sagt das
Gutachten, und kann die Behörde die Lenkberechtigung am 10. Dezember 2026 verlängern? Was gälte, wenn sie Berufskraftfahrerin der Gruppe 2 werden wollte?

## Was der Fall zeigt

* **Befristung und Kontrolltermine (`befristung_und_kontrollen`):** Fünf Jahre vom Tag der Ausfertigung des Gutachtens (§ 8 Abs 3a FSG) ergeben den 5. Juni 2026; mindestens zwei Kontrollen im
  Abstand von 30 Monaten (VwGH Ra 2020/11/0052: „implizit mindestens zwei Kontrolluntersuchungen im genannten fünfjährigen Zeitraum, also im Zeitabstand von 2,5 Jahren“) fallen auf den 5. Dezember 2023 und den
  5. Juni 2026. Hätte die Behörde jährliche Kontrollen verlangt, wäre eine nähere Begründung nötig; dass zwei Kontrollen im Regelabstand keine bräuchten, ist nur der Umkehrschluss (Ra 2020/11/0152 verlangt allgemein nachvollziehbare Begründung der Zeitabstände).
* **Weiterlenken (`weiterlenken_fall`):** Sie war am 14. Juli 2026 zum Lenken berechtigt, weil sie den Antrag rechtzeitig (vor Ablauf der Befristung) gestellt hat, die rechtzeitige Verlängerung ohne ihr Verschulden nicht
  möglich war und die drei Monate nicht abgelaufen waren (§ 8 Abs 5 FSG). Letzter Tag ist der 5. September 2026; ab 6. September nicht mehr (Zählweise nach VwGH 2001/11/0165, 22. Oktober 2002, `ECLI:AT:VWGH:2002:2001110165.X01`). Ist das Verschulden unbeurteilt,
  ist das Weiterlenken nicht erlaubt, sondern offen; hat sie den Antrag erst nach Fristablauf gestellt, besteht die Befugnis nicht.
* **Die Pflichten nach dem Sachschaden (`unfall_sachschaden`):** Sie musste anhalten und die Polizei ohne unnötigen Aufschub verständigen (§ 4 Abs 5 StVO), eine Hilfepflicht gab es nicht. Dass sie dabei
  nur auf Grund der Befugnis nach § 8 Abs 5 FSG fuhr, ändert an § 4 StVO nichts.
* **Die Lenkerauskunft (`lenkerauskunft_fall`):** Das Fristende ist der 3. August 2026; maßgebend ist die Postaufgabe am 29. Juli: rechtzeitig, erfüllt. Zur Post erst am 4. August wäre sie zu spät.
* **Das Gutachten (`gutachten_aus_eignung`):** Die Amtsärztin sagt „bedingt geeignet“, nicht „geeignet“: Der Teil Gesundheit ist nach der Sonderregel für die Zuckerkrankheit (§ 11 FSG-GV) „unter Bedingungen“:
  Befristung auf höchstens 60 Monate und Kontrolluntersuchungen mit Nachuntersuchung. Die anderen drei Teile (Körpergröße, Freiheit von Behinderungen, kraftfahrspezifische Leistungsfähigkeit) sind erfüllt.
  Ist die Stellungnahme des Facharztes nicht entschieden (`offen`), gibt es keinen Ausspruch.
* **Die Verlängerung (`verlaengerung_erteilbar`):** Der VwGH behandelt das Verfahren über die Verlängerung als selbständiges neues Verfahren, in dem zu prüfen ist, ob die Voraussetzungen vorliegen, „die auch für
  die Erteilung einer Lenkberechtigung maßgeblich sind“ (VwGH 2000/11/0254, 28. Juni 2001, `ECLI:AT:VWGH:2001:2000110254.X01`). Das Gutachten vom 20. August 2026 ist am 10. Dezember nicht älter als 18 Monate (§ 8 Abs 1 FSG); die übrigen Voraussetzungen sind
  bejaht: erteilbar mit Bedingungen (§ 5 Abs 5 FSG). Die neue Befristung endet am 20. August 2031. Das Gutachten ersetzt nicht die Erteilung durch die Behörde (VwGH Ra 2023/02/0049).
* **Variante: Gruppe 2 (`variante_gruppe2`):** Für Klasse C (Gruppe 2) hätte schon eine schwere Hypoglykämie in den letzten 12 Monaten genügt, um sie auszuschließen (§ 11 Abs 3 Z 1 FSG-GV); das Gutachten
  lautete „nicht geeignet“, und die Lenkberechtigung ist nicht erteilbar. Gruppe 2 hat eine kürzere Höchstdauer (36 statt 60 Monate).

## Verwendete Normen

RIS, geltende Fassung am 10. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: FSG §§ 3, 5 (`NOR40277332`, `NOR40216159`, siehe `FSG/Erteilung`), § 8 (`NOR40277336`, siehe `FSG/Gutachten`),
§§ 10, 11, 13 (siehe `FSG/Pruefung`); FSG-GV §§ 3, 5, 6 (siehe `FSGGV/Eignung`), § 11 (`NOR40200969`, siehe `FSGGV/Zucker`); StVO § 4 (`NOR40214078`, siehe `StVO/Unfall`); KFG § 103 (`NOR40253991`, siehe `KFG/Lenkerauskunft`).

## Nicht modelliert

* Die Strafen: das Lenken nach Ablauf der Berechtigung (§ 37 FSG, siehe `FSG/Strafen37`), die Übertretung nach § 4 StVO (§ 99 StVO) und § 103 KFG; die Entziehung nach § 24 FSG bei fehlender Eignung (siehe `FSG/Entziehung`); Beweisfragen.
* Der Inhalt der fachärztlichen Stellungnahme und des Befunds (ob Frau Aigner die Risiken versteht, ist hier Annahme), die Kontrolltermine im Kalender (nur die Rechenregel), die Bestätigung über die rechtzeitige
  Antragstellung (§ 8 Abs 5 Satz 2 FSG), die Eintragung der Befristung im Führerschein (§ 13 Abs 5 FSG) und der vorläufige Führerschein (kein Prüfungsfall).
* Ob § 10 Abs 4 FSG (Absehen vom Nachweis der fachlichen Befähigung) auch bei einem Verlängerungsantrag *vor* dem Erlöschen der Lenkberechtigung gilt: Wortlaut „seit dem Erlöschen“; `ohneGutachtenWiedererteilung` prüft `erloschen ≤ antrag` nicht
  (**Lesart**, offen). Ebenso gilt „zwei Kontrollen im Regelabstand brauchen keine Begründung“ nur als Umkehrschluss aus Ra 2020/11/0052; Ra 2020/11/0152 verlangt allgemein nachvollziehbar begründete Zeitabstände.
* Dass sich die Verzögerung „ohne Verschulden“ nach Beweislage beurteilt: Das Modell nimmt sie als Wertung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 6.21: Führerschein nach Krankheit (fiktiv): FSG, FSG-GV, StVO § 4, KFG § 103 | `befristung_und_kontrollen`, `weiterlenken_fall`, `gutachten_aus_eignung`, `verlaengerung_erteilbar`, `variante_gruppe2`

namespace AustrianLawLean.Faelle.FuehrerscheinNachKrankheit

open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.AVG.Fristen
open AustrianLawLean.FSG
open AustrianLawLean.FSGGV
open AustrianLawLean.StVO.Unfall

/-- Frau Aigner: Zuckerkrank mit Insulin, Gruppe 1, befürwortende fachärztliche Stellungnahme, keine schwere Hypoglykämie in den letzten 12 Monaten, keine Wahrnehmungsstörung. -/
def aignerZucker : Zucker.Eingabe :=
  { gruppe := .eins, stellungnahmeBefuerwortend := .ja, mitInsulinOderTabletten := .ja, keineSchwereHypoglykaemie12Monate := .ja,
    keineWahrnehmungsstoerung := .ja, ueberwachungNachgewiesen := .ja, risikenVerstanden := .ja, keineAnderenKomplikationen := .ja,
    wiederholteSchwereHypoglykaemieWach := .nein }

/-- Teil 1: Die Befristung und die Kontrollen. Gutachten vom 5. Juni 2021 plus 60 Monate: 5. Juni 2026. Zwei Kontrollen im Regelabstand von 30 Monaten: 5. Dezember 2023 und 5. Juni 2026; keine nähere Begründung nötig;
    jährliche Kontrollen (4 Stück, Abstand 12) bräuchten eine. -/
theorem befristung_und_kontrollen :
    Gutachten.befristungsEnde ⟨2021, 6, 5⟩ 60 = ⟨2026, 6, 5⟩ ∧
    Gutachten.befristungsEnde ⟨2021, 6, 5⟩ (Zucker.regelAbstandMonate 60) = ⟨2023, 12, 5⟩ ∧
    Gutachten.befristungsEnde ⟨2021, 6, 5⟩ (2 * Zucker.regelAbstandMonate 60) = ⟨2026, 6, 5⟩ ∧
    Zucker.begruendungNoetig 60 2 30 = false ∧ Zucker.begruendungNoetig 60 4 12 = true := by
  decide

/-- Teil 2: Das Weiterlenken nach § 8 Abs 5 FSG. Befristung bis 5. 6. 2026, Antrag am 20. 5. 2026, ohne Verschulden nicht rechtzeitig verlängert: am 14. 7. 2026 berechtigt, bis 5. 9. 2026 (letzter Tag der drei Monate),
    ab 6. 9. 2026 nicht mehr. Ohne Entscheidung über das Verschulden offen; bei Antrag erst am 6. 6. 2026 nicht berechtigt. -/
theorem weiterlenken_fall :
    Gutachten.weiterlenken ⟨2026, 6, 5⟩ ⟨2026, 5, 20⟩ ⟨2026, 7, 14⟩ .ja false = .ja ∧
    Gutachten.weiterlenken ⟨2026, 6, 5⟩ ⟨2026, 5, 20⟩ ⟨2026, 9, 5⟩ .ja false = .ja ∧
    Gutachten.weiterlenken ⟨2026, 6, 5⟩ ⟨2026, 5, 20⟩ ⟨2026, 9, 6⟩ .ja false = .nein ∧
    Gutachten.weiterlenken ⟨2026, 6, 5⟩ ⟨2026, 5, 20⟩ ⟨2026, 7, 14⟩ .offen false = .offen ∧
    Gutachten.weiterlenken ⟨2026, 6, 5⟩ ⟨2026, 6, 6⟩ ⟨2026, 7, 14⟩ .ja false = .nein := by
  decide

/-- Frau Aigner beim Sachschaden: Sie ist Lenkerin, beschädigt ein geparktes Auto, niemand ist anwesend, weitere Schäden sind nicht zu befürchten, es gibt keine amtliche Aufnahme. -/
def aignerUnfall : Sachverhalt :=
  { verkehrsunfall := .ja, ursaechlich := .ja, weitereSchaeden := .nein, lenker := true, schaden := .fremderSach, nachweis := .keiner,
    amtlicheAufnahme := false }

/-- Teil 3: § 4 StVO bei Sachschaden: anhalten und die Polizei ohne unnötigen Aufschub verständigen, keine Hilfe, keine sofortige Verständigung (nur bei Personenschaden). -/
theorem unfall_sachschaden :
    (pflichten aignerUnfall).anhalten = ja ∧ (pflichten aignerUnfall).polizeiOhneAufschub = ja ∧
    (pflichten aignerUnfall).hilfe = nein ∧ (pflichten aignerUnfall).polizeiSofort = nein := by
  decide

/-- Teil 4: Die Lenkerauskunft. Zugestellt am 20. Juli 2026, Fristende 3. August; zur Post am 29. Juli: erfüllt; zur Post am 4. August: zu spät. -/
def anfrage : KFG.Lenkerauskunft.Anfrage := { schriftlich := true, zugestellt := tagNr 2026 7 20 }

theorem lenkerauskunft_fall :
    KFG.Lenkerauskunft.fristEnde kalender2026 anfrage = some (tagNr 2026 8 3) ∧
    KFG.Lenkerauskunft.beurteile kalender2026 anfrage
      (some { einlangen := tagNr 2026 7 31, postaufgabe := some (tagNr 2026 7 29), inhalt := .lenkerBenannt true true }) false false = .erfuellt ∧
    KFG.Lenkerauskunft.beurteile kalender2026 anfrage
      (some { einlangen := tagNr 2026 8 6, postaufgabe := some (tagNr 2026 8 4), inhalt := .lenkerBenannt true true }) false false = .zuSpaet := by
  decide

/-- Der Befund der Amtsärztin: schwere Allgemeinerkrankung (Zuckerkrankheit) festgestellt, alle Behinderungen verneint, Leistungsfähigkeit bejaht. Die übrigen Felder des Befunds sind verneint. -/
def aignerBefund : Eignung.Befund :=
  { schwereErkrankung := .ja, nervensystem := .nein, bewusstseinsstoerung := .nein, psychischeErkrankungOderAbhaengigkeit := .nein,
    augenerkrankung := .nein, koordinationsstoerung := .nein, respiratorischeInsuffizienz := .nein, gliedmassendefekt := .nein,
    eingeschraenkteBeweglichkeit := .nein, gleichgewichtsstoerung := .nein, leistungsfaehigkeit := .ja }

/-- Die vier Teile der Eignung für Frau Aigner (Gruppe 1): Gesundheit nach der Sonderregel (§ 11 FSG-GV), Körpergröße 168 cm (155 genügen), keine Behinderung (Sehvermögen und Hörvermögen genügen), Leistungsfähigkeit. -/
def aignerEignung : Eignung.Teil :=
  Eignung.gesamt
    (Eignung.gesundheitTeil aignerBefund (Zucker.entscheidung aignerZucker).teil)
    (Eignung.koerpergroesse .eins 168 .nein)
    (Eignung.behinderungenTeil aignerBefund
      (nicht (ofBool (Sehen.visusGenuegt .eins 100 100 100))) (nicht (ofBool (Eignung.hoerenErreicht .eins 300))) .nein)
    (Eignung.leistungTeil aignerBefund)

/-- Teil 5: Das Gutachten. Die Sonderregel ergibt „unter Bedingungen“ (60 Monate, Kontrollauflage); alle vier Teile zusammen sind „unter Bedingungen“; der Ausspruch ist „bedingt geeignet“. Ohne Entscheidung des
    Facharztes ist der Ausspruch offen (`none`); mit einer schweren Hypoglykämie in Gruppe 2 „nicht geeignet“. -/
theorem gutachten_aus_eignung :
    Zucker.entscheidung aignerZucker = .unterBedingungen { hoechstMonate := some 60, kontrollAuflage := true } ∧
    aignerEignung = .unterBedingungen ∧
    Gutachten.ausspruchVon aignerEignung = some .bedingtGeeignet ∧
    Gutachten.ausspruchVon (Eignung.gesamt (Eignung.gesundheitTeil aignerBefund (Zucker.entscheidung { aignerZucker with stellungnahmeBefuerwortend := .offen }).teil)
      .erfuellt .erfuellt .erfuellt) = none := by
  decide

/-- Das Gutachten vom 20. August 2026 mit dem Ausspruch aus der Eignung und der Befristung auf 60 Monate. -/
def aignerGutachten : Gutachten.Gutachten :=
  { ausfertigung := ⟨2026, 8, 20⟩, ausspruch := Gutachten.ausspruchVon aignerEignung, befristungMonate := some 60 }

/-- Der Antrag auf Verlängerung am 10. Dezember 2026, geprüft wie eine Erteilung: Klasse B, 34 Jahre, Mindestalter und Vorbesitz erfüllt, das Gutachten ist aktuell, die Befähigung noch anzunehmen (§ 10 Abs 4). -/
def aignerAntrag : Erteilung.Antrag :=
  { klasse := .B, alterJahre := 34, entscheidung := ⟨2026, 12, 10⟩, gutachten := some aignerGutachten, verkehrszuverlaessig := .ja,
    fachlichBefaehigt := Pruefung.ohneGutachtenWiedererteilung true ⟨2026, 6, 5⟩ ⟨2026, 5, 20⟩ true .ja, unterweisung := .ja }

/-- Teil 6: Die Verlängerung am 10. Dezember 2026: erteilbar mit Bedingungen; das Gutachten vom 20. August 2026 ist aktuell; die neue Befristung endet am 20. August 2031. Mit einem Gutachten vom 9. Juni 2025 wäre es am
    10. Dezember 2026 zu alt (mehr als 18 Monate), und das Ergebnis lautete nicht erteilbar. -/
theorem verlaengerung_erteilbar :
    Erteilung.ergebnis aignerAntrag = .erteilbar .mitBedingungen ∧
    Gutachten.tragtErteilung aignerGutachten ⟨2026, 12, 10⟩ = .ja ∧
    Gutachten.befristungsEnde ⟨2026, 8, 20⟩ 60 = ⟨2031, 8, 20⟩ ∧
    Erteilung.ergebnis { aignerAntrag with gutachten := some { aignerGutachten with ausfertigung := ⟨2025, 6, 9⟩ } } = .nichtErteilbar [.gesundheit] := by
  decide

/-- Variante: Frau Aigner wäre Berufskraftfahrerin und wollte Klasse C (Gruppe 2): Eine schwere Hypoglykämie in den letzten 12 Monaten schließt die Lenkberechtigung der Gruppe 2 aus; der Ausspruch lautet „nicht
    geeignet“. Die Höchstdauer der Gruppe 2 wäre 36 statt 60 Monate. -/
theorem variante_gruppe2 :
    Zucker.entscheidung { aignerZucker with gruppe := .zwei, keineSchwereHypoglykaemie12Monate := .nein } = .nichtErteilbar ∧
    Gutachten.ausspruchVon (Eignung.gesamt
      (Eignung.gesundheitTeil aignerBefund (Zucker.entscheidung { aignerZucker with gruppe := .zwei, keineSchwereHypoglykaemie12Monate := .nein }).teil)
      .erfuellt .erfuellt .erfuellt) = some .nichtGeeignet ∧
    Zucker.hoechstMonate .zwei = 36 ∧ Zucker.hoechstMonate .eins = 60 := by
  decide

end AustrianLawLean.Faelle.FuehrerscheinNachKrankheit
