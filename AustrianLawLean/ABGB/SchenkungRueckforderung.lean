import AustrianLawLean.Grundlagen.Wertung

/-!
# Schenkung: Dürftigkeit, Unterhaltsverkürzung, Gläubiger, nachgeborene Kinder und Erben (§§ 947, 950, 953, 954, 955 ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 947 (`NOR12018673`), § 950 (`NOR12018676`), § 953 (`NOR12018679`), § 954 (`NOR12018680`), § 955 (`NOR12018681`). Die Vorschriften §§ 948 und 949 (grober Undank) liegen schon in `Erbunwuerdigkeit`; die §§ 951, 952 und 956, auf die der Text und die Rechtssätze verweisen, kommen in der geltenden Fassung des RIS nicht vor (Abfragen am 14. 12. 2026 mit `ris.py`, „Nichts gefunden“). Die Regeln über die Schenkung selbst (§§ 939 bis 946) stehen in `Schenkung`.

Zitate:
* **§ 947 ABGB:** „Geräth der Geschenkgeber in der Folge in solche Dürftigkeit, daß es ihm an dem nöthigen Unterhalte gebricht; so ist er befugt, jährlich von dem geschenkten Betrage die gesetzlichen Zinsen, in so weit die geschenkte Sache, oder derselben Werth noch vorhanden ist, und ihm der nöthige Unterhalt mangelt, von dem Beschenkten zu fordern, wenn sich anders dieser nicht selbst in gleich dürftigen Umständen befindet. Aus mehrern Geschenknehmern ist der frühere nur in so weit verbunden, als die Beyträge der spätern zum Unterhalte nicht zureichen.“
* **§ 950 ABGB:** „Wer jemanden den Unterhalt zu reichen schuldig ist, kann dessen Recht durch Beschenkung eines Dritten nicht verletzen. Der auf solche Art Verkürzte ist befugt, den Beschenkten um die Ergänzung desjenigen zu belangen, was ihm der Schenkende nun nicht mehr zu leisten vermag. Bey mehrern Geschenknehmern ist die obige (§. 947) Vorschrift anzuwenden.“
* **§ 953 ABGB:** „Unter eben dieser (§. 952) Beschränkung können auch diejenigen Geschenke zurückgefordert werden, wodurch die zur Zeit der Schenkung schon vorhandenen Gläubiger verkürzt worden sind. Auf Gläubiger, deren Forderungen jünger sind, als die Schenkung, erstreckt sich dieses Recht nur dann, wenn der Beschenkte eines hinterlistigen Einverständnisses überwiesen werden kann.“
* **§ 954 ABGB:** „Dadurch, daß einem kinderlosen Geschenkgeber nach geschlossenem Schenkungsvertrage Kinder geboren werden, erwächst weder ihm, noch den nachgebornen Kindern das Recht, die Schenkung zu widerrufen. Doch kann er, oder das nachgeborne Kind, im Nothfalle sowohl gegen den Beschenkten, als gegen dessen Erben das oben angeführte Recht auf die gesetzlichen Zinsen des geschenkten Betrages geltend machen (§. 947).“
* **§ 955 ABGB:** „Hat der Geschenkgeber dem Beschenkten eine Unterstützung in gewissen Fristen zugesichert, so erwächst für die Erben derselben weder ein Recht, noch eine Verbindlichkeit; es müßte denn in dem Schenkungsvertrage ausdrücklich anders bedungen worden seyn.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz, mit Text: § 947 (6 Treffer), § 950 (9 Treffer): alle gelesen. § 953, § 954 und § 955: je 0 Treffer. Nicht abgefragt: VwGH und VfGH.
* **§ 947, OGH RS0121550** (`ECLI:AT:OGH0002:2006:RS0121550`): Bei der Prüfung, ob sich der Geschenknehmer nicht „in gleich dürftigen Umständen“ befindet wie der widerrufende Geschenkgeber, sei »als Belastungsgrenze mangels besonderer Bedürfnisse des Geschenknehmers der Ausgleichszulagenrichtsatz anzusehen«. Das Modell führt „gleich dürftig“ als Wertung (`ja`, `nein`, `offen`) und rechnet den Richtsatz nicht.
* **§ 947, OGH RS0121546** (`ECLI:AT:OGH0002:2006:RS0121546`): Ansprüche nach § 947 seien wie andere vermögensrechtliche Ansprüche gegen Dritte zu behandeln, die ein Elternteil zur Deckung seines Bedarfs einsetzen kann; ein Unterhaltsanspruch gegen Kinder komme nur »im Umfang der verbleibenden« Bedarfslücke in Betracht. Das Modell führt den fehlenden Unterhalt als Eingabe.
* **§ 947, OGH RS0018836** (`ECLI:AT:OGH0002:1954:RS0018836`): »Der Beschenkte hat den Nachweis zu erbringen, daß er im entscheidenden Zeitpunkt nicht mehr bereichert war.« Das Modell nimmt den noch vorhandenen Wert als festgestellte Eingabe; wer ihn beweisen muss, ist nicht modelliert. **RS0018841** (`ECLI:AT:OGH0002:1973:RS0018841`): Der Umfang der Haftung des gutgläubigen Empfängers einer unentgeltlichen Leistung entspreche jenem des Beschenkten im Falle des Widerrufs nach den §§ 947, 949 und 952; Bereicherung liege vor, wenn der Empfänger »noch im Besitz eines Vermögensvorteiles ist«. **RS0024104**: Im Zweifel sei der Unterschiedsbetrag zwischen wahrem Wert und Gegenleistung geschenkt; der Widerruf betreffe nur den »überschiessenden Betrag«. Gemischte Schenkung nicht modelliert. **RS0121545** (Bindung Dritter durch Bescheide): ohne Aussage zu § 947.
* **§ 950, OGH RS0033196** (`ECLI:AT:OGH0002:1977:RS0033196`): § 950 räume dem verkürzten Unterhaltsberechtigten das Recht ein, »die Schenkung so weit zu widerrufen, als es notwendig ist, um die Unterhaltsleistung auf jene Höhe zu bringen, zu der der Geschenkgeber ohne die Schenkung verpflichtet wäre.« Das Modell rechnet die Ergänzung als Unterschied (`ergaenzung950Cent`).
* **§ 950, OGH RS0033192** (`ECLI:AT:OGH0002:1992:RS0033192`, 8Ob516/92): § 950 umfasse den Rückstand wie den künftigen Unterhalt, es könnten aber »nur die den letzten drei Jahren vor Klagsführung fällig gewordenen Beträge begehrt werden«. **RS0033185** (`ECLI:AT:OGH0002:1992:RS0033185`): § 950 greife auch, wenn der bestehende Unterhaltsanspruch nicht einbringlich gemacht werden kann; »Vorweg hat allerdings der Unterhaltsberechtigte alle ihm zumutbaren Mittel zur Hereinbringung des Unterhaltsforderung beim Schuldner auszuschöpfen (Subsidiarität der Schenkungsanfechtung).« **RS0033204**: Es genüge, dass der Kläger grundsätzlich einen gesetzlichen Unterhaltsanspruch hatte; ein durch Entscheidung bestimmter Geldunterhalt sei nicht nötig. **RS0033210**: Die Aufzählung des § 1487 ABGB sei taxativ; der Anspruch auf Schenkungsanfechtung nach § 950 unterliege »der allgemeinen Verjährungsfrist von dreißig Jahren.« Die Dreijahresgrenze und die Verjährung sind nicht modelliert.
* **§ 950, OGH RS0120080** (`ECLI:AT:OGH0002:2005:RS0120080`), **RS0025490** (Dienstleistungen des Vaters), **RS0001968** (Verzugsfolgen), **RS0019058** (Revisionsbeschränkung): je gelesen; zu § 950 nur im Zusammenhang mit Hofübergabe, Dienstleistungen, Zahlung und Revision. Nicht modelliert.

