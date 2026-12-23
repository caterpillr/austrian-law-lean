import AustrianLawLean.BAO.Fristen
import AustrianLawLean.FinStrG.Geltung
import AustrianLawLean.PersFrBVG.Festnahme
import AustrianLawLean.StPO.HaftHoechstdauer

/-!
# Festnahme und Untersuchungshaft durch die Finanzstrafbehörde (§§ 85 bis 88 FinStrG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. § 85 `NOR40273574`, § 86 `NOR40273575`, § 87 `NOR40224327`, § 88 `NOR40205283`, § 181 `NOR40246351`. Das gilt nur im Verfahren der Finanzstrafbehörde; ist das Gericht zuständig, gilt die StPO (`StPO.Haft`).

* **§ 85 Abs 1:** Festgenommen werden darf der „eines vorsätzlichen Finanzvergehens, mit Ausnahme einer Finanzordnungswidrigkeit, Verdächtigen“ auf frischer Tat (lit a), bei Fluchtgefahr (b), Verdunkelungsgefahr (c) oder Ausführungs- und Begehungsgefahr (d).
* **§ 85 Abs 2:** „Die Anordnung der Festnahme bedarf eines Bescheides des Vorsitzenden eines Spruchsenates (§ 65 Abs. 1).“ Er ist „sogleich bei der Festnahme oder doch innerhalb der nächsten 24 Stunden“ zuzustellen.
* **§ 85 Abs 3:** Ohne schriftliche Anordnung auf frischer Tat und sonst, „wenn die Einholung der schriftlichen Anordnung wegen Gefahr im Verzug nicht tunlich ist“.
* **§ 85 Abs 4:** Fällt der Grund weg oder genügen gelindere Mittel oder eine Sicherheit, „so ist er sogleich freizulassen“; sonst ist „spätestens vor Ablauf von 48 Stunden nach der Festnahme zu veranlassen, daß die Untersuchungshaft (§ 86) verhängt wird“.
* **§ 86 Abs 1:** Untersuchungshaft „darf nur verhängt werden, wenn der Verwahrte auch nach seiner Vernehmung dringend eines vorsätzlichen Finanzvergehens, mit Ausnahme einer Finanzordnungswidrigkeit, verdächtig bleibt“ und ein Haftgrund „auf Grund bestimmter Tatsachen“ besteht.
* **§ 86 Abs 2:** „Fluchtgefahr ist jedenfalls nicht anzunehmen, wenn der Beschuldigte sich in geordneten Lebensverhältnissen befindet und einen festen Wohnsitz im Inland hat, es sei denn, daß er bereits Anstalten zur Flucht getroffen hat.“
* **§ 87 Abs 4:** Die Haft ist aufzuheben, „sobald ihre Dauer im Verhältnis zu den zu erwartenden Strafen offenbar unangemessen ist. Sie darf einen Monat, bei Fluchtgefahr zwei Monate nicht übersteigen.“
* **§ 87 Abs 5:** Über Enthaftungsanträge hat der Vorsitzende „unverzüglich zu entscheiden“; hält die Behörde den Antrag für berechtigt, hat sie „auch ohne Befassung des Vorsitzenden des Spruchsenates die Untersuchungshaft aufzuheben“.
* **§ 88 Abs 1:** Keine Haft, „wenn die Haftzwecke auch durch Anwendung eines oder mehrerer gelinderer Mittel erreicht werden können“.
* **§ 88 Abs 2:** Haft „wegen Fluchtverdachtes“ „muß gegen Sicherheitsleistung und gegen Ablegung der im Abs. 1 lit. a und b erwähnten Gelöbnisse auf Verlangen unterbleiben oder aufgehoben werden“.
* **§ 88 Abs 5:** Die Sicherheit verfällt mit Bescheid, „wenn der Beschuldigte flüchtet oder sich verbirgt oder wenn er einer den Verfall der Sicherheit androhenden Vorladung unentschuldigt keine Folge leistet“.
* **§ 181:** „Jugendliche dürfen weder nach § 85 festgenommen noch darf über sie eine Untersuchungshaft nach § 86 verhängt werden.“ So seit 23. Juli 2019 (damals `NOR40216023`: nicht „in Verwahrung nach § 85 genommen“). Bis 22. Juli 2019 (`NOR40047383`) war Untersuchungshaft bei Jugendlichen nur zulässig, wenn ihr Zweck nicht durch andere Maßnahmen zu erreichen war und ihre Nachteile nicht außer Verhältnis standen; das prüft `untersuchungshaft` nicht und antwortet dort höchstens `offen`.

Früher: § 85 `NOR40261207` und § 86 `NOR12043117` (bis 2025: nur der Vorsitzende jenes Spruchsenates, der zu entscheiden hätte).

## Rechtsprechung

Abfragen am 23. Dezember 2026 nach Norm: § 85 (VwGH 17, Justiz 0, VfGH 8), § 86 (VwGH 21, zwanzig gelesen; Justiz 0, VfGH 0), § 87 (VwGH 3, VfGH 0), § 88 (VwGH 3). Volltext: »FinStrG UND Untersuchungshaft UND § 86« (VwGH 8, VfGH 0), »FinStrG UND § 85 UND Festnahme« (VwGH 4, VfGH 1), »FinStrG UND Sicherheitsleistung UND § 88« (VwGH 1). Das Bundesfinanzgericht ist nicht durchsucht.

