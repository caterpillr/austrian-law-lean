import AustrianLawLean.FinStrG.Strafverfuegung

/-!
# Die Beschwerde an das Bundesfinanzgericht (§§ 150 bis 156 FinStrG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. § 150 `NOR40144929`, § 151 `NOR40144930`, § 152 `NOR40144931`, § 153 `NOR40144932`, § 154 `NOR12043184`, § 155 `NOR12043185`, § 156 `NOR40163384`. Zur Säumnis auch § 161 Abs 5 `NOR40161305`. Frist, Anmeldung und Einbringung gegen Erkenntnisse stehen in `Erkenntnis`.

* **§ 150 Abs 2:** Ein Monat; bei Befehls- und Zwangsgewalt ab „deren Kenntnis“, bei einer Behinderung durch den Akt „ab dem Wegfall dieser Behinderung“.
* **§ 151:** Gegen Erkenntnisse sind „berechtigt“: der Beschuldigte, „soweit das Erkenntnis nicht auf Einstellung lautet“, der Amtsbeauftragte bei Erkenntnissen eines Spruchsenates und Nebenbeteiligte, die von einem Ausspruch nach „§ 138 Abs. 2 lit. f bis i“ betroffen sind. Die rechtzeitige Beschwerde „hat aufschiebende Wirkung“, außer bei der Haft nach § 142.
* **§ 152 Abs 1:** Gegen „alle sonstigen“ Bescheide und gegen Befehls- und Zwangsgewalt ist die Beschwerde zulässig, „soweit nicht ein Rechtsmittel für unzulässig erklärt ist“; „das Verfahren betreffende Anordnungen“ können „erst mit einer Beschwerde gegen das das Verfahren abschließende Erkenntnis (Bescheid) angefochten werden“.
* **§ 152 Abs 2:** Diese Beschwerde schiebt „kraft Gesetzes nicht“ auf. Auf Antrag „hat“ die Behörde die Wirkung „zuzuerkennen“, wenn „ein nicht wieder gutzumachender Schaden eintreten würde und nicht öffentliche Rücksichten die sofortige Vollziehung gebieten“.
* **§ 152 Abs 3:** Säumnisbeschwerde „nur“, wenn über einen gesetzlich vorgesehenen Antrag „innerhalb von sechs Monaten nicht entschieden worden ist“. Das Gericht setzt eine Frist „bis zu drei Monaten“, die „einmal verlängert werden“ kann.
* **§ 153:** Inhalt der Beschwerde. **§ 154:** Verzicht nach „Verkündung oder Zustellung“, ohne berufsmäßigen Parteienvertreter „binnen drei Tagen“ widerrufbar. **§ 155:** Zurücknahme „bis zur Unterzeichnung der Rechtsmittelentscheidung, falls aber mündlich verhandelt wird, bis zum Schluß der mündlichen Verhandlung“.
* **§ 156:** Unzulässige und verspätete Beschwerden sind zurückzuweisen; bei Mängeln ist die „Behebung der Mängel“ aufzutragen, mit dem Hinweis, dass die Beschwerde „nach fruchtlosem Ablauf“ der Frist „als zurückgenommen gilt“; sonst ist sie „ungesäumt“ vorzulegen. Das Gericht prüft die Gründe „selbst“ noch einmal.

## Rechtsprechung

Abfragen am 23. Dezember 2026 nach Norm (VwGH/Justiz/VfGH): § 150 (26/0/2), § 151 (8/0/0), § 152 (63/0/20), § 153 (7/0/0), § 154 (2/0/2), § 155 (2/0/0), § 156 (40/0/0). Die Zahlen zählen Rechtssätze und Entscheidungstexte zusammen; gelesen sind die Rechtssätze, bei § 152 die zu den ersten 40 Dokumenten des VwGH. Das Bundesfinanzgericht ist nicht durchsucht.

