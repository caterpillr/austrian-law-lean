import AustrianLawLean.Grundlagen.Wertung

/-!
# Anerkennung, Begriffe, Aufbau, Revisionsverband und Kapital (§§ 1 bis 6 WGG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WGG (Gesetzesnummer `10011509`): § 1 (`NOR40177526`), § 2 (`NOR40216867`), § 3 (`NOR40177527`), § 4 (`NOR12148570`), § 5 (`NOR40244827`), § 6 (`NOR40177528`). Das RIS führt die Bestimmungen als Art. 1 § N.

Zitate:
* **§ 1 WGG:**
  * § 1 Abs 1: „Bauvereinigungen in den Rechtsformen einer Genossenschaft, einer Gesellschaft mit beschränkter Haftung und einer Aktiengesellschaft, die ihren Sitz im Inland haben, sind von der Landesregierung als gemeinnützig anzuerkennen, wenn sie die in den Bestimmungen dieses Bundesgesetzes vorgesehenen Bedingungen erfüllen.“
  * § 1 Abs 2 Satz 1: „Bauvereinigungen, die auf Grund dieses Bundesgesetzes als gemeinnützig anerkannt wurden, haben ihre Tätigkeit unmittelbar auf die Erfüllung dem Gemeinwohl dienender Aufgaben des Wohnungs- und Siedlungswesens zu richten, ihr Vermögen der Erfüllung solcher Aufgaben zu widmen und ihren Geschäftsbetrieb regelmäßig prüfen und überwachen zu lassen.“
  * § 1 Abs 2 Satz 2: „Auf gemeinnützige Bauvereinigungen finden die Bestimmungen der Gewerbeordnung 1994, BGBl. Nr. 194, keine Anwendung.“
  * § 1 Abs 3: „Das von gemeinnützigen Bauvereinigungen nach den Grundsätzen ordnungsgemäßer Wirtschaftsführung erwirtschaftete Eigenkapital ist im Sinne eines Generationenausgleichs zur Sicherung einer nachhaltigen Wohnversorgung bestehender und zukünftiger Nutzer auf Dauer für Zwecke des gemeinnützigen Wohnungswesens gebunden und zu verwenden.“
* **§ 2 WGG:**
  * § 2 Satz 1: „Im Sinne der Bestimmungen dieses Bundesgesetzes gelten:“
  * § 2 Z 1: „als Errichtung die wirtschaftliche und technische Vorbereitung der Baulichkeiten, wobei die Verfassung von Plänen für die Einreichung bei der Behörde und die Ausführungsarbeiten von den hiezu befugten Personen vorzunehmen sind, die Überwachung der Ausführungsarbeiten, die Vornahme der Kostenabrechnungen und Durchführung der damit zusammenhängenden Verwaltungsarbeiten; der Errichtung ist die Sanierung größeren Umfanges durch die gleichzeitige Vornahme von Erhaltungs- beziehungsweise Verbesserungsarbeiten gleichzusetzen, sofern nach Abschluß der Sanierung die allgemeinen Teile der Baulichkeit und mindestens die Hälfte der Wohnungen den Erfordernissen gemäß Z 2 entsprechen;“
  * § 2 Z 2: „als normale Ausstattung eine Ausstattung, die bei größter Wirtschaftlichkeit des Baukostenaufwandes unter Bedachtnahme auf die Betriebs- und Instandhaltungskosten und bei einwandfreier Ausführung nach dem jeweiligen Stand der Technik, insbesondere hinsichtlich des Schall-, Wärme-, Feuchtigkeits- und Abgasschutzes sowie der Anschlußmöglichkeit an Fernwärme in hiefür in Betracht kommenden Gebieten, den zeitgemäßen Wohnbedürfnissen entspricht; sie umfaßt jedenfalls ausreichende Anschlußmöglichkeiten für Sanitäreinrichtungen und Haushaltsgeräte, muß jedoch nicht die Oberflächenendausführung im Inneren der Wohnung umfassen; sie umfaßt jedenfalls auch eine verpflichtend vorgeschriebene Gestaltung nach den Erfordernissen barrierefreien Bauens;“
  * § 2 Z 3: „als Heim eine zur Befriedigung des regelmäßigen Wohnbedürfnisses ihrer Bewohner bestimmte Baulichkeit in normaler Ausstattung, die neben den Wohn- oder Schlafräumen auch die für die Verwaltung und für die Unterbringung des Personals erforderlichen Räume und allenfalls auch gemeinsame Küchen, Speise-, Aufenthalts- und zur vorübergehenden Unterbringung von Heimbewohnern bestimmte Krankenräume sowie allenfalls gemeinsame Anlagen enthält.“
* **§ 3 WGG:**
  * § 3: „Eine Bauvereinigung muss nach ihrem Aufbau, insbesondere der Eignung und Zuverlässigkeit ihrer Eigentümer und Organwalter sowie ihrer wirtschaftlichen Leistungsfähigkeit, insbesondere ihrer Eigenkapitalausstattung (§ 6), als geeignet erscheinen, einen entsprechenden Beitrag zur Befriedigung der Nachfrage nach Wohnungen zu leisten.“
* **§ 4 WGG:**
  * § 4: „Der Genossenschaftsvertrag, der Gesellschaftsvertrag oder die Satzung muß diesem Bundesgesetz entsprechen und den örtlichen Geschäftsbereich festlegen.“
