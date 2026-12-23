import AustrianLawLean.FinStrG.Beteiligte
import AustrianLawLean.FinStrG.Beweise
import AustrianLawLean.FinStrG.Rechtsschutzbeauftragter
import AustrianLawLean.FinStrG.Zustaendigkeit

/-!
# Auskünfte im Finanzstrafverfahren (§ 99 FinStrG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. § 99 `NOR40278433` (in Kraft seit 1. Juli 2026). Ältere Fassungen: `NOR12043129`, `NOR40032075` (ab 26. Juni 2002), `NOR40072325` (ab 2006), `NOR40123244` (ab 2011), `NOR40143691`, `NOR40144904`, `NOR40166769` (ab 30. Dezember 2014), `NOR40173959` (ab 2016), `NOR40224328` (ab 2021), `NOR40246343` (ab 20. Juli 2022).

* **Abs 1:** Die Finanzstrafbehörde darf „von jedermann Auskunft für Zwecke des Finanzstrafverfahrens“ verlangen, auch Urkunden, Daten und andere Unterlagen, „die für das Finanzstrafverfahren von Bedeutung sind“. „Im übrigen gelten die §§ 102 bis 106 und § 108 sinngemäß.“ Seit 30. Dezember 2014 sind elektronische Daten „in strukturierter Form“ zu übermitteln, „Soweit dies der zur Auskunft verpflichteten Person zumutbar ist“.
* **Abs 2:** Sie ist befugt, Nachschauen und Prüfungen „anzuordnen oder selbst durchzuführen“ (selbst seit 1. Jänner 2021). „Die einschränkenden Bestimmungen des § 148 Abs. 3 und 5 BAO gelten für Prüfungen gemäß diesem Absatz nicht.“
* **Abs 3** (seit 26. Juni 2002) und **Abs 4** (Post seit 1. Jänner 2006, Pakete seit 2016): Auskunft über „Namen, Anschrift und Nutzernummer eines bestimmten Anschlusses“ und über Sendungen, „unverzüglich und kostenlos“.
* **Abs 3a** (seit 2016): IP-Adresse „zu einer bestimmten Nachricht“ und Name zu einer IP-Adresse, nur bei „Verdacht auf ein gemäß § 58 Abs. 2 lit. a in die Zuständigkeit des Spruchsenates fallendes vorsätzliches Finanzvergehen, ausgenommen Finanzordnungswidrigkeiten“ und auf schriftliche, begründete Anordnung des Vorsitzenden eines Spruchsenates. Sie ist nachher zuzustellen, aufgeschoben nur, solange der Zweck „gefährdet wäre und dies notwendig und verhältnismäßig ist“. Beschwerde: „Der Beschuldigte und jeder durch die Ermittlungsmaßnahme Betroffene“.
* **Abs 5** (seit 2011): Identität, Größe und Foto, „soweit dies zur Identitätsfeststellung erforderlich ist“. Seit 2016 Fingerabdrücke „von Beschuldigten, von denen auf Grund bestimmter Tatsachen angenommen werden kann, dass sie Spuren hinterlassen haben“, nur bei Finanzvergehen in der Zuständigkeit eines Spruchsenates (§ 58 Abs 2 lit a) und des Zollamtes Österreich. „Ein erkennungsdienstlicher Abgleich“ „mit Datenbanken ist unzulässig“, nach rechtskräftiger Erledigung „sind diese zu vernichten“.
* **Abs 6:** Auskünfte, die das Bankgeheimnis berühren (§ 38 Abs 2 Z 1 BWG), „ausgenommen die Einsicht in das Kontenregister“, „bedürfen einer Anordnung des Vorsitzenden eines Spruchsenates“ (seit 2016; von 2011 bis 2015 genügte ein Bescheid der Finanzstrafbehörde, gegen den die Bank Beschwerde erheben konnte). Beschwerde: „dem Beschuldigten und den aus der Geschäftsverbindung verfügungsberechtigten Personen“. Erklärt das Bundesfinanzgericht die Anordnung für unzulässig, gilt das Verwertungsverbot (`Beweise.Regelverstoss.bankanordnungUnzulaessig`).
* **§ 38 Abs 2 Z 1 BWG** (`NOR40278467`): Das Bankgeheimnis gilt nicht „in einem Strafverfahren wegen vorsätzlicher Finanzvergehen, ausgenommen Finanzordnungswidrigkeiten, gegenüber den Finanzstrafbehörden nach Maßgabe der §§ 89, 99 Abs. 6“ FinStrG. So seit 1. Jänner 2016 (`NOR40174424`); bis 31. Dezember 2015 (`NOR40174426`) nur „im Zusammenhang“ „mit eingeleiteten Strafverfahren“.

## Rechtsprechung

Abfragen am 23. Dezember 2026 nach Norm: § 99 (VwGH 65, davon 36 Rechtssätze, dazu Abs 1 (27), Abs 3 (2), Abs 5 und 6 (keiner); VfGH 4, Justiz 1). Volltext: »FinStrG UND „§ 99 Abs. 6“« (VwGH 3, VfGH keiner), »FinStrG UND „§ 99 Abs. 3a“« (VwGH 1), »FinStrG UND Papillarlinienabdrücke« (VwGH keiner). Gelesen sind die Rechtssätze und die unten genannten Stellen. Die Trefferzahlen zählen Rechtssätze und Entscheidungstexte zusammen. Die Entscheidungen des Bundesfinanzgerichts sind nicht durchsucht.

