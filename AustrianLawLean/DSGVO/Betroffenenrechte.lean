import AustrianLawLean.Grundlagen.Fristende

/-!
# DSGVO: Auskunft, Löschung und Fristen (Art 12, 15, 17 DSGVO)

Quelle ist **EUR-Lex, nicht das RIS**: Verordnung (EU) 2016/679 des Europäischen Parlaments und des
Rates vom 27. April 2016 (Datenschutz-Grundverordnung), CELEX-Nummer `32016R0679`, ELI
`http://data.europa.eu/eli/reg/2016/679/oj`, deutsche Sprachfassung, Amtsblatt L 119 vom 4. 5. 2016,
Seite 1. Abgerufen am 4. Dezember 2026. Die Seite
`https://eur-lex.europa.eu/legal-content/DE/TXT/HTML/?uri=CELEX:32016R0679` ließ sich von dieser
Maschine nicht abrufen (Schutzabfrage des Servers); der Wortlaut stammt aus derselben Fassung des
Amtsblatts, ausgeliefert vom Amt für Veröffentlichungen der EU
(`https://publications.europa.eu/resource/celex/32016R0679`). Spätere Berichtigungen (ABl. L 127 vom
23. 5. 2018 und weitere) sind nicht eingearbeitet. `tools/zitate.py` prüft EU-Recht nicht; die
Zitate sind von Hand gegen den abgerufenen Text verglichen.

Zitate:
* **Art 12 Abs 3 DSGVO:** „Der Verantwortliche stellt der betroffenen Person Informationen über die
  auf Antrag gemäß den Artikeln 15 bis 22 ergriffenen Maßnahmen unverzüglich, in jedem Fall aber
  innerhalb eines Monats nach Eingang des Antrags zur Verfügung. Diese Frist kann um weitere zwei
  Monate verlängert werden, wenn dies unter Berücksichtigung der Komplexität und der Anzahl von
  Anträgen erforderlich ist. Der Verantwortliche unterrichtet die betroffene Person innerhalb eines
  Monats nach Eingang des Antrags über eine Fristverlängerung, zusammen mit den Gründen für die
  Verzögerung.“
* **Art 12 Abs 4 DSGVO:** „Wird der Verantwortliche auf den Antrag der betroffenen Person hin nicht
  tätig, so unterrichtet er die betroffene Person ohne Verzögerung, spätestens aber innerhalb eines
  Monats nach Eingang des Antrags über die Gründe hierfür und über die Möglichkeit, bei einer
  Aufsichtsbehörde Beschwerde einzulegen oder einen gerichtlichen Rechtsbehelf einzulegen.“
* **Art 12 Abs 5 DSGVO:** „Informationen gemäß den Artikeln 13 und 14 sowie alle Mitteilungen und
  Maßnahmen gemäß den Artikeln 15 bis 22 und Artikel 34 werden unentgeltlich zur Verfügung
  gestellt. Bei offenkundig unbegründeten oder — insbesondere im Fall von häufiger Wiederholung —
  exzessiven Anträgen einer betroffenen Person kann der Verantwortliche entweder a) ein
  angemessenes Entgelt verlangen, bei dem die Verwaltungskosten für die Unterrichtung oder die
  Mitteilung oder die Durchführung der beantragten Maßnahme berücksichtigt werden, oder b) sich
  weigern, aufgrund des Antrags tätig zu werden. Der Verantwortliche hat den Nachweis für den
  offenkundig unbegründeten oder exzessiven Charakter des Antrags zu erbringen.“
