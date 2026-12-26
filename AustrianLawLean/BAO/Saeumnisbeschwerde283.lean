import AustrianLawLean.BAO.Gerichtsverfahren268

/-!
# Maßnahmen- und Säumnisbeschwerde, Entscheidungsfrist, Verfahrenshilfe (§§ 283 bis 286, 291, 292 BAO)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0, Bundesabgabenordnung (Gesetzesnummer `10003940`): § 283 (`NOR40189981`) – ab 1. Jänner 2027
nennen Abs 4 lit b und Abs 7 die Fassung mit § 86 Abs 1 –, § 284 (`NOR40166805`), § 285 (`NOR40145119`) – ab
1. Jänner 2027 nennt Abs 2 § 86 Abs 1 –, § 286 (`NOR40145120`), § 291 (`NOR40189982`), § 292 (`NOR40189985`); beide
nach § 323 Abs 51 seit 1. Jänner 2017. Frühere Fassungen sind nicht gelesen.

Zitate:
* **§ 283 Abs 2 BAO:** „innerhalb von sechs Wochen ab dem Zeitpunkt, in dem der Beschwerdeführer von der
  Ausübung unmittelbarer verwaltungsbehördlicher Befehls- und Zwangsgewalt Kenntnis erlangt hat,“ … „ab dem
  Wegfall dieser Behinderung beim Verwaltungsgericht einzubringen.“
* **§ 284 Abs 1 bis 4 BAO:** „nicht innerhalb von sechs Monaten nach Einlangen der Anbringen oder nach dem
  Eintritt zur Verpflichtung zu ihrer amtswegigen Erlassung bekanntgegeben (§ 97) werden.“ „innerhalb einer
  Frist von bis zu drei Monaten ab Einlangen der Säumnisbeschwerde zu entscheiden“ „Die Frist kann einmal
  verlängert werden,“ „Säumnisbeschwerden sind mit Erkenntnis abzuweisen, wenn die Verspätung nicht auf ein
  überwiegendes Verschulden der Abgabenbehörde zurückzuführen ist.“
* **§ 286 BAO:** „sofern nicht überwiegende Interessen der Partei (§ 78) entgegenstehen.“
* **§ 291 Abs 1 BAO:** „spätestens aber sechs Monate nach deren Einlangen zu entscheiden.“
* **§ 292 Abs 1 BAO:** „wenn zu entscheidende Rechtsfragen besondere Schwierigkeiten rechtlicher Art
  aufweisen,“ „als die Partei außerstande ist, die Kosten der Führung des Verfahrens ohne Beeinträchtigung
  des notwendigen Unterhalts zu bestreiten und“
* **§ 292 Abs 12 BAO:** „so beginnt diese Frist mit dem Zeitpunkt, in dem“ … „zugestellt wurde, von neuem zu
  laufen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 26. Dezember 2026 (§ 284 Abs 1: 117 Treffer, § 292 Abs 1: 10, § 283 Abs 1: 2; jeweils nur die
ersten zehn gelesen).
* **VwGH Ra 2024/13/0034** (`ECLI:AT:VWGH:2024:RA2024130034.L01`): Die Sechsmonatsfrist läuft ab dem
  Einlangen, auch wenn ein Antrag nach § 262 Abs 2 gestellt ist.
* **VwGH Ra 2016/13/0046** (`ECLI:AT:VWGH:2018:RA2016130046.L01`): Gegen die unterlassene Vorlage nach
  § 265 Abs 1 gibt es keine Säumnisbeschwerde.
* **VwGH Ra 2021/13/0037** (`ECLI:AT:VWGH:2022:RA2021130037.L02`): Wird nach der Säumnisbeschwerde der
  Bescheid erlassen, ist sie gegenstandslos; die Einstellung erfolgt auch, wenn die Behörde nicht mehr
  zuständig war (`ECLI:AT:VWGH:2022:RA2021130037.L03`).
* **VwGH Ra 2014/16/0033** (`ECLI:AT:VWGH:2015:RA2014160033.L02`): Lücke, Analogie zu § 261; die Einstellung
  im Spruch schadet nicht.
* **VwGH Ra 2019/13/0107** (`ECLI:AT:VWGH:2020:RA2019130107.L01`): Verfahrenshilfe nach § 292 nur im
  Beschwerdeverfahren, nicht für die Revision.
* **VwGH Ra 2024/13/0052** (`ECLI:AT:VWGH:2025:RA2024130052.L01`): Ein neuer Antrag auf Verfahrenshilfe
  setzt eine wesentliche Änderung voraus.

