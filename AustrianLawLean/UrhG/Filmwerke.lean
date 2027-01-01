import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.MarkSchG.Ansprueche

/-!
# Urheberrecht: gewerbsmäßig hergestellte Filmwerke (§§ 38 bis 40 UrhG)

Fassung: RIS, Urheberrechtsgesetz (Gesetzesnummer `10001848`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 38 (`NOR40173315`), § 39 (`NOR12038397`), § 40 (`NOR40241391`).

Zitate:
* **§ 38 UrhG:**
  * § 38 Abs 1 Satz 1: „Wer sich zur Mitwirkung bei der Herstellung eines Filmes verpflichtet, räumt damit für den Fall, dass er ein Urheberrecht am Filmwerk erwirbt, dem Filmhersteller im Zweifel das ausschließliche Recht ein, das Filmwerk sowie Übersetzungen und andere filmische Bearbeitungen oder Umgestaltungen des Filmwerkes auf alle Nutzungsarten zu nutzen.“
  * § 38 Abs 1 Satz 2: „Hat der Urheber des Filmwerkes dieses Nutzungsrecht im Voraus einem Dritten eingeräumt, so behält er gleichwohl stets die Befugnis, dieses Recht beschränkt oder unbeschränkt dem Filmhersteller einzuräumen.“
  * § 38 Abs 1 Satz 3: „Das Urheberrecht an den zur Herstellung des Filmwerkes benutzten Werken, wie Roman, Drehbuch und Filmmusik, bleibt unberührt.“
  * § 38 Abs 1 Satz 4: „Dieser Absatz gilt für die Rechte zur filmischen Verwertung der bei der Herstellung eines Filmwerkes entstehenden Lichtbildwerke entsprechend.“
  * § 38 Abs 1 Satz 5: „Die gesetzlichen Vergütungsansprüche des Filmurhebers stehen dem Filmhersteller und dem Filmurheber je zur Hälfte zu, soweit sie nicht unverzichtbar sind.“
  * § 38 Abs 1a Satz 1: „Gestattet der nach Abs. 1 berechtigte Filmhersteller oder ein Werknutzungsberechtigter gegen Entgelt anderen die Benutzung eines Filmwerks zur gleichzeitigen, vollständigen und unveränderten Weitersendung mit Hilfe von Leitungen, so hat der Urheber Anspruch auf einen Anteil an diesem Entgelt; dieser Anteil beträgt ein Drittel, soweit der Filmhersteller mit dem Urheber nichts anderes vereinbart hat.“
  * § 38 Abs 1a Satz 2: „Gestattet der Filmhersteller oder Werknutzungsberechtigte die Benutzung auch als Inhaber anderer Ausschließungsrechte und wird hiefür ein pauschales Entgelt vereinbart, so steht dem Urheber der Anspruch nach dieser Bestimmung nur an dem Teil des Entgelts zu, der auf die Abgeltung des Werknutzungsrechts am Filmwerk entfällt.“
  * § 38 Abs 1a Satz 3: „Der Urheber kann den Anspruch nach dieser Bestimmung unmittelbar gegenüber demjenigen geltend machen, der zur Zahlung des Entgelts verpflichtet ist, wenn er diesem gegenüber nachweist, dass der Anspruch vom Filmhersteller beziehungsweise Werknutzungsberechtigten anerkannt oder gegen diesen gerichtlich festgestellt ist.“
  * § 38 Abs 1a Satz 4: „Der Anspruch des Urhebers nach dieser Bestimmung kann nur durch Verwertungsgesellschaften geltend gemacht werden.“
  * § 38 Abs 2: „Änderungen des Filmwerkes, seines Titels und der Bezeichnung des Filmherstellers dürfen, unbeschadet der Vorschrift des § 39, Absatz 3, ohne Einwilligung des Filmherstellers nur vorgenommen werden, soweit sie nach der auf den Filmhersteller entsprechend anzuwendenden Vorschrift des § 21, Absatz 1, zulässig sind.“
  * § 38 Abs 3 Satz 1: „Bis zum Beweis des Gegenteils gilt als Filmhersteller, wer als solcher auf den Vervielfältigungsstücken eines Filmwerkes in der üblichen Weise durch Angabe seines wahren Namens, seiner Firma oder eines von ihm bekanntermaßen gebrauchten Decknamens oder Unternehmenskennzeichens bezeichnet wird.“
  * § 38 Abs 3 Satz 2: „Dasselbe gilt von dem, der bei einer öffentlichen Aufführung oder bei einer Rundfunksendung des Filmwerkes auf die angegebene Art als Filmhersteller bezeichnet wird, sofern nicht die im vorigen Satz aufgestellte Vermutung dafür spricht, daß Filmhersteller ein anderer ist.“
* **§ 39 UrhG:**
  * § 39 Abs 1: „Wer an der Schaffung eines gewerbsmäßig hergestellten Filmwerkes derart mitgewirkt hat, daß der Gesamtgestaltung des Werkes die Eigenschaft einer eigentümlichen geistigen Schöpfung zukommt, kann vom Hersteller verlangen, auf dem Film und in Ankündigungen des Filmwerkes als dessen Urheber genannt zu werden.“
  * § 39 Abs 2: „Die Urheberbezeichnung (Absatz 1) ist in den Ankündigungen von öffentlichen Aufführungen und von Rundfunksendungen des Filmwerkes anzuführen.“
  * § 39 Abs 3: „Zu einer nach § 21 nur mit Einwilligung des Urhebers zulässigen Änderung des Filmwerkes, seines Titels und der Urheberbezeichnung bedarf es, unbeschadet der Vorschrift des § 38, Absatz 2, der Einwilligung der in der Urheberbezeichnung genannten Urheber.“
  * § 39 Abs 4 Satz 1: „Zur Verwertung von Bearbeitungen und Übersetzungen des Filmwerkes bedarf es außer der Einwilligung des Filmherstellers auch der Einwilligung der in der Urheberbezeichnung genannten Urheber.“
  * § 39 Abs 4 Satz 2: „Soweit diese Urheber mit dem Filmhersteller nichts anderes vereinbart haben, bedarf es dieser Einwilligung nicht für Übersetzungen und Bearbeitungen einschließlich der Fertigstellung des unvollendet gebliebenen Filmwerks, die nach den im redlichen Verkehr geltenden Gewohnheiten und Gebräuchen zur normalen Verwertung des Filmwerks erforderlich sind und die geistigen Interessen der Urheber am Werk nicht beeinträchtigen.“
* **§ 40 UrhG:**
  * § 40 Abs 1 Satz 1: „Die dem Filmhersteller zustehenden Verwertungsrechte sind vererblich und veräußerlich und können ohne Einschränkung in Exekution gezogen werden.“
  * § 40 Abs 1 Satz 2: „Werden sie auf einen anderen übertragen, so kann dem Erwerber auch das Recht eingeräumt werden, sich als Hersteller des Filmwerkes zu bezeichnen.“
  * § 40 Abs 1 Satz 3: „In diesem Falle gilt der Erwerber fortan als Filmhersteller und genießt auch den diesem nach § 38, Absatz 2, zukommenden Schutz.“
  * § 40 Abs 2: „Werknutzungsrechte an gewerbsmäßig hergestellten Filmwerken können, wenn mit dem Hersteller nichts anderes vereinbart worden ist, ohne dessen Einwilligung auf einen anderen übertragen werden.“
  * § 40 Abs 3: „Die Vorschriften der §§ 29 und 31a gelten für Werknutzungsbewilligungen oder Werknutzungsrechte an gewerbsmäßig hergestellten Filmwerken nicht.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

`ris.py judikatur "UrhG §38"` (22 Rechtssätze, als Rechtssätze gelesen), § 39 (1), § 40 (5). Volltext: OGH 4 Ob 184/13g.

* **RS0129244** (4 Ob 184/13g): § 38 Abs 1 alter Fassung begründet bei unionsrechtskonformer Auslegung nur eine widerlegbare Vermutung. **RS0076410**: Filmhersteller ist, wer die wirtschaftlichen und
  organisatorischen Leistungen erbringt. **RS0076483**: gewerbsmäßig. **RS0076360**: Die Urheberbezeichnung muss klar erkennen lassen, wer gemeint ist. **RS0125287**: Übertragung von Rechten an Filmwerken
  ohne Einwilligung des Herstellers möglich.
* RS0109111, RS0076418, RS0076488 betreffen die frühere cessio legis und sind für neue Verpflichtungen nicht einschlägig.

## Zeitliche Geltung

§ 38 Abs 1 in der heutigen Form seit 1. Oktober 2015 (§ 116 Abs 9); für ältere Verpflichtungen `offen`. §§ 38 und 39 in der Fassung 1996 gelten für Filme mit Aufnahmebeginn nach dem 31. Dezember 1995
(Art VII BGBl. Nr. 151/1996); § 39 sagt davor `offen`. § 40 Abs 3 seit 2022 nimmt auch § 31a aus.

## Annahmen

* Soweit eine Funktion es nicht als Eingabe führt: Es geht um ein geschütztes Werk (§ 1) oder ein Programm bzw. Datenbankwerk, der Schutz läuft und keine Einwilligung oder freie
  Werknutzung regelt den Fall anders. Vertragliche Abreden, die das Gesetz zulässt, gehen vor, wo eine Eingabe sie nennt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 38–40 UrhG, OGH RS0129244 | `urhg_filmvermutung_beispiele`, `urhg_filmverguetung_beispiele`, `urhg_filmurheber_beispiele`

namespace AustrianLawLean.UrhG.Filmwerke

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ja nein offen)
open AustrianLawLean.MarkSchG.Ansprueche (Anspruchsfolge folgtWenn ausgeschlossenWenn)