* **Art 15 Abs 1 DSGVO:** „Die betroffene Person hat das Recht, von dem Verantwortlichen eine
  Bestätigung darüber zu verlangen, ob sie betreffende personenbezogene Daten verarbeitet werden;
  ist dies der Fall, so hat sie ein Recht auf Auskunft über diese personenbezogenen Daten und auf
  folgende Informationen: a) die Verarbeitungszwecke; b) die Kategorien personenbezogener Daten,
  die verarbeitet werden; c) die Empfänger oder Kategorien von Empfängern, gegenüber denen die
  personenbezogenen Daten offengelegt worden sind oder noch offengelegt werden, insbesondere bei
  Empfängern in Drittländern oder bei internationalen Organisationen; d) falls möglich die geplante
  Dauer, für die die personenbezogenen Daten gespeichert werden, oder, falls dies nicht möglich
  ist, die Kriterien für die Festlegung dieser Dauer; e) das Bestehen eines Rechts auf Berichtigung
  oder Löschung der sie betreffenden personenbezogenen Daten oder auf Einschränkung der
  Verarbeitung durch den Verantwortlichen oder eines Widerspruchsrechts gegen diese Verarbeitung;
  f) das Bestehen eines Beschwerderechts bei einer Aufsichtsbehörde; g) wenn die personenbezogenen
  Daten nicht bei der betroffenen Person erhoben werden, alle verfügbaren Informationen über die
  Herkunft der Daten; h) das Bestehen einer automatisierten Entscheidungsfindung einschließlich
  Profiling gemäß Artikel 22 Absätze 1 und 4 und — zumindest in diesen Fällen — aussagekräftige
  Informationen über die involvierte Logik sowie die Tragweite und die angestrebten Auswirkungen
  einer derartigen Verarbeitung für die betroffene Person.“
* **Art 15 Abs 3 Satz 1 und 2 DSGVO:** „Der Verantwortliche stellt eine Kopie der
  personenbezogenen Daten, die Gegenstand der Verarbeitung sind, zur Verfügung. Für alle weiteren
  Kopien, die die betroffene Person beantragt, kann der Verantwortliche ein angemessenes Entgelt auf
  der Grundlage der Verwaltungskosten verlangen.“
* **Art 17 Abs 1 DSGVO:** „Die betroffene Person hat das Recht, von dem Verantwortlichen zu
  verlangen, dass sie betreffende personenbezogene Daten unverzüglich gelöscht werden, und der
  Verantwortliche ist verpflichtet, personenbezogene Daten unverzüglich zu löschen, sofern einer
  der folgenden Gründe zutrifft: a) Die personenbezogenen Daten sind für die Zwecke, für die sie
  erhoben oder auf sonstige Weise verarbeitet wurden, nicht mehr notwendig. b) Die betroffene Person
  widerruft ihre Einwilligung, auf die sich die Verarbeitung gemäß Artikel 6 Absatz 1 Buchstabe a
  oder Artikel 9 Absatz 2 Buchstabe a stützte, und es fehlt an einer anderweitigen Rechtsgrundlage
  für die Verarbeitung. c) Die betroffene Person legt gemäß Artikel 21 Absatz 1 Widerspruch gegen
  die Verarbeitung ein und es liegen keine vorrangigen berechtigten Gründe für die Verarbeitung
  vor, oder die betroffene Person legt gemäß Artikel 21 Absatz 2 Widerspruch gegen die Verarbeitung
  ein. d) Die personenbezogenen Daten wurden unrechtmäßig verarbeitet. e) Die Löschung der
  personenbezogenen Daten ist zur Erfüllung einer rechtlichen Verpflichtung nach dem Unionsrecht
  oder dem Recht der Mitgliedstaaten erforderlich, dem der Verantwortliche unterliegt. f) Die
  personenbezogenen Daten wurden in Bezug auf angebotene Dienste der Informationsgesellschaft
  gemäß Artikel 8 Absatz 1 erhoben.“
* **Art 17 Abs 3 DSGVO:** „Die Absätze 1 und 2 gelten nicht, soweit die Verarbeitung erforderlich
  ist a) zur Ausübung des Rechts auf freie Meinungsäußerung und Information; b) zur Erfüllung einer
  rechtlichen Verpflichtung, die die Verarbeitung nach dem Recht der Union oder der Mitgliedstaaten,
  dem der Verantwortliche unterliegt, erfordert, oder zur Wahrnehmung einer Aufgabe, die im
  öffentlichen Interesse liegt oder in Ausübung öffentlicher Gewalt erfolgt, die dem
  Verantwortlichen übertragen wurde; c) aus Gründen des öffentlichen Interesses im Bereich der
  öffentlichen Gesundheit gemäß Artikel 9 Absatz 2 Buchstaben h und i sowie Artikel 9 Absatz 3;
  d) für im öffentlichen Interesse liegende Archivzwecke, wissenschaftliche oder historische
  Forschungszwecke oder für statistische Zwecke gemäß Artikel 89 Absatz 1, soweit das in Absatz 1
  genannte Recht voraussichtlich die Verwirklichung der Ziele dieser Verarbeitung unmöglich macht
  oder ernsthaft beeinträchtigt, oder e) zur Geltendmachung, Ausübung oder Verteidigung von
  Rechtsansprüchen.“