* **VwGH Ro 2023/16/0010** (J02): Ist das Verfahren abgeschlossen und keine Sachentscheidung mehr zu erwarten, kann auch die Entscheidung über die Akteneinsicht »mit Beschwerde angefochten werden«.
* **VwGH 90/14/0088** (X02): Während des Verfahrens ist die Verweigerung der Akteneinsicht dagegen »erst mit einem Rechtsmittel gegen das das Verfahren abschließende Erkenntnis« anfechtbar.
* **VwGH Ra 2026/16/0048** (L02): Berechtigt ist nach dem »unmissverständlichen Gesetzeswortlaut« nur der Adressat; »Andere Personen« sind es nicht. Beim Beschlagnahmebescheid sind nach der Rechtsprechung des VfGH auch der Beschuldigte und der Eigentümer berechtigt (`Beschlagnahme`).
* **VwGH Ra 2023/16/0075** (L02): Bei der Beschwerde einer Person, die nicht zur Einbringung legitimiert ist, »ist ein Mängelbehebungsauftrag nicht zu erlassen«.
* **VwGH 93/16/0020** (X02): Fehlen förmliche oder inhaltliche Erfordernisse, ist nicht zurückzuweisen, sondern es »hat in einem derartigen Fall ein Mängelbehebungsauftrag zu ergehen«.
* **VwGH 2011/16/0200** (X02): Gegen die Zurückweisung als verspätet steht wieder die Beschwerde nach § 152 Abs 1 offen.
* **VwGH 95/16/0169** (X02): Geht eine Durchsuchung über den Befehl hinaus, ist das Befehls- und Zwangsgewalt. **VwGH 99/13/0084** (X03): Wer nur einen richterlichen Befehl vollziehen sah, ohne Überschreitung, hat keine solche Beschwerde.
* **VfGH B1552/92:** Die Verweigerung der aufschiebenden Wirkung kann »mit jenem Rechtsmittel bekämpft werden«, das gegen den Bescheid zur Sache erhoben werden kann.

**Materialien** (Auslegungshilfe): ErläutRV 2007 BlgNR XXIV. GP zu §§ 150 bis 156. ErläutRV 874 BlgNR XXIV. GP, Zu Z 46: Auch Beschwerden gegen Befehls- und Zwangsgewalt darf die Behörde zurückweisen.

## Befunde

* **Eine Einstellung kann der Beschuldigte nicht anfechten, der Amtsbeauftragte schon** (`einstellung_nur_amtsbeauftragter`), aber nur, wenn ein Spruchsenat entschieden hat.
* **Gegen ein Erkenntnis schiebt die Beschwerde von selbst auf, gegen andere Bescheide nur auf Antrag** (`finstrg_beschwerdeaufschub_beispiele`).
* **Wer auf die Beschwerde verzichtet, bevor das Erkenntnis verkündet oder zugestellt ist, hat nach § 154 nicht verzichtet** (`finstrg_beschwerdeverzicht_beispiele`): Anders als beim Einspruch (§ 145 Abs 3) sieht das Gesetz keinen Verzicht im Voraus vor.

## Auslegung

* **Beschuldigter, der nicht Adressat eines Bescheides ist:** Lesart 1: Nur der Adressat ist berechtigt (Wortlaut). Lesart 2: Was der VfGH für die Beschlagnahme sagt, gilt auch für andere Bescheide, die in Rechte des Beschuldigten eingreifen. `offen`.
* **Verzicht vor der Verkündung:** § 154 regelt ihn nicht. Lesart 1: Er ist unwirksam. Lesart 2: Er bindet, wenn der Inhalt bekannt war, wie nach § 145 Abs 3. `offen`.
* **Sechs Monate enden an einem freien Tag:** Lesart 1: Die Frist endet am sechsten Monatstag. Lesart 2: Sie verlängert sich nach § 108 Abs 3 BAO bis zum nächsten Werktag. Dazwischen `offen`.
* **Die Behörde entscheidet noch, die Verspätung war aber nicht überwiegend ihre Schuld:** § 152 Abs 3 verlangt die Einstellung, § 161 Abs 5 die Abweisung. `offen`.
* **Beschwerdefrist gegen Befehls- und Zwangsgewalt, Ende an einem freien Tag:** Gerechnet ist der nächste Werktag (§ 108 Abs 3 BAO über § 56 Abs 2), weil es dieselbe Rechtsmittelfrist ist wie gegen Erkenntnisse (§ 150 Abs 2).
* **Befehls- und Zwangsgewalt:** § 152 Abs 2 kennt den Antrag auf Aufschub nur bei Bescheiden: `nichtGeregelt`.

## Zeitlicher Bereich

* Alle Funktionen gelten für Beschwerden seit 1. Jänner 2014. Davor unterschied das Gesetz Berufung und Beschwerde; eine Säumnisbeschwerde gab es nicht. § 156 Abs 5 (Bescheide des Bundesministeriums) gilt seit 12. August 2014.

## Nicht modelliert

