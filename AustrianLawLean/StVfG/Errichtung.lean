import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Sterbeverfügung: Voraussetzungen, Aufklärung und Fristen der Errichtung (§§ 1, 6 bis 8 StVfG)

Fassung: RIS, Sterbeverfügungsgesetz (StVfG, Gesetzesnummer 20011782), geltende Fassung am 22. Dezember 2026, CC BY 4.0.
§ 1 (`NOR40279539`), § 3 (`NOR40240921`), § 6 (`NOR40279540`), § 7 (`NOR40240925`), § 8 (`NOR40279541`), § 14 (`NOR40279544`).
§§ 1, 6, 8 und 14 gelten in der Fassung der Sterbeverfügungsgesetz-Novelle 2026 (BGBl. I Nr. 69/2026), laut RIS ab 30. Juli 2026.
Zum Vergleich die Fassung von § 8 vom 1. Juli 2026 (historisch, `NOR40240926`).

Zitate:
* **§ 1 Abs 2:** „Eine Sterbeverfügung kann nur wirksam errichtet oder erneuert werden, wenn die sterbewillige Person ihren
  gewöhnlichen Aufenthalt in Österreich hat oder österreichische Staatsangehörige ist.“
* **§ 3 Z 8:** „„terminale Phase“: wenn die Krankheit ein Stadium erreicht hat, in dem sie nach medizinischem Ermessen
  voraussichtlich innerhalb von sechs Monaten zum Tod führen wird;“
* **§ 6 Abs 1:** „Die sterbewillige Person muss sowohl im Zeitpunkt der Aufklärung (§ 7) als auch im Zeitpunkt der Errichtung
  (§ 8) oder Erneuerung (§ 8a) der Sterbeverfügung volljährig und entscheidungsfähig sein. Die Entscheidungsfähigkeit muss
  zweifelsfrei gegeben sein.“
* **§ 6 Abs 2:** „Der Entschluss der sterbewilligen Person, ihr Leben zu beenden, muss frei und selbstbestimmt, insbesondere frei
  von Irrtum, List, Täuschung, physischem oder psychischem Zwang und Beeinflussung durch Dritte gefasst werden.“
* **§ 6 Abs 3:** „Eine Sterbeverfügung kann nur eine Person errichten, die 1. an einer unheilbaren, zum Tod führenden Krankheit
  (§ 120 Z 1 ASVG) oder 2. an einer schweren, dauerhaften Krankheit (§ 120 Z 1 ASVG) mit anhaltenden Symptomen leidet, deren
  Folgen die betroffene Person in ihrer gesamten Lebensführung dauerhaft beeinträchtigen; wobei die Krankheit einen für die
  betroffene Person nicht anders abwendbaren Leidenszustand mit sich bringt.“
* **§ 7 Abs 1:** „Der Errichtung einer Sterbeverfügung hat eine Aufklärung durch zwei ärztliche Personen voranzugehen, von denen
  eine eine palliativmedizinische Qualifikation aufzuweisen hat, und die unabhängig voneinander bestätigen, dass die
  sterbewillige Person entscheidungsfähig ist und einen im Sinne des § 6 Abs. 2 freien und selbstbestimmten Entschluss geäußert
  hat.“
* **§ 8 Abs 1:** „Eine Sterbeverfügung kann wirksam frühestens zwölf Wochen nach der ersten ärztlichen Aufklärung (§ 7)
  errichtet werden. Hat eine ärztliche Person bestätigt, dass die sterbewillige Person an einer unheilbaren, zum Tod führenden
  Erkrankung leidet und in die terminale Phase (§ 3 Z 8) eingetreten ist, so ist eine Errichtung nach zwei Wochen zulässig. Wird
  eine Sterbeverfügung nicht innerhalb eines Jahres nach der zweiten ärztlichen Aufklärung errichtet, so muss die sterbewillige
  Person eine von einer ärztlichen Person unterschriebene Bestätigung beibringen, die ein Jahr nach der Ausstellung gültig ist
  und folgende Inhalte bezogen auf den Zeitpunkt der Ausstellung umfasst: 1. die sterbewillige Person ist entscheidungsfähig,
  2. sie hat einen im Sinne des § 6 Abs. 2 freien und selbstbestimmten Entschluss geäußert und 3. es liegt eine Krankheit im
  Sinne des § 6 Abs. 3 Z 1 oder Z 2 vor. Für diese Bestätigung ist § 7 Abs. 4 anzuwenden. Die Sterbeverfügung muss innerhalb von
  fünf Jahren nach der ärztlichen Aufklärung über die Behandlungsalternativen errichtet werden.“
* **§ 8 Abs 1 dritter Satz in der Fassung vom 1. Juli 2026 (historisch):** „Wird eine Sterbeverfügung nicht innerhalb eines
  Jahres nach der zweiten ärztlichen Aufklärung errichtet, so muss die sterbewillige Person eine neuerliche Bestätigung einer
  ärztlichen Person nach § 7 Abs. 1 dritter Halbsatz beibringen, die ein Jahr gültig ist.“ Der fünfte Satz fehlte.
* **§ 14 Abs 2 (Auszug):** „§ 8 Abs. 1 dritter und vierter Satz gilt für Bestätigungen, die nach diesem Zeitpunkt ausgestellt
  werden. § 8 Abs. 1 fünfter Satz gilt für Sterbeverfügungen, die nach diesem Zeitpunkt errichtet werden.“ („Zeitpunkt“ ist das
  Inkrafttreten „mit Ablauf des Tages der Kundmachung“; das Modell nimmt dafür den Beginn der RIS-Fassung, den 30. Juli 2026.)

## Rechtsprechung

* **VfGH 12. 12. 2024, G 229/2023 ua** (`ECLI:AT:VFGH:2024:G229.2023`) hat die Anträge auf Aufhebung von § 6 Abs 3, § 7 und
  § 8 Abs 1 abgewiesen. Zu den Wartefristen, `ECLI:AT:VFGH:2024:G229.2023`: »Die grundsätzliche Anordnung einer "Wartefrist", um
  die Dauerhaftigkeit und Freiwilligkeit der Entscheidung der sterbewilligen Person zu sichern, ist aus verfassungsrechtlicher
  Sicht nicht zu beanstanden.« Die Verkürzung auf zwei Wochen »trägt Einzelfällen Rechnung, in denen die Wartefrist von zwölf
  Wochen dem Betroffenen auf Grund seines absehbaren Todes nicht zumutbar ist«. Zu § 7: Als ärztliche Person mit
  ‚palliativmedizinischer Qualifikation‘ ist nach dem Erkenntnis jedenfalls anzusehen, wer eine Spezialisierung in
  Palliativmedizin nach der Spezialisierungsverordnung der Österreichischen Ärztekammer aufweist oder über ein Diplom der
  Ärztekammer in Palliativmedizin verfügt. Diese Auslegung geht über den Wortlaut hinaus; das Modell führt die Qualifikation als
  Tatsache (`Errichtungsfall.palliativ`), die der Aufrufer nach diesem Maßstab feststellt.