## Spannungen

Keine belegte Spannung. **Wortlautfragen:**
* § 292 Abs 3 (juristische Personen) wiederholt die Voraussetzung der besonderen rechtlichen
  Schwierigkeiten nicht; das Modell lässt offen, ob sie dort gilt.

## Befunde

* **Die Entscheidungsfrist des Gerichts beginnt bei Bescheidbeschwerden erst mit der Vorlage oder einer
  Vorlageerinnerung (`bao_entscheidungsfrist_beispiele`).**
* **Eine Säumnisbeschwerde hat erst Erfolg, wenn die Behörde überwiegend schuld ist
  (`bao_saeumnis_beispiele`).**
* **Verfahrenshilfe verschiebt laufende Fristen: Sie beginnen mit der Zustellung von Bestellung und Bescheid
  an den Vertreter neu (`fristneubeginn_beispiele`).**

**Annahmen:** Kenntnis, Behinderung, Verschulden, Schwierigkeit der Rechtsfragen, Mittellosigkeit,
Aussichtslosigkeit und Mutwillen sind Eingaben. Die Fristen laufen nach `BAO.Fristen` (§§ 108 ff BAO);
Zeiten vor VfGH und EuGH werden hier nicht gezählt (`gehemmt291` sagt nur, ob).

## Nicht modelliert

@nicht-modelliert 10003940/p292/abs4: Begriff des wirtschaftlich Beteiligten, nur als Teil der Mittelprüfung.
@nicht-modelliert 10003940/p292/abs9: Vorlage durch die Behörde, ohne eigene Rechtsfolge.
@nicht-modelliert 10003940/p292/abs10/satz1: Entscheidung mit Beschluss, Form.
@nicht-modelliert 10003940/p292/abs10/satz2: Benachrichtigung der Kammer.
@nicht-modelliert 10003940/p292/abs11/satz1: Bestellung durch die Kammer.
@nicht-modelliert 10003940/p292/abs11/satz2: Wünsche zur Person des Verfahrenshelfers.
@nicht-modelliert 10003940/p292/abs11/satz3: Verständigungen.
@nicht-modelliert 10003940/p292/abs14/satz1: Pauschalvergütung an die Kammern, betrifft die Partei nicht.
@nicht-modelliert 10003940/p292/abs14/satz2: Bemessung der Pauschalvergütung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 283 bis 286, 291, 292 BAO | `bao_massnahmen_beispiele`, `bao_saeumnis_beispiele`, `bao_entscheidungsfrist_beispiele`, `verfahrenshilfe_beispiele`, `fristneubeginn_beispiele`

namespace AustrianLawLean.BAO.Saeumnisbeschwerde283

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.BAO.Fristen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Maßnahmenbeschwerde (§ 283) -/

/-- § 283 Abs 1 BAO: Befugt ist, wer durch Befehls- und Zwangsgewalt der Abgabenbehörden verletzt zu sein
    behauptet.
    * @key 10003940/p283/abs1 -/
def massnahmenBefugt (behauptetRechtsverletzung befehlsUndZwangsgewaltAbgabenbehoerde : Bool) : Bool :=
  behauptetRechtsverletzung && befehlsUndZwangsgewaltAbgabenbehoerde

/-- § 283 Abs 2 BAO: letzter Tag: sechs Wochen ab Kenntnis, bei Behinderung ab deren Wegfall.
    * @key 10003940/p283/abs2/satz1 -/
def massnahmenFristEnde (k : Kalender) (kenntnis : Datum) (behinderungsende : Option Datum) : Tag :=
  fristEnde k (.wochen 6) (behinderungsende.getD kenntnis)

/-- Wo die Maßnahmenbeschwerde eingebracht wird. -/
inductive Einbringungsort where
  | zustaendigesGericht
  | anderesGericht
  | abgabenbehoerde
  | anderswo
  deriving DecidableEq, Repr

/-- § 283 Abs 2 BAO: rechtzeitig? Andere Verwaltungsgerichte und Abgabenbehörden genügen; anderswo ist
    nicht geregelt.
    * @key 10003940/p283/abs2/satz1
    * @key 10003940/p283/abs2/satz2 -/
def massnahmenRechtzeitig (ort : Einbringungsort) (amTag fristende : Tag) : Wertung :=
  if fristende < amTag then .nein
  else match ort with
    | .anderswo => .offen
    | _ => .ja

