import AustrianLawLean.FSGGV.Eignung
import AustrianLawLean.Grundlagen.Datum

/-!
# Das ärztliche Gutachten: Ausspruch, Alter, Befristung, Weiterlenken, Beobachtungsfahrt (FSG §§ 8, 9; FSG-GV § 2)

Fassung: RIS, geltende Fassung am 10. Dezember 2026, CC BY 4.0. Führerscheingesetz, Gesetzesnummer 10012723: § 8 `NOR40277336`, § 9 `NOR40129849`; FSG-GV § 2 `NOR40131371` (Gesetzesnummer 10012726).

§ 8 Abs 1 FSG: „Vor der Erteilung einer Lenkberechtigung hat der Antragsteller der Behörde ein ärztliches Gutachten vorzulegen, daß er zum Lenken von Kraftfahrzeugen gesundheitlich geeignet ist. Das
ärztliche Gutachten hat auszusprechen, für welche Gruppe(n) von Lenkberechtigungen der Antragsteller gesundheitlich geeignet ist, darf im Zeitpunkt der Entscheidung nicht älter als 18 Monate sein und ist
von einem in die Ärzteliste eingetragenen sachverständigen Arzt gemäß § 34 zu erstellen. […]“

§ 8 Abs 2 FSG: „Sind zur Erstattung des ärztlichen Gutachtens besondere Befunde oder im Hinblick auf ein verkehrspsychologisch auffälliges Verhalten eine Stellungnahme einer verkehrspsychologischen
Untersuchungsstelle erforderlich, so ist das ärztliche Gutachten von einem Amtsarzt zu erstellen; der Antragsteller hat diese Befunde oder Stellungnahmen zu erbringen. Wenn im Rahmen der amtsärztlichen
Untersuchung eine sichere Entscheidung im Hinblick auf die gesundheitliche Eignung nicht getroffen werden kann, so ist erforderlichenfalls eine Beobachtungsfahrt anzuordnen.“

§ 8 Abs 3 FSG: „Das ärztliche Gutachten hat abschließend auszusprechen: „geeignet“, „bedingt geeignet“, „beschränkt geeignet“ oder „nicht geeignet“. Ist der Begutachtete nach dem ärztlichen Befund
1. gesundheitlich zum Lenken von Kraftfahrzeugen einer oder mehrerer Klassen ohne Einschränkung geeignet, so hat das Gutachten „geeignet“ für diese Klassen zu lauten; 2. zum Lenken von Kraftfahrzeugen
einer oder mehrerer Klassen nur unter der Voraussetzung geeignet, dass er Körperersatzstücke oder Behelfe oder dass er nur Fahrzeuge mit bestimmten Merkmalen verwendet oder dass er sich ärztlichen
Kontrolluntersuchungen unterzieht, so hat das Gutachten „bedingt geeignet“ für die entsprechenden Klassen zu lauten und Befristungen, Auflagen oder zeitliche, örtliche oder sachliche Beschränkungen der
Gültigkeit anzuführen, unter denen eine Lenkberechtigung ohne Gefährdung der Verkehrssicherheit erteilt werden kann; dies gilt auch für Personen, deren Eignung nur für eine bestimmte Zeit angenommen werden
kann und bei denen amtsärztliche Nachuntersuchungen erforderlich sind; 3. zum Lenken nur eines bestimmten Fahrzeuges nach § 2 Z 24 KFG 1967 geeignet, so hat das Gutachten „beschränkt geeignet“ zu lauten und
anzugeben, durch welche körperlichen Beeinträchtigungen die Eignung beschränkt ist und in welcher Form diese körperlichen Beeinträchtigungen ausgeglichen werden können; 4. zum Lenken von Kraftfahrzeugen
einer oder mehrerer Klassen nicht geeignet, so hat das Gutachten „nicht geeignet“ für die entsprechenden Klassen zu lauten.“

§ 8 Abs 3a FSG: „Die Dauer der Befristung ist vom Zeitpunkt der Ausfertigung des amtsärztlichen Gutachtens zu berechnen. […]“

§ 8 Abs 4 FSG: „Wenn das ärztliche Gutachten die Eignung zum Lenken von Kraftfahrzeugen von der Erfüllung bestimmter Auflagen, wie insbesondere die Verwendung von bestimmten Behelfen oder die regelmäßige
Beibringung einer fachärztlichen Stellungnahme abhängig macht, so sind diese Auflagen beim Lenken von Kraftfahrzeugen zu befolgen.“