* Abfragen (RIS, 22. 12. 2026), Norm ‚SterbeverfügungsG‘: beim VfGH vier Treffer (Rechtssatz und Entscheidungstext zu
  G 229/2023 und zur Zurückweisung G 164/2023), beim VwGH und bei den Landesverwaltungsgerichten kein Treffer; bei der Justiz
  Suchwort ‚Sterbeverfügung‘ ein Treffer, eine Entscheidung in einer Strafsache, die keine der hier modellierten Bestimmungen auslegt. Zur Zählung der Fristen
  des StVfG wurde keine Entscheidung gefunden.

## Materialien

Der fünfte Satz von § 8 Abs 1 kam erst im Justizausschuss in die Novelle (AB 567 d.B. XXVIII. GP, ‚Zu § 8 Abs. 1‘): Die Wertung
des § 8a Abs 1 ‚soll auch auf die Zeit zwischen der ärztlichen Aufkläung und der Errichtung der Sterbeverfügung übertragen werden‘
(Schreibfehler im Original). Zum dritten Satz (ErläutRV 525 d.B. XXVIII. GP, ‚Zu Z 3‘): ‚Der Ausstellungszeitpunkt wird daher mit
dem Tag der Überprüfung der Voraussetzungen zusammenfallen müssen.‘ Zu § 14 (‚Zu Z 8‘): Vor dem Inkrafttreten ausgestellte
Bestätigungen sollen für ihren Gültigkeitszeitraum von einem Jahr weiterhin für die Errichtung hinreichen. Volltexte gelesen
auf parlament.gv.at am 22. 12. 2026.

## Befunde

* **Zwei Aufklärungen über die Alternativen (`zwei_alternativen_offen`):** Haben beide ärztlichen Personen an verschiedenen Tagen
  über die Behandlungsalternativen aufgeklärt, sagt der Text nicht, ab welcher die fünf Jahre laufen. Liegt die Errichtung zwischen
  den beiden Enden und steht kein anderer Mangel fest, bleibt das Ergebnis offen (`fristendeOffen`). Dasselbe gilt für eine
  Aufklärung an einem dritten Tag (`ergaenzende_aufklaerung_offen`).
* **Ein freier Tag am Ende (`fristende_frei`):** Endet ein Jahr oder die Fünfjahresfrist rechnerisch an einem Samstag, Sonntag oder
  Feiertag, ist offen, ob die Frist bis zum nächsten Werktag reicht. Beim Jahr wirkt sich das nur ohne gültige Bestätigung aus,
  und ein feststehender Mangel geht immer vor.
* **Prüfreihenfolge (ausgewiesen, folgt aus der Reihenfolge in `pruefe`):** Eine feststehend überschrittene Fünfjahresfrist, eine
  nach Ablauf des Jahres fehlende Bestätigung, eine nicht vorangegangene Aufklärung und eine verneinte oder offene Wertung des § 6
  führen nie zu `zulaessigImModell` (`fuenf_jahre_ohne_ausweg`, `ohne_bestaetigung_nach_einem_jahr`,
  `zulaessig_nur_nach_aufklaerung`, `errichtung_offen_nie_zulaessig`).
* **Fünfjahresgrenze nicht rückwirkend (`vor_novelle_keine_fuenfjahresgrenze`, ausgewiesen):** Für eine Errichtung vor dem
  30. Juli 2026 greift sie nicht (§ 14 Abs 2). Praktisch kann sie frühestens 2027 greifen, fünf Jahre nach dem Inkrafttreten des
  Gesetzes.

**Annahmen (Lesarten):** (1) Das StVfG ordnet keine Fristberechnung an. Für die Lesart `nachFristablauf` spricht § 902 Abs 2 ABGB
(`NOR12018626`): „Das Ende einer nach Wochen, Monaten oder Jahren bestimmten Frist fällt auf denjenigen Tag der letzten Woche oder
des letzten Monats, welcher nach seiner Benennung oder Zahl dem Tage des Ereignisses entspricht, mit dem der Lauf der Frist
beginnt“; die zwölf Wochen enden dann erst mit Ablauf dieses Tages. Ob ‚frühestens … nach‘ dasselbe heißt, sagt § 902 nicht. ‚Frühestens zwölf Wochen nach‘ heißt nach der Lesart
`tagGleicherBenennung` frühestens am Tag, der 84 Tage nach der ersten Aufklärung liegt (derselbe Wochentag zwölf Wochen später),
nach der Lesart `nachFristablauf` erst am Tag danach; ebenso für zwei Wochen (14 Tage). Rechtsprechung oder Materialien zur
Zählung: keine gefunden. Diese Wartefrist ist ein bloßer Zeitablauf vor der frühesten Errichtung und wird nicht verschoben (Lesart;
Gegenlesart: § 903 ABGB oder Art 5 EuFrÜb rücken auch ihr Ende). (2) ‚Innerhalb eines Jahres nach‘, „ein Jahr nach der Ausstellung
gültig“ und „innerhalb von fünf Jahren nach“ reichen mindestens bis einschließlich zum Tag gleicher Benennung ein bzw. fünf Jahre
später (`Datum.plusJahre`, Vorbild § 902 Abs 2 ABGB, Analogie). Ist dieser Tag ein Samstag, Sonntag oder Feiertag, ist offen, ob
das Ende auf den nächsten Werktag rückt (§ 903 ABGB, Art 5 EuFrÜb; der Text ordnet es nicht an): `fristRechtzeitig` gibt dort
`offen`. (3) Die „erste“ Aufklärung ist die frühere der beiden; beide und die Aufklärung über die Behandlungsalternativen gehen der
Errichtung voran, und keine liegt vor der ersten (§ 7 Abs 1 „voranzugehen“; am Tag der Errichtung selbst genügt im Modell). Über
die Alternativen klärt eine der zwei ärztlichen Personen auf (§ 7 Abs 3), der Tag ist also der der ersten oder der zweiten
Aufklärung. Ein anderer Tag gilt als spätere ergänzende Aufklärung: Ob sie die fünf Jahre neu beginnen lässt, sagt der Text nicht;
das Modell entscheidet nur, wenn alle in Frage kommenden Tage dasselbe ergeben, sonst `offen`. Klären beide ärztlichen Personen
über die Behandlungsalternativen auf, ist offen, ab welcher Aufklärung die fünf Jahre laufen; die Materialien sagen dazu nichts. (4) Auch
die zwei Wochen bei terminaler Phase laufen ab der ersten Aufklärung (Lesart; der zweite Satz sagt nur „nach zwei Wochen“, der VfGH
spricht davon, dass die Wartefrist von zwölf Wochen »auf zwei Wochen verkürzt« ist). (5) Das StVfG gilt seit 1. Jänner 2022
(§ 14 Abs 1); für frühere Tage gibt die Prüfung `vorInkrafttreten`. Ob eine Aufklärung aus der Zeit davor als Aufklärung nach
§ 7 zählt, entscheidet das Modell nicht (`aufklaerungVorInkrafttretenOffen`).