* **VwGH 97/16/0227:** Dass der Beschuldigte nach der Entdeckung den Amtsplatz verlassen hatte, »rechtfertigte zwar« die Festnahme am nächsten Tag, ließ aber einen Monat später »nicht zwingend auf eine Fluchtgefahr« schließen, weil er sich inzwischen »unbehelligt an seiner Wohnanschrift aufgehalten« hatte. Sein Vorbringen zu geordneten Verhältnissen und festem Wohnsitz (§ 86 Abs 2) hatte die Behörde übergangen; ob es stimmt, hat der Gerichtshof nicht festgestellt. Bei mehr als einem Monat Abstand zur Tat »kann vor einer Gefahr der Begehung eines gleichartigen Finanzvergehens in "unmittelbarer Folge" iSd § 86 Abs 1 lit c FinStrG keine Rede sein«. Sind die Reisepapiere abgenommen, ist zu prüfen, ob das genügt.
* **VwGH 88/16/0089:** Verdunkelungsgefahr verlangt festgestellte Tatsachen, die vom Beschuldigten ausgehen; die »bloße, in jeder Strafsache mögliche Vermutung« reicht nicht.
* **VwGH 95/15/0036:** »Die Einleitung eines Finanzstrafverfahrens ist keine Voraussetzung für die Anordnung der Festnahme«.
* **VwGH 95/15/0035:** Es zählt nur der Verdacht des Finanzvergehens, »nicht auf einen Verdacht hinsichtlich eines Deliktes nach dem Strafgesetzbuch« kommt es an.
* **VwGH AW 91/14/0019** (Beschluss über die aufschiebende Wirkung, am Rand): Aus § 86 Abs 2 folgt nicht, »daß bei Fehlen eines festen Wohnsitzes im Inland jedenfalls Fluchtgefahr« vorliegt.
* **VwGH 2001/14/0155:** Ein Gelöbnis nach § 88 Abs 1 lit b kann auch ohne Festnahme abgenommen werden.
* **VfGH B306/82** (ECLI:AT:VFGH:1984:B306.1982): »Verletzung im Recht auf persönliche Freiheit durch länger als 48 Stunden andauernde Verwahrung«.

**Materialien** (Auslegungshilfe, keine Rechtsprechung): ErläutRV 310 BlgNR XXVIII. GP, Zu Z 26, 27, 29, und 35: Seit 2026 soll ‚jedem Vorsitzenden eines Spruchsenates‘ die Anordnung zukommen können; wer es ist, sagt die Geschäftsverteilung. ErläutRV 1534 BlgNR XXVII. GP, Zu Z 4 und 20 (§ 85 Abs. 6, § 181): Der Freiheitsentzug bei Jugendlichen sei schon durch BGBl. I Nr. 62/2019 ausgeschlossen worden.

## Befunde

* **Wer in Österreich wohnt und geordnet lebt, kommt nicht wegen Fluchtgefahr in Untersuchungshaft,** solange er nichts zur Flucht vorbereitet (`finstrg_haftgrund_beispiele`). Ob das auch für die Festnahme gilt, ist offen (siehe Auslegung).
* **Die Höchstdauer ist kürzer als im gerichtlichen Verfahren** (`kuerzer_als_im_gerichtlichen_verfahren`).
* **Geld hilft nur gegen Fluchtgefahr** (`finstrg_untersuchungshaft_beispiele`): Besteht daneben Verdunkelungsgefahr, bleibt die Haft zulässig.

## Auslegung

* **Höchstdauer:** § 87 Abs 4 zählt nach dem Wortlaut nur die Untersuchungshaft (Lesart 1). Zählt die Verwahrung davor mit (Lesart 2), endet sie früher. Beispiel: Festnahme am 2. März, Untersuchungshaft ab 4. März, Verdunkelungsgefahr: Ende am 4. oder schon am 2. April. Eine Entscheidung dazu ist beim VwGH unter § 87 und mit den oben genannten Suchworten nicht gefunden; für die Tage dazwischen ist das Ergebnis `offen`.
* **Sicherheit bei mehreren Haftgründen:** § 88 Abs 2 spricht nur von der Haft wegen Fluchtverdachts. Die Sicherheit beseitigt deshalb nur diesen Grund. Gegenlesart: Schon das Verlangen nach Sicherheit hebt jede Haft auf, in der es auch um Flucht geht; das nähme der Haft wegen Verdunkelungsgefahr die Wirkung.
* **Höchstdauer, wenn die Sicherheit die Fluchtgefahr ausräumt:** Die Haft beruht dann nur noch auf dem anderen Grund. Lesart 1: Es bleibt ein Monat, weil die Fluchtgefahr die Haft nicht mehr trägt. Lesart 2: Es bleiben zwei, weil die Gefahr selbst weiter besteht und nur gesichert ist. Beispiel: Haft wegen Flucht- und Verdunkelungsgefahr, Sicherheit geleistet. `hoechstdauerMonate` gibt `none`; zwischen einem und zwei Monaten ist das Ergebnis `offen`.
* **Ende der Höchstdauer an einem freien Tag:** Lesart 1 (`hoechstdauerEingehalten`): Die Höchstdauer begrenzt einen Eingriff und verlängert sich nicht. Lesart 2 (`haftendeMitVerschiebung`): § 56 Abs 2 verweist für Fristen auf die BAO, und nach § 108 Abs 3 BAO endet eine Frist erst am nächsten Werktag. Beispiel: Haft ab 4. März 2026, Ende am Samstag, 4. April, oder erst am Dienstag nach Ostern, 7. April (`hoechstdauer_lesarten`).
* **Festnahme bei geordneten Verhältnissen:** § 86 Abs 2 steht bei der Untersuchungshaft. Lesart 1: Er gilt nur dort. Lesart 2: „Fluchtgefahr ist jedenfalls nicht anzunehmen“ ist allgemein gesagt, und wer mangels Fluchtgefahr nicht in Haft darf, ist nach § 85 Abs 4 gleich wieder freizulassen; dann ist auch die Festnahme nicht erlaubt. Beispiel: Die Unternehmerin mit Haus und Familie in Graz, der eine hohe Strafe droht. `festnahme` gibt `offen`, wenn nur Fluchtgefahr in Frage kommt.
* **Sicherheit nach der Flucht:** Wer flüchtet und dann festgenommen wird, bevor der Verfall ausgesprochen ist: Lesart 1: Die Sicherheit wird frei, weil Abs 7 nur auf den schon ergangenen Bescheid abstellt („bereits“). Lesart 2: Die Behörde muss den Verfall noch aussprechen, weil Abs 5 sie dazu verpflichtet und Abs 7 lit b nur die Festnahme nach Abs 6 meint. `wirdFrei` gibt `offen`.
* **Jugendliche vom 23. Juli 2019 bis 19. Juli 2022:** Das Gesetz verbot damals Verwahrung und Untersuchungshaft; „festgenommen“ steht erst seit 20. Juli 2022 da. Lesart 1 (`freiheitsentzugMoeglich`): Auch die Festnahme war verboten, so die Materialien (ErläutRV 1534 BlgNR XXVII. GP). Lesart 2: Die Festnahme zur bloßen Vorführung war erlaubt. Beispiel: ein Siebzehnjähriger, am 1. März 2020 auf frischer Tat betreten.

