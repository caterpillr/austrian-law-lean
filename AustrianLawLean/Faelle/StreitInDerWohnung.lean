import AustrianLawLean.SPG.Betretungsverbot
import AustrianLawLean.SPG.Normverdeutlichung
import AustrianLawLean.EO.Gewaltschutz
import AustrianLawLean.WaffG.Vorlaeufig
import AustrianLawLean.WaffG.Waffenverbot

/-!
# Fall 6.6: Der Streit in der Wohnung

## Sachverhalt

Lisa und Tom sind verheiratet und wohnen in einer Mietwohnung in einer oberösterreichischen Stadt. Am Freitag, dem
4. Dezember 2026, kommt es spätabends zum Streit; Tom schlägt Lisa mehrfach, sie ruft die Polizei. Die
Beamten nehmen an, dass Tom auch künftig gefährlich werden wird (bestimmte Tatsachen: der Vorfall und
frühere Drohungen), sprechen ein Betretungs- und Annäherungsverbot aus, nehmen die Schlüssel ab und
sagen ihm, er müsse binnen fünf Tagen eine Beratungsstelle für Gewaltprävention kontaktieren. In der
Wohnung liegt ein Jagdgewehr.

Am Montag, dem 7. Dezember, beantragt Lisa beim Bezirksgericht eine einstweilige Verfügung nach
§§ 382b und 382c EO; sie hat keine andere Wohnung. Das Gericht verständigt die Sicherheitsbehörde am
8. Dezember über den Antrag. Es gibt dem Antrag statt und erlässt die einstweilige Verfügung; der
Beschluss wird Tom am 16. Dezember zugestellt. Tom kontaktiert die Beratungsstelle am 8. Dezember.

Bis wann gilt das Betretungs- und Annäherungsverbot, und was wäre ohne Antrag? Gilt das
Waffenverbot nur so lange? Wie lange kann das Gericht Tom aus der Wohnung weisen? Was hätte
passieren können, wenn Tom sich am 11. Dezember (erst am siebenten Tag) gemeldet hätte?

## Was der Fall zeigt

* **Betretungsverbot:** Mit dem rechtzeitig mitgeteilten Antrag endet es mit der Zustellung des
  Beschlusses am 16. Dezember (nach zwölf Tagen), jedenfalls spätestens nach vier Wochen am
  1. Jänner 2027. Ohne Antrag wäre es nach zwei Wochen am Freitag, dem 18. Dezember, zu Ende
  (`betretungsverbot_dauer`). Ein am Samstag angeordnetes Verbot endet ebenfalls an einem Samstag
  (`SPG.Betretungsverbot.samstag_endet_samstag`).
* **Waffenverbot:** Das vorläufige Waffenverbot gilt mit dem Betretungsverbot als ausgesprochen und
  dauert nach dem Wortlaut des § 13 Abs 4 WaffG vier Wochen bis 1. Jänner 2027, wenn nichts früher
  sichergestellt und es nicht früher aufgehoben wird. Die Verständigung des Gerichts über die
  **Erlassung** der einstweiligen Verfügung (hier: das Gericht gibt dem Antrag statt) löst ein neues
  vorläufiges Waffenverbot aus, das jedenfalls bis zu deren Aufhebung gilt (§ 13 Abs 6 WaffG;
  `waffenverbot`). Hätte das Gericht den Antrag abgewiesen, gäbe es diese Folge nicht. Ob das erste
  Waffenverbot mit einer vorzeitigen Aufhebung des Betretungsverbots endet, ist offen.