## Nicht modelliert

* Freiwilligkeit der Mitwirkung (§ 2), Höchstpersönlichkeit (§ 4), Inhalt der Sterbeverfügung (§ 5), Hilfe leistende Person
  (§ 6 Abs 4), Inhalt der Aufklärung (§ 7 Abs 2, 3), Abklärung einer psychischen Störung (§ 7 Abs 4), Form, Belehrung,
  Registerabfrage und Bestätigungen der dokumentierenden Person (§ 8 Abs 2, 3), die Pflicht, eine noch gültige
  vorhergehende Sterbeverfügung vor der neuen Errichtung zu widerrufen (§ 8 Abs 2 dritter Satz), Vermerke nach § 8 Abs 4, Register (§ 9).
* Wer bestätigt, dass die terminale Phase vorliegt: Das Modell nimmt nur die Tatsache einer ärztlichen Bestätigung
  (`Errichtungsfall.terminalBestaetigt`).
* Ob die Volljährigkeit nach § 21 ABGB vorliegt, und der gewöhnliche Aufenthalt: Tatsachen, die der Aufrufer liefert.
* Der Inhalt der Bestätigung nach dem dritten Satz (Z 1 bis 3) und die Regel für Bestätigungen, die vor dem 30. Juli 2026
  ausgestellt wurden (§ 14 Abs 2): Das Modell prüft nur ihr Datum.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 6, 7, 8 Abs 1, 14 StVfG, VfGH G 229/2023 | `wartefrist_grenze_regel`, `zwei_alternativen_offen`, `fristende_frei`

namespace AustrianLawLean.StVfG.Errichtung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Die zwei Lesarten von „frühestens zwölf Wochen nach der ersten ärztlichen Aufklärung“ und „nach zwei Wochen“ (§ 8 Abs 1 erster
    und zweiter Satz; Annahme 1). -/
inductive Lesart where
  /-- Zulässig ab dem Tag gleicher Benennung zwölf (zwei) Wochen nach der Aufklärung. -/
  | tagGleicherBenennung
  /-- Zulässig erst nach Ablauf dieses Tages, also ab dem Tag danach. -/
  | nachFristablauf
  deriving DecidableEq, Repr

/-- § 8 Abs 1 erster und zweiter Satz: Wartezeit in Tagen, zwölf Wochen oder, wenn eine ärztliche Person die terminale Phase
    bestätigt hat, zwei Wochen. -/
def wartetage (terminal : Bool) : Nat := if terminal then 14 else 84

/-- § 8 Abs 1 erster und zweiter Satz: Ist die Wartefrist am Tag der Errichtung abgelaufen? Gezählt über die Tageszahl
    `Datum.toTag` (Lesart, Annahme 1). -/
def wartefristAbgelaufen (l : Lesart) (terminal : Bool) (ersteAufklaerung errichtung : Datum) : Bool :=
  match l with
  | .tagGleicherBenennung => ersteAufklaerung.toTag + wartetage terminal ≤ errichtung.toTag
  | .nachFristablauf => ersteAufklaerung.toTag + wartetage terminal < errichtung.toTag

/-- Ist eine Handlung am Tag `tag` innerhalb einer Frist, deren rechnerisch letzter Tag `ende` ist (Annahme 2)? `ja` bis `ende`;
    danach `offen`, soweit eine Verschiebung des Endes auf den nächsten Werktag (Art 5 EuFrÜb, Karfreitag offen) den Tag noch
    erfasst; sonst `nein`. -/
def fristRechtzeitig (ende tag : Datum) : Wertung :=
  if Datum.le tag ende then .ja
  else if tag.toTag ≤ (Fristende.Regel.art5.ende (Fristende.argKalender .offen) ende.toTag).spaet then .offen
  else .nein

/-- § 8 Abs 1 dritter Satz: Die Errichtung liegt innerhalb eines Jahres nach der zweiten ärztlichen Aufklärung (Annahme 2). -/
def innerhalbEinesJahres (zweiteAufklaerung errichtung : Datum) : Wertung :=
  fristRechtzeitig (Datum.plusJahre zweiteAufklaerung 1) errichtung

/-- § 8 Abs 1 dritter Satz: Eine Bestätigung, ausgestellt am Tag `ausstellung`, ist am Tag `tag` gültig („ein Jahr nach der
    Ausstellung gültig“; Annahme 2). -/
def bestaetigungGueltig (ausstellung tag : Datum) : Wertung :=
  if Datum.le ausstellung tag then fristRechtzeitig (Datum.plusJahre ausstellung 1) tag else .nein

/-- § 14 Abs 1: „Dieses Bundesgesetz tritt mit 1. Jänner 2022 in Kraft.“ -/
def inkrafttretenGesetz : Datum := ⟨2022, 1, 1⟩

/-- § 14 Abs 2: Tag, ab dem die Sterbeverfügungsgesetz-Novelle 2026 gilt (Beginn der RIS-Fassung, Annahme im Dateikopf). -/
def inkrafttretenNovelle : Datum := ⟨2026, 7, 30⟩

/-- § 8 Abs 1 fünfter Satz mit § 14 Abs 2: Fünfjahresgrenze ab der Aufklärung über die Behandlungsalternativen; sie gilt nur für
    Sterbeverfügungen, die ab dem Inkrafttreten der Novelle errichtet werden (Annahme 2). -/