* **§ 5 WGG:**
  * § 5 Abs 1 Satz 1: „Die Bauvereinigung hat ohne Rücksicht auf die Rechtsform, in der sie errichtet wurde, einem nach dem Genossenschaftsrevisionsgesetz 1997, BGBl. I Nr. 127 zulässigen Revisionsverband anzugehören, der über einen eigenen, den Voraussetzungen des Genossenschaftsrevisionsgesetz 1997 und des Abschlussprüfer-Aufsichtsgesetz, BGBl. I Nr. 83/2016, genügenden, ständigen Prüfungsbetrieb verfügt, dessen Tätigkeitsbereich sich auf das gesamte Bundesgebiet erstreckt und dessen Satzung vorsieht, daß die Aufnahme einer als gemeinnützig anerkannten Bauvereinigung nicht abgelehnt werden kann und die Prüfung auch die Einhaltung der Bestimmungen dieses Bundesgesetzes einschließt.“
  * § 5 Abs 1 Satz 2: „Unter diesen Voraussetzungen kommt einem Revisionsverband hinsichtlich der Gebühren- und Abgabenbefreiung sowie der Bestimmung über die Nichtanwendung der Gewerbeordnung 1994 die Rechtsstellung einer gemeinnützigen Bauvereinigung zu.“
  * § 5 Abs 2 Satz 1: „Der Bundesminister für wirtschaftliche Angelegenheiten kann durch Verordnung Prüfungsrichtlinien erlassen, die Regelungen über den Gegenstand, die Durchführung und die Auswertung der Prüfung, insbesondere Vorschriften über die Feststellung der wirtschaftlichen Verhältnisse und der Ordnungsmäßigkeit der Geschäftsgebarung, die Vorbereitung und den Verlauf der Prüfung sowie die Art und den Umfang der Berichterstattung zu enthalten haben.“
  * § 5 Abs 2 Satz 2: „In der Verordnung ist insbesondere die Prüfung der Einhaltung des gesetzlichen Wirkungsbereiches der Bauvereinigung vorzusehen.“
  * § 5 Abs 2 Satz 3: „Vor Erlassung der Verordnung ist auch jeder Revisionsverband im Sinne des Abs. 1 anzuhören.“
  * § 5 Abs 3: „Auf einen Revisionsverband im Sinne des Abs. 1 ist § 19a Genossenschaftsrevisionsgesetz 1997, BGBl. I Nr. 127/1997, nicht anzuwenden.“
* **§ 6 WGG:**
  * § 6 Abs 1 Satz 1: „Der Geschäftsanteil an einer Bauvereinigung in der Rechtsform einer Genossenschaft muß mindestens 218 € betragen und muß voll eingezahlt sein.“
  * § 6 Abs 1 Satz 2: „Die Zahl der Genossenschafter hat mindestens 60 zu betragen.“
  * § 6 Abs 1 Satz 3: „Kein Genossenschafter darf über mehr als eine Stimme in der Generalversammlung verfügen, sofern die Geschäftsanteile nicht mehrheitlich im Eigentum einer oder mehrerer Gebietskörperschaften stehen.“
  * § 6 Abs 2 Satz 1: „Das Mindeststammkapital einer Bauvereinigung in der Rechtsform einer Gesellschaft mit beschränkter Haftung sowie das Mindestgrundkapital einer Bauvereinigung in der Rechtsform einer Aktiengesellschaft hat jeweils drei Mio. € zu betragen und muß voll eingezahlt sein.“
  * § 6 Abs 2 Satz 2: „Die Aktien müssen auf Namen lauten.“
  * § 6 Abs 2 Satz 3: „Die Umwandlung dieser Aktien in Inhaberaktien muß im Gesellschaftsvertrag ausgeschlossen sein.“
  * § 6 Abs 3: „Die Übertragung von Geschäftsanteilen an einer Gesellschaft mit beschränkter Haftung oder die Übertragung von Aktien muß an die Zustimmung des Aufsichtsrates gebunden sein.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz, je erste 10 Treffer mit Text): § 1 (14 Treffer, nur 10 gelesen), § 2 (3), § 3 (2), § 4 (2), § 5 (2), § 6 (2). VwGH und VfGH nicht abgefragt.

Gerechnet:
* Zu § 1 Abs 2 Satz 2, OGH **RS0083235** (`ECLI:AT:OGH0002:1988:RS0083235`, 4Ob375/86; 1988-10-11): »Diese Ausnahme vom Anwendungsbereich der Gewerbeordnung bezieht sich auf sämtliche vom WGG zugelassene Tätigkeiten solcher Vereinigungen« (`AnerkennungAufbau.gewoAnwendbar1`).

Nicht übernommen (keine Rechenregel zu §§ 1 bis 6):
* OGH **RS0083207** (`ECLI:AT:OGH0002:1988:RS0083207`, 4Ob375/86): Verfassungsmäßigkeit des § 1 Abs 2 Satz 2, keine Voraussetzung.
* OGH **RS0083295** (`ECLI:AT:OGH0002:1961:RS0083295`, 2Ob482/61 u. a.): »Das WGG normiert nicht unmittelbare Wirkungen auf die einzelnen Verträge« (Aussage über die Vertragsfolgen, nicht über die Anerkennung; alte Gliederung).
* OGH **RS0083289** (`ECLI:AT:OGH0002:1971:RS0083289`, 8Ob10/71): Verträge zwischen Nutzungsberechtigtem und Drittem.
* OGH **RS0069674** (`ECLI:AT:OGH0002:1990:RS0069674`, 5Ob32/90): »"Errichtung des Gebäudes" in dieser Bestimmung ist in dem durch § 2 Abs 1 WGG definierten Umfang zu verstehen.« Die Bestimmung, auf die sich der Satz bezieht, ist aus dem Rechtssatz nicht erkennbar, und § 2 hat heute keine Absätze (frühere Gliederung).
* OGH **RS0020645**, **RS0008968**, **RS0020372**, **RS0083264**, **RS0083278**, **RS0014886**, **RS0020349**: Nutzungsvertrag, Nutzungsrechte und Aufnahme in die Genossenschaft, nicht §§ 1 bis 6.
* OGH **RS0068510** (`ECLI:AT:OGH0002:1957:RS0068510`): Kündigungsgrund nach § 19 MG.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 1 Abs 2 Satz 2 nimmt die Gewerbeordnung für Bauvereinigungen ohne Einschränkung aus; RS0083235 bezieht die Ausnahme auf zugelassene Tätigkeiten. Für nicht zugelassene Tätigkeiten gibt das Modell ‚offen‘.
* § 3 verlangt ein Gesamturteil nach dem Aufbau; Eignung und Zuverlässigkeit von Eigentümern und Organwaltern und die wirtschaftliche Leistungsfähigkeit sind mit ‚insbesondere‘ genannt. Das Modell liest sie als Gegenstände des Gesamturteils, nicht als notwendige Voraussetzungen (Lesart): Es entscheidet allein das Gesamturteil (`eignung3_gesamturteil_entscheidet`).
* § 5 Abs 1 Satz 2 sagt nur, was unter den Voraussetzungen gilt; sonst ist es offen.
* § 6 Abs 1 Satz 3 sagt nicht, wie viele Stimmen bei Mehrheit von Gebietskörperschaften zulässig sind.