* **VwGH 92/13/0036** (ECLI:AT:VWGH:1995:1992130036.X04): § 99 gilt auch »im Sinne eines (noch nicht) eingeleiteten Finanzstrafverfahrens«.
* **VwGH 2004/14/0022** (ECLI:AT:VWGH:2006:2004140022.X01 und X02, zur Fassung vor 2016): Eine Bank darf nur gefragt werden, »wenn die Voraussetzungen des §38 Abs. 2 Z 1 BWG vorliegen«. Fehler des Auskunftsverlangens können »im Verfahren zur Erlassung der Zwangsstrafe geltend gemacht werden«.
* **VwGH 2002/16/0133** (ECLI:AT:VWGH:2002:2002160133.X02): § 120 (Amtshilfe) hat § 99 Abs 1 nicht verdrängt.
* **VwGH 94/13/0200** (ECLI:AT:VWGH:1997:1994130200.X01), ebenso 2007/15/0140: Eine Prüfung nach § 99 Abs 2 hat dort »nur ihren Veranlassungsgrund, nicht aber ihre verfahrensrechtliche Grundlage«; die bleibt die BAO.
* **OGH 13 Os 18/22d** (7. September 2022): Der Beschwerdeführer berief sich im gerichtlichen Verfahren auf ein Verwertungsverbot für Auskünfte nach § 99 Abs 6. Der OGH ging darauf nicht ein, weil die Rüge schon formell scheiterte.

**Materialien** (Auslegungshilfe, keine Rechtsprechung): ErläutRV 684 BlgNR XXV. GP, Zu Z 11: Abfragen nach Abs 3a und Fingerabdrücke stehen unter dem ‚Verhältnismäßigkeitsgrundsatz des § 57 Abs. 5‘; die Anordnung ist ‚längstens bis zum Ende des Untersuchungsverfahrens‘ zuzustellen; Fingerabdrücke ‚von Beschuldigten und Verdächtigen‘. Zu Z 9: § 38 Abs 2 Z 1 BWG verweist ‚nicht mehr auf „eingeleitete“, sondern nur mehr auf anhängige Finanzstrafverfahren‘. ErläutRV 685 BlgNR XXV. GP, zu § 38 BWG: ‚die Voraussetzung einer formalen Einleitung eines Finanzstrafverfahrens entfällt‘. ErläutRV 504 BlgNR XXVIII. GP, Zu Z 1 und 2: Die Novelle zum 1. Juli 2026 soll ein ‚Redaktionsversehen‘ des Betrugsbekämpfungsgesetzes 2025 bereinigen.

## Befunde

* **Die Finanzstrafbehörde darf eine Bank nicht ohne Anordnung eines Senatsvorsitzenden nach Kontobewegungen fragen, wohl aber nach dem Inhaber eines Telefonanschlusses** (`finstrg_bankauskunft_beispiele`, `finstrg_dienstauskunft_grenztage`).
* **Gehört der Fall vor das Gericht, trägt § 99 Abs 3a die Abfrage einer IP-Adresse nicht** (`ip_nur_beim_spruchsenat`): Er verlangt die Zuständigkeit des Spruchsenates; im Gerichtsverfahren gilt die StPO.
* **Für Bankauskünfte muss das Verfahren seit 1. Jänner 2016 nicht mehr förmlich eingeleitet sein** (`bankauskunft_vor_einleitung`): Es genügt, dass es wegen eines vorsätzlichen Finanzvergehens anhängig ist.
* **Ein halbes Jahr passte der Text nicht:** Das Betrugsbekämpfungsgesetz 2025 (BGBl. I Nr. 98/2025) wollte ab 1. Jänner 2026 jeden Vorsitzenden eines Spruchsenates anordnen lassen, ersetzte aber eine Wendung, die so nicht in § 99 stand. Das RIS vermerkt: ‚Diese Anordnung konnte nicht eingearbeitet werden.‘ Seit 1. Juli 2026 steht der neue Text im Gesetz (`finstrg_anordnungsbefugnis_grenztage`).
* **Das Verwertungsverbot des § 99 Abs 6 hat in Abs 3a kein Gegenstück:** Eine unzulässige Abfrage einer IP-Adresse nennt weder Abs 3a noch § 98 Abs 4.

## Auslegung

* **Wer ordnete von 1. Jänner bis 30. Juni 2026 an?** Lesart 1: nur der Vorsitzende des zuständigen Spruchsenates, denn der alte Text stand weiter da. Lesart 2: jeder Vorsitzende eines Spruchsenates, denn das wollte die Novelle erkennbar. Der zuständige Vorsitzende genügt nach beiden; bei einem anderen ist `anordnungsbefugt` `offen`.
* **Beschwerde der Bank gegen die Anordnung (seit 2016):** Abs 6 nennt sie nicht. Lesart 1: Sie hat kein Recht zur Beschwerde. Dafür spricht § 152 Abs 1 (`NOR40144931`): Gegen „das Verfahren betreffende Anordnungen“ ist eine abgesonderte Beschwerde nicht zulässig, „soweit nicht ein Rechtsmittel für zulässig erklärt ist“, und Satz 3 gibt sie dem, „an den der angefochtene Bescheid ergangen ist“. Lesart 2: Die Anordnung wird ihr zugestellt und verpflichtet sie, wirkt also wie ein Bescheid an sie. Die ErläutRV 685 BlgNR XXV. GP setzten noch die ‚Erlassung eines rechtsmittelfähigen Auskunftsbescheides an das Kreditinstitut‘ voraus; Gesetz wurde statt des Bescheides die Anordnung. Dasselbe fragt sich beim Internetanbieter nach Abs 3a. `darfBeschwerde` bleibt `offen`.
* **Beschwerde des Beschuldigten gegen den Bescheid an die Bank (2011 bis 2015):** Abs 6 nannte nur die Bank; `offen`.
* **Aufschub der Zustellung bei Bankauskünften:** Abs 6 verlangt nur, dass der Zweck der Ermittlungen gefährdet wäre (Lesart 1, `zustellungAufschiebbar`). Lesart 2: Der Grundsatz des § 57 Abs 5 verlangt auch hier Verhältnismäßigkeit. Beispiel: geringe Gefährdung, der Beschuldigte erfährt jahrelang nichts. Trennen sich die Lesarten, ist es `offen`.
* **Aufschub bei Bankauskünften nach dem Untersuchungsverfahren:** Abs 6 erlaubt ihn, „solange durch sie der Zweck der Ermittlungen gefährdet wäre“. Lesart 1: Mit dem Untersuchungsverfahren enden die Ermittlungen, der Aufschub endet. Lesart 2: Auch danach kann noch ermittelt werden, etwa bei Ergänzungen durch den Spruchsenat. `offen`.
* **Aufschub nach Abs 3a über das Untersuchungsverfahren hinaus:** Lesart 1 (Text): Er ist möglich, solange ein zusammenhängendes anderes Strafverfahren gefährdet wäre. Lesart 2 (Materialien): Zuzustellen ist ‚längstens bis zum Ende des Untersuchungsverfahrens‘, weil der Beschuldigte dann volle Akteneinsicht hat. `offen`.
* **Fingerabdrücke von bloß Verdächtigen:** Der Text sagt „von Beschuldigten“. Richtete sich schon eine Verfolgungshandlung gegen den Verdächtigen, gelten nach § 75 dieselben Bestimmungen. Bei anderen Verdächtigen ist es `offen`, weil die Materialien sie einbeziehen, der Text aber nicht.

