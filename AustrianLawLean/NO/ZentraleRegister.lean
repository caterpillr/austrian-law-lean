import AustrianLawLean.NO.Wirkungskreis
import AustrianLawLean.ZPO.Prozessfaehigkeit

/-!
# Notare: Zeitstempelregister, Patientenverfügungsregister, Haftung und Richtlinien (§§ 140g, 140i bis 140k NO)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, Notariatsordnung (NO, Gesetzesnummer `10001677`): § 140g (`NOR40015807`), § 140i (`NOR40263759`), § 140j (`NOR40203016`), § 140k (`NOR40203017`)

Zitate:
* **§ 140g NO:**
  * § 140g Abs 1: „Das … Zeitstempelregister des österreichischen Notariats … dient der Registrierung des Zeitpunkts der Vorweisung einer Urkunde vor dem Notar sowie des Zeitpunkts der elektronischen Absendung einer Urkunde oder des Zeitpunkts des Empfangs einer elektronischen Urkunde durch den Notar.“
  * § 140g Abs 2 Satz 1: „Einzutragen sind“
  * § 140g Abs 2 lit a: „die Bezeichnung der Partei,“
  * § 140g Abs 2 lit b: „Datum, Uhrzeit und Ort der Vorweisung, der Absendung oder des Empfangs,“
  * § 140g Abs 2 lit c: „eine elektronische Kopie der Urkunde oder eine eindeutige Abkürzung dieser Urkunde,“
  * § 140g Abs 2 lit d: „der Kreis der abfrageberechtigten Personen,“
  * § 140g Abs 2 lit e: „allfällige von der Partei gewünschte Hinweise auf den Inhalt der Urkunde.“
  * § 140g Abs 3 Satz 1: „Eintragungen in dieses Register können vom Notar auf Ersuchen der Partei, die ihm die Urkunde vorweist oder für die er eine elektronische Urkunde absendet oder empfängt, vorgenommen werden.“
  * § 140g Abs 3 Satz 2: „Die Partei hat bei dem Ersuchen bekanntzugeben, ob Registerauskünfte an jeden Abfragenden oder nur an den registrierenden Notar oder die Partei selbst erteilt werden dürfen.“
  * § 140g Abs 3 Satz 3: „Die Bestimmung der Abfrageberechtigten kann von der Partei geändert werden.“
  * § 140g Abs 4: „In den von der Österreichischen Notariatskammer nach § 140b Abs. 4 zu erlassenden Richtlinien ist auch der nach Maßgabe der technischen und personellen Möglichkeiten festzusetzende Zeitpunkt der Aufnahme des Betriebs des Zeitstempelregisters zu regeln.“
* **§ 140i NO:**
  * § 140i Abs 1 Satz 1: „Das … Patientenverfügungsregister des österreichischen Notariats … dient der Registrierung von nach den Bestimmungen des Patientenverfügungs-Gesetzes errichteten Patientenverfügungen.“
  * § 140i Abs 1 Satz 2: „Einzutragen sind dabei das Datum der Errichtung und der Registrierung der Patientenverfügung, der Name, das Geburtsdatum und die Wohnanschrift der Person, die die Patientenverfügung errichtet hat, sowie gegebenenfalls deren Kontaktdaten und Informationen zur Aufbewahrung der Patientenverfügung, wobei die einzutragenden Informationen zur Aufbewahrung in den nach § 140b Abs. 5 zu erlassenden Richtlinien zu präzisieren sind.“
  * § 140i Abs 2: „Der Notar hat nach Maßgabe der technischen Voraussetzungen eine vor ihm errichtete oder sonst wirksam zustande gekommene Patientenverfügung auf Verlangen der Partei im Patientenverfügungsregister des österreichischen Notariats zu registrieren.“
  * § 140i Abs 3 Satz 1: „Die Österreichische Notariatskammer hat Gesundheitsdiensteanbietern im Sinn des § 2 Z 10 lit. a Gesundheitstelematikgesetz 2012, BGBl. I Nr. 111/2012, sowie Krankenanstalten gemäß § 1 KAKuG, BGBl. Nr. 1/1957, eine direkte Abfrage der gemäß Abs. 1 registrierten Daten über das aufrechte Bestehen einer Patientenverfügung zu ermöglichen und diesen die Daten automationsunterstützt über eine technisch geeignete Schnittstelle bereitzustellen.“
  * § 140i Abs 3 Satz 2: „Zur Gewährleistung der Datensicherheit ist organisatorisch und technisch insbesondere dafür vorzukehren, dass die übertragenen Daten vor unbefugtem Zugriff und missbräuchlicher Verwendung gesichert werden, sowie, dass jedenfalls überprüft und festgestellt werden kann, an welche Stelle personenbezogene Daten übermittelt oder zur Verfügung gestellt wurden (Übertragungskontrolle).“
  * § 140i Abs 4: „Über ihr Ersuchen ist einer Partei im Weg eines Notars Einsicht in das Patientenverfügungsregister des österreichischen Notariats hinsichtlich aller ihre Person betreffenden aufrechten Registrierungen zu gewähren und ein Registerauszug darüber auszustellen.“