def fuenfJahresgrenzeEingehalten (behandlungsaufklaerung errichtung : Datum) : Wertung :=
  if Datum.le inkrafttretenNovelle errichtung then fristRechtzeitig (Datum.plusJahre behandlungsaufklaerung 5) errichtung
  else .ja

/-- Sachverhalt einer geplanten Errichtung. Tatsachen als `Bool` ohne Voreinstellung, Wertungen des § 6 als `Wertung`. -/
structure Errichtungsfall where
  /-- § 1 Abs 2: gewöhnlicher Aufenthalt in Österreich oder österreichische Staatsangehörigkeit. -/
  inlandsbezug : Bool
  /-- § 6 Abs 1: volljährig im Zeitpunkt beider Aufklärungen und der Errichtung. -/
  volljaehrig : Bool
  /-- § 6 Abs 1: zweifelsfrei entscheidungsfähig im Zeitpunkt der Aufklärung und der Errichtung (Wertung). -/
  entscheidungsfaehig : Wertung
  /-- § 6 Abs 2: freier und selbstbestimmter Entschluss (Wertung). -/
  freierEntschluss : Wertung
  /-- § 6 Abs 3: Krankheit nach Z 1 oder Z 2 mit nicht anders abwendbarem Leidenszustand (Wertung). -/
  krankheit : Wertung
  /-- § 7 Abs 1: Aufklärung durch zwei ärztliche Personen mit den Bestätigungen. -/
  zweiAerztlichePersonen : Bool
  /-- § 7 Abs 1: eine der beiden hat eine palliativmedizinische Qualifikation (Maßstab: VfGH G 229/2023). -/
  palliativ : Bool
  /-- § 8 Abs 1 erster Satz: Tag der ersten (früheren) ärztlichen Aufklärung. -/
  ersteAufklaerung : Datum
  /-- § 8 Abs 1 dritter Satz: Tag der zweiten ärztlichen Aufklärung. -/
  zweiteAufklaerung : Datum
  /-- § 8 Abs 1 fünfter Satz: Tag der Aufklärung über die Behandlungsalternativen (§ 7 Abs 2 Z 1). -/
  behandlungsaufklaerung : Datum
  /-- Tag einer weiteren Aufklärung über die Behandlungsalternativen durch die andere ärztliche Person (`none`: keine;
      Annahme 3). -/
  weitereBehandlungsaufklaerung : Option Datum
  /-- § 8 Abs 1 zweiter Satz: Eine ärztliche Person hat die unheilbare, zum Tod führende Erkrankung und die terminale Phase
      bestätigt. -/
  terminalBestaetigt : Bool
  /-- § 8 Abs 1 dritter Satz: Tag der Ausstellung einer Bestätigung, falls es eine gibt. -/
  bestaetigung : Option Datum
  /-- Tag der geplanten Errichtung. -/
  errichtung : Datum
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung. Nur `zulaessigImModell` heißt: Die modellierten Voraussetzungen der §§ 1, 6 bis 8 sind erfüllt; die
    nicht modellierten (Dateikopf) sind damit nicht geprüft. -/
inductive Ergebnis where
  /-- § 14 Abs 1: Die Errichtung liegt vor dem 1. Jänner 2022 (Annahme 5). -/
  | vorInkrafttreten
  /-- § 1 Abs 2: weder gewöhnlicher Aufenthalt in Österreich noch österreichische Staatsangehörigkeit. -/
  | keinInlandsbezug
  /-- § 6 Abs 1: nicht volljährig. -/
  | nichtVolljaehrig
  /-- § 7 Abs 1: keine Aufklärung durch zwei ärztliche Personen, davon eine mit palliativmedizinischer Qualifikation. -/
  | aufklaerungUnvollstaendig
  /-- § 7 Abs 1, § 8 Abs 1 (Annahme 3): Die Aufklärungen gehen der Errichtung nicht voran oder sind nicht in der Reihenfolge
      erste, zweite; oder die Aufklärung über die Behandlungsalternativen liegt nach der Errichtung. -/
  | aufklaerungNichtVorangegangen
  /-- § 8 Abs 1 erster und zweiter Satz: Die Wartefrist läuft noch. -/
  | wartefristLaeuft
  /-- § 8 Abs 1 fünfter Satz: mehr als fünf Jahre nach der Aufklärung über die Behandlungsalternativen. -/
  | fuenfJahreVerstrichen
  /-- § 8 Abs 1 dritter Satz: mehr als ein Jahr nach der zweiten Aufklärung und keine gültige Bestätigung. -/
  | bestaetigungFehlt
  /-- § 8 Abs 1 dritter oder fünfter Satz: Ob eine Frist noch läuft, ist offen (freier Tag am Ende, zwei Aufklärungen über die
      Behandlungsalternativen oder eine ergänzende; Annahmen 2 und 3). -/
  | fristendeOffen
  /-- § 6: Eine Wertung ist verneint. -/
  | voraussetzungVerneint
  /-- § 6: Eine Wertung ist nicht entschieden; das Modell entscheidet nicht. -/
  | wertungOffen
  /-- Die erste Aufklärung liegt vor dem Inkrafttreten des Gesetzes (Annahme 5). -/
  | aufklaerungVorInkrafttretenOffen
  /-- Die modellierten Voraussetzungen sind erfüllt. -/
  | zulaessigImModell
  deriving DecidableEq, Repr

/-- § 8 Abs 1 dritter Satz: Die Errichtung liegt innerhalb eines Jahres nach der zweiten Aufklärung, oder eine Bestätigung ist
    am Tag der Errichtung gültig. -/
def jahresregelEingehalten (f : Errichtungsfall) : Wertung :=
  Wertung.oder (innerhalbEinesJahres f.zweiteAufklaerung f.errichtung)
    (match f.bestaetigung with
      | some b => bestaetigungGueltig b f.errichtung
      | none => .nein)

/-- Die Tage, ab denen die fünf Jahre laufen können (Annahme 3): die angegebenen Aufklärungen über die Behandlungsalternativen
    und, wenn eine davon weder der Tag der ersten noch der der zweiten Aufklärung ist (ergänzende Aufklärung), auch diese beiden. -/
def alternativenTage (f : Errichtungsfall) : List Datum :=
  let angegeben := f.behandlungsaufklaerung :: f.weitereBehandlungsaufklaerung.toList
  if angegeben.all (fun t => t == f.ersteAufklaerung || t == f.zweiteAufklaerung) then angegeben
  else angegeben ++ [f.ersteAufklaerung, f.zweiteAufklaerung]