* **Einstweilige Verfügung:** § 382b EO (Wohnung, sechs Monate) und § 382c EO (Kontakt, ein Jahr) sind
  hier unter den vier im Fall entschiedenen Wertungsannahmen erfüllt (`zusammenlebenUnzumutbar := .ja`,
  `zusammentreffenUnzumutbar := .ja`, `dringendesWohnbeduerfnis := .ja` und
  `schwerwiegendeInteressenGegenMittel := .nein`, also keine entgegenstehenden schwerwiegenden Interessen
  Toms; bleibt `schwerwiegendeInteressenGegenMittel` offen, liefert `kann382c` `offen`). Der Antrag vom 7. Dezember 2026
  fällt unter das geltende Recht (Antrag nach dem 30. Juni 2021, § 502 Abs 7 EO); Hauptverfahren
  wäre bei Verheirateten etwa die Scheidung (§ 382e Abs 4 EO; `einstweilige_verfuegung`). Für
  Lebensgefährten käme nur das Verfahren zur Klärung der Benützungsberechtigung an der Wohnung in
  Betracht.
* **Beratung:** Kontakt am vierten Tag erfüllt die Pflicht; am siebenten Tag ist die Frist versäumt,
  der Wortlaut nennt hier keine ausdrückliche Folge; ohne jeden Kontakt folgt die Ladung
  (`gewaltpraeventionsberatung`).
* **Später:** Wird Tom wegen gefährlicher Drohung (§ 107 StGB) im sozialen Nahraum verurteilt, gilt
  „jedenfalls“ eine bestimmte Tatsache für ein endgültiges Waffenverbot (§ 12 Abs 1a Z 2 WaffG); ohne
  Nahraum nicht (`verurteilung_spaeter`). Die Meldeverpflichtung nach § 38b SPG käme in Betracht
  (`meldeverpflichtung`).

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
SPG § 38a (`NOR40235793`), § 25 (`NOR40229126`), § 38b (`NOR40185376`); EO § 382b (`NOR40233896`),
§ 382c (`NOR40233899`), § 382d (`NOR40233901`), § 382e (`NOR40233916`), § 382f (`NOR40238965`); WaffG
§ 12 (`NOR40271900`), § 13 (`NOR40271901`); AVG §§ 32, 33 (`NOR12063019`, `NOR40254631`).

## Nicht modelliert

* Ob die Voraussetzungen im Einzelfall vorliegen (gefährlicher Angriff, bestimmte Tatsachen,
  Unzumutbarkeit des Zusammenlebens): Parameter, hier angenommen.
* Die Sicherstellung des Gewehrs, die Abnahme der Schlüssel, die Überprüfung durch die
  Sicherheitsbehörde binnen drei Tagen, die Kontrolle innerhalb der ersten drei Tage, die Verständigung
  der Jugendhilfe (falls Kinder in der Wohnung wohnten), Rechtsschutz und das Strafverfahren selbst.
* Die Wirkung der einstweiligen Verfügung im Mietrecht (§ 382a EO) und im Hauptverfahren (§ 382e
  Abs 3 EO).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 6.6: §§ 38a, 38b SPG, §§ 382b bis 382e EO, §§ 12, 13 WaffG | `betretungsverbot_dauer`, `waffenverbot`, `einstweilige_verfuegung`, `gewaltpraeventionsberatung`

namespace AustrianLawLean.Faelle.StreitInDerWohnung

open AVG.Fristen SPG WaffG

/-- Tag der Anordnung des Betretungs- und Annäherungsverbots: Freitag, 4. Dezember 2026. -/
def anordnung : Tag := tagNr 2026 12 4

/-- Toms Gericht: Information über den Antrag am 8. Dezember, Zustellung des Beschlusses am
    16. Dezember. -/
def gericht : Betretungsverbot.Gericht := .antrag (tagNr 2026 12 8) (tagNr 2026 12 16)

/-- Teil 1: Die Voraussetzungen sind erfüllt (Parameter). Das Verbot endet mit der Zustellung am
    16. Dezember 2026 (nach zwölf Tagen, vor Ablauf von vier Wochen); am 16. Dezember ist es noch in
    Kraft, am 17. nicht mehr. Ohne Antrag endete es am Freitag, dem 18. Dezember (zwei Wochen), mit
    verspäteter Information (nach dem 18. Dezember) ebenso. Dem Gefährder darf man 40 Meter von der
    Wohnung wegweisen, 400 Meter nicht. -/