/-- Pflichtangaben der Maßnahmenbeschwerde (§ 283 Abs 3). -/
structure Massnahmeninhalt where
  verwaltungsakt : Bool
  organ : Bool
  organZumutbar : Bool
  sachverhalt : Bool
  gruende : Bool
  begehren : Bool
  fristangaben : Bool

/-- § 283 Abs 3 BAO: vollständig? Das Organ nur, soweit zumutbar.
    * @key 10003940/p283/abs3/satz1
    * @key 10003940/p283/abs3/lita
    * @key 10003940/p283/abs3/litb
    * @key 10003940/p283/abs3/litc
    * @key 10003940/p283/abs3/litd
    * @key 10003940/p283/abs3/lite
    * @key 10003940/p283/abs3/litf -/
def massnahmenVollstaendig (i : Massnahmeninhalt) : Bool :=
  i.verwaltungsakt && (!i.organZumutbar || i.organ) && i.sachverhalt && i.gruende && i.begehren && i.fristangaben

/-- Erledigung der Maßnahmenbeschwerde. -/
inductive Massnahmenergebnis where
  | rechtswidrigErklaeren
  | zurueckweisen
  | zurueckgenommenOderGegenstandslos
  | abweisen
  deriving DecidableEq, Repr

/-- § 283 Abs 4 BAO: Für rechtswidrig erklärt wird nur, wenn weder zurückzuweisen noch zurückgenommen oder
    gegenstandslos noch als unbegründet abzuweisen ist.
    * @key 10003940/p283/abs4/satz1
    * @key 10003940/p283/abs4/lita
    * @key 10003940/p283/abs4/litb
    * @key 10003940/p283/abs4/litc -/
def massnahmenErgebnis (zurueckzuweisen zurueckgenommenOderGegenstandslos unbegruendet : Bool) : Massnahmenergebnis :=
  if zurueckzuweisen then .zurueckweisen
  else if zurueckgenommenOderGegenstandslos then .zurueckgenommenOderGegenstandslos
  else if unbegruendet then .abweisen
  else .rechtswidrigErklaeren

/-- § 283 Abs 5 und 6 BAO: Dauert der rechtswidrige Akt an, muss die belangte Behörde den Rechtszustand
    herstellen; sie ist Partei.
    * @key 10003940/p283/abs5
    * @key 10003940/p283/abs6 -/
def behoerdeMussHerstellen (rechtswidrigErklaert dauertAn : Bool) : Bool := rechtswidrigErklaert && dauertAn

/-- Vorschriften, die §§ 283 Abs 7 und 284 Abs 7 sinngemäß anwenden. -/
inductive Sinngemaess where
  | p245_3bis5
  | p256
  | p260a
  | p260
  | p265_4
  | p265_6
  | p266
  | p268
  | p269
  | p271
  | p272bis277
  | p280
  | sonstige
  deriving DecidableEq, Repr

/-- § 283 Abs 7 BAO.
    * @key 10003940/p283/abs7/satz1
    * @key 10003940/p283/abs7/lita
    * @key 10003940/p283/abs7/litb
    * @key 10003940/p283/abs7/litc
    * @key 10003940/p283/abs7/litd
    * @key 10003940/p283/abs7/lite
    * @key 10003940/p283/abs7/litf
    * @key 10003940/p283/abs7/litg
    * @key 10003940/p283/abs7/lith
    * @key 10003940/p283/abs7/liti
    * @key 10003940/p283/abs7/litj -/
def giltBeiMassnahmen : Sinngemaess → Bool
  | .sonstige | .p260a => false
  | _ => true

/-- § 284 Abs 7 BAO (bei der Säumnisbeschwerde nur § 260 Abs 1 lit a und § 265 Abs 6).
    * @key 10003940/p284/abs7/satz1
    * @key 10003940/p284/abs7/lita
    * @key 10003940/p284/abs7/litb
    * @key 10003940/p284/abs7/litc
    * @key 10003940/p284/abs7/litd
    * @key 10003940/p284/abs7/lite
    * @key 10003940/p284/abs7/litf
    * @key 10003940/p284/abs7/litg
    * @key 10003940/p284/abs7/lith -/
def giltBeiSaeumnis : Sinngemaess → Bool
  | .p256 | .p260a | .p265_6 | .p266 | .p268 | .p269 | .p272bis277 | .p280 => true
  | _ => false

/-- § 283: Beispiele. Kenntnis am 2. März 2027: sechs Wochen bis 13. April.
    * @key 10003940/p283/abs2/satz1
    * @key 10003940/p283/abs4/satz1 -/