/-- § 8 Abs 1 fünfter Satz bei mehreren in Frage kommenden Tagen (Annahme 3): Gehen alle Zählungen gleich aus, steht das Ergebnis
    fest, sonst ist es offen. -/
def fuenfJahreEingehalten (f : Errichtungsfall) : Wertung :=
  let w := fuenfJahresgrenzeEingehalten f.behandlungsaufklaerung f.errichtung
  if (alternativenTage f).all (fun t => fuenfJahresgrenzeEingehalten t f.errichtung == w) then w else .offen

/-- Die Wertungen des § 6 nach Kleene verknüpft. -/
def wertungen (f : Errichtungsfall) : Wertung :=
  Wertung.und f.entscheidungsfaehig (Wertung.und f.freierEntschluss f.krankheit)

/-- § 7 Abs 1 („voranzugehen“), Annahme 3: Die erste Aufklärung liegt nicht nach der zweiten und nicht nach der Aufklärung über die
    Behandlungsalternativen; die zweite und diese liegen nicht nach der Errichtung. -/
def reihenfolgeEingehalten (f : Errichtungsfall) : Bool :=
  Datum.le f.ersteAufklaerung f.zweiteAufklaerung && Datum.le f.zweiteAufklaerung f.errichtung &&
    Datum.le f.ersteAufklaerung f.behandlungsaufklaerung && Datum.le f.behandlungsaufklaerung f.errichtung &&
    (match f.weitereBehandlungsaufklaerung with
      | some w => Datum.le f.ersteAufklaerung w && Datum.le w f.errichtung
      | none => true)

/-- Prüfung der Errichtung nach §§ 1, 6 bis 8. Feststehende Mängel gehen offenen Punkten vor: Anwendungsbereich (§ 1 Abs 2),
    Volljährigkeit (§ 6 Abs 1), Aufklärung und ihre Reihenfolge (§ 7 Abs 1), Fristen (§ 8 Abs 1 erster, zweiter, fünfter und
    dritter Satz), verneinte Wertungen des § 6; danach offene Fristen, dann offene Wertungen. -/
def pruefe (l : Lesart) (f : Errichtungsfall) : Ergebnis :=
  if Datum.lt f.errichtung inkrafttretenGesetz then .vorInkrafttreten
  else if !f.inlandsbezug then .keinInlandsbezug
  else if !f.volljaehrig then .nichtVolljaehrig
  else if !(f.zweiAerztlichePersonen && f.palliativ) then .aufklaerungUnvollstaendig
  else if !reihenfolgeEingehalten f then .aufklaerungNichtVorangegangen
  else if !wartefristAbgelaufen l f.terminalBestaetigt f.ersteAufklaerung f.errichtung then .wartefristLaeuft
  else if fuenfJahreEingehalten f = .nein then .fuenfJahreVerstrichen
  else if jahresregelEingehalten f = .nein then .bestaetigungFehlt
  else if wertungen f = .nein then .voraussetzungVerneint
  else if Wertung.und (fuenfJahreEingehalten f) (jahresregelEingehalten f) = .offen then .fristendeOffen
  else if wertungen f = .offen then .wertungOffen
  else if Datum.lt f.ersteAufklaerung inkrafttretenGesetz then .aufklaerungVorInkrafttretenOffen
  else .zulaessigImModell

/-! ## Allgemeine Sätze -/

/-- § 8 Abs 1 zweiter Satz: Die Bestätigung der terminalen Phase macht die Wartefrist nie länger: Für jede Lesart und alle Tage
    gilt, ist die zwölfwöchige Frist abgelaufen, dann auch die zweiwöchige. Ausgewiesen (folgt aus `wartetage`, 14 ≤ 84). -/
theorem terminal_nie_strenger (l : Lesart) (a e : Datum) (h : wartefristAbgelaufen l false a e = true) :
    wartefristAbgelaufen l true a e = true := by
  cases l <;> simp only [wartefristAbgelaufen, wartetage, decide_eq_true_eq] at h ⊢ <;> simp at h ⊢ <;> omega

/-- Annahme 1: Die Lesart `nachFristablauf` ist nie großzügiger als `tagGleicherBenennung`, und die beiden gehen genau an dem Tag
    verschieden aus, dessen Tageszahl um die Wartezeit nach der ersten Aufklärung liegt. Ausgewiesen (Umformung der Definition). -/
theorem lesarten_ein_tag (t : Bool) (a e : Datum) :
    (wartefristAbgelaufen .nachFristablauf t a e = true → wartefristAbgelaufen .tagGleicherBenennung t a e = true) ∧
    ((wartefristAbgelaufen .tagGleicherBenennung t a e = true ∧ wartefristAbgelaufen .nachFristablauf t a e = false) ↔
      a.toTag + wartetage t = e.toTag) := by
  simp only [wartefristAbgelaufen, decide_eq_true_eq, decide_eq_false_iff_not]
  omega

/-- § 8 Abs 1 fünfter Satz: Steht fest, dass die Fünfjahresfrist überschritten ist, ist das Ergebnis nie `zulaessigImModell`,
    für jede Lesart und gleich, welche Bestätigung vorliegt. -/
theorem fuenf_jahre_ohne_ausweg (l : Lesart) (f : Errichtungsfall) (h : fuenfJahreEingehalten f = .nein) :
    pruefe l f ≠ .zulaessigImModell := by
  intro hz
  unfold pruefe at hz
  simp only [h, ↓reduceIte] at hz
  repeat (first | (split at hz <;> try cases hz) | cases hz)

/-- § 8 Abs 1 dritter Satz: Steht fest, dass die Errichtung später als ein Jahr nach der zweiten Aufklärung liegt, und gibt es keine
    Bestätigung, ist das Ergebnis nie `zulaessigImModell`, für jede Lesart. -/
theorem ohne_bestaetigung_nach_einem_jahr (l : Lesart) (f : Errichtungsfall)
    (h1 : innerhalbEinesJahres f.zweiteAufklaerung f.errichtung = .nein) (h2 : f.bestaetigung = none) :
    pruefe l f ≠ .zulaessigImModell := by
  have hj : jahresregelEingehalten f = .nein := by simp [jahresregelEingehalten, h1, h2, Wertung.oder]
  intro hz
  unfold pruefe at hz
  simp only [hj, ↓reduceIte] at hz
  repeat (first | (split at hz <;> try cases hz) | cases hz)