## Spannungen

**Wortlautfragen, die das Modell offenlässt:**
* § 947: Der Text gibt die jährlichen Zinsen, „in so weit die geschenkte Sache, oder derselben Werth noch vorhanden ist, und ihm der nöthige Unterhalt mangelt“. Ob der Mangel am Unterhalt Voraussetzung ist oder den Betrag auf die Lücke begrenzt, sagt der Wortlaut nicht; das Modell führt beide Lesarten (`LesartMangel`, `lesarten_mangel_weichen_nur_ab`). Die gelesenen Rechtssätze äußern sich dazu nicht (RS0121546 spricht von der „Bedarfslücke“ nur im Zusammenhang mit Unterhalt gegen Kinder).
* § 947: Die „gesetzlichen Zinsen“ sind nach § 1000 Abs 1 ABGB vier vom Hundert auf ein Jahr (am RIS gelesen, hier nicht als Norm des Pakets erfasst); das Modell nimmt den Zinssatz als Eingabe in Prozent und rundet ab (ganze Cent).
* § 950 sagt nichts über die Subsidiarität gegenüber dem Anspruch gegen den Schenkenden; RS0033185 verlangt, dass der Unterhaltsberechtigte zuerst alle zumutbaren Mittel ausschöpft. Das Modell führt es als Wertung `mittelAusgeschoepft` und trennt es vom Wortlaut.
* § 950: Der Wortlaut sagt nichts über eine Frist; RS0033192 begrenzt die Rückstände auf drei Jahre vor Klagsführung, RS0033210 nennt 30 Jahre Verjährung für die Anfechtung. Nicht modelliert.
* § 953 verweist für die Beschränkung auf § 952, der in der geltenden Fassung des RIS nicht enthalten ist; die Beschränkung ist nicht modelliert und steht im Ausgang als Vorbehalt (`rueckforderbarVorbehaltlich952`).
* § 953: „zur Zeit der Schenkung schon vorhandenen“ und „jünger, als die Schenkung“ lassen den Fall der Forderung am selben Tag offen; das Modell zählt einen gleichen Tag zu den vorhandenen Forderungen (Annahme, `gleicher_tag_vorhanden`).
* § 955: „für die Erben derselben“; das Modell liest „derselben“ als die Vertragsparteien (Geschenkgeber und Beschenkter), also Recht und Verbindlichkeit der Erben beider Seiten. Der Wortlaut sagt nicht ausdrücklich, auf wen sich „derselben“ bezieht.