## Zeitlicher Bereich

* Die Funktionen gelten für Tage ab 1. Jänner 1986; der Wortlaut der §§ 85 bis 88, auf den sie sich stützen, ist seither gleich geblieben (Höchstdauer, Haftgründe, Sicherheit).

## Nicht modelliert

* Belehrung nach § 85 Abs 3a, Verständigung von Angehörigen und Konsulat (Abs 6), Vollzug der Haft (§ 87 Abs 7), Höhe und Art der Sicherheit (§ 88 Abs 2 und 3), Ergänzung (Abs 4). Zum Warten auf den Verteidiger `Einleitung.aufVerteidigerWarten`.
* Wer die Untersuchungshaft verhängt (seit 2026 der Vorsitzende eines Spruchsenates) und in welcher Form (§§ 86 Abs 1, 87 Abs 1); die unverzügliche Vorführung und Vernehmung nach der Festnahme (§ 85 Abs 4 Satz 1).
* Ob Tatsachen eine Gefahr begründen, ob die Festnahme verhältnismäßig ist und welche Strafe zu erwarten ist: Eingaben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 85 bis 88, 181 FinStrG (Festnahme, 48 Stunden, Untersuchungshaft, Höchstdauer, gelindere Mittel, Sicherheitsleistung), VwGH 97/16/0227, 88/16/0089, VfGH B306/82 | `finstrg_festnahme_beispiele`, `finstrg_untersuchungshaft_beispiele`, `finstrg_hoechstdauer_beispiele`, `finstrg_sicherheit_beispiele`

namespace AustrianLawLean.FinStrG.Untersuchungshaft

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open Geltung (seit)
open AustrianLawLean.PersFrBVG.Festnahme (Zeitpunkt)

/-! ## Haftgründe (§§ 85 Abs 1, 86 Abs 1 und 2) -/

/-- Gründe, die für Festnahme oder Untersuchungshaft in Frage kommen. -/
structure Haftgruende where
  /-- Auf frischer Tat betreten oder gleich danach mit verdächtigen Gegenständen (§ 85 Abs 1 lit a; nur für die Festnahme). -/
  frischeTat : Bool
  /-- Fluchtgefahr (§ 86 Abs 1 lit a). Bei der Festnahme (§ 85 Abs 1 lit b) auch, wenn er schon flüchtig ist oder sich verborgen hält. -/
  flucht : Wertung
  /-- Er lebt in geordneten Verhältnissen und hat einen festen Wohnsitz im Inland (§ 86 Abs 2). -/
  geordnetMitWohnsitz : Bool
  /-- Er hat schon Anstalten zur Flucht getroffen (§ 86 Abs 2). -/
  anstaltenZurFlucht : Bool
  /-- Verdunkelungsgefahr (§ 86 Abs 1 lit b). Bei der Festnahme (§ 85 Abs 1 lit c) auch, wenn er schon versucht hat, Zeugen zu beeinflussen, Spuren zu beseitigen oder die Ermittlung zu erschweren. -/
  verdunkelung : Wertung
  /-- Er werde die versuchte Tat ausführen oder unmittelbar danach eine gleichartige begehen (lit d und § 86 Abs 1 lit c). -/
  ausfuehrungOderBegehung : Wertung
  deriving DecidableEq, Repr

/-- § 86 Abs 1 lit a und Abs 2: Fluchtgefahr für die Untersuchungshaft. Bei geordneten Verhältnissen und festem Wohnsitz im Inland „jedenfalls nicht“, außer er hat schon Anstalten zur Flucht getroffen. -/
def fluchtgefahr (g : Haftgruende) : Wertung := if g.geordnetMitWohnsitz && !g.anstaltenZurFlucht then .nein else g.flucht

/-- § 86 Abs 1: Liegt ein Haftgrund für die Untersuchungshaft vor? -/
def haftgrund (g : Haftgruende) : Wertung := Wertung.oder (fluchtgefahr g) (Wertung.oder g.verdunkelung g.ausfuehrungOderBegehung)

/-- Musterfall: Kein Haftgrund. -/
def ohneGrund : Haftgruende := ⟨false, .nein, false, false, .nein, .nein⟩

/-- Beispiele: Wer hier wohnt und in geordneten Verhältnissen lebt, kommt wegen der Größe der Strafe allein nicht in Untersuchungshaft, solange er nichts vorbereitet. -/
theorem finstrg_haftgrund_beispiele :
    haftgrund ohneGrund = .nein ∧ haftgrund { ohneGrund with flucht := .ja } = .ja ∧ haftgrund { ohneGrund with flucht := .ja, geordnetMitWohnsitz := true } = .nein ∧ haftgrund { ohneGrund with flucht := .ja, geordnetMitWohnsitz := true, anstaltenZurFlucht := true } = .ja ∧
    haftgrund { ohneGrund with verdunkelung := .ja } = .ja ∧ haftgrund { ohneGrund with ausfuehrungOderBegehung := .ja } = .ja ∧ haftgrund { ohneGrund with frischeTat := true } = .nein ∧ haftgrund { ohneGrund with verdunkelung := .offen } = .offen := by
  decide