/-- § 7 Abs 1: Kommt das Modell zu `zulaessigImModell`, liegen die zweite Aufklärung und die Aufklärung über die
    Behandlungsalternativen nicht nach der Errichtung, und die erste nicht nach der zweiten. -/
theorem zulaessig_nur_nach_aufklaerung (l : Lesart) (f : Errichtungsfall) (h : pruefe l f = .zulaessigImModell) :
    reihenfolgeEingehalten f = true := by
  cases hr : reihenfolgeEingehalten f
  · exfalso
    unfold pruefe at h
    simp only [hr, Bool.not_false, ↓reduceIte] at h
    repeat (first | (split at h <;> try cases h) | cases h)
  · rfl

/-- § 6: Ist die Verknüpfung der Wertungen nicht `ja` (eine ist verneint oder offen), ist das Ergebnis nie
    `zulaessigImModell`. Insbesondere entscheidet das Modell keine offene Wertung zugunsten der Errichtung. -/
theorem errichtung_offen_nie_zulaessig (l : Lesart) (f : Errichtungsfall) (h : wertungen f ≠ .ja) :
    pruefe l f ≠ .zulaessigImModell := by
  intro hz
  unfold pruefe at hz
  cases hw : wertungen f
  · exact h hw
  all_goals
    simp only [hw, reduceCtorEq, ↓reduceIte] at hz
    repeat' (split at hz <;> try cases hz)

/-! ## Grenzen und Beispiele -/

/-- Beispiel: erste Aufklärung am Montag, 2. 11. 2026, zweite am 9. 11. 2026, alle Voraussetzungen erfüllt und alle Wertungen
    als `ja` angenommen, keine terminale Phase, keine Bestätigung. -/
def beispiel (errichtung : Datum) : Errichtungsfall where
  inlandsbezug := true
  volljaehrig := true
  entscheidungsfaehig := .ja
  freierEntschluss := .ja
  krankheit := .ja
  zweiAerztlichePersonen := true
  palliativ := true
  ersteAufklaerung := ⟨2026, 11, 2⟩
  zweiteAufklaerung := ⟨2026, 11, 9⟩
  behandlungsaufklaerung := ⟨2026, 11, 2⟩
  weitereBehandlungsaufklaerung := none
  terminalBestaetigt := false
  bestaetigung := none
  errichtung := errichtung

/-- § 8 Abs 1 erster Satz, Grenze (Lesart `tagGleicherBenennung`): Erste Aufklärung am Montag, 2. 11. 2026; am Sonntag,
    24. 1. 2027 (83 Tage) läuft die Wartefrist noch, am Montag, 25. 1. 2027 (84 Tage) ist die Errichtung zulässig. Nach der Lesart
    `nachFristablauf` erst am 26. 1. 2027. -/
theorem wartefrist_grenze_regel :
    pruefe .tagGleicherBenennung (beispiel ⟨2027, 1, 24⟩) = .wartefristLaeuft ∧
    pruefe .tagGleicherBenennung (beispiel ⟨2027, 1, 25⟩) = .zulaessigImModell ∧
    pruefe .nachFristablauf (beispiel ⟨2027, 1, 25⟩) = .wartefristLaeuft ∧
    pruefe .nachFristablauf (beispiel ⟨2027, 1, 26⟩) = .zulaessigImModell := by
  decide +kernel

/-- § 8 Abs 1 zweiter Satz, Grenze (Lesart `tagGleicherBenennung`): Mit bestätigter terminaler Phase ist die Errichtung am
    15. 11. 2026 (13 Tage) noch nicht, am 16. 11. 2026 (14 Tage) zulässig. -/
theorem wartefrist_grenze_terminal :
    pruefe .tagGleicherBenennung { beispiel ⟨2026, 11, 15⟩ with terminalBestaetigt := true } = .wartefristLaeuft ∧
    pruefe .tagGleicherBenennung { beispiel ⟨2026, 11, 16⟩ with terminalBestaetigt := true } = .zulaessigImModell := by
  decide +kernel

/-- Annahme 1: Die Lesarten unterscheiden sich am 84. Tag (`lesarten_ein_tag` zeigt, dass es nur dieser eine Tag ist). -/
theorem wartefrist_lesarten_verschieden :
    pruefe .tagGleicherBenennung (beispiel ⟨2027, 1, 25⟩) ≠ pruefe .nachFristablauf (beispiel ⟨2027, 1, 25⟩) := by
  decide +kernel

/-- § 8 Abs 1 dritter Satz, Grenze: Zweite Aufklärung am 9. 11. 2026; am 9. 11. 2027 geht es ohne Bestätigung, am 10. 11. 2027
    nicht mehr; mit einer Bestätigung vom 1. 11. 2027 wieder. -/
theorem errichtung_jahresgrenze :
    pruefe .tagGleicherBenennung (beispiel ⟨2027, 11, 9⟩) = .zulaessigImModell ∧
    pruefe .tagGleicherBenennung (beispiel ⟨2027, 11, 10⟩) = .bestaetigungFehlt ∧
    pruefe .tagGleicherBenennung { beispiel ⟨2027, 11, 10⟩ with bestaetigung := some ⟨2027, 11, 1⟩ } = .zulaessigImModell := by
  decide +kernel

/-- § 8 Abs 1 dritter Satz, Grenze der Bestätigung: Ausgestellt am Dienstag, 2. 11. 2027, gilt sie am 2. 11. 2028 noch, am
    3. 11. 2028 nicht mehr. -/
theorem errichtung_bestaetigung_grenze :
    bestaetigungGueltig ⟨2027, 11, 2⟩ ⟨2028, 11, 2⟩ = .ja ∧ bestaetigungGueltig ⟨2027, 11, 2⟩ ⟨2028, 11, 3⟩ = .nein := by
  decide +kernel

/-- Annahme 2 an einem freien Tag: Die zweite Aufklärung am 9. 1. 2027 führt rechnerisch zum Sonntag, 9. 1. 2028. Ohne
    Bestätigung ist die Errichtung an diesem Tag zulässig, am Montag, 10. 1. 2028, offen und am 11. 1. 2028 nicht mehr möglich. -/