* Ob ein Rechtsmittel für unzulässig erklärt ist (Eingabe; etwa § 79 Abs 4, § 83 Abs 2, § 166 Abs 2), Zahl der Ausfertigungen (§ 153 Abs 2), Inhalt des Vorlageberichts und Zustellungen (§ 156 Abs 3), Bescheide des Bundesministeriums (§ 156 Abs 5).
* Wo die Beschwerde gegen Befehls- und Zwangsgewalt einzubringen ist (§ 150 Abs 3 Satz 3: „auch bei der Finanzstrafbehörde“, in deren Bereich der Akt gesetzt wurde); für Erkenntnisse und Bescheide `Erkenntnis.stelleRichtig`.
* Wer über den Antrag auf Aufschub entscheidet, wenn der Vorsitzende den Bescheid erlassen hat (er selbst), und dass die Verweigerung nicht abgesondert anfechtbar ist (§ 152 Abs 2 letzter Satz).
* Die Prüfung durch das Bundesfinanzgericht (§ 156 Abs 4): Es geht nach denselben Regeln vor, also nach `erledigung`.
* Form der Zurücknahme und die Zurücknahme nur eines Teils (§ 155 Satz 1 und 3).
* Besondere Regeln für Beschwerden gegen Durchsuchung, Beschlagnahme, Auskünfte und Haft (`Durchsuchung`, `Beschlagnahme`, `Auskunft`, `Untersuchungshaft`).
* Wie lange die Frist zur Nachholung verlängert werden kann: Das Gesetz nennt keine Dauer.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 150 bis 156 FinStrG (Beschwerde: Berechtigung, aufschiebende Wirkung, Säumnis, Inhalt, Verzicht, Zurücknahme, Mängel), VwGH Ro 2023/16/0010, Ra 2026/16/0048, Ra 2023/16/0075, VfGH B1552/92 | `einstellung_nur_amtsbeauftragter`, `finstrg_beschwerdeaufschub_beispiele`, `finstrg_saeumnis_beispiele`, `finstrg_erledigung_beispiele`

namespace AustrianLawLean.FinStrG.Beschwerde

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung

/-! ## Frist gegen Befehls- und Zwangsgewalt (§ 150 Abs 2) -/

/-- § 150 Abs 2: Letzter Tag der Beschwerde gegen unmittelbare Befehls- und Zwangsgewalt. `wegfall`: Tag, an dem eine Behinderung durch den Akt selbst endete (etwa eine Festhaltung). -/
def massnahmenfristEnde (k : AVG.Fristen.Kalender) (kenntnis : Datum) (wegfall : Option Datum) : Datum := Datum.ofTag (BAO.Fristen.fristEnde k (.monate 1) (wegfall.getD kenntnis))

/-- Beispiele: Durchsuchung am 16. November 2026; war der Betroffene bis 23. November festgehalten, zählt dieser Tag. -/
theorem finstrg_massnahmenfrist_beispiele :
    massnahmenfristEnde AVG.Fristen.kalender2026 ⟨2026, 11, 16⟩ none = ⟨2026, 12, 16⟩ ∧ massnahmenfristEnde AVG.Fristen.kalender2026 ⟨2026, 11, 16⟩ (some ⟨2026, 11, 23⟩) = ⟨2026, 12, 23⟩ := by
  decide +kernel

/-! ## Wer Beschwerde erheben darf (§ 151 Abs 1, § 152 Abs 1) -/

/-- Wer ein Erkenntnis anfechten will. -/
inductive Anfechter where
  | beschuldigter
  | amtsbeauftragter
  /-- `betroffen`: Der Spruch enthält eine Feststellung oder Entscheidung nach § 138 Abs 2 lit f bis i, die ihn betrifft (Verfall, Pfandrecht, Haftung, Vorbehalt). -/
  | nebenbeteiligter (betroffen : Bool)
  deriving DecidableEq, Repr

/-- § 151 Abs 1: Darf er das Erkenntnis anfechten? `einstellung`: Das Erkenntnis lautet insoweit auf Einstellung; `senat`: Ein Spruchsenat hat es gefällt. Ein Rechtsmittel gibt es nur, soweit das Gesetz es einräumt; § 151 zählt die Berechtigten auf, deshalb für alle anderen `false` (so der VwGH zum gleich gebauten § 152, Ra 2026/16/0048). -/
def darfErkenntnisAnfechten (einstellung senat : Bool) : Anfechter → Bool
  | .beschuldigter => !einstellung
  | .amtsbeauftragter => senat
  | .nebenbeteiligter betroffen => betroffen