## Rechtsprechung

Abgefragt: `ris.py judikatur "DSG §24" --gericht Vwgh` (der VwGH wendet Art 17 DSGVO an). Zum Wortlaut
der Art 12, 15 und 17 selbst wurde keine Rechtsprechung abgefragt (EuGH ist im RIS nicht
durchsuchbar). **VwGH Ra 2021/04/0009** (ECLI:AT:VWGH:2026:RA2021040009.L08, DSGVO Art 17 Abs 1), im Wortlaut: »Maßgeblich ist vielmehr, wann sie Kenntnis von der Ablehnung des von ihr erstmals
unter Berufung auf die DSGVO gestellten Löschungsbegehrens hatte.« Das betrifft die Beschwerdefrist
nach § 24 Abs 4 DSG (siehe `DSG/Grundrecht.lean`), nicht den Inhalt des Löschungsrechts.

## Befunde

* **Eine Frist, höchstens drei Monate (`frist_hoechstens_drei_monate`,
  `verlaengerung_nie_kuerzer`):** Die Antwort auf einen Antrag nach Art 15 bis 22 ist binnen eines
  Monats fällig; nur wenn Komplexität oder Anzahl der Anträge es erfordern, kommen zwei Monate dazu,
  nie mehr. Die Mitteilung der Verlängerung (innerhalb des ersten Monats, mit Gründen) ist eine
  eigene Pflicht (`verlaengerungMitteilungFehlt`); ob eine Verlängerung ohne diese Mitteilung
  wirksam ist, entscheidet das Modell nicht: `innerhalbFrist` liefert dann nach Ablauf des ersten
  Monats `none` (`ohne_mitteilung_offen`), nicht `some true`. Die Abfrage `ris.py judikatur
  "DSGVO Art12" --gericht Vwgh` ergab dazu keinen Rechtssatz.
* **Bloßes Verlangen löst keine Löschpflicht aus (`ohne_grund_keine_loeschpflicht`):** Das Recht
  nach Art 17 Abs 1 besteht nur, wenn einer der sechs Gründe a bis f zutrifft.
* **Ausnahmen gehen vor (`ausnahme_sperrt_loeschung`):** Trifft ein Ausnahmegrund nach Abs 3 zu (etwa
  Rechtsansprüche, gesetzliche Aufbewahrungspflicht), besteht im Modell keine Löschpflicht, auch wenn
  ein Grund nach Abs 1 vorliegt.
* **Widerruf der Einwilligung genügt, wenn die Rechtsgrundlage fehlt
  (`widerruf_ohne_andere_grundlage_loescht`):** Ohne Ausnahme folgt aus Grund b die Löschpflicht.
* **Auskunft in vollem Umfang erst bei Verarbeitung (`keine_verarbeitung_nur_bestaetigung`,
  `verarbeitung_mindestens_acht_auskunftsteile`):** Werden keine Daten verarbeitet, bleibt es bei der
  Bestätigung; sonst gehören mindestens acht Auskunftsteile dazu (die Daten selbst, Art 15 Abs 1
  Buchstaben a bis f und die Kopie).

**Annahmen:** (1) Monatsfristen enden am gleich bezifferten Tag des Zielmonats (fehlt er, am letzten Tag); ist das ein freier
Tag, ist bis zum nächsten Werktag offen, ob die Antwort noch rechtzeitig ist (`innerhalbMonate`; die Verordnung (EWG, Euratom)
Nr. 1182/71 ist nicht gelesen). Vorher rechnete das Modell mit ganzen Monaten und hielt eine Antwort einen Monat und fünf
Tage nach Eingang für rechtzeitig. (2) Alle Bool-Felder bedeuten „die Bedingung des genannten Buchstabens ist
erfüllt“; ob sie erfüllt ist (Notwendigkeit, vorrangige berechtigte Gründe, Komplexität), ist
Parameter.

## Nicht modelliert

* „Soweit“ in Art 17 Abs 3: die Ausnahmen wirken im Modell für die ganze Löschung, nicht nur für
  den Teil der Daten, für den sie zutreffen; ebenso Art 17 Abs 2 (Information weiterer Verantwortlicher)
  und Art 19 (Mitteilung an Empfänger).