## Befunde

* **Anerkennung (`anerkennung1_beispiele`)** ist eine hinreichende Bedingung: fehlt eine Voraussetzung, ordnet § 1 Abs 1 nichts an.
* **Sanierung größeren Umfanges (`sanierung_beispiele`):** Mindestens die Hälfte der Wohnungen muss Z 2 entsprechen; bei ungerader Zahl zählt aufgerundet.
* **Kapital (`maengel6_beispiele`, `genossenschaft6_grenzen`):** 218 Euro je Geschäftsanteil, 60 Genossenschafter, drei Millionen Euro Nennkapital.
* **Stimmrecht (`stimmen6_grenzen`):** Die Ein-Stimmen-Regel entfällt erst bei mehr als der Hälfte der Anteile in der Hand von Gebietskörperschaften.

**Annahmen:** Geld in Cent; die Befugnis in § 2 Z 1 verlangt nur für Einreichpläne und Ausführungsarbeiten die hiezu befugten Personen. ‚Jedenfalls‘ in § 2 Z 2 macht die genannten Merkmale notwendig, nicht hinreichend.

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026: 104 Mutanten, 99 gültig, 94 getötet, 5 überlebt, 5 ungültig. Die 5 Überlebenden vertauschen die Argumente von `Wertung.und` (gleichwertig, das Und ist kommutativ). Ohne brechenden Mutanten: die Sätze über unerhebliche Umstände, die Sätze zu `eignung3` (keine Mutante, jede andere Funktion widerspricht `eignung3_gesamturteil_entscheidet`) und `richtlinien_beispiele`, `anhoerung5_beispiele` (die Definitionen erreicht das Werkzeug nicht; gezielte Mutanten, `any` statt `all` und ein festes Ergebnis, scheitern).

## Nicht modelliert

* @nicht-modelliert p2/t1/satz1: Einleitungssatz der Begriffsbestimmungen; die Begriffe stehen in den Ziffern.
* Die Wertungen (Eignung, zeitgemäße Wohnbedürfnisse) und die Erlassung der Verordnung nach § 5 Abs 2.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1–6 WGG, OGH RS0083235 | `anerkennung1_beispiele`, `sanierung_beispiele`, `istHeim_beispiele`, `maengel6_beispiele`, `stimmen6_grenzen`, `revisionsverband_beispiele`

namespace AustrianLawLean.WGG.AnerkennungAufbau

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 1: Anerkennung, Pflichten, Gewerbeordnung, Vermögensbindung -/

/-- Rechtsform einer Bauvereinigung. -/
inductive Rechtsform where
  | genossenschaft
  | gmbh
  | aktiengesellschaft
  | sonstige
  deriving DecidableEq, Repr

/-- Folge des § 1 Abs 1 für die Landesregierung. -/
inductive Anerkennung1 where
  /-- Sie ist als gemeinnützig anzuerkennen. -/
  | anzuerkennen
  /-- Der Satz ordnet für diesen Fall nichts an. -/
  | nichtGeregelt
  /-- Die Erfüllung der Bedingungen ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 1 Abs 1: Genossenschaft, GmbH oder AG mit Sitz im Inland sind anzuerkennen, wenn sie die Bedingungen des Gesetzes erfüllen. Der Satz ist
    eine hinreichende Bedingung: Fehlt eine Voraussetzung, sagt er nichts.

    @key p1/abs1 -/
def anerkennung1 (form : Rechtsform) (sitzInland : Bool) (bedingungenErfuellt : Wertung) : Anerkennung1 :=
  if form = .sonstige || !sitzInland then .nichtGeregelt
  else match bedingungenErfuellt with
    | .ja => .anzuerkennen
    | .nein => .nichtGeregelt
    | .offen => .offen

/-- Die drei Rechtsformen mit Sitz im Inland; jede Voraussetzung einzeln fehlend. -/
theorem anerkennung1_beispiele :
    anerkennung1 .genossenschaft true .ja = .anzuerkennen ∧ anerkennung1 .gmbh true .ja = .anzuerkennen ∧
    anerkennung1 .aktiengesellschaft true .ja = .anzuerkennen ∧ anerkennung1 .sonstige true .ja = .nichtGeregelt ∧
    anerkennung1 .gmbh false .ja = .nichtGeregelt ∧ anerkennung1 .gmbh true .nein = .nichtGeregelt ∧
    anerkennung1 .gmbh true .offen = .offen := by decide

/-- § 1 Abs 2 Satz 1: die drei Pflichten einer anerkannten Bauvereinigung. -/
structure Pflichten1 where
  /-- Tätigkeit unmittelbar auf dem Gemeinwohl dienende Aufgaben gerichtet. -/
  taetigkeitGemeinwohl : Wertung
  /-- Vermögen der Erfüllung solcher Aufgaben gewidmet. -/
  vermoegenGewidmet : Wertung
  /-- Geschäftsbetrieb regelmäßig prüfen und überwachen gelassen. -/
  geprueft : Wertung

