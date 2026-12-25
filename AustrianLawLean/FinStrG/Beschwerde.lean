import AustrianLawLean.FinStrG.Auskunft
import AustrianLawLean.FinStrG.Beschlagnahme
import AustrianLawLean.FinStrG.Strafverfuegung

/-!
# Die Beschwerde an das Bundesfinanzgericht (§§ 150 bis 156 FinStrG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. § 150 `NOR40144929`, § 151 `NOR40144930`, § 152 `NOR40144931`, § 153 `NOR40144932`, § 154 `NOR12043184`, § 155 `NOR12043185`, § 156 `NOR40163384`. Zur Säumnis auch § 161 Abs 5 `NOR40161305`; zur Berechtigung § 93 Abs 7 `NOR40273577` und § 99 Abs 3a und 6 `NOR40278433`, zu ausgeschlossenen Rechtsmitteln § 79 Abs 4 `NOR40273572`, § 124 Abs 1 `NOR40144914`, § 127 Abs 7 `NOR40271141`. Frist, Anmeldung und Einbringung gegen Erkenntnisse stehen in `Erkenntnis`.

* **§ 150 Abs 2:** Ein Monat; bei Befehls- und Zwangsgewalt ab „deren Kenntnis“, bei einer Behinderung durch den Akt „ab dem Wegfall dieser Behinderung“.
* **§ 151:** Gegen Erkenntnisse sind „berechtigt“: der Beschuldigte, „soweit das Erkenntnis nicht auf Einstellung lautet“, der Amtsbeauftragte bei Erkenntnissen eines Spruchsenates und Nebenbeteiligte, die von einem Ausspruch nach „§ 138 Abs. 2 lit. f bis i“ betroffen sind. Die rechtzeitige Beschwerde „hat aufschiebende Wirkung“, außer bei der Haft nach § 142.
* **§ 152 Abs 1:** Gegen „alle sonstigen“ Bescheide und gegen Befehls- und Zwangsgewalt ist die Beschwerde zulässig, „soweit nicht ein Rechtsmittel für unzulässig erklärt ist“; „das Verfahren betreffende Anordnungen“ können „erst mit einer Beschwerde gegen das das Verfahren abschließende Erkenntnis (Bescheid) angefochten werden“. Berechtigt ist, „an den der angefochtene Bescheid ergangen ist“ oder wer behauptet, durch Befehls- und Zwangsgewalt verletzt zu sein.
* **Eigene Beschwerderechte:** § 93 Abs 7 (Durchsuchung: „Jeder, der“ „in seinem Hausrecht betroffen ist“), § 99 Abs 3a („Der Beschuldigte und jeder durch die Ermittlungsmaßnahme Betroffene“) und § 99 Abs 6 („dem Beschuldigten und den aus der Geschäftsverbindung verfügungsberechtigten Personen“).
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
* **Ob ein Verzicht auf die Beschwerde vor Verkündung oder Zustellung bindet, ist offen** (`finstrg_beschwerdeverzicht_beispiele`): Anders als beim Einspruch (§ 145 Abs 3) sagt das Gesetz dazu nichts.
* **Auch wer nicht Adressat ist, kann sich gegen eine Hausdurchsuchung oder eine Auskunft über seine Bankdaten beschweren** (`finstrg_sonderbeschwerde_beispiele`).

## Auslegung