* Art 15 Abs 3 Satz 2 (angemessenes Entgelt auf der Grundlage der Verwaltungskosten für alle weiteren
  Kopien): Das Modell kennt nur die erste Kopie (`Auskunftsteil.kopie`) und keine Kosten dafür;
  Art 12 Abs 5 (Kosten bei offenkundig unbegründeten oder exzessiven Anträgen) ist modelliert.
* Art 12 Abs 1, 2 und 6 (Form, Identitätsnachweis), Art 11, Art 15 Abs 2 und 4, Art 16, 18, 20, 21;
  Geldbußen (Art 83) und Schadenersatz (Art 82), Ausnahmen für nationales Recht (Art 23, DSG).
* Die Frage, wann der Antrag „eingegangen“ ist, und wer „Verantwortlicher“ ist (Art 4 Z 7).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 12, 15, 17 DSGVO (EUR-Lex, CELEX 32016R0679) | `frist_hoechstens_drei_monate`, `ohne_grund_keine_loeschpflicht`, `ausnahme_sperrt_loeschung`

namespace AustrianLawLean.DSGVO.Betroffenenrechte

/-! ## Art 12: Fristen und Kosten -/

/-- Sachlage zu Art 12 Abs 3 DSGVO. -/
structure Antrag where
  /-- Parameter: Die Verlängerung ist unter Berücksichtigung der Komplexität und der Anzahl von
      Anträgen erforderlich (Art 12 Abs 3 Satz 2). -/
  verlaengerungErforderlich : Bool
  /-- Der Verantwortliche hat die Verlängerung innerhalb eines Monats nach Eingang mit Gründen
      mitgeteilt (Art 12 Abs 3 Satz 3). -/
  verlaengerungMitgeteilt : Bool
  deriving DecidableEq, Repr

/-- Art 12 Abs 3 Satz 1: Regelfrist von einem Monat. -/
def regelfristMonate : Nat := 1

/-- Art 12 Abs 3 Satz 2: Verlängerung um „weitere zwei Monate“. -/
def verlaengerungMonate : Nat := 2

/-- Art 12 Abs 3: Spätestens fällig nach einem Monat, bei erforderlicher Verlängerung nach drei
    Monaten (Monate nach Eingang des Antrags). Das ist die äußerste Grenze; geschuldet ist die
    Antwort „unverzüglich“. -/
def hoechstfristMonate (a : Antrag) : Nat :=
  if a.verlaengerungErforderlich then regelfristMonate + verlaengerungMonate else regelfristMonate

/-- Liegt `tag` noch in der Frist von `monate` Monaten ab `eingang`? Bis zum gleich bezifferten Tag des Zielmonats `ja`;
    ist dieser Tag frei, bis zum nächsten Werktag `offen` (ob die Frist rückt, ist nicht modelliert), danach `nein`. -/
def innerhalbMonate (eingang : Grundlagen.Datum) (monate : Nat) (tag : Grundlagen.Datum) : Grundlagen.Wertung.Wertung :=
  AustrianLawLean.Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung (Grundlagen.Datum.plusMonate eingang monate) tag

/-- Art 12 Abs 3: Ist eine Antwort am Tag `antwort` auf einen am `eingang` eingegangenen Antrag noch innerhalb der
    Höchstfrist? Innerhalb des ersten Monats ist sie es immer. Wird eine erforderliche Verlängerung beansprucht, aber
    nicht mitgeteilt (`verlaengerungMitteilungFehlt`), und liegt die Antwort nach dem ersten Monat, aber noch in den drei
    Monaten, ist offen, ob die Verlängerung wirkt: `none`; nach drei Monaten ist sie in jedem Fall zu spät. Sonst
    entscheidet `hoechstfristMonate`. -/
def innerhalbFrist (a : Antrag) (eingang antwort : Grundlagen.Datum) : Option Bool :=
  if a.verlaengerungErforderlich && !a.verlaengerungMitgeteilt then
    if innerhalbMonate eingang regelfristMonate antwort == .ja then some true
    else if innerhalbMonate eingang (regelfristMonate + verlaengerungMonate) antwort == .nein then some false
    else none
  else match innerhalbMonate eingang (hoechstfristMonate a) antwort with
    | .ja => some true
    | .nein => some false
    | .offen => none