/-- § 1 Abs 2 Satz 1: Erfüllt eine anerkannte Bauvereinigung alle drei Pflichten? Ein Nein einer Pflicht schlägt offen. Für eine nicht anerkannte
    Bauvereinigung sagt der Satz nichts (`none`).

    @key p1/abs2/satz1 -/
def pflichtenErfuellt1 (anerkannt : Bool) (p : Pflichten1) : Option Wertung :=
  if anerkannt then some (Wertung.und p.taetigkeitGemeinwohl (Wertung.und p.vermoegenGewidmet p.geprueft)) else none

/-- Jede der drei Pflichten allein fehlend ergibt Nein, auch wenn eine andere offen ist. -/
theorem pflichtenErfuellt1_beispiele :
    pflichtenErfuellt1 true ⟨.ja, .ja, .ja⟩ = some .ja ∧ pflichtenErfuellt1 true ⟨.nein, .ja, .ja⟩ = some .nein ∧
    pflichtenErfuellt1 true ⟨.ja, .nein, .offen⟩ = some .nein ∧ pflichtenErfuellt1 true ⟨.offen, .ja, .nein⟩ = some .nein ∧
    pflichtenErfuellt1 true ⟨.ja, .offen, .ja⟩ = some .offen ∧ pflichtenErfuellt1 false ⟨.ja, .ja, .ja⟩ = none := by decide

/-- Art der Tätigkeit für die Frage der Gewerbeordnung. -/
inductive Taetigkeit1 where
  /-- Vom WGG zugelassene Haupt- oder Nebengeschäfte (RS0083235). -/
  | zugelassen
  /-- Eine vom WGG nicht zugelassene Tätigkeit. -/
  | nichtZugelassen
  deriving DecidableEq, Repr

/-- § 1 Abs 2 Satz 2 mit RS0083235: Die Gewerbeordnung 1994 findet auf eine gemeinnützige Bauvereinigung keine Anwendung; der Rechtssatz bezieht das auf
    sämtliche vom WGG zugelassenen Tätigkeiten, auch die Nebengeschäfte nach § 7 Abs 3. Für nicht zugelassene Tätigkeiten sagt der Rechtssatz nichts;
    ob der Wortlaut sie mitumfasst, ist offen. Für andere Rechtsträger sagt der Satz nichts.

    @key p1/abs2/satz2 -/
def gewoAnwendbar1 (gemeinnuetzig : Bool) (t : Taetigkeit1) : Wertung :=
  if gemeinnuetzig then
    match t with
    | .zugelassen => .nein
    | .nichtZugelassen => .offen
  else .offen

/-- Zugelassene Tätigkeiten einer gemeinnützigen Bauvereinigung nie unter der Gewerbeordnung. -/
theorem gewoAnwendbar1_beispiele :
    gewoAnwendbar1 true .zugelassen = .nein ∧ gewoAnwendbar1 true .nichtZugelassen = .offen ∧
    gewoAnwendbar1 false .zugelassen = .offen := by decide

/-- § 1 Abs 3: Darf das nach ordnungsgemäßer Wirtschaftsführung erwirtschaftete Eigenkapital für einen Zweck verwendet werden? Es ist für Zwecke des
    gemeinnützigen Wohnungswesens gebunden: ein anderer Zweck ist ausgeschlossen; für einen solchen Zweck sagt der Satz nicht, dass jede Verwendung
    zulässig ist.

    @key p1/abs3 -/
def eigenkapitalVerwendbar1 (zweckGemeinnuetzigesWohnen : Wertung) : Wertung :=
  match zweckGemeinnuetzigesWohnen with
  | .nein => .nein
  | _ => .offen

/-- Nur ein fremder Zweck ist festgestellt ausgeschlossen. -/
theorem eigenkapitalVerwendbar1_beispiele :
    eigenkapitalVerwendbar1 .nein = .nein ∧ eigenkapitalVerwendbar1 .ja = .offen ∧ eigenkapitalVerwendbar1 .offen = .offen := by decide

/-! ## § 2: Begriffe -/

/-- § 2 Z 1 erster Teil: Tätigkeiten, die zur Errichtung gehören. -/
inductive Errichtungstaetigkeit where
  | wirtschaftlicheVorbereitung
  | technischeVorbereitung
  | ueberwachung
  | kostenabrechnung
  | verwaltungsarbeiten
  /-- Verfassung von Plänen für die Einreichung bei der Behörde. -/
  | einreichplaene
  /-- Die Ausführungsarbeiten. -/
  | ausfuehrungsarbeiten
  deriving DecidableEq, Repr

/-- § 2 Z 1: Verlangt die Ziffer für die Tätigkeit die hiezu befugten Personen? Pläne für die Einreichung und Ausführungsarbeiten sind von ihnen
    vorzunehmen (`true`); für die anderen Tätigkeiten nennt die Ziffer keine Befugnis (`false` heißt nur: § 2 Z 1 verlangt keine, andere Vorschriften
    bleiben unberührt).

    @key p2/z1 -/
def errichtungVonBefugtenNoetig (t : Errichtungstaetigkeit) : Bool :=
  match t with
  | .einreichplaene | .ausfuehrungsarbeiten => true
  | _ => false

/-- Nur Pläne und Ausführung verlangen nach der Ziffer eine Befugnis. -/
theorem errichtungVonBefugtenNoetig_beispiele :
    errichtungVonBefugtenNoetig .einreichplaene = true ∧ errichtungVonBefugtenNoetig .ausfuehrungsarbeiten = true ∧
    errichtungVonBefugtenNoetig .ueberwachung = false ∧ errichtungVonBefugtenNoetig .wirtschaftlicheVorbereitung = false ∧
    errichtungVonBefugtenNoetig .technischeVorbereitung = false ∧ errichtungVonBefugtenNoetig .kostenabrechnung = false ∧
    errichtungVonBefugtenNoetig .verwaltungsarbeiten = false := by decide