/-- **Befund** und Beispiele zu jeder Person. -/
theorem einstellung_nur_amtsbeauftragter :
    darfErkenntnisAnfechten true true .beschuldigter = false ∧ darfErkenntnisAnfechten true true .amtsbeauftragter = true ∧ darfErkenntnisAnfechten true false .amtsbeauftragter = false ∧ darfErkenntnisAnfechten false false .beschuldigter = true ∧ darfErkenntnisAnfechten false false .amtsbeauftragter = false ∧
    darfErkenntnisAnfechten false true (.nebenbeteiligter true) = true ∧ darfErkenntnisAnfechten false true (.nebenbeteiligter false) = false := by
  decide

/-- Was sonst angefochten wird. -/
inductive Akt where
  /-- Ein Bescheid, der kein Erkenntnis ist. -/
  | bescheid
  | befehlsgewalt
  /-- Eine das Verfahren betreffende Anordnung. -/
  | verfahrensanordnung
  deriving DecidableEq, Repr

/-- Ob und wann der Akt angefochten werden kann. -/
inductive Anfechtbarkeit where
  | sofort
  /-- Erst mit der Beschwerde gegen die abschließende Entscheidung. -/
  | mitEndentscheidung
  | unzulaessig
  deriving DecidableEq, Repr

/-- Was das Gesetz über ein Rechtsmittel gegen den Akt ausdrücklich sagt. -/
inductive Sonderregel where
  | keine
  | fuerUnzulaessig
  | fuerZulaessig
  deriving DecidableEq, Repr

/-- § 152 Abs 1 Satz 1 und 2 mit VwGH Ro 2023/16/0010: Ist der Akt anfechtbar? `abgeschlossen`: Das Strafverfahren ist beendet, eine abschließende Entscheidung kommt nicht mehr. -/
def anfechtbar (a : Akt) (r : Sonderregel) (abgeschlossen : Bool) : Anfechtbarkeit :=
  match a, r with
  | .verfahrensanordnung, .fuerZulaessig => .sofort
  | .verfahrensanordnung, _ => if abgeschlossen then .sofort else .mitEndentscheidung
  | _, .fuerUnzulaessig => .unzulaessig
  | _, _ => .sofort

/-- Beispiele zu jedem Akt. Die Verweigerung der Akteneinsicht ist im laufenden Verfahren eine Anordnung mit dem Ausschluss des § 79 Abs 4. -/
theorem finstrg_anfechtbar_beispiele :
    anfechtbar .bescheid .keine false = .sofort ∧ anfechtbar .bescheid .fuerUnzulaessig false = .unzulaessig ∧ anfechtbar .befehlsgewalt .keine false = .sofort ∧ anfechtbar .befehlsgewalt .fuerUnzulaessig false = .unzulaessig ∧ anfechtbar .verfahrensanordnung .keine false = .mitEndentscheidung ∧
    anfechtbar .verfahrensanordnung .fuerUnzulaessig false = .mitEndentscheidung ∧ anfechtbar .verfahrensanordnung .fuerUnzulaessig true = .sofort ∧ anfechtbar .verfahrensanordnung .fuerZulaessig false = .sofort := by
  decide

/-- Wer einen Akt nach § 152 anfechten will. -/
inductive Betroffener where
  | adressat
  /-- Der Beschuldigte, an den der Bescheid nicht ergangen ist. -/
  | beschuldigterNichtAdressat
  /-- Wer behauptet, durch den Akt in seinen Rechten verletzt zu sein, ohne Adressat oder Beschuldigter zu sein. -/
  | verletzter
  | amtsbeauftragter
  deriving DecidableEq, Repr

/-- § 152 Abs 1 Satz 3: Darf er Beschwerde erheben? `gewalt`: Angefochten wird Befehls- und Zwangsgewalt; `vomSenat`: Der Bescheid stammt von einem Spruchsenat oder dessen Vorsitzendem. Bei Befehls- und Zwangsgewalt gibt es keinen Adressaten; wer sich verletzt fühlt, ist `verletzter`, auch als Beschuldigter. Bei der Beschlagnahme gilt für Beschuldigte und Eigentümer eine Ausnahme, die hier nicht erfasst ist (`Beschlagnahme`). -/
def darfAktAnfechten (gewalt vomSenat : Bool) : Betroffener → Wertung
  | .adressat => Wertung.ofBool (!gewalt)
  | .beschuldigterNichtAdressat => if gewalt then .nein else .offen
  | .verletzter => Wertung.ofBool gewalt
  | .amtsbeauftragter => Wertung.ofBool (!gewalt && vomSenat)