## Zeitlicher Bereich

* Jede Funktion mit Tag nennt ihre Grenztage; `none` heißt: Diese Regel stand noch nicht im Gesetz. Was damals nach Abs 1 möglich war, sagt das Modell nicht.

## Nicht modelliert

* Datenaustausch über die Durchlaufstelle (Abs 3b), Datenübergabe der Banken im Einzelnen, Versiegelung bei der Bank (2011 bis 2015), Einsicht in das Kontenregister, wer das Ergebnis einer Prüfung bekommt (Abs 2), Zwangsstrafen gegen Auskunftspflichtige.
* Identität (Abs 5): die Pflicht, „in angemessener Weise“ mitzuwirken, die Mitteilung des Anlasses „Auf Aufforderung“, das Verbot des Abgleichs mit Datenbanken und die Pflicht zur Vernichtung. Das sind Gebote ohne Voraussetzungen, über die sich rechnen ließe.
* Bank (Abs 6): Ihre Ausfertigung hat „keine Begründung zu enthalten“, und sie hat die Anordnung „gegenüber Kunden und Dritten geheim zu halten“. Ob die Geheimhaltung auch nach der Zustellung an den Kunden gilt, sagt das Gesetz nicht.
* Ob eine Abfrage verhältnismäßig ist und ob ein Verdacht besteht: Eingaben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 99 FinStrG (Auskunftspflicht, Telefon, IP-Adresse, Post, Fingerabdrücke, Bankauskunft, Anordnung, Beschwerde), VwGH 92/13/0036, 2004/14/0022, 94/13/0200 | `finstrg_bankauskunft_beispiele`, `bankauskunft_vor_einleitung`, `ip_nur_beim_spruchsenat`, `finstrg_anordnungsbefugnis_grenztage`, `finstrg_fingerabdruck_beispiele`

namespace AustrianLawLean.FinStrG.Auskunft

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open Geltung (seit)
open Zustaendigkeit (Organ Vergehen)

/-! ## Wer anordnet (Abs 3a und 6) -/

/-- Von wem die Anordnung stammt. -/
inductive Anordner where
  /-- Der Vorsitzende jenes Spruchsenates, der nach § 58 Abs 2 über den Fall zu entscheiden hätte. -/
  | zustaendigerVorsitzender
  /-- Ein anderer Vorsitzender eines Spruchsenates (§ 65 Abs 1). -/
  | andererVorsitzender
  /-- Die Finanzstrafbehörde selbst. -/
  | finanzstrafbehoerde
  deriving DecidableEq, Repr

/-- § 99 Abs 3a und 6: Darf er seit 2016 anordnen? Für die Zeit davor siehe `bankauskunft`. -/
def anordnungsbefugt (tag : Datum) : Anordner → Wertung
  | .zustaendigerVorsitzender => .ja
  | .andererVorsitzender => if seit .auskunft2026 tag then .ja else if seit .zuschlag2026 tag then .offen else .nein
  | .finanzstrafbehoerde => .nein

/-- Grenztage 1. Jänner und 1. Juli 2026. -/
theorem finstrg_anordnungsbefugnis_grenztage :
    anordnungsbefugt ⟨2025, 12, 31⟩ .andererVorsitzender = .nein ∧ anordnungsbefugt ⟨2026, 1, 1⟩ .andererVorsitzender = .offen ∧ anordnungsbefugt ⟨2026, 6, 30⟩ .andererVorsitzender = .offen ∧ anordnungsbefugt ⟨2026, 7, 1⟩ .andererVorsitzender = .ja ∧
    anordnungsbefugt ⟨2026, 3, 2⟩ .zustaendigerVorsitzender = .ja ∧ anordnungsbefugt ⟨2026, 12, 23⟩ .finanzstrafbehoerde = .nein := by
  decide +kernel

/-! ## Bankauskunft (Abs 6) -/

/-- Stand des Finanzstrafverfahrens, für das die Auskunft gebraucht wird. -/
inductive Verfahrenslage where
  /-- Es läuft kein Strafverfahren. -/
  | keines
  /-- Es ist anhängig, aber nicht förmlich eingeleitet (§ 83). -/
  | anhaengig
  /-- Es ist eingeleitet; `zusammenhang`: Das Bankgeheimnis hängt damit zusammen (darauf stellte § 38 BWG bis Ende 2015 ab). -/
  | eingeleitet (zusammenhang : Bool)
  deriving DecidableEq, Repr

/-- Ein Ersuchen an eine Bank um Auskünfte, die das Bankgeheimnis berühren. -/
structure Bankersuchen where
  /-- Das Finanzvergehen ist vorsätzlich. -/
  vorsaetzlich : Bool
  /-- Es ist eine Finanzordnungswidrigkeit. -/
  ordnungswidrigkeit : Bool
  /-- Stand des Strafverfahrens (§ 38 Abs 2 Z 1 BWG). -/
  verfahren : Verfahrenslage
  /-- Es geht nur um die Einsicht in das Kontenregister. -/
  nurKontenregister : Bool
  /-- Wer angeordnet hat; vor 2016 der Bescheid der Finanzstrafbehörde. -/
  anordner : Anordner
  /-- Die Abfrage ist verhältnismäßig (§ 57 Abs 5). -/
  verhaeltnismaessig : Wertung
  deriving DecidableEq, Repr

