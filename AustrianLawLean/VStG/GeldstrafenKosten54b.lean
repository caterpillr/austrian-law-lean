import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.AVG.Fristen

/-!
# Vollstreckung von Geldstrafen und Kosten (§§ 54b, 64, 66 VStG)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, VStG (Gesetzesnummer `10005770`): § 54b (`NOR40280812`),
§ 64 (`NOR40205672`), § 66 (`NOR40147746`).

Die Beträge: Mahngebühr 5 Euro (§ 54b Abs 1a, seit 1. Juli 2013, § 69 Abs 19 Z 3); Verfahrenskostenbeitrag 10 % der
verhängten Strafe, mindestens 10 Euro, ein Tag Freiheitsstrafe gleich 100 Euro (§ 64 Abs 2, seit 1. Jänner 2014 ohne
Zuschlag für das Berufungsverfahren). § 54b Abs 1 wurde durch BGBl. I Nr. 86/2026 neu gefasst (‚zahlen‘ statt
‚bezahlen‘); die Fassung davor lautet im Übrigen gleich.

Zitate:
* **§ 54b VStG:**
  * § 54b Abs 1 Satz 1: „Rechtskräftig verhängte Geldstrafen oder sonstige in Geld bemessene Unrechtsfolgen sind binnen zwei Wochen nach Eintritt der Rechtskraft zu zahlen.“
  * § 54b Abs 1 Satz 2: „Erfolgt binnen dieser Frist keine Zahlung, kann sie unter Setzung einer angemessenen Frist von höchstens zwei Wochen eingemahnt werden.“
  * § 54b Abs 1 Satz 3: „Nach Ablauf dieser Frist ist die Unrechtsfolge zu vollstrecken.“
  * § 54b Abs 1 Satz 4: „Ist mit Grund anzunehmen, dass der Bestrafte zur Zahlung nicht bereit ist oder die Unrechtsfolge uneinbringlich ist, hat keine Mahnung zu erfolgen und ist sofort zu vollstrecken oder nach Abs. 2 vorzugehen.“
  * § 54b Abs 1a Satz 1: „Im Fall einer Mahnung gemäß Abs. 1 ist ein pauschalierter Kostenbeitrag in der Höhe von fünf Euro zu entrichten.“
  * § 54b Abs 1a Satz 2: „Der Kostenbeitrag fließt der Gebietskörperschaft zu, die den Aufwand der Behörde zu tragen hat.“
  * § 54b Abs 1b Satz 1: „Als Grundlage für die Einbringung der vollstreckbar gewordenen Mahngebühr ist ein Rückstandsausweis auszufertigen, der den Namen und die Anschrift des Bestraften, den pauschalierten Kostenbeitrag und den Vermerk zu enthalten hat, dass der Kostenbeitrag vollstreckbar geworden ist.“
  * § 54b Abs 1b Satz 2: „Der Rückstandsausweis ist Exekutionstitel im Sinne des § 1 der Exekutionsordnung, RGBl. Nr. 79/1896.“
  * § 54b Abs 2 Satz 1: „Soweit eine Geldstrafe uneinbringlich ist oder dies mit Grund anzunehmen ist, ist die dem ausstehenden Betrag entsprechende Ersatzfreiheitsstrafe zu vollziehen.“
  * § 54b Abs 2 Satz 2: „Der Vollzug der Ersatzfreiheitsstrafe hat zu unterbleiben, soweit die ausstehende Geldstrafe erlegt wird.“
  * § 54b Abs 2 Satz 3: „Darauf ist in der Aufforderung zum Strafantritt hinzuweisen.“
  * § 54b Abs 3 Satz 1: „Einem Bestraften, dem aus wirtschaftlichen Gründen die unverzügliche Zahlung nicht zuzumuten ist, hat die Behörde auf Antrag einen angemessenen Aufschub oder Teilzahlung zu bewilligen, wodurch die Strafvollstreckung aufgeschoben wird.“
  * § 54b Abs 3 Satz 2: „Die Entrichtung der Geldstrafe in Teilbeträgen darf nur mit der Maßgabe gestattet werden, dass alle noch aushaftenden Teilbeträge sofort fällig werden, wenn der Bestrafte mit mindestens zwei Ratenzahlungen in Verzug ist.“