/-- Ausgewiesen (alle Personen). -/
theorem finstrg_akt_anfechten_beispiele :
    darfAktAnfechten false false .adressat = .ja ∧ darfAktAnfechten true false .adressat = .nein ∧ darfAktAnfechten false false .beschuldigterNichtAdressat = .offen ∧ darfAktAnfechten true false .beschuldigterNichtAdressat = .nein ∧ darfAktAnfechten true false .verletzter = .ja ∧ darfAktAnfechten false false .verletzter = .nein ∧
    darfAktAnfechten false true .amtsbeauftragter = .ja ∧ darfAktAnfechten false false .amtsbeauftragter = .nein ∧ darfAktAnfechten true true .amtsbeauftragter = .nein := by
  decide

/-! ## Aufschiebende Wirkung (§ 151 Abs 2, § 152 Abs 2) -/

/-- Wogegen die rechtzeitige Beschwerde sich richtet. -/
inductive Vollzugsgegenstand where
  | erkenntnis
  /-- Haft wegen Fluchtgefahr nach § 142 Abs 1. -/
  | haftNachErkenntnis
  | bescheid
  | befehlsgewalt
  deriving DecidableEq, Repr

/-- Wirkung der Beschwerde auf den Vollzug. -/
inductive Aufschub where
  /-- Der Vollzug ist von selbst aufgeschoben. -/
  | kraftGesetzes
  /-- Die Behörde muss die aufschiebende Wirkung zuerkennen. -/
  | zuzuerkennen
  /-- Kein Aufschub, und kein Anspruch darauf. -/
  | keiner
  /-- Kein Aufschub kraft Gesetzes; einen Antrag darauf regelt § 152 Abs 2 nicht. -/
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- § 152 Abs 2 Satz 2, ebenso § 165 Abs 5 und § 166 Abs 2: Ist der Vollzug auszusetzen? `schaden`: Er würde einen nicht wieder gutzumachenden Schaden bewirken; `oeffentlich`: Öffentliche Rücksichten gebieten die sofortige Vollziehung. -/
def auszusetzen (schaden oeffentlich : Wertung) : Wertung := Wertung.und schaden (Wertung.nicht oeffentlich)

/-- § 151 Abs 2, § 152 Abs 2: Schiebt die rechtzeitige Beschwerde auf? `beantragt`: Der Beschwerdeführer hat die aufschiebende Wirkung beantragt. -/
def aufschub (g : Vollzugsgegenstand) (beantragt : Bool) (schaden oeffentlich : Wertung) : Aufschub :=
  match g with
  | .erkenntnis => .kraftGesetzes
  | .haftNachErkenntnis => .keiner
  | .befehlsgewalt => .nichtGeregelt
  | .bescheid =>
    if !beantragt then .keiner
    else match auszusetzen schaden oeffentlich with
      | .ja => .zuzuerkennen
      | .nein => .keiner
      | .offen => .offen

/-- Beispiele zu jedem Gegenstand und jeder Voraussetzung. -/
theorem finstrg_beschwerdeaufschub_beispiele :
    aufschub .erkenntnis false .nein .ja = .kraftGesetzes ∧ aufschub .haftNachErkenntnis true .ja .nein = .keiner ∧ aufschub .bescheid true .ja .nein = .zuzuerkennen ∧ aufschub .bescheid false .ja .nein = .keiner ∧ aufschub .bescheid true .nein .nein = .keiner ∧ aufschub .bescheid true .ja .ja = .keiner ∧ aufschub .bescheid true .offen .nein = .offen ∧ aufschub .bescheid true .ja .offen = .offen ∧
    aufschub .befehlsgewalt true .ja .nein = .nichtGeregelt := by
  decide

/-! ## Säumnisbeschwerde (§ 152 Abs 3, § 161 Abs 5) -/