theorem fristende_frei :
    pruefe .tagGleicherBenennung { beispiel ⟨2028, 1, 9⟩ with zweiteAufklaerung := ⟨2027, 1, 9⟩ } = .zulaessigImModell ∧
    pruefe .tagGleicherBenennung { beispiel ⟨2028, 1, 10⟩ with zweiteAufklaerung := ⟨2027, 1, 9⟩ } = .fristendeOffen ∧
    pruefe .tagGleicherBenennung { beispiel ⟨2028, 1, 11⟩ with zweiteAufklaerung := ⟨2027, 1, 9⟩ } = .bestaetigungFehlt := by
  decide +kernel

/-- Annahme 3: Aufklärungen über die Behandlungsalternativen am 2. 11. 2026 und am 9. 11. 2026. Am 4. 11. 2031 ist die Frist nach
    der ersten Zählung überschritten, nach der zweiten nicht: offen. Am 11. 11. 2031 ist sie nach beiden überschritten. -/
theorem zwei_alternativen_offen :
    pruefe .tagGleicherBenennung { beispiel ⟨2031, 11, 4⟩ with
      bestaetigung := some ⟨2031, 10, 1⟩, weitereBehandlungsaufklaerung := some ⟨2026, 11, 9⟩ } = .fristendeOffen ∧
    pruefe .tagGleicherBenennung { beispiel ⟨2031, 11, 11⟩ with
      bestaetigung := some ⟨2031, 10, 1⟩, weitereBehandlungsaufklaerung := some ⟨2026, 11, 9⟩ } = .fuenfJahreVerstrichen := by
  decide +kernel

/-- § 8 Abs 1 fünfter Satz, Grenze: Aufklärung über die Behandlungsalternativen am Montag, 2. 11. 2026; die fünf Jahre enden
    rechnerisch am Sonntag, 2. 11. 2031. Mit gültiger Bestätigung ist die Errichtung an diesem Tag zulässig, am Montag, 3. 11. 2031,
    offen (Annahme 2) und am 4. 11. 2031 nicht mehr möglich. -/
theorem errichtung_fuenf_jahre_grenze :
    pruefe .tagGleicherBenennung { beispiel ⟨2031, 11, 2⟩ with bestaetigung := some ⟨2031, 10, 1⟩ } = .zulaessigImModell ∧
    pruefe .tagGleicherBenennung { beispiel ⟨2031, 11, 3⟩ with bestaetigung := some ⟨2031, 10, 1⟩ } = .fristendeOffen ∧
    pruefe .tagGleicherBenennung { beispiel ⟨2031, 11, 4⟩ with bestaetigung := some ⟨2031, 10, 1⟩ } = .fuenfJahreVerstrichen := by
  decide +kernel

/-- § 14 Abs 2: Die Fünfjahresgrenze gilt nur für Sterbeverfügungen, die ab dem 30. Juli 2026 errichtet werden. Eine Aufklärung über
    die Behandlungsalternativen vom 1. 7. 2021 hindert eine Errichtung am 29. 7. 2026 nicht, wohl aber eine am 30. 7. 2026. -/
theorem fuenf_jahre_nicht_rueckwirkend :
    fuenfJahresgrenzeEingehalten ⟨2021, 7, 1⟩ ⟨2026, 7, 29⟩ = .ja ∧
    fuenfJahresgrenzeEingehalten ⟨2021, 7, 1⟩ ⟨2026, 7, 30⟩ = .nein := by
  decide +kernel

/-- § 14 Abs 2: Für jede Errichtung vor dem 30. Juli 2026 ist die Fünfjahresgrenze eingehalten, gleich wann die Aufklärung über die
    Behandlungsalternativen war. Ausgewiesen (folgt aus `fuenfJahresgrenzeEingehalten`). -/
theorem vor_novelle_keine_fuenfjahresgrenze (b e : Datum) (h : Datum.le inkrafttretenNovelle e = false) :
    fuenfJahresgrenzeEingehalten b e = .ja := by
  simp [fuenfJahresgrenzeEingehalten, h]

/-- § 7 Abs 1, Grenze: Die zweite Aufklärung am Tag der Errichtung (1. 2. 2027) genügt im Modell, am Tag danach nicht; ebenso eine
    Aufklärung über die Behandlungsalternativen nach der Errichtung. -/
theorem reihenfolge_grenze :
    pruefe .tagGleicherBenennung { beispiel ⟨2027, 2, 1⟩ with zweiteAufklaerung := ⟨2027, 2, 1⟩ } = .zulaessigImModell ∧
    pruefe .tagGleicherBenennung { beispiel ⟨2027, 2, 1⟩ with zweiteAufklaerung := ⟨2027, 2, 2⟩ } =
      .aufklaerungNichtVorangegangen ∧
    pruefe .tagGleicherBenennung { beispiel ⟨2027, 2, 1⟩ with behandlungsaufklaerung := ⟨2027, 2, 2⟩ } =
      .aufklaerungNichtVorangegangen := by
  decide +kernel

/-- Nicht-Leerheit der Ausgänge, die die Grenzsätze oben nicht schon erreichen. -/
theorem errichtung_alle_ausgaenge :
    pruefe .tagGleicherBenennung (beispiel ⟨2021, 3, 1⟩) = .vorInkrafttreten ∧
    pruefe .tagGleicherBenennung { beispiel ⟨2027, 2, 1⟩ with ersteAufklaerung := ⟨2026, 11, 10⟩ } = .aufklaerungNichtVorangegangen ∧
    pruefe .tagGleicherBenennung { beispiel ⟨2027, 2, 1⟩ with behandlungsaufklaerung := ⟨2026, 1, 1⟩ } =
      .aufklaerungNichtVorangegangen ∧
    pruefe .tagGleicherBenennung { beispiel ⟨2027, 2, 1⟩ with inlandsbezug := false } = .keinInlandsbezug ∧
    pruefe .tagGleicherBenennung { beispiel ⟨2027, 2, 1⟩ with volljaehrig := false } = .nichtVolljaehrig ∧
    pruefe .tagGleicherBenennung { beispiel ⟨2027, 2, 1⟩ with palliativ := false } = .aufklaerungUnvollstaendig ∧
    pruefe .tagGleicherBenennung { beispiel ⟨2027, 2, 1⟩ with krankheit := .nein } = .voraussetzungVerneint ∧
    pruefe .tagGleicherBenennung { beispiel ⟨2027, 2, 1⟩ with freierEntschluss := .offen } = .wertungOffen ∧
    pruefe .tagGleicherBenennung { beispiel ⟨2027, 2, 1⟩ with entscheidungsfaehig := .nein, krankheit := .offen } =
      .voraussetzungVerneint := by
  decide +kernel