* **Beschuldigter, der nicht Adressat eines Bescheides ist:** Lesart 1: Nur der Adressat ist berechtigt (Wortlaut). Lesart 2: Was der VfGH für die Beschlagnahme sagt, gilt auch für andere Bescheide, die in Rechte des Beschuldigten eingreifen. `offen`.
* **Verzicht vor der Verkündung:** § 154 regelt ihn nicht. Lesart 1: Er ist unwirksam. Lesart 2: Er bindet, wenn der Inhalt bekannt war, wie nach § 145 Abs 3. `offen`.
* **Die sechs Monate für die Entscheidung oder die drei Monate zur Nachholung enden an einem freien Tag:** Lesart 1: Die Frist endet am rechnerischen Tag. Lesart 2: Sie verlängert sich nach § 108 Abs 3 BAO bis zum nächsten Werktag. Dazwischen `offen`.
* **Verfahrensanordnung nach Abschluss des Verfahrens:** Lesart 1: Was der VwGH zur Akteneinsicht sagt (Ro 2023/16/0010), gilt für jede Anordnung, weil keine abschließende Entscheidung mehr kommt. Lesart 2: § 152 Abs 1 Satz 2 lässt sie nur mit der Beschwerde gegen diese Entscheidung zu, danach nicht mehr. `offen`; nur bei der Akteneinsicht `sofort`.
* **Die Behörde entscheidet noch, die Verspätung war aber nicht überwiegend ihre Schuld:** Lesart 1: § 152 Abs 3 geht vor, das Verfahren ist einzustellen. Lesart 2: § 161 Abs 5 geht vor, die Beschwerde ist abzuweisen. `offen`.
* **Beschwerdefrist gegen Befehls- und Zwangsgewalt, Ende an einem freien Tag:** Gerechnet ist der nächste Werktag (§ 108 Abs 3 BAO über § 56 Abs 2), weil es dieselbe Rechtsmittelfrist ist wie gegen Erkenntnisse (§ 150 Abs 2).
* **Aufschub bei Haft nach § 142 und bei Befehls- und Zwangsgewalt:** § 151 Abs 2 nimmt die Haft nur von der Wirkung kraft Gesetzes aus, und § 152 Abs 2 kennt den Antrag nur bei Bescheiden: `nichtGeregelt`.

## Zeitlicher Bereich

* Alle Funktionen gelten für Beschwerden seit 1. Jänner 2014. Davor unterschied das Gesetz Berufung und Beschwerde; eine Säumnisbeschwerde gab es nicht (`nein`). Die Frist gegen Befehls- und Zwangsgewalt ist davor `none`. § 156 Abs 5 (Bescheide des Bundesministeriums) gilt seit 12. August 2014.

## Nicht modelliert

* Ob ein Rechtsmittel für unzulässig erklärt ist (Eingabe; abgesondert unzulässig etwa § 79 Abs 4 und § 152 Abs 2 Satz 3, ganz unzulässig etwa § 124 Abs 1, § 127 Abs 7, § 166 Abs 2), Zahl der Ausfertigungen (§ 153 Abs 2), Inhalt des Vorlageberichts und Zustellungen (§ 156 Abs 3), Bescheide des Bundesministeriums (§ 156 Abs 5).
* Wo die Beschwerde gegen Befehls- und Zwangsgewalt einzubringen ist (§ 150 Abs 3 Satz 3: „auch bei der Finanzstrafbehörde“, in deren Bereich der Akt gesetzt wurde); für Erkenntnisse und Bescheide `Erkenntnis.stelleRichtig`.
* Wer über den Antrag auf Aufschub entscheidet, wenn der Vorsitzende den Bescheid erlassen hat (er selbst), und dass die Verweigerung nicht abgesondert anfechtbar ist (§ 152 Abs 2 letzter Satz).
* Die Prüfung durch das Bundesfinanzgericht (§ 156 Abs 4): Es geht nach denselben Regeln vor, also nach `erledigung`.
* Form der Zurücknahme und die Zurücknahme nur eines Teils (§ 155 Satz 1 und 3).
* Ob ein Gesetz jemandem die Beschwerde eigens einräumt (Eingabe). Das Nähere zu Durchsuchung, Beschlagnahme, Auskünften und Haft steht dort (`Durchsuchung`, `Beschlagnahme`, `Auskunft`, `Untersuchungshaft`).
* Wie lange die Frist zur Nachholung verlängert werden kann: Das Gesetz nennt keine Dauer.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 150 bis 156 FinStrG (Beschwerde: Berechtigung, eigene Beschwerderechte nach §§ 93 und 99, aufschiebende Wirkung, Säumnis, Inhalt, Verzicht, Zurücknahme, Mängel), VwGH Ro 2023/16/0010, Ra 2026/16/0048, Ra 2023/16/0075, VfGH B1552/92 | `einstellung_nur_amtsbeauftragter`, `finstrg_sonderbeschwerde_beispiele`, `finstrg_beschwerdeaufschub_beispiele`, `finstrg_saeumnis_beispiele`, `finstrg_erledigung_beispiele`