§ 8 Abs 5 FSG: „Eine Person, deren Lenkberechtigung durch den Ablauf einer Befristung erloschen ist und die den Antrag auf Verlängerung der Lenkberechtigung vor Ablauf der Befristung gestellt hat, ist
berechtigt, für längstens drei weitere Monate nach Ablauf der Befristung im Bundesgebiet Kraftfahrzeuge der entsprechenden Klasse zu lenken, wenn die rechtzeitige Verlängerung der Lenkberechtigung ohne
Verschulden der betreffenden Person nicht möglich war. Über die rechtzeitige Einbringung des Antrages ist von der Behörde eine Bestätigung auszustellen, die der Lenker gemäß § 14 Abs. 1 mit sich zu führen
hat. […] Die Berechtigung erlischt jedenfalls mit Erlassung eines abweisenden Bescheides über den Antrag auf Verlängerung der Lenkberechtigung.“

§ 9 Abs 3 FSG: „Die Beobachtungsfahrt darf nur mit einem Schulfahrzeug (§ 112 Abs. 3 KFG 1967) der in Betracht kommenden Klasse von Kraftfahrzeugen (§ 2 Abs. 1) vorgenommen werden; ist jedoch angesichts
besonderer Umstände eine Gefährdung der Verkehrs- und Betriebssicherheit nicht zu befürchten, so kann die Beobachtungsfahrt, insbesondere bei Besitzern einer Lenkberechtigung, auch mit einem anderen
geeigneten Kraftfahrzeug der in Betracht kommenden Klasse vorgenommen werden. Personen, die nach dem ärztlichen Gutachten „beschränkt geeignet“ sind, haben das entsprechende Ausgleichkraftfahrzeug
bereitzustellen.“

§ 9 Abs 5 Satz 1 FSG: „Wenn die Beobachtungsfahrt ergibt, daß die körperlichen Mängel mit einem oder mehreren bestimmten, für den Begutachteten umgebauten Kraftfahrzeugen hinlänglich ausgeglichen werden, so
sind Kennzeichen und Fahrgestellnummer dieser Fahrzeuge im ärztlichen Gutachten nachzutragen und im Führerschein zu vermerken.“

§ 2 Abs 4 Satz 1 FSG-GV: „Bei der Erstellung des ärztlichen Gutachtens darf keine fachärztliche oder verkehrspsychologische Stellungnahme miteinbezogen werden, die älter als sechs Monate ist.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: VwGH, Norm „FSG 1997 §8“ (Treffer gelesen: 10 von 100) und „FSG 1997 §9“ am 10. Dezember 2026.

* **VwGH Ra 2023/02/0049** (18. April 2023, `ECLI:AT:VWGH:2023:RA2023020049.L01`): »Für die Annahme, dass das im Zuge der amtsärztlichen Untersuchung erstellte Gutachten die behördliche Erteilung einer
  Lenkberechtigung ersetze, gibt es keine gesetzliche Grundlage.« Anwendung: `Ausspruch` ist nur Voraussetzung, nie Entscheidung (siehe `FSG/Erteilung`).
* **VwGH Ra 2024/11/0152** (19. November 2024, `ECLI:AT:VWGH:2024:RA2024110152.L02`): »Für die Überprüfbarkeit der Schlüssigkeit eines Gutachtens ist es notwendig, dass der Befund all jene
  Grundlagen und die Art ihrer Beschaffung nennt, die für das Gutachten verwendet wurden. Fehlt es daran, belastet dies das Sachverständigengutachten mit einem wesentlichen Mangel.« (Stammrechtssatz 2005/11/0209.)
  Anwendung: Das Modell kennt den Befund nur als Wertungen
  (`FSGGV/Eignung.Befund`); die Nachvollziehbarkeit ist nicht modelliert.
* **VwGH Ra 2020/11/0222** (11. April 2022, `ECLI:AT:VWGH:2022:RA2020110222.L09`): »Eine auf § 5 Abs. 5 FSG 1997 gestützte Auflage ist mit einer Befristung und der Auflage einer amtsärztlichen Nachuntersuchung bei
  Ablauf der Befristung zu verbinden.« Anwendung: `FSGGV/Zucker.kontrolleOhneBefristung`.