/-! ## Rechte am Filmwerk (§ 38) -/

/-- Worauf sich die Rechtseinräumung beziehen soll. -/
inductive Werk where
  | filmwerk
  /-- Bei der Herstellung entstehende Lichtbildwerke, für die filmische Verwertung (Satz 4). -/
  | standbild
  /-- Zur Herstellung benutzte Werke wie Roman, Drehbuch und Filmmusik (Satz 3). -/
  | benutztesWerk
  deriving DecidableEq, Repr

/-- § 38 Abs 1 Satz 1, 3 und 4: Gilt die Vermutung, dass der Filmhersteller ein ausschließliches Nutzungsrecht auf alle Arten hat? Wer sich zur Mitwirkung verpflichtet und am Film ein
    Urheberrecht erwirbt, räumt es im Zweifel ein; Vereinbarungen gehen vor. An benutzten Werken ändert das nichts. Für Verpflichtungen vor dem 1. Oktober 2015 galt eine andere Fassung
    (`offen`).
    @key 10001848/p38/abs1/satz1
    @key 10001848/p38/abs1/satz3
    @key 10001848/p38/abs1/satz4
    @nicht-modelliert p38/abs1/satz2: Trotz einer Vorausverfügung an Dritte bleibt die Einräumung an den Filmhersteller möglich; eine Befugnis ohne eigenes Merkmal. -/