* **§ 64 VStG:**
  * § 64 Abs 1: „In jedem Straferkenntnis ist auszusprechen, daß der Bestrafte einen Beitrag zu den Kosten des Strafverfahrens zu leisten hat.“
  * § 64 Abs 2 Satz 1: „Dieser Beitrag ist für das Verfahren erster Instanz mit 10% der verhängten Strafe, mindestens jedoch mit 10 Euro zu bemessen; bei Freiheitsstrafen ist zur Berechnung der Kosten ein Tag Freiheitsstrafe gleich 100 Euro anzurechnen.“
  * § 64 Abs 2 Satz 2: „Der Kostenbeitrag fließt der Gebietskörperschaft zu, die den Aufwand der Behörde zu tragen hat.“
  * § 64 Abs 3 Satz 1: „Sind im Zuge des Verwaltungsstrafverfahrens Barauslagen erwachsen (§ 76 AVG), so ist dem Bestraften der Ersatz dieser Auslagen aufzuerlegen, sofern sie nicht durch Verschulden einer anderen Person verursacht sind; der hienach zu ersetzende Betrag ist, wenn tunlich, im Erkenntnis (der Strafverfügung), sonst durch besonderen Bescheid ziffernmäßig festzusetzen.“
  * § 64 Abs 3 Satz 2: „Dies gilt nicht für Gebühren, die dem Dolmetscher und Übersetzer zustehen, der dem Beschuldigten beigestellt wurde.“
  * § 64 Abs 4: „Von der Eintreibung der Kostenbeiträge (Abs. 1 und § 54d) und der Barauslagen ist abzusehen, wenn mit Grund angenommen werden darf, daß sie erfolglos wäre.“
  * § 64 Abs 5: „Die §§ 14 und 54b Abs. 1, 1a und 1b sind sinngemäß anzuwenden.“
  * § 64 Abs 6: „Wird einem Antrag des Bestraften auf Wiederaufnahme des Strafverfahrens nicht stattgegeben, so gelten hinsichtlich der Verpflichtung zur Tragung der Verfahrenskosten sinngemäß die vorhergehenden Bestimmungen.“
* **§ 66 VStG:**
  * § 66 Abs 1: „Wird ein Strafverfahren eingestellt oder eine verhängte Strafe infolge Wiederaufnahme des Verfahrens aufgehoben, so sind die Kosten des Verfahrens von der Behörde zu tragen, falls sie aber schon gezahlt sind, zurückzuerstatten.“
  * § 66 Abs 2: „Dem Privatankläger sind in solchen Fällen nur die durch sein Einschreiten tatsächlich verursachten Kosten aufzuerlegen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 26. Dezember 2026, je die ersten zehn Treffer: VwGH zu „VStG §54b“ (180 Treffer), „VStG §64“ (299);
VfGH zu „VStG §54b“ (14) und mit Suchworten; LVwG zu „VStG §54b“ (217 Treffer) nur die Trefferliste gesehen, nicht
gelesen. OGH zu „VStG §64“ ein Treffer (RS0038706, ‚Kosten eines Verwaltungsstrafverfahrens als Schadenersatz‘), nicht
modelliert.

