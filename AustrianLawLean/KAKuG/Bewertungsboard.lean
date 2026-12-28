import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.Grundlagen.Wertung

/-!
# Bewertungsboard für teure Medikamente im Spital (§§ 62d bis 62i KAKuG)

Fassung: RIS, Krankenanstalten- und Kuranstaltengesetz (Gesetzesnummer `10010285`), geltende Fassung am 28. Dezember 2026. § 62d (`NOR40258585`), § 62e (`NOR40258586`), § 62f (`NOR40258587`), § 62g (`NOR40258588`), § 62h (`NOR40258589`), § 62i (`NOR40258590`).

* **Aufgabe:** Das Board beim Gesundheitsministerium empfiehlt, ob und wie Spitäler bestimmte teure und spezialisierte Medikamente einsetzen sollen. Es wählt sie selbst aus. Die Empfehlung soll grundsätzlich vor der Anwendung kommen. Was bis dahin gilt, regelt die Geschäftsordnung.
* **Wirkung:** Eine Empfehlung ist ein Gutachten zum Stand der Wissenschaft. Die Arzneimittelkommission des Spitals muss sie bei ihrer Arbeit anwenden (§ 19a Abs 3). Im Einzelfall darf das Spital von seiner Arzneimittelliste abweichen, wenn es medizinisch notwendig ist (Grundsatz in § 19a Abs 5, maßgeblich ist das Gesetz des Landes).
* **Stimmen:** Von 25 Mitgliedern stimmen höchstens 24 ab. Die Patientenanwaltschaft berät nur. Geht es um ein Medikament nur für das Spital, berät auch die Sozialversicherung nur.
* **Zeit:** Die Empfehlung ist binnen fünf Monaten fällig, eine Verlängerung ist möglich. Spätestens nach fünf Jahren muss das Board sie überprüfen.
* **Bundesrecht:** Diese Regeln gelten unmittelbar in ganz Österreich.
* **Seit wann:** §§ 62d bis 62i gelten seit 1. Jänner 2024.

Wann ein Spital ein Medikament außerhalb seiner Liste verwenden darf, steht in `KAKuG/Arzneimittel.lean`.

## Rechtsprechung

Gesucht am 28. Dezember 2026: Rechtssätze von VwGH, OGH und VfGH zu `KAKuG §62d` bis `§62i`, dazu das Wort „Bewertungsboard“ in den Entscheidungstexten von Justiz, VwGH, VfGH und BVwG. Es gab keinen Treffer.

## Zweifel

* **Mehrheit bei der Zuordnung:** § 62e verlangt die Mehrheit der Vertreter der Länder und die der Sozialversicherung. Das Modell zählt von allen neun, nicht nur von den anwesenden. Reicht es nur unter den anwesenden, ist das Ergebnis `offen`.
* **Verweis in § 62g:** Er nennt „§ 62f zweiter Satz“. Gemeint ist wohl der Satz über die beratende Funktion der Sozialversicherung in § 62f Abs 1.
* **Spezialisiert:** Das Gesetz zählt die Merkmale mit „insbesondere“ auf. Fehlen sie, ist das Ergebnis `offen`.
* **Fünf Jahre:** Das Modell rechnet ab der Empfehlung. Ausdrücklich nennt § 62e Abs 8 keinen Beginn.
* **Ende am Wochenende:** Ob sich die fünf Monate und die fünf Jahre verlängern, wenn sie an einem Samstag, Sonntag oder Feiertag enden, sagt das Gesetz nicht. Die Tage dazwischen sind `offen`.
* **Zeiten vor 2024:** Das Board gibt es erst seit 1. Jänner 2024. Liegt der Beginn davor, ist das Ergebnis `offen`.

## Nicht modelliert