namespace AustrianLawLean.FinStrG.Beschwerde

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebungBao)
open Geltung (seit)

/-! ## Frist gegen Befehls- und Zwangsgewalt (§ 150 Abs 2) -/

/-- § 150 Abs 2: Letzter Tag der Beschwerde gegen unmittelbare Befehls- und Zwangsgewalt. `wegfall`: Tag, an dem eine Behinderung durch den Akt selbst endete (etwa eine Festhaltung). `none` vor 1. Jänner 2014. -/
def massnahmenfristEnde (k : AVG.Fristen.Kalender) (kenntnis : Datum) (wegfall : Option Datum) : Option Datum :=
  let beginn := wegfall.getD kenntnis
  if !seit .bundesfinanzgericht2014 beginn then none else some (Datum.ofTag (BAO.Fristen.fristEnde k (.monate 1) beginn))

/-- Beispiele: Durchsuchung am 16. November 2026; war der Betroffene bis 23. November festgehalten, zählt dieser Tag. Durchsuchung am 26. November: Der 26. Dezember ist ein Samstag und Feiertag, die Frist läuft bis Montag, 28. Dezember. -/
theorem finstrg_massnahmenfrist_beispiele :
    massnahmenfristEnde AVG.Fristen.kalender2026 ⟨2026, 11, 16⟩ none = some ⟨2026, 12, 16⟩ ∧ massnahmenfristEnde AVG.Fristen.kalender2026 ⟨2026, 11, 16⟩ (some ⟨2026, 11, 23⟩) = some ⟨2026, 12, 23⟩ ∧ massnahmenfristEnde AVG.Fristen.kalender2026 ⟨2026, 11, 26⟩ none = some ⟨2026, 12, 28⟩ ∧
    massnahmenfristEnde AVG.Fristen.kalender2026 ⟨2013, 12, 31⟩ none = none ∧ massnahmenfristEnde AVG.Fristen.kalender2026 ⟨2014, 1, 1⟩ none = some ⟨2014, 2, 3⟩ := by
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

/-- Was das Gesetz über ein Rechtsmittel gegen den Akt ausdrücklich sagt. -/
inductive Sonderregel where
  | keine
  /-- Nur ein abgesondertes Rechtsmittel ist ausgeschlossen, etwa nach § 152 Abs 2 Satz 3 gegen die Verweigerung der aufschiebenden Wirkung. -/
  | abgesondertUnzulaessig
  /-- Jedes Rechtsmittel ist ausgeschlossen, etwa gegen die Einstellung nach § 124 Abs 1 oder die Ordnungsstrafe des Senatsvorsitzenden nach § 127 Abs 7. -/
  | ganzUnzulaessig
  /-- Ein Rechtsmittel ist eigens zugelassen, etwa gegen die Anordnung einer Auskunft nach § 99 Abs 3a. -/
  | zulaessig
  deriving DecidableEq, Repr

/-- Was sonst angefochten wird. -/
inductive Akt where
  /-- Ein Bescheid, der kein Erkenntnis ist. -/
  | bescheid (r : Sonderregel)
  | befehlsgewalt (r : Sonderregel)
  /-- Eine das Verfahren betreffende Anordnung. -/
  | verfahrensanordnung (r : Sonderregel)
  /-- Die Verweigerung der Akteneinsicht (§ 79 Abs 4: „ein abgesondertes Rechtsmittel nicht zulässig“). -/
  | akteneinsichtVerweigert
  deriving DecidableEq, Repr

