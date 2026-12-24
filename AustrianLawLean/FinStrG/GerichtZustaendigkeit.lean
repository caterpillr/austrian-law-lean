import AustrianLawLean.FinStrG.Geltung
import AustrianLawLean.StPO.SachlicheZustaendigkeit
import AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft

/-!
# Gerichtliches Finanzstrafverfahren: Zuständigkeit und Stellung der Finanzstrafbehörde (§§ 195 bis 200b FinStrG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 195 `NOR40234375`, § 196 `NOR40218788`, § 196a `NOR40224330`, § 197 `NOR40224331`, § 198 `NOR40224334`, § 199 `NOR40205296`, § 200 `NOR40144959`, § 200a `NOR40088732`, § 200b `NOR40264222`.
Früher: § 195 `NOR40088727` (2008 bis 24. Mai 2018), `NOR40202644` (25. Mai 2018 bis 28. Mai 2021); § 196 `NOR40088728` (2008 bis 2010), `NOR40123263` (2011 bis 2013), `NOR40144957` (1. Jänner bis 29. Dezember 2014), `NOR40166774` (30. Dezember 2014 bis 14. August 2018), `NOR40205295` (15. August 2018 bis 2020); § 199 `NOR40088730` (2008 bis 2013), `NOR40144958` (2013 bis 2018).

* **§ 195 Abs 1 und 3:** „Soweit im Folgenden nicht etwas Besonderes vorgeschrieben ist, gelten […] die Bestimmungen der Strafprozessordnung.“ Bei Zuständigkeit der Europäischen Staatsanwaltschaft gelten deren Verordnung und das EUStA-DG, gegen Verbände „die Bestimmungen des 3. Abschnittes des Verbandsverantwortlichkeitsgesetzes“.
* **§ 195 Abs 2:** Die Sonderregeln gelten auch für eine Tat, „die zugleich den Tatbestand eines Finanzvergehens und den einer gerichtlich strafbaren Handlung anderer Art erfüllt“.
* **§ 196 Abs 1 und 2:** Die Finanzstrafbehörden nehmen „an Stelle der Sicherheitsbehörden“ die Aufgaben der Kriminalpolizei wahr. „Nur wenn“ sie „nicht rechtzeitig einschreiten können“ oder die Tat auch eine andere gerichtlich strafbare Handlung ist, „haben auf Anordnung der Staatsanwaltschaft die Sicherheitsbehörden einzuschreiten“.
* **§ 196 Abs 4:** Der Behörde stehen auch „die in den §§ 99 Abs. 1 bis 4 und 120 Abs. 3 eingeräumten Befugnisse zu“, dem Zollamt Österreich dazu die Befugnisse „in den Zollvorschriften“; „§ 120 Abs. 4 gilt sinngemäß“.
* **§ 196a:** „Das Hauptverfahren […] obliegt dem Landesgericht als Schöffengericht.“
* **§ 197 Abs 1:** Örtlich zuständig ist die Staatsanwaltschaft, „in deren Sprengel der Beschuldigte seinen Wohnsitz gemäß § 1 Abs. 7 Meldegesetz 1991 hat oder zuletzt hatte“; danach der gewöhnliche Aufenthalt, dann der Ort, an dem das Vergehen „ausgeführt wurde oder ausgeführt werden sollte“, zuletzt der, an dem „die Tat entdeckt oder der Beschuldigte betreten wurde“.
* **§ 197 Abs 2 und 3:** Wer „zuerst“ Kenntnis erlangt, ermittelt, bis eine andere Zuständigkeit feststeht; „Im Übrigen ist § 25 Abs. 4, 5 und 7 StPO sinngemäß anzuwenden.“
* **§ 198:** Für das Gericht gilt dieselbe Reihenfolge, aber Wohnsitz und Aufenthalt „zum Zeitpunkt des Beginns des Strafverfahrens (§ 1 Abs. 2 StPO)“; hilft nichts davon, entscheidet der Sitz der Staatsanwaltschaft, „die Anklage einbringt“.
* **§ 199:** Der Beschuldigte kann „zur Unterstützung seines Verteidigers einen Steuerberater beiziehen“, der „gleich einem Verteidiger an mündlichen Verhandlungen teilnehmen“ kann. „Zu Anträgen und Willenserklärungen für den Vertretenen und zur Ausführung von Rechtsmitteln ist er nicht berechtigt.“ Haftungsbeteiligte sind auch Personen, „die für Wertersätze (§ 19) haften“.
* **§ 200 Abs 1:** Der Finanzstrafbehörde kommt „in dem nicht von ihr geführten Ermittlungsverfahren sowie im Haupt- und im Rechtsmittelverfahren“ „kraft Gesetzes die Stellung eines Privatbeteiligten zu“.
* **§ 200 Abs 2:** Dazu kann sie „im gleichen Umfang wie die Staatsanwaltschaft gerichtliche Entscheidungen bekämpfen und die Wiederaufnahme des Strafverfahrens verlangen“; ihre Nichtigkeitsbeschwerde „bedarf nicht der Unterschrift eines Verteidigers“; sie wird von Haftverhandlungen, Freilassung und Rechtsmittelverhandlungen verständigt, kann dort „das Wort ergreifen und Anträge stellen“; „Die Akteneinsicht (§ 68 StPO) darf nicht verweigert oder beschränkt werden.“
* **§ 200 Abs 3 und 4:** „Die Vermutung des Rücktrittes von der Verfolgung (§ 72 Abs. 2 und 3 StPO)“ gilt nicht für sie; ihre Rechte erstrecken sich auf andere Straftaten, die mit Finanzvergehen „in derselben Tat zusammentreffen“.
* **§ 200a:** Zustellung „grundsätzlich ohne Zustellnachweis“; Ladung zur Hauptverhandlung und Schriftstücke, „gegen die der Finanzstrafbehörde ein Rechtsmittel oder ein Rechtsbehelf zusteht“, mit Zustellnachweis „oder durch Telefax oder im elektronischen Rechtsverkehr“.
* **§ 200b:** „Die Finanzstrafbehörden unterliegen nicht der Berichtspflicht nach § 100 Abs. 3a StPO.“

## Rechtsprechung