* @nicht-modelliert 10010285/p62d/t1/satz1: Auftrag an das Ministerium, das Board einzurichten.
* @nicht-modelliert 10010285/p62d/t1/satz2: Kosten trägt der Bund, Verweis auf § 59f.
* @nicht-modelliert 10010285/p62e/abs1/satz1: Aufgabe des Boards. Die Empfehlung soll „grundsätzlich vor deren Anwendung“ kommen, ein Verbot bis dahin steht dort nicht.
* @nicht-modelliert 10010285/p62e/abs1/satz2: Empfehlungen sind Gutachten, reine Einordnung ohne weitere Merkmale.
* @nicht-modelliert 10010285/p62e/abs2/satz2: Einleitung der Kriterien.
* @nicht-modelliert 10010285/p62e/abs2/s1: Näheres regelt die Geschäftsordnung.
* @nicht-modelliert 10010285/p62e/abs3/satz1: Einleitung der Aufgaben.
* @nicht-modelliert 10010285/p62e/abs3/z1: Auswahl der Medikamente nach Abs 2, reine Aufgabe.
* @nicht-modelliert 10010285/p62e/abs3/z2/satz1: Zuordnung zum Spital oder zur Nahtstelle, reine Aufgabe.
* @nicht-modelliert 10010285/p62e/abs3/z2/satz2: Vorschlag von Ländern und Dachverband.
* @nicht-modelliert 10010285/p62e/abs3/z2/satz4: Bei Uneinigkeit ist in der nächsten Sitzung eine Einigung zu finden, ohne Folge für den Fall, dass sie ausbleibt.
* @nicht-modelliert 10010285/p62e/abs4/satz1: Einleitung zum Inhalt der Empfehlung.
* @nicht-modelliert 10010285/p62e/abs4/z1: Zusatznutzen und Wirtschaftlichkeit, fachliche Beurteilung.
* @nicht-modelliert 10010285/p62e/abs4/z2: Anwendung oder Nicht-Anwendung, nur Inhalt der Empfehlung.
* @nicht-modelliert 10010285/p62e/abs4/z3: Kriterien für die Anwendung, fachliche Beurteilung.
* @nicht-modelliert 10010285/p62e/abs4/z4/satz1: Begleitmaßnahmen, die das Board verlangen kann.
* @nicht-modelliert 10010285/p62e/abs4/z4/satz2: Einleitung der Beispiele.
* @nicht-modelliert 10010285/p62e/abs4/z4/lita: Krankheitsregister, nur Beispiel.
* @nicht-modelliert 10010285/p62e/abs4/z4/litb: Kontrolle, ob Empfehlungen angewendet werden, nur Beispiel.
* @nicht-modelliert 10010285/p62e/abs4/z4/litc: Kontrolle der Wirksamkeit und Sicherheit, nur Beispiel.
* @nicht-modelliert 10010285/p62e/abs4/s1: Zugang des Boards zu Daten aus dem Register.
* @nicht-modelliert 10010285/p62e/abs5: Veröffentlichung im Umfang, den das Board selbst festlegt.
* @nicht-modelliert 10010285/p62e/abs6/satz1: Das Unternehmen muss die nötigen Informationen liefern, Pflicht ohne Folge.
* @nicht-modelliert 10010285/p62e/abs6/satz2: Einleitung der Beispiele.
* @nicht-modelliert 10010285/p62e/abs6/z1: Studien und Zahlen zu Erkrankungen, nur Beispiel.
* @nicht-modelliert 10010285/p62e/abs6/z2: Preise und Analysen zur Wirtschaftlichkeit, nur Beispiel.
* @nicht-modelliert 10010285/p62e/abs6/s1: Stellungnahme des Unternehmens in „angemessener Frist“, ohne Zahl.
* @nicht-modelliert 10010285/p62e/abs7: Länder und Sozialversicherung liefern Informationen, nur unter Behörden.
* @nicht-modelliert 10010285/p62e/abs8/satz2: Bei der Überprüfung ist neu über den Preis zu verhandeln, Pflicht ohne Bedingung.
* @nicht-modelliert 10010285/p62e/abs8/satz3: Grundlagen der Überprüfung.
* @nicht-modelliert 10010285/p62f/abs1/satz1: Einleitung der Mitglieder.
* @nicht-modelliert 10010285/p62f/abs1/s1/satz1: Schluss der Aufzählung.
* @nicht-modelliert 10010285/p62f/abs1/s1/satz3: Beiziehung von Fachleuten, soweit nötig.
* @nicht-modelliert 10010285/p62f/abs1/s1/satz4: Den Vorsitz führt ein Mitglied aus der Wissenschaft.
* @nicht-modelliert 10010285/p62f/abs2/satz1: Weisungsfreiheit, ohne Bedingung.
* @nicht-modelliert 10010285/p62f/abs2/satz2: Ehrenamt, Entschädigung nur für den Vorsitz.
* @nicht-modelliert 10010285/p62f/abs2/satz3: Verschwiegenheit, ohne Ausnahme.
* @nicht-modelliert 10010285/p62f/abs3/satz1: Beziehungen zur Pharmaindustrie sind offenzulegen, Pflicht ohne Bedingung.
* @nicht-modelliert 10010285/p62f/abs4: Vertretung bei Abwesenheit.
* @nicht-modelliert 10010285/p62g/abs1: Geschäftsordnung mit Genehmigung.
* @nicht-modelliert 10010285/p62g/abs2/satz1: Einleitung zum Inhalt der Geschäftsordnung.
* @nicht-modelliert 10010285/p62g/abs2/z1/satz1: Einleitung der Vorgaben für Beschlüsse.
* @nicht-modelliert 10010285/p62g/abs2/z3: Umgang mit Medikamenten während der Bewertung, regelt erst die Geschäftsordnung.
* @nicht-modelliert 10010285/p62g/abs2/z4: Weitere Aufgaben der Geschäftsstelle.
* @nicht-modelliert 10010285/p62h/abs1/satz1: Einrichtung der Geschäftsstelle im Ministerium.
* @nicht-modelliert 10010285/p62h/abs1/satz2: Ihre Aufgaben regelt die Geschäftsordnung.
* @nicht-modelliert 10010285/p62h/abs2/satz1: Einleitung der Aufgaben.
* @nicht-modelliert 10010285/p62h/abs2/z1/satz1: Einleitung der Verwaltungsaufgaben.
* @nicht-modelliert 10010285/p62h/abs2/z1/lita: Organisation der Sitzungen.
* @nicht-modelliert 10010285/p62h/abs2/z1/litb: Monatliche Liste der Medikamente in Bewertung, Pflicht ohne Bedingung.
* @nicht-modelliert 10010285/p62h/abs2/z1/litc: Verbreitung der Empfehlungen.
* @nicht-modelliert 10010285/p62h/abs2/z1/litd: Koordination der fachlichen Aufgaben.
* @nicht-modelliert 10010285/p62h/abs2/z2/satz1: Einleitung der fachlichen Aufgaben.
* @nicht-modelliert 10010285/p62h/abs2/z2/lita: Liste nach Dringlichkeit.
* @nicht-modelliert 10010285/p62h/abs2/z2/litb: Bewertung von Gesundheitstechnologien, fachliche Arbeit.
* @nicht-modelliert 10010285/p62h/abs2/z2/litc: Vorschlag zum Umfang der Bewertung.
* @nicht-modelliert 10010285/p62h/abs2/z2/litd: Vorschlag von Kriterien für die Anwendung.
* @nicht-modelliert 10010285/p62h/abs2/z2/lite: Unterstützung der Preisverhandlung.
* @nicht-modelliert 10010285/p62h/abs3: Information von Sozialversicherung und Ländern.
* @nicht-modelliert 10010285/p62i/t1/satz1: Einrichtung des Verhandlungsteams.
* @nicht-modelliert 10010285/p62i/t1/satz2: Es besteht aus Vertretern von Sozialversicherung und Ländern.
* @nicht-modelliert 10010285/p62i/t1/satz4: Beiziehung von Fachleuten bei Bedarf.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 62d bis 62i KAKuG: Bewertungsboard für teure Medikamente, wer abstimmt, welche Medikamente es prüft, fünf Monate für die Empfehlung | `welche_medikamente_das_board_prueft`, `wer_im_board_abstimmt`, `empfehlung_in_fuenf_monaten`