/-- Ob und wann der Akt angefochten werden kann. -/
inductive Anfechtbarkeit where
  | sofort
  /-- Erst mit der Beschwerde gegen die abschließende Entscheidung. -/
  | mitEndentscheidung
  | unzulaessig
  | offen
  deriving DecidableEq, Repr

/-- § 152 Abs 1 Satz 1 und 2 mit VwGH Ro 2023/16/0010: Ist der Akt anfechtbar? `abgeschlossen`: Das Strafverfahren ist beendet, eine abschließende Entscheidung kommt nicht mehr. -/
def anfechtbar (a : Akt) (abgeschlossen : Bool) : Anfechtbarkeit :=
  match a with
  | .akteneinsichtVerweigert => if abgeschlossen then .sofort else .mitEndentscheidung
  | .bescheid .ganzUnzulaessig | .befehlsgewalt .ganzUnzulaessig | .verfahrensanordnung .ganzUnzulaessig => .unzulaessig
  | .bescheid .zulaessig | .befehlsgewalt .zulaessig | .verfahrensanordnung .zulaessig | .bescheid .keine | .befehlsgewalt .keine => .sofort
  | .verfahrensanordnung .keine | .bescheid .abgesondertUnzulaessig | .befehlsgewalt .abgesondertUnzulaessig | .verfahrensanordnung .abgesondertUnzulaessig => if abgeschlossen then .offen else .mitEndentscheidung

/-- Ausgewiesen (alle Akte und Sonderregeln). -/
theorem finstrg_anfechtbar_beispiele :
    let regeln : List Sonderregel := [.keine, .abgesondertUnzulaessig, .ganzUnzulaessig, .zulaessig]
    regeln.map (fun r => anfechtbar (.bescheid r) false) = [.sofort, .mitEndentscheidung, .unzulaessig, .sofort] ∧ regeln.map (fun r => anfechtbar (.befehlsgewalt r) false) = [.sofort, .mitEndentscheidung, .unzulaessig, .sofort] ∧ regeln.map (fun r => anfechtbar (.verfahrensanordnung r) false) = [.mitEndentscheidung, .mitEndentscheidung, .unzulaessig, .sofort] ∧
    regeln.map (fun r => anfechtbar (.bescheid r) true) = [.sofort, .offen, .unzulaessig, .sofort] ∧ regeln.map (fun r => anfechtbar (.befehlsgewalt r) true) = [.sofort, .offen, .unzulaessig, .sofort] ∧ regeln.map (fun r => anfechtbar (.verfahrensanordnung r) true) = [.offen, .offen, .unzulaessig, .sofort] ∧
    anfechtbar .akteneinsichtVerweigert false = .mitEndentscheidung ∧ anfechtbar .akteneinsichtVerweigert true = .sofort := by
  decide

/-- Wer was nach § 152 anfechten will. Bei Befehls- und Zwangsgewalt gibt es keinen Adressaten; dort zählt nur, ob jemand behauptet, verletzt zu sein, auch als Beschuldigter. -/
inductive Anfechtungsfall where
  /-- Der Bescheid ist an ihn ergangen. -/
  | bescheidAdressat
  /-- Der Beschuldigte; der Bescheid ist an jemand anderen ergangen. -/
  | bescheidBeschuldigter
  /-- Der Amtsbeauftragte. `vomSenat`: Der Bescheid stammt von einem Spruchsenat oder dessen Vorsitzendem. -/
  | bescheidAmtsbeauftragter (vomSenat : Bool)
  /-- Wer weder Adressat noch Beschuldigter noch Amtsbeauftragter ist. -/
  | bescheidAnderer
  /-- `behauptetVerletzung`: Er behauptet, dadurch in seinen Rechten verletzt worden zu sein. -/
  | befehlsgewalt (behauptetVerletzung : Bool)
  deriving DecidableEq, Repr