/-- Art 12 Abs 3 Satz 3: Die Pflicht, die Verlängerung innerhalb eines Monats mitzuteilen, ist
    verletzt, wenn eine erforderliche Verlängerung beansprucht, aber nicht mitgeteilt wurde. Ob die
    Verlängerung dann trotzdem wirkt, ist nicht modelliert. -/
def verlaengerungMitteilungFehlt (a : Antrag) : Bool :=
  a.verlaengerungErforderlich && !a.verlaengerungMitgeteilt

/-- Befund: Einen Tag nach Ablauf von drei Monaten ist die Antwort in keinem Fall mehr fristgerecht (Antrag am 11. Jänner 2027,
    Antwort am 13. April 2027), ob eine Verlängerung erforderlich und mitgeteilt war oder nicht. -/
theorem frist_hoechstens_drei_monate (a : Antrag) :
    innerhalbFrist a ⟨2027, 1, 11⟩ ⟨2027, 4, 13⟩ = some false := by
  obtain ⟨e, m⟩ := a
  cases e <;> cases m <;> decide +kernel

/-- Befund: Die Verlängerung macht die Frist nie kürzer als die Regelfrist von einem Monat. -/
theorem verlaengerung_nie_kuerzer (a : Antrag) : regelfristMonate ≤ hoechstfristMonate a := by
  unfold hoechstfristMonate regelfristMonate verlaengerungMonate
  split <;> omega

/-- Beispiele (beide Ausgänge): Ohne Verlängerung ist eine Antwort einen Tag nach Ablauf des Monats zu spät, mit
    erforderlicher und mitgeteilter Verlängerung nicht, nach mehr als drei Monaten aber in beiden
    Fällen. Fehlt die Mitteilung, ist die Mitteilungspflicht verletzt. -/
example :
    innerhalbFrist { verlaengerungErforderlich := false, verlaengerungMitgeteilt := false } ⟨2027, 1, 11⟩ ⟨2027, 2, 11⟩ = some true ∧
    innerhalbFrist { verlaengerungErforderlich := false, verlaengerungMitgeteilt := false } ⟨2027, 1, 11⟩ ⟨2027, 2, 12⟩ = some false ∧
    innerhalbFrist { verlaengerungErforderlich := true, verlaengerungMitgeteilt := true } ⟨2027, 1, 11⟩ ⟨2027, 2, 12⟩ = some true ∧
    innerhalbFrist { verlaengerungErforderlich := true, verlaengerungMitgeteilt := true } ⟨2027, 1, 11⟩ ⟨2027, 4, 13⟩ = some false ∧
    verlaengerungMitteilungFehlt
      { verlaengerungErforderlich := true, verlaengerungMitgeteilt := false } = true ∧
    verlaengerungMitteilungFehlt
      { verlaengerungErforderlich := true, verlaengerungMitgeteilt := true } = false := by
  decide +kernel

/-- **Satz (freier letzter Tag):** Der Antrag geht am 13. Februar 2027 ein, der Monat endet am Samstag, dem 13. März. Am
    Montag, dem 15. März, ist offen, ob die Antwort noch rechtzeitig ist, am 16. März ist sie zu spät. -/
theorem antwort_wochenende :
    innerhalbFrist { verlaengerungErforderlich := false, verlaengerungMitgeteilt := false } ⟨2027, 2, 13⟩ ⟨2027, 3, 13⟩ = some true ∧
    innerhalbFrist { verlaengerungErforderlich := false, verlaengerungMitgeteilt := false } ⟨2027, 2, 13⟩ ⟨2027, 3, 15⟩ = none ∧
    innerhalbFrist { verlaengerungErforderlich := false, verlaengerungMitgeteilt := false } ⟨2027, 2, 13⟩ ⟨2027, 3, 16⟩ = some false := by
  decide +kernel

/-- Ohne Mitteilung der erforderlichen Verlängerung ist zwischen dem ersten und dem Ende des dritten Monats offen (`none`),
    ob die Antwort fristgerecht ist; im ersten Monat ist sie es in jedem Fall, nach dem dritten nie. -/