/-- § 2 Z 1 zweiter Teil: eine Sanierung. -/
structure Sanierung where
  /-- Gleichzeitige Vornahme von Erhaltungs- beziehungsweise Verbesserungsarbeiten. -/
  gleichzeitigeArbeiten : Bool
  groesserenUmfanges : Wertung
  /-- Die allgemeinen Teile entsprechen nach Abschluss Z 2. -/
  allgemeineTeileEntsprechen : Wertung
  wohnungenGesamt : Nat
  /-- Wohnungen, die nach Abschluss Z 2 entsprechen. -/
  wohnungenEntsprechend : Nat

/-- § 2 Z 1: Ist die Sanierung der Errichtung gleichzusetzen? „Sofern“ nach Abschluss die allgemeinen Teile und mindestens die Hälfte der Wohnungen Z 2
    entsprechen: eine notwendige Bedingung. Ohne gleichzeitige Arbeiten ist keine Sanierung im Sinn der Ziffer erfasst (nichts gesagt), ebenso bei
    unmöglichen Zahlen (keine Wohnung oder mehr entsprechende als vorhandene).

    @key p2/z1 -/
def sanierungGleichzusetzen (s : Sanierung) : Wertung :=
  if !s.gleichzeitigeArbeiten || s.wohnungenGesamt = 0 || decide (s.wohnungenGesamt < s.wohnungenEntsprechend) then .offen
  else
    let haelfte : Wertung := Wertung.ofBool (decide (s.wohnungenGesamt ≤ 2 * s.wohnungenEntsprechend))
    Wertung.und haelfte (Wertung.und s.groesserenUmfanges s.allgemeineTeileEntsprechen)

/-- Genau die Hälfte reicht, eine weniger nicht; jede Voraussetzung einzeln fehlend. -/
theorem sanierung_beispiele :
    sanierungGleichzusetzen ⟨true, .ja, .ja, 10, 5⟩ = .ja ∧ sanierungGleichzusetzen ⟨true, .ja, .ja, 10, 4⟩ = .nein ∧
    sanierungGleichzusetzen ⟨true, .ja, .ja, 9, 5⟩ = .ja ∧ sanierungGleichzusetzen ⟨true, .ja, .ja, 9, 4⟩ = .nein ∧
    sanierungGleichzusetzen ⟨true, .nein, .ja, 10, 5⟩ = .nein ∧ sanierungGleichzusetzen ⟨true, .ja, .nein, 10, 5⟩ = .nein ∧
    sanierungGleichzusetzen ⟨true, .offen, .ja, 10, 5⟩ = .offen ∧ sanierungGleichzusetzen ⟨false, .ja, .ja, 10, 10⟩ = .offen ∧
    sanierungGleichzusetzen ⟨true, .ja, .ja, 0, 0⟩ = .offen ∧ sanierungGleichzusetzen ⟨true, .ja, .ja, 4, 5⟩ = .offen ∧
    sanierungGleichzusetzen ⟨true, .ja, .ja, 4, 4⟩ = .ja := by decide

/-- § 2 Z 2: Merkmale einer Ausstattung. -/
structure Ausstattung where
  /-- Ausreichende Anschlussmöglichkeiten für Sanitäreinrichtungen und Haushaltsgeräte (ob ausreichend, ist eine Wertung). -/
  anschluesseSanitaerUndGeraete : Wertung
  /-- Eine verpflichtend vorgeschriebene barrierefreie Gestaltung besteht. -/
  barrierefreiVorgeschrieben : Bool
  barrierefreiGestaltet : Bool
  /-- Oberflächenendausführung im Inneren der Wohnung (nach Z 2 nicht nötig). -/
  oberflaechenEndausfuehrung : Bool
  /-- Entspricht bei größter Wirtschaftlichkeit, einwandfreier Ausführung und nach dem Stand der Technik den zeitgemäßen Wohnbedürfnissen. -/
  zeitgemaess : Wertung

/-- § 2 Z 2: Normale Ausstattung. „Jedenfalls“ umfasst sie die Anschlussmöglichkeiten und eine vorgeschriebene barrierefreie Gestaltung: fehlt eines,
    ist es keine; die Oberflächenendausführung muss sie nicht umfassen. Im Übrigen entscheidet die Wertung.

    @key p2/z2 -/
def normaleAusstattung (a : Ausstattung) : Wertung :=
  if a.barrierefreiVorgeschrieben && !a.barrierefreiGestaltet then .nein
  else Wertung.und a.anschluesseSanitaerUndGeraete a.zeitgemaess

/-- Die Oberflächenendausführung ist unerheblich. -/
theorem normaleAusstattung_oberflaeche (a : Ausstattung) :
    normaleAusstattung { a with oberflaechenEndausfuehrung := true } = normaleAusstattung { a with oberflaechenEndausfuehrung := false } := rfl

/-- Die beiden Mindestmerkmale; ohne Vorschrift ist Barrierefreiheit nicht nötig. -/
theorem normaleAusstattung_beispiele :
    normaleAusstattung ⟨.ja, true, true, false, .ja⟩ = .ja ∧ normaleAusstattung ⟨.nein, true, true, false, .ja⟩ = .nein ∧
    normaleAusstattung ⟨.ja, true, false, false, .ja⟩ = .nein ∧ normaleAusstattung ⟨.ja, false, false, false, .ja⟩ = .ja ∧
    normaleAusstattung ⟨.ja, false, false, true, .nein⟩ = .nein ∧ normaleAusstattung ⟨.ja, false, false, false, .offen⟩ = .offen ∧
    normaleAusstattung ⟨.offen, false, false, false, .ja⟩ = .offen ∧ normaleAusstattung ⟨.offen, false, false, false, .nein⟩ = .nein := by decide