theorem betretungsverbot_dauer :
    Betretungsverbot.darfAnordnen ⟨true, true⟩ = true ∧
    Betretungsverbot.ende anordnung gericht = tagNr 2026 12 16 ∧
    Betretungsverbot.aufrecht anordnung gericht (tagNr 2026 12 16) = true ∧
    Betretungsverbot.aufrecht anordnung gericht (tagNr 2026 12 17) = false ∧
    Betretungsverbot.ende anordnung .keinAntrag = tagNr 2026 12 18 ∧
    wtNr (tagNr 2026 12 18) = 4 ∧
    Betretungsverbot.ende anordnung (.antrag (tagNr 2026 12 19) (tagNr 2026 12 23))
      = tagNr 2026 12 18 ∧
    Betretungsverbot.ende anordnung (.antrag (tagNr 2026 12 8) (tagNr 2027 2 1)) = tagNr 2027 1 1 ∧
    Betretungsverbot.wegweisungMoeglich true 40 = true ∧
    Betretungsverbot.wegweisungMoeglich true 400 = false := by
  decide

/-- Teil 2: Das vorläufige Waffenverbot gilt mit der Anordnung des Betretungsverbots als
    ausgesprochen und ist auf vier Wochen befristet (bis 1. Jänner 2027), wenn nichts sichergestellt
    oder aufgehoben wird; das Betretungsverbot endet schon am 16. Dezember. Mit der Verständigung des
    Gerichts über die Erlassung der einstweiligen Verfügung (Sachverhalt: das Gericht gibt dem Antrag
    statt, § 13 Abs 6 WaffG) folgt ein neues vorläufiges Waffenverbot, das jedenfalls bis zur
    Aufhebung der einstweiligen Verfügung gilt. Ohne Antrag überdauerte das Waffenverbot das
    Betretungsverbot um zwei Wochen. -/
theorem waffenverbot :
    Vorlaeufig.dauer .betretungsverbot (Vorlaeufig.beginn anordnung none) none
      = .bisTag (tagNr 2027 1 1) ∧
    Betretungsverbot.ende anordnung gericht < tagNr 2027 1 1 ∧
    Vorlaeufig.dauer .einstweiligeVerfuegung anordnung none = .bisAufhebungEV ∧
    Betretungsverbot.ende anordnung .keinAntrag + 14 = tagNr 2027 1 1 ∧
    Vorlaeufig.vorpruefung false = .verfahrenNach12 := by
  decide

/-- Lisas Lage nach § 382b und § 382c EO.
    **Angenommen (Tatsachen/Voreinstellungen):** Körperlicher Angriff (`koerperlicherAngriff := true`),
    Antrag liegt vor (`antrag := true`, Voreinstellung).
    **Angenommen (Wertungen):** `zusammenlebenUnzumutbar := .ja`, `zusammentreffenUnzumutbar := .ja`,
    `dringendesWohnbeduerfnis := .ja` und `schwerwiegendeInteressenGegenMittel := .nein` (keine
    entgegenstehenden schwerwiegenden Interessen Toms nach § 382c EO); `psychischBeeintraechtigend`
    bleibt wegen des körperlichen Angriffs `offen`. -/
def lage : EO.Gewaltschutz.Lage :=
  { verhalten := { koerperlicherAngriff := true }, zusammenlebenUnzumutbar := .ja,
    zusammentreffenUnzumutbar := .ja, dringendesWohnbeduerfnis := .ja,
    schwerwiegendeInteressenGegenMittel := .nein }

