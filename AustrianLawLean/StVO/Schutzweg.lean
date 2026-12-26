import AustrianLawLean.Grundlagen.Wertung

/-!
# Schutzweg und Radfahrerüberfahrt: Wer muss anhalten? (§ 9 Abs 2 StVO)

Fassung: RIS, geltende Fassung vom 10. Dezember 2026, CC BY 4.0. StVO 1960 (Gesetzesnummer 10011336) § 9 `NOR40128456` („Verhalten bei Bodenmarkierungen“); die Abfrage zum 1. Juli 2027 liefert denselben Text, eine künftige Fassung ist nicht bekannt.
Der Paragraph hat acht Absätze (Sperrlinien, Schutzweg, Haltelinien, Richtungspfeile, Aufstellung durch Bodenmarkierungen); das Verhalten gegenüber Fußgängern steht in Abs 2. Die Strafe steht in `StVO.Strafen` (§ 99 Abs 2c Z 1 bis 3), das Halten und Parken auf dem Schutzweg in
`StVO.HaltenParken` (§ 24 Abs 1 lit c), das Überholen vor Schutzwegen in `StVO.Ueberholen` (§ 16 Abs 1 lit d) und das Vorbeifahren an anhaltenden Fahrzeugen vor Schutzwegen (§ 17 Abs 3) ebenfalls dort.

**§ 9 Abs 2 StVO.** „Der Lenker eines Fahrzeuges, das kein Schienenfahrzeug ist, hat einem Fußgänger oder Rollschuhfahrer, der sich auf einem Schutzweg befindet oder diesen erkennbar benützen will, das unbehinderte und ungefährdete Überqueren der Fahrbahn zu ermöglichen. Zu diesem Zweck darf sich der
Lenker eines solchen Fahrzeuges einem Schutzweg nur mit einer solchen Geschwindigkeit nähern, daß er das Fahrzeug vor dem Schutzweg anhalten kann, und er hat, falls erforderlich, vor dem Schutzweg anzuhalten. In gleicher Weise hat sich der Lenker eines Fahrzeuges, das kein Schienenfahrzeug ist, vor einer
Radfahrerüberfahrt zu verhalten, um einem Radfahrer oder Rollschuhfahrer, der sich auf einer solchen Radfahrerüberfahrt befindet oder diese erkennbar benützen will, das ungefährdete Überqueren der Fahrbahn zu ermöglichen.“ Beim Schutzweg heißt es „unbehinderte und ungefährdete“, bei der
Radfahrerüberfahrt nur „ungefährdete“. Ob „In gleicher Weise“ das „unbehindert“ des Satzes 1 mitnimmt, sagt der Wortlaut nicht, und § 99 Abs 2c Z 3 StVO stellt die Behinderung von Radfahrern und Rollerfahrern auf Radfahrerüberfahrten ausdrücklich unter Strafe. Das Modul entscheidet das nicht: Bei der
Radfahrerüberfahrt löst die Gefährdung die Pflicht aus, die bloße Behinderung lässt das Ergebnis `offen` (`ausloeser`).

## Rechtsprechung

Abgefragt mit `ris.py judikatur "StVO 1960 §9"` am 10. Dezember 2026: VwGH mit dem Suchwort ‚Schutzweg‘ (22 Treffer, 20 gelesen), OGH (3 Treffer, alle gelesen). Wörtlich gelesen:

* **Wann anzuhalten ist (VwGH Ra 2022/02/0142, 16. 8. 2022, `ECLI:AT:VWGH:2022:RA2022020142.L01`, Dokumentnummer `JWR_2022020142_20220816L01`):** »Ein Fahrzeug ist vor dem Schutzweg dann anzuhalten, wenn ein Fußgänger, der den Schutzweg bereits betreten hat, bei Fortsetzung der beabsichtigten Straßenüberquerung durch ein sich näherndes Fahrzeug gehindert oder gefährdet würde.« (Parameter `gehindertOderGefaehrdet`; der Rechtssatz nennt den Fußgänger, der den Schutzweg »bereits betreten hat«; das Modul wendet ihn auch auf den an, der ihn „erkennbar benützen will“ nach dem Wortlaut von Abs 2, **Lesart**.)
* **Stehenbleiben enthebt nicht (VwGH Ra 2022/02/0142, Stammrechtssatz `ECLI:AT:VWGH:2022:RA2022020142.L02`, Dokumentnummer `JWR_2022020142_20220816L02`):** »Dass ein Fussgänger auf dem Schutzweg stehen bleibt, um ein sich mit unverminderter Geschwindigkeit näherndes Kraftfahrzeug vorbeifahren zu lassen, enthebt den Lenker des Kraftfahrzeuges nicht der
  Verpflichtung, vor dem Schutzstreifen vorschriftsmässig anzuhalten.« (`Verhalten.bleibtAufSchutzwegStehen`.)
* **Zweck der Vorschrift (VwGH 1048/63, 30. 4. 1964, `ECLI:AT:VWGH:1964:1963001048.X01` und `.X02`, Dokumentnummern `JWR_1963001048_19640430X01` und `…X02`; Stammrechtssatz, ebenso VwGH 0002/80):** „Die Vorschrift des § 9 Abs 2 StVO verpflichtet den Fahrzeuglenker nicht unter allen Umständen dazu, vor dem Schutzweg anzuhalten, wenn sich ein Fußgänger auf diesem befindet; Zweck der Vorschrift ist
  vielmehr, einem solchen Fußgänger das ungehinderte und ungefährdete überqueren der Fahrbahn zu ermöglichen. Nur insoweit kommt dem Fußgänger ein "Vorrang" zu.“ (Die Schreibweise „überqueren“ steht so im RIS.)
* **Anhalten, bis das Überqueren möglich ist (VwGH 1114/78, 13. 11. 1978, `ECLI:AT:VWGH:1978:1978001114.X01`, Dokumentnummer `JWR_1978001114_19781113X01`):** „Der im ersten Satz des Absatzes 2 des § 9 ausgedrückte Zweck wird nicht schon dadurch erfüllt, daß das Fahrzeug vor dem Schutzweg überhaupt angehalten wird; vielmehr hat der Lenker das
  Fahrzeug solange angehalten zu belassen, bis dem Fußgänger das ungehinderte und ungefährdete Überqueren der Fahrbahn möglich ist.“
* **Unabhängig von der Geschwindigkeit (VwGH 334/73, 26. 6. 1974, `ECLI:AT:VWGH:1974:1973000334.X02`, Dokumentnummer `JWR_1973000334_19740626X02`):** „Unabhängig von der eingehaltenen Geschwindigkeit erfüllt die tatsächlich eingetretene Gefährdung oder Behinderung eines Fußgängers auf einem Schutzweg (auch mit Schrittgeschwindigkeit) den Tatbestand nach § 9 Abs 2 StVO.“
  (`verstoss_unabhaengig_von_geschwindigkeit`, Definition.) Das Rechtsprechungsbeispiel „zur Seite springen“: VwGH 92/02/0334 (`ECLI:AT:VWGH:1993:1992020334.X01`, Dokumentnummer `JWR_1992020334_19930331X01`): »Mit der Wendung "zur Seite springen" hat der Meldungsleger jedenfalls zum Ausdruck gebracht, daß der Fußgänger infolge der Fahrweise des
  Beschuldigten auf dem Schutzweg die Fahrbahn nicht wie beabsichtigt überqueren konnte. Dies allein erfüllt bereits den Tatbestand des § 9 Abs 2 StVO (Hinweis E 25.2.1988, 87/02/0088).«