## Befunde

* **§ 947: Der Anspruch des in Dürftigkeit geratenen Geschenkgebers ist der Zinsbetrag aus dem noch vorhandenen Teil des Geschenks (`anspruch947_aus_vorhandenem`); er verschwindet, wenn der Beschenkte in gleich dürftigen Umständen ist, nur wenn dies feststeht, sonst bleibt es offen (`gleich_duerftig_ja_kein_anspruch`, `offen_bleibt_offen`); ist der Betrag null, kommt es auf die Wertung nicht an (`betrag_null_kein_anspruch`); die Lesarten über den Mangel weichen nur ab, wenn der fehlende Unterhalt zwischen null und dem Zinsbetrag liegt (`lesarten_mangel_weichen_nur_ab`, `mangel_beispiele`).**
* **§ 947 Satz 2, § 950 Satz 3: Bei mehreren Geschenknehmern trifft es zuerst die späteren, der frühere zahlt nur, soweit deren Beiträge nicht reichen (`frueherer_nur_nach_spaeterem`); die Summe der Beiträge ist der Bedarf, höchstens die Summe der Kapazitäten (`verteile_summe`).**
* **§ 950: Die Ergänzung ist der Unterschied zwischen dem Unterhalt ohne und mit der Schenkung (`ergaenzung_differenz`); nach der Rechtsprechung greift sie erst, wenn zumutbare Mittel ausgeschöpft sind (`ausgang950_gdw`, `mittel_nicht_ausgeschoepft`); ohne Verkürzung gibt es nichts (`keine_verkuerzung_keine_ergaenzung`).**
* **§ 953: Eine Rückforderung ist bei vorhandenen Forderungen vorbehaltlich § 952 möglich, bei jüngeren nur mit hinterlistigem Einverständnis (`aeltere_vorbehalt`, `juengere_nur_mit_einverstaendnis`); gleicher Tag zählt als vorhanden (`gleicher_tag_vorhanden`); ohne Verkürzung keine Aussage (`ohne_verkuerzung_nicht_erfasst`).**
* **§ 954: Die Geburt eines Kindes begründet in keinem Fall ein Widerrufsrecht (`kein_widerruf_bei_geburt`); im Notfall besteht der Anspruch auf die Zinsen wie nach § 947, gegen den Beschenkten und seine Erben (`notfall_zinsanspruch`, `zinsanspruch_auch_gegen_erben`).**
* **§ 955: Die zugesicherte Unterstützung in Fristen geht auf die Erben weder als Recht noch als Verbindlichkeit über, wenn nichts ausdrücklich anderes bedungen ist, und nur dann (`uebergang955_gdw`).**

**Annahmen:** (1) Der geschenkte Betrag, der noch vorhandene Wert, der fehlende Unterhalt, der geschuldete und der leistbare Unterhalt, der Zinssatz, die Zeitpunkte der Forderung und der Schenkung (als Tageszahl) und alle übrigen Voraussetzungen ohne Wertung sind Tatsachen und Eingaben. (2) ‚Gleich dürftig‘, ‚zumutbare Mittel ausgeschöpft‘, ‚hinterlistiges Einverständnis‘ und ‚Nothfall‘ sind Wertungen (`ja`, `nein`, `offen`). (3) Beträge in ganzen Cent; Zinsen werden abgerundet. (4) Die Geschenkgeber sind in der Reihenfolge von der spätesten zur frühesten Schenkung geordnet, wenn `verteile` angewandt wird. (5) `nichtErfasst` heißt nur: Die Vorschrift trifft keine Aussage.

## Nicht modelliert

* § 947: Belastungsgrenze des Beschenkten (RS0121550), Beweislast für den Wegfall der Bereicherung (RS0018836), Umfang der Bereicherung (RS0018841), Zusammenspiel mit dem Kindesunterhalt (RS0121546), gemischte Schenkung (RS0024104).
* § 950: Frist von drei Jahren (RS0033192), Verjährung (RS0033210), Einzelfälle (RS0120080, RS0025490).
* § 953: die Beschränkung nach § 952 (nicht im RIS), das Verhältnis zur Anfechtung nach §§ 438 ff EO (bis 30. Juni 2021 Anfechtungsordnung; unentgeltliche Verfügungen: `EO/Anfechtungsgruende439`), Beweis des hinterlistigen Einverständnisses.
* §§ 954, 955: Voraussetzungen des Notfalls im Einzelnen, Auslegung der „gewissen Fristen“.
* Widerruf wegen groben Undanks (§§ 948, 949): siehe `Erbunwuerdigkeit`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 947, 950, 953, 954, 955 ABGB, OGH RS0121550, RS0121546 | `lesarten_mangel_weichen_nur_ab`, `verteile_summe`, `frueherer_nur_nach_spaeterem`