/-- § 152 Abs 3: Ist die Säumnisbeschwerde am Tag `heute` zulässig? `vorgesehen`: Das Finanzstrafgesetz sieht den Antrag im verwaltungsbehördlichen Verfahren vor; `eingelangt`: Tag, an dem er bei der zuständigen Behörde einlangte; über ihn ist nicht entschieden. -/
def saeumnisbeschwerde (k : AVG.Fristen.Kalender) (vorgesehen : Bool) (eingelangt heute : Datum) : Wertung :=
  if !vorgesehen || Datum.le heute (Datum.plusMonate eingelangt 6) then .nein
  else if decide (BAO.Fristen.fristEnde k (.monate 6) eingelangt < heute.toTag) then .ja else .offen

/-- § 152 Abs 3 Satz 3: Darf das Bundesfinanzgericht der Behörde eine Frist bis zum Tag `ende` setzen? -/
def nachholfristErlaubt (k : AVG.Fristen.Kalender) (auftrag ende : Datum) : Bool := decide (ende.toTag ≤ BAO.Fristen.fristEnde k (.monate 3) auftrag)

/-- § 152 Abs 3 Satz 4: Darf es die Frist verlängern? `schonVerlaengert`: Das ist bereits einmal geschehen; `sachgruende`: Die Behörde weist Gründe in der Sache nach, die eine rechtzeitige Entscheidung unmöglich machen. -/
def verlaengerungErlaubt (schonVerlaengert : Bool) (sachgruende : Wertung) : Wertung := Wertung.und (Wertung.ofBool (!schonVerlaengert)) sachgruende

/-- Wie die Säumnisbeschwerde endet. -/
inductive Saeumnisende where
  /-- Die Behörde hat rechtzeitig entschieden; das Verfahren ist einzustellen. -/
  | einstellung
  /-- Die Verspätung ist nicht überwiegend von der Behörde verschuldet (§ 161 Abs 5). -/
  | abweisung
  /-- Das Bundesfinanzgericht entscheidet selbst über den Antrag. -/
  | gerichtEntscheidet
  | offen
  deriving DecidableEq, Repr

/-- § 152 Abs 3 Satz 5, § 161 Abs 5: Ende des Säumnisverfahrens nach Ablauf der gesetzten Frist. `nachgeholt`: Die Behörde wurde in der Frist tätig; `verschulden`: Die Verspätung beruht auf ihrem überwiegenden Verschulden. -/
def saeumnisende (nachgeholt : Bool) (verschulden : Wertung) : Saeumnisende :=
  match nachgeholt, verschulden with
  | true, .ja => .einstellung
  | false, .ja => .gerichtEntscheidet
  | false, .nein => .abweisung
  | _, _ => .offen

/-- Beispiele: Antrag am 23. Februar 2026 eingelangt; die sechs Monate enden am Sonntag, 23. August. -/
theorem finstrg_saeumnis_beispiele :
    let k := AVG.Fristen.kalender2026
    let s := saeumnisbeschwerde k true ⟨2026, 2, 23⟩
    s ⟨2026, 8, 23⟩ = .nein ∧ s ⟨2026, 8, 24⟩ = .offen ∧ s ⟨2026, 8, 25⟩ = .ja ∧ saeumnisbeschwerde k false ⟨2026, 2, 23⟩ ⟨2026, 12, 23⟩ = .nein ∧ saeumnisbeschwerde k true ⟨2026, 3, 2⟩ ⟨2026, 9, 2⟩ = .nein ∧ saeumnisbeschwerde k true ⟨2026, 3, 2⟩ ⟨2026, 9, 3⟩ = .ja ∧
    nachholfristErlaubt k ⟨2026, 9, 9⟩ ⟨2026, 12, 9⟩ = true ∧ nachholfristErlaubt k ⟨2026, 9, 9⟩ ⟨2026, 12, 10⟩ = false ∧ verlaengerungErlaubt false .ja = .ja ∧ verlaengerungErlaubt true .ja = .nein ∧ verlaengerungErlaubt false .nein = .nein ∧ verlaengerungErlaubt false .offen = .offen ∧
    saeumnisende true .ja = .einstellung ∧ saeumnisende false .ja = .gerichtEntscheidet ∧ saeumnisende false .nein = .abweisung ∧ saeumnisende true .nein = .offen ∧ saeumnisende false .offen = .offen := by
  decide +kernel

/-! ## Inhalt, Verzicht und Zurücknahme (§§ 153 bis 155) -/