* **Der Verzicht des Fußgängers (OGH RS0073449, 11Os186/62, 25. 9. 1962, `ECLI:AT:OGH0002:1962:RS0073449`):** »Ein Verzicht eines Fußgängers, auf sein Vorrecht nach § 9 Abs 2 StVO ist nur anzunehmen, wenn er durch ein völlig unmißverständliches Verhalten des Fußgängers zum Ausdruck kommt, ganz sicher und unzweifelhaft ist, wie etwa, wenn der Fußgänger bei der Annäherung
  eines Fahrzeuges am Gehsteig stehen bleibt, ohne Unsicherheit zu zeigen, von der Fahrbahn wieder auf den Gehsteig zurücktritt oder ein klares Handzeichen, dem sein Verzicht entnommen werden kann, gibt.« (`Verhalten`; die drei Beispiele des Rechtssatzes sind im Modell die Fälle, in denen der Verzicht `ja` ist.)
* **Nicht übertragen: Rechtssätze zu § 35 Abs 4 und zu § 99 Abs 2 lit c.** VwGH 87/02/0095, 86/02/0070 und 85/18/0299 (Stammrechtssatz `ECLI:AT:VWGH:1987:1987020095.X01`, Dokumentnummer `JWR_1987020095_19871216X01`) sagen: »Ist an einer Kreuzung der Verkehr durch Arm- oder Lichtzeichen geregelt, so ist (gemäß § 35 Abs 4 StVO 1960) die Bestimmung des § 9 Abs 2 über das Verhalten bei einem durch Bodenmarkierungen
  kundgemachten Schutzweg nicht anwendbar.« **Die geltende Fassung des § 35 StVO hat nur drei Absätze** (`NOR12146627`); der Rechtssatz bezieht sich auf eine frühere Fassung und wird nicht übertragen (der Wortlaut des § 9 Abs 2 kennt diese Ausnahme nicht). VwGH 98/02/0019 und 92/02/0183 (Stammrechtssatz
  `ECLI:AT:VWGH:2000:1998020019.X02`, Dokumentnummer `JWR_1998020019_20000714X02`) sagen: »Die Behinderung eines Fußgängers auf einem Schutzweg ist nur dann nach § 99 Abs 2 lit c StVO strafbar, wenn besonders gefährliche Verhältnisse (oder besondere Rücksichtslosigkeit) gegeben waren (Hinweis E 27.6.1966, 498/66).« Das geltende § 99 Abs 2c Z 3 nennt die Behinderung ausdrücklich
  (siehe `StVO.Strafen`); der Rechtssatz wird **nicht** übertragen (er stammt vermutlich aus der Zeit vor Abs 2c, die Fassungsgeschichte ist nicht geprüft).

## Spannungen

Keine. Die Rechtssätze füllen Abs 2 aus (wann anzuhalten ist, wann der Verzicht vorliegt) und widersprechen dem Wortlaut nicht. Zwei Rechtssätze beziehen sich auf frühere Fassungen anderer Vorschriften (§ 35, § 99) und werden nicht übertragen (siehe oben).

## Befunde

* **Anhalten nur, wenn es nötig ist (`pflicht_beispiele`):** Wer sich dem Schutzweg nähert, muss das unbehinderte und ungefährdete Überqueren ermöglichen und anhalten, wenn der Fußgänger sonst gehindert oder gefährdet würde (VwGH Ra 2022/02/0142); ist niemand gehindert oder gefährdet, muss er nicht anhalten (VwGH 1048/63).
  Steht der Fußgänger bloß auf dem Schutzweg und lässt das Fahrzeug vorbei, entlastet das den Lenker nicht (`bleibtAufSchutzwegStehen`).
* **Der Verzicht ist eng (`verzicht_nur_unmissverstaendlich`):** Nur ein völlig unmissverständliches Verhalten ist ein Verzicht (Stehenbleiben am Gehsteig ohne Unsicherheit, Zurücktreten auf den Gehsteig, klares Handzeichen); ein anderes oder unklares Verhalten entlastet nicht (Lesart, weil der Rechtssatz „wie etwa“ sagt), und das Stehenbleiben
  auf dem Schutzweg erst recht nicht (VwGH Ra 2022/02/0142).