namespace AustrianLawLean.ABGB.SchenkungRueckforderung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Dürftigkeit des Geschenkgebers (§ 947 ABGB) -/

/-- Wie der Wortlaut „in so weit … und ihm der nöthige Unterhalt mangelt“ gelesen wird. -/
inductive LesartMangel where
  /-- Der Mangel am Unterhalt ist Voraussetzung; der Anspruch hat die Höhe der Zinsen aus dem vorhandenen Betrag. -/
  | mangelAlsVoraussetzung
  /-- Der Mangel am Unterhalt begrenzt zugleich die Höhe des Anspruchs. -/
  | mangelAlsGrenze
  deriving DecidableEq, Repr

/-- Die Lage des Geschenkgebers nach der Schenkung (§ 947). Keine Voreinstellungen. -/
structure Duerftigkeit where
  /-- „in der Folge“: Die Dürftigkeit trat nach dem Schenkungsvertrag ein. -/
  nachtraeglich : Bool
  /-- Geschenkter Betrag in Cent. -/
  geschenktCent : Nat
  /-- Wert der Sache oder ihr Wert in Cent, der noch vorhanden ist. -/
  nochVorhandenCent : Nat
  /-- Jährlich fehlender nötiger Unterhalt des Geschenkgebers in Cent. -/
  fehlenderUnterhaltCent : Nat
  /-- Gesetzliche Zinsen in Prozent auf ein Jahr (Eingabe). -/
  zinssatzProzent : Nat
  /-- Der Beschenkte befindet sich „selbst in gleich dürftigen Umständen“ (Wertung). -/
  beschenkterGleichDuerftig : Wertung
  deriving DecidableEq, Repr

/-- Ausgang nach § 947 Satz 1. -/
inductive Ausgang947 where
  /-- Anspruch auf jährlich diesen Betrag (Cent). -/
  | anspruchCent (jaehrlichCent : Nat)
  /-- Kein Anspruch (Betrag null oder der Beschenkte ist gleich dürftig). -/
  | keinAnspruch
  /-- Es hängt an der offenen Wertung. -/
  | offen
  /-- § 947 trifft keine Aussage (die Dürftigkeit bestand schon beim Vertrag). -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- Die Zinsen aus dem noch vorhandenen Teil des geschenkten Betrages, jährlich, in Cent (abgerundet). -/
def zinsenAusVorhandenemCent (d : Duerftigkeit) : Nat :=
  min d.geschenktCent d.nochVorhandenCent * d.zinssatzProzent / 100

/-- Der Betrag nach der gewählten Lesart. -/
def betrag947 (l : LesartMangel) (d : Duerftigkeit) : Nat :=
  match l with
  | .mangelAlsVoraussetzung => if 0 < d.fehlenderUnterhaltCent then zinsenAusVorhandenemCent d else 0
  | .mangelAlsGrenze => min (zinsenAusVorhandenemCent d) d.fehlenderUnterhaltCent

/-- § 947 Satz 1: Gerät der Geschenkgeber in der Folge in solche Dürftigkeit, dass es ihm am nötigen Unterhalt gebricht, kann er jährlich von
    dem geschenkten Betrag die gesetzlichen Zinsen fordern, soweit die Sache oder ihr Wert noch vorhanden ist und ihm der Unterhalt mangelt,
    wenn sich der Beschenkte nicht selbst in gleich dürftigen Umständen befindet. Feststehend schlägt offen: Ist der Betrag null, kommt es
    auf die Wertung nicht an. -/
def anspruch947 (l : LesartMangel) (d : Duerftigkeit) : Ausgang947 :=
  if !d.nachtraeglich then .nichtErfasst
  else if betrag947 l d = 0 then .keinAnspruch
  else match d.beschenkterGleichDuerftig with
    | .ja => .keinAnspruch
    | .nein => .anspruchCent (betrag947 l d)
    | .offen => .offen

/-- **Befund (§ 947 Satz 1):** Der Anspruch ist, wenn der Beschenkte nicht gleich dürftig ist, der Zinsbetrag aus dem vorhandenen Teil des
    Geschenks (bei Mangel als Voraussetzung und einem Mangel über null). -/