/-- Angaben, die § 153 kennt. -/
inductive Angabe where
  | angefochteneEntscheidung
  | anfechtungspunkte
  | beantragteAenderungen
  | begruendung
  | neueTatsachenUndBeweise
  | angefochtenerAkt
  | handelndesOrgan
  | sachverhalt
  | gruendeDerRechtswidrigkeit
  /-- Begehren, den Akt für rechtswidrig zu erklären. -/
  | feststellungsbegehren
  | angabenZurFrist
  | saeumigeBehoerde
  | verletztesRecht
  | bestimmtesBegehren
  /-- Glaubhaftmachung, dass die sechs Monate abgelaufen sind. -/
  | ablaufDerSechsMonate
  deriving DecidableEq, Repr

/-- Art der Beschwerde nach § 153. -/
inductive Art where
  /-- Gegen ein Erkenntnis oder einen Bescheid. `neues`: Es werden neue Tatsachen oder Beweismittel vorgebracht. -/
  | gegenEntscheidung (neues : Bool)
  /-- Gegen Befehls- und Zwangsgewalt. `organZumutbar`: Die Angabe des handelnden Organs ist zumutbar. -/
  | gegenBefehlsgewalt (organZumutbar : Bool)
  | saeumnis
  deriving DecidableEq, Repr

/-- § 153 Abs 1, 3 und 4: Was die Beschwerde enthalten muss. -/
def inhalt : Art → List Angabe
  | .gegenEntscheidung neues => [.angefochteneEntscheidung, .anfechtungspunkte, .beantragteAenderungen, .begruendung] ++ if neues then [.neueTatsachenUndBeweise] else []
  | .gegenBefehlsgewalt organ => [.angefochtenerAkt] ++ (if organ then [.handelndesOrgan] else []) ++ [.sachverhalt, .gruendeDerRechtswidrigkeit, .feststellungsbegehren, .angabenZurFrist]
  | .saeumnis => [.saeumigeBehoerde, .sachverhalt, .verletztesRecht, .bestimmtesBegehren, .ablaufDerSechsMonate]

/-- Welche Angaben fehlen? -/
def fehlend (a : Art) (vorhanden : List Angabe) : List Angabe := (inhalt a).filter (fun x => !vorhanden.contains x)

/-- Beispiele zu jeder Art. -/
theorem finstrg_beschwerdeinhalt_beispiele :
    (inhalt (.gegenEntscheidung false)).length = 4 ∧ (inhalt (.gegenEntscheidung true)).length = 5 ∧ (inhalt (.gegenBefehlsgewalt true)).length = 6 ∧ (inhalt (.gegenBefehlsgewalt false)).length = 5 ∧ (inhalt .saeumnis).length = 5 ∧
    fehlend (.gegenEntscheidung false) [.angefochteneEntscheidung, .begruendung] = [.anfechtungspunkte, .beantragteAenderungen] ∧ fehlend (.gegenEntscheidung true) [.angefochteneEntscheidung, .anfechtungspunkte, .beantragteAenderungen, .begruendung] = [.neueTatsachenUndBeweise] ∧
    fehlend (.gegenBefehlsgewalt true) [.angefochtenerAkt, .sachverhalt, .gruendeDerRechtswidrigkeit, .feststellungsbegehren, .angabenZurFrist] = [.handelndesOrgan] ∧ fehlend (.gegenBefehlsgewalt false) [.angefochtenerAkt, .sachverhalt, .gruendeDerRechtswidrigkeit, .feststellungsbegehren] = [.angabenZurFrist] ∧
    fehlend .saeumnis [.saeumigeBehoerde, .sachverhalt, .verletztesRecht, .bestimmtesBegehren] = [.ablaufDerSechsMonate] ∧ (inhalt (.gegenEntscheidung true)).Nodup ∧ (inhalt (.gegenBefehlsgewalt true)).Nodup ∧ (inhalt .saeumnis).Nodup := by
  decide

/-- § 154: Ist die Beschwerde durch Verzicht verloren? `nachBekanntgabe`: Der Verzicht wurde nach Verkündung oder Zustellung ausdrücklich erklärt. -/
def beschwerdeVerzichtet (k : AVG.Fristen.Kalender) (v : Strafverfuegung.Verzicht) (nachBekanntgabe : Bool) : Wertung :=
  if !Strafverfuegung.verzichtBindet k v then .nein else if nachBekanntgabe then .ja else .offen

