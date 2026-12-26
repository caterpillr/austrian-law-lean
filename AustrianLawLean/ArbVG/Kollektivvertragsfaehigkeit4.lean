import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Wer darf Kollektivverträge schließen (§§ 4 bis 7 ArbVG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0, Arbeitsverfassungsgesetz (ArbVG), Gesetzesnummer `10008329`: § 4 (`NOR12096972`), § 5 (`NOR12096973`), § 6 (`NOR12096974`), § 7 (`NOR12096975`).

§ 272 Abs 40 (`NOR40277168`) zur Erstreckung auf freie Dienstverhältnisse.

Zitate (wörtlich aus dem RIS, CC BY 4.0):
* **§ 4 ArbVG:**
  * § 4 Abs 1: „Kollektivvertragsfähig sind gesetzliche Interessenvertretungen der Arbeitgeber und der Arbeitnehmer, denen unmittelbar oder mittelbar die Aufgabe obliegt, auf die Regelung von Arbeitsbedingungen hinzuwirken und deren Willensbildung in der Vertretung der Arbeitgeber- oder der Arbeitnehmerinteressen gegenüber der anderen Seite unabhängig ist.“
  * § 4 Abs 2 Satz 1: „Kollektivvertragsfähig sind die auf freiwilliger Mitgliedschaft beruhenden Berufsvereinigungen der Arbeitgeber und der Arbeitnehmer, welche“
  * § 4 Abs 2 Z 1: „sich nach ihren Statuten zur Aufgabe stellen, die Arbeitsbedingungen innerhalb ihres Wirkungsbereiches zu regeln;“
  * § 4 Abs 2 Z 2: „in ihrer auf Vertretung der Arbeitgeber- oder der Arbeitnehmerinteressen gerichteten Zielsetzung in einem größeren fachlichen und räumlichen Wirkungsbereich tätig werden;“
  * § 4 Abs 2 Z 3: „vermöge der Zahl der Mitglieder und des Umfanges der Tätigkeit eine maßgebende wirtschaftliche Bedeutung haben;“
  * § 4 Abs 2 Z 4: „in der Vertretung der Arbeitgeber- oder der Arbeitnehmerinteressen gegenüber der anderen Seite unabhängig sind.“
  * § 4 Abs 3: „Für Arbeitsverhältnisse zu Vereinen, die vermöge der Zahl ihrer Mitglieder, des Umfanges ihrer Tätigkeit und der Zahl ihrer Arbeitnehmer eine maßgebende Bedeutung haben, sind diese selbst kollektivvertragsfähig, soweit sie nicht für Arbeitsverhältnisse bestimmter Betriebs- oder Verwaltungsbereiche einer kollektivvertragsfähigen Körperschaft der Arbeitgeber angehören.“
* **§ 5 ArbVG:**
  * § 5 Abs 1: „Die Kollektivvertragsfähigkeit im Sinne des § 4 Abs. 2 und 3 ist auf Antrag nach Anhörung der zuständigen gesetzlichen Interessenvertretungen durch das Bundeseinigungsamt zuzuerkennen.“
  * § 5 Abs 2 Satz 1: „Die Entscheidung über die Zuerkennung der Kollektivvertragsfähigkeit ist im … Amtsblatt zur Wiener Zeitung … kundzumachen und dem Bundesministerium für soziale Verwaltung sowie jedem für Arbeits- und Sozialrechtssachen zuständigen Gerichtshof zur Kenntnis zu bringen.“
  * § 5 Abs 2 Satz 2: „Die Kosten der Kundmachung hat die freiwillige Berufsvereinigung (der Verein), der (dem) die Kollektivvertragsfähigkeit zuerkannt wurde, zu tragen.“
  * § 5 Abs 3: „Die Kollektivvertragsfähigkeit ist durch das Bundeseinigungsamt von Amts wegen oder auf Antrag einer kollektivvertragsfähigen Berufsvereinigung oder einer gesetzlichen Interessenvertretung abzuerkennen, wenn die Voraussetzungen des § 4 Abs. 2 oder 3 nicht mehr gegeben sind; die Bestimmungen des Abs. 2 sind sinngemäß anzuwenden.“
* **§ 6 ArbVG:**
  * § 6: „Wird einer freiwilligen Berufsvereinigung die Kollektivvertragsfähigkeit gemäß § 5 Abs. 1 zuerkannt und schließt diese einen Kollektivvertrag ab, so verliert die in Betracht kommende gesetzliche Interessenvertretung hinsichtlich der Mitglieder der Berufsvereinigung die Kollektivvertragsfähigkeit für die Dauer der Geltung und für den Geltungsbereich des von der Berufsvereinigung abgeschlossenen Kollektivvertrages.“
* **§ 7 ArbVG:**
  * § 7: „Für Arbeitsverhältnisse zu juristischen Personen öffentlichen Rechts, die den Vorschriften dieses Hauptstückes unterliegen, sind diese selbst kollektivvertragsfähig, soweit sie nicht für Arbeitsverhältnisse bestimmter Betriebs- oder Verwaltungsbereiche einer anderen kollektivvertragsfähigen Körperschaft angehören.“
* **§ 272 Abs 40 ArbVG** (Auszug): „Die zum 1. Jänner 2026 bestehende Kollektivvertragsfähigkeit von gesetzlichen Interessenvertretungen und freiwilligen Berufsvereinigungen der Arbeitnehmer erstreckt sich in ihrem fachlichen und räumlichen Wirkungsbereich auch auf freie Dienstnehmer gemäß § 4 Abs. 4 ASVG.“

## Rechtsprechung

Abgefragt am 26. Dezember 2026, Justiz (OGH und andere ordentliche Gerichte), erste 10 Treffer je Paragraph; VwGH und VfGH nicht abgefragt. Entscheidungen des Bundeseinigungsamts nicht abgefragt. § 4: 12 Treffer, § 5: 0, § 6: 2, § 7: 4.
* **OGH RS0051116** (ECLI:AT:OGH0002:1991:RS0051116): »Mangels "Gegnerunabhängigkeit" und "Gegnerfreiheit" kommt den Ärztekammern keine Kollektivvertragsfähigkeit als Voraussetzung für eine Antragslegitimation gemäß § 54 Abs 2 ASGG zu.« Fehlt die Unabhängigkeit, keine Kollektivvertragsfähigkeit (Ärztekammern).
* **OGH RS0051130** (ECLI:AT:OGH0002:1991:RS0051130): »Gegnerunabhängigkeit und Gegnerfreiheit sind wesentliche Eigenschaften, die wesensmäßig im Koalitionsrecht begründet sind und auf die nicht verzichtet werden kann.« Gegnerunabhängigkeit ist unverzichtbar; bestätigt das Erfordernis in Abs 1 und Abs 2 Z 4.
* **OGH RS0051126** (ECLI:AT:OGH0002:1994:RS0051126): »Der Österreichische Gewerkschaftsbund ist eine kollektivvertragsfähige Körperschaft der Arbeitnehmer im Sinne des § 4 Abs 2 ArbVG. Die Kollektivvertragsfähigkeit wurde ihm vom Obereinigungsamt im Jahre 1957 zuerkannt; diese Zuerkennung gilt gemäß § 165 ArbVG auch nach dem Inkrafttreten des Arbeitsverfassungsgesetzes weiter.« Beispiel einer zuerkannten Fähigkeit (ÖGB, 1957).
* **OGH RS0111618** (ECLI:AT:OGH0002:1999:RS0111618): »Keine Kollektivvertragsfähigkeit eines Arbeitgeberverbandes von gemeinnützigen und nicht gemeinnützigen Wohnungsunternehmen, deren Unternehmenszweck auch die Hausverwaltung ist, hinsichtlich von Hausbesorgern, die als Arbeitnehmer seiner Mitglieder in deren eigenen, von ihnen selbst verwalteten Häusern tätig sind.« Fähigkeit nur für den Wirkungsbereich; hier keine für Hausbesorger. Nicht modelliert.
* **OGH RS0120297** (ECLI:AT:OGH0002:2005:RS0120297): »Wechselt die Sparkassen-Aktiengesellschaft wirksam vom Sparkassenverband zum Bankenverband, ist daher mit sofortiger Wirkung jener Kollektivvertrag anzuwenden, der sich aus der aktuellen Verbandsmitgliedschaft ergibt.« Verbandswechsel wirkt sofort; die Mitgliedschaft bestimmt den Vertrag.
* **OGH RS0051146** (ECLI:AT:OGH0002:1989:RS0051146): »Hat eine kollektivvertragsfähige freiwillige Berufsvereinigung einen KollV abgeschlossen, verliert die gesetzliche Interessensvertretung für dessen Geltungsdauer die Kollektivvertragsfähigkeit auch bezüglich der der freiwilligen Berufsvereinigung nicht angehörenden Außenseiter.« Der Vorrang nach § 6 erfasst auch Außenseiter.
* **OGH RS0050846** (ECLI:AT:OGH0002:1993:RS0050846): »Die Stadt Linz ist als Gebietskörperschaft eine juristische Person des öffentlichen Rechts (§ 1 Abs 2 OÖ LGBl 1980/19) und im Sinne des § 7 ArbVG kollektivvertragsfähig.« Juristische Person öffentlichen Rechts (§ 7).
* **OGH RS0133364** (ECLI:AT:OGH0002:2020:RS0133364): »Das Lycée Franςais in Wien als selbständige Anstalt des öffentlichen Rechts ist eine juristische Person, die den Vorschriften des 1. Hauptstücks des I. Teils des ArbVG unterliegt und für die bei ihr bestehenden Arbeitsverhältnisse selbst kollektivvertragsfähig ist.« Wie RS0050846: § 7 auch für eine selbständige Anstalt.

## Spannungen


## Befunde

* **Alle vier Merkmale (`arbvg_berufsvereinigung_kumulativ`):** Statutenaufgabe, größerer Wirkungsbereich, wirtschaftliche Bedeutung und Unabhängigkeit müssen zusammen vorliegen; die Merkmale sind Wertungen.
* **Erst die Zuerkennung macht fähig (`arbvg_status_zuerkennung`):** Vereinigungen und Vereine werden es durch das Bundeseinigungsamt; fallen die Voraussetzungen weg, ist abzuerkennen (`arbvg_aberkennung`).
* **Vorrang (`arbvg_vorrang`):** Hat die zuerkannte Vereinigung abgeschlossen, verliert die Kammer die Fähigkeit für die Betroffenen, solange und soweit der Vertrag gilt.

**Annahmen:** Kundmachung nach § 5 Abs 2: Der Text nennt das „Amtsblatt zur Wiener Zeitung“; nach § 6 Abs 1 WZEVI-Gesetz (`NOR40252952`, BGBl. I Nr. 46/2023) ist „anstelle dieses Mediums auf EVI“ zu verlautbaren, seit 1. Juli 2023 (§ 12 Abs 2, `NOR40269681`). Mitgliedschaft bei einer Körperschaft, Wirkungsbereiche und die Merkmale des § 4 sind Sachverhalt bzw. Wertungen. Der Status nach Abs 2/3 hängt an der Zuerkennung; „faehig“ bleibt bis zur Aberkennung.

## Nicht modelliert

* @nicht-modelliert p5/abs2/satz1: Kundmachungs- und Mitteilungspflicht des Amtes ohne prüfbare Voraussetzung.
* @nicht-modelliert p5/abs2/satz2: Kostentragung der Kundmachung; kein Rechtsanspruch zu rechnen.
* Weitergeltung nach § 165 ArbVG (RS0051126), Wirkungsbereich der Vereinigung im Einzelnen (RS0111618).
* Ob Fähigkeit nach dem 1. 1. 2026 neu entstehender Vereinigungen freie Dienstnehmer erfasst, sagt § 272 Abs 40 nicht (offen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4 bis 7 ArbVG, OGH RS0051116, RS0051146, RS0050846 | `arbvg_berufsvereinigung_kumulativ`, `arbvg_status_zuerkennung`, `arbvg_vorrang`, `arbvg_erstreckung_stichtag`

namespace AustrianLawLean.ArbVG.Kollektivvertragsfaehigkeit4

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Wer kann Kollektivverträge schließen? (§§ 4 bis 7) -/

/-- **Gesetzliche Interessenvertretung (§ 4 Abs 1):** fähig, wenn ihr (unmittelbar oder mittelbar) die Aufgabe obliegt, auf Arbeitsbedingungen hinzuwirken,
**und** ihre Willensbildung gegenüber der anderen Seite unabhängig ist.
@key p4/abs1 -/
def gesetzlicheFaehig (aufgabeArbeitsbedingungen unabhaengig : Wertung) : Wertung := und aufgabeArbeitsbedingungen unabhaengig

/-- Die Voraussetzungen der freiwilligen Berufsvereinigung. -/
structure Berufsvereinigung where
  /-- Beruht auf freiwilliger Mitgliedschaft. -/
  freiwillig : Bool
  /-- Z 1: hat sich in den Statuten die Regelung der Arbeitsbedingungen zur Aufgabe gestellt. -/
  statutenaufgabe : Wertung
  /-- Z 2: größerer fachlicher und räumlicher Wirkungsbereich. -/
  groessererBereich : Wertung
  /-- Z 3: maßgebende wirtschaftliche Bedeutung nach Mitgliederzahl und Umfang der Tätigkeit. -/
  wirtschaftlicheBedeutung : Wertung
  /-- Z 4: unabhängig gegenüber der anderen Seite. -/
  unabhaengig : Wertung

/-- **Alle Voraussetzungen des § 4 Abs 2 kumulativ.**
@key p4/abs2/satz1
@key p4/abs2/z1
@key p4/abs2/z2
@key p4/abs2/z3
@key p4/abs2/z4 -/
def voraussetzungen42 (v : Berufsvereinigung) : Wertung :=
  und (ofBool v.freiwillig) (und v.statutenaufgabe (und v.groessererBereich (und v.wirtschaftlicheBedeutung v.unabhaengig)))

/-- Verein als Arbeitgeber (§ 4 Abs 3). -/
structure Verein where
  /-- Maßgebende Bedeutung nach Mitglieder-, Tätigkeitsumfang und Zahl der Arbeitnehmer. -/
  massgebendeBedeutung : Wertung
  /-- Für den Betriebs- oder Verwaltungsbereich Mitglied einer kollektivvertragsfähigen Körperschaft der Arbeitgeber. -/
  anderweitigVertreten : Wertung

/-- **Verein (§ 4 Abs 3):** für die Arbeitsverhältnisse zu ihm selbst fähig, soweit er für den Bereich keiner fähigen Arbeitgeber-Körperschaft angehört.
Die Zuerkennung (§ 5 Abs 1) kommt hinzu.
@key p4/abs3 -/
def voraussetzungen43 (v : Verein) : Wertung := und v.massgebendeBedeutung (nicht v.anderweitigVertreten)

/-- Stand einer Vereinigung mit freiwilliger Mitgliedschaft (oder eines Vereins). -/
inductive Status where
  /-- Fähig: Voraussetzungen und Zuerkennung. -/
  | faehig
  /-- Voraussetzungen erfüllt, aber nicht zuerkannt: die Zuerkennung ist auf Antrag auszusprechen. -/
  | zuerkennungOffen
  /-- Voraussetzungen fehlen. -/
  | nichtFaehig
  | offen
  deriving DecidableEq, Repr

/-- **Fähigkeit nach Abs 2 und 3 (§ 5 Abs 1):** Sie entsteht erst durch Zuerkennung des Bundeseinigungsamts (auf Antrag, nach Anhörung der gesetzlichen
Interessenvertretungen). Wurde zuerkannt, bleibt sie bis zur Aberkennung (§ 5 Abs 3), auch wenn die Voraussetzungen inzwischen fehlen.
@key p5/abs1 -/
def status (zuerkannt : Bool) (voraussetzungen : Wertung) : Status :=
  if zuerkannt then .faehig else
  match voraussetzungen with
  | ja => .zuerkennungOffen
  | nein => .nichtFaehig
  | offen => .offen

/-- **Muss das Amt zuerkennen? (§ 5 Abs 1):** nur auf Antrag und wenn die Voraussetzungen vorliegen; die Anhörung geht voraus (ohne sie `nein`: noch nicht).
Ohne Antrag sagt das Gesetz nichts, also keine Pflicht aus Abs 1. -/
def zuerkennungsPflicht (antrag angehoert : Bool) (voraussetzungen : Wertung) : Wertung :=
  und (ofBool (antrag && angehoert)) voraussetzungen

/-- Wer die Aberkennung beantragen kann. -/
inductive Antragsteller where
  | vonAmtsWegen
  | faehigeBerufsvereinigung
  | gesetzlicheInteressenvertretung
  | sonstige
  deriving DecidableEq, Repr

/-- **Aberkennung (§ 5 Abs 3):** Sind die Voraussetzungen nicht mehr gegeben, ist abzuerkennen, von Amts wegen oder auf Antrag der genannten Antragsteller.
Ein Antrag anderer ist nicht geregelt (das Amt handelt dann nur von Amts wegen); bestehen die Voraussetzungen, besteht ohnehin keine Pflicht.
@key p5/abs3 -/
def aberkennungsPflicht (nochGegeben : Wertung) : Antragsteller → Wertung
  | .sonstige => if nochGegeben = ja then nein else offen
  | _ => nicht nochGegeben

/-- Wer betroffen ist, wenn eine zuerkannte freiwillige Berufsvereinigung abgeschlossen hat. -/
inductive Betroffen where
  /-- Mitglied der Berufsvereinigung. -/
  | mitglied
  /-- Arbeitnehmer-Außenseiter bei einem Arbeitgeber, der Mitglied ist. -/
  | aussenseiterEinesMitglieds
  /-- Jemand, der mit der Vereinigung nichts zu tun hat. -/
  | unbeteiligt
  deriving DecidableEq, Repr

/-- **Vorrang (§ 6):** Verliert die gesetzliche Interessenvertretung ihre Fähigkeit für diese Person? Nur wenn die Vereinigung zuerkannt ist **und** einen
Kollektivvertrag geschlossen hat, für dessen Dauer und Geltungsbereich (`imGeltungsbereich`). Für Mitglieder und nach RS0051146 auch für Außenseiter ja.
@key p6/t1 -/
def vorrangVerdraengt (zuerkannt abgeschlossen imGeltungsbereich : Bool) : Betroffen → Wertung
  | .unbeteiligt => nein
  | _ => ofBool (zuerkannt && abgeschlossen && imGeltungsbereich)

/-- **Juristische Person öffentlichen Rechts (§ 7):** für die Arbeitsverhältnisse zu ihr selbst fähig, wenn sie dem Hauptstück unterliegt und für den Bereich
keiner anderen fähigen Körperschaft angehört (Beispiele: Stadt Linz, RS0050846; Lycée Français in Wien, RS0133364).
@key p7/t1 -/
def juristischePersonFaehig (unterliegtHauptstueck andereKoerperschaft : Wertung) : Wertung :=
  und unterliegtHauptstueck (nicht andereKoerperschaft)

/-- Körperschaften, deren am 1. 1. 2026 bestehende Fähigkeit sich nach § 272 Abs 40 auf freie Dienstverhältnisse erstreckt. -/
inductive Traeger where
  | gesetzlicheInteressenvertretung
  | freiwilligeVereinigung
  | juristischePersonOderVerein
  | arbeitgeberKraftGesetzes
  deriving DecidableEq, Repr

/-- **Erstreckung auf freie Dienstverhältnisse (§ 272 Abs 40):** Wer am 1. Jänner 2026 kollektivvertragsfähig war, ist es seit diesem Tag auch für sie (in seinem
Wirkungsbereich). Wer erst später fähig wird, fällt nicht unter diesen Satz (`offen`: § 1 Abs 1 und § 4 sagen es nicht ausdrücklich).
    @key 10008329/p272/abs40/satz1
    @key 10008329/p272/abs40/satz2
    @key 10008329/p272/abs40/satz3
    @key 10008329/p272/abs40/satz4 -/
def erstrecktAufFreie (_ : Traeger) (bestandAmStichtag : Bool) (tag : Datum) : Wertung :=
  if Datum.lt tag ⟨2026, 1, 1⟩ then nein else if bestandAmStichtag then ja else offen

/-! ## Sätze -/

/-- **Satz (kumulativ, § 4 Abs 2):** Fehlt eine Voraussetzung, ist die Vereinigung nicht fähig, auch wenn die anderen offen sind; nur alle vier und die freiwillige
Mitgliedschaft zusammen ergeben `ja`. -/
theorem arbvg_berufsvereinigung_kumulativ :
    voraussetzungen42 ⟨true, ja, ja, ja, ja⟩ = ja ∧ voraussetzungen42 ⟨false, ja, ja, ja, ja⟩ = nein ∧
    voraussetzungen42 ⟨true, offen, ja, nein, offen⟩ = nein ∧ voraussetzungen42 ⟨true, ja, offen, ja, ja⟩ = offen := by decide

/-- **Satz (gesetzliche Interessenvertretung):** Ohne Unabhängigkeit (Ärztekammern, RS0051116) keine Fähigkeit. -/
theorem arbvg_gesetzliche_unabhaengig :
    gesetzlicheFaehig ja nein = nein ∧ gesetzlicheFaehig ja ja = ja ∧ gesetzlicheFaehig offen ja = offen := by decide

/-- **Satz (Verein):** Gehört er für den Bereich einer fähigen Körperschaft an, ist er nicht selbst fähig. -/
theorem arbvg_verein :
    voraussetzungen43 ⟨ja, ja⟩ = nein ∧ voraussetzungen43 ⟨ja, nein⟩ = ja ∧ voraussetzungen43 ⟨nein, nein⟩ = nein ∧
    voraussetzungen43 ⟨offen, nein⟩ = offen := by decide

/-- **Satz (Zuerkennung):** Erfüllte Voraussetzungen ohne Zuerkennung machen noch nicht fähig; die Zuerkennung wirkt, bis aberkannt wird. -/
theorem arbvg_status_zuerkennung :
    status false ja = .zuerkennungOffen ∧ status true nein = .faehig ∧ status false nein = .nichtFaehig ∧ status false offen = .offen ∧
    zuerkennungsPflicht true true ja = ja ∧ zuerkennungsPflicht false true ja = nein ∧ zuerkennungsPflicht true false ja = nein := by decide

/-- **Satz (Aberkennung):** Sind die Voraussetzungen weg, besteht die Pflicht zur Aberkennung; bestehen sie, nicht. -/
theorem arbvg_aberkennung :
    aberkennungsPflicht nein .vonAmtsWegen = ja ∧ aberkennungsPflicht ja .gesetzlicheInteressenvertretung = nein ∧
    aberkennungsPflicht offen .faehigeBerufsvereinigung = offen ∧ aberkennungsPflicht nein .sonstige = offen ∧
    aberkennungsPflicht ja .sonstige = nein := by decide

/-- **Satz (Vorrang):** Ohne abgeschlossenen Vertrag oder außerhalb des Geltungsbereichs behält die gesetzliche Vertretung ihre Fähigkeit. -/
theorem arbvg_vorrang :
    vorrangVerdraengt true true true .mitglied = ja ∧ vorrangVerdraengt true true true .aussenseiterEinesMitglieds = ja ∧
    vorrangVerdraengt true false true .mitglied = nein ∧ vorrangVerdraengt true true false .mitglied = nein ∧
    vorrangVerdraengt true true true .unbeteiligt = nein := by decide

/-- **Satz (juristische Person):** fähig nur ohne andere Körperschaft. -/
theorem arbvg_juristische_person :
    juristischePersonFaehig ja nein = ja ∧ juristischePersonFaehig ja ja = nein ∧ juristischePersonFaehig nein nein = nein := by decide

/-- **Satz (Stichtag, § 272 Abs 40):** Am 31. 12. 2025 keine Erstreckung, am 1. 1. 2026 bei Bestand für jede Art von Träger. -/
theorem arbvg_erstreckung_stichtag (t : Traeger) :
    erstrecktAufFreie t true ⟨2025, 12, 31⟩ = nein ∧ erstrecktAufFreie t true ⟨2026, 1, 1⟩ = ja ∧ erstrecktAufFreie t false ⟨2026, 1, 1⟩ = offen := by
  cases t <;> decide

end AustrianLawLean.ArbVG.Kollektivvertragsfaehigkeit4