Abfragen am 24. Dezember 2026 nach Norm (Justiz/VwGH/VfGH): § 195 (6/0/0), § 196 (0/0/0), § 196a (0/2/0), § 197 (1/15/4, alle zur Fassung bis 2007), § 198 (0/0/0), § 199 (2/0/0), § 200 (15/0/0), §§ 200a und 200b (0). Die Zahlen zählen Rechtssätze und Entscheidungstexte zusammen; gelesen sind die Rechtssätze. Entscheidungen des Bundesfinanzgerichts (Findok) sind nicht abgefragt.

* **OGH 13 Os 55/13g:** Der beigezogene Berater darf in der Hauptverhandlung auch Fragen an Zeugen und Sachverständige stellen (noch zum Wirtschaftstreuhänder).
* **OGH 13 Os 178/03:** § 199 ist auf andere Strafverfahren nicht analog anzuwenden.
* **OGH 9 Os 22/62, 12 Os 50/88:** Die Stellung nach § 200 besteht ohne Anschlusserklärung und unabhängig davon, ob noch Abgaben offen sind.
* **OGH 9 Os 70/81, 13 Os 41/85:** Im Verfahren wegen Straftaten, die »in Tateinheit mit Finanzvergehen zusammentreffen«, hängen ihre Rechte nicht davon ab, ob sie bisher beteiligt war.
* **OGH 11 Os 157/70, 13 Os 35/25h:** Die Behörde kann eine Nichtigkeitsbeschwerde auch zum Vorteil des Angeklagten erheben.
* **OGH 12 Os 6/01:** Gegen die Ablehnung eines Beweisantrags muss sie sich wie die Staatsanwaltschaft die Nichtigkeitsbeschwerde in der Hauptverhandlung sofort vorbehalten.
* **OGH 15 Os 116/00:** Bei anderen Straftaten reicht ihre Befugnis nur so weit, wie sie »in Tateinheit mit Finanzvergehen zusammentreffen«.
* **OGH 13 Os 128/75, 9 Os 35/72:** Die verkürzten Abgaben sind kein privatrechtlicher Anspruch; eine Berufung wegen solcher Ansprüche hat sie nicht.
* **OGH 13 Os 76/11t:** Einspruch gegen die Anklageschrift kann die Behörde nicht erheben.
* **OGH 12 Os 72/90:** Verstöße gegen § 200 Abs 1 und 2 sind keine Nichtigkeit nach § 281 Abs 1 Z 3 StPO.
* **OGH 13 Os 121/98:** Hat der Vorsitzende des Spruchsenats in der Sache eine der in § 72 Abs 1 lit c genannten Entscheidungen des Untersuchungsverfahrens getroffen, ist er im späteren gerichtlichen Verfahren als Richter ausgeschlossen (Analogie zum Untersuchungsrichter des § 68 Abs 2 StPO in der Fassung bis 2007).

**Materialien** (Auslegungshilfe):

* ErläutRV 110 BlgNR XXVII. GP, Zu Z 10, 11 und 13: Anknüpfen soll die örtliche Zuständigkeit am ‚Ort des (letzten) Hauptwohnsitzes des Beschuldigten nach § 1 Abs. 7 Meldegesetz‘, weil sonst alle Verfahren am Sitz der bundesweiten Abgabenbehörden zusammenliefen. Für die Staatsanwaltschaft zähle ‚zweckmäßigerweise‘ der Zeitpunkt ihrer ‚ersten Befassung‘.
* ErläutRV 2598 BlgNR XXVII. GP, Zu Z 8: Nach Ansicht der Regierungsvorlage galt § 100 Abs 3a StPO bis dahin auch für die Finanzstrafbehörden; ‚in der Literatur wird jedoch auch die Meinung vertreten‘, dass nicht.
* ErläutRV 2007 BlgNR XXIV. GP, Zu Z 61: Mit § 199 Abs 3 soll das ‚Beschwerderecht‘ derer gesichert werden, die für einen Wertersatz haften.

## Befunde

* **In Finanzstrafsachen entscheidet zuerst der Wohnsitz, sonst zuerst der Tatort** (`tatort_statt_wohnsitz`): Dieselben Orte führen nach § 25 StPO zu einer anderen Staatsanwaltschaft als nach § 197.
* **Staatsanwaltschaft und Gericht können auseinanderfallen** (`umzug_trennt_gericht_und_staatsanwaltschaft`): Zieht der Beschuldigte um, nachdem die Finanzstrafbehörde zu ermitteln begonnen hat, aber bevor sie der Staatsanwaltschaft berichtet, ist die Staatsanwaltschaft am neuen und das Gericht am alten Wohnsitz zuständig. Für die Anklage richtet sich die Staatsanwaltschaft dann nach dem Gericht (§ 25 Abs 5 StPO).
* **Die Stellung der Behörde ist stärker als die eines Privatbeteiligten, aber nicht durchgehend die der Staatsanwaltschaft:** Sie bekämpft Urteile wie diese, kann aber keine privatrechtlichen Ansprüche verfolgen (`befugnisse_der_behoerde`).

## Auslegung

* **Wohnsitz „zuletzt hatte“:** Gemeint ist der letzte Hauptwohnsitz in Österreich, auch wenn der Beschuldigte seither im Ausland lebt; das Meldegesetz kennt nur inländische. Gegenlesart: Wer im Ausland wohnt, dessen letzter Wohnsitz liegt dort; dann zählt der nächste Anknüpfungspunkt.
* **Entdeckungsort und Betretungsort** stehen im Gesetz nebeneinander; fallen sie auseinander, nennt das Ergebnis beide (`einerVon`).
* **Stichtag für die Staatsanwaltschaft:** Das Gesetz nennt keinen; das Modell folgt den Materialien (erste Befassung).
* **Steuerberater ohne Verteidiger:** `offen`. Der Wortlaut spricht von der Unterstützung „seines Verteidigers“; ob er ihn verlangt, ist nicht entschieden. In der Hauptverhandlung vor dem Schöffengericht muss ohnehin ein Verteidiger dabei sein.
* **Andere Wirtschaftstreuhänder seit 15. August 2018:** Das Gesetz nennt nur noch Steuerberater; für Wirtschaftsprüfer `offen`.
* **Andere Personen als Berater:** § 199 nennt nur den Steuerberater. Ob der Beschuldigte sonst jemanden beiziehen darf, etwa eine Vertrauensperson, sagt § 199 nicht; `offen`.
* **Tat, die kein Finanzvergehen ist:** § 196 Abs 2 regelt nur Finanzvergehen. Ob die Polizei bei einer anderen Tat einschreitet, richtet sich nach der StPO; `offen`.
* **Akteneinsicht des Steuerberaters:** `offen`. Dafür spricht der Verweis auf § 57 StPO, dagegen, dass er keine Anträge für den Beschuldigten stellen darf.
* **Schweigt die Finanzstrafbehörde nach dem Rücktritt der Staatsanwaltschaft,** gilt die Verfolgung nicht als aufgegeben. Wie lange das Gericht zuwarten muss, sagt das Gesetz nicht.
* **Befugnisse nach § 99 Abs 5 und 6, vor 30. Dezember 2014 auch Abs 1:** § 196 Abs 4 nennt sie nicht; `offen`.