* **VwGH 2001/11/0165** (22. Oktober 2002, `ECLI:AT:VWGH:2002:2001110165.X01`): »Die Lenkberechtigung des Beschwerdeführers war gemäß § 8 Abs. 3 Z. 2 FSG 1997 mit 15. März 2001 befristet. Auf Grund seines am
  8. März 2001, sohin rechtzeitig im Sinne des Abs. 5 dieser Gesetzesstelle, gestellten Antrages war aber der Beschwerdeführer berechtigt, bis zu drei Monate nach Ablauf der Befristung ein Kraftfahrzeug wie bisher
  weiter zu lenken. Mit Ablauf der Frist von drei Monaten (im Beschwerdefall also ab 16. Juni 2001) war diese Berechtigung aber weggefallen«. Anwendung: Fristende 15. März plus drei Monate ist der 15. Juni; ab 16. Juni
  ist das Weiterlenken weggefallen (`weiterlenken_vwgh_2001`).
* **VwGH Ra 2020/11/0052** (23. März 2021, `ECLI:AT:VWGH:2021:RA2020110052.L01`): In diesem Fall wurde eine Lenkberechtigung der Gruppe 1 durch Bescheid vom 16. Juli 2018 bis zum 12. Juli 2023 befristet, das Gutachten
  war vom 12. Juli 2018: genau 60 Monate (Praxisfall 16; `befristungsEnde`).

## Befunde

* **Der Ausspruch hat vier Werte und ein „offen“** (`Ausspruch`, `ausspruchVon`): „geeignet“, „bedingt geeignet“, „beschränkt geeignet“, „nicht geeignet“. Eine Eignung nur unter Bedingungen ist „bedingt“, nicht „geeignet“
  (`ausspruch_bedingt_nie_ohne_bedingung`), und ein offener Teil ergibt keinen Ausspruch (`none`, nie ein stillschweigendes „geeignet“).
* **Das Gutachten gilt höchstens 18 Monate, Stellungnahmen höchstens 6** (`gutachtenAktuell_grenzen`, `stellungnahmeAktuell_grenzen`). **Lesart**: Maßgeblich ist der Tag der Entscheidung; „nicht älter als 18 Monate“ heißt, die
  Entscheidung fällt spätestens auf den Tag, der durch seine Zahl dem Tag der Ausfertigung entspricht (`Datum.plusMonate`); ein Tag später ist es zu alt. Der Gesetzeswortlaut sagt nicht, welcher Tag der letzte ist; die
  Rechtsprechung dazu wurde nicht gefunden.
* **Die Befristung rechnet ab Ausfertigung des Gutachtens** (`befristungsEnde`, `befristung_ab_ausfertigung`): nicht ab dem Antrag und nicht ab dem Bescheid (Abs 3a). Am Fall Ra 2020/11/0052: 12. Juli 2018 plus 60 Monate
  ist der 12. Juli 2023, genau der Tag im Bescheid (`befristung_beispiel_vwgh`).
* **Das Weiterlenken nach Fristablauf hat zwei Voraussetzungen und ein Ende** (`weiterlenken_grenzen`): rechtzeitiger Antrag **und** fehlendes Verschulden an der
  verspäteten Verlängerung (§ 8 Abs 5 Satz 1: Antrag „vor Ablauf der Befristung“; **Lesart**: ein Antrag am letzten Tag der Befristung ist noch „vor Ablauf“ gestellt, ein Antrag am Folgetag nicht mehr; die
  Rechtsprechung dazu wurde nicht gefunden); längstens drei Monate; endet mit einem abweisenden Bescheid sofort. Die Zählweise des Endes hat der VwGH in 2001/11/0165 an einem Fall gezeigt (der Rechtssatz nennt das Verschulden nicht; im Test ist es als `ja` angenommen): Befristung bis 15. März 2001, Weiterlenken „ab 16. Juni 2001“ weggefallen, also letzter Tag `Datum.plusMonate ende 3`
  (`weiterlenken_vwgh_2001`). Die Frist läuft vom Ablauf der Befristung (nicht vom Antrag und nicht vom Bescheid), diese ihrerseits von der Ausfertigung des Gutachtens (Abs 3a).
* **Die Verschuldensfrage ist eine Wertung** (`weiterlenken_verschulden_offen`): `Berechtigung` hat die Werte `ja`, `nein`, `offen`; ohne Entscheidung über das Verschulden ist das Weiterlenken nicht „erlaubt“, sondern
  offen.