* **VwGH Ra 2022/12/0178:** `ECLI:AT:VWGH:2023:RA2022120178.L01`: Anträge auf Aufschub oder Teilzahlung nach § 54b Abs 3 sind »eine Verwaltungsstrafsache«.
* **VwGH 2011/06/0117:** `ECLI:AT:VWGH:2011:2011060117.X01`: Ist die Ersatzfreiheitsstrafe schon vollzogen, kommt eine Stattgebung eines Antrags auf Zahlungserleichterung »nicht mehr in Frage«.
* **VfGH B 628/2013:** `ECLI:AT:VFGH:2013:B628.2013`: Gemeinnützige Leistungen statt der Ersatzfreiheitsstrafe sieht das VStG nicht vor; das liegt im Gestaltungsspielraum (Leitsatz, ohne Zitat).
* **VfGH B 1243/03:** `ECLI:AT:VFGH:2003:B1243.2003`: Die Aufforderung zum Antritt einer Ersatzfreiheitsstrafe ist kein tauglicher Beschwerdegegenstand.
* **VfGH B 837/90:** `ECLI:AT:VFGH:1992:B837.1990`: Zum Terminverlust: die Vorführung war nach »vorhergehender, ausdrücklicher Androhung« zulässig (Leitsatz).
* **VwGH Ra 2025/02/0154, Willkür:** `ECLI:AT:VWGH:2025:RA2025020154.L01`: § 64 Abs 3 ermächtigt nicht, »dem Bestraften unnötige Kosten aufzubürden«.
* **VwGH Ra 2025/02/0154, Kostenbindung:** `ECLI:AT:VWGH:2025:RA2025020154.L03`: »Die Kostenersatzpflicht ist demnach nur in Ansehung DIESER strafbaren Handlung gegeben.«
* **VwGH Ra 2024/11/0158:** `ECLI:AT:VWGH:2025:RA2024110158.L01`: Mit dem Tod erlischt »die Volltreckbarkeit der Geldstrafe« samt Kosten (§ 14 Abs 2 VStG; so im Rechtssatz).

## Annahmen

* Die Zahlungsfrist von zwei Wochen ab Rechtskraft rechnet § 32 Abs 2 AVG (§ 24 VStG) mit Verschiebung nach
  § 33 Abs 2 AVG (Lesart; der VStG-Text sagt dazu nichts).
* Der Kostenbeitrag rechnet in ganzen Euro Strafe; dann sind die 10 % ganze Cent. Rundung von Cent-Strafen regelt der
  Text nicht und kommt nicht vor.
* Ersatzfreiheitsstrafen zählen nicht als ‚Freiheitsstrafe‘ im Sinn des § 64 Abs 2 (verhängt ist die Geldstrafe).
* Frühjahr 2020: Ob die Unterbrechung nach § 1 COVID-19-VwBG auch die Zahlungsfrist des § 54b Abs 1 traf, entscheidet
  dieses Modul nicht; Zahlungsfristen mit Berührung von 22. März bis 30. April 2020 sind nicht gerechnet.

## Nicht modelliert

* Die Höhe der ausstehenden Ersatzfreiheitsstrafe in Stunden bei ungerader Teilung (es werden beide Rundungen
  ausgegeben), Verfall, Exekution nach dem VVG, die Eintreibungsgrenze des § 14 Abs 1 VStG.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 54b, 64, 66 VStG, VwGH und VfGH zur Vollstreckung | `zahlungsfrist54b_beispiele`, `kostenbeitrag_grenzen`, `kosten_nach_einstellung`

namespace AustrianLawLean.VStG.GeldstrafenKosten54b

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Zahlung, Mahnung, Vollstreckung (§ 54b Abs 1 bis 1b) -/

/-- § 54b Abs 1 Satz 1: letzter Tag der Zahlungsfrist, zwei Wochen nach Eintritt der Rechtskraft.
    @key 10005770/p54b/abs1/satz1 -/
def zahlungsfristEnde (k : Kalender) (rechtskraft : Tag) : Tag := fristEndeWochen k rechtskraft 2

/-- Was mit einer nicht bezahlten Geldstrafe geschehen kann. -/
inductive Schritt where
  /-- Die Zahlungsfrist läuft noch. -/
  | fristLaeuft
  /-- Gezahlt: nichts mehr zu tun. -/
  | erledigt
  /-- Sofort vollstrecken oder Ersatzfreiheitsstrafe, ohne Mahnung. -/
  | sofortVollstreckenOhneMahnung
  /-- Mahnen (Ermessen) oder vollstrecken. -/
  | mahnbar
  /-- Mahnfrist läuft. -/
  | mahnfristLaeuft
  /-- Vollstrecken. -/
  | vollstrecken
  /-- Offen, weil die Annahme ‚nicht bereit oder uneinbringlich‘ offen ist. -/
  | offen
  deriving DecidableEq, Repr