## Zeitlicher Bereich

* §§ 197 und 198 gelten seit 1. Jänner 2021, nicht für Verfahren, die am 31. Dezember 2020 bei der Staatsanwaltschaft oder dem Gericht anhängig waren (§ 265 Abs 2f; `nachFinStrG`). Von 2008 bis 2020 galten §§ 25 und 36 StPO.
* Die Regeln für Verbände gelten schon seit 31. Dezember 2005, die zur Europäischen Staatsanwaltschaft seit 29. Mai 2021, § 199 Abs 3 seit 12. Jänner 2013, § 200b seit 20. Juli 2024.
* § 196 Abs 4 nennt § 99 Abs 1 seit 30. Dezember 2014 (davor nur „Abs. 2 bis 4“) und § 120 Abs 4 seit 15. August 2018.
* Vor dem 1. Jänner 2008 gibt das Modell keine Antwort (`none`).

## Nicht modelliert

* Welche Behörde Finanzstrafbehörde im Sinne des § 196 Abs 3 ist: Es ist die, die ohne Gericht zuständig wäre (§ 58, `Zustaendigkeit`). Von 2011 bis 2020 konnte die gemeinsame Oberbehörde eine andere bestimmen.
* Die Datenverarbeitung (§ 195 Abs 4; Verweis auf §§ 57a bis 57d) und das Verfahren der Europäischen Staatsanwaltschaft.
* Zusammenhang mehrerer Verfahren und Delegierung (§§ 26 bis 28 und 37 bis 39 StPO, siehe `StPO`).
* Der Ausschluss des Steuerberaters nach § 60 StPO (sinngemäß wie beim Verteidiger, `StPO.Verteidiger`), die Kosten der Behörde (§ 227).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 195 bis 200b FinStrG (anwendbares Verfahrensrecht, Ermittlungen, örtliche Zuständigkeit, Steuerberater, Stellung der Finanzstrafbehörde, Zustellung, Berichtspflicht), § 265 Abs 2f, OGH 13 Os 35/25h, 12 Os 6/01, 15 Os 116/00, 13 Os 55/13g | `tatort_statt_wohnsitz`, `umzug_trennt_gericht_und_staatsanwaltschaft`, `wohnsitz_geht_vor`, `befugnisse_der_behoerde`

namespace AustrianLawLean.FinStrG.GerichtZustaendigkeit

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open Geltung (nurSeit2008 seit)

/-! ## Welches Verfahrensrecht gilt (§ 195) -/

/-- Regelwerke des gerichtlichen Finanzstrafverfahrens. -/
inductive Quelle where
  /-- §§ 195 ff FinStrG. -/
  | sonderbestimmungen
  /-- 3. Abschnitt des Verbandsverantwortlichkeitsgesetzes. -/
  | verbandsgesetz
  | strafprozessordnung
  /-- Verordnung (EU) 2017/1939 und EUStA-DG. -/
  | europaeischeStaatsanwaltschaft
  deriving DecidableEq, Repr

/-- § 195 Abs 1 und 3: Die geltenden Regelwerke; die Sonderbestimmungen gehen vor. `none`: vor 2008. -/
def quellen (tag : Datum) (verband euStaZustaendig : Bool) : Option (List Quelle) :=
  nurSeit2008 tag ([.sonderbestimmungen] ++ (if verband then [.verbandsgesetz] else []) ++ [.strafprozessordnung] ++ if euStaZustaendig && seit .eusta2021 tag then [.europaeischeStaatsanwaltschaft] else [])

/-- Beispiele und Grenztage. -/
theorem finstrg_quellen_beispiele :
    let t : Datum := ⟨2026, 12, 24⟩
    quellen t false false = some [.sonderbestimmungen, .strafprozessordnung] ∧ quellen t true false = some [.sonderbestimmungen, .verbandsgesetz, .strafprozessordnung] ∧ quellen t false true = some [.sonderbestimmungen, .strafprozessordnung, .europaeischeStaatsanwaltschaft] ∧
    quellen ⟨2021, 5, 29⟩ false true = some [.sonderbestimmungen, .strafprozessordnung, .europaeischeStaatsanwaltschaft] ∧ quellen ⟨2021, 5, 28⟩ false true = some [.sonderbestimmungen, .strafprozessordnung] ∧
    quellen ⟨2008, 1, 1⟩ true false = some [.sonderbestimmungen, .verbandsgesetz, .strafprozessordnung] ∧ quellen ⟨2007, 12, 31⟩ false false = none := by
  decide

/-- Was dem Beschuldigten vorgeworfen wird. -/
inductive Tat where
  /-- Nur ein Finanzvergehen. -/
  | finanzvergehen
  /-- Dieselbe Tat ist ein Finanzvergehen und eine andere gerichtlich strafbare Handlung. -/
  | tateinheit
  /-- Eine andere Tat, die kein Finanzvergehen ist, auch wenn sie im selben Verfahren verfolgt wird. -/
  | andereTat
  deriving DecidableEq, Repr

/-- § 195 Abs 2 und § 200 Abs 4: Gelten für diese Tat die Sonderregeln, und reichen die Rechte der Finanzstrafbehörde bis zu ihr (OGH 15 Os 116/00)? -/
def vonSonderregelnErfasst : Tat → Bool
  | .finanzvergehen | .tateinheit => true
  | .andereTat => false

/-- Ausgewiesen (alle Fälle). -/
theorem von_sonderregeln_erfasst_faelle : vonSonderregelnErfasst .finanzvergehen = true ∧ vonSonderregelnErfasst .tateinheit = true ∧ vonSonderregelnErfasst .andereTat = false := by
  decide