/-- § 152 Abs 1 Satz 3: Darf er Beschwerde erheben? `eigens`: Ein Gesetz räumt ihm die Beschwerde gegen diesen Akt eigens ein, etwa § 93 Abs 7 dem im Hausrecht Betroffenen, § 99 Abs 3a dem Beschuldigten und jedem Betroffenen, § 99 Abs 6 dem Beschuldigten und den Verfügungsberechtigten; das geht vor. Ohne ein solches Recht sind andere als die Genannten nicht berechtigt (VwGH Ra 2026/16/0048). Gegen einen Beschlagnahmebescheid gilt `Beschlagnahme.darfBeschlagnahmeAnfechten`; der Eigentümer ist hier mit `eigens` einzusetzen. -/
def darfAktAnfechten (eigens : Bool) (f : Anfechtungsfall) : Wertung :=
  if eigens then .ja
  else match f with
    | .bescheidAdressat => .ja
    | .bescheidBeschuldigter => .offen
    | .bescheidAmtsbeauftragter vomSenat => Wertung.ofBool vomSenat
    | .bescheidAnderer => .nein
    | .befehlsgewalt behauptetVerletzung => Wertung.ofBool behauptetVerletzung

/-- Ausgewiesen (alle Fälle ohne eigenes Recht). -/
theorem finstrg_akt_anfechten_beispiele :
    darfAktAnfechten false .bescheidAdressat = .ja ∧ darfAktAnfechten false .bescheidBeschuldigter = .offen ∧ darfAktAnfechten false (.bescheidAmtsbeauftragter true) = .ja ∧ darfAktAnfechten false (.bescheidAmtsbeauftragter false) = .nein ∧ darfAktAnfechten false .bescheidAnderer = .nein ∧ darfAktAnfechten false (.befehlsgewalt true) = .ja ∧ darfAktAnfechten false (.befehlsgewalt false) = .nein := by
  decide

/-- **Befund** und Beispiele zu den eigenen Beschwerderechten: Wer im Hausrecht betroffen ist (§ 93 Abs 7, gegen Anordnung und Durchführung), Beschuldigter und Betroffener einer Abfrage nach § 99 Abs 3a, Beschuldigter und Verfügungsberechtigter nach § 99 Abs 6, Eigentümer einer beschlagnahmten Sache. Die Ergebnisse stimmen mit `Auskunft` und `Beschlagnahme` überein. -/
theorem finstrg_sonderbeschwerde_beispiele :
    let d := Auskunft.darfBeschwerde ⟨2026, 12, 23⟩
    darfAktAnfechten true .bescheidAnderer = .ja ∧ darfAktAnfechten true (.befehlsgewalt false) = .ja ∧
    d .ipAdresse .beschuldigter = some (darfAktAnfechten true .bescheidBeschuldigter) ∧ d .ipAdresse .betroffener = some (darfAktAnfechten true .bescheidAnderer) ∧ d .bank .beschuldigter = some (darfAktAnfechten true .bescheidBeschuldigter) ∧ d .bank .betroffener = some (darfAktAnfechten true .bescheidAnderer) ∧
    Wertung.ofBool (Beschlagnahme.darfBeschlagnahmeAnfechten .eigentuemer) = darfAktAnfechten true .bescheidAnderer ∧ Wertung.ofBool (Beschlagnahme.darfBeschlagnahmeAnfechten .nutzungsberechtigter) = darfAktAnfechten false .bescheidAnderer := by
  decide +kernel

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
  /-- Kein Aufschub: Der Antrag oder eine Voraussetzung des § 152 Abs 2 fehlt. -/
  | keiner
  /-- Kein Aufschub kraft Gesetzes; einen Antrag darauf regeln § 151 Abs 2 und § 152 Abs 2 für diesen Fall nicht. -/
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- § 152 Abs 2 Satz 2, ebenso § 165 Abs 5 und § 166 Abs 2: Ist der Vollzug auszusetzen? `schaden`: Er würde einen nicht wieder gutzumachenden Schaden bewirken; `oeffentlich`: Öffentliche Rücksichten gebieten die sofortige Vollziehung. -/
def auszusetzen (schaden oeffentlich : Wertung) : Wertung := Wertung.und schaden (Wertung.nicht oeffentlich)