def herstellerRechtImZweifel (verpflichtungstag : Datum) (verpflichtetZurMitwirkung erwirbtUrheberrecht abweichendVereinbart : Wertung) (w : Werk) : Anspruchsfolge :=
  if w = .benutztesWerk then .nichtAusDieser
  else if (Datum.mk 2015 10 1).toTag ≤ verpflichtungstag.toTag then
    folgtWenn (und verpflichtetZurMitwirkung (und erwirbtUrheberrecht (nicht abweichendVereinbart)))
  else .offen

theorem urhg_filmvermutung_beispiele :
    herstellerRechtImZweifel ⟨2027, 1, 1⟩ ja ja nein .filmwerk = .besteht ∧ herstellerRechtImZweifel ⟨2027, 1, 1⟩ ja ja ja .filmwerk = .nichtAusDieser ∧
    herstellerRechtImZweifel ⟨2027, 1, 1⟩ nein ja nein .filmwerk = .nichtAusDieser ∧ herstellerRechtImZweifel ⟨2027, 1, 1⟩ ja nein nein .filmwerk = .nichtAusDieser ∧
    herstellerRechtImZweifel ⟨2027, 1, 1⟩ ja ja nein .standbild = .besteht ∧ herstellerRechtImZweifel ⟨2027, 1, 1⟩ ja ja nein .benutztesWerk = .nichtAusDieser ∧
    herstellerRechtImZweifel ⟨2015, 10, 1⟩ ja ja nein .filmwerk = .besteht ∧ herstellerRechtImZweifel ⟨2015, 9, 30⟩ ja ja nein .filmwerk = .offen ∧
    herstellerRechtImZweifel ⟨2027, 1, 1⟩ offen ja nein .filmwerk = .offen := by decide