/-- § 54b Abs 1 Satz 2 bis 4: Schritt am Tag `heute`. `nichtBereitOderUneinbringlich`: mit Grund anzunehmen.
    `mahnfristEnde` ist `none`, solange nicht gemahnt wurde.
    @key 10005770/p54b/abs1/satz2
    @key 10005770/p54b/abs1/satz3
    @key 10005770/p54b/abs1/satz4 -/
def naechsterSchritt (k : Kalender) (rechtskraft heute : Tag) (gezahlt : Bool) (nichtBereitOderUneinbringlich : Wertung)
    (mahnfristEnde : Option Tag) : Schritt :=
  if gezahlt then .erledigt
  else if heute ≤ zahlungsfristEnde k rechtskraft then .fristLaeuft
  else match nichtBereitOderUneinbringlich with
    | .ja => .sofortVollstreckenOhneMahnung
    | .offen => .offen
    | .nein => match mahnfristEnde with
      | none => .mahnbar
      | some m => if heute ≤ m then .mahnfristLaeuft else .vollstrecken

/-- § 54b Abs 1 Satz 2: Die Mahnfrist darf höchstens zwei Wochen betragen (ob sie angemessen ist, ist eine Wertung). -/
def mahnfristHoechstensZweiWochen (tage : Nat) : Bool := decide (tage ≤ 14)

/-- Beispiele: Rechtskraft Montag, 1. Juni 2026: Die Zahlungsfrist endet am 15. Juni; am 15. läuft sie noch, am 16.
    nicht. Bei Fluchtgefahr vor der Zahlung keine Mahnung. -/
theorem zahlungsfrist54b_beispiele :
    zahlungsfristEnde kalender2026 (tagNr 2026 6 1) = tagNr 2026 6 15 ∧
    naechsterSchritt kalender2026 (tagNr 2026 6 1) (tagNr 2026 6 15) false .ja none = .fristLaeuft ∧
    naechsterSchritt kalender2026 (tagNr 2026 6 1) (tagNr 2026 6 16) false .ja none = .sofortVollstreckenOhneMahnung ∧
    naechsterSchritt kalender2026 (tagNr 2026 6 1) (tagNr 2026 6 16) false .nein none = .mahnbar ∧
    naechsterSchritt kalender2026 (tagNr 2026 6 1) (tagNr 2026 6 16) false .offen none = .offen ∧
    naechsterSchritt kalender2026 (tagNr 2026 6 1) (tagNr 2026 6 30) false .nein (some (tagNr 2026 6 30)) = .mahnfristLaeuft ∧
    naechsterSchritt kalender2026 (tagNr 2026 6 1) (tagNr 2026 7 1) false .nein (some (tagNr 2026 6 30)) = .vollstrecken ∧
    naechsterSchritt kalender2026 (tagNr 2026 6 1) (tagNr 2026 7 1) true .ja none = .erledigt ∧
    mahnfristHoechstensZweiWochen 14 = true ∧ mahnfristHoechstensZweiWochen 15 = false := by
  decide

/-- § 54b Abs 1a: Mahnkostenbeitrag in Cent, wenn am Tag `mahnung` gemahnt wurde; vor dem 1. Juli 2013 nicht
    gerechnet.
    @key 10005770/p54b/abs1a/satz1
    @key 10005770/p69/abs19/z3 -/
def mahnkostenCent (mahnung : Datum) : Option Nat :=
  if mahnung.toTag < tagNr 2013 7 1 then none else some 500

-- @nicht-modelliert 10005770/p54b/abs1a/satz2: Zufluss der Mahngebühr an die Gebietskörperschaft, ohne eigene Voraussetzung
-- @nicht-modelliert 10005770/p64/abs2/satz2: Zufluss des Kostenbeitrags, ohne eigene Voraussetzung

/-- § 54b Abs 1b: Die vier Angaben des Rückstandsausweises; er ist Exekutionstitel.
    @key 10005770/p54b/abs1b/satz1
    @key 10005770/p54b/abs1b/satz2 -/