theorem ohne_mitteilung_offen :
    innerhalbFrist { verlaengerungErforderlich := true, verlaengerungMitgeteilt := false } ⟨2027, 1, 11⟩ ⟨2027, 2, 12⟩ = none ∧
    innerhalbFrist { verlaengerungErforderlich := true, verlaengerungMitgeteilt := false } ⟨2027, 1, 11⟩ ⟨2027, 4, 12⟩ = none ∧
    innerhalbFrist { verlaengerungErforderlich := true, verlaengerungMitgeteilt := false } ⟨2027, 1, 11⟩ ⟨2027, 2, 11⟩ = some true ∧
    innerhalbFrist { verlaengerungErforderlich := true, verlaengerungMitgeteilt := false } ⟨2027, 1, 11⟩ ⟨2027, 4, 13⟩ = some false := by
  decide +kernel

/-- Art 12 Abs 4: Wer nicht tätig wird, muss die betroffene Person spätestens innerhalb eines
    Monats nach Eingang über die Gründe und die Beschwerdemöglichkeit unterrichten (`none`: freier
    letzter Tag, Handlung am Werktag danach). -/
def unterrichtungNichtTaetigRechtzeitig (eingang unterrichtung : Grundlagen.Datum) : Option Bool :=
  match innerhalbMonate eingang 1 unterrichtung with
  | .ja => some true
  | .nein => some false
  | .offen => none

/-- Folge eines Antrags auf Auskunft, Löschung usw. in Bezug auf die Kosten (Art 12 Abs 5). -/
inductive Kosten where
  /-- Die Auskunft oder Maßnahme wird unentgeltlich zur Verfügung gestellt. -/
  | unentgeltlich
  /-- Der Verantwortliche darf ein angemessenes Entgelt verlangen oder sich weigern (er trägt die
      Beweislast für den offenkundig unbegründeten oder exzessiven Charakter). -/
  | entgeltOderWeigerungErlaubt
  deriving DecidableEq, Repr

/-- Art 12 Abs 5: Grundsätzlich unentgeltlich; nur bei offenkundig unbegründeten oder exzessiven
    Anträgen (Parameter) darf der Verantwortliche ein Entgelt verlangen oder sich weigern. -/
def kosten (offenkundigUnbegruendetOderExzessiv : Bool) : Kosten :=
  if offenkundigUnbegruendetOderExzessiv then .entgeltOderWeigerungErlaubt else .unentgeltlich

/-- Beispiele (beide Ausgänge): Ein gewöhnlicher Antrag ist kostenlos, ein exzessiver nicht; die
    Unterrichtung über eine Ablehnung ist am letzten Tag des Monats noch, am Tag danach nicht mehr
    rechtzeitig. -/
example :
    kosten false = .unentgeltlich ∧ kosten true = .entgeltOderWeigerungErlaubt ∧
    unterrichtungNichtTaetigRechtzeitig ⟨2027, 1, 11⟩ ⟨2027, 2, 11⟩ = some true ∧
    unterrichtungNichtTaetigRechtzeitig ⟨2027, 1, 11⟩ ⟨2027, 2, 12⟩ = some false ∧
    unterrichtungNichtTaetigRechtzeitig ⟨2027, 2, 13⟩ ⟨2027, 3, 15⟩ = none := by
  decide +kernel

/-! ## Art 15: Auskunftsrecht -/

/-- Teile der Auskunft nach Art 15 Abs 1 und 3 DSGVO. -/
inductive Auskunftsteil where
  /-- Die personenbezogenen Daten selbst (Art 15 Abs 1 Halbsatz 2). -/
  | daten
  /-- Buchstabe a: Verarbeitungszwecke. -/
  | zwecke
  /-- Buchstabe b: Kategorien der Daten. -/
  | kategorien
  /-- Buchstabe c: Empfänger oder Kategorien von Empfängern. -/
  | empfaenger
  /-- Buchstabe d: falls möglich die geplante Speicherdauer, sonst die Kriterien dafür. -/
  | speicherdauer
  /-- Buchstabe e: Rechte auf Berichtigung, Löschung, Einschränkung, Widerspruch. -/
  | betroffenenrechte
  /-- Buchstabe f: Beschwerderecht bei einer Aufsichtsbehörde. -/
  | beschwerderecht
  /-- Buchstabe g: Herkunft der Daten, wenn nicht bei der betroffenen Person erhoben. -/
  | herkunft
  /-- Buchstabe h: automatisierte Entscheidungsfindung einschließlich Profiling. -/
  | automatisierteEntscheidung
  /-- Abs 3: Kopie der Daten. -/
  | kopie
  deriving DecidableEq, Repr