* **Beobachtungsfahrt: Schulfahrzeug als Regel** (`beobachtungsfahrzeug_regel`): Ein anderes Fahrzeug nur, wenn eine Gefährdung „nicht zu befürchten“ ist (Wertung); ist das nicht entschieden, ist die Fahrt nicht erlaubt (`offen`).
* **Gutachten ist nicht Erteilung** (Ra 2023/02/0049): `Gutachten` enthält keinen Ausspruch „erteilt“.

## Nicht modelliert

* § 8 Abs 1 Satz 3 (militärärztliche Feststellung), § 8 Abs 2a (Gebührenbefreiung), Abs 6 (Verordnungsermächtigung); die Bestellung der Sachverständigen (§ 34, siehe `FSG/Fahrpruefer34`).
* § 9 Abs 1 (technisches Gutachten über Bauart und Ausrüstung), Abs 2 (Beobachtungsfahrt vor Erstellung), Abs 4 (Begleiter bei der Beobachtungsfahrt), Abs 5 Satz 2 (Berichtigung des Führerscheins bei Fahrzeugwechsel).
* Die Antragstellung bei einer Behörde nach Wahl (Abs 3a Satz 2), die Ausstellung der Bestätigung (Abs 5 Satz 2) und die sinngemäße Anwendung der §§ 24 ff auf die Berechtigung des Abs 5 (Satz 3).
* Die Beweisfragen (Nachvollziehbarkeit des Gutachtens, Würdigung), und welche Gutachter „in die Ärzteliste eingetragen“ sind.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8, 9 FSG, § 2 FSG-GV (Ausspruch, Alter von 18 Monaten, Befristung ab Ausfertigung, Weiterlenken drei Monate, Beobachtungsfahrt), VwGH 2001/11/0165, Ra 2020/11/0052 | `befristung_ab_ausfertigung`, `weiterlenken_vwgh_2001`, `weiterlenken_grenzen`, `gutachtenAktuell_grenzen`, `tragt_erteilung_faelle`

namespace AustrianLawLean.FSG.Gutachten

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.FSGGV.Eignung (Teil)

/-- § 8 Abs 3 FSG: Der abschließende Ausspruch des ärztlichen Gutachtens für eine Klasse oder Klassengruppe. Das Gutachten kennt keinen Ausspruch „erteilt“: Die Lenkberechtigung erteilt die Behörde (VwGH Ra 2023/02/0049). -/
inductive Ausspruch where
  /-- Z 1: ohne Einschränkung geeignet. -/
  | geeignet
  /-- Z 2: nur unter Befristung, Auflage oder Beschränkung geeignet. -/
  | bedingtGeeignet
  /-- Z 3: nur zum Lenken eines bestimmten Fahrzeugs (nach § 2 Z 24 KFG 1967) geeignet. -/
  | beschraenktGeeignet
  /-- Z 4: nicht geeignet. -/
  | nichtGeeignet
  deriving DecidableEq, Repr

/-- § 8 Abs 3: Der Ausspruch aus dem Ergebnis der Eignungsprüfung. `erfuellt` ergibt „geeignet“; `unterBedingungen` ergibt „bedingt geeignet“, bei Beschränkung auf ein bestimmtes Fahrzeug (`nurBestimmtesFahrzeug`)
    „beschränkt geeignet“; `nichtErfuellt` ergibt „nicht geeignet“. Ein offener Teil ergibt keinen Ausspruch (`none`). -/
def ausspruchVon (t : Teil) (nurBestimmtesFahrzeug : Bool := false) : Option Ausspruch :=
  match t with
  | .erfuellt => some .geeignet
  | .unterBedingungen => if nurBestimmtesFahrzeug then some .beschraenktGeeignet else some .bedingtGeeignet
  | .nichtErfuellt => some .nichtGeeignet
  | .offen => none

/-- Der Ausspruch „bedingt geeignet“ kommt nur aus bedingter Eignung, „geeignet“ nur aus voller; ein offener Teil ergibt nie einen Ausspruch. -/
theorem ausspruch_bedingt_nie_ohne_bedingung :
    ausspruchVon .unterBedingungen = some .bedingtGeeignet ∧ ausspruchVon .unterBedingungen true = some .beschraenktGeeignet ∧
    ausspruchVon .erfuellt = some .geeignet ∧ ausspruchVon .nichtErfuellt = some .nichtGeeignet ∧
    ausspruchVon .offen = none ∧ ausspruchVon .offen true = none := by
  decide