namespace AustrianLawLean.KAKuG.Bewertungsboard

open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-! ## Welche Medikamente (§ 62e Abs 2) -/

/-- § 62e Abs 2 Z 1: Ist das Medikament hochpreisig? Ein Kriterium genügt. `preis`: nach dem Fabriksabgabepreis. `therapie`: nach den Kosten je Patient im Monat oder Jahr. `volumen`: nach den Kosten für alle Patienten im Jahr.
    * @key 10010285/p62e/abs2/z1/satz1
    * @key 10010285/p62e/abs2/z1/lita
    * @key 10010285/p62e/abs2/z1/litb
    * @key 10010285/p62e/abs2/z1/litc -/
def hochpreisig (preis therapie volumen : Wertung) : Wertung := oder preis (oder therapie volumen)

/-- § 62e Abs 2 Z 2: Ist es spezialisiert? `kontrollen`: Regelmäßige Kontrollen in Fachabteilungen oder festgelegten Zentren sind nötig. `selten`: Es ist für seltene Krankheiten zugelassen oder angezeigt. `diagnostik`: Diagnose, Indikation und erste Verordnung brauchen eine Fachabteilung im Spital. `handhabung`: Verabreichung oder Handhabung ist nach der Fachinformation besonders.
    * @key 10010285/p62e/abs2/z2/satz1
    * @key 10010285/p62e/abs2/z2/lita
    * @key 10010285/p62e/abs2/z2/litb
    * @key 10010285/p62e/abs2/z2/litc -/