theorem anspruch947_aus_vorhandenem (d : Duerftigkeit) (hn : d.nachtraeglich = true) (hw : d.beschenkterGleichDuerftig = .nein)
    (hm : 0 < d.fehlenderUnterhaltCent) (hz : 0 < zinsenAusVorhandenemCent d) :
    anspruch947 .mangelAlsVoraussetzung d = .anspruchCent (zinsenAusVorhandenemCent d) := by
  simp [anspruch947, betrag947, hn, hw, hm, Nat.pos_iff_ne_zero.mp hz]

/-- **Befund (§ 947 Satz 1):** Ist der Beschenkte feststehend in gleich dürftigen Umständen, besteht kein Anspruch. -/
theorem gleich_duerftig_ja_kein_anspruch (l : LesartMangel) (d : Duerftigkeit) (hn : d.nachtraeglich = true)
    (hw : d.beschenkterGleichDuerftig = .ja) : anspruch947 l d = .keinAnspruch := by
  unfold anspruch947
  simp [hn, hw]

/-- **Befund (§ 947, offen):** Ist „gleich dürftig“ offen und ein Betrag zu fordern, bleibt es offen. -/
theorem offen_bleibt_offen (l : LesartMangel) (d : Duerftigkeit) (hn : d.nachtraeglich = true)
    (hw : d.beschenkterGleichDuerftig = .offen) (hb : betrag947 l d ≠ 0) : anspruch947 l d = .offen := by
  simp [anspruch947, hn, hw, hb]

/-- **Befund (§ 947, feststehend schlägt offen):** Ist der Betrag null, gibt es keinen Anspruch, auch wenn die Wertung offen ist. -/
theorem betrag_null_kein_anspruch (l : LesartMangel) (d : Duerftigkeit) (hn : d.nachtraeglich = true)
    (hb : betrag947 l d = 0) : anspruch947 l d = .keinAnspruch := by
  simp [anspruch947, hn, hb]

/-- **Befund (Lesarten zu § 947):** Die Lesarten weichen nur ab, wenn der fehlende Unterhalt über null und unter dem Zinsbetrag liegt. -/
theorem lesarten_mangel_weichen_nur_ab (d : Duerftigkeit) (h : betrag947 .mangelAlsVoraussetzung d ≠ betrag947 .mangelAlsGrenze d) :
    0 < d.fehlenderUnterhaltCent ∧ d.fehlenderUnterhaltCent < zinsenAusVorhandenemCent d := by
  simp only [betrag947] at h
  split at h <;> omega

/-- Beispiele: 10 000 Euro geschenkt, 6 000 Euro noch vorhanden, 4 Prozent, also 240 Euro Zinsen im Jahr; fehlender Unterhalt 100 Euro
    (die Lesarten weichen ab), 0 Euro (beide kein Betrag), 300 Euro (beide 240 Euro). -/
theorem mangel_beispiele :
    betrag947 .mangelAlsVoraussetzung ⟨true, 1000000, 600000, 10000, 4, .nein⟩ = 24000 ∧
    betrag947 .mangelAlsGrenze ⟨true, 1000000, 600000, 10000, 4, .nein⟩ = 10000 ∧
    betrag947 .mangelAlsVoraussetzung ⟨true, 1000000, 600000, 0, 4, .nein⟩ = 0 ∧
    betrag947 .mangelAlsGrenze ⟨true, 1000000, 600000, 30000, 4, .nein⟩ = 24000 ∧
    anspruch947 .mangelAlsGrenze ⟨true, 1000000, 600000, 10000, 4, .nein⟩ = .anspruchCent 10000 ∧
    anspruch947 .mangelAlsGrenze ⟨true, 1000000, 600000, 10000, 4, .ja⟩ = .keinAnspruch ∧
    anspruch947 .mangelAlsGrenze ⟨true, 1000000, 600000, 10000, 4, .offen⟩ = .offen ∧
    anspruch947 .mangelAlsGrenze ⟨false, 1000000, 600000, 10000, 4, .nein⟩ = .nichtErfasst := by
  decide

/-! ## Mehrere Geschenknehmer (§ 947 Satz 2, § 950 Satz 3 ABGB) -/

/-- § 947 Satz 2: Aus mehreren Geschenknehmern ist der frühere nur insoweit verbunden, als die Beiträge der späteren zum Unterhalt nicht
    zureichen. Die Liste enthält die Kapazitäten (Cent) von der spätesten zur frühesten Schenkung; Ergebnis: die Beiträge in derselben
    Reihenfolge. -/
def verteile : Nat → List Nat → List Nat
  | _, [] => []
  | b, k :: ks => min b k :: verteile (b - min b k) ks

/-- **Befund (§ 947 Satz 2):** Die Beiträge ergeben den Bedarf, höchstens die Summe der Kapazitäten. -/
theorem verteile_summe (ks : List Nat) : ∀ b, (verteile b ks).sum = min b ks.sum := by
  induction ks with
  | nil => intro b; simp [verteile]
  | cons k ks ih =>
    intro b
    simp only [verteile, List.sum_cons, ih]
    omega