* **Schutzweg: Behinderung genügt, an der Radfahrerüberfahrt ist sie offen (`ausloeser_beispiele`):** Beim Schutzweg genügt schon die Behinderung des Fußgängers („unbehinderte und ungefährdete“). Bei der Radfahrerüberfahrt nennt Satz 3 nur das „ungefährdete“ Überqueren; ob „In gleicher Weise“ auch das „unbehindert“ des Satzes 1 trägt, ist offen (§ 99 Abs 2c Z 3 nennt die Behinderung dort ausdrücklich). Wird ein Radfahrer
  nur behindert und nicht gefährdet, bleibt das Ergebnis deshalb `offen`; die Gefährdung löst die Pflicht aus, und ohne Behinderung und Gefährdung ist kein Anhalten nötig.
* **Nur Fahrzeuge, die keine Schienenfahrzeuge sind, und nur die genannten Personen (`pflicht_beispiele`):** Für Schienenfahrzeuge regelt Abs 2 nichts (`nichtErfasst`; § 28 Abs 2 StVO gehört nicht in dieses Modul); ein Radfahrer auf dem Schutzweg ist von Abs 2 nicht genannt (`nichtErfasst`, nicht „darf“).
* **Geschwindigkeit: Anhalteweg und Entfernung (`geschwindigkeit_grenze`):** Der Lenker darf sich dem Schutzweg nur so schnell nähern, dass er vor ihm anhalten kann: Grenze beidseitig (Anhalteweg gleich der Entfernung genügt; ein Zentimeter mehr nicht). Die Werte liefert der Aufrufer; das Gesetz und die gelesenen Rechtssätze nennen keine Zahlen. Ob die Anpassung auch gilt, wenn niemand den
  Schutzweg benützt, sagt der Wortlaut nicht ausdrücklich („Zu diesem Zweck“); das Modul prüft die Anpassung für sich und entscheidet nicht darüber.

**Annahmen:** (0) Lesart: Wer den Schutzweg „erkennbar benützen will“, ist wie der behandelt, der ihn betreten hat (siehe Rechtsprechung). (1) Die Wertungen `benuetztOderWill`, `gehindert`, `gefaehrdet` und das Verhalten des Fußgängers entscheidet der Aufrufer; Voreinstellung (wo vorhanden) `offen`. (2) Der Anhalteweg ist ein Parameter (Reaktion und Bremsen); Rechtssätze zum Anhalteweg wurden nicht gelesen. (3) „Fußgänger“ und „Rollschuhfahrer“ sind
nicht weiter bestimmt (die Begriffe stehen in § 2 Abs 1 StVO).

## Nicht modelliert

* Die übrigen Absätze von § 9: Abs 1 (Sperrlinien, Sperrflächen), Abs 3 bis 6 (Haltelinie, „Halt“, Einordnen nach Bodenmarkierungen und Richtungspfeilen), Abs 7 (Aufstellen zum Halten und Parken nach Bodenmarkierungen; vgl. `StVO.HaltenParken`), Abs 8.
* Lichtzeichen (§ 38 StVO; in diesem Lauf aus Umfangsgründen nicht modelliert, siehe `reviews/entwurf-ap178b.md`), Arm- und Lichtzeichen nach §§ 36, 37, die Haftung bei Unfällen auf dem Schutzweg und das Verschulden von Fußgängern (§ 76).
* Die Strafe (`StVO.Strafen`), Schutzweg-Begriff (§ 2 Abs 1 Z 12) und Radfahrerüberfahrt (Z 12a), die Beweisfragen (Zeugenaussage zur Entfernung und Geschwindigkeit).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 9 Abs 2 StVO (Schutzweg, Radfahrerüberfahrt), VwGH Ra 2022/02/0142, 1048/63, 1114/78, 334/73, 92/02/0334, OGH RS0073449 | `pflicht_beispiele`, `verzicht_nur_unmissverstaendlich`, `ausloeser_beispiele`, `geschwindigkeit_grenze`, `kein_ausloeser_kein_anhalten`