/-- § 38 Abs 2 Z 1 BWG: Erlaubt der Stand des Verfahrens die Auskunft? Seit 1. Jänner 2016 genügt „in einem Strafverfahren“; bis Ende 2015 musste es eingeleitet sein und ein Zusammenhang bestehen. -/
def verfahrenGenuegt (tag : Datum) : Verfahrenslage → Bool
  | .keines => false
  | .anhaengig => seit .grobeFahrlaessigkeit2016 tag
  | .eingeleitet z => z || seit .grobeFahrlaessigkeit2016 tag

/-- § 38 Abs 2 Z 1 BWG: Ist das Bankgeheimnis für dieses Verfahren aufgehoben? Dass die Auskunft diesem Verfahren dienen muss, folgt aus § 99 Abs 1 (`auskunftspflicht`). -/
def bankgeheimnisAufgehoben (tag : Datum) (b : Bankersuchen) : Bool := b.vorsaetzlich && !b.ordnungswidrigkeit && verfahrenGenuegt tag b.verfahren

/-- **Brücke zu § 38 BWG:** Seit 2016 stimmt das Ergebnis in jedem laufenden Strafverfahren mit der Ausnahme des § 38 Abs 2 Z 1 BWG überein, ob förmlich eingeleitet oder nicht. -/
theorem bankauskunft_wie_38_bwg (tag : Datum) (ht : seit .grobeFahrlaessigkeit2016 tag = true) (b : Bankersuchen) (h : b.verfahren ≠ .keines) :
    bankgeheimnisAufgehoben tag b = true ↔
      BWG.Bankgeheimnis.pruefung { BWG.Bankgeheimnis.dritterOhneGrund with anfrager := .finanzstrafbehoerde, massgabeErfuellt := true, vorsatzFinanzvergehen := b.vorsaetzlich && !b.ordnungswidrigkeit } = .darfOffenbaren (.abs2 1) := by
  have hg : verfahrenGenuegt tag b.verfahren = true := by
    cases hb : b.verfahren <;> simp_all [verfahrenGenuegt]
  cases hv : b.vorsaetzlich <;> cases ho : b.ordnungswidrigkeit <;> simp [bankgeheimnisAufgehoben, hv, ho, hg] <;> decide

/-- § 99 Abs 6: Muss die Bank antworten? Seit 2016 nur auf Anordnung eines Vorsitzenden eines Spruchsenates, von 2011 bis 2015 genügte der Bescheid der Finanzstrafbehörde. `none` vor 2011 (Abs 6 gab es nicht) und für die bloße Einsicht in das Kontenregister (Abs 6 nimmt sie aus). -/
def bankauskunft (tag : Datum) (b : Bankersuchen) : Option Wertung :=
  if !seit .novelle2011 tag || (b.nurKontenregister && seit .grobeFahrlaessigkeit2016 tag) then none
  else some <| Wertung.und (Wertung.ofBool (bankgeheimnisAufgehoben tag b)) <| Wertung.und b.verhaeltnismaessig <|
    if seit .grobeFahrlaessigkeit2016 tag then anordnungsbefugt tag b.anordner else Wertung.ofBool (b.anordner == .finanzstrafbehoerde)

/-- Musterfall: Verfahren wegen vorsätzlicher Abgabenhinterziehung mit Anordnung des zuständigen Vorsitzenden. -/
def musterBankersuchen : Bankersuchen := ⟨true, false, .eingeleitet true, false, .zustaendigerVorsitzender, .ja⟩

/-- Beispiele zu jeder Voraussetzung und Grenztage 2011, 2016. -/
theorem finstrg_bankauskunft_beispiele :
    let a := bankauskunft ⟨2026, 12, 23⟩
    a musterBankersuchen = some .ja ∧ a { musterBankersuchen with anordner := .finanzstrafbehoerde } = some .nein ∧ a { musterBankersuchen with anordner := .andererVorsitzender } = some .ja ∧ a { musterBankersuchen with vorsaetzlich := false } = some .nein ∧
    a { musterBankersuchen with ordnungswidrigkeit := true } = some .nein ∧ a { musterBankersuchen with verfahren := .keines } = some .nein ∧ a { musterBankersuchen with verhaeltnismaessig := .nein } = some .nein ∧ a { musterBankersuchen with nurKontenregister := true } = none ∧
    bankauskunft ⟨2015, 12, 31⟩ { musterBankersuchen with anordner := .finanzstrafbehoerde } = some .ja ∧ bankauskunft ⟨2016, 1, 1⟩ { musterBankersuchen with anordner := .finanzstrafbehoerde } = some .nein ∧ bankauskunft ⟨2015, 12, 31⟩ musterBankersuchen = some .nein ∧
    bankauskunft ⟨2010, 12, 31⟩ musterBankersuchen = none ∧ bankauskunft ⟨2011, 1, 1⟩ { musterBankersuchen with anordner := .finanzstrafbehoerde } = some .ja ∧ bankauskunft ⟨2015, 12, 31⟩ { musterBankersuchen with anordner := .finanzstrafbehoerde, nurKontenregister := true } = some .ja := by
  decide +kernel

/-- **Befund:** Grenztag 1. Jänner 2016 für den Stand des Verfahrens: Davor musste es eingeleitet sein und das Geheimnis damit zusammenhängen, seither genügt ein anhängiges Verfahren. `alt`: das Ersuchen, wie es bis Ende 2015 zulässig war. -/
theorem bankauskunft_vor_einleitung :
    let alt := { musterBankersuchen with anordner := .finanzstrafbehoerde }
    bankauskunft ⟨2015, 12, 31⟩ { alt with verfahren := .anhaengig } = some .nein ∧ bankauskunft ⟨2015, 12, 31⟩ { alt with verfahren := .eingeleitet false } = some .nein ∧ bankauskunft ⟨2015, 12, 31⟩ alt = some .ja ∧
    bankauskunft ⟨2016, 1, 1⟩ { musterBankersuchen with verfahren := .anhaengig } = some .ja ∧ bankauskunft ⟨2016, 1, 1⟩ { musterBankersuchen with verfahren := .eingeleitet false } = some .ja ∧ bankauskunft ⟨2016, 1, 1⟩ { musterBankersuchen with verfahren := .keines } = some .nein := by
  decide +kernel