/-- Beispiele: Verzicht im Saal am 9. Dezember 2026 ohne Vertreter, Widerruf bis 14. Dezember. -/
theorem finstrg_beschwerdeverzicht_beispiele :
    let k := AVG.Fristen.kalender2026
    let v : Strafverfuegung.Verzicht := ⟨true, false, ⟨2026, 12, 9⟩, none⟩
    beschwerdeVerzichtet k v true = .ja ∧ beschwerdeVerzichtet k v false = .offen ∧ beschwerdeVerzichtet k { v with formgerecht := false } true = .nein ∧ beschwerdeVerzichtet k { v with widerruf := some ⟨2026, 12, 14⟩ } true = .nein ∧ beschwerdeVerzichtet k { v with widerruf := some ⟨2026, 12, 15⟩ } true = .ja ∧
    beschwerdeVerzichtet k { v with widerruf := some ⟨2026, 12, 10⟩, mitVertreter := true } true = .ja := by
  decide +kernel

/-- Stand des Verfahrens über die Beschwerde. -/
inductive Stand where
  /-- Es wird mündlich verhandelt. `geschlossen`: Die Verhandlung ist geschlossen. -/
  | mitVerhandlung (geschlossen : Bool)
  /-- `unterzeichnet`: Die Entscheidung ist unterzeichnet. -/
  | ohneVerhandlung (unterzeichnet : Bool)
  deriving DecidableEq, Repr

/-- § 155: Kann die Beschwerde noch ganz oder teilweise zurückgenommen werden? -/
def zuruecknehmbar : Stand → Bool
  | .mitVerhandlung geschlossen => !geschlossen
  | .ohneVerhandlung unterzeichnet => !unterzeichnet

/-- Ausgewiesen (alle Fälle). -/
theorem finstrg_zuruecknahme_faelle : zuruecknehmbar (.mitVerhandlung false) = true ∧ zuruecknehmbar (.mitVerhandlung true) = false ∧ zuruecknehmbar (.ohneVerhandlung false) = true ∧ zuruecknehmbar (.ohneVerhandlung true) = false := by
  decide

/-! ## Prüfung der Beschwerde (§ 156) -/

/-- Mängel nach § 153 oder der Form. -/
inductive Maengel where
  | keine
  /-- Sie bestehen, und es gab noch keinen Auftrag, sie zu beheben. -/
  | ohneAuftrag
  /-- Der Auftrag ist erteilt, die Frist läuft. -/
  | fristLaeuft
  /-- Sie sind in der Frist behoben. -/
  | behoben
  /-- Die Frist ist fruchtlos abgelaufen. -/
  | nichtBehoben
  deriving DecidableEq, Repr

/-- Was mit der Beschwerde geschieht. -/
inductive Erledigung where
  | zurueckweisen
  /-- Die Behebung ist mit einer angemessenen Frist und dem Hinweis auf die Folge aufzutragen. -/
  | maengelauftrag
  | abwarten
  /-- Sie gilt als zurückgenommen. -/
  | giltAlsZurueckgenommen
  /-- Die Behörde legt sie mit einem Vorlagebericht dem Bundesfinanzgericht vor; dieses entscheidet in der Sache. -/
  | weiterZurSache
  deriving DecidableEq, Repr

/-- § 156 Abs 1 bis 4: Was die Finanzstrafbehörde (mit Bescheid) und danach das Bundesfinanzgericht (mit Beschluss) mit der Beschwerde tun muss. `zulaessig`: Sie ist zulässig, auch von einer berechtigten Person; `rechtzeitig`: auch rechtzeitig angemeldet, wenn das nötig ist. -/
def erledigung (zulaessig rechtzeitig : Bool) (m : Maengel) : Erledigung :=
  if !zulaessig || !rechtzeitig then .zurueckweisen
  else match m with
    | .keine | .behoben => .weiterZurSache
    | .ohneAuftrag => .maengelauftrag
    | .fristLaeuft => .abwarten
    | .nichtBehoben => .giltAlsZurueckgenommen

/-- Beispiele zu jedem Ausgang. -/
theorem finstrg_erledigung_beispiele :
    erledigung true true .keine = .weiterZurSache ∧ erledigung true true .behoben = .weiterZurSache ∧ erledigung true true .ohneAuftrag = .maengelauftrag ∧ erledigung true true .fristLaeuft = .abwarten ∧ erledigung true true .nichtBehoben = .giltAlsZurueckgenommen ∧ erledigung false true .ohneAuftrag = .zurueckweisen ∧ erledigung true false .keine = .zurueckweisen := by
  decide

end AustrianLawLean.FinStrG.Beschwerde