/-! ## Wer ermittelt (§ 196) -/

/-- § 196 Abs 2: Müssen die Sicherheitsbehörden einschreiten? `nichtRechtzeitig`: Die Finanzstrafbehörden oder ihre Organe können nicht rechtzeitig einschreiten. `anordnung`: Die Staatsanwaltschaft ordnet es an. Für eine Tat, die kein Finanzvergehen ist, sagt § 196 nichts: `offen`. -/
def polizeiSchreitetEin (nichtRechtzeitig : Wertung) (t : Tat) (anordnung : Bool) : Wertung :=
  match t with
  | .finanzvergehen => Wertung.und (Wertung.ofBool anordnung) nichtRechtzeitig
  | .tateinheit => Wertung.ofBool anordnung
  | .andereTat => .offen

/-- Beispiele zu jeder Voraussetzung. -/
theorem polizei_schreitet_ein_beispiele :
    polizeiSchreitetEin .nein .finanzvergehen true = .nein ∧ polizeiSchreitetEin .ja .finanzvergehen true = .ja ∧ polizeiSchreitetEin .nein .tateinheit true = .ja ∧ polizeiSchreitetEin .ja .tateinheit false = .nein ∧ polizeiSchreitetEin .offen .finanzvergehen true = .offen ∧ polizeiSchreitetEin .ja .finanzvergehen false = .nein ∧ polizeiSchreitetEin .nein .andereTat true = .offen := by
  decide

/-- Befugnisse, die eine Finanzstrafbehörde bei Ermittlungen für das Gericht brauchen kann. -/
inductive Befugnis where
  /-- Aufgaben und Befugnisse der Kriminalpolizei nach der StPO. -/
  | kriminalpolizei
  /-- Auskunftsverlangen nach § 99 Abs 1. -/
  | p99Abs1
  /-- Nachschau, Prüfung und Auskünfte nach § 99 Abs 2 bis 4. -/
  | p99Abs2bis4
  /-- Auskünfte nach § 99 Abs 5 und 6. -/
  | p99Abs5und6
  /-- Einsicht in Daten nach § 120 Abs 3. -/
  | p120Abs3
  /-- § 120 Abs 4. -/
  | p120Abs4
  /-- Befugnisse des Zollamtes nach den Zollvorschriften. -/
  | zollvorschriften
  deriving DecidableEq, Repr

/-- § 196 Abs 1 und 4: Steht die Befugnis der Behörde zu? Ob ihre eigenen Voraussetzungen vorliegen, prüft die jeweilige Bestimmung. `zollamt`: Finanzstrafbehörde ist das Zollamt Österreich (bis 2020 ein Zollamt). `none`: vor 2008. -/
def befugt (tag : Datum) (zollamt : Bool) (b : Befugnis) : Option Wertung :=
  nurSeit2008 tag <| match b with
    | .kriminalpolizei | .p99Abs2bis4 | .p120Abs3 => .ja
    | .p99Abs1 => if seit .zuschlag2014 tag then .ja else .offen
    | .p99Abs5und6 => .offen
    | .p120Abs4 => if seit .milderung2018 tag then .ja else .offen
    | .zollvorschriften => Wertung.ofBool zollamt

/-- Ausgewiesen: jede Befugnis, Grenztage 1. Jänner 2008, 30. Dezember 2014 und 15. August 2018. -/
theorem finanzstrafbehoerde_befugt_beispiele :
    let t : Datum := ⟨2026, 12, 24⟩
    befugt t false .kriminalpolizei = some .ja ∧ befugt t false .p99Abs1 = some .ja ∧ befugt t false .p99Abs2bis4 = some .ja ∧ befugt t false .p99Abs5und6 = some .offen ∧ befugt t false .p120Abs3 = some .ja ∧ befugt t true .zollvorschriften = some .ja ∧ befugt t false .zollvorschriften = some .nein ∧
    befugt ⟨2014, 12, 30⟩ false .p99Abs1 = some .ja ∧ befugt ⟨2014, 12, 29⟩ false .p99Abs1 = some .offen ∧ befugt ⟨2014, 12, 29⟩ false .p99Abs2bis4 = some .ja ∧
    befugt ⟨2018, 8, 15⟩ false .p120Abs4 = some .ja ∧ befugt ⟨2018, 8, 14⟩ false .p120Abs4 = some .offen ∧ befugt ⟨2008, 1, 1⟩ false .kriminalpolizei = some .ja ∧ befugt ⟨2007, 12, 31⟩ false .kriminalpolizei = none := by
  decide

/-! ## Spruchkörper (§ 196a) -/

/-- § 196a mit § 32 Abs 1a Z 6 und Abs 1b StPO (heutiges Recht): Entscheidet das Schöffengericht mit zwei Berufsrichtern statt mit einem? `verlangt`: Die Staatsanwaltschaft hat es in der Anklageschrift oder der Angeklagte in der Einspruchsfrist verlangt. -/
def zweiRichter (wertbetragCent vorsatzCent : Nat) (verlangt : Bool) : Bool :=
  decide (StPO.SachlicheZustaendigkeit.besetzungVon .schoeffenZweiRichter .schoeffengericht { StPO.SachlicheZustaendigkeit.muster (.freiheitsstrafeMonate 0 48) with finanzvergehen := true, betragCent := wertbetragCent, vorsatzBetragCent := vorsatzCent } verlangt = .besteht)

/-- Genau eine Million genügt nicht; der höhere Vorsatz genügt; auf rechtzeitiges Verlangen immer. -/
theorem zwei_richter_finanzvergehen :
    zweiRichter 100000000 0 false = false ∧ zweiRichter 100000001 0 false = true ∧ zweiRichter 20000000 100000001 false = true ∧ zweiRichter 20000000 0 true = true := by
  decide

/-! ## Örtliche Zuständigkeit (§§ 197, 198) -/

/-- Gilt für die örtliche Zuständigkeit das FinStrG und nicht §§ 25 und 36 StPO (§ 265 Abs 2b und 2f)? `anhaengigEnde2020`: Das Verfahren war am 31. Dezember 2020 bei der Staatsanwaltschaft oder dem Gericht anhängig. `none`: vor 2008. -/
def nachFinStrG (tag : Datum) (anhaengigEnde2020 : Bool) : Option Bool := nurSeit2008 tag (seit .organisation2021 tag && !anhaengigEnde2020)