/-! ## Die allgemeine Auskunftspflicht (Abs 1) -/

/-- Berührt die verlangte Auskunft ein Bankgeheimnis? -/
inductive Bankbezug where
  | keiner
  /-- Ja; `ergebnis`: was `bankauskunft` dazu sagt. `none` heißt dort: § 99 Abs 6 regelt den Fall nicht. -/
  | beruehrt (ergebnis : Option Wertung)
  deriving DecidableEq, Repr

/-- Lässt das Bankgeheimnis die Auskunft zu? Regelt § 99 Abs 6 den Fall nicht (vor 2011, Kontenregister), ist es `offen`. -/
def Bankbezug.laesstZu : Bankbezug → Wertung
  | .keiner => .ja
  | .beruehrt e => e.getD .offen

/-- § 99 Abs 1 mit §§ 102 bis 104: Muss die befragte Person Auskunft geben? `fuerFinanzstrafverfahren`: Die Auskunft dient den Zwecken eines Finanzstrafverfahrens, auch vor der Einleitung (VwGH 92/13/0036); `l` und `gruende` wie bei der Zeugin; `bank`: ob ein Bankgeheimnis berührt ist.
    Der Beschuldigte und die Nebenbeteiligten sind keine Zeugen und müssen nicht antworten (§ 84 Abs 4 Satz 1). -/
def auskunftspflicht (tag : Datum) (fuerFinanzstrafverfahren : Bool) (l : Zeugen.Zeugenlage) (gruende : List (Zeugen.Weigerungsgrund × Wertung)) (bank : Bankbezug) : Wertung :=
  Wertung.und (Wertung.ofBool fuerFinanzstrafverfahren) (Wertung.und (Zeugen.mussAussagen tag l gruende) bank.laesstZu)

/-- Beispiele zur Auskunftspflicht: eine Geschäftspartnerin, der Ehemann, der Beschuldigte selbst, eine Bank mit und ohne zulässige Anordnung. -/
theorem finstrg_auskunftspflicht_beispiele :
    let a := auskunftspflicht ⟨2026, 12, 23⟩
    a true Zeugen.musterZeugin [] .keiner = .ja ∧ a false Zeugen.musterZeugin [] .keiner = .nein ∧ a true Zeugen.musterZeugin [(.angehoeriger .ehegatte, .ja)] .keiner = .nein ∧ a true { Zeugen.musterZeugin with beschuldigt := true } [] .keiner = .nein ∧
    a true Zeugen.musterZeugin [] (.beruehrt (bankauskunft ⟨2026, 12, 23⟩ musterBankersuchen)) = .ja ∧ a true Zeugen.musterZeugin [] (.beruehrt (bankauskunft ⟨2026, 12, 23⟩ { musterBankersuchen with anordner := .finanzstrafbehoerde })) = .nein ∧
    auskunftspflicht ⟨2010, 12, 31⟩ true Zeugen.musterZeugin [] (.beruehrt (bankauskunft ⟨2010, 12, 31⟩ musterBankersuchen)) = .offen := by
  decide +kernel

/-- § 99 Abs 1 letzter Satz: Sind Daten strukturiert und elektronisch verarbeitbar zu übermitteln? `elektronisch`: Die Daten liegen elektronisch vor. `none` vor 30. Dezember 2014. -/
def strukturierteDaten (tag : Datum) (elektronisch : Bool) (zumutbar : Wertung) : Option Wertung := if seit .zuschlag2014 tag then some (Wertung.und (Wertung.ofBool elektronisch) zumutbar) else none

/-- Beispiele und Grenztag 30. Dezember 2014. -/
theorem finstrg_strukturierte_daten_beispiele :
    strukturierteDaten ⟨2026, 3, 2⟩ true .ja = some .ja ∧ strukturierteDaten ⟨2026, 3, 2⟩ true .nein = some .nein ∧ strukturierteDaten ⟨2026, 3, 2⟩ false .ja = some .nein ∧ strukturierteDaten ⟨2014, 12, 29⟩ true .ja = none ∧ strukturierteDaten ⟨2014, 12, 30⟩ true .offen = some .offen := by
  decide +kernel

/-! ## Prüfung, Telefon, Post (Abs 2 bis 4) -/

/-- Wer eine Prüfung oder Nachschau für das Finanzstrafverfahren durchführen darf. -/
inductive Pruefer where
  /-- Organe der Abgabenbehörde auf Anordnung der Finanzstrafbehörde. -/
  | abgabenbehoerde
  /-- Organe der Finanzstrafbehörde selbst. -/
  | finanzstrafbehoerde
  deriving DecidableEq, Repr

/-- § 99 Abs 2: Darf er durchführen? Die Finanzstrafbehörde nach dieser Bestimmung selbst erst seit 1. Jänner 2021. Die Schranken des § 148 Abs 3 und 5 BAO (keine zweite Prüfung desselben Zeitraums, Ankündigung) gelten nicht. -/
def darfPruefen (tag : Datum) : Pruefer → Bool
  | .abgabenbehoerde => true
  | .finanzstrafbehoerde => seit .organisation2021 tag

/-- Grenztag 1. Jänner 2021. -/
theorem finstrg_pruefer_grenztag : darfPruefen ⟨2020, 12, 31⟩ .finanzstrafbehoerde = false ∧ darfPruefen ⟨2021, 1, 1⟩ .finanzstrafbehoerde = true ∧ darfPruefen ⟨2020, 12, 31⟩ .abgabenbehoerde = true := by
  decide +kernel