/-- § 151 Abs 2, § 152 Abs 2: Schiebt die rechtzeitige Beschwerde auf? `beantragt`: Der Beschwerdeführer hat die aufschiebende Wirkung beantragt. -/
def aufschub (g : Vollzugsgegenstand) (beantragt : Bool) (schaden oeffentlich : Wertung) : Aufschub :=
  match g with
  | .erkenntnis => .kraftGesetzes
  | .haftNachErkenntnis | .befehlsgewalt => .nichtGeregelt
  | .bescheid =>
    if !beantragt then .keiner
    else match auszusetzen schaden oeffentlich with
      | .ja => .zuzuerkennen
      | .nein => .keiner
      | .offen => .offen

/-- Beispiele zu jedem Gegenstand und jeder Voraussetzung. -/
theorem finstrg_beschwerdeaufschub_beispiele :
    aufschub .erkenntnis false .nein .ja = .kraftGesetzes ∧ aufschub .haftNachErkenntnis true .ja .nein = .nichtGeregelt ∧ aufschub .bescheid true .ja .nein = .zuzuerkennen ∧ aufschub .bescheid false .ja .nein = .keiner ∧ aufschub .bescheid true .nein .nein = .keiner ∧ aufschub .bescheid true .ja .ja = .keiner ∧ aufschub .bescheid true .offen .nein = .offen ∧ aufschub .bescheid true .ja .offen = .offen ∧
    aufschub .befehlsgewalt true .ja .nein = .nichtGeregelt := by
  decide

/-! ## Säumnisbeschwerde (§ 152 Abs 3, § 161 Abs 5) -/

/-- § 152 Abs 3: Ist die Säumnisbeschwerde am Tag `heute` zulässig? `vorgesehen`: Das Finanzstrafgesetz sieht den Antrag im verwaltungsbehördlichen Verfahren vor; `eingelangt`: Tag, an dem er bei der zuständigen Behörde einlangte; über ihn ist nicht entschieden. Vor 1. Jänner 2014 `nein`, weil es diese Beschwerde nicht gab. -/
def saeumnisbeschwerde (k : AVG.Fristen.Kalender) (vorgesehen : Bool) (eingelangt heute : Datum) : Wertung :=
  if !vorgesehen || !seit .bundesfinanzgericht2014 heute || Datum.le heute (Datum.plusMonate eingelangt 6) then .nein
  else if decide (BAO.Fristen.fristEnde k (.monate 6) eingelangt < heute.toTag) then .ja else .offen

/-- § 152 Abs 3 Satz 3: Darf das Bundesfinanzgericht der Behörde eine Frist bis zum Tag `ende` setzen? Enden die drei Monate an einem freien Tag, ist ein Tag bis zum nächsten Werktag `offen` (zwei Lesarten im Kopf). Vor 1. Jänner 2014 `nein`. -/
def nachholfristErlaubt (auftrag ende : Datum) : Wertung := if !seit .bundesfinanzgericht2014 auftrag then .nein else rechtzeitigMitOderOhneVerschiebungBao (Datum.plusMonate auftrag 3) ende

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

/-- § 152 Abs 3 Satz 5, § 161 Abs 5: Ende des Säumnisverfahrens nach Ablauf der gesetzten Frist. `nachgeholt`: Die Behörde wurde in der Frist tätig; `verschulden`: Die Verspätung beruht auf ihrem überwiegenden Verschulden. Hat sie nachgeholt und trifft sie kein überwiegendes Verschulden, ist nach § 152 Abs 3 einzustellen, nach § 161 Abs 5 abzuweisen: `offen`. -/
def saeumnisende (nachgeholt : Bool) (verschulden : Wertung) : Saeumnisende :=
  match nachgeholt, verschulden with
  | true, .ja => .einstellung
  | false, .ja => .gerichtEntscheidet
  | false, .nein => .abweisung
  | _, _ => .offen