theorem bao_massnahmen_beispiele :
    massnahmenFristEnde kalender2026 ⟨2027, 3, 2⟩ none = tagNr 2027 4 13 ∧
    massnahmenFristEnde kalender2026 ⟨2027, 3, 2⟩ (some ⟨2027, 3, 9⟩) = tagNr 2027 4 20 ∧
    massnahmenRechtzeitig .abgabenbehoerde (tagNr 2027 4 13) (tagNr 2027 4 13) = .ja ∧
    massnahmenRechtzeitig .anderesGericht (tagNr 2027 4 14) (tagNr 2027 4 13) = .nein ∧
    massnahmenRechtzeitig .anderswo (tagNr 2027 4 13) (tagNr 2027 4 13) = .offen ∧
    massnahmenVollstaendig ⟨true, false, false, true, true, true, true⟩ = true ∧
    massnahmenVollstaendig ⟨true, false, true, true, true, true, true⟩ = false ∧
    massnahmenErgebnis false false false = .rechtswidrigErklaeren ∧
    massnahmenErgebnis true true true = .zurueckweisen ∧ massnahmenErgebnis false false true = .abweisen ∧
    massnahmenErgebnis false true true = .zurueckgenommenOderGegenstandslos ∧
    behoerdeMussHerstellen true true = true ∧ behoerdeMussHerstellen true false = false ∧
    massnahmenBefugt true true = true ∧ massnahmenBefugt false true = false ∧
    giltBeiMassnahmen .p271 = true ∧ giltBeiSaeumnis .p271 = false ∧ giltBeiSaeumnis .p260a = true ∧
    giltBeiSaeumnis .p260 = false ∧ giltBeiMassnahmen .sonstige = false ∧ giltBeiMassnahmen .p260a = false := by
  decide +kernel

/-! ## Säumnisbeschwerde (§§ 284 bis 286) -/

/-- § 284 Abs 1 und 2 BAO: Ist die Säumnisbeschwerde am Tag `am` zulässig? Sechs Monate ab Einlangen bzw.
    Eintritt der Verpflichtung ohne Bekanntgabe des Bescheides; befugt ist jede Partei, der gegenüber er zu
    ergehen hat.
    * @key 10003940/p284/abs1/satz1
    * @key 10003940/p284/abs1/satz2 -/
def saeumnisZulaessig (k : Kalender) (parteiDesBescheides : Bool) (einlangenOderVerpflichtung : Datum) (am : Tag)
    (bescheidBekanntgegeben : Bool) : Bool :=
  parteiDesBescheides && !bescheidBekanntgegeben &&
    decide (fristEnde k (.monate 6) einlangenOderVerpflichtung < am)

/-- § 284 Abs 2 BAO: Das Gericht setzt eine Nachfrist von höchstens drei Monaten ab Einlangen, einmal
    verlängerbar aus in der Sache gelegenen Gründen; `gesetztBis` ist das Ende der gesetzten Frist.
    * @key 10003940/p284/abs2/satz1
    * @key 10003940/p284/abs2/satz2 -/
def nachfristZulaessig (k : Kalender) (einlangenSaeumnis : Datum) (gesetztBis : Tag) : Bool :=
  decide (gesetztBis ≤ fristEnde k (.monate 3) einlangenSaeumnis)

/-- § 284 Abs 2 Satz 2: Verlängerung nur einmal und nur mit nachgewiesenen Sachgründen.
    * @key 10003940/p284/abs2/satz2 -/
def verlaengerungZulaessig (bereitsVerlaengert : Bool) (sachgruende : Wertung) : Wertung :=
  if bereitsVerlaengert then .nein else sachgruende

/-- § 284 Abs 2 Satz 3 und Abs 3 BAO: Stand des Verfahrens. -/
inductive Saeumnisstand where
  | einstellen
  | behoerdeNochZustaendig
  | gerichtZustaendig
  deriving DecidableEq, Repr

/-- § 284 Abs 2 und 3 BAO: Erlassung des Bescheides führt zur Einstellung; sonst geht die Zuständigkeit erst
    nach Fristablauf oder mit der Mitteilung der Behörde über, sie sei nicht säumig.
    * @key 10003940/p284/abs2/satz3
    * @key 10003940/p284/abs3 -/
def saeumnisstand (bescheidErlassen fristAbgelaufen mitteiltKeineVerletzung : Bool) : Saeumnisstand :=
  if bescheidErlassen then .einstellen
  else if fristAbgelaufen || mitteiltKeineVerletzung then .gerichtZustaendig
  else .behoerdeNochZustaendig