def spezialisiert (kontrollen selten diagnostik handhabung : Wertung) : Wertung :=
  if und kontrollen (oder selten (oder diagnostik handhabung)) = .ja then .ja else .offen

/-- Wie das Medikament zum Board kommt. -/
inductive Herkunft where
  /-- Es wurde EU-weit gemeinsam klinisch bewertet (Art 7 Verordnung (EU) 2021/2282). -/
  | euBewertung
  /-- Gefunden durch Beobachtung neuer Medikamente oder gemeldet von einem Kostenträger. `ausgewaehlt`: Das Board hat es ausgewählt. -/
  | gefundenOderGemeldet (ausgewaehlt : Bool)
  | andere
  deriving DecidableEq, Repr

/-- § 62e Abs 2 Satz 1: Fällt dieses Medikament in den Wirkungsbereich des Boards? Welche davon es prüft, wählt es aus (Abs 3 Z 1).
    * @key 10010285/p62e/abs2/satz1 -/
def zustaendig (h : Herkunft) (hoch spez : Wertung) : Wertung :=
  und (ofBool (h == .euBewertung || h == .gefundenOderGemeldet true)) (und hoch spez)

/-- **Welche Medikamente das Board prüfen kann:** nur solche, die teuer und spezialisiert sind. Außerdem müssen sie EU-weit bewertet oder gefunden, gemeldet und vom Board ausgewählt sein. Welche es davon tatsächlich prüft, wählt es aus. -/
theorem welche_medikamente_das_board_prueft :
    [Herkunft.euBewertung, .gefundenOderGemeldet true].all (fun h => zustaendig h .ja .ja == .ja && zustaendig h .nein .ja == .nein && zustaendig h .ja .nein == .nein) = true ∧ [Herkunft.gefundenOderGemeldet false, .andere].all (fun h => zustaendig h .ja .ja == .nein) = true ∧
    hochpreisig .ja .nein .nein = .ja ∧ hochpreisig .nein .ja .nein = .ja ∧ hochpreisig .nein .nein .ja = .ja ∧ hochpreisig .nein .nein .nein = .nein ∧
    spezialisiert .ja .ja .nein .nein = .ja ∧ spezialisiert .ja .nein .ja .nein = .ja ∧ spezialisiert .ja .nein .nein .ja = .ja ∧ spezialisiert .nein .ja .ja .ja = .offen ∧ spezialisiert .ja .nein .nein .nein = .offen := by decide

/-! ## Abstimmungen (§§ 62e Abs 3, 62f, 62g, 62i) -/

/-- Wo das Medikament eingesetzt wird. -/
inductive Bereich where
  /-- Nur im Spital. -/
  | spital
  /-- Im Spital und außerhalb. -/
  | nahtstelle
  deriving DecidableEq, Repr

/-- Wer Mitglieder in das Board entsendet. -/
inductive Gruppe where
  | ministerium
  /-- Bundesamt für Sicherheit im Gesundheitswesen und Gesundheit Österreich GmbH. -/
  | bundesstellen
  | laender
  /-- ÖGK, BVAEB, SVS und Dachverband. -/
  | sozialversicherung
  | wissenschaft
  | patientenanwaltschaft
  deriving DecidableEq, Repr