/-- § 38 Abs 1 Satz 5: Wie teilen sich Hersteller und Filmurheber die gesetzlichen Vergütungsansprüche? Je zur Hälfte, soweit sie nicht unverzichtbar sind (dann gilt die Regel nicht).
    @key 10001848/p38/abs1/satz5 -/
def haelfteProzent (unverzichtbar : Wertung) : Option Nat :=
  match unverzichtbar with
  | .nein => some 50
  | _ => none

/-- § 38 Abs 1a Satz 1 und 2: Anteil des Urhebers am Entgelt für die Kabelweitersendung in Cent; ein Drittel, wenn mit dem Filmhersteller nichts anderes vereinbart ist (dann `vereinbart` in
    Prozent). `entgeltFilmrecht` ist bei einem Pauschalentgelt nur der Teil, der auf das Werknutzungsrecht am Filmwerk entfällt. Abgerundet auf ganze Cent.
    @key 10001848/p38/abs1a/satz1
    @key 10001848/p38/abs1a/satz2 -/
def kabelanteil (entgeltFilmrechtCent : Nat) (vereinbartProzent : Option Nat) : Nat :=
  match vereinbartProzent with
  | some p => entgeltFilmrechtCent * p / 100
  | none => entgeltFilmrechtCent / 3

/-- § 38 Abs 1a Satz 3: Kann der Urheber den Anspruch unmittelbar beim Zahlungspflichtigen geltend machen? Wenn er diesem nachweist, dass er anerkannt oder gerichtlich festgestellt ist.
    @key 10001848/p38/abs1a/satz3
    @nicht-modelliert p38/abs1a/satz4: Nur Verwertungsgesellschaften können den Anspruch geltend machen; Zuständigkeit, die im Anspruch selbst nichts ändert. -/
def unmittelbarGeltendmachbar (anerkanntOderFestgestellt nachgewiesen : Wertung) : Wertung := und anerkanntOderFestgestellt nachgewiesen

/-- § 38 Abs 2: Darf jemand das Filmwerk, den Titel oder die Herstellerbezeichnung ändern? Mit Einwilligung des Filmherstellers oder, soweit § 21 Abs 1 (entsprechend) es zulässt (§ 39 Abs 3
    verlangt daneben die Urheber).
    @key 10001848/p38/abs2 -/
def aenderungGegenueberHerstellerZulaessig (einwilligungHersteller nach21Abs1Zulaessig : Wertung) : Wertung := oder einwilligungHersteller nach21Abs1Zulaessig