def rueckstandsausweisVollstaendig (name anschrift betrag vollstreckbarVermerk : Bool) : Bool :=
  name && anschrift && betrag && vollstreckbarVermerk

/-- Beispiele: Mahnkosten 5 Euro ab dem 1. Juli 2013; davor nicht gerechnet; der Ausweis braucht alle vier Angaben. -/
theorem mahnung_beispiele :
    mahnkostenCent ⟨2013, 6, 30⟩ = none ∧ mahnkostenCent ⟨2013, 7, 1⟩ = some 500 ∧
    mahnkostenCent ⟨2026, 6, 1⟩ = some 500 ∧ rueckstandsausweisVollstaendig true true true true = true ∧ rueckstandsausweisVollstaendig true true true false = false := by
  decide

/-! ## Ersatzfreiheitsstrafe und Zahlungserleichterung (§ 54b Abs 2 und 3) -/

/-- § 54b Abs 2 Satz 1 und 2: Ersatzfreiheitsstrafe (in der Einheit der Ersatzstrafe) für den offenen Betrag bei
    Uneinbringlichkeit: anteilig, untere und obere Rundung; wird gezahlt, entfällt der Vollzug im Ausmaß der Zahlung.
    @key 10005770/p54b/abs2/satz1
    @key 10005770/p54b/abs2/satz2 -/
def ersatzAnteil (ersatzGesamt geldGesamt offen : Nat) : Nat × Nat :=
  (ersatzGesamt * offen / geldGesamt, (ersatzGesamt * offen + (geldGesamt - 1)) / geldGesamt)

-- @nicht-modelliert 10005770/p54b/abs2/satz3: Inhalt der Aufforderung (Hinweis auf Abwendung durch Zahlung), ohne Rechnung

/-- § 54b Abs 3 Satz 1: Pflicht zur Zahlungserleichterung bei Antrag und wirtschaftlicher Unzumutbarkeit; bewilligt
    schiebt die Vollstreckung auf.
    @key 10005770/p54b/abs3/satz1 -/
def zahlungserleichterungGeschuldet (antrag : Bool) (ausWirtschaftlichenGruendenNichtZumutbar : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool antrag) ausWirtschaftlichenGruendenNichtZumutbar

/-- § 54b Abs 3 Satz 2: Terminsverlust bei Verzug mit mindestens zwei Raten.
    @key 10005770/p54b/abs3/satz2 -/
def terminsverlust (ratenImVerzug : Nat) : Bool := decide (2 ≤ ratenImVerzug)

/-- Beispiele: halb offen heißt halbe Ersatzstrafe; ungerade Teilung lässt die Rundung offen; eine Rate genügt nicht. -/
theorem ersatzstrafe_beispiele :
    ersatzAnteil 10 1000 500 = (5, 5) ∧ ersatzAnteil 10 1000 1000 = (10, 10) ∧ ersatzAnteil 10 1000 0 = (0, 0) ∧
    ersatzAnteil 10 300 100 = (3, 4) ∧ ersatzAnteil 1 3 1 = (0, 1) ∧ zahlungserleichterungGeschuldet true .ja = .ja ∧ zahlungserleichterungGeschuldet false .ja = .nein ∧
    zahlungserleichterungGeschuldet true .offen = .offen ∧ terminsverlust 1 = false ∧ terminsverlust 2 = true := by
  decide

/-! ## Kosten des Strafverfahrens (§ 64) -/

/-- § 64 Abs 1 und 2 Satz 1: Kostenbeitrag erster Instanz in Cent; `geldEuro` die verhängte Geldstrafe in Euro,
    `haftTage` die verhängte Freiheitsstrafe.
    @key 10005770/p64/abs1
    @key 10005770/p64/abs2/satz1 -/
def kostenbeitragCent (geldEuro haftTage : Nat) : Nat := max 1000 (10 * (geldEuro + 100 * haftTage))

/-- **Satz (Grenzen beidseitig):** Unter 100 Euro Strafe gilt der Mindestbeitrag, ab 101 Euro die 10 %; ein Tag
    Freiheitsstrafe zählt wie 100 Euro. -/