/-- Wer erstellt das Gutachten? Nach Abs 1 ein sachverständiger Arzt, nach Abs 2 ein Amtsarzt, wenn besondere Befunde oder eine verkehrspsychologische Stellungnahme erforderlich sind. -/
inductive Gutachter where
  /-- Ein in die Ärzteliste eingetragener sachverständiger Arzt (Abs 1). -/
  | sachverstaendigerArzt
  /-- Ein Amtsarzt (Abs 2). -/
  | amtsarzt
  deriving DecidableEq, Repr

/-- § 8 Abs 1 und 2: Der mindestens erforderliche Gutachter. Sind besondere Befunde oder eine verkehrspsychologische Stellungnahme erforderlich (Wertung), ist es ein Amtsarzt; sonst genügt der sachverständige Arzt;
    ist die Erforderlichkeit nicht beurteilt, ist es offen (`none`). -/
def gutachterNoetig (besondereBefunde : Wertung) : Option Gutachter :=
  match besondereBefunde with
  | .ja => some .amtsarzt
  | .nein => some .sachverstaendigerArzt
  | .offen => none

/-- § 8 Abs 1 und 2: Besondere Befunde verlangen den Amtsarzt; ohne sie genügt der sachverständige Arzt; ohne Beurteilung bleibt es offen. -/
theorem gutachter_noetig_faelle :
    gutachterNoetig .ja = some .amtsarzt ∧ gutachterNoetig .nein = some .sachverstaendigerArzt ∧ gutachterNoetig .offen = none := by
  decide

/-- § 8 Abs 1 Satz 2: Ist das Gutachten am Tag der Entscheidung nicht älter als 18 Monate? **Lesart**: Der letzte Tag ist `Datum.plusMonate ausfertigung 18`. -/
def gutachtenAktuell (ausfertigung entscheidung : Datum) : Bool :=
  Datum.le entscheidung (Datum.plusMonate ausfertigung 18)

/-- § 8 Abs 1, beidseitig: Gutachten vom 10. 6. 2025: Entscheidung am 10. 12. 2026 (genau 18 Monate) ist rechtzeitig, am 11. 12. 2026 ist das Gutachten zu alt. -/
theorem gutachtenAktuell_grenzen :
    gutachtenAktuell ⟨2025, 6, 10⟩ ⟨2026, 12, 10⟩ = true ∧ gutachtenAktuell ⟨2025, 6, 10⟩ ⟨2026, 12, 11⟩ = false := by
  decide

/-- § 2 Abs 4 FSG-GV: Ist die fachärztliche oder verkehrspsychologische Stellungnahme am Tag der Erstellung des Gutachtens nicht älter als sechs Monate? **Lesart**: wie bei `gutachtenAktuell`. -/
def stellungnahmeAktuell (stellungnahme erstellung : Datum) : Bool :=
  Datum.le erstellung (Datum.plusMonate stellungnahme 6)

/-- § 2 Abs 4 FSG-GV, beidseitig: Stellungnahme vom 10. 6. 2026: Das Gutachten am 10. 12. 2026 darf sie noch einbeziehen, am 11. 12. 2026 nicht mehr. -/
theorem stellungnahmeAktuell_grenzen :
    stellungnahmeAktuell ⟨2026, 6, 10⟩ ⟨2026, 12, 10⟩ = true ∧ stellungnahmeAktuell ⟨2026, 6, 10⟩ ⟨2026, 12, 11⟩ = false := by
  decide

/-- § 8 Abs 3a: Der letzte Tag der Befristung nach `monate` Monaten, berechnet vom Tag der Ausfertigung des amtsärztlichen Gutachtens (nicht vom Antrag oder vom Bescheid). Ein Bescheid kann ein früheres Datum
    festsetzen; dies ist die Obergrenze, die sich aus dem Gutachten ergibt. -/
def befristungsEnde (ausfertigung : Datum) (monate : Nat) : Datum :=
  Datum.plusMonate ausfertigung monate

/-- § 8 Abs 3a: Die Frist läuft ab der Ausfertigung: 12. 7. 2018 plus 60 Monate ist der 12. 7. 2023; ein Antrag oder Bescheid verschiebt sie nicht. -/
theorem befristung_ab_ausfertigung :
    befristungsEnde ⟨2018, 7, 12⟩ 60 = ⟨2023, 7, 12⟩ ∧ befristungsEnde ⟨2018, 7, 12⟩ 36 = ⟨2021, 7, 12⟩ := by
  decide