/-- § 38 Abs 3: Wird vermutet, dass die bezeichnete Person Filmherstellerin ist? Wenn sie auf den Vervielfältigungsstücken in der üblichen Weise bezeichnet wird, oder bei Aufführung oder
    Sendung, sofern nicht die Angabe auf den Stücken für jemand anderen spricht. Bis zum Beweis des Gegenteils.
    @key 10001848/p38/abs3/satz1
    @key 10001848/p38/abs3/satz2 -/
def vermutetHersteller (aufStueckBezeichnet beiAuffuehrungOderSendungBezeichnet stueckNenntAnderen gegenteilBewiesen : Wertung) : Wertung :=
  und (oder aufStueckBezeichnet (und beiAuffuehrungOderSendungBezeichnet (nicht stueckNenntAnderen))) (nicht gegenteilBewiesen)

theorem urhg_filmverguetung_beispiele :
    haelfteProzent nein = some 50 ∧ haelfteProzent ja = none ∧ haelfteProzent offen = none ∧ kabelanteil 900 none = 300 ∧ kabelanteil 1000 none = 333 ∧ kabelanteil 900 (some 50) = 450 ∧
    unmittelbarGeltendmachbar ja ja = ja ∧ unmittelbarGeltendmachbar ja nein = nein ∧ unmittelbarGeltendmachbar nein ja = nein ∧
    aenderungGegenueberHerstellerZulaessig ja nein = ja ∧ aenderungGegenueberHerstellerZulaessig nein ja = ja ∧ aenderungGegenueberHerstellerZulaessig nein nein = nein ∧
    vermutetHersteller ja nein ja nein = ja ∧ vermutetHersteller nein ja nein nein = ja ∧ vermutetHersteller nein ja ja nein = nein ∧ vermutetHersteller nein nein nein nein = nein ∧
    vermutetHersteller ja nein nein ja = nein := by decide

/-! ## Nennung und Mitwirkungsrechte der Urheber (§ 39) -/

/-- § 39 Abs 1 und 2: Kann jemand verlangen, als Urheber des Films genannt zu werden (auf dem Film, in Ankündigungen, auch von Aufführungen und Sendungen)? Bei gewerbsmäßig hergestellten
    Filmen, wenn seine Mitwirkung die Gesamtgestaltung zur eigentümlichen Schöpfung macht. Die heutige Fassung gilt für Filme, mit deren Aufnahme nach dem 31. Dezember 1995 begonnen wurde;
    für ältere ist das offen.
    @key 10001848/p39/abs1
    @key 10001848/p39/abs2 -/
def nennungVerlangbar (aufnahmebeginn : Datum) (gewerbsmaessigesFilmwerk praegtGesamtgestaltung : Wertung) : Anspruchsfolge :=
  if (Datum.mk 1996 1 1).toTag ≤ aufnahmebeginn.toTag then folgtWenn (und gewerbsmaessigesFilmwerk praegtGesamtgestaltung) else .offen

/-- § 39 Abs 3: Braucht eine Änderung des Filmwerks, Titels oder der Urheberbezeichnung die Einwilligung der genannten Urheber? Ja, wenn sie nach § 21 nur mit Einwilligung zulässig ist.
    @key 10001848/p39/abs3 -/
def einwilligungGenannteNoetig (nach21NurMitEinwilligung inUrheberbezeichnungGenannt : Wertung) : Wertung := und nach21NurMitEinwilligung inUrheberbezeichnungGenannt

/-- § 39 Abs 4: Braucht die Verwertung einer Bearbeitung oder Übersetzung die Einwilligung der genannten Urheber? Ja; nein für das, was nach redlichem Gebrauch zur normalen Verwertung nötig
    ist (auch Fertigstellen) und die geistigen Interessen nicht beeinträchtigt, soweit nichts anderes vereinbart ist. Die Einwilligung des Filmherstellers kommt stets dazu.
    @key 10001848/p39/abs4/satz1
    @key 10001848/p39/abs4/satz2
    @nicht-modelliert p39/abs4/satz3: Nur der Aufhebungsvermerk zu Abs 5. -/