/-- § 62f Abs 1: Zahl der Mitglieder je Gruppe. Aus der Sozialversicherung kommen dreimal zwei und drei vom Dachverband.
    * @key 10010285/p62f/abs1/z1
    * @key 10010285/p62f/abs1/z2
    * @key 10010285/p62f/abs1/z3
    * @key 10010285/p62f/abs1/z4
    * @key 10010285/p62f/abs1/z5 -/
def mitglieder : Gruppe → Nat
  | .ministerium => 1
  | .bundesstellen => 2
  | .laender => 9
  | .sozialversicherung => 3 * 2 + 3
  | .wissenschaft => 3
  | .patientenanwaltschaft => 1

/-- Worüber das Board abstimmt. -/
inductive Abstimmung where
  /-- Ob das Medikament nur ins Spital oder zur Nahtstelle gehört. -/
  | zuordnung
  | empfehlung (b : Bereich)
  deriving DecidableEq, Repr

/-- § 62e Abs 3 Z 2, § 62f Abs 1, § 62g Abs 2 Z 1: Darf diese Gruppe mitstimmen?
    * @key 10010285/p62f/abs1/z6
    * @key 10010285/p62f/abs1/s1/satz2
    * @key 10010285/p62g/abs2/z1/lita
    * @key 10010285/p62g/abs2/z1/litc -/
def stimmtMit (a : Abstimmung) (g : Gruppe) : Bool := match a, g with
  | _, .patientenanwaltschaft => false
  | .zuordnung, g => g == .laender || g == .sozialversicherung
  | .empfehlung .spital, .sozialversicherung => false
  | .empfehlung _, _ => true

/-- Zahl der Stimmen bei einer Abstimmung. -/
def stimmen (a : Abstimmung) : Nat :=
  (([Gruppe.ministerium, .bundesstellen, .laender, .sozialversicherung, .wissenschaft, .patientenanwaltschaft].filter (stimmtMit a)).map mitglieder).sum

/-- **Wer im Board abstimmt:** 24 Stimmen bei Medikamenten für Spital und Praxis, 15 bei Medikamenten nur für das Spital, 18 bei der Zuordnung. Mitglieder gibt es 25, die Patientenanwaltschaft hat nie eine Stimme. -/
theorem wer_im_board_abstimmt :
    stimmen (.empfehlung .nahtstelle) = 24 ∧ stimmen (.empfehlung .spital) = 15 ∧ stimmen .zuordnung = 18 ∧
    [Abstimmung.zuordnung, .empfehlung .spital, .empfehlung .nahtstelle].all (fun a => !stimmtMit a .patientenanwaltschaft) = true ∧ stimmtMit (.empfehlung .spital) .sozialversicherung = false ∧
    ([Gruppe.ministerium, .bundesstellen, .laender, .sozialversicherung, .wissenschaft, .patientenanwaltschaft].map mitglieder).sum = 25 := by decide

/-- § 62e Abs 3 Z 2 Satz 3: Ist die Zuordnung beschlossen? `laenderJa`, `svJa`: Stimmen dafür. `laenderDa`, `svDa`: anwesende Vertreter. Nötig ist die Mehrheit in beiden Gruppen. Bei unmöglichen Zahlen ist es `offen`, etwa bei mehr Stimmen als Anwesenden.
    * @key 10010285/p62e/abs3/z2/satz3 -/
def zuordnungBeschlossen (laenderJa laenderDa svJa svDa : Nat) : Wertung :=
  let mehrheit (g : Gruppe) (dafuer da : Nat) : Wertung :=
    if mitglieder g < 2 * dafuer then .ja else if da < 2 * dafuer then .offen else .nein
  if laenderDa < laenderJa || svDa < svJa || mitglieder .laender < laenderDa || mitglieder .sozialversicherung < svDa then .offen
  else und (mehrheit .laender laenderJa laenderDa) (mehrheit .sozialversicherung svJa svDa)