/-- § 284 Abs 4 BAO: Abweisung, wenn die Verspätung nicht auf ein überwiegendes Verschulden der Behörde
    zurückgeht.
    * @key 10003940/p284/abs4 -/
def saeumnisAbweisen (ueberwiegendesVerschulden : Wertung) : Wertung :=
  match ueberwiegendesVerschulden with
  | .ja => .nein
  | .nein => .ja
  | .offen => .offen

/-- § 284 Abs 5 BAO: Beschränkung auf Rechtsfragen (Ermessen) mit Auftrag binnen höchstens acht Wochen; wird
    er nicht befolgt, entscheidet das Gericht in der Sache. Abs 6: Partei ist auch die säumige Behörde.
    * @key 10003940/p284/abs5/satz1
    * @key 10003940/p284/abs5/satz2
    * @key 10003940/p284/abs6 -/
def auftragsfristZulaessig (wochen : Nat) : Bool := wochen ≤ 8

/-- § 284 Abs 5 Satz 2.
    * @key 10003940/p284/abs5/satz2 -/
def gerichtEntscheidetNachAuftrag (auftragErfuellt fristAbgelaufen : Bool) : Bool :=
  !auftragErfuellt && fristAbgelaufen

/-- § 285 Abs 1 BAO: Die Säumnisbeschwerde muss die Behörde, den Antrag bzw. die Angelegenheit und die
    Angaben zur Frist bezeichnen.
    * @key 10003940/p285/abs1/satz1
    * @key 10003940/p285/abs1/lita
    * @key 10003940/p285/abs1/litb
    * @key 10003940/p285/abs1/litc -/
def saeumnisVollstaendig (behoerde inhaltDesAntrags fristangaben : Bool) : Bool :=
  behoerde && inhaltDesAntrags && fristangaben

/-- § 285 Abs 2 BAO: Ein Mängelbehebungsauftrag hemmt die Nachfrist vom Tag seiner Zustellung bis zum Ablauf
    der Behebungsfrist oder dem früheren Einlangen der Verbesserung.
    * @key 10003940/p285/abs2/satz1
    * @key 10003940/p285/abs2/satz2 -/
def hemmungstage (zustellung fristablauf : Tag) (verbesserung : Option Tag) : Nat :=
  let ende := match verbesserung with
    | some v => min v fristablauf
    | none => fristablauf
  ende + 1 - zustellung

/-- § 286 BAO: Aussetzung der Säumnisbeschwerde (Ermessen), wenn eine gleiche Frage anhängig ist und keine
    überwiegenden Interessen der Partei entgegenstehen.
    * @key 10003940/p286/t1/satz1 -/
def aussetzung286Zulaessig (gleicheFrage ueberwiegendeInteressen : Wertung) : Wertung :=
  if gleicheFrage = .nein || ueberwiegendeInteressen = .ja then .nein
  else if gleicheFrage = .ja && ueberwiegendeInteressen = .nein then .ja
  else .offen

/-- § 285 Abs 2 und § 286 Satz 2 BAO: Die Nachfrist des § 284 Abs 2 ist während eines
    Mängelbehebungsauftrags oder einer wirksamen Aussetzung gehemmt.
    * @key 10003940/p286/t1/satz2 -/
def nachfristGehemmt (maengelauftragLaeuft aussetzungWirksam : Bool) : Bool :=
  maengelauftragLaeuft || aussetzungWirksam

/-- § 286 Satz 3 BAO: Nach Ende des Anlassverfahrens wird das ausgesetzte Verfahren von Amts wegen fortgesetzt.
    * @key 10003940/p286/t1/satz3 -/
def fortsetzen286 (ausgesetzt anlassBeendet : Bool) : Bool := ausgesetzt && anlassBeendet

/-- §§ 284 bis 286: Beispiele. Eingang 2. März 2027: sechs Monate bis 2. September.
    * @key 10003940/p284/abs1/satz1
    * @key 10003940/p284/abs4
    * @key 10003940/p285/abs2/satz2 -/