namespace AustrianLawLean.StVO.Schutzweg

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Art der Querungsstelle: Schutzweg oder Radfahrerüberfahrt. -/
inductive Querung where
  | schutzweg
  | radfahrerueberfahrt
  deriving DecidableEq, Repr

/-- Wer quert. -/
inductive Person where
  | fussgaenger
  | rollschuhfahrer
  | radfahrer
  deriving DecidableEq, Repr

/-- Abs 2 Satz 1 und 3: Auf dem Schutzweg sind Fußgänger und Rollschuhfahrer genannt, auf der Radfahrerüberfahrt Radfahrer und Rollschuhfahrer.
    * @key 10011336/p9/abs2/satz3 -/
def geschuetzt : Querung → Person → Bool
  | .schutzweg, .fussgaenger => true
  | .schutzweg, .rollschuhfahrer => true
  | .radfahrerueberfahrt, .radfahrer => true
  | .radfahrerueberfahrt, .rollschuhfahrer => true
  | _, _ => false

/-- Das Verhalten der querenden Person (OGH RS0073449: Verzicht auf das Vorrecht, VwGH Ra 2022/02/0142: Stehenbleiben). -/
inductive Verhalten where
  /-- Bleibt bei der Annäherung am Gehsteig stehen, ohne Unsicherheit zu zeigen (Beispiel des Rechtssatzes). -/
  | bleibtAmGehsteigStehen
  /-- Tritt von der Fahrbahn wieder auf den Gehsteig zurück (Beispiel des Rechtssatzes). -/
  | trittZurueck
  /-- Gibt ein klares Handzeichen, dem der Verzicht zu entnehmen ist (Beispiel des Rechtssatzes). -/
  | klaresHandzeichen
  /-- Bleibt auf dem Schutzweg stehen, um das Fahrzeug vorbeifahren zu lassen: kein Verzicht (VwGH Ra 2022/02/0142 `.L02`). -/
  | bleibtAufSchutzwegStehen
  /-- Anderes oder unklares Verhalten: kein Verzicht feststellbar. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Liegt ein Verzicht vor? Nur das völlig unmissverständliche Verhalten (die drei Beispiele des Rechtssatzes) ist `ja`; Stehenbleiben auf dem Schutzweg ist `nein`; anderes oder unklares Verhalten ist `nein`, denn der Rechtssatz nimmt einen Verzicht „nur“ bei völlig
    unmissverständlichem Verhalten an. (Er sagt „wie etwa“: Die drei Beispiele sind nicht abschließend. Ein weiteres, ebenso unmissverständliches Verhalten hat im Modell keinen eigenen Fall; `sonstiges` verneint es, das ist eine **Lesart**, und sie kann zu viel Pflicht ausweisen, nie zu wenig.) -/
def verzicht : Verhalten → Wertung
  | .bleibtAmGehsteigStehen | .trittZurueck | .klaresHandzeichen => ja
  | .bleibtAufSchutzwegStehen => nein
  | .sonstiges => nein

/-- Ergebnis: Welche Pflicht trifft den Lenker nach Abs 2? -/
inductive Pflicht where
  /-- Abs 2 erfasst den Fall nicht (Schienenfahrzeug, oder die Person ist für diese Querungsstelle nicht genannt). -/
  | nichtErfasst
  /-- Niemand befindet sich auf der Querungsstelle oder will sie erkennbar benützen. -/
  | niemandAufQuerung
  /-- Das Überqueren ist auch ohne Anhalten unbehindert und ungefährdet möglich (oder der Fußgänger hat verzichtet). -/
  | keinAnhaltenNoetig
  /-- Der Lenker hat anzuhalten, bis das Überqueren möglich ist. -/
  | anhalten
  /-- Nicht entschieden: eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Was löst die Pflicht aus? Beim Schutzweg die Behinderung oder Gefährdung („unbehinderte und ungefährdete“). Bei der Radfahrerüberfahrt die Gefährdung („ungefährdete“); die bloße Behinderung lässt es `offen`, denn ob „In gleicher Weise“ (Satz 3) das „unbehindert“ des Satzes 1 mitnimmt, sagt der Wortlaut nicht. -/