/-! ## Festnahme (§ 85) -/

/-- Verdacht und Person, für Festnahme und Untersuchungshaft gleich. -/
structure Verdacht where
  /-- Verdacht eines vorsätzlichen Finanzvergehens. -/
  vorsaetzlich : Bool
  /-- Es ist eine Finanzordnungswidrigkeit. -/
  ordnungswidrigkeit : Bool
  /-- Der Verdächtige ist Jugendlicher (§ 181). -/
  jugendlich : Bool
  deriving DecidableEq, Repr

/-- §§ 85 Abs 1, 86 Abs 1, 181: Lässt der Verdacht einen Freiheitsentzug durch die Finanzstrafbehörde überhaupt zu? Nie bei Fahrlässigkeit, bei Finanzordnungswidrigkeiten und (seit 23. Juli 2019) bei Jugendlichen. -/
def freiheitsentzugMoeglich (tag : Datum) (v : Verdacht) : Bool := v.vorsaetzlich && !v.ordnungswidrigkeit && !(v.jugendlich && seit .umsatzsteuerbetrug2019 tag)

/-- Ergebnis der Prüfung einer Festnahme. -/
inductive Festnahme where
  /-- Mit Bescheid des Vorsitzenden eines Spruchsenates zulässig. -/
  | mitBescheid
  /-- Ausnahmsweise ohne schriftliche Anordnung zulässig. -/
  | ohneBescheid
  | unzulaessig
  | offen
  deriving DecidableEq, Repr

/-- § 85 Abs 1 lit b: Fluchtgefahr für die Festnahme. Lebt der Verdächtige in geordneten Verhältnissen mit festem Wohnsitz im Inland und bereitet er keine Flucht vor, ist offen, ob § 86 Abs 2 auch hier gilt (siehe Auslegung). -/
def fluchtgefahrFestnahme (g : Haftgruende) : Wertung := if g.geordnetMitWohnsitz && !g.anstaltenZurFlucht then Wertung.und .offen g.flucht else g.flucht

/-- § 85 Abs 1 bis 3 mit Art 1 Abs 3 PersFrBVG: Ist die Festnahme zulässig? `bescheid`: Der Vorsitzende hat sie angeordnet; `gefahrImVerzug`: Die Anordnung ist wegen Gefahr im Verzug nicht rechtzeitig einzuholen; `verhaeltnismaessig`: Sie steht nicht außer Verhältnis zu ihrem Zweck. -/
def festnahme (tag : Datum) (v : Verdacht) (g : Haftgruende) (bescheid : Bool) (gefahrImVerzug verhaeltnismaessig : Wertung) : Festnahme :=
  if !freiheitsentzugMoeglich tag v then .unzulaessig
  else
    let grund : Wertung := if g.frischeTat then .ja else Wertung.oder (fluchtgefahrFestnahme g) (Wertung.oder g.verdunkelung g.ausfuehrungOderBegehung)
    let form : Wertung := if bescheid || g.frischeTat then .ja else gefahrImVerzug
    match Wertung.und (Wertung.und grund form) verhaeltnismaessig with
    | .ja => if bescheid then .mitBescheid else .ohneBescheid
    | .nein => .unzulaessig
    | .offen => .offen

/-- Musterfall: Verdacht einer vorsätzlichen Hinterziehung gegen einen Erwachsenen. -/
def musterVerdacht : Verdacht := ⟨true, false, false⟩

/-- **Satz:** Ohne Bescheid und ohne Gefahr im Verzug darf nur festgenommen werden, wer auf frischer Tat betreten wird. -/
theorem ohne_bescheid_nur_frische_tat (tag : Datum) (v : Verdacht) (g : Haftgruende) (w : Wertung) (h : g.frischeTat = false) : festnahme tag v g false .nein w = .unzulaessig := by
  cases hw : Wertung.oder (fluchtgefahrFestnahme g) (Wertung.oder g.verdunkelung g.ausfuehrungOderBegehung) <;> cases w <;> simp [festnahme, h, hw, Wertung.und]

/-- Beispiele und Grenztag 23. Juli 2019. -/
theorem finstrg_festnahme_beispiele :
    festnahme ⟨2026, 3, 2⟩ musterVerdacht { ohneGrund with frischeTat := true } false .nein .ja = .ohneBescheid ∧ festnahme ⟨2026, 3, 2⟩ musterVerdacht { ohneGrund with frischeTat := true } true .nein .ja = .mitBescheid ∧ festnahme ⟨2026, 3, 2⟩ musterVerdacht { ohneGrund with flucht := .ja } true .nein .ja = .mitBescheid ∧
    festnahme ⟨2026, 3, 2⟩ musterVerdacht { ohneGrund with flucht := .ja } false .nein .ja = .unzulaessig ∧ festnahme ⟨2026, 3, 2⟩ musterVerdacht { ohneGrund with flucht := .ja } false .ja .ja = .ohneBescheid ∧ festnahme ⟨2026, 3, 2⟩ musterVerdacht { ohneGrund with verdunkelung := .ja } false .offen .ja = .offen ∧
    festnahme ⟨2026, 3, 2⟩ musterVerdacht { ohneGrund with verdunkelung := .ja } true .nein .ja = .mitBescheid ∧ festnahme ⟨2026, 3, 2⟩ musterVerdacht { ohneGrund with ausfuehrungOderBegehung := .ja } true .nein .ja = .mitBescheid ∧ festnahme ⟨2026, 3, 2⟩ musterVerdacht { ohneGrund with flucht := .offen } true .nein .ja = .offen ∧
    festnahme ⟨2026, 3, 2⟩ musterVerdacht ohneGrund true .ja .ja = .unzulaessig ∧ festnahme ⟨2026, 3, 2⟩ { musterVerdacht with vorsaetzlich := false } { ohneGrund with frischeTat := true } true .ja .ja = .unzulaessig ∧
    festnahme ⟨2026, 3, 2⟩ { musterVerdacht with ordnungswidrigkeit := true } { ohneGrund with frischeTat := true } true .ja .ja = .unzulaessig ∧ festnahme ⟨2019, 7, 22⟩ { musterVerdacht with jugendlich := true } { ohneGrund with frischeTat := true } true .ja .ja = .mitBescheid ∧
    festnahme ⟨2019, 7, 23⟩ { musterVerdacht with jugendlich := true } { ohneGrund with frischeTat := true } true .ja .ja = .unzulaessig ∧
    festnahme ⟨2026, 3, 2⟩ musterVerdacht { ohneGrund with flucht := .ja, geordnetMitWohnsitz := true } true .nein .ja = .offen ∧ festnahme ⟨2026, 3, 2⟩ musterVerdacht { ohneGrund with flucht := .nein, geordnetMitWohnsitz := true } true .nein .ja = .unzulaessig ∧
    festnahme ⟨2026, 3, 2⟩ musterVerdacht { ohneGrund with flucht := .ja, geordnetMitWohnsitz := true, anstaltenZurFlucht := true } true .nein .ja = .mitBescheid ∧
    festnahme ⟨2026, 3, 2⟩ musterVerdacht { ohneGrund with flucht := .ja, geordnetMitWohnsitz := true, verdunkelung := .ja } true .nein .ja = .mitBescheid ∧
    festnahme ⟨2026, 3, 2⟩ musterVerdacht { ohneGrund with frischeTat := true } false .nein .nein = .unzulaessig ∧ festnahme ⟨2026, 3, 2⟩ musterVerdacht { ohneGrund with flucht := .ja } true .nein .offen = .offen := by
  decide +kernel