/-- Teil 3: § 382b und § 382c sind möglich; sechs Monate Wohnung, ein Jahr allgemein; sieben Monate
    nach § 382b wären zu lang. Die Scheidung wäre ein Hauptverfahren nach § 382e Abs 4. Ohne
    Wohnbedürfnis (`dringendesWohnbeduerfnis := .nein`) ginge nur § 382c; ohne Entscheidung über
    entgegenstehende schwerwiegende Interessen bleibt `kann382c` `offen`.
    **Angenommen (Wertungen):** Wie in `lage` (`zusammenlebenUnzumutbar := .ja`,
    `zusammentreffenUnzumutbar := .ja`, `dringendesWohnbeduerfnis := .ja`,
    `schwerwiegendeInteressenGegenMittel := .nein`). -/
theorem einstweilige_verfuegung :
    EO.Gewaltschutz.kann382b lage = .ja ∧ EO.Gewaltschutz.kann382c lage = .ja ∧
    EO.Gewaltschutz.dauerZulaessig .wohnung 6 = true ∧
    EO.Gewaltschutz.dauerZulaessig .wohnung 7 = false ∧
    EO.Gewaltschutz.dauerZulaessig .allgemein 12 = true ∧
    EO.Gewaltschutz.istHauptsache382b .scheidung = true ∧
    EO.Gewaltschutz.kann382b { lage with dringendesWohnbeduerfnis := .nein } = .nein ∧
    EO.Gewaltschutz.kann382c { lage with dringendesWohnbeduerfnis := .nein } = .ja ∧
    EO.Gewaltschutz.kann382c { lage with schwerwiegendeInteressenGegenMittel := .offen } = .offen := by
  decide

/-- Teil 4: Kontakt am 8. Dezember (vierter Tag) erfüllt die Pflicht nach § 38a Abs 8 SPG; Kontakt am
    11. Dezember ist verspätet (der Wortlaut nennt dafür keine ausdrückliche Folge); ohne Kontakt
    folgt die Ladung. Wäre das Betretungsverbot am Tag 2 aufgehoben worden, entfiele die Pflicht. -/
theorem gewaltpraeventionsberatung :
    Betretungsverbot.beratungsFolge anordnung false ⟨some (tagNr 2026 12 8), true⟩ = .erfuellt ∧
    Betretungsverbot.beratungsFolge anordnung false ⟨some (tagNr 2026 12 11), true⟩ = .verspaetet ∧
    Betretungsverbot.beratungsFolge anordnung false ⟨none, false⟩ = .ladung ∧
    Betretungsverbot.beratungsFolge anordnung true ⟨none, false⟩ = .entfaellt := by
  decide

/-- Teil 5: Wird Tom später wegen gefährlicher Drohung (§ 107 StGB) im sozialen Nahraum verurteilt,
    liegt jedenfalls eine bestimmte Tatsache für ein Waffenverbot nach § 12 vor; außerhalb des
    Nahraums nicht (dann bliebe die Prognose). -/
theorem verurteilung_spaeter :
    Waffenverbot.jedenfallsBestimmteTatsache { kategorie := .z2Nahraum, nahraum := true } = true ∧
    Waffenverbot.jedenfallsBestimmteTatsache { kategorie := .z2Nahraum } = false ∧
    Waffenverbot.mussVerbieten true [{ kategorie := .z2Nahraum }] = true := by
  decide

/-- Teil 6: Die Meldeverpflichtung zur Normverdeutlichung nach § 38b SPG (Angriff unter Anwendung von
    Gewalt, Prognose) kommt in Betracht; erscheint er nicht, kann er vorgeführt werden, wenn das im
    Bescheid angedroht ist. -/
theorem meldeverpflichtung :
    Normverdeutlichung.darfAuferlegen ⟨true, true⟩ = true ∧
    Normverdeutlichung.bescheidNoetig false false = true ∧
    Normverdeutlichung.vorfuehrbar true false = true := by
  decide

end AustrianLawLean.Faelle.StreitInDerWohnung