* **§ 140j NO:**
  * § 140j Satz 1: „Für die durch den Einsatz der automationsunterstützten Datenverarbeitung verursachten Schäden aus Fehlern bei der Führung der von der Österreichischen Notariatskammer eingerichteten Register und Archive haftet die Österreichische Notariatskammer.“
  * § 140j Satz 2: „Die Haftung ist ausgeschlossen, wenn der Schaden durch ein unabwendbares Ereignis verursacht wird, das weder auf einem Fehler in der Beschaffenheit noch auf einem Versagen der Mittel der automationsunterstützten Datenverarbeitung beruht.“
  * § 140j Satz 3: „Im übrigen ist auf die Haftung der Österreichischen Notariatskammer und ihrer Organe das Amtshaftungsgesetz, BGBl. Nr. 20/1949, sinngemäß anzuwenden.“
* **§ 140k NO:**
  * § 140k Satz 1: „Die von der Österreichischen Notariatskammer und den Notariatskammern erlassenen Richtlinien sind auf der Website der Österreichischen Notariatskammer unverzüglich und allgemein zugänglich kundzumachen und zumindest bis zu deren Außerkrafttreten dauerhaft bereitzustellen.“
  * § 140k Satz 2: „Zusätzlich hat die Bekanntmachung auch in der Österreichischen Notariats-Zeitung zu erfolgen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Die Richtlinien nach § 140b Abs 5 und die Verpflichtungen nach dem PatVG sind nicht
Teil dieses Moduls; die Patientenverfügung selbst rechnet `PatVG/Patientenverfuegung`.

## Rechtsprechung

Abgefragt am 24. Dezember 2026: Justiz, Rechtssätze unter ‚NO §140g‘, ‚§140i‘, ‚§140j‘, ‚§140k‘ je 0 Treffer; Entscheidungstexte unter ‚Patientenverfügungsregister‘
und ‚Treuhandregister Zeitstempelregister Notar‘ je 0; BVwG unter ‚NO §140i‘ 0.

Eine Entscheidung zur Auslegung dieser Paragraphen wurde nicht gefunden.

## Spannungen

**Wortlautfragen:**
* § 140g Abs 4 verweist auf Richtlinien „nach § 140b Abs. 4“. § 140b Abs 4 ist seit 1. 7. 2007 (BGBl I Nr. 164/2005) das Unterschriftenverzeichnis; die Richtlinien
  stehen in § 140b Abs 5 (so richtig in § 140i Abs 1). § 140g wurde nicht angepasst (Fehlerseite `no-140g-abs-4-verweis-140b-abs-4`).
* § 140g Abs 3 Satz 2 kennt zwei Kreise: „an jeden Abfragenden oder nur an den registrierenden Notar oder die Partei selbst“; einen Zwischenkreis (benannte
  Personen) nennt der Satz nicht, obwohl Abs 2 lit d vom „Kreis der abfrageberechtigten Personen“ spricht. Das Modell rechnet nur die zwei genannten
  (`ZentraleRegister.auskunft140g`).