/-- **Befund (§ 947 Satz 2):** Der frühere Geschenknehmer zahlt nur, wenn der spätere seine Kapazität ausgeschöpft hat. -/
theorem frueherer_nur_nach_spaeterem (b spaeter frueher : Nat) :
    verteile b [spaeter, frueher] = [min b spaeter, min (b - min b spaeter) frueher] ∧
      (0 < min (b - min b spaeter) frueher → min b spaeter = spaeter) := by
  refine ⟨by simp [verteile], ?_⟩
  omega

/-- Beispiele: Bedarf 100 Euro, späterer kann 60, früherer 70 Euro tragen: 60 und 40; Bedarf 50: 50 und 0; Bedarf 200: 60 und 70. -/
theorem verteile_beispiele :
    verteile 10000 [6000, 7000] = [6000, 4000] ∧ verteile 5000 [6000, 7000] = [5000, 0] ∧ verteile 20000 [6000, 7000] = [6000, 7000] := by
  decide

/-! ## Verkürzung des schuldigen Unterhalts (§ 950 ABGB) -/

/-- Die Ergänzung, die der Verkürzte vom Beschenkten fordern kann: der Unterhalt, den der Geschenkgeber ohne die Schenkung schuldete,
    abzüglich dessen, was er nun noch leisten kann (RS0033196). -/
def ergaenzung950Cent (geschuldetOhneSchenkungCent leistbarNachSchenkungCent : Nat) : Nat :=
  geschuldetOhneSchenkungCent - leistbarNachSchenkungCent

/-- Ausgang nach § 950 mit der Rechtsprechung zur Subsidiarität (RS0033185). -/
inductive Ausgang950 where
  /-- Der Verkürzte ist befugt, den Beschenkten um diese Ergänzung zu belangen (Cent). -/
  | ergaenzungCent (betragCent : Nat)
  /-- Der Unterhalt ist nicht verkürzt: nichts zu ergänzen. -/
  | keineVerkuerzung
  /-- Der Verkürzte hat nicht alle zumutbaren Mittel ausgeschöpft: nach RS0033185 (noch) keine Ergänzung. -/
  | subsidiaerNichtAusgeschoepft
  /-- Es hängt an der offenen Wertung. -/
  | offen
  /-- § 950 trifft keine Aussage (kein Dritter wurde beschenkt). -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 950: Wer jemandem den Unterhalt zu reichen schuldig ist, kann dessen Recht durch Beschenkung eines Dritten nicht verletzen; der
    Verkürzte kann den Beschenkten um die Ergänzung belangen, nach der Rechtsprechung (RS0033185) erst, wenn er alle zumutbaren Mittel
    zur Hereinbringung ausgeschöpft hat. Feststehend schlägt offen: Ohne Verkürzung ist die Wertung bedeutungslos. -/
def ausgang950 (dritterBeschenkt : Bool) (geschuldetOhneSchenkungCent leistbarNachSchenkungCent : Nat)
    (mittelAusgeschoepft : Wertung) : Ausgang950 :=
  if !dritterBeschenkt then .nichtErfasst
  else if geschuldetOhneSchenkungCent ≤ leistbarNachSchenkungCent then .keineVerkuerzung
  else match mittelAusgeschoepft with
    | .ja => .ergaenzungCent (ergaenzung950Cent geschuldetOhneSchenkungCent leistbarNachSchenkungCent)
    | .nein => .subsidiaerNichtAusgeschoepft
    | .offen => .offen

/-- **Befund (§ 950):** Die Ergänzung ist der Unterschied zwischen dem Unterhalt ohne und mit der Schenkung, und nur so weit, als er
    positiv ist. -/
theorem ergaenzung_differenz (g l : Nat) :
    ergaenzung950Cent g l + min g l = g ∧ (l < g → 0 < ergaenzung950Cent g l) ∧ (g ≤ l → ergaenzung950Cent g l = 0) := by
  unfold ergaenzung950Cent
  omega

/-- **Befund (§ 950):** Die Ergänzung greift genau dann, wenn ein Dritter beschenkt wurde, der Unterhalt verkürzt ist und die zumutbaren
    Mittel ausgeschöpft sind. -/
theorem ausgang950_gdw (g l : Nat) :
    ausgang950 true g l .ja = .ergaenzungCent (g - l) ↔ l < g := by
  unfold ausgang950 ergaenzung950Cent
  by_cases h : g ≤ l <;> simp [h] <;> omega

/-- **Befund (§ 950, Rechtsprechung RS0033185):** Sind die zumutbaren Mittel nicht ausgeschöpft, gibt es (noch) keine Ergänzung. -/
theorem mittel_nicht_ausgeschoepft (g l : Nat) (h : l < g) : ausgang950 true g l .nein = .subsidiaerNichtAusgeschoepft := by
  have : ¬ g ≤ l := by omega
  simp [ausgang950, this]