/-- Beispiele: Antrag am 23. Februar 2026 eingelangt; die sechs Monate enden am Sonntag, 23. August. Auftrag am 26. September: Die drei Monate enden am Samstag, 26. Dezember. -/
theorem finstrg_saeumnis_beispiele :
    let k := AVG.Fristen.kalender2026
    let s := saeumnisbeschwerde k true ⟨2026, 2, 23⟩
    s ⟨2026, 8, 23⟩ = .nein ∧ s ⟨2026, 8, 24⟩ = .offen ∧ s ⟨2026, 8, 25⟩ = .ja ∧ saeumnisbeschwerde k false ⟨2026, 2, 23⟩ ⟨2026, 12, 23⟩ = .nein ∧ saeumnisbeschwerde k true ⟨2026, 3, 2⟩ ⟨2026, 9, 2⟩ = .nein ∧ saeumnisbeschwerde k true ⟨2026, 3, 2⟩ ⟨2026, 9, 3⟩ = .ja ∧
    saeumnisbeschwerde k true ⟨2013, 1, 7⟩ ⟨2013, 12, 31⟩ = .nein ∧ saeumnisbeschwerde k true ⟨2013, 1, 7⟩ ⟨2014, 1, 1⟩ = .ja ∧
    nachholfristErlaubt ⟨2026, 9, 9⟩ ⟨2026, 12, 9⟩ = .ja ∧ nachholfristErlaubt ⟨2026, 9, 9⟩ ⟨2026, 12, 10⟩ = .nein ∧ nachholfristErlaubt ⟨2026, 9, 26⟩ ⟨2026, 12, 26⟩ = .ja ∧ nachholfristErlaubt ⟨2026, 9, 26⟩ ⟨2026, 12, 28⟩ = .offen ∧ nachholfristErlaubt ⟨2026, 9, 26⟩ ⟨2026, 12, 29⟩ = .nein ∧ nachholfristErlaubt ⟨2013, 12, 31⟩ ⟨2014, 1, 31⟩ = .nein ∧ nachholfristErlaubt ⟨2014, 1, 1⟩ ⟨2014, 4, 1⟩ = .ja ∧ verlaengerungErlaubt false .ja = .ja ∧ verlaengerungErlaubt true .ja = .nein ∧ verlaengerungErlaubt false .nein = .nein ∧ verlaengerungErlaubt false .offen = .offen ∧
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

/-- § 154: Ist die Beschwerde durch Verzicht verloren? `nachBekanntgabe`: Der Verzicht wurde nach Verkündung oder Zustellung ausdrücklich erklärt. Formgerecht ist er, wenn er „der Behörde, die das Erkenntnis (den Bescheid) erlassen hat, schriftlich“ bekanntgegeben oder „zu Protokoll“ erklärt wurde (Satz 2). -/
def beschwerdeVerzichtet (k : AVG.Fristen.Kalender) (v : Strafverfuegung.Verzicht) (nachBekanntgabe : Bool) : Wertung :=
  let bindet := Strafverfuegung.verzichtBindet k v
  if nachBekanntgabe || bindet = .nein then bindet else .offen

/-- Beispiele: Verzicht im Saal am 9. Dezember 2026 ohne Vertreter, Widerruf bis 14. Dezember. -/
theorem finstrg_beschwerdeverzicht_beispiele :
    let k := AVG.Fristen.kalender2026
    let v : Strafverfuegung.Verzicht := ⟨true, false, ⟨2026, 12, 9⟩, none⟩
    beschwerdeVerzichtet k v true = .ja ∧ beschwerdeVerzichtet k v false = .offen ∧ beschwerdeVerzichtet k { v with formgerecht := false } true = .nein ∧ beschwerdeVerzichtet k { v with formgerecht := false } false = .nein ∧ beschwerdeVerzichtet k { v with widerruf := some ⟨2026, 12, 14⟩ } true = .nein ∧ beschwerdeVerzichtet k { v with widerruf := some ⟨2026, 12, 15⟩ } true = .ja ∧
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