/-- § 2 Z 3: Merkmale einer Baulichkeit als Heim. -/
structure Heim where
  /-- Zur Befriedigung des regelmäßigen Wohnbedürfnisses ihrer Bewohner bestimmt. -/
  regelmaessigesWohnbeduerfnis : Wertung
  ausstattung : Ausstattung
  /-- Räume für Verwaltung und Unterbringung des Personals. -/
  verwaltungsUndPersonalraeume : Bool
  /-- Gemeinsame Küchen, Speise-, Aufenthalts- und Krankenräume (allenfalls). -/
  gemeinschaftsraeume : Bool

/-- § 2 Z 3: Ist die Baulichkeit ein Heim? Zweck, normale Ausstattung (Z 2) und Verwaltungs- und Personalräume müssen vorliegen; die Gemeinschaftsräume
    stehen unter „allenfalls“.

    @key p2/z3 -/
def istHeim (h : Heim) : Wertung :=
  if !h.verwaltungsUndPersonalraeume then .nein
  else Wertung.und h.regelmaessigesWohnbeduerfnis (normaleAusstattung h.ausstattung)

/-- Gemeinschaftsräume sind unerheblich. -/
theorem istHeim_gemeinschaftsraeume (h : Heim) :
    istHeim { h with gemeinschaftsraeume := true } = istHeim { h with gemeinschaftsraeume := false } := rfl

/-- Jedes notwendige Merkmal einzeln fehlend. -/
theorem istHeim_beispiele :
    istHeim ⟨.ja, ⟨.ja, false, false, false, .ja⟩, true, false⟩ = .ja ∧
    istHeim ⟨.nein, ⟨.ja, false, false, false, .ja⟩, true, true⟩ = .nein ∧
    istHeim ⟨.ja, ⟨.nein, false, false, false, .ja⟩, true, true⟩ = .nein ∧
    istHeim ⟨.ja, ⟨.ja, false, false, false, .ja⟩, false, true⟩ = .nein ∧
    istHeim ⟨.offen, ⟨.ja, false, false, false, .ja⟩, true, false⟩ = .offen := by decide

/-! ## §§ 3 und 4: Eignung und Vertrag -/

/-- § 3: Erscheint die Bauvereinigung nach ihrem Aufbau als geeignet? Es entscheidet das Gesamturteil. Die mit „insbesondere“ genannten Umstände
    (Eignung und Zuverlässigkeit von Eigentümern und Organwaltern; wirtschaftliche Leistungsfähigkeit, insbesondere Eigenkapitalausstattung nach § 6)
    gehören zu seinen Gegenständen, sind aber keine selbstständigen Voraussetzungen (Lesart): Fehlt einer und steht das Gesamturteil nicht fest, ist es
    offen.

    @key p3/t1 -/
def eignung3 (_eigentuemerUndOrganwalter _wirtschaftlicheLeistungsfaehigkeit gesamturteil : Wertung) : Wertung := gesamturteil

/-- Die genannten Umstände ersetzen das Gesamturteil nicht (ausgewiesen: entfaltet `eignung3`). -/
theorem eignung3_gesamturteil_entscheidet (e w g : Wertung) : eignung3 e w g = g := rfl

/-- Ein fehlender Umstand allein verneint nicht; steht das Gesamturteil fest, gilt es. -/
theorem eignung3_beispiele :
    eignung3 .ja .ja .ja = .ja ∧ eignung3 .nein .ja .offen = .offen ∧ eignung3 .ja .nein .offen = .offen ∧ eignung3 .nein .ja .ja = .ja ∧
    eignung3 .ja .ja .nein = .nein := by decide

/-- § 4: Genossenschaftsvertrag, Gesellschaftsvertrag oder Satzung muss dem Gesetz entsprechen und den örtlichen Geschäftsbereich festlegen.

    @key p4/t1 -/
def vertrag4Entspricht (entsprichtGesetz : Wertung) (oertlicherGeschaeftsbereichFestgelegt : Bool) : Wertung :=
  Wertung.und entsprichtGesetz (Wertung.ofBool oertlicherGeschaeftsbereichFestgelegt)

/-- Beide Anforderungen. -/
theorem vertrag4_beispiele :
    vertrag4Entspricht .ja true = .ja ∧ vertrag4Entspricht .nein true = .nein ∧ vertrag4Entspricht .ja false = .nein ∧
    vertrag4Entspricht .offen true = .offen := by decide

/-! ## § 5: Revisionsverband -/

/-- § 5 Abs 1 Satz 1: Merkmale eines Revisionsverbandes. -/
structure Revisionsverband where
  /-- Nach dem Genossenschaftsrevisionsgesetz 1997 zulässig. -/
  zulaessigNachGenRevG : Bool
  /-- Eigener ständiger Prüfungsbetrieb, der dem GenRevG 1997 und dem APAG genügt. -/
  eigenerPruefungsbetrieb : Bool
  /-- Tätigkeitsbereich erstreckt sich auf das gesamte Bundesgebiet. -/
  bundesweit : Bool
  /-- Satzung: Aufnahme einer anerkannten Bauvereinigung kann nicht abgelehnt werden. -/
  aufnahmeUnabweisbar : Bool
  /-- Satzung: Die Prüfung schließt die Einhaltung des WGG ein. -/
  prueftWggEinhaltung : Bool

/-- § 5 Abs 1 Satz 1: Erfüllt der Verband alle genannten Anforderungen?

    @key p5/abs1/satz1 -/
def revisionsverbandGeeignet (v : Revisionsverband) : Bool :=
  v.zulaessigNachGenRevG && v.eigenerPruefungsbetrieb && v.bundesweit && v.aufnahmeUnabweisbar && v.prueftWggEinhaltung

/-- Die Zugehörigkeit einer Bauvereinigung. -/
structure Zugehoerigkeit5 where
  rechtsform : Rechtsform
  /-- Der Verband, dem sie angehört (`none`: keinem). -/
  verband : Option Revisionsverband