theorem kostenbeitrag_grenzen :
    kostenbeitragCent 0 0 = 1000 ∧ kostenbeitragCent 99 0 = 1000 ∧ kostenbeitragCent 100 0 = 1000 ∧
    kostenbeitragCent 101 0 = 1010 ∧ kostenbeitragCent 365 0 = 3650 ∧ kostenbeitragCent 0 1 = 1000 ∧
    kostenbeitragCent 0 14 = 14000 ∧ kostenbeitragCent 50 2 = 2500 := by
  decide

/-- § 64 Abs 3: Ersatz der Barauslagen durch den Bestraften, außer sie sind durch Verschulden eines anderen verursacht
    oder Gebühren des für ihn beigestellten Dolmetschers oder Übersetzers.
    @key 10005770/p64/abs3/satz1
    @key 10005770/p64/abs3/satz2
    @key 10005770/p64/abs3/satz3 -/
def barauslagenErsatz (dolmetscherDesBeschuldigten : Bool) (verschuldenAndererPerson : Wertung) : Wertung :=
  if dolmetscherDesBeschuldigten then .nein else Wertung.nicht verschuldenAndererPerson

-- @nicht-modelliert 10005770/p64/abs4: Absehen von der Eintreibung bei erwarteter Erfolglosigkeit; die Wertung ist die ganze Regel

-- @nicht-modelliert 10005770/p64/abs5: Verweisung auf §§ 14 und 54b Abs 1 bis 1b (Zahlungsfrist, Mahnung, Mahnkosten), die dort gerechnet sind
-- @nicht-modelliert 10005770/p64/abs6: sinngemäße Anwendung der Kostenregeln bei abgewiesener Wiederaufnahme, eigene Rechnung fehlt

/-- Beispiele zu § 64 Abs 3. -/
theorem barauslagen64_beispiele :
    barauslagenErsatz false .nein = .ja ∧ barauslagenErsatz false .ja = .nein ∧ barauslagenErsatz false .offen = .offen ∧
    barauslagenErsatz true .nein = .nein := by
  decide

/-! ## Kosten nach Einstellung oder Aufhebung (§ 66) -/

/-- Wer die Verfahrenskosten trägt. -/
inductive Kostenfolge where
  /-- Die Behörde trägt sie; Gezahltes ist zu erstatten. -/
  | behoerde
  /-- Der Privatankläger trägt nur die durch ihn tatsächlich verursachten Kosten. -/
  | privatanklaegerVerursacht
  /-- § 66 regelt den Fall nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 66 Abs 1 und 2: bei Einstellung oder Aufhebung durch Wiederaufnahme. `privatanklage`: die Kosten des
    Privatanklägers.
    @key 10005770/p66/abs1
    @key 10005770/p66/abs2 -/
def kostenfolge (eingestellt aufgehobenNachWiederaufnahme privatanklage : Bool) : Kostenfolge :=
  if eingestellt || aufgehobenNachWiederaufnahme then
    (if privatanklage then .privatanklaegerVerursacht else .behoerde)
  else .nichtGeregelt

/-- § 66 Abs 1: Gezahlte Kosten (Cent) sind zu erstatten. -/
def rueckerstattungCent (eingestellt aufgehoben : Bool) (gezahltCent : Nat) : Nat :=
  if eingestellt || aufgehoben then gezahltCent else 0

/-- **Satz:** Nach Einstellung oder Aufhebung trägt die Behörde die Kosten und erstattet, was schon gezahlt ist. -/
theorem kosten_nach_einstellung :
    kostenfolge true false false = .behoerde ∧ kostenfolge false true false = .behoerde ∧
    kostenfolge true false true = .privatanklaegerVerursacht ∧ kostenfolge false false false = .nichtGeregelt ∧
    rueckerstattungCent true false 4500 = 4500 ∧ rueckerstattungCent false true 4500 = 4500 ∧
    rueckerstattungCent false false 4500 = 0 := by
  decide

end AustrianLawLean.VStG.GeldstrafenKosten54b