theorem bao_saeumnis_beispiele :
    saeumnisZulaessig kalender2026 true ⟨2027, 3, 2⟩ (tagNr 2027 9 3) false = true ∧
    saeumnisZulaessig kalender2026 true ⟨2027, 3, 2⟩ (tagNr 2027 9 2) false = false ∧
    saeumnisZulaessig kalender2026 true ⟨2027, 3, 2⟩ (tagNr 2027 9 3) true = false ∧
    saeumnisZulaessig kalender2026 false ⟨2027, 3, 2⟩ (tagNr 2027 9 3) false = false ∧
    nachfristZulaessig kalender2026 ⟨2027, 3, 2⟩ (tagNr 2027 6 2) = true ∧
    nachfristZulaessig kalender2026 ⟨2027, 3, 2⟩ (tagNr 2027 6 3) = false ∧
    verlaengerungZulaessig false .ja = .ja ∧ verlaengerungZulaessig true .ja = .nein ∧
    saeumnisstand true true true = .einstellen ∧ saeumnisstand false false false = .behoerdeNochZustaendig ∧
    saeumnisstand false true false = .gerichtZustaendig ∧ saeumnisstand false false true = .gerichtZustaendig ∧
    saeumnisAbweisen .ja = .nein ∧ saeumnisAbweisen .nein = .ja ∧ saeumnisAbweisen .offen = .offen ∧
    auftragsfristZulaessig 8 = true ∧ auftragsfristZulaessig 9 = false ∧
    gerichtEntscheidetNachAuftrag false true = true ∧ gerichtEntscheidetNachAuftrag true true = false ∧
    gerichtEntscheidetNachAuftrag false false = false ∧
    saeumnisVollstaendig true true true = true ∧ saeumnisVollstaendig true false true = false ∧
    hemmungstage 100 114 none = 15 ∧ hemmungstage 100 114 (some 105) = 6 ∧
    hemmungstage 100 114 (some 120) = 15 ∧ aussetzung286Zulaessig .ja .nein = .ja ∧
    aussetzung286Zulaessig .ja .ja = .nein ∧ aussetzung286Zulaessig .offen .nein = .offen ∧
    nachfristGehemmt false true = true ∧ nachfristGehemmt true false = true ∧
    nachfristGehemmt false false = false ∧ fortsetzen286 true true = true ∧ fortsetzen286 true false = false ∧
    fortsetzen286 false true = false := by decide +kernel

/-! ## Entscheidungsfrist des Gerichts (§ 291) -/

/-- Ab welchem Ereignis die Entscheidungsfrist läuft. -/
inductive Fristbeginn where
  | einlangen
  | vorlage
  | vorlageerinnerung
  | ablaufDerGesetztenFrist
  deriving DecidableEq, Repr

/-- Art des Verfahrens. -/
inductive Verfahrensart where
  | antragOderSonstigeBeschwerde
  | bescheidbeschwerdeVorgelegt
  | bescheidbeschwerdeVorlageerinnerung
  | nachAuftrag284
  deriving DecidableEq, Repr

/-- § 291 Abs 1 BAO: Beginn der Entscheidungsfrist.
    * @key 10003940/p291/abs1/satz1
    * @key 10003940/p291/abs1/satz2
    * @key 10003940/p291/abs1/satz3 -/
def entscheidungsfristStart : Verfahrensart → Fristbeginn
  | .antragOderSonstigeBeschwerde => .einlangen
  | .bescheidbeschwerdeVorgelegt => .vorlage
  | .bescheidbeschwerdeVorlageerinnerung => .vorlageerinnerung
  | .nachAuftrag284 => .ablaufDerGesetztenFrist

/-- § 291 Abs 1 BAO: letzter Tag der sechs Monate ab `beginn` (ohne die Zeiten nach Abs 2). -/
def entscheidungsfristEnde (k : Kalender) (beginn : Datum) : Tag := fristEnde k (.monate 6) beginn

/-- § 291 Abs 2 BAO: Ist die Zeit eines Verfahrens nicht einzurechnen? Gesetzesprüfung oder
    Verordnungsprüfung beim VfGH (Art 139, 139a, 140, 140a B-VG) und Vorabentscheidung beim EuGH.
    * @key 10003940/p291/abs2 -/
def gehemmt291 (vfghPruefungsverfahren eughVorabentscheidung : Bool) : Bool :=
  vfghPruefungsverfahren || eughVorabentscheidung

/-- § 291: Beispiele. Vorlage am 2. März 2027: bis 2. September.
    * @key 10003940/p291/abs1/satz2
    * @key 10003940/p291/abs2 -/
theorem bao_entscheidungsfrist_beispiele :
    entscheidungsfristStart .bescheidbeschwerdeVorgelegt = .vorlage ∧
    entscheidungsfristStart .bescheidbeschwerdeVorlageerinnerung = .vorlageerinnerung ∧
    entscheidungsfristStart .antragOderSonstigeBeschwerde = .einlangen ∧
    entscheidungsfristStart .nachAuftrag284 = .ablaufDerGesetztenFrist ∧
    entscheidungsfristEnde kalender2026 ⟨2027, 3, 2⟩ = tagNr 2027 9 2 ∧ gehemmt291 true false = true ∧
    gehemmt291 false true = true ∧ gehemmt291 false false = false := by decide +kernel