* § 140i Abs 3 verweist auf § 2 Z 10 lit a GTelG 2012 (`NOR40272273`): Angehörige des ärztlichen Berufs, ausgenommen im chef- und kontrollärztlichen Dienst der
  Sozialversicherung, bei der Beurteilung von Versicherungsverhältnissen, als Arbeitsmediziner, Amtsarzt, bei der Feststellung der Wehrdiensteignung und als
  Schularzt. Andere Gesundheitsdiensteanbieter und die Ausgenommenen sind damit nicht genannt; das Modell macht daraus kein Verbot (`ZentraleRegister.zugang140i`).

## Befunde

* **Keine Wirksamkeit durch Register:** Weder § 140g noch § 140i machen die Wirksamkeit einer Urkunde oder Patientenverfügung von der Eintragung abhängig; § 6 Abs 1
  PatVG verlangt für die verbindliche Verfügung keine Registrierung. Die Registrierung nach § 140i Abs 2 geschieht auf Verlangen der Partei.
* **Wer die Patientenverfügung abfragen darf:** Krankenanstalten und Ärztinnen und Ärzte direkt, nicht aber etwa als Schul-, Amts- oder Arbeitsmediziner; die
  Partei über einen Notar. Alle anderen nennt der Absatz nicht (`no_patientenregister_beispiele`).
* **Haftung der Kammer:** für Fehler der Datenverarbeitung verschuldensunabhängig, außer bei einem unabwendbaren Ereignis ohne Beschaffenheitsfehler und Versagen;
  sonst nach dem Amtshaftungsgesetz sinngemäß (`no_haftung_140j_beispiele`).

## Annahmen

* ‚Unabwendbar‘ ist Wertung; ob ein Schaden durch die automationsunterstützte Datenverarbeitung verursacht wurde, ist Sachverhalt.
* Bei der Abfrage nach § 140i Abs 3 zählt die Tätigkeit, in der die Ärztin oder der Arzt anfragt (Lesart; der Verweis knüpft die Ausnahmen an die Person, die die
  Aufgaben erfüllt).
* Die Funktionen zu § 140i antworten ab dem 15. 1. 2025 (§ 189 Abs 18 NO), die zu §§ 140j und 140k ab dem 25. 5. 2018 (§ 189 Abs 8 NO).

## Nicht modelliert

* @nicht-modelliert p140g/abs4: Richtlinienauftrag mit dem Betriebsbeginn; keine Rechtsfolge je Fall. Zum Verweis siehe Spannungen.
* @nicht-modelliert p140g/abs1: Zweck des Zeitstempelregisters; die Eintragungen rechnet Abs 2 und 3.
* @nicht-modelliert p140i/abs1/satz1: Zweck des Patientenverfügungsregisters.
* @nicht-modelliert p140i/abs3/satz2: Technische und organisatorische Datensicherheit; kein Sachverhalt mit Rechtsfolge je Person.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 140g, 140i bis 140k NO (Zeitstempel- und Patientenverfügungsregister, Haftung der Kammer, Kundmachung der Richtlinien) | `no_zeitstempel_beispiele`, `no_patientenregister_beispiele`, `no_haftung_140j_beispiele`, `no_kundmachung_140k_beispiele`