/-- Auskünfte, die Telefon- und Postdienste „unverzüglich und kostenlos“ zu erteilen haben. -/
inductive Dienstauskunft where
  /-- Name, Anschrift und Nummer eines bestimmten Anschlusses (Abs 3). -/
  | telefonanschluss
  /-- Postsendungen (Abs 4). -/
  | postsendung
  /-- Paketsendungen (Abs 4). -/
  | paketsendung
  deriving DecidableEq, Repr

/-- § 99 Abs 3 und 4: Gibt es am Tag `tag` diese eigene Auskunftspflicht? Eine Anordnung eines Vorsitzenden verlangen die beiden Absätze nicht. -/
def dienstauskunft (tag : Datum) : Dienstauskunft → Bool
  | .telefonanschluss => seit .unter18 tag
  | .postsendung => seit .postauskunft2006 tag
  | .paketsendung => seit .grobeFahrlaessigkeit2016 tag

/-- Grenztage 26. Juni 2002, 1. Jänner 2006, 1. Jänner 2016. -/
theorem finstrg_dienstauskunft_grenztage :
    dienstauskunft ⟨2002, 6, 25⟩ .telefonanschluss = false ∧ dienstauskunft ⟨2002, 6, 26⟩ .telefonanschluss = true ∧ dienstauskunft ⟨2005, 12, 31⟩ .postsendung = false ∧ dienstauskunft ⟨2006, 1, 1⟩ .postsendung = true ∧
    dienstauskunft ⟨2015, 12, 31⟩ .paketsendung = false ∧ dienstauskunft ⟨2016, 1, 1⟩ .paketsendung = true := by
  decide +kernel

/-! ## IP-Adressen (Abs 3a) -/

/-- Welche Auskunft verlangt wird. -/
inductive IpAuskunft where
  /-- Z 1: IP-Adresse zu einer bestimmten Nachricht und Zeitpunkt ihrer Übermittlung; `erforderlich`: für eine Auskunft nach Z 2 erforderlich. -/
  | adresseZurNachricht (bestimmteNachricht : Bool) (erforderlich : Wertung)
  /-- Z 2: Name und Anschrift zur IP-Adresse; `nochVerarbeitet`: Die Daten werden zur Zeit der Anfrage noch rechtmäßig verarbeitet. -/
  | nameZurAdresse (bestimmterZeitpunkt : Bool) (nochVerarbeitet : Wertung)
  deriving DecidableEq, Repr

/-- Eine Abfrage nach § 99 Abs 3a. -/
structure IpAbfrage where
  /-- Es besteht ein Verdacht. -/
  verdacht : Wertung
  vorsaetzlich : Bool
  ordnungswidrigkeit : Bool
  /-- Wer das Finanzvergehen ahndet (`Zustaendigkeit.organMit`). -/
  organ : Organ
  auskunft : IpAuskunft
  anordner : Anordner
  /-- Die Anordnung ist schriftlich und begründet. -/
  schriftlichBegruendet : Bool
  /-- Die Abfrage ist verhältnismäßig (§ 57 Abs 5). -/
  verhaeltnismaessig : Wertung
  deriving DecidableEq, Repr

/-- § 99 Abs 3a Z 1 und 2: Liegen die Voraussetzungen der einzelnen Auskunft vor? -/
def IpAuskunft.gedeckt : IpAuskunft → Wertung
  | .adresseZurNachricht b e => Wertung.und (Wertung.ofBool b) e
  | .nameZurAdresse z n => Wertung.und (Wertung.ofBool z) n

/-- § 99 Abs 3a: Ist die Abfrage zulässig? `none` vor 2016. -/
def ipAbfrage (tag : Datum) (a : IpAbfrage) : Option Wertung :=
  if !seit .grobeFahrlaessigkeit2016 tag then none
  else some <| Wertung.und (Wertung.ofBool (a.vorsaetzlich && !a.ordnungswidrigkeit && a.organ == .spruchsenatWertbetrag && a.schriftlichBegruendet)) <|
    Wertung.und a.verdacht <| Wertung.und a.auskunft.gedeckt <| Wertung.und (anordnungsbefugt tag a.anordner) a.verhaeltnismaessig

/-- Musterfall: Verdacht einer Hinterziehung von 50 000 Euro, gesucht wird der Name zu einer IP-Adresse. -/
def musterIp : IpAbfrage := ⟨.ja, true, false, .spruchsenatWertbetrag, .nameZurAdresse true .ja, .zustaendigerVorsitzender, true, .ja⟩

/-- Beispiele zu jeder Voraussetzung, Grenztag 1. Jänner 2016. -/
theorem finstrg_ip_beispiele :
    let i := ipAbfrage ⟨2026, 12, 23⟩
    i musterIp = some .ja ∧ i { musterIp with verdacht := .nein } = some .nein ∧ i { musterIp with vorsaetzlich := false } = some .nein ∧ i { musterIp with ordnungswidrigkeit := true } = some .nein ∧ i { musterIp with schriftlichBegruendet := false } = some .nein ∧ i { musterIp with anordner := .finanzstrafbehoerde } = some .nein ∧
    i { musterIp with verhaeltnismaessig := .nein } = some .nein ∧ i { musterIp with auskunft := .nameZurAdresse true .nein } = some .nein ∧ i { musterIp with auskunft := .nameZurAdresse false .ja } = some .nein ∧ i { musterIp with auskunft := .adresseZurNachricht true .ja } = some .ja ∧
    i { musterIp with auskunft := .adresseZurNachricht false .ja } = some .nein ∧ i { musterIp with auskunft := .adresseZurNachricht true .nein } = some .nein ∧ ipAbfrage ⟨2015, 12, 31⟩ musterIp = none ∧ ipAbfrage ⟨2016, 1, 1⟩ musterIp = some .ja := by
  decide +kernel