/-- § 85 Abs 2: Zustellung des Festnahmebescheides „sogleich bei der Festnahme oder doch innerhalb der nächsten 24 Stunden“; dieselbe Frist wie Art 4 Abs 1 PersFrBVG. -/
def bescheidRechtzeitig (festnahme zustellung : Zeitpunkt) : Bool := PersFrBVG.Festnahme.befehlZustellung.haelt festnahme zustellung

/-- § 85 Abs 4: Die Untersuchungshaft muss „vor Ablauf von 48 Stunden nach der Festnahme“ veranlasst sein; dieselbe Frist wie Art 4 Abs 2 PersFrBVG. Sonst ist der Festgenommene freizulassen. -/
def haftRechtzeitigVeranlasst (festnahme veranlasst : Zeitpunkt) : Bool := PersFrBVG.Festnahme.uebergabeGericht.haelt festnahme veranlasst

/-- Beispiele: Festnahme am Montag, 2. März 2026, um 10 Uhr. Der Bescheid ist bis Dienstag 10 Uhr zuzustellen, die Untersuchungshaft vor Mittwoch 10 Uhr zu veranlassen. -/
theorem finstrg_stunden_beispiele :
    bescheidRechtzeitig (.um ⟨2026, 3, 2⟩ 10 0) (.um ⟨2026, 3, 3⟩ 10 0) = true ∧ bescheidRechtzeitig (.um ⟨2026, 3, 2⟩ 10 0) (.um ⟨2026, 3, 3⟩ 10 1) = false ∧
    haftRechtzeitigVeranlasst (.um ⟨2026, 3, 2⟩ 10 0) (.um ⟨2026, 3, 4⟩ 9 59) = true ∧ haftRechtzeitigVeranlasst (.um ⟨2026, 3, 2⟩ 10 0) (.um ⟨2026, 3, 4⟩ 10 0) = false := by
  decide +kernel

/-! ## Untersuchungshaft (§§ 86 bis 88) -/

/-- Umstände, von denen die Untersuchungshaft neben Verdacht und Haftgrund abhängt. -/
structure Haftlage where
  verdacht : Verdacht
  /-- Der Verwahrte bleibt auch nach seiner Vernehmung dringend verdächtig. -/
  dringend : Wertung
  gruende : Haftgruende
  /-- Gelindere Mittel (Gelöbnis, Meldung, Abnahme von Reisepass oder Führerschein) erreichen denselben Zweck (§ 88 Abs 1). -/
  gelindereMittelReichen : Wertung
  /-- Die Dauer ist im Verhältnis zur erwarteten Strafe offenbar unangemessen (§ 87 Abs 4). -/
  unangemessen : Wertung
  /-- Der Beschuldigte verlangt es und leistet die festgesetzte Sicherheit samt den Gelöbnissen nach § 88 Abs 1 lit a und b (§ 88 Abs 2). -/
  sicherheitGeleistet : Bool
  /-- Trotz Sicherheit: Er trifft Anstalten zur Flucht oder neue Umstände erfordern die Festnahme (§ 88 Abs 6). -/
  trotzSicherheit : Wertung
  deriving DecidableEq, Repr

/-- § 88 Abs 2 und 6: Nimmt die Sicherheit der Haft wegen Fluchtgefahr den Grund? -/
def sicherheitWirkt (l : Haftlage) : Wertung := Wertung.und (Wertung.ofBool l.sicherheitGeleistet) (Wertung.nicht l.trotzSicherheit)

/-- §§ 86 bis 88: Darf Untersuchungshaft verhängt oder aufrechterhalten werden (ohne die Höchstdauer)? Die Sicherheit beseitigt nur die Haft wegen Fluchtgefahr; besteht daneben ein anderer Haftgrund, bleibt die Haft zulässig.
    Bei Jugendlichen kamen bis 22. Juli 2019 weitere Voraussetzungen dazu (§ 181 Abs 1 alt), die hier nicht geprüft sind: höchstens `offen`. -/