/-- Grenztag 1. Jänner 2021 und die Übergangsregel. -/
theorem nach_finstrg_grenztage : nachFinStrG ⟨2021, 1, 1⟩ false = some true ∧ nachFinStrG ⟨2020, 12, 31⟩ false = some false ∧ nachFinStrG ⟨2026, 12, 24⟩ true = some false ∧ nachFinStrG ⟨2007, 12, 31⟩ false = none := by
  decide

/-- Orte, an denen die Zuständigkeit hängt. Orte sind Nummern von Sprengeln; `none`: Es gibt keinen in Österreich oder er lässt sich nicht feststellen. -/
structure Orte where
  /-- Hauptwohnsitze in Österreich (§ 1 Abs 7 Meldegesetz 1991), je mit dem Tag des Beginns. -/
  wohnsitze : List (Datum × Nat)
  /-- Gewöhnliche Aufenthalte in Österreich, je mit dem Tag des Beginns. -/
  aufenthalte : List (Datum × Nat)
  /-- Wo das Finanzvergehen ausgeführt wurde oder ausgeführt werden sollte. -/
  tatort : Option Nat
  /-- Wo die Tat entdeckt wurde. -/
  entdeckt : Option Nat
  /-- Wo der Beschuldigte betreten wurde. -/
  betreten : Option Nat
  deriving DecidableEq, Repr

/-- Der Ort am Stichtag oder, wenn es dann keinen gab, der letzte davor: der Eintrag mit dem spätesten Beginn bis zum Stichtag. -/
def zuletzt (orte : List (Datum × Nat)) (stichtag : Datum) : Option Nat :=
  (orte.foldl (fun bisher e => if Datum.lt stichtag e.1 then bisher else match bisher with
    | none => some e
    | some b => if Datum.lt e.1 b.1 then some b else some e) none).map (·.2)

/-- Wonach sich die Zuständigkeit richtet. -/
inductive Grund where
  | wohnsitz
  | aufenthalt
  | tatort
  | entdeckungOderBetretung
  /-- Nur beim Gericht (§ 198 Abs 2). -/
  | sitzDerStaatsanwaltschaft
  deriving DecidableEq, Repr

/-- Ergebnis der Suche nach dem Sprengel. -/
inductive Sprengel where
  | eindeutig (nummer : Nat) (grund : Grund)
  /-- Entdeckungsort und Betretungsort liegen in verschiedenen Sprengeln; das Gesetz reiht sie nicht. -/
  | einerVon (entdeckt betreten : Nat)
  | keiner
  deriving DecidableEq, Repr

/-- § 197 Abs 1 und § 198 Abs 1: der Sprengel nach der Reihenfolge Wohnsitz, Aufenthalt, Tatort, Entdeckung oder Betretung. Bei Tatorten in mehreren Sprengeln ist der maßgebliche einzusetzen. -/
def sprengel (o : Orte) (stichtag : Datum) : Sprengel :=
  match zuletzt o.wohnsitze stichtag, zuletzt o.aufenthalte stichtag, o.tatort, o.entdeckt, o.betreten with
  | some n, _, _, _, _ => .eindeutig n .wohnsitz
  | none, some n, _, _, _ => .eindeutig n .aufenthalt
  | none, none, some n, _, _ => .eindeutig n .tatort
  | none, none, none, some e, some b => if e = b then .eindeutig e .entdeckungOderBetretung else .einerVon e b
  | none, none, none, some n, none | none, none, none, none, some n => .eindeutig n .entdeckungOderBetretung
  | none, none, none, none, none => .keiner

/-- **Satz:** Gibt es einen Wohnsitz, kommt es auf die übrigen Orte nicht an. -/
theorem wohnsitz_geht_vor (o : Orte) (stichtag : Datum) (n : Nat) (h : zuletzt o.wohnsitze stichtag = some n) : sprengel o stichtag = .eindeutig n .wohnsitz := by
  simp [sprengel, h]

/-- Musterfall: Der Beschuldigte wohnte ab 2015 im Sprengel 1 und ab 10. März 2026 im Sprengel 2; begangen wurde die Tat im Sprengel 3. -/
def musterOrte : Orte := ⟨[(⟨2015, 5, 1⟩, 1), (⟨2026, 3, 10⟩, 2)], [], some 3, some 4, some 5⟩

/-- Beispiele zu jeder Stufe, zum Umzugstag und zur Reihenfolge der Einträge. -/
theorem finstrg_sprengel_beispiele :
    let t : Datum := ⟨2026, 12, 24⟩
    let ohne := { musterOrte with wohnsitze := [] }
    let fremd := { ohne with tatort := none }
    sprengel musterOrte t = .eindeutig 2 .wohnsitz ∧ sprengel musterOrte ⟨2026, 3, 10⟩ = .eindeutig 2 .wohnsitz ∧ sprengel musterOrte ⟨2026, 3, 9⟩ = .eindeutig 1 .wohnsitz ∧ sprengel { musterOrte with wohnsitze := musterOrte.wohnsitze.reverse } t = .eindeutig 2 .wohnsitz ∧ sprengel musterOrte ⟨2015, 4, 30⟩ = .eindeutig 3 .tatort ∧
    sprengel { ohne with aufenthalte := [(⟨2020, 1, 1⟩, 6)] } t = .eindeutig 6 .aufenthalt ∧ sprengel ohne t = .eindeutig 3 .tatort ∧ sprengel fremd t = .einerVon 4 5 ∧ sprengel { fremd with betreten := some 4 } t = .eindeutig 4 .entdeckungOderBetretung ∧
    sprengel { fremd with betreten := none } t = .eindeutig 4 .entdeckungOderBetretung ∧ sprengel { fremd with entdeckt := none } t = .eindeutig 5 .entdeckungOderBetretung ∧ sprengel { fremd with entdeckt := none, betreten := none } t = .keiner := by
  decide

/-- Welche Staatsanwaltschaft ermittelt. -/
inductive Ermittlung where
  | zustaendig (s : Sprengel)
  /-- Die Staatsanwaltschaft, die zuerst Kenntnis erlangt hat, bis eine andere Zuständigkeit feststeht (§ 197 Abs 2). -/
  | vorlaeufig (nummer : Nat)
  /-- Die Generalprokuratur bestimmt sie (§ 197 Abs 3, § 25 Abs 4 StPO). -/
  | generalprokuratur
  deriving DecidableEq, Repr