/-- **Befund:** Die Abfrage nach § 99 Abs 3a gibt es nur zwischen den Wertgrenzen: Bei 30 000 Euro ist die Finanzstrafbehörde ohne Spruchsenat zuständig, bei 50 000 Euro der Spruchsenat, bei 200 000 Euro das Gericht. -/
theorem ip_nur_beim_spruchsenat :
    let i := fun euro : Nat => let v : Vergehen := { wertCent := euro * 100, vorsaetzlich := true }; ipAbfrage ⟨2026, 12, 23⟩ { musterIp with organ := Zustaendigkeit.organ v [v] true false }
    i 30000 = some .nein ∧ i 50000 = some .ja ∧ i 200000 = some .nein := by
  decide +kernel

/-! ## Identität und Fingerabdrücke (Abs 5) -/

/-- § 99 Abs 5 Satz 1 und 2: Darf die Behörde die Identität feststellen? `verdaechtigOderZeuge`: Die Person ist eines Finanzvergehens verdächtig oder kommt als Zeuge in Betracht. Größe und Foto (`groesseOderFoto`) nur, soweit zur Identitätsfeststellung erforderlich. `none` vor 2011. -/
def identitaetsfeststellung (tag : Datum) (verdaechtigOderZeuge : Wertung) (groesseOderFoto : Bool) (erforderlich : Wertung) : Option Wertung :=
  if seit .novelle2011 tag then some (Wertung.und verdaechtigOderZeuge (if groesseOderFoto then erforderlich else .ja)) else none

/-- Beispiele und Grenztag 1. Jänner 2011. -/
theorem finstrg_identitaet_beispiele :
    identitaetsfeststellung ⟨2026, 3, 2⟩ .ja false .nein = some .ja ∧ identitaetsfeststellung ⟨2026, 3, 2⟩ .ja true .nein = some .nein ∧ identitaetsfeststellung ⟨2026, 3, 2⟩ .ja true .ja = some .ja ∧ identitaetsfeststellung ⟨2026, 3, 2⟩ .nein false .ja = some .nein ∧
    identitaetsfeststellung ⟨2010, 12, 31⟩ .ja false .ja = none ∧ identitaetsfeststellung ⟨2011, 1, 1⟩ .ja false .ja = some .ja := by
  decide +kernel

/-- Umstände einer Abnahme von Fingerabdrücken. -/
structure Abdruckfall where
  /-- Stellung im Verfahren (§ 75). -/
  stellung : Beteiligte.Stellung
  /-- Wer das Finanzvergehen ahndet. -/
  organ : Organ
  /-- Die Verfolgung fällt in die Zuständigkeit des Zollamtes Österreich (bis 2020: der Zollämter). -/
  zollamt : Bool
  /-- Bestimmte Tatsachen lassen annehmen, dass die Person Spuren hinterlassen hat. -/
  spuren : Wertung
  /-- Die Abnahme ist für die Aufklärung zweckdienlich. -/
  zweckdienlich : Wertung
  /-- Die Abnahme ist verhältnismäßig, beim Zwang „in besonderem Maße“. -/
  verhaeltnismaessig : Wertung
  deriving DecidableEq, Repr

/-- § 99 Abs 5 mit § 75: Gehört die Person zu den „Beschuldigten“? -/
def alsBeschuldigter : Beteiligte.Stellung → Wertung
  | .beschuldigter | .verdaechtigerMitRechten => .ja
  | .nochNicht => .offen
  | .nichtMehr => .nein

/-- § 99 Abs 5 Satz 3 und 4: Dürfen Fingerabdrücke abgenommen werden? `none` vor 2016. -/
def fingerabdruecke (tag : Datum) (f : Abdruckfall) : Option Wertung :=
  if !seit .grobeFahrlaessigkeit2016 tag then none
  else some <| Wertung.und (Wertung.ofBool (f.organ == .spruchsenatWertbetrag && f.zollamt)) <| Wertung.und (alsBeschuldigter f.stellung) <| Wertung.und f.spuren <| Wertung.und f.zweckdienlich f.verhaeltnismaessig

/-- Musterfall: beschuldigter Schmuggler, die Waren tragen Spuren. -/
def musterAbdruck : Abdruckfall := ⟨.beschuldigter, .spruchsenatWertbetrag, true, .ja, .ja, .ja⟩

/-- Beispiele zu jeder Voraussetzung, Grenztag 1. Jänner 2016. -/
theorem finstrg_fingerabdruck_beispiele :
    let f := fingerabdruecke ⟨2026, 3, 2⟩
    f musterAbdruck = some .ja ∧ f { musterAbdruck with zollamt := false } = some .nein ∧ f { musterAbdruck with organ := .finanzstrafbehoerde } = some .nein ∧ f { musterAbdruck with organ := .spruchsenatAufAntrag } = some .nein ∧ f { musterAbdruck with spuren := .nein } = some .nein ∧ f { musterAbdruck with zweckdienlich := .nein } = some .nein ∧
    f { musterAbdruck with verhaeltnismaessig := .nein } = some .nein ∧ f { musterAbdruck with stellung := .verdaechtigerMitRechten } = some .ja ∧ f { musterAbdruck with stellung := .nochNicht } = some .offen ∧ f { musterAbdruck with stellung := .nichtMehr } = some .nein ∧
    fingerabdruecke ⟨2015, 12, 31⟩ musterAbdruck = none ∧ fingerabdruecke ⟨2016, 1, 1⟩ musterAbdruck = some .ja := by
  decide +kernel

/-! ## Zustellung und Beschwerde (Abs 3a und 6) -/

/-- Welche Ermittlungsmaßnahme angeordnet wurde. -/
inductive Massnahme where
  /-- Auskunft über IP-Adressen (Abs 3a). -/
  | ipAdresse
  /-- Auskunft einer Bank (Abs 6). -/
  | bank
  deriving DecidableEq, Repr