def untersuchungshaft (tag : Datum) (l : Haftlage) : Wertung :=
  if !freiheitsentzugMoeglich tag l.verdacht then .nein
  else
    let grund : Wertung := Wertung.oder (Wertung.und (fluchtgefahr l.gruende) (Wertung.nicht (sicherheitWirkt l))) (Wertung.oder l.gruende.verdunkelung l.gruende.ausfuehrungOderBegehung)
    let alter : Wertung := if l.verdacht.jugendlich then .offen else .ja
    Wertung.und alter <| Wertung.und l.dringend (Wertung.und grund (Wertung.und (Wertung.nicht l.gelindereMittelReichen) (Wertung.nicht l.unangemessen)))

/-- Musterfall: dringender Verdacht, Fluchtgefahr ohne festen Wohnsitz im Inland, keine gelinderen Mittel. -/
def musterHaft : Haftlage := ⟨musterVerdacht, .ja, { ohneGrund with flucht := .ja }, .nein, .nein, false, .nein⟩

/-- **Satz:** Ohne Haftgrund gibt es keine Untersuchungshaft. -/
theorem ohne_haftgrund_keine_haft (tag : Datum) (l : Haftlage) (h : haftgrund l.gruende = .nein) : untersuchungshaft tag l = .nein := by
  unfold untersuchungshaft haftgrund at *
  cases hf : fluchtgefahr l.gruende <;> cases hv : l.gruende.verdunkelung <;> cases ha : l.gruende.ausfuehrungOderBegehung <;> simp_all [Wertung.oder] <;> intro _ <;> split <;> cases l.dringend <;> cases sicherheitWirkt l <;> cases l.gelindereMittelReichen <;> cases l.unangemessen <;> rfl

/-- Beispiele zu jeder Voraussetzung, zur Sicherheit und zum Grenztag für Jugendliche. -/
theorem finstrg_untersuchungshaft_beispiele :
    untersuchungshaft ⟨2026, 3, 2⟩ musterHaft = .ja ∧ untersuchungshaft ⟨2026, 3, 2⟩ { musterHaft with dringend := .nein } = .nein ∧ untersuchungshaft ⟨2026, 3, 2⟩ { musterHaft with gelindereMittelReichen := .ja } = .nein ∧ untersuchungshaft ⟨2026, 3, 2⟩ { musterHaft with unangemessen := .ja } = .nein ∧
    untersuchungshaft ⟨2026, 3, 2⟩ { musterHaft with gruende := ohneGrund } = .nein ∧ untersuchungshaft ⟨2026, 3, 2⟩ { musterHaft with gruende := { ohneGrund with ausfuehrungOderBegehung := .ja } } = .ja ∧
    untersuchungshaft ⟨2026, 3, 2⟩ { musterHaft with sicherheitGeleistet := true } = .nein ∧ untersuchungshaft ⟨2026, 3, 2⟩ { musterHaft with sicherheitGeleistet := true, trotzSicherheit := .ja } = .ja ∧
    untersuchungshaft ⟨2026, 3, 2⟩ { musterHaft with sicherheitGeleistet := true, gruende := { ohneGrund with flucht := .ja, verdunkelung := .ja } } = .ja ∧ untersuchungshaft ⟨2026, 3, 2⟩ { musterHaft with gelindereMittelReichen := .offen } = .offen ∧
    untersuchungshaft ⟨2026, 3, 2⟩ { musterHaft with verdacht := { musterVerdacht with vorsaetzlich := false } } = .nein ∧ untersuchungshaft ⟨2026, 3, 2⟩ { musterHaft with verdacht := { musterVerdacht with ordnungswidrigkeit := true } } = .nein ∧
    untersuchungshaft ⟨2019, 7, 22⟩ { musterHaft with verdacht := { musterVerdacht with jugendlich := true } } = .offen ∧ untersuchungshaft ⟨2019, 7, 22⟩ { musterHaft with verdacht := { musterVerdacht with jugendlich := true }, dringend := .nein } = .nein ∧ untersuchungshaft ⟨2019, 7, 23⟩ { musterHaft with verdacht := { musterVerdacht with jugendlich := true } } = .nein := by
  decide +kernel

/-- § 87 Abs 4 Satz 3: Höchstdauer in Monaten: einer, „bei Fluchtgefahr“ zwei. `none`: Die Höchstdauer steht nicht fest, weil die Fluchtgefahr offen ist oder eine Sicherheit ihr als Haftgrund (vielleicht) die Wirkung nimmt (siehe Auslegung). -/
def hoechstdauerMonate (l : Haftlage) : Option Nat :=
  match fluchtgefahr l.gruende, sicherheitWirkt l with
  | .nein, _ => some 1
  | .ja, .nein => some 2
  | _, _ => none

/-- § 87 Abs 4 Satz 3: Ist die Höchstdauer am Tag `heute` noch eingehalten? Das Gesetz sagt nicht, ob die Verwahrung vor der Untersuchungshaft mitzählt: `ja`, solange die Frist auch ab der Festnahme eingehalten ist, `nein` erst, wenn sie auch ab der Verhängung abgelaufen ist, dazwischen `offen`.
    Auf ein Wochenende oder einen Feiertag am Ende kommt es nicht an: Eine Höchstdauer der Haft wird nicht verlängert (Lesart; Gegenlesart `haftendeMitVerschiebung`). -/
def hoechstdauerEingehalten (l : Haftlage) (festnahme verhaengung heute : Datum) : Wertung :=
  match hoechstdauerMonate l with
  | none => if Datum.lt (Datum.plusMonate verhaengung 2) heute then .nein else if Datum.lt (Datum.plusMonate festnahme 1) heute then .offen else .ja
  | some n => if Datum.lt (Datum.plusMonate verhaengung n) heute then .nein else if Datum.lt (Datum.plusMonate festnahme n) heute then .offen else .ja

/-- Gegenlesart: letzter Tag der Haft, wenn § 108 Abs 3 BAO das Ende von einem freien Tag auf den nächsten Werktag verschiebt. -/
def haftendeMitVerschiebung (k : AVG.Fristen.Kalender) (monate : Nat) (verhaengung : Datum) : Datum := Datum.ofTag (BAO.Fristen.fristEnde k (.monate monate) verhaengung)