/-- Art 15 Abs 1 und 3: Umfang der Auskunft. Werden keine Daten verarbeitet, bleibt es bei der
    Bestätigung (leere Liste). Sonst: die Daten, Buchstaben a bis f und die Kopie; die Herkunft (g)
    nur, wenn die Daten nicht bei der betroffenen Person erhoben wurden; Buchstabe h nur bei
    automatisierter Entscheidungsfindung. -/
def auskunft (verarbeitet erhobenBeiBetroffener automatisiert : Bool) : List Auskunftsteil :=
  if verarbeitet then
    [.daten, .zwecke, .kategorien, .empfaenger, .speicherdauer, .betroffenenrechte,
      .beschwerderecht, .kopie]
      ++ (if erhobenBeiBetroffener then [] else [.herkunft])
      ++ (if automatisiert then [.automatisierteEntscheidung] else [])
  else []

/-- Befund: Werden keine Daten verarbeitet, bleibt es bei der Bestätigung. -/
theorem keine_verarbeitung_nur_bestaetigung (e a : Bool) : auskunft false e a = [] := by
  simp [auskunft]

/-- Befund: Werden Daten verarbeitet, gehören immer mindestens acht Auskunftsteile dazu. -/
theorem verarbeitung_mindestens_acht_auskunftsteile (e a : Bool) :
    8 ≤ (auskunft true e a).length := by
  cases e <;> cases a <;> decide

/-- Beispiele (Nicht-Leerheit, jeder Ausgang): Daten direkt beim Kunden erhoben, keine
    automatisierte Entscheidung: acht Teile; Herkunft nur bei Dritterhebung, Profiling nur bei
    automatisierter Entscheidung. -/
example :
    (auskunft true true false).length = 8 ∧
    (auskunft true false false).length = 9 ∧
    (auskunft true false true).length = 10 ∧
    Auskunftsteil.herkunft ∈ auskunft true false false ∧
    Auskunftsteil.herkunft ∉ auskunft true true false ∧
    Auskunftsteil.automatisierteEntscheidung ∈ auskunft true true true ∧
    auskunft false true true = [] := by
  decide

/-! ## Art 17: Recht auf Löschung -/

/-- Die Gründe des Art 17 Abs 1 DSGVO. Jedes Feld heißt: Die Bedingung des Buchstabens ist erfüllt
    (Parameter, soweit unbestimmt). -/
structure Loeschgruende where
  /-- Buchstabe a: Die Daten sind für die Zwecke nicht mehr notwendig. -/
  nichtMehrNotwendig : Bool
  /-- Buchstabe b: Widerruf der Einwilligung, und es fehlt an einer anderweitigen Rechtsgrundlage. -/
  einwilligungWiderrufenOhneAndereGrundlage : Bool
  /-- Buchstabe c: Widerspruch nach Art 21 Abs 1 ohne vorrangige berechtigte Gründe, oder
      Widerspruch nach Art 21 Abs 2. -/
  widerspruchOhneVorrangigeGruende : Bool
  /-- Buchstabe d: Die Daten wurden unrechtmäßig verarbeitet. -/
  unrechtmaessigVerarbeitet : Bool
  /-- Buchstabe e: Die Löschung ist zur Erfüllung einer rechtlichen Verpflichtung erforderlich. -/
  loeschungRechtlichErforderlich : Bool
  /-- Buchstabe f: Erhebung in Bezug auf Dienste der Informationsgesellschaft nach Art 8 Abs 1. -/
  erhobenBeiDienstDerInformationsgesellschaft : Bool
  deriving DecidableEq, Repr

/-- Die Ausnahmen des Art 17 Abs 3 DSGVO. Jedes Feld heißt: Die Verarbeitung ist zu diesem Zweck
    erforderlich (Parameter). -/
structure Ausnahmen where
  /-- Buchstabe a: freie Meinungsäußerung und Information. -/
  meinungsfreiheit : Bool
  /-- Buchstabe b: rechtliche Verpflichtung (etwa Aufbewahrungspflicht) oder öffentliche Aufgabe. -/
  rechtlichePflichtOderOeffentlicheAufgabe : Bool
  /-- Buchstabe c: öffentliche Gesundheit. -/
  oeffentlicheGesundheit : Bool
  /-- Buchstabe d: Archiv, Forschung, Statistik, soweit die Löschung die Ziele unmöglich macht oder
      ernsthaft beeinträchtigt. -/
  archivForschungStatistik : Bool
  /-- Buchstabe e: Geltendmachung, Ausübung oder Verteidigung von Rechtsansprüchen. -/
  rechtsansprueche : Bool
  deriving DecidableEq, Repr