/-- **Befund (§ 950, Grenze):** Ohne Verkürzung gibt es nichts zu ergänzen, auch wenn die Wertung offen ist. -/
theorem keine_verkuerzung_keine_ergaenzung (g l : Nat) (h : g ≤ l) (w : Wertung) : ausgang950 true g l w = .keineVerkuerzung := by
  simp [ausgang950, h]

/-- Beispiele (alle Ausgänge): geschuldet 500 Euro, leistbar 200 Euro. -/
theorem ausgang950_beispiele :
    ausgang950 true 50000 20000 .ja = .ergaenzungCent 30000 ∧ ausgang950 true 50000 20000 .nein = .subsidiaerNichtAusgeschoepft ∧
    ausgang950 true 50000 20000 .offen = .offen ∧ ausgang950 true 50000 50000 .ja = .keineVerkuerzung ∧
    ausgang950 true 50000 49999 .ja = .ergaenzungCent 1 ∧ ausgang950 false 50000 20000 .ja = .nichtErfasst := by
  decide

/-! ## Gläubiger (§ 953 ABGB) -/

/-- Ausgang nach § 953. -/
inductive Ausgang953 where
  /-- Die Schenkung kann zurückgefordert werden, vorbehaltlich der Beschränkung des § 952 (nicht modelliert, siehe Spannungen). -/
  | rueckforderbarVorbehaltlich952
  /-- Die Forderung ist jünger als die Schenkung und das hinterlistige Einverständnis steht nicht fest (nein). -/
  | ausgeschlossen
  /-- Es hängt an der offenen Wertung. -/
  | offen
  /-- § 953 trifft keine Aussage (der Gläubiger wurde nicht verkürzt). -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 953: Geschenke können zurückgefordert werden, wodurch die zur Zeit der Schenkung schon vorhandenen Gläubiger verkürzt worden sind;
    für jüngere Forderungen nur, wenn der Beschenkte eines hinterlistigen Einverständnisses überwiesen werden kann. Zeitpunkte als Tageszahl;
    ein gleicher Tag zählt als vorhanden. -/
def ausgang953 (gl verkuerzt : Bool) (forderungTag schenkungTag : Nat) (hinterlistigesEinverstaendnis : Wertung) : Ausgang953 :=
  if !gl || !verkuerzt then .nichtErfasst
  else if forderungTag ≤ schenkungTag then .rueckforderbarVorbehaltlich952
  else match hinterlistigesEinverstaendnis with
    | .ja => .rueckforderbarVorbehaltlich952
    | .nein => .ausgeschlossen
    | .offen => .offen

/-- **Befund (§ 953):** Vorhandene Forderungen: Rückforderung möglich (vorbehaltlich § 952), gleich wie die Wertung steht. -/
theorem aeltere_vorbehalt (f s : Nat) (h : f ≤ s) (w : Wertung) : ausgang953 true true f s w = .rueckforderbarVorbehaltlich952 := by
  simp [ausgang953, h]

/-- **Befund (§ 953):** Jüngere Forderungen: nur mit hinterlistigem Einverständnis. -/
theorem juengere_nur_mit_einverstaendnis (f s : Nat) (h : s < f) (w : Wertung) :
    ausgang953 true true f s w = .rueckforderbarVorbehaltlich952 ↔ w = .ja := by
  have : ¬ f ≤ s := by omega
  cases w <;> simp [ausgang953, this]

/-- **Befund (§ 953, Grenze, Annahme):** Eine Forderung vom selben Tag zählt als vorhanden, eine vom Tag danach als jünger. -/
theorem gleicher_tag_vorhanden :
    ausgang953 true true 100 100 .nein = .rueckforderbarVorbehaltlich952 ∧ ausgang953 true true 101 100 .nein = .ausgeschlossen := by
  decide

/-- **Befund (§ 953, Grenze):** Ohne Verkürzung trifft § 953 keine Aussage. -/
theorem ohne_verkuerzung_nicht_erfasst (f s : Nat) (w : Wertung) : ausgang953 true false f s w = .nichtErfasst := by
  simp [ausgang953]

/-- Beispiele (alle Ausgänge). -/
theorem ausgang953_beispiele :
    ausgang953 true true 50 100 .nein = .rueckforderbarVorbehaltlich952 ∧ ausgang953 true true 150 100 .ja = .rueckforderbarVorbehaltlich952 ∧
    ausgang953 true true 150 100 .nein = .ausgeschlossen ∧ ausgang953 true true 150 100 .offen = .offen ∧
    ausgang953 true false 50 100 .ja = .nichtErfasst ∧ ausgang953 false true 50 100 .ja = .nichtErfasst := by
  decide

/-! ## Nachgeborene Kinder (§ 954 ABGB) -/