/-! ## Verfahrenshilfe (§ 292) -/

/-- Antragsteller. -/
inductive Antragsteller where
  | natuerlichePerson
  | juristischeOderVereinigung
  deriving DecidableEq, Repr

/-- § 292 Abs 5 BAO: offenbar aussichtslos bei Unschlüssigkeit oder unbehebbarem Beweisnotstand, nicht aber
    bei nicht ganz entfernter Erfolgsmöglichkeit; mutwillig, wenn die Unrichtigkeit bewusst ist oder sein muss.
    * @key 10003940/p292/abs5/satz1
    * @key 10003940/p292/abs5/satz2
    * @key 10003940/p292/abs5/satz3 -/
def aussichtslosOderMutwillig (unschluessig beweisnotstand erfolgNichtGanzEntfernt unrichtigkeitBewusst : Bool) :
    Bool :=
  unrichtigkeitBewusst || (!erfolgNichtGanzEntfernt && (unschluessig || beweisnotstand))

/-- § 292 Abs 1 bis 3 BAO: Ist (insoweit) Verfahrenshilfe zu bewilligen? `mittelFehlen`: bei natürlichen
    Personen Gefährdung des notwendigen Unterhalts, bei juristischen auch der wirtschaftlich Beteiligten. Ob bei
    juristischen Personen auch die besondere Schwierigkeit verlangt ist, sagt der Wortlaut nicht.
    * @key 10003940/p292/abs1/satz1
    * @key 10003940/p292/abs1/z1
    * @key 10003940/p292/abs1/z2
    * @key 10003940/p292/abs2
    * @key 10003940/p292/abs3/satz1
    * @key 10003940/p292/abs3/z1
    * @key 10003940/p292/abs3/z2 -/
def verfahrenshilfe (a : Antragsteller) (antrag : Bool) (schwierig mittelFehlen : Wertung)
    (aussichtslosMutwillig : Bool) : Wertung :=
  if !antrag || aussichtslosMutwillig || mittelFehlen = .nein then .nein
  else match a with
    | .natuerlichePerson =>
      if schwierig = .nein then .nein
      else if schwierig = .ja && mittelFehlen = .ja then .ja
      else .offen
    | .juristischeOderVereinigung =>
      if schwierig = .ja && mittelFehlen = .ja then .ja else .offen

/-- § 292 Abs 6 BAO: Wo ist der Antrag einzubringen? -/
inductive Stelle292 where
  | abgabenbehoerde
  | verwaltungsgericht
  deriving DecidableEq, Repr

/-- § 292 Abs 6 BAO: Bei Bescheidbeschwerden bis zur Vorlage bei der Behörde, danach beim Gericht; bei
    Maßnahmen- und Säumnisbeschwerden beim Gericht.
    * @key 10003940/p292/abs6/satz1
    * @key 10003940/p292/abs6/satz3 -/
def einzubringenBei (massnahmenOderSaeumnis vorgelegt : Bool) : Stelle292 :=
  if massnahmenOderSaeumnis || vorgelegt then .verwaltungsgericht else .abgabenbehoerde

/-- § 292 Abs 6 Satz 2 und 4 BAO: Gilt ein an der falschen Stelle rechtzeitig eingebrachter Antrag als
    rechtzeitig? Vor Ablauf der Beschwerdefrist beim Gericht (Bescheidbeschwerde) bzw. vor Ablauf der Frist zur
    Maßnahmenbeschwerde bei der Behörde.
    * @key 10003940/p292/abs6/satz2
    * @key 10003940/p292/abs6/satz4 -/
def falscheStelleRechtzeitig (massnahmen : Bool) (bei : Stelle292) (vorFristablauf : Bool) : Bool :=
  vorFristablauf && (if massnahmen then bei == .abgabenbehoerde else bei == .verwaltungsgericht)

/-- § 292 Abs 7 BAO: frühester Antragstag: Erlassung des Bescheides, Kenntnis von der Maßnahme oder Ablauf der
    Frist des § 284 Abs 1.
    * @key 10003940/p292/abs7/satz1
    * @key 10003940/p292/abs7/z1
    * @key 10003940/p292/abs7/z2
    * @key 10003940/p292/abs7/z3 -/