/-- § 5 Abs 1 Satz 1: Die Bauvereinigung hat „ohne Rücksicht auf die Rechtsform“ einem solchen Verband anzugehören. -/
def angehoerigkeitErfuellt (z : Zugehoerigkeit5) : Bool :=
  match z.verband with
  | some v => revisionsverbandGeeignet v
  | none => false

/-- Die Rechtsform ist unerheblich. -/
theorem angehoerigkeit_rechtsform (z : Zugehoerigkeit5) (a b : Rechtsform) :
    angehoerigkeitErfuellt { z with rechtsform := a } = angehoerigkeitErfuellt { z with rechtsform := b } := rfl

/-- Jede Anforderung einzeln fehlend. -/
theorem revisionsverband_beispiele :
    revisionsverbandGeeignet ⟨true, true, true, true, true⟩ = true ∧ revisionsverbandGeeignet ⟨false, true, true, true, true⟩ = false ∧
    revisionsverbandGeeignet ⟨true, false, true, true, true⟩ = false ∧ revisionsverbandGeeignet ⟨true, true, false, true, true⟩ = false ∧
    revisionsverbandGeeignet ⟨true, true, true, false, true⟩ = false ∧ revisionsverbandGeeignet ⟨true, true, true, true, false⟩ = false ∧
    angehoerigkeitErfuellt ⟨.gmbh, none⟩ = false ∧ angehoerigkeitErfuellt ⟨.gmbh, some ⟨true, true, true, true, true⟩⟩ = true := by decide

/-- Bereiche, für die ein geeigneter Verband die Stellung einer gemeinnützigen Bauvereinigung hat. -/
inductive Verbandsbereich where
  | gebuehrenUndAbgabenbefreiung
  | nichtanwendungGewerbeordnung
  | sonstiger
  deriving DecidableEq, Repr

/-- § 5 Abs 1 Satz 2: „Unter diesen Voraussetzungen“ kommt dem Verband in zwei Bereichen die Rechtsstellung einer gemeinnützigen Bauvereinigung zu.
    Sonst sagt der Satz nichts.

    @key p5/abs1/satz2 -/
def verbandHatStellung (v : Revisionsverband) (b : Verbandsbereich) : Wertung :=
  if revisionsverbandGeeignet v then
    match b with
    | .gebuehrenUndAbgabenbefreiung | .nichtanwendungGewerbeordnung => .ja
    | .sonstiger => .offen
  else .offen

/-- Nur ein geeigneter Verband und nur die zwei genannten Bereiche. -/
theorem verbandStellung_beispiele :
    verbandHatStellung ⟨true, true, true, true, true⟩ .gebuehrenUndAbgabenbefreiung = .ja ∧
    verbandHatStellung ⟨true, true, true, true, true⟩ .nichtanwendungGewerbeordnung = .ja ∧
    verbandHatStellung ⟨true, true, true, true, true⟩ .sonstiger = .offen ∧
    verbandHatStellung ⟨true, true, true, true, false⟩ .nichtanwendungGewerbeordnung = .offen := by decide

/-- § 5 Abs 2 Satz 1 und 2: Gegenstände, die eine Prüfungsrichtlinienverordnung zu enthalten hat. -/
inductive Pruefthema where
  | gegenstand
  | durchfuehrung
  | auswertung
  | wirtschaftlicheVerhaeltnisse
  | ordnungsmaessigkeitDerGeschaeftsgebarung
  | vorbereitungUndVerlauf
  | berichterstattung
  | gesetzlicherWirkungsbereich
  deriving DecidableEq, Repr

/-- § 5 Abs 2 Satz 1 und 2: die verlangten Gegenstände. -/
def pruefthemen : List Pruefthema :=
  [.gegenstand, .durchfuehrung, .auswertung, .wirtschaftlicheVerhaeltnisse, .ordnungsmaessigkeitDerGeschaeftsgebarung, .vorbereitungUndVerlauf,
    .berichterstattung, .gesetzlicherWirkungsbereich]

/-- § 5 Abs 2 Satz 1 und 2: Enthält die Verordnung, soweit sie erlassen wird, alle verlangten Gegenstände? Die Erlassung selbst ist eine Ermächtigung.

    @key p5/abs2/satz1
    @key p5/abs2/satz2 -/
def richtlinienVollstaendig (geregelt : List Pruefthema) : Bool := pruefthemen.all (fun t => geregelt.contains t)

/-- Jeder Gegenstand steht in der Liste. -/
theorem pruefthemen_vollstaendig (t : Pruefthema) : t ∈ pruefthemen := by
  cases t <;> decide

/-- Fehlt einer der acht Gegenstände, ist die Verordnung unvollständig. -/
theorem richtlinien_beispiele :
    richtlinienVollstaendig pruefthemen = true ∧
    pruefthemen.all (fun t => !richtlinienVollstaendig (pruefthemen.filter (fun u => u != t))) = true := by decide

/-- § 5 Abs 2 Satz 3: Vor der Erlassung ist jeder Revisionsverband anzuhören. Verbände sind Nummern.

    @key p5/abs2/satz3 -/
def alleVerbaendeAngehoert (verbaende angehoert : List Nat) : Bool := verbaende.all (fun v => angehoert.contains v)

/-- Ein fehlender Verband genügt. -/
theorem anhoerung5_beispiele :
    alleVerbaendeAngehoert [1, 2] [2, 1] = true ∧ alleVerbaendeAngehoert [1, 2] [1] = false ∧ alleVerbaendeAngehoert [1] [1, 3] = true := by decide

/-- § 5 Abs 3: Auf einen Revisionsverband ist § 19a GenRevG 1997 nicht anzuwenden; für andere sagt der Absatz nichts.

    @key p5/abs3 -/
def genRevG19aAnwendbar (istRevisionsverband : Bool) : Wertung := if istRevisionsverband then .nein else .offen

/-- Nur für den Revisionsverband. -/
theorem genRevG19a_beispiele : genRevG19aAnwendbar true = .nein ∧ genRevG19aAnwendbar false = .offen := by decide