/-- Kein Löschgrund trifft zu. -/
def keinGrund : Loeschgruende :=
  { nichtMehrNotwendig := false, einwilligungWiderrufenOhneAndereGrundlage := false,
    widerspruchOhneVorrangigeGruende := false, unrechtmaessigVerarbeitet := false,
    loeschungRechtlichErforderlich := false, erhobenBeiDienstDerInformationsgesellschaft := false }

/-- Keine Ausnahme trifft zu. -/
def keineAusnahme : Ausnahmen :=
  { meinungsfreiheit := false, rechtlichePflichtOderOeffentlicheAufgabe := false,
    oeffentlicheGesundheit := false, archivForschungStatistik := false, rechtsansprueche := false }

/-- Art 17 Abs 1: Trifft einer der Gründe a bis f zu? -/
def hatGrund (g : Loeschgruende) : Bool :=
  g.nichtMehrNotwendig || g.einwilligungWiderrufenOhneAndereGrundlage
    || g.widerspruchOhneVorrangigeGruende || g.unrechtmaessigVerarbeitet
    || g.loeschungRechtlichErforderlich || g.erhobenBeiDienstDerInformationsgesellschaft

/-- Art 17 Abs 3: Trifft eine der Ausnahmen a bis e zu? -/
def hatAusnahme (a : Ausnahmen) : Bool :=
  a.meinungsfreiheit || a.rechtlichePflichtOderOeffentlicheAufgabe || a.oeffentlicheGesundheit
    || a.archivForschungStatistik || a.rechtsansprueche

/-- Art 17 Abs 1 mit Abs 3: Der Verantwortliche ist zur (unverzüglichen) Löschung verpflichtet,
    wenn einer der Gründe zutrifft und keine Ausnahme greift. -/
def loeschpflicht (g : Loeschgruende) (a : Ausnahmen) : Bool :=
  hatGrund g && !hatAusnahme a

/-- Befund: Das bloße Verlangen genügt nicht. Ohne einen der Gründe des Abs 1 gibt es keine
    Löschpflicht. -/
theorem ohne_grund_keine_loeschpflicht (g : Loeschgruende) (a : Ausnahmen)
    (h : hatGrund g = false) : loeschpflicht g a = false := by
  simp [loeschpflicht, h]

/-- Befund: Greift eine Ausnahme nach Abs 3, besteht im Modell keine Löschpflicht, auch wenn ein
    Grund nach Abs 1 vorliegt. -/
theorem ausnahme_sperrt_loeschung (g : Loeschgruende) (a : Ausnahmen)
    (h : hatAusnahme a = true) : loeschpflicht g a = false := by
  simp [loeschpflicht, h]

/-- Befund: Wer die Einwilligung widerruft und keine andere Rechtsgrundlage besteht, kann (ohne
    Ausnahme nach Abs 3) die Löschung verlangen. -/
theorem widerruf_ohne_andere_grundlage_loescht (g : Loeschgruende) (a : Ausnahmen)
    (hg : g.einwilligungWiderrufenOhneAndereGrundlage = true) (ha : hatAusnahme a = false) :
    loeschpflicht g a = true := by
  simp [loeschpflicht, hatGrund, hg, ha]

/-- Beispiele (beide Ausgänge): Ohne Grund keine Pflicht; Widerruf der Einwilligung ohne andere
    Rechtsgrundlage führt zur Pflicht; läuft zugleich ein Rechtsstreit (Buchstabe e der Ausnahmen)
    oder gilt eine gesetzliche Aufbewahrungspflicht, entfällt sie. -/
example :
    loeschpflicht keinGrund keineAusnahme = false ∧
    loeschpflicht { keinGrund with einwilligungWiderrufenOhneAndereGrundlage := true }
      keineAusnahme = true ∧
    loeschpflicht { keinGrund with einwilligungWiderrufenOhneAndereGrundlage := true }
      { keineAusnahme with rechtsansprueche := true } = false ∧
    loeschpflicht { keinGrund with nichtMehrNotwendig := true }
      { keineAusnahme with rechtlichePflichtOderOeffentlicheAufgabe := true } = false := by
  decide

end AustrianLawLean.DSGVO.Betroffenenrechte