def ausloeser (q : Querung) (gehindert gefaehrdet : Wertung) : Wertung :=
  match q with
  | .schutzweg => oder gehindert gefaehrdet
  | .radfahrerueberfahrt => oder gefaehrdet (und gehindert offen)

/-- **Muss ich vor dem Schutzweg anhalten?** (§ 9 Abs 2 StVO). `benuetztOderWill`: Die Person befindet sich auf der Querungsstelle oder will sie erkennbar benützen (Wertung). `gehindert` und `gefaehrdet`: Sie würde bei Fortsetzung der Fahrt gehindert oder gefährdet (Wertungen). Der Verzicht
    (`verhalten`) hebt die Pflicht auf, wenn er `ja` ist (nur unmissverständliches Verhalten). `offen`, wenn eine Wertung offen bleibt und die Pflicht nicht schon entfällt.
    * @key 10011336/p9/abs2/satz1 -/
def pflicht (schienenfahrzeug : Bool) (q : Querung) (p : Person) (benuetztOderWill gehindert gefaehrdet : Wertung) (verhalten : Verhalten) : Pflicht :=
  if schienenfahrzeug || !geschuetzt q p then .nichtErfasst
  else
    match benuetztOderWill with
    | .nein => .niemandAufQuerung
    | w =>
      match und w (und (ausloeser q gehindert gefaehrdet) (nicht (verzicht verhalten))) with
      | .ja => .anhalten
      | .nein => .keinAnhaltenNoetig
      | .offen => .offen

/-- § 9 Abs 2 Satz 2: Der Lenker darf sich nur so schnell nähern, dass er vor dem Schutzweg anhalten kann: Der Anhalteweg (Reaktion und Bremsen, in Zentimetern; Parameter des Aufrufers) ist höchstens die Entfernung zum Schutzweg.
    * @key 10011336/p9/abs2/satz2 -/
def geschwindigkeitAngepasst (anhaltewegCm entfernungCm : Nat) : Bool := anhaltewegCm ≤ entfernungCm

/-- Ausgewiesen (Definition, kein Befund; VwGH 334/73 `.X02`): Der Tatbestand der tatsächlichen Gefährdung oder Behinderung hängt nicht von der Geschwindigkeit ab; die Funktion liest die Geschwindigkeit nicht. -/
def verstoss (gefaehrdetOderBehindertTatsaechlich : Wertung) (_geschwindigkeitKmh : Nat) : Wertung := gefaehrdetOderBehindertTatsaechlich

/-- Ausgewiesen (Definition): Mit Schrittgeschwindigkeit oder schneller kommt dasselbe heraus. -/
theorem verstoss_unabhaengig_von_geschwindigkeit (w : Wertung) (a b : Nat) : verstoss w a = verstoss w b := rfl