/-- Am Fall VwGH Ra 2020/11/0052: Gutachten vom 12. Juli 2018 mit einer Befristung auf fünf Jahre (Gruppe 1, `FSGGV/Zucker.hoechstMonate`) ergibt als Obergrenze den 12. Juli 2023; im Bescheid steht ebenfalls der 12. Juli
    2023 (siehe Praxisfall 16). Ein Tag mehr wäre über der Obergrenze (Datum.le). -/
theorem befristung_beispiel_vwgh :
    Datum.le ⟨2023, 7, 12⟩ (befristungsEnde ⟨2018, 7, 12⟩ 60) = true ∧
    Datum.le ⟨2023, 7, 13⟩ (befristungsEnde ⟨2018, 7, 12⟩ 60) = false := by
  decide

/-- § 8 Abs 5: Weiterlenken nach dem Ablauf der Befristung. Berechtigt (`ja`), wenn der Antrag „vor Ablauf der Befristung“ gestellt wurde (**Lesart**: spätestens am letzten Tag der Befristung) und die rechtzeitige
    Verlängerung ohne Verschulden der Person nicht möglich war (Wertung `ohneVerschulden`), der Tag der Fahrt nach dem Fristende und höchstens drei Monate danach liegt und noch kein abweisender Bescheid ergangen ist. `nein`, wenn eine dieser Tatsachen
    fehlt; `offen`, wenn nur das Verschulden offen ist. -/
def weiterlenken (ende antrag heute : Datum) (ohneVerschulden : Wertung) (abgewiesen : Bool) : Wertung :=
  und (ofBool (Datum.le antrag ende && Datum.lt ende heute && Datum.le heute (Datum.plusMonate ende 3) && !abgewiesen)) ohneVerschulden

/-- § 8 Abs 5, beidseitig: Befristung bis 12. 7. 2023, Antrag am 12. 7. 2023 (rechtzeitig): Weiterlenken am 13. 7. 2023 (erster Tag nach Fristende) und am 12. 10. 2023 (letzter Tag nach drei Monaten) erlaubt, am
    13. 10. 2023 nicht; ein Antrag am 13. 7. 2023 war zu spät; nach abweisendem Bescheid nicht mehr; am Tag des Fristendes selbst gilt die Lenkberechtigung ohnehin noch. -/
theorem weiterlenken_grenzen :
    weiterlenken ⟨2023, 7, 12⟩ ⟨2023, 7, 12⟩ ⟨2023, 7, 13⟩ .ja false = .ja ∧
    weiterlenken ⟨2023, 7, 12⟩ ⟨2023, 7, 12⟩ ⟨2023, 10, 12⟩ .ja false = .ja ∧
    weiterlenken ⟨2023, 7, 12⟩ ⟨2023, 7, 12⟩ ⟨2023, 10, 13⟩ .ja false = .nein ∧
    weiterlenken ⟨2023, 7, 12⟩ ⟨2023, 7, 13⟩ ⟨2023, 7, 14⟩ .ja false = .nein ∧
    weiterlenken ⟨2023, 7, 12⟩ ⟨2023, 7, 12⟩ ⟨2023, 8, 1⟩ .ja true = .nein ∧
    weiterlenken ⟨2023, 7, 12⟩ ⟨2023, 7, 12⟩ ⟨2023, 7, 12⟩ .ja false = .nein := by
  decide

/-- Am Fall VwGH 2001/11/0165: Befristung bis 15. 3. 2001, Antrag am 8. 3. 2001 (rechtzeitig): Weiterlenken bis zum 15. 6. 2001 berechtigt, ab 16. 6. 2001 „weggefallen“. Das ist die Zählweise von `weiterlenken`; der Rechtssatz sagt zum Verschulden nichts, im Beispiel ist es als `ja` angenommen. -/
theorem weiterlenken_vwgh_2001 :
    weiterlenken ⟨2001, 3, 15⟩ ⟨2001, 3, 8⟩ ⟨2001, 6, 15⟩ .ja false = .ja ∧
    weiterlenken ⟨2001, 3, 15⟩ ⟨2001, 3, 8⟩ ⟨2001, 6, 16⟩ .ja false = .nein := by
  decide