/-- § 99 Abs 3a und 6: Darf die Zustellung an den Beschuldigten aufgeschoben werden? Abs 3a verlangt eine Gefährdung und dass der Aufschub notwendig und verhältnismäßig ist; Abs 6 nennt nur die Gefährdung und ist `offen`, wo es darauf ankommt. `zweckGefaehrdet`: bei Abs 3a der Zweck dieses oder eines zusammenhängenden anderen Strafverfahrens, bei Abs 6 der Zweck der Ermittlungen. `untersuchungBeendet`: Das Untersuchungsverfahren ist zu Ende; dann ist ein weiterer Aufschub bei beiden `offen` (siehe Auslegung). -/
def zustellungAufschiebbar (m : Massnahme) (untersuchungBeendet : Bool) (zweckGefaehrdet notwendigUndVerhaeltnismaessig : Wertung) : Wertung :=
  Wertung.und (if untersuchungBeendet then .offen else .ja) <| Wertung.und zweckGefaehrdet <| match m, notwendigUndVerhaeltnismaessig with
    | .ipAdresse, w => w
    | .bank, .ja => .ja
    | .bank, _ => .offen

/-- Beispiele zum Aufschub. -/
theorem finstrg_aufschub_beispiele :
    zustellungAufschiebbar .ipAdresse false .ja .ja = .ja ∧ zustellungAufschiebbar .ipAdresse false .ja .nein = .nein ∧ zustellungAufschiebbar .ipAdresse false .nein .ja = .nein ∧ zustellungAufschiebbar .ipAdresse true .ja .ja = .offen ∧ zustellungAufschiebbar .ipAdresse true .nein .ja = .nein ∧
    zustellungAufschiebbar .bank false .ja .ja = .ja ∧ zustellungAufschiebbar .bank false .ja .nein = .offen ∧ zustellungAufschiebbar .bank false .nein .ja = .nein ∧ zustellungAufschiebbar .bank true .ja .ja = .offen ∧ zustellungAufschiebbar .bank true .nein .ja = .nein := by
  decide

/-- Wer sich beschweren möchte. -/
inductive Beschwerdefuehrer where
  | beschuldigter
  /-- Durch die Abfrage Betroffener (Abs 3a) oder über das Konto Verfügungsberechtigter (Abs 6). -/
  | betroffener
  /-- Wer die Auskunft geben muss: die Bank oder der Anbieter. -/
  | auskunftgeber
  /-- Der Rechtsschutzbeauftragte (§ 74b Abs 1 und 2); `aufgeschoben`: Die Zustellung wurde aufgeschoben, nur dann hat er bei Banken ein Beschwerderecht. -/
  | rechtsschutzbeauftragter (aufgeschoben : Bool)
  deriving DecidableEq, Repr

/-- § 99 Abs 3a und 6, § 74b: Darf er gegen die Anordnung Beschwerde erheben? `none`, solange es die Maßnahme so nicht gab (Abs 3a vor 2016, Abs 6 vor 2011). Einen Rechtsschutzbeauftragten gibt es seit 2016 (§ 74b `NOR40173957`). -/
def darfBeschwerde (tag : Datum) (m : Massnahme) (b : Beschwerdefuehrer) : Option Wertung :=
  if seit .grobeFahrlaessigkeit2016 tag then some (match b, m with
    | .beschuldigter, _ | .betroffener, _ | .rechtsschutzbeauftragter _, .ipAdresse => .ja
    | .auskunftgeber, _ => .offen
    | .rechtsschutzbeauftragter a, .bank => Wertung.ofBool a)
  else if m == .bank && seit .novelle2011 tag then some (match b with
    | .auskunftgeber => .ja
    | .rechtsschutzbeauftragter _ => .nein
    | .beschuldigter | .betroffener => .offen)
  else none

/-- Beispiele und Grenztage 2011, 2016. -/
theorem finstrg_auskunft_beschwerde_beispiele :
    let d := darfBeschwerde ⟨2026, 12, 23⟩
    d .bank .beschuldigter = some .ja ∧ d .bank .betroffener = some .ja ∧ d .bank .auskunftgeber = some .offen ∧ d .ipAdresse .beschuldigter = some .ja ∧ d .ipAdresse .betroffener = some .ja ∧ d .ipAdresse (.rechtsschutzbeauftragter false) = some .ja ∧ d .bank (.rechtsschutzbeauftragter true) = some .ja ∧ d .bank (.rechtsschutzbeauftragter false) = some .nein ∧
    darfBeschwerde ⟨2016, 1, 1⟩ .bank (.rechtsschutzbeauftragter true) = some .ja ∧ darfBeschwerde ⟨2015, 12, 31⟩ .bank .auskunftgeber = some .ja ∧ darfBeschwerde ⟨2015, 12, 31⟩ .bank .beschuldigter = some .offen ∧ darfBeschwerde ⟨2015, 12, 31⟩ .bank (.rechtsschutzbeauftragter true) = some .nein ∧
    darfBeschwerde ⟨2015, 12, 31⟩ .ipAdresse .beschuldigter = none ∧ darfBeschwerde ⟨2010, 12, 31⟩ .bank .auskunftgeber = none ∧ darfBeschwerde ⟨2011, 1, 1⟩ .bank .auskunftgeber = some .ja := by
  decide +kernel

/-- § 150 Abs 2: letzter Tag der Beschwerde des Beschuldigten oder Betroffenen: ein Monat ab Zustellung der Anordnung. -/
def beschwerdeBis (k : AVG.Fristen.Kalender) (zustellung : Datum) : Datum := Datum.ofTag (BAO.Fristen.fristEnde k (.monate 1) zustellung)

/-- Beispiele. Bei IP-Adressen endet das Recht des Rechtsschutzbeauftragten mit der Frist des Beschuldigten (`Rechtsschutzbeauftragter.Anordnung.auskunft`). -/
theorem finstrg_auskunft_beschwerdefrist :
    beschwerdeBis AVG.Fristen.kalender2026 ⟨2026, 11, 16⟩ = ⟨2026, 12, 16⟩ ∧ beschwerdeBis AVG.Fristen.kalender2026 ⟨2026, 11, 25⟩ = ⟨2026, 12, 28⟩ ∧
    Rechtsschutzbeauftragter.beschwerdeBis AVG.Fristen.kalender2026 (.auskunft (beschwerdeBis AVG.Fristen.kalender2026 ⟨2026, 11, 16⟩)) = ⟨2026, 12, 16⟩ := by
  decide +kernel

end AustrianLawLean.FinStrG.Auskunft