namespace AustrianLawLean.NO.ZentraleRegister

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.NO.Wirkungskreis (abFassung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Zeitstempelregister: § 140g -/

/-- Eine Angabe der Eintragung nach § 140g Abs 2. -/
inductive Angabe140g where
  /-- lit a: die Bezeichnung der Partei. -/
  | partei
  /-- lit b: Datum, Uhrzeit und Ort. -/
  | zeitUndOrt
  /-- lit c: elektronische Kopie oder eindeutige Abkürzung. -/
  | kopieOderAbkuerzung
  /-- lit d: Kreis der Abfrageberechtigten. -/
  | abfragekreis
  /-- lit e: gewünschte Hinweise auf den Inhalt. -/
  | hinweise
  deriving DecidableEq, Repr

/-- **§ 140g Abs 2:** Was einzutragen ist; die Hinweise auf den Inhalt nur, wenn die Partei welche wünscht.
    * @key p140g/abs2/satz1
    * @key p140g/abs2/lita
    * @key p140g/abs2/litb
    * @key p140g/abs2/litc
    * @key p140g/abs2/litd
    * @key p140g/abs2/lite -/
def angaben140g (stichtag : Datum) (hinweiseGewuenscht : Bool) : Option (List Angabe140g) :=
  abFassung ⟨1999, 6, 1⟩ stichtag
    ([.partei, .zeitUndOrt, .kopieOderAbkuerzung, .abfragekreis] ++ (if hinweiseGewuenscht then [.hinweise] else []))

/-- Wer Registerauskünfte erhalten darf (Wahl der Partei nach Abs 3 Satz 2). -/
inductive Kreis140g where
  /-- Jeder Abfragende. -/
  | jeder
  /-- Nur der registrierende Notar oder die Partei selbst. -/
  | nurNotarUndPartei
  deriving DecidableEq, Repr

/-- Wer abfragt. -/
inductive Abfragender140g where
  /-- Der registrierende Notar. -/
  | notar
  /-- Die Partei selbst. -/
  | partei
  /-- Jemand anderer. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 140g Abs 3:** Bekommt der Abfragende Auskunft? Der Kreis ist der zuletzt von der Partei bestimmte (Satz 3: sie kann ihn ändern). Die
    Eintragung nimmt der Notar auf Ersuchen der Partei vor (Satz 1).
    * @key p140g/abs3/satz2 -/
def auskunft140g (stichtag : Datum) (kreis : Kreis140g) (wer : Abfragender140g) : Option Ausgang :=
  abFassung ⟨1999, 6, 1⟩ stichtag (match kreis, wer with
    | .jeder, _ => .besteht
    | .nurNotarUndPartei, .notar | .nurNotarUndPartei, .partei => .besteht
    | .nurNotarUndPartei, .andere => .ausgeschlossen)

/-- **§ 140g Abs 3 Satz 1:** Darf der Notar eintragen? Auf Ersuchen der Partei, die die Urkunde vorweist oder für die er sie elektronisch sendet oder
    empfängt (‚können‘, kein Anspruch geregelt).
    * @key p140g/abs3/satz1 -/
def eintragenErlaubt140g (stichtag : Datum) (ersuchenDerPartei vorgewiesenOderElektronisch : Bool) : Option Ausgang :=
  abFassung ⟨1999, 6, 1⟩ stichtag
    (if ersuchenDerPartei && vorgewiesenOderElektronisch then .besteht else .nichtGeregelt)

/-- **§ 140g Abs 3 Satz 3:** Den Kreis der Abfrageberechtigten ändert die Partei; ein Recht des Notars dazu regelt der Satz nicht.
    * @key p140g/abs3/satz3 -/
def kreisAendern140g (stichtag : Datum) (wer : Abfragender140g) : Option Ausgang :=
  abFassung ⟨1999, 6, 1⟩ stichtag (if wer == .partei then .besteht else .nichtGeregelt)

/-- Beispiele zum Zeitstempelregister. -/
theorem no_zeitstempel_beispiele :
    angaben140g ⟨2026, 12, 24⟩ false = some [.partei, .zeitUndOrt, .kopieOderAbkuerzung, .abfragekreis] ∧
    angaben140g ⟨2026, 12, 24⟩ true = some [.partei, .zeitUndOrt, .kopieOderAbkuerzung, .abfragekreis, .hinweise] ∧
    auskunft140g ⟨2026, 12, 24⟩ .jeder .andere = some .besteht ∧
    auskunft140g ⟨2026, 12, 24⟩ .nurNotarUndPartei .notar = some .besteht ∧
    auskunft140g ⟨2026, 12, 24⟩ .nurNotarUndPartei .andere = some .ausgeschlossen ∧
    eintragenErlaubt140g ⟨2026, 12, 24⟩ true true = some .besteht ∧
    eintragenErlaubt140g ⟨2026, 12, 24⟩ false true = some .nichtGeregelt ∧
    kreisAendern140g ⟨2026, 12, 24⟩ .partei = some .besteht ∧
    kreisAendern140g ⟨2026, 12, 24⟩ .notar = some .nichtGeregelt ∧
    angaben140g ⟨1999, 5, 31⟩ true = none := by decide

/-! ## Patientenverfügungsregister: § 140i -/

/-- Eine Angabe im Patientenverfügungsregister (Abs 1 Satz 2). -/
inductive Angabe140i where
  /-- Datum der Errichtung. -/
  | errichtung
  /-- Datum der Registrierung. -/
  | registrierung
  /-- Name, Geburtsdatum, Wohnanschrift. -/
  | person
  /-- Kontaktdaten. -/
  | kontakt
  /-- Informationen zur Aufbewahrung. -/
  | aufbewahrung
  deriving DecidableEq, Repr

/-- **§ 140i Abs 1 Satz 2:** Die Angaben; Kontakt und Aufbewahrung „gegebenenfalls“.
    * @key p140i/abs1/satz2 -/
def angaben140i (stichtag : Datum) (kontaktBekannt aufbewahrungBekannt : Bool) : Option (List Angabe140i) :=
  abFassung ⟨2025, 1, 15⟩ stichtag
    ([.errichtung, .registrierung, .person] ++ (if kontaktBekannt then [.kontakt] else []) ++ (if aufbewahrungBekannt then [.aufbewahrung] else []))

/-- **§ 140i Abs 2:** Der Notar hat auf Verlangen der Partei eine vor ihm errichtete oder sonst wirksam zustande gekommene Patientenverfügung zu
    registrieren, nach Maßgabe der technischen Voraussetzungen.
    * @key p140i/abs2 -/
def registrierungsPflicht140i (stichtag : Datum) (vorIhmErrichtetOderWirksam verlangt technischMoeglich : Bool) : Option Ausgang :=
  abFassung ⟨2025, 1, 15⟩ stichtag
    (if vorIhmErrichtetOderWirksam && verlangt && technischMoeglich then .besteht else .nichtGeregelt)

/-- In welcher Tätigkeit eine Ärztin oder ein Arzt abfragt: die Ausnahmen des § 2 Z 10 lit a sublit aa bis ff GTelG 2012 und der Regelfall. -/
inductive Arzttaetigkeit140i where
  /-- Keine der Ausnahmen (etwa die Behandlung). -/
  | keineAusnahme
  /-- aa: chef- und kontrollärztlicher Dienst der Sozialversicherungsträger. -/
  | chefOderKontrollarzt
  /-- bb: Beurteilung von Versicherungsverhältnissen und Ansprüchen daraus. -/
  | versicherungsbeurteilung
  /-- cc: Arbeitsmedizin. -/
  | arbeitsmedizin
  /-- dd: Amtsärztin oder Amtsarzt. -/
  | amtsarzt
  /-- ee: Feststellung der Eignung zum Wehrdienst. -/
  | wehrdiensteignung
  /-- ff: Schulärztin oder Schularzt. -/
  | schularzt
  deriving DecidableEq, Repr

/-- Wer im Patientenverfügungsregister abfragt. -/
inductive Abfragender140i where
  /-- Angehörige des ärztlichen Berufs (§ 2 Z 10 lit a GTelG 2012) in einer bestimmten Tätigkeit. -/
  | arzt (taetigkeit : Arzttaetigkeit140i)
  /-- Krankenanstalt nach § 1 KAKuG. -/
  | krankenanstalt
  /-- Die Partei selbst, über ihr Ersuchen. -/
  | partei
  /-- Jemand anderer, auch Angehörige. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 140i Abs 3 Satz 1 und Abs 4:** Zugang zum Register: Ärzte (ohne die Ausnahmen des § 2 Z 10 lit a GTelG 2012) und Krankenanstalten durch direkte
    Abfrage der Daten über das aufrechte Bestehen; die Partei Einsicht und Registerauszug im Weg eines Notars. `ueberNotar`: Die Partei geht über einen Notar.
    * @key p140i/abs3/satz1
    * @key p140i/abs4 -/
def zugang140i (stichtag : Datum) (wer : Abfragender140i) (ueberNotar : Bool) : Option Ausgang :=
  abFassung ⟨2025, 1, 15⟩ stichtag (match wer with
    | .arzt .keineAusnahme | .krankenanstalt => .besteht
    | .arzt _ => .nichtGeregelt
    | .partei => if ueberNotar then .besteht else .nichtGeregelt
    | .andere => .nichtGeregelt)

/-- Beispiele zum Patientenverfügungsregister. -/
theorem no_patientenregister_beispiele :
    angaben140i ⟨2026, 12, 24⟩ false false = some [.errichtung, .registrierung, .person] ∧
    angaben140i ⟨2026, 12, 24⟩ true true = some [.errichtung, .registrierung, .person, .kontakt, .aufbewahrung] ∧
    registrierungsPflicht140i ⟨2026, 12, 24⟩ true true true = some .besteht ∧
    registrierungsPflicht140i ⟨2026, 12, 24⟩ true false true = some .nichtGeregelt ∧
    zugang140i ⟨2026, 12, 24⟩ .krankenanstalt false = some .besteht ∧
    zugang140i ⟨2026, 12, 24⟩ .partei true = some .besteht ∧
    zugang140i ⟨2026, 12, 24⟩ .partei false = some .nichtGeregelt ∧
    zugang140i ⟨2026, 12, 24⟩ .andere true = some .nichtGeregelt ∧
    zugang140i ⟨2026, 12, 24⟩ (.arzt .keineAusnahme) false = some .besteht ∧
    zugang140i ⟨2026, 12, 24⟩ (.arzt .chefOderKontrollarzt) false = some .nichtGeregelt ∧
    zugang140i ⟨2026, 12, 24⟩ (.arzt .versicherungsbeurteilung) false = some .nichtGeregelt ∧
    zugang140i ⟨2026, 12, 24⟩ (.arzt .arbeitsmedizin) false = some .nichtGeregelt ∧
    zugang140i ⟨2026, 12, 24⟩ (.arzt .amtsarzt) false = some .nichtGeregelt ∧
    zugang140i ⟨2026, 12, 24⟩ (.arzt .wehrdiensteignung) false = some .nichtGeregelt ∧
    zugang140i ⟨2026, 12, 24⟩ (.arzt .schularzt) false = some .nichtGeregelt ∧
    zugang140i ⟨2025, 1, 14⟩ (.arzt .keineAusnahme) false = none := by decide

/-! ## Haftung: § 140j -/

/-- Woran sich die Haftung der Österreichischen Notariatskammer richtet. -/
inductive Haftung140j where
  /-- Haftung nach § 140j Satz 1 (ohne Verschulden). -/
  | nachSatz1
  /-- Haftung ausgeschlossen (Satz 2). -/
  | ausgeschlossen
  /-- „Im übrigen“: Amtshaftungsgesetz sinngemäß (Satz 3). -/
  | amtshaftungSinngemaess
  /-- Hängt von einer offenen Wertung ab. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 140j:** Haftung für Schäden aus Fehlern bei der Führung der Register und Archive. Ausgeschlossen, wenn das Ereignis unabwendbar ist und weder auf
    einem Fehler in der Beschaffenheit noch auf einem Versagen der Mittel der Datenverarbeitung beruht. `durchDatenverarbeitung`: Der Schaden ist durch den
    Einsatz der automationsunterstützten Datenverarbeitung verursacht (sonst gilt Satz 3); dass er aus einem Fehler bei der Führung eines Registers oder
    Archivs der Kammer stammt, ist vorausgesetzt und wird nicht geprüft. `fehlerOderVersagen`: Fehler in der Beschaffenheit oder Versagen der Mittel.
    * @key p140j/t1/satz1
    * @key p140j/t1/satz2
    * @key p140j/t1/satz3 -/
def haftung140j (stichtag : Datum) (durchDatenverarbeitung : Bool) (unabwendbar : Wertung) (fehlerOderVersagen : Bool) : Option Haftung140j :=
  abFassung ⟨2018, 5, 25⟩ stichtag (if !durchDatenverarbeitung then .amtshaftungSinngemaess else if fehlerOderVersagen then .nachSatz1
    else match unabwendbar with
      | .ja => .ausgeschlossen
      | .nein => .nachSatz1
      | .offen => .offen)

/-- Beispiele zur Haftung. -/
theorem no_haftung_140j_beispiele :
    haftung140j ⟨2026, 12, 24⟩ true .nein false = some .nachSatz1 ∧
    haftung140j ⟨2026, 12, 24⟩ true .ja false = some .ausgeschlossen ∧
    haftung140j ⟨2026, 12, 24⟩ true .ja true = some .nachSatz1 ∧
    haftung140j ⟨2026, 12, 24⟩ true .offen false = some .offen ∧
    haftung140j ⟨2026, 12, 24⟩ false .ja false = some .amtshaftungSinngemaess ∧
    haftung140j ⟨2018, 5, 24⟩ true .ja false = none := by decide

/-! ## Richtlinien: § 140k -/

/-- **§ 140k:** Sind die Richtlinien gehörig kundgemacht? Auf der Website, unverzüglich und allgemein zugänglich, mindestens bis zum Außerkrafttreten; dazu in der
    Österreichischen Notariats-Zeitung.
    * @key p140k/t1/satz1
    * @key p140k/t1/satz2 -/
def kundgemacht140k (stichtag : Datum) (aufWebsite bisAusserkrafttreten inZeitung : Bool) (unverzueglich : Wertung) : Option Wertung :=
  abFassung ⟨2018, 5, 25⟩ stichtag
    (if aufWebsite && bisAusserkrafttreten && inZeitung then unverzueglich else .nein)

/-- Beispiele zur Kundmachung. -/
theorem no_kundmachung_140k_beispiele :
    kundgemacht140k ⟨2026, 12, 24⟩ true true true .ja = some .ja ∧
    kundgemacht140k ⟨2026, 12, 24⟩ true true false .ja = some .nein ∧
    kundgemacht140k ⟨2026, 12, 24⟩ true false true .ja = some .nein ∧
    kundgemacht140k ⟨2026, 12, 24⟩ true true true .offen = some .offen ∧
    kundgemacht140k ⟨2018, 5, 24⟩ true true true .ja = none := by decide

/-! ## Stichtage und Randfälle -/

/-- Jede Funktion am ersten Tag ihrer Fassung und am Tag davor. -/
theorem no_p6_stichtage_zentraleregister :
    (angaben140g ⟨1999, 6, 1⟩ true).isSome = true ∧
    (angaben140g ⟨1999, 5, 31⟩ true).isNone = true ∧
    (auskunft140g ⟨1999, 6, 1⟩ .jeder .andere).isSome = true ∧
    (auskunft140g ⟨1999, 5, 31⟩ .jeder .andere).isNone = true ∧
    (eintragenErlaubt140g ⟨1999, 6, 1⟩ true true).isSome = true ∧
    (eintragenErlaubt140g ⟨1999, 5, 31⟩ true true).isNone = true ∧
    (kreisAendern140g ⟨1999, 6, 1⟩ .partei).isSome = true ∧
    (kreisAendern140g ⟨1999, 5, 31⟩ .partei).isNone = true ∧
    (angaben140i ⟨2025, 1, 15⟩ true true).isSome = true ∧
    (angaben140i ⟨2025, 1, 14⟩ true true).isNone = true ∧
    (registrierungsPflicht140i ⟨2025, 1, 15⟩ true true true).isSome = true ∧
    (registrierungsPflicht140i ⟨2025, 1, 14⟩ true true true).isNone = true ∧
    (zugang140i ⟨2025, 1, 15⟩ .krankenanstalt false).isSome = true ∧
    (zugang140i ⟨2025, 1, 14⟩ .krankenanstalt false).isNone = true ∧
    (haftung140j ⟨2018, 5, 25⟩ true .ja false).isSome = true ∧
    (haftung140j ⟨2018, 5, 24⟩ true .ja false).isNone = true ∧
    (kundgemacht140k ⟨2018, 5, 25⟩ true true true .ja).isSome = true ∧
    (kundgemacht140k ⟨2018, 5, 24⟩ true true true .ja).isNone = true := by decide

end AustrianLawLean.NO.ZentraleRegister