/-! ## § 6: Kapital und Stimmrecht -/

/-- § 6 Abs 1 Satz 1: Geschäftsanteil an einer Genossenschaft mindestens 218 Euro (in Cent) und voll eingezahlt.

    @key p6/abs1/satz1 -/
def geschaeftsanteil6 (betragCent eingezahltCent : Nat) : Bool := decide (21800 ≤ betragCent) && decide (betragCent ≤ eingezahltCent)

/-- § 6 Abs 1 Satz 2: mindestens 60 Genossenschafter.

    @key p6/abs1/satz2 -/
def genossenschafterzahl6 (zahl : Nat) : Bool := decide (60 ≤ zahl)

/-- § 6 Abs 1 Satz 3: Kein Genossenschafter darf über mehr als eine Stimme verfügen, sofern die Geschäftsanteile nicht mehrheitlich im Eigentum einer oder
    mehrerer Gebietskörperschaften stehen. Bei deren Mehrheit verbietet der Satz nichts. `true` heißt: der Satz ist eingehalten.

    @key p6/abs1/satz3 -/
def stimmenzahl6 (stimmen anteileGebietskoerperschaften anteileGesamt : Nat) : Bool :=
  decide (anteileGesamt < 2 * anteileGebietskoerperschaften) || decide (stimmen ≤ 1)

/-- § 6 Abs 2: Kapital und Aktien einer GmbH oder AG. -/
structure Kapitalgesellschaft6 where
  form : Rechtsform
  nennkapitalCent : Nat
  eingezahltCent : Nat
  namensaktien : Bool
  umwandlungInhaberaktienAusgeschlossen : Bool

/-- Mängel nach § 6 Abs 2. -/
inductive Mangel6 where
  | kapitalUnterMindestbetrag
  | nichtVollEingezahlt
  | aktienNichtAufNamen
  | umwandlungNichtAusgeschlossen
  deriving DecidableEq, Repr

/-- § 6 Abs 2: die Mängel. Mindeststamm- bzw. Mindestgrundkapital drei Mio. Euro (in Cent) und voll eingezahlt; die Aktien (nur AG) lauten auf Namen, und
    ihre Umwandlung in Inhaberaktien ist im Gesellschaftsvertrag ausgeschlossen. Für Genossenschaft und sonstige Formen gilt der Absatz nicht (`none`).

    @key p6/abs2/satz1
    @key p6/abs2/satz2
    @key p6/abs2/satz3 -/
def maengel6 (k : Kapitalgesellschaft6) : Option (List Mangel6) :=
  if k.form = .gmbh || k.form = .aktiengesellschaft then
    some ((if k.nennkapitalCent < 300000000 then [Mangel6.kapitalUnterMindestbetrag] else []) ++
      (if k.eingezahltCent < k.nennkapitalCent then [Mangel6.nichtVollEingezahlt] else []) ++
      (if k.form = .aktiengesellschaft && !k.namensaktien then [Mangel6.aktienNichtAufNamen] else []) ++
      (if k.form = .aktiengesellschaft && !k.umwandlungInhaberaktienAusgeschlossen then [Mangel6.umwandlungNichtAusgeschlossen] else []))
  else none

/-- § 6 Abs 3: Die Übertragung von GmbH-Geschäftsanteilen oder Aktien ist an die Zustimmung des Aufsichtsrates gebunden. `true` heißt: die Bindung
    besteht oder wird für diese Rechtsform nicht verlangt.

    @key p6/abs3 -/
def uebertragungGebunden6 (form : Rechtsform) (anZustimmungGebunden : Bool) : Bool :=
  !(form = .gmbh || form = .aktiengesellschaft) || anZustimmungGebunden

/-- Beide Seiten jeder Grenze. -/
theorem genossenschaft6_grenzen :
    geschaeftsanteil6 21800 21800 = true ∧ geschaeftsanteil6 21799 21799 = false ∧ geschaeftsanteil6 21800 21799 = false ∧
    genossenschafterzahl6 60 = true ∧ genossenschafterzahl6 59 = false := by decide

/-- Stimmrecht: bei genau der Hälfte der Gebietskörperschaften gilt die Beschränkung noch, erst darüber nicht. -/
theorem stimmen6_grenzen :
    stimmenzahl6 1 0 100 = true ∧ stimmenzahl6 2 0 100 = false ∧ stimmenzahl6 2 50 100 = false ∧ stimmenzahl6 2 51 100 = true := by decide

/-- Die Kapitalmängel, je einer. -/
theorem maengel6_beispiele :
    maengel6 ⟨.gmbh, 300000000, 300000000, false, false⟩ = some [] ∧
    maengel6 ⟨.gmbh, 299999999, 299999999, false, false⟩ = some [.kapitalUnterMindestbetrag] ∧
    maengel6 ⟨.gmbh, 300000000, 299999999, false, false⟩ = some [.nichtVollEingezahlt] ∧
    maengel6 ⟨.aktiengesellschaft, 300000000, 300000000, true, true⟩ = some [] ∧
    maengel6 ⟨.aktiengesellschaft, 300000000, 300000000, false, true⟩ = some [.aktienNichtAufNamen] ∧
    maengel6 ⟨.aktiengesellschaft, 300000000, 300000000, true, false⟩ = some [.umwandlungNichtAusgeschlossen] ∧
    maengel6 ⟨.genossenschaft, 0, 0, true, true⟩ = none ∧ maengel6 ⟨.sonstige, 0, 0, true, true⟩ = none := by decide

/-- Die Zustimmungsbindung verlangt der Absatz nur für GmbH und AG. -/
theorem uebertragung6_beispiele :
    uebertragungGebunden6 .gmbh false = false ∧ uebertragungGebunden6 .aktiengesellschaft false = false ∧
    uebertragungGebunden6 .gmbh true = true ∧ uebertragungGebunden6 .genossenschaft false = true := by decide

end AustrianLawLean.WGG.AnerkennungAufbau