def urheberEinwilligungFuerBearbeitung (genannt normaleVerwertungErforderlich interessenBeeintraechtigt anderesVereinbart : Wertung) : Wertung :=
  und genannt (nicht (und normaleVerwertungErforderlich (und (nicht interessenBeeintraechtigt) (nicht anderesVereinbart))))

theorem urhg_filmurheber_beispiele :
    nennungVerlangbar ⟨2027, 1, 1⟩ ja ja = .besteht ∧ nennungVerlangbar ⟨2027, 1, 1⟩ ja nein = .nichtAusDieser ∧ nennungVerlangbar ⟨2027, 1, 1⟩ nein ja = .nichtAusDieser ∧
    nennungVerlangbar ⟨1996, 1, 1⟩ ja ja = .besteht ∧ nennungVerlangbar ⟨1995, 12, 31⟩ ja ja = .offen ∧
    einwilligungGenannteNoetig ja ja = ja ∧ einwilligungGenannteNoetig ja nein = nein ∧ einwilligungGenannteNoetig nein ja = nein ∧
    urheberEinwilligungFuerBearbeitung ja ja nein nein = nein ∧ urheberEinwilligungFuerBearbeitung ja nein nein nein = ja ∧ urheberEinwilligungFuerBearbeitung ja ja ja nein = ja ∧
    urheberEinwilligungFuerBearbeitung ja ja nein ja = ja ∧ urheberEinwilligungFuerBearbeitung nein nein nein nein = nein := by decide

/-! ## Verwertungs- und Werknutzungsrechte (§ 40) -/

/-- § 40 Abs 1: Gilt der Erwerber der Verwertungsrechte fortan als Filmhersteller? Wenn ihm die Rechte übertragen wurden und auch das Recht, sich als Hersteller zu bezeichnen.
    Vererblichkeit, Veräußerlichkeit und volle Exekutionsfähigkeit stehen im ersten Satz (`UrhG.Lizenzen.exekutionGesperrt`).
    @key 10001848/p40/abs1/satz2
    @key 10001848/p40/abs1/satz3 -/
def giltAlsHersteller (rechteUebertragen bezeichnungsrechtEingeraeumt : Wertung) : Wertung := und rechteUebertragen bezeichnungsrechtEingeraeumt

/-- § 40 Abs 2: Darf ein Werknutzungsrecht an einem gewerbsmäßig hergestellten Filmwerk ohne Einwilligung des Herstellers weitergegeben werden? Ja, wenn mit ihm nichts anderes vereinbart ist.
    @key 10001848/p40/abs2 -/
def filmRechtOhneEinwilligung (anderesVereinbart : Wertung) : Wertung := nicht anderesVereinbart

/-- § 40 Abs 3: Gelten §§ 29 und 31a für Bewilligungen oder Werknutzungsrechte an gewerbsmäßig hergestellten Filmen? Nein; die Funktionen dort nehmen den Film als Eingabe.
    @key 10001848/p40/abs3 -/
def ausschlussFuerFilm (gewerbsmaessigesFilmwerk : Wertung) : Anspruchsfolge := ausgeschlossenWenn gewerbsmaessigesFilmwerk

theorem urhg_filmrechte_beispiele :
    giltAlsHersteller ja ja = ja ∧ giltAlsHersteller ja nein = nein ∧ giltAlsHersteller nein ja = nein ∧ filmRechtOhneEinwilligung nein = ja ∧ filmRechtOhneEinwilligung ja = nein ∧
    ausschlussFuerFilm ja = .ausgeschlossen ∧ ausschlussFuerFilm nein = .nichtAusDieser := by decide

end AustrianLawLean.UrhG.Filmwerke