/-- Befund (Pflicht): Anhalten bei Behinderung oder Gefährdung; nicht bei keiner von beiden; offen bei offener Gefährdung; Verzicht und Stehenbleiben; Schienenfahrzeug und Radfahrer auf dem Schutzweg nicht erfasst; niemand auf dem Schutzweg. -/
theorem pflicht_beispiele :
    pflicht false .schutzweg .fussgaenger ja ja nein .sonstiges = .anhalten ∧
    pflicht false .schutzweg .fussgaenger ja nein ja .sonstiges = .anhalten ∧
    pflicht false .schutzweg .fussgaenger ja nein nein .sonstiges = .keinAnhaltenNoetig ∧
    pflicht false .schutzweg .fussgaenger ja nein offen .sonstiges = .offen ∧
    pflicht false .schutzweg .fussgaenger ja ja nein .bleibtAmGehsteigStehen = .keinAnhaltenNoetig ∧
    pflicht false .schutzweg .fussgaenger ja ja nein .bleibtAufSchutzwegStehen = .anhalten ∧
    pflicht false .schutzweg .fussgaenger nein ja ja .sonstiges = .niemandAufQuerung ∧
    pflicht false .schutzweg .fussgaenger offen ja nein .sonstiges = .offen ∧
    pflicht true .schutzweg .fussgaenger ja ja ja .sonstiges = .nichtErfasst ∧
    pflicht false .schutzweg .radfahrer ja ja ja .sonstiges = .nichtErfasst ∧
    pflicht false .schutzweg .rollschuhfahrer ja nein ja .sonstiges = .anhalten := by
  decide

/-- Befund (Verzicht): Nur unmissverständliches Verhalten entlastet: ein anderes oder unklares Verhalten lässt die Pflicht bestehen (`anhalten`, wenn die Gefährdung `ja` ist); ist der Auslöser offen, bleibt es `offen`. -/
theorem verzicht_nur_unmissverstaendlich :
    pflicht false .schutzweg .fussgaenger ja nein ja .sonstiges = .anhalten ∧ pflicht false .schutzweg .fussgaenger ja nein ja .bleibtAufSchutzwegStehen = .anhalten ∧
    pflicht false .schutzweg .fussgaenger ja nein ja .trittZurueck = .keinAnhaltenNoetig ∧ pflicht false .schutzweg .fussgaenger ja nein ja .klaresHandzeichen = .keinAnhaltenNoetig ∧
    pflicht false .schutzweg .fussgaenger ja nein offen .sonstiges = .offen := by
  decide

/-- Befund (Auslöser): Beim Schutzweg löst auch die bloße Behinderung die Pflicht aus; bei der Radfahrerüberfahrt löst die Gefährdung sie aus, die bloße Behinderung lässt es `offen`, und ohne beides ist kein Anhalten nötig. -/
theorem ausloeser_beispiele :
    ausloeser .schutzweg ja nein = ja ∧ ausloeser .radfahrerueberfahrt ja nein = offen ∧ ausloeser .radfahrerueberfahrt nein ja = ja ∧
    ausloeser .schutzweg nein nein = nein ∧ ausloeser .radfahrerueberfahrt nein nein = nein ∧ ausloeser .radfahrerueberfahrt offen nein = offen ∧
    ausloeser .radfahrerueberfahrt nein offen = offen ∧
    pflicht false .radfahrerueberfahrt .radfahrer ja ja nein .sonstiges = .offen ∧
    pflicht false .radfahrerueberfahrt .radfahrer ja nein nein .sonstiges = .keinAnhaltenNoetig ∧
    pflicht false .radfahrerueberfahrt .radfahrer ja nein ja .sonstiges = .anhalten := by
  decide

/-- Befund (Geschwindigkeit): Grenze beidseitig: Anhalteweg gleich Entfernung genügt, ein Zentimeter mehr nicht. -/
theorem geschwindigkeit_grenze :
    geschwindigkeitAngepasst 2500 2500 = true ∧ geschwindigkeitAngepasst 2501 2500 = false ∧ geschwindigkeitAngepasst 2499 2500 = true := by
  decide

/-- Hauptsatz: Wird die Pflicht verneint (`nein`) weil niemand gehindert oder gefährdet wird, bleibt es dabei, auch wenn der Fußgänger sich anders verhält (Verzicht ist dann ohne Bedeutung); verlangt wird dafür, dass die Auslöser `nein` sind.
    Beispiel: `pflicht_beispiele`. -/
theorem kein_ausloeser_kein_anhalten (v : Verhalten) :
    pflicht false .schutzweg .fussgaenger ja nein nein v = .keinAnhaltenNoetig := by
  cases v <;> decide

end AustrianLawLean.StVO.Schutzweg