/-- Wo sich die Lesarten trennen: Haft ab 4. März 2026, ein Monat. Der 4. April ist ein Samstag vor Ostern; mit Verschiebung wäre das Ende der 7. April. Bei Haft ab 2. März endet sie nach beiden am Donnerstag, 2. April. -/
theorem hoechstdauer_lesarten :
    Datum.plusMonate ⟨2026, 3, 4⟩ 1 = ⟨2026, 4, 4⟩ ∧ haftendeMitVerschiebung AVG.Fristen.kalender2026 1 ⟨2026, 3, 4⟩ = ⟨2026, 4, 7⟩ ∧ Datum.plusMonate ⟨2026, 3, 2⟩ 1 = ⟨2026, 4, 2⟩ ∧ haftendeMitVerschiebung AVG.Fristen.kalender2026 1 ⟨2026, 3, 2⟩ = ⟨2026, 4, 2⟩ := by
  decide +kernel

/-- Musterfall: Haft aus den angegebenen Gründen, sonst wie `musterHaft`. -/
def musterHaftAus (g : Haftgruende) : Haftlage := { musterHaft with gruende := g }

/-- Beispiele zur Höchstdauer in Monaten; mit Sicherheit steht sie nicht fest, wenn die Haft auf Verdunkelungsgefahr weiterläuft. -/
theorem finstrg_hoechstdauer_monate_beispiele :
    hoechstdauerMonate (musterHaftAus { ohneGrund with verdunkelung := .ja }) = some 1 ∧ hoechstdauerMonate musterHaft = some 2 ∧ hoechstdauerMonate (musterHaftAus { ohneGrund with flucht := .ja, verdunkelung := .ja }) = some 2 ∧
    hoechstdauerMonate (musterHaftAus { ohneGrund with flucht := .offen }) = none ∧ hoechstdauerMonate (musterHaftAus { ohneGrund with flucht := .ja, geordnetMitWohnsitz := true, verdunkelung := .ja }) = some 1 ∧
    hoechstdauerMonate { musterHaftAus { ohneGrund with flucht := .ja, verdunkelung := .ja } with sicherheitGeleistet := true } = none ∧ hoechstdauerMonate { musterHaftAus { ohneGrund with verdunkelung := .ja } with sicherheitGeleistet := true } = some 1 ∧
    hoechstdauerMonate { musterHaft with sicherheitGeleistet := true, trotzSicherheit := .ja } = some 2 := by
  decide

/-- Beispiele: Festnahme am 2. März 2026, Untersuchungshaft ab 4. März. Bei Verdunkelungsgefahr endet sie spätestens am 4. April (einem Samstag; dass sie nicht bis zum nächsten Werktag dauert, ist die gewählte Lesart), bei Fluchtgefahr am 4. Mai; für die zwei Tage davor ist es offen.
    Beginnt die Haft am 31. Jänner oder 31. Dezember, endet sie am letzten Tag des kürzeren Monats. -/
theorem finstrg_hoechstdauer_beispiele :
    hoechstdauerEingehalten (musterHaftAus { ohneGrund with verdunkelung := .ja }) ⟨2026, 3, 2⟩ ⟨2026, 3, 4⟩ ⟨2026, 4, 2⟩ = .ja ∧ hoechstdauerEingehalten (musterHaftAus { ohneGrund with verdunkelung := .ja }) ⟨2026, 3, 2⟩ ⟨2026, 3, 4⟩ ⟨2026, 4, 3⟩ = .offen ∧
    hoechstdauerEingehalten (musterHaftAus { ohneGrund with verdunkelung := .ja }) ⟨2026, 3, 2⟩ ⟨2026, 3, 4⟩ ⟨2026, 4, 4⟩ = .offen ∧ hoechstdauerEingehalten (musterHaftAus { ohneGrund with verdunkelung := .ja }) ⟨2026, 3, 2⟩ ⟨2026, 3, 4⟩ ⟨2026, 4, 5⟩ = .nein ∧
    hoechstdauerEingehalten musterHaft ⟨2026, 3, 2⟩ ⟨2026, 3, 4⟩ ⟨2026, 5, 2⟩ = .ja ∧ hoechstdauerEingehalten musterHaft ⟨2026, 3, 2⟩ ⟨2026, 3, 4⟩ ⟨2026, 5, 5⟩ = .nein ∧
    hoechstdauerEingehalten (musterHaftAus { ohneGrund with flucht := .offen }) ⟨2026, 3, 2⟩ ⟨2026, 3, 4⟩ ⟨2026, 4, 2⟩ = .ja ∧ hoechstdauerEingehalten (musterHaftAus { ohneGrund with flucht := .offen }) ⟨2026, 3, 2⟩ ⟨2026, 3, 4⟩ ⟨2026, 4, 3⟩ = .offen ∧
    hoechstdauerEingehalten (musterHaftAus { ohneGrund with flucht := .offen }) ⟨2026, 3, 2⟩ ⟨2026, 3, 4⟩ ⟨2026, 5, 4⟩ = .offen ∧ hoechstdauerEingehalten (musterHaftAus { ohneGrund with flucht := .offen }) ⟨2026, 3, 2⟩ ⟨2026, 3, 4⟩ ⟨2026, 5, 5⟩ = .nein ∧
    hoechstdauerEingehalten { musterHaftAus { ohneGrund with flucht := .ja, verdunkelung := .ja } with sicherheitGeleistet := true } ⟨2026, 3, 2⟩ ⟨2026, 3, 4⟩ ⟨2026, 4, 15⟩ = .offen ∧
    hoechstdauerEingehalten (musterHaftAus { ohneGrund with verdunkelung := .ja }) ⟨2026, 1, 31⟩ ⟨2026, 1, 31⟩ ⟨2026, 2, 28⟩ = .ja ∧ hoechstdauerEingehalten (musterHaftAus { ohneGrund with verdunkelung := .ja }) ⟨2026, 1, 31⟩ ⟨2026, 1, 31⟩ ⟨2026, 3, 1⟩ = .nein ∧
    hoechstdauerEingehalten musterHaft ⟨2026, 12, 31⟩ ⟨2026, 12, 31⟩ ⟨2027, 2, 28⟩ = .ja ∧ hoechstdauerEingehalten musterHaft ⟨2026, 12, 31⟩ ⟨2026, 12, 31⟩ ⟨2027, 3, 1⟩ = .nein := by
  decide +kernel