def antragNichtVerfrueht (ereignis antrag : Tag) : Bool := ereignis ≤ antrag

/-- § 292 Abs 8 BAO: Inhalt des Antrags: Bescheid oder Amtshandlung, Gründe, Kammerwahl, Einkommens- und
    Vermögensverhältnisse.
    * @key 10003940/p292/abs8/satz1
    * @key 10003940/p292/abs8/z1
    * @key 10003940/p292/abs8/z2
    * @key 10003940/p292/abs8/z3
    * @key 10003940/p292/abs8/z4 -/
def antragVollstaendig (bezeichnung gruende kammerwahl vermoegen : Bool) : Bool :=
  bezeichnung && gruende && kammerwahl && vermoegen

/-- § 292 Abs 12 BAO: Ab welchem Tag läuft eine durch den Antrag unterbrochene Frist neu? Bei Bewilligung ab
    Zustellung von Bestellungsbeschluss und Bescheid an den Vertreter (dem späteren Tag), bei Abweisung ab
    Zustellung des Beschlusses an die Partei. `inFrist`: Antrag innerhalb einer Frist zur Beschwerde, zum
    Vorlageantrag oder gegenüber dem Gericht.
    * @key 10003940/p292/abs12/satz1
    * @key 10003940/p292/abs12/z1
    * @key 10003940/p292/abs12/z2
    * @key 10003940/p292/abs12/s1 -/
def fristNeubeginn (inFrist bewilligt : Bool) (bestellung bescheid abweisung : Tag) : Option Tag :=
  if !inFrist then none
  else if bewilligt then some (max bestellung bescheid)
  else some abweisung

/-- § 292 Abs 13 BAO: Widerruf, wenn die Voraussetzungen wegfallen oder unrichtige Angaben sie vortäuschten.
    * @key 10003940/p292/abs13 -/
def widerruf (voraussetzungenWeg falscheAngaben : Bool) : Bool := voraussetzungenWeg || falscheAngaben

/-- § 292: Beispiele.
    * @key 10003940/p292/abs1/satz1
    * @key 10003940/p292/abs5/satz2
    * @key 10003940/p292/abs6/satz2 -/
theorem verfahrenshilfe_beispiele :
    verfahrenshilfe .natuerlichePerson true .ja .ja false = .ja ∧
    verfahrenshilfe .natuerlichePerson true .nein .ja false = .nein ∧
    verfahrenshilfe .natuerlichePerson true .ja .nein false = .nein ∧
    verfahrenshilfe .natuerlichePerson false .ja .ja false = .nein ∧
    verfahrenshilfe .natuerlichePerson true .ja .ja true = .nein ∧
    verfahrenshilfe .natuerlichePerson true .offen .ja false = .offen ∧
    verfahrenshilfe .juristischeOderVereinigung true .ja .ja false = .ja ∧
    verfahrenshilfe .juristischeOderVereinigung true .nein .ja false = .offen ∧
    aussichtslosOderMutwillig true false false false = true ∧
    aussichtslosOderMutwillig true false true false = false ∧
    aussichtslosOderMutwillig false true false false = true ∧
    aussichtslosOderMutwillig false false false false = false ∧
    aussichtslosOderMutwillig false false true true = true ∧
    einzubringenBei false false = .abgabenbehoerde ∧ einzubringenBei false true = .verwaltungsgericht ∧
    einzubringenBei true false = .verwaltungsgericht ∧
    falscheStelleRechtzeitig false .verwaltungsgericht true = true ∧
    falscheStelleRechtzeitig false .verwaltungsgericht false = false ∧
    falscheStelleRechtzeitig true .abgabenbehoerde true = true ∧
    falscheStelleRechtzeitig true .verwaltungsgericht true = false ∧ antragNichtVerfrueht 5 5 = true ∧
    antragNichtVerfrueht 5 4 = false ∧ antragVollstaendig true true true true = true ∧
    antragVollstaendig true true false true = false ∧ widerruf true false = true ∧
    widerruf false true = true ∧ widerruf false false = false := by decide

/-- § 292 Abs 12: Neubeginn.
    * @key 10003940/p292/abs12/z1
    * @key 10003940/p292/abs12/z2 -/
theorem fristneubeginn_beispiele :
    fristNeubeginn true true 10 7 3 = some 10 ∧ fristNeubeginn true true 7 10 3 = some 10 ∧
    fristNeubeginn true false 10 7 3 = some 3 ∧ fristNeubeginn false true 10 7 3 = none := by decide

end AustrianLawLean.BAO.Saeumnisbeschwerde283