/-- § 197: Staatsanwaltschaft für das Ermittlungsverfahren. `ersteBefassung`: Tag, an dem sie erstmals mit der Sache befasst wurde. `zuerstKenntnis`: Sprengel der Staatsanwaltschaft, die zuerst von einer Tat erfuhr, die der inländischen Gerichtsbarkeit unterliegt. -/
def staatsanwaltschaft (o : Orte) (ersteBefassung : Datum) (zuerstKenntnis : Option Nat) : Ermittlung :=
  match sprengel o ersteBefassung, zuerstKenntnis with
  | .keiner, some n => .vorlaeufig n
  | .keiner, none => .generalprokuratur
  | s, _ => .zustaendig s

/-- § 198: Gericht für das Hauptverfahren. `verfahrensbeginn`: Beginn des Strafverfahrens nach § 1 Abs 2 StPO, also schon die ersten Ermittlungen der Finanzstrafbehörde, die sie an Stelle der Kriminalpolizei (§ 196 Abs 1) zur Aufklärung des Anfangsverdachts einer gerichtlich strafbaren Tat führt. Eine Prüfung durch das Finanzamt als Abgabenbehörde ist noch kein Strafverfahren. -/
def gericht (o : Orte) (verfahrensbeginn : Datum) (sitzAnklaegerin : Nat) : Sprengel :=
  match sprengel o verfahrensbeginn with
  | .keiner => .eindeutig sitzAnklaegerin .sitzDerStaatsanwaltschaft
  | s => s

/-- Beispiele ohne jeden Anknüpfungspunkt und mit einem. -/
theorem staatsanwaltschaft_und_gericht_beispiele :
    let t : Datum := ⟨2026, 12, 24⟩
    let leer : Orte := ⟨[], [], none, none, none⟩
    staatsanwaltschaft leer t (some 7) = .vorlaeufig 7 ∧ staatsanwaltschaft leer t none = .generalprokuratur ∧ staatsanwaltschaft musterOrte t (some 7) = .zustaendig (.eindeutig 2 .wohnsitz) ∧ gericht leer t 7 = .eindeutig 7 .sitzDerStaatsanwaltschaft ∧ gericht musterOrte t 7 = .eindeutig 2 .wohnsitz := by
  decide

/-- **Befund:** Die Finanzstrafbehörde ermittelt ab Februar, der Beschuldigte zieht am 10. März um, der erste Bericht an die Staatsanwaltschaft folgt im April: Staatsanwaltschaft am neuen, Gericht am alten Wohnsitz. -/
theorem umzug_trennt_gericht_und_staatsanwaltschaft :
    staatsanwaltschaft musterOrte ⟨2026, 4, 15⟩ none = .zustaendig (.eindeutig 2 .wohnsitz) ∧ gericht musterOrte ⟨2026, 2, 2⟩ 2 = .eindeutig 1 .wohnsitz := by
  decide

/-- **Befund:** Dieselben Orte, zwei Ergebnisse: nach § 197 die Staatsanwaltschaft des Wohnsitzes, nach § 25 StPO (und in Verfahren, die Ende 2020 anhängig waren) die des Tatorts. -/
theorem tatort_statt_wohnsitz :
    staatsanwaltschaft musterOrte ⟨2026, 4, 15⟩ none = .zustaendig (.eindeutig 2 .wohnsitz) ∧
    (StPO.ZustaendigkeitStaatsanwaltschaft.ermittlungszustaendigkeit ⟨.imSprengel 3, .nichtFeststellbar, .imSprengel 2, .imSprengel 5⟩ true none).staatsanwaltschaft = some 3 := by
  decide

/-! ## Steuerberater und Haftungsbeteiligte (§ 199) -/

/-- Beruf der Person, die den Verteidiger unterstützen soll. -/
inductive Beruf where
  | steuerberater
  /-- Wirtschaftstreuhänder, der nicht Steuerberater ist, etwa ein Wirtschaftsprüfer. -/
  | andererWirtschaftstreuhaender
  | sonstiger
  deriving DecidableEq, Repr

/-- § 199 Abs 1: Kann der Beschuldigte diese Person beiziehen? `offen`: § 199 sagt es nicht. `none`: vor 2008. -/
def beiziehbar (tag : Datum) (b : Beruf) (hatVerteidiger : Bool) : Option Wertung :=
  nurSeit2008 tag <| match b with
  | .sonstiger => .offen
  | .steuerberater => if hatVerteidiger then .ja else .offen
  | .andererWirtschaftstreuhaender => if hatVerteidiger && !seit .milderung2018 tag then .ja else .offen

/-- Was der Berater im Verfahren tun möchte. -/
inductive Handlung where
  /-- Beraten, unterstützen, mit dem Beschuldigten Kontakt aufnehmen. -/
  | beraten
  | verhandlungTeilnehmen
  /-- Fragen an Zeugen und Sachverständige (OGH 13 Os 55/13g). -/
  | fragenStellen
  | akteneinsicht
  /-- Anträge und Willenserklärungen für den Beschuldigten. -/
  | antragOderErklaerung
  | rechtsmittelAusfuehren
  deriving DecidableEq, Repr

/-- § 199 Abs 2: Darf der beigezogene Steuerberater das? -/
def steuerberaterDarf : Handlung → Wertung
  | .beraten | .verhandlungTeilnehmen | .fragenStellen => .ja
  | .akteneinsicht => .offen
  | .antragOderErklaerung | .rechtsmittelAusfuehren => .nein

/-- Ausgewiesen: Berufe mit Grenztag 15. August 2018, alle Handlungen. -/
theorem steuerberater_beispiele :
    let t : Datum := ⟨2026, 12, 24⟩
    beiziehbar t .steuerberater true = some .ja ∧ beiziehbar t .steuerberater false = some .offen ∧ beiziehbar t .sonstiger true = some .offen ∧ beiziehbar ⟨2018, 8, 15⟩ .andererWirtschaftstreuhaender true = some .offen ∧ beiziehbar ⟨2018, 8, 14⟩ .andererWirtschaftstreuhaender true = some .ja ∧ beiziehbar ⟨2018, 8, 14⟩ .andererWirtschaftstreuhaender false = some .offen ∧ beiziehbar ⟨2007, 12, 31⟩ .steuerberater true = none ∧
    steuerberaterDarf .beraten = .ja ∧ steuerberaterDarf .verhandlungTeilnehmen = .ja ∧ steuerberaterDarf .fragenStellen = .ja ∧ steuerberaterDarf .akteneinsicht = .offen ∧ steuerberaterDarf .antragOderErklaerung = .nein ∧ steuerberaterDarf .rechtsmittelAusfuehren = .nein := by
  decide