/-- **Zuordnung nur mit doppelter Mehrheit:** Fünf von neun Ländern reichen nicht, wenn die Sozialversicherung nur vier von neun Stimmen dafür hat. -/
theorem zuordnung_braucht_beide :
    zuordnungBeschlossen 5 9 5 9 = .ja ∧ zuordnungBeschlossen 5 9 4 9 = .nein ∧ zuordnungBeschlossen 4 9 5 9 = .nein ∧ zuordnungBeschlossen 5 9 4 7 = .offen ∧ zuordnungBeschlossen 4 8 5 9 = .nein ∧
    zuordnungBeschlossen 5 5 5 5 = .ja ∧ zuordnungBeschlossen 6 5 5 5 = .offen ∧ zuordnungBeschlossen 5 5 6 5 = .offen ∧ zuordnungBeschlossen 5 10 5 9 = .offen ∧ zuordnungBeschlossen 5 9 5 10 = .offen := by decide

/-- § 62g Abs 2 Z 1 lit b: Darf die Geschäftsordnung für Empfehlungen zur Nahtstelle so viele Stimmen verlangen? Länder und Sozialversicherung müssen gemeinsam jedenfalls eine Empfehlung beschließen können. `noetig`: Zahl der nötigen Stimmen. Reicht ihre Zahl aus, ist es trotzdem `offen`: Auch eine andere Hürde kann sie hindern, etwa eine nötige Zustimmung des Ministeriums.
    * @key 10010285/p62g/abs2/z1/litb -/
def stimmenzahlZulaessig (noetig : Nat) : Wertung := if mitglieder .laender + mitglieder .sozialversicherung < noetig then .nein else .offen

/-- **Länder und Sozialversicherung:** Mit ihren 18 von 24 Stimmen müssen sie Empfehlungen für die Nahtstelle gemeinsam beschließen können. Mehr als 18 Stimmen darf die Geschäftsordnung also nicht verlangen. -/
theorem laender_und_sozialversicherung_zusammen : stimmenzahlZulaessig 19 = .nein ∧ stimmenzahlZulaessig 18 = .offen ∧ stimmenzahlZulaessig 13 = .offen := by decide

/-- § 62f Abs 3 Satz 2 und 3: Darf ein Mitglied oder beigezogener Fachmann in dieser Sache mitwirken? `beziehungWecktZweifel`: Eine Beziehung zur Pharmaindustrie kann seine Unbefangenheit in Zweifel ziehen. `sonstBefangen`: Es gibt einen anderen Grund.
    * @key 10010285/p62f/abs3/satz2
    * @key 10010285/p62f/abs3/satz3 -/
def darfMitwirken (beziehungWecktZweifel sonstBefangen : Wertung) : Wertung := und beziehungWecktZweifel.nicht sonstBefangen.nicht

/-- **Nähe zur Pharmaindustrie:** Schon der Anschein der Befangenheit schließt die Mitwirkung in dieser Sache aus. -/
theorem naehe_zur_pharmaindustrie : darfMitwirken .nein .nein = .ja ∧ darfMitwirken .ja .nein = .nein ∧ darfMitwirken .nein .ja = .nein := by decide

/-- § 62i Satz 3: Wer führt bei der Preisverhandlung den Vorsitz?
    * @key 10010285/p62i/t1/satz3 -/
def vorsitzPreisverhandlung : Bereich → Gruppe
  | .spital => .laender
  | .nahtstelle => .sozialversicherung

/-- **Preisverhandlung:** Bei Medikamenten nur für das Spital führen die Länder den Vorsitz, sonst die Sozialversicherung. -/
theorem vorsitz_bei_der_preisverhandlung : vorsitzPreisverhandlung .spital = .laender ∧ vorsitzPreisverhandlung .nahtstelle = .sozialversicherung := by decide

/-! ## Zeit (§ 62e Abs 3 Z 3 und Abs 8) -/

/-- § 65b Abs 14: Seit diesem Tag gelten §§ 62d bis 62i. -/
def boardSeit : Datum := ⟨2024, 1, 1⟩

/-- § 62e Abs 3 Z 3, § 62g Abs 2 Z 2: Ist das Board mit der Empfehlung heute noch in der Zeit? `zuordnung`: Tag, an dem der Bereich festgelegt wurde. `verlaengert`: Die Zeit wurde verlängert, dann ist es nach fünf Monaten `offen`. `offen` ist es auch, wenn `heute` vor der Festlegung liegt oder die Festlegung vor 2024.
    * @key 10010285/p62e/abs3/z3
    * @key 10010285/p62g/abs2/z2 -/