/-- Wer den Anspruch auf die Zinsen schuldet („sowohl gegen den Beschenkten, als gegen dessen Erben“). -/
inductive Schuldner954 where
  /-- Der Beschenkte. -/
  | beschenkter
  /-- Die Erben des Beschenkten. -/
  | erbenDesBeschenkten
  deriving DecidableEq, Repr

/-- Gegen wen sich der Anspruch richten kann. -/
def schuldner954 : List Schuldner954 := [.beschenkter, .erbenDesBeschenkten]

/-- Folge nach § 954. -/
inductive Folge954 where
  /-- Kein Recht, die Schenkung zu widerrufen, und (mangels Notfall) auch kein Zinsanspruch. -/
  | keinWiderrufKeinZinsanspruch
  /-- Kein Widerrufsrecht, aber im Notfall der Anspruch auf die gesetzlichen Zinsen des geschenkten Betrages wie nach § 947. -/
  | keinWiderrufZinsanspruchWie947
  /-- Es hängt an der offenen Wertung „Nothfall“. -/
  | offen
  /-- § 954 trifft keine Aussage (der Geschenkgeber war nicht kinderlos oder kein Kind wurde nach dem Vertrag geboren). -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 954: Dadurch, dass einem kinderlosen Geschenkgeber nach dem Schenkungsvertrag Kinder geboren werden, erwächst weder ihm noch den
    nachgeborenen Kindern das Recht, die Schenkung zu widerrufen; im Notfall können beide die gesetzlichen Zinsen wie nach § 947 verlangen. -/
def folge954 (kinderlosBeiVertrag kindNachgeboren : Bool) (notfall : Wertung) : Folge954 :=
  if !(kinderlosBeiVertrag && kindNachgeboren) then .nichtErfasst
  else match notfall with
    | .nein => .keinWiderrufKeinZinsanspruch
    | .ja => .keinWiderrufZinsanspruchWie947
    | .offen => .offen

/-- **Befund (§ 954):** Die Geburt eines Kindes verleiht in keinem Ausgang ein Widerrufsrecht: Es gibt keinen Ausgang „Widerruf“. -/
theorem kein_widerruf_bei_geburt (n : Wertung) :
    folge954 true true n ≠ .nichtErfasst ∧ (n = .ja → folge954 true true n = .keinWiderrufZinsanspruchWie947) ∧
      (n = .nein → folge954 true true n = .keinWiderrufKeinZinsanspruch) := by
  cases n <;> simp [folge954]

/-- **Befund (§ 954):** Im Notfall besteht der Anspruch auf die Zinsen wie nach § 947. -/
theorem notfall_zinsanspruch : folge954 true true .ja = .keinWiderrufZinsanspruchWie947 := by
  decide

/-- **Befund (§ 954):** Der Anspruch richtet sich gegen den Beschenkten und gegen dessen Erben. -/
theorem zinsanspruch_auch_gegen_erben : Schuldner954.beschenkter ∈ schuldner954 ∧ Schuldner954.erbenDesBeschenkten ∈ schuldner954 := by
  decide

/-- Beispiele (alle Ausgänge). -/
theorem folge954_beispiele :
    folge954 true true .nein = .keinWiderrufKeinZinsanspruch ∧ folge954 true true .offen = .offen ∧
    folge954 false true .ja = .nichtErfasst ∧ folge954 true false .ja = .nichtErfasst := by
  decide

/-! ## Unterstützung in gewissen Fristen (§ 955 ABGB) -/

/-- Folge nach § 955. -/
inductive Uebergang955 where
  /-- „weder ein Recht, noch eine Verbindlichkeit“ für die Erben. -/
  | keinUebergang
  /-- Die Erben treten ein, weil es im Schenkungsvertrag ausdrücklich anders bedungen wurde. -/
  | uebergangVereinbart
  /-- § 955 trifft keine Aussage (keine Unterstützung in Fristen zugesichert). -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 955: Hat der Geschenkgeber dem Beschenkten eine Unterstützung in gewissen Fristen zugesichert, so erwächst für die Erben weder ein
    Recht noch eine Verbindlichkeit, es müsste denn im Schenkungsvertrag ausdrücklich anders bedungen worden sein. -/
def uebergang955 (unterstuetzungInFristenZugesichert ausdruecklichAndersBedungen : Bool) : Uebergang955 :=
  if !unterstuetzungInFristenZugesichert then .nichtErfasst
  else if ausdruecklichAndersBedungen then .uebergangVereinbart
  else .keinUebergang

/-- **Befund (§ 955):** Kein Übergang auf die Erben genau dann, wenn eine Unterstützung in Fristen zugesichert und nichts ausdrücklich anders
    bedungen ist. -/
theorem uebergang955_gdw (z a : Bool) : uebergang955 z a = .keinUebergang ↔ z = true ∧ a = false := by
  cases z <;> cases a <;> simp [uebergang955]

end AustrianLawLean.ABGB.SchenkungRueckforderung