/-- Wofür jemand haftet oder was ihm droht, ohne selbst angeklagt zu sein. -/
inductive Haftung where
  | geldstrafe
  | verfahrenskosten
  /-- Vom Verfall bedroht. -/
  | verfall
  /-- Haftung für einen Wertersatz (§ 19). -/
  | wertersatz
  deriving DecidableEq, Repr

/-- § 64 StPO und § 199 Abs 3: Ist er Haftungsbeteiligter und hat damit in der Hauptverhandlung und im Rechtsmittelverfahren zu dieser Frage die Rechte des Angeklagten? Beim Wertersatz vor 12. Jänner 2013 `offen`. `none`: vor 2008. -/
def haftungsbeteiligt (tag : Datum) (h : Haftung) : Option Wertung :=
  nurSeit2008 tag <| match h with
  | .geldstrafe | .verfahrenskosten | .verfall => .ja
  | .wertersatz => if seit .bescheid2013 tag then .ja else .offen

/-- Ausgewiesen, mit Grenztag 12. Jänner 2013. -/
theorem haftungsbeteiligt_beispiele :
    haftungsbeteiligt ⟨2013, 1, 11⟩ .geldstrafe = some .ja ∧ haftungsbeteiligt ⟨2013, 1, 11⟩ .verfahrenskosten = some .ja ∧ haftungsbeteiligt ⟨2013, 1, 11⟩ .verfall = some .ja ∧ haftungsbeteiligt ⟨2013, 1, 12⟩ .wertersatz = some .ja ∧ haftungsbeteiligt ⟨2013, 1, 11⟩ .wertersatz = some .offen ∧ haftungsbeteiligt ⟨2007, 12, 31⟩ .verfall = none := by
  decide

/-! ## Stellung der Finanzstrafbehörde (§ 200) -/

/-- Abschnitt des Verfahrens. -/
inductive Abschnitt where
  /-- Ermittlungen, die die Finanzstrafbehörde selbst führt. -/
  | eigeneErmittlungen
  /-- Ermittlungsverfahren, das nicht sie führt. -/
  | andereErmittlungen
  | hauptverfahren
  | rechtsmittelverfahren
  deriving DecidableEq, Repr

/-- § 200 Abs 1: Hat sie in diesem Abschnitt die Stellung eines Privatbeteiligten, ohne sich anschließen zu müssen? -/
def privatbeteiligt : Abschnitt → Bool
  | .eigeneErmittlungen => false
  | .andereErmittlungen | .hauptverfahren | .rechtsmittelverfahren => true

/-- Was die Finanzstrafbehörde im gerichtlichen Verfahren tun möchte. -/
inductive Schritt where
  | beweisantrag
  | akteneinsicht
  /-- Nichtigkeitsbeschwerde, Berufung wegen der Strafe oder Beschwerde. -/
  | entscheidungBekaempfen
  | wiederaufnahmeVerlangen
  /-- Das Wort ergreifen und Anträge stellen in Haftverhandlungen und in mündlichen Verhandlungen über Rechtsmittel. -/
  | wortInHaftUndRechtsmittelverhandlung
  /-- Die Anklage nach einem Rücktritt der Staatsanwaltschaft aufrechterhalten. -/
  | anklageAufrechterhalten
  /-- Einspruch gegen die Anklageschrift. -/
  | einspruchAnklage
  /-- Privatrechtliche Ansprüche geltend machen oder ihretwegen berufen, auch wegen der verkürzten Abgaben. -/
  | privatrechtlicheAnsprueche
  deriving DecidableEq, Repr

/-- Woran sich die Befugnis misst. -/
inductive Umfang where
  | wiePrivatbeteiligter
  | wieStaatsanwaltschaft
  /-- Eigene, weitergehende Regel des § 200 Abs 2 oder 3. -/
  | eigeneRegel
  | keine
  deriving DecidableEq, Repr

/-- § 200 Abs 1 bis 3 und Rechtsprechung: Umfang der Befugnis. -/
def umfang : Schritt → Umfang
  | .beweisantrag => .wiePrivatbeteiligter
  | .entscheidungBekaempfen | .wiederaufnahmeVerlangen => .wieStaatsanwaltschaft
  | .akteneinsicht | .wortInHaftUndRechtsmittelverhandlung | .anklageAufrechterhalten => .eigeneRegel
  | .einspruchAnklage | .privatrechtlicheAnsprueche => .keine

/-- Ausgewiesen (alle Fälle). -/
theorem befugnisse_der_behoerde :
    privatbeteiligt .eigeneErmittlungen = false ∧ privatbeteiligt .andereErmittlungen = true ∧ privatbeteiligt .hauptverfahren = true ∧ privatbeteiligt .rechtsmittelverfahren = true ∧
    umfang .beweisantrag = .wiePrivatbeteiligter ∧ umfang .entscheidungBekaempfen = .wieStaatsanwaltschaft ∧ umfang .wiederaufnahmeVerlangen = .wieStaatsanwaltschaft ∧ umfang .akteneinsicht = .eigeneRegel ∧ umfang .wortInHaftUndRechtsmittelverhandlung = .eigeneRegel ∧
    umfang .anklageAufrechterhalten = .eigeneRegel ∧ umfang .einspruchAnklage = .keine ∧ umfang .privatrechtlicheAnsprueche = .keine := by
  decide

/-- Nichtigkeitsbeschwerde der Finanzstrafbehörde. -/
structure Nichtigkeitsbeschwerde where
  tat : Tat
  zumVorteil : Bool
  /-- Gestützt auf § 281 Abs 1 Z 2, 3 oder 4 StPO. -/
  grundZ2bis4 : Bool
  /-- Ihr Vertreter hat in der Hauptverhandlung widersprochen, die Entscheidung des Gerichts verlangt und sich sofort nach deren Verweigerung oder Verkündung die Nichtigkeitsbeschwerde vorbehalten. -/
  vorbehalten : Bool
  /-- Nur bei Z 2 bis 4: Konnte die Formverletzung die Entscheidung zum Nachteil dessen beeinflussen, für den die Beschwerde erhoben wird (zum Vorteil: des Angeklagten, sonst: der Anklage)? `nein`: unzweifelhaft nicht; `offen`: zweifelhaft. -/
  einfluss : Wertung
  deriving DecidableEq, Repr