def empfehlungInDerZeit (zuordnung heute : Datum) (verlaengert : Bool) : Wertung :=
  if !zuordnung.le heute || !boardSeit.le zuordnung then .offen
  else if verlaengert && !heute.le (zuordnung.plusMonate 5) then .offen
  else Grundlagen.MaterielleFrist.inFristVerschiebungOffen Grundlagen.Fristende.argKalender (zuordnung.plusMonate 5) heute

/-- § 62e Abs 8 Satz 1: Muss das Board die Empfehlung heute schon überprüft haben, hat es aber nicht? Liegt `heute` vor der Empfehlung oder die Empfehlung vor 2024, ist das Ergebnis `offen`.
    * @key 10010285/p62e/abs8/satz1 -/
def ueberpruefungUeberfaellig (empfehlung heute : Datum) (ueberprueft : Bool) : Wertung :=
  if !empfehlung.le heute || !boardSeit.le empfehlung then .offen
  else if ueberprueft then .nein
  else (Grundlagen.MaterielleFrist.inFristVerschiebungOffen Grundlagen.Fristende.argKalender (empfehlung.plusJahre 5) heute).nicht

/-- **Empfehlung in fünf Monaten:** Ist der Bereich am 11. Jänner 2027 festgelegt, hat das Board bis 11. Juni Zeit. Nach fünf Jahren muss es die Empfehlung überprüft haben. Endet die Zeit an einem Wochenende, ist der nächste Werktag `offen`. So ist es bei einer Festlegung am 5. Jänner 2027: Der 5. Juni ist ein Samstag, der 7. ein Montag. -/
theorem empfehlung_in_fuenf_monaten :
    empfehlungInDerZeit ⟨2027, 1, 11⟩ ⟨2027, 6, 11⟩ false = .ja ∧ empfehlungInDerZeit ⟨2027, 1, 11⟩ ⟨2027, 6, 12⟩ false = .nein ∧ empfehlungInDerZeit ⟨2027, 1, 11⟩ ⟨2027, 6, 12⟩ true = .offen ∧
    ueberpruefungUeberfaellig ⟨2025, 6, 2⟩ ⟨2030, 6, 2⟩ false = .nein ∧ ueberpruefungUeberfaellig ⟨2025, 6, 2⟩ ⟨2030, 6, 3⟩ false = .offen ∧ ueberpruefungUeberfaellig ⟨2025, 6, 2⟩ ⟨2030, 6, 4⟩ false = .ja ∧ ueberpruefungUeberfaellig ⟨2025, 6, 2⟩ ⟨2030, 6, 4⟩ true = .nein ∧
    empfehlungInDerZeit ⟨2027, 1, 5⟩ ⟨2027, 6, 5⟩ false = .ja ∧ empfehlungInDerZeit ⟨2027, 1, 5⟩ ⟨2027, 6, 7⟩ false = .offen ∧ empfehlungInDerZeit ⟨2027, 1, 5⟩ ⟨2027, 6, 8⟩ false = .nein ∧ empfehlungInDerZeit ⟨2027, 1, 11⟩ ⟨2027, 6, 11⟩ true = .ja ∧
    empfehlungInDerZeit ⟨2024, 1, 1⟩ ⟨2024, 1, 2⟩ false = .ja ∧ empfehlungInDerZeit ⟨2023, 12, 31⟩ ⟨2024, 1, 2⟩ false = .offen ∧ ueberpruefungUeberfaellig ⟨2024, 1, 1⟩ ⟨2024, 1, 2⟩ false = .nein ∧ ueberpruefungUeberfaellig ⟨2023, 12, 31⟩ ⟨2024, 1, 2⟩ false = .offen ∧
    empfehlungInDerZeit ⟨2027, 1, 11⟩ ⟨2027, 1, 11⟩ false = .ja ∧ empfehlungInDerZeit ⟨2027, 1, 11⟩ ⟨2027, 1, 10⟩ false = .offen ∧ ueberpruefungUeberfaellig ⟨2025, 6, 2⟩ ⟨2025, 6, 2⟩ false = .nein ∧ ueberpruefungUeberfaellig ⟨2025, 6, 2⟩ ⟨2025, 6, 1⟩ false = .offen := by decide

end AustrianLawLean.KAKuG.Bewertungsboard