/-- **Befund:** Die Höchstdauer liegt weit unter der des gerichtlichen Verfahrens: Bei Verdunkelungsgefahr allein ein Monat statt zwei (§ 178 Abs 1 Z 1 StPO). -/
theorem kuerzer_als_im_gerichtlichen_verfahren :
    hoechstdauerMonate (musterHaftAus { ohneGrund with verdunkelung := .ja }) = some 1 ∧ StPO.HaftHoechstdauer.hoechstdauerMonate { drohung := .freiheitsstrafeMonate 0 24, verdunkelungsgefahr := true } true = some 2 := by
  decide

/-- Wer den Haftfall gerade beurteilt (§ 87 Abs 5). -/
inductive Enthaftungsstelle where
  | finanzstrafbehoerde
  | vorsitzenderSpruchsenat
  deriving DecidableEq, Repr

/-- § 87 Abs 5: Darf die Stelle einem Enthaftungsantrag stattgeben (`true`) oder ihn abweisen (`false`)? Freilassen kann jede von beiden, abweisen nur der Vorsitzende. -/
def darfUeberEnthaftung : Enthaftungsstelle → Bool → Bool
  | .vorsitzenderSpruchsenat, _ => true
  | .finanzstrafbehoerde, stattgeben => stattgeben

/-- Beispiele zum Enthaftungsantrag. -/
theorem finstrg_enthaftung_beispiele :
    darfUeberEnthaftung .finanzstrafbehoerde true = true ∧ darfUeberEnthaftung .finanzstrafbehoerde false = false ∧ darfUeberEnthaftung .vorsitzenderSpruchsenat true = true ∧ darfUeberEnthaftung .vorsitzenderSpruchsenat false = true := by
  decide

/-! ## Sicherheitsleistung (§ 88 Abs 3, 5 und 7) -/

/-- Was mit einer geleisteten Sicherheit geschehen ist. -/
structure Sicherheitslage where
  /-- Der Beschuldigte flüchtet oder verbirgt sich. -/
  gefluechtet : Bool
  /-- Er leistet einer Vorladung, die den Verfall androht, unentschuldigt keine Folge. -/
  ladungMissachtet : Bool
  /-- Die Voraussetzungen der Verwahrung oder Haft liegen nicht mehr vor (Abs 7 lit a). -/
  haftgrundWeg : Bool
  /-- Er wurde nach Abs 6 festgenommen, also wegen Anstalten zur Flucht oder neuer Umstände (lit b). -/
  festgenommenNachAbs6 : Bool
  /-- Das Verfahren ist ohne Freiheitsstrafe rechtskräftig beendet (lit c). -/
  ohneFreiheitsstrafeBeendet : Bool
  /-- Der Vollzug einer Freiheitsstrafe hat begonnen (lit d). -/
  vollzugBegonnen : Bool
  /-- Die Sicherheit ist schon mit Bescheid für verfallen erklärt. -/
  verfallenErklaert : Bool
  deriving DecidableEq, Repr

/-- § 88 Abs 5: Hat die Behörde die Sicherheit für verfallen zu erklären? -/
def verfaellt (s : Sicherheitslage) : Bool := s.gefluechtet || s.ladungMissachtet

/-- § 88 Abs 7: Wird die Sicherheit frei? Nicht mehr, wenn sie schon für verfallen erklärt ist. Hätte die Behörde sie nach Abs 5 für verfallen zu erklären und hat es noch nicht getan, ist es `offen` (siehe Auslegung). -/
def wirdFrei (s : Sicherheitslage) : Wertung :=
  if s.verfallenErklaert || !(s.haftgrundWeg || s.festgenommenNachAbs6 || s.ohneFreiheitsstrafeBeendet || s.vollzugBegonnen) then .nein
  else if verfaellt s then .offen else .ja

/-- Musterfall: Die Sicherheit liegt, sonst ist nichts geschehen. -/
def musterSicherheit : Sicherheitslage := ⟨false, false, false, false, false, false, false⟩

/-- Beispiele zu Verfall und Freiwerden. Wer nach der Flucht festgenommen wird, bevor der Verfall ausgesprochen ist: `offen`. -/
theorem finstrg_sicherheit_beispiele :
    verfaellt musterSicherheit = false ∧ verfaellt { musterSicherheit with gefluechtet := true } = true ∧ verfaellt { musterSicherheit with ladungMissachtet := true } = true ∧ wirdFrei musterSicherheit = .nein ∧ wirdFrei { musterSicherheit with haftgrundWeg := true } = .ja ∧
    wirdFrei { musterSicherheit with festgenommenNachAbs6 := true } = .ja ∧ wirdFrei { musterSicherheit with ohneFreiheitsstrafeBeendet := true } = .ja ∧ wirdFrei { musterSicherheit with vollzugBegonnen := true } = .ja ∧
    wirdFrei { musterSicherheit with festgenommenNachAbs6 := true, verfallenErklaert := true } = .nein ∧ wirdFrei { musterSicherheit with gefluechtet := true, festgenommenNachAbs6 := true } = .offen ∧ wirdFrei { musterSicherheit with gefluechtet := true } = .nein := by
  decide

end AustrianLawLean.FinStrG.Untersuchungshaft