/-- § 200 Abs 2 lit a und Abs 4 (OGH 12 Os 6/01, 15 Os 116/00): Ist die Behörde zu dieser Nichtigkeitsbeschwerde legitimiert? Für Z 2 bis 4 gilt § 281 Abs 3 StPO (`NOR40267191`): Zum Vorteil des Angeklagten scheidet der Grund nur aus, wenn „unzweifelhaft erkennbar ist“, dass die Verletzung ihm nicht schaden konnte; zum Nachteil braucht es den Vorbehalt, und es muss „erkennbar“ sein, dass sie die Anklage beeinträchtigen konnte. -/
def legitimiert (n : Nichtigkeitsbeschwerde) : Wertung :=
  if !vonSonderregelnErfasst n.tat then .nein
  else if !n.grundZ2bis4 then .ja
  else if n.zumVorteil then (if n.einfluss = .nein then .nein else .ja)
  else Wertung.und (Wertung.ofBool n.vorbehalten) n.einfluss

/-- Beispiele zu jeder Voraussetzung. -/
theorem behoerde_legitimiert_beispiele :
    legitimiert ⟨.finanzvergehen, false, false, false, .nein⟩ = .ja ∧ legitimiert ⟨.finanzvergehen, false, true, false, .ja⟩ = .nein ∧ legitimiert ⟨.finanzvergehen, false, true, true, .ja⟩ = .ja ∧ legitimiert ⟨.finanzvergehen, false, true, true, .nein⟩ = .nein ∧ legitimiert ⟨.finanzvergehen, false, true, true, .offen⟩ = .offen ∧
    legitimiert ⟨.finanzvergehen, true, true, false, .offen⟩ = .ja ∧ legitimiert ⟨.finanzvergehen, true, true, false, .nein⟩ = .nein ∧ legitimiert ⟨.tateinheit, false, false, false, .nein⟩ = .ja ∧ legitimiert ⟨.andereTat, true, false, true, .ja⟩ = .nein := by
  decide

/-- Wie der Privatbeteiligte auf den Rücktritt der Staatsanwaltschaft von der Anklage reagiert. -/
inductive Reaktion where
  | haeltAufrecht
  | verzichtet
  /-- Keine Erklärung, nicht erschienen oder keine Anträge gestellt. -/
  | schweigt
  deriving DecidableEq, Repr

/-- § 72 Abs 2 und 3 StPO, § 200 Abs 3 FinStrG: Gilt die Verfolgung als aufgegeben? Schweigen schadet nur anderen Privatbeteiligten. -/
def verfolgungAufgegeben (finanzstrafbehoerde : Bool) : Reaktion → Bool
  | .haeltAufrecht => false
  | .verzichtet => true
  | .schweigt => !finanzstrafbehoerde

/-- Ausgewiesen (alle Fälle). -/
theorem verfolgung_aufgegeben_faelle :
    verfolgungAufgegeben true .schweigt = false ∧ verfolgungAufgegeben false .schweigt = true ∧ verfolgungAufgegeben true .verzichtet = true ∧ verfolgungAufgegeben false .verzichtet = true ∧ verfolgungAufgegeben true .haeltAufrecht = false ∧ verfolgungAufgegeben false .haeltAufrecht = false := by
  decide

/-! ## Zustellung und Berichte (§§ 200a, 200b) -/

/-- Schriftstück des Gerichts an die Finanzstrafbehörde. -/
inductive Schriftstueck where
  | ladungHauptverhandlung
  /-- Erledigung, gegen die ihr ein Rechtsmittel oder Rechtsbehelf zusteht. -/
  | bekaempfbar
  | sonstiges
  deriving DecidableEq, Repr

/-- Zustellweg. -/
inductive Zustellweg where
  | ohneNachweis
  | mitNachweis
  | telefax
  | elektronischerRechtsverkehr
  deriving DecidableEq, Repr

/-- § 200a: Genügt dieser Weg? Ohne Nachweis genügt „grundsätzlich“ für alles, was weder Ladung noch bekämpfbar ist. -/
def wegGenuegt (s : Schriftstueck) (w : Zustellweg) : Bool := decide (s = .sonstiges) || decide (w ≠ .ohneNachweis)

/-- Beispiele. -/
theorem zustellweg_beispiele :
    wegGenuegt .ladungHauptverhandlung .ohneNachweis = false ∧ wegGenuegt .bekaempfbar .ohneNachweis = false ∧ wegGenuegt .sonstiges .ohneNachweis = true ∧ wegGenuegt .bekaempfbar .mitNachweis = true ∧ wegGenuegt .bekaempfbar .telefax = true ∧ wegGenuegt .ladungHauptverhandlung .elektronischerRechtsverkehr = true := by
  decide

/-- § 200b: Muss die Finanzstrafbehörde der Staatsanwaltschaft berichten, dass sie keinen Anfangsverdacht sieht oder daran zweifelt (§ 100 Abs 3a StPO)? Die StPO kennt die Pflicht seit 1. Jänner 2015; ob sie bis 19. Juli 2024 auch die Finanzstrafbehörden traf, war strittig. `none`: vor 2008. -/
def berichtOhneAnfangsverdacht (tag : Datum) : Option Wertung := nurSeit2008 tag <| if Datum.lt tag ⟨2015, 1, 1⟩ || seit .novelle2024 tag then .nein else .offen

/-- Grenztage 1. Jänner 2015 und 20. Juli 2024. -/
theorem bericht_ohne_anfangsverdacht_grenztage :
    berichtOhneAnfangsverdacht ⟨2014, 12, 31⟩ = some .nein ∧ berichtOhneAnfangsverdacht ⟨2015, 1, 1⟩ = some .offen ∧ berichtOhneAnfangsverdacht ⟨2024, 7, 19⟩ = some .offen ∧ berichtOhneAnfangsverdacht ⟨2024, 7, 20⟩ = some .nein ∧ berichtOhneAnfangsverdacht ⟨2007, 12, 31⟩ = none := by
  decide

end AustrianLawLean.FinStrG.GerichtZustaendigkeit