/-- § 8 Abs 5: Ist das Verschulden nicht beurteilt, ist das Weiterlenken nicht erlaubt, sondern offen; ist das Verschulden bejaht, ist es nein. -/
theorem weiterlenken_verschulden_offen :
    weiterlenken ⟨2023, 7, 12⟩ ⟨2023, 7, 1⟩ ⟨2023, 8, 1⟩ .offen false = .offen ∧
    weiterlenken ⟨2023, 7, 12⟩ ⟨2023, 7, 1⟩ ⟨2023, 8, 1⟩ .nein false = .nein := by
  decide

/-- § 9 Abs 3 Satz 1: Darf die Beobachtungsfahrt mit diesem Fahrzeug stattfinden? Mit einem Schulfahrzeug (§ 112 Abs 3 KFG 1967) der in Betracht kommenden Klasse ja; mit einem anderen geeigneten Fahrzeug nur, wenn
    „angesichts besonderer Umstände eine Gefährdung der Verkehrs- und Betriebssicherheit nicht zu befürchten“ ist (Wertung `keineGefaehrdung`); ist das nicht beurteilt, ist es offen. -/
def beobachtungsfahrzeugErlaubt (schulfahrzeug : Bool) (keineGefaehrdung : Wertung) : Wertung :=
  if schulfahrzeug then .ja else keineGefaehrdung

/-- § 9 Abs 3: Ein Schulfahrzeug immer; ein anderes Fahrzeug je nach Wertung, ohne Beurteilung nicht erlaubt. -/
theorem beobachtungsfahrzeug_regel :
    beobachtungsfahrzeugErlaubt true .nein = .ja ∧ beobachtungsfahrzeugErlaubt false .ja = .ja ∧
    beobachtungsfahrzeugErlaubt false .nein = .nein ∧ beobachtungsfahrzeugErlaubt false .offen = .offen := by
  decide

/-- Das Ergebnis des Gutachtens als Eingabe der Erteilung (`FSG/Erteilung`): Datum der Ausfertigung und der Ausspruch (`none`: noch kein Gutachten oder offen). Keine Voreinstellung für den Ausspruch außer „keiner“. -/
structure Gutachten where
  /-- Tag der Ausfertigung (maßgeblich für Alter und Befristung). -/
  ausfertigung : Datum
  /-- Der Ausspruch; `none`, solange er offen ist. -/
  ausspruch : Option Ausspruch := none
  /-- Befristung in Monaten ab der Ausfertigung (Abs 3a), falls das Gutachten befristet. -/
  befristungMonate : Option Nat := none
  deriving DecidableEq, Repr

/-- § 8 Abs 1 und 3: Trägt das Gutachten am Tag der Entscheidung die Erteilung? `nein`, wenn es zu alt ist oder „nicht geeignet“ lautet; `offen`, wenn noch kein Ausspruch vorliegt; sonst `ja` (die Bedingungen gelten
    weiter). -/
def tragtErteilung (g : Gutachten) (entscheidung : Datum) : Wertung :=
  if !gutachtenAktuell g.ausfertigung entscheidung then .nein
  else match g.ausspruch with
    | none => .offen
    | some .nichtGeeignet => .nein
    | some _ => .ja

/-- § 8 Abs 1 und 3: Ein zu altes oder negatives Gutachten trägt die Erteilung nie; ohne Ausspruch ist es offen; ein „bedingt geeignet“ trägt sie. -/
theorem tragt_erteilung_faelle :
    tragtErteilung { ausfertigung := ⟨2026, 1, 5⟩, ausspruch := some .geeignet } ⟨2026, 12, 10⟩ = .ja ∧
    tragtErteilung { ausfertigung := ⟨2026, 1, 5⟩, ausspruch := some .bedingtGeeignet, befristungMonate := some 60 } ⟨2026, 12, 10⟩ = .ja ∧
    tragtErteilung { ausfertigung := ⟨2026, 1, 5⟩, ausspruch := some .nichtGeeignet } ⟨2026, 12, 10⟩ = .nein ∧
    tragtErteilung { ausfertigung := ⟨2026, 1, 5⟩ } ⟨2026, 12, 10⟩ = .offen ∧
    tragtErteilung { ausfertigung := ⟨2025, 6, 9⟩, ausspruch := some .geeignet } ⟨2026, 12, 10⟩ = .nein := by
  decide

end AustrianLawLean.FSG.Gutachten