/-- § 8 Abs 1 fünfter Satz mit § 7 Abs 3 (Annahme 3): Eine Aufklärung über die Behandlungsalternativen an einem dritten Tag
    (hier 1. 10. 2031) setzt die Frist nicht von selbst neu: Am 4. 11. 2031 bleibt offen, ab wann die fünf Jahre laufen. Am
    2. 11. 2031 sind sie in jeder Zählung eingehalten. -/
theorem ergaenzende_aufklaerung_offen :
    pruefe .tagGleicherBenennung { beispiel ⟨2031, 11, 4⟩ with
      behandlungsaufklaerung := ⟨2031, 10, 1⟩, bestaetigung := some ⟨2031, 10, 1⟩ } = .fristendeOffen ∧
    pruefe .tagGleicherBenennung { beispiel ⟨2031, 11, 2⟩ with
      behandlungsaufklaerung := ⟨2031, 10, 1⟩, bestaetigung := some ⟨2031, 10, 1⟩ } = .zulaessigImModell ∧
    pruefe .tagGleicherBenennung { beispiel ⟨2031, 11, 4⟩ with
      weitereBehandlungsaufklaerung := some ⟨2031, 10, 1⟩, bestaetigung := some ⟨2031, 10, 1⟩ } = .fristendeOffen ∧
    pruefe .tagGleicherBenennung { beispiel ⟨2031, 11, 12⟩ with
      behandlungsaufklaerung := ⟨2026, 11, 5⟩, bestaetigung := some ⟨2031, 10, 1⟩ } = .fuenfJahreVerstrichen := by
  decide +kernel

/-- Grenzfälle der Eingaben: nur eine ärztliche Person; § 14 Abs 1 (31. 12. 2021 und 1. 1. 2022); Aufklärungen vor dem
    1. 1. 2022 bleiben offen; eine weitere Aufklärung über die Alternativen vor der ersten oder nach der Errichtung. -/
theorem errichtung_eingabe_grenzen :
    pruefe .tagGleicherBenennung { beispiel ⟨2027, 2, 1⟩ with zweiAerztlichePersonen := false } = .aufklaerungUnvollstaendig ∧
    pruefe .tagGleicherBenennung (beispiel ⟨2021, 12, 31⟩) = .vorInkrafttreten ∧
    pruefe .tagGleicherBenennung { beispiel ⟨2022, 1, 1⟩ with
      ersteAufklaerung := ⟨2022, 1, 1⟩, zweiteAufklaerung := ⟨2022, 1, 1⟩, behandlungsaufklaerung := ⟨2022, 1, 1⟩ } =
      .wartefristLaeuft ∧
    pruefe .tagGleicherBenennung { beispiel ⟨2022, 6, 1⟩ with
      ersteAufklaerung := ⟨2021, 12, 31⟩, zweiteAufklaerung := ⟨2021, 12, 31⟩, behandlungsaufklaerung := ⟨2021, 12, 31⟩ } =
      .aufklaerungVorInkrafttretenOffen ∧
    pruefe .tagGleicherBenennung { beispiel ⟨2022, 6, 1⟩ with
      ersteAufklaerung := ⟨2022, 1, 1⟩, zweiteAufklaerung := ⟨2022, 1, 1⟩, behandlungsaufklaerung := ⟨2022, 1, 1⟩ } =
      .zulaessigImModell ∧
    pruefe .tagGleicherBenennung { beispiel ⟨2027, 2, 1⟩ with weitereBehandlungsaufklaerung := some ⟨2026, 11, 1⟩ } =
      .aufklaerungNichtVorangegangen ∧
    pruefe .tagGleicherBenennung { beispiel ⟨2027, 2, 1⟩ with weitereBehandlungsaufklaerung := some ⟨2027, 2, 2⟩ } =
      .aufklaerungNichtVorangegangen := by
  decide +kernel

/-- § 8 Abs 1 dritter Satz und Annahme 3, weitere Grenzen: Eine Bestätigung trägt am Tag ihrer Ausstellung, nicht davor; eine
    mehr als ein Jahr alte trägt nicht. Die weitere Aufklärung über die Alternativen darf am Tag der ersten Aufklärung oder der
    Errichtung liegen. Bei einem dritten Tag zählt auch der Tag der zweiten Aufklärung: Am 7. 11. 2031 ist die Frist ab dem
    5. 11. 2026 überschritten, ab dem 9. 11. 2026 nicht. -/
theorem errichtung_datums_grenzen :
    bestaetigungGueltig ⟨2027, 11, 2⟩ ⟨2027, 11, 2⟩ = .ja ∧
    bestaetigungGueltig ⟨2027, 11, 2⟩ ⟨2027, 11, 1⟩ = .nein ∧
    pruefe .tagGleicherBenennung { beispiel ⟨2028, 12, 1⟩ with bestaetigung := some ⟨2027, 11, 1⟩ } = .bestaetigungFehlt ∧
    pruefe .tagGleicherBenennung { beispiel ⟨2027, 2, 1⟩ with weitereBehandlungsaufklaerung := some ⟨2026, 11, 2⟩ } =
      .zulaessigImModell ∧
    pruefe .tagGleicherBenennung { beispiel ⟨2027, 2, 1⟩ with weitereBehandlungsaufklaerung := some ⟨2027, 2, 1⟩ } =
      .zulaessigImModell ∧
    pruefe .tagGleicherBenennung { beispiel ⟨2031, 11, 7⟩ with
      behandlungsaufklaerung := ⟨2026, 11, 5⟩, bestaetigung := some ⟨2031, 10, 1⟩ } = .fristendeOffen := by
  decide +kernel

/-- Nicht-Leerheit von `fuenf_jahre_ohne_ausweg`, `ohne_bestaetigung_nach_einem_jahr` und `errichtung_offen_nie_zulaessig`: Fälle, die die
    Annahmen erfüllen. -/
theorem annahmen_erfuellbar :
    fuenfJahreEingehalten (beispiel ⟨2031, 11, 4⟩) = .nein ∧
    innerhalbEinesJahres (beispiel ⟨2027, 11, 10⟩).zweiteAufklaerung (beispiel ⟨2027, 11, 10⟩).errichtung = .nein ∧
    (beispiel ⟨2027, 11, 10⟩).bestaetigung = none ∧
    wertungen { beispiel ⟨2027, 2, 1⟩ with krankheit := .offen } ≠ .ja := by
  decide +kernel

end AustrianLawLean.StVfG.Errichtung
