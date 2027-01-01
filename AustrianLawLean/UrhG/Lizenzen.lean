import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.UrhG.Wiedergabe

/-!
# Urheberrecht: Bewilligung, Werknutzungsrecht, Zweckübertragung, Plattformen, Exekution (§§ 24, 24a, 24b, 24c, 25 UrhG)

Fassung: RIS, Urheberrechtsgesetz (Gesetzesnummer `10001848`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 24 (`NOR40041612`), § 24a (`NOR40241397`), § 24b (`NOR40241398`), § 24c (`NOR40241399`), § 25 (`NOR12024426`).

Zitate:
* **§ 24 UrhG:**
  * § 24 Abs 1 Satz 1: „Der Urheber kann anderen gestatten, das Werk auf einzelne oder alle nach den §§ 14 bis 18a dem Urheber vorbehaltenen Verwertungsarten zu benutzen (Werknutzungsbewilligung).“
  * § 24 Abs 1 Satz 2: „Auch kann er einem anderen das ausschließliche Recht dazu einräumen (Werknutzungsrecht).“
  * § 24 Abs 2: „Eine Werknutzungsbewilligung, die vor Einräumung oder Übertragung eines Werknutzungsrechts erteilt worden ist, bleibt gegenüber dem Werknutzungsberechtigten wirksam, wenn mit dem Inhaber der Werknutzungsbewilligung nichts anderes vereinbart ist.“
* **§ 24a UrhG:**
  * § 24a Satz 1: „Wurde dem Anbieter einer großen Online-Plattform eine Werknutzungsbewilligung für die Sendung oder die öffentliche Zurverfügungstellung nach § 18c erteilt oder dazu ein Werknutzungsrecht eingeräumt oder übertragen, so ist es auch den Nutzern dieses Dienstes gestattet, über die Online-Plattform die betroffenen Werke im Umfang der erteilten Erlaubnis zu senden oder der Öffentlichkeit zur Verfügung zu stellen, sofern nicht diese Nutzer auf der Grundlage einer gewerblichen Tätigkeit handeln oder mit ihrer Tätigkeit erhebliche Einnahmen erzielen.“
  * § 24a Satz 2: „Eine dem Nutzer erteilte Erlaubnis berechtigt auch den Anbieter des Dienstes zur erlaubten Nutzung.“
* **§ 24b UrhG:**
  * § 24b Satz 1: „Kommt ein Vertrag über die Bewilligung der Zugänglichmachung audiovisueller Werke über Videoabrufdienste nicht zustande, so kann jeder der Beteiligten beim Schlichtungsausschuss (§ 82 VerwGesG 2016, BGBl. I Nr. 27/2016) Vertragshilfe beantragen.“
  * § 24b Satz 2: „Der Schlichtungsausschuss kann den Parteien Vorschläge unterbreiten.“
* **§ 24c UrhG:**
  * § 24c Abs 1 Satz 1: „Sind in einer Werknutzungsbewilligung oder bei der Einräumung eines Werknutzungsrechts die Verwertungsarten nicht ausdrücklich einzeln bezeichnet, so bestimmt sich nach dem von beiden Vertragspartnern zugrunde gelegten Vertragszweck, auf welche Verwertungsarten sie sich erstreckt.“
  * § 24c Abs 1 Satz 2: „Entsprechendes gilt für die Frage, ob eine Werknutzungsbewilligung erteilt oder ein Werknutzungsrecht eingeräumt wurde, wie weit die Erlaubnis und das eingeräumte Recht reichen und welchen Einschränkungen sie unterliegen.“
  * § 24c Abs 1 Satz 3: „Der Zweckübertragungsgrundsatz kommt bei Werken, die im Rahmen eines arbeitsrechtlichen Verhältnisses geschaffen wurden, sowie bei Werken, die im Verhältnis zum Gesamtwerk einen nachrangigen Beitrag darstellen, nicht zur Anwendung.“
  * § 24c Abs 2 Satz 1: „Ein Vertrag, durch den der Urheber für eine bei dessen Abschluss unbekannte Verwertungsart eine Werknutzungsbewilligung erteilt oder ein Werknutzungsrecht einräumt, bedarf der Schriftform.“
  * § 24c Abs 2 Satz 2: „Der Urheber kann diese Werknutzungsbewilligung oder dieses Werknutzungsrecht widerrufen.“
  * § 24c Abs 2 Satz 3: „Das Widerrufsrecht erlischt nach Ablauf von drei Monaten, nachdem der Vertragspartner die Mitteilung über die beabsichtigte Aufnahme der neuen Art der Verwertung an den Urheber unter der ihm zuletzt bekannten Anschrift abgesendet hat.“
  * § 24c Abs 2 Satz 4: „Auf das Widerrufsrecht kann im Voraus nicht verzichtet werden.“
  * § 24c Abs 3 Satz 1: „An einem Filmwerk oder an einem zur Herstellung eines Filmwerks benutzten Werk steht das Widerrufsrecht nicht zu.“
  * § 24c Abs 3 Satz 2: „Das Widerrufsrecht besteht weiters nicht, wenn der Urheber einen lediglich nachrangigen Beitrag zu einem Werk, einem Produkt oder einer Dienstleistung erbracht hat, bei Werken, die im Rahmen eines arbeitsrechtlichen Verhältnisses geschaffen wurden, sowie wenn gesondert eine zusätzliche angemessene Vergütung für die unbekannte Verwertungsart vereinbart wurde.“
* **§ 25 UrhG:**
  * § 25 Abs 1: „Verwertungsrechte sind der Exekution wegen Geldforderungen entzogen.“
  * § 25 Abs 2: „Die wegen einer Geldforderung auf ein Werkstück geführte Exekution ist unzulässig, wenn durch dessen Verkauf das Verbreitungsrecht des Urhebers oder eines Werknutzungsberechtigten verletzt würde.“
  * § 25 Abs 3: „Absatz 2 gilt nicht für Werkstücke, die zur Zeit der Pfändung von dem zu ihrer Verbreitung Berechtigten oder mit seiner Einwilligung verpfändet sind.“
  * § 25 Abs 4: „Bei Werken der bildenden Künste wird durch das Verbreitungsrecht die Exekution auf Werkstücke nicht gehindert, die von dem zur Verbreitung Berechtigten zum Verkauf bereitgestellt sind.“
  * § 25 Abs 5: „Mittel, die ausschließlich zur Vervielfältigung eines Werkes bestimmt sind (wie Formen, Platten, Steine, Holzstöcke, Filmstreifen u. dgl.) und einem dazu Berechtigten gehören, dürfen wegen einer Geldforderung nur gleich einem Zugehör des Vervielfältigungsrechtes mit diesem in Exekution gezogen werden.“
  * § 25 Abs 6: „Dasselbe gilt entsprechend für Mittel, die ausschließlich zur Aufführung eines Filmwerkes bestimmt sind (Filmstreifen u. dgl.) und einem dazu Berechtigten gehören.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

`ris.py judikatur` am 29. Dezember 2026 und 1. Jänner 2027: § 24 (30 Treffer, davon 10 als Rechtssatz gelesen), § 25 (3), §§ 24a bis 24c keine. Volltext: OGH 4 Ob 105/94 (»Anpfiff«).

* **RS0106668**: Werknutzungsrecht und Bewilligung können auch schlüssig erteilt werden.
* **RS0077654** (4 Ob 105/94): Wer beauftragt, darf das Werk zu dem Zweck verwenden; ist der Auftrag nur bei Alleinberechtigung sinnvoll, ist ein Werknutzungsrecht mitvereinbart.
* **RS0077666**: Die Befugnisse reichen im Zweifel nicht weiter, als es der praktische Zweck verlangt (Zweckübertragung, vor § 24c).
* **RS0119005**: Nutzung im Internet ist dem Urheber vorbehalten. **RS0124599** (4 Ob 242/08d): Entstandene Geldansprüche sind von den Verwertungsrechten verschieden.

## Zweifelsregeln

Wo eine Regel »im Zweifel« entscheidet oder einen Vorbehalt der Abrede kennt, gilt in diesem Paket: Was ausdrücklich vereinbart oder einzeln bezeichnet ist, gilt. `offen` bei einer Abrede heißt
unbekannt, nicht »nicht vereinbart«; die Zweifelsregel greift erst, wenn feststeht, dass es keine Abrede gibt. Ein Ergebnis steht bei unbekannter Abrede nur fest, wenn es so und so herauskommt.

## Zeitliche Geltung

§§ 24a bis 24c gelten seit 1. Jänner 2022; § 24c nur für Verträge, die danach geschlossen wurden (§ 116 Abs 16 Satz 1). Vorher sagen die Funktionen zur Plattform `offen`, zum Widerruf `nichtAusDieser`.

## Spannungen

* **Art: Höchstgericht.** RS0077662 spricht davon, dass die Übertragung des »Eigentums« am Werk in der Regel die umfassendste Rechtseinräumung meint; § 33 Abs 2 (Werkstück) sagt im Zweifel das Gegenteil. Das
  eine betrifft die Rechte, das andere das Stück.

## Annahmen

* Soweit eine Funktion es nicht als Eingabe führt: Es geht um ein geschütztes Werk (§ 1) oder ein Programm bzw. Datenbankwerk, der Schutz läuft und keine Einwilligung oder freie
  Werknutzung regelt den Fall anders. Vertragliche Abreden, die das Gesetz zulässt, gehen vor, wo eine Eingabe sie nennt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 24, 24c, 25 UrhG, OGH RS0077654, RS0077666 | `urhg_auftrag_beispiele`, `urhg_widerruf_beispiele`, `urhg_exekution_beispiele`

namespace AustrianLawLean.UrhG.Lizenzen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ja nein offen)
open AustrianLawLean.MarkSchG.Ansprueche (Anspruchsfolge folgtWenn ausgeschlossenWenn)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- Am 1. Jänner 2022 sind die §§ 24a, 24b und 24c in Kraft getreten (§ 116 Abs 13 und 16).
    * @key 10001848/p116/abs13/satz1
    * @key 10001848/p116/abs16/satz1 -/
def ab2022 (tag : Datum) : Bool := decide ((Datum.mk 2022 1 1).toTag ≤ tag.toTag)

/-! ## Bewilligung und Werknutzungsrecht (§ 24 Abs 2, RS0077654) -/

/-- § 24 Abs 2: Bleibt eine Bewilligung, die **vor** dem Werknutzungsrecht eines anderen erteilt wurde, gegenüber diesem wirksam? Ja, wenn mit dem Inhaber der Bewilligung nichts anderes
    vereinbart ist. Eine erst danach erteilte Bewilligung regelt die Norm nicht (`offen`).
    @nicht-modelliert p24/abs1/satz1: Begriffsbestimmung der Werknutzungsbewilligung; ihre Folgen rechnen die Regeln zu §§ 26 ff.
    @nicht-modelliert p24/abs1/satz2: Begriffsbestimmung des Werknutzungsrechts als ausschließliches Recht.
    @key 10001848/p24/abs2 -/
def bewilligungBleibt (vorDemWerknutzungsrechtErteilt anderesVereinbart : Wertung) : Wertung :=
  match vorDemWerknutzungsrechtErteilt with
  | .ja => nicht anderesVereinbart
  | _ => offen

theorem urhg_fruehere_bewilligung_bleibt : bewilligungBleibt ja nein = ja ∧ bewilligungBleibt ja ja = nein ∧ bewilligungBleibt ja offen = offen ∧
    bewilligungBleibt nein nein = offen ∧ bewilligungBleibt offen nein = offen := by decide

/-- Was ein Auftrag allein trägt. -/
inductive Auftragsfolge where
  /-- Ein ausschließliches Werknutzungsrecht ist mitgemeint (RS0077654). -/
  | alleinrecht
  /-- Jedenfalls die Nutzung zu dem Zweck, für den das Werk bestellt wurde (RS0077654). -/
  | nutzungZumZweck
  /-- Aus dem Auftrag folgt diese Nutzung nicht. -/
  | nichtAusDemAuftrag
  | offen
  deriving DecidableEq, Repr

/-- RS0077654 (4 Ob 105/94): Wer ein Werk bestellt, darf es jedenfalls zu dem Zweck verwenden, zu dem es bestellt wurde. Ist der Auftrag nur sinnvoll, wenn allein der Auftraggeber
    das Ergebnis verwenden darf, ist ein Werknutzungsrecht mitgemeint. Für Verwendungen außerhalb des Zwecks gibt der Auftrag allein nichts. -/
def rechtAusAuftrag (verwendungImAuftragszweck auftragNurMitAlleinrechtSinnvoll : Wertung) : Auftragsfolge :=
  match verwendungImAuftragszweck, auftragNurMitAlleinrechtSinnvoll with
  | .ja, .ja => .alleinrecht
  | .ja, .nein => .nutzungZumZweck
  | .ja, .offen => .nutzungZumZweck
  | .nein, _ => .nichtAusDemAuftrag
  | .offen, _ => .offen

theorem urhg_auftrag_beispiele :
    rechtAusAuftrag ja ja = .alleinrecht ∧ rechtAusAuftrag ja nein = .nutzungZumZweck ∧ rechtAusAuftrag ja offen = .nutzungZumZweck ∧ rechtAusAuftrag nein ja = .nichtAusDemAuftrag ∧
    rechtAusAuftrag offen ja = .offen := by decide

/-! ## Zweckübertragung und unbekannte Verwertungsarten (§ 24c) -/

/-- § 24c Abs 1: Umfasst die Rechtseinräumung die Verwertungsart? Ja, wenn sie einzeln ausdrücklich bezeichnet ist. Sonst entscheidet der von beiden zugrunde gelegte Vertragszweck,
    für ältere Verträge ebenso nach RS0077666 (im Zweifel nicht weiter als der Zweck). Bei Werken aus einem Arbeitsverhältnis und bei nachrangigen Beiträgen gilt der Grundsatz bei
    Verträgen ab 2022 nicht (`offen`).
    @key 10001848/p24c/abs1/satz1
    @key 10001848/p24c/abs1/satz2
    @key 10001848/p24c/abs1/satz3 -/
def umfasst (vertragstag : Datum) (einzelnBezeichnet vomVertragszweckErfasst arbeitsverhaeltnis nachrangigerBeitrag : Wertung) : Wertung :=
  match einzelnBezeichnet with
  | .ja => ja
  | .nein =>
    if ab2022 vertragstag then
      match oder arbeitsverhaeltnis nachrangigerBeitrag with
      | .nein => vomVertragszweckErfasst
      | _ => offen
    else vomVertragszweckErfasst
  | .offen =>
    let ohneBezeichnung : Wertung :=
      if ab2022 vertragstag then
        match oder arbeitsverhaeltnis nachrangigerBeitrag with
        | .nein => vomVertragszweckErfasst
        | _ => offen
      else vomVertragszweckErfasst
    if ohneBezeichnung = ja then ja else offen

theorem urhg_zweckuebertragung_beispiele :
    umfasst ⟨2027, 1, 1⟩ ja nein ja ja = ja ∧ umfasst ⟨2027, 1, 1⟩ nein nein nein nein = nein ∧ umfasst ⟨2027, 1, 1⟩ nein ja nein nein = ja ∧
    umfasst ⟨2027, 1, 1⟩ nein nein ja nein = offen ∧ umfasst ⟨2027, 1, 1⟩ nein nein nein ja = offen ∧ umfasst ⟨2022, 1, 1⟩ nein nein ja nein = offen ∧
    umfasst ⟨2021, 12, 31⟩ nein nein ja nein = nein ∧ umfasst ⟨2027, 1, 1⟩ offen ja nein nein = ja ∧ umfasst ⟨2027, 1, 1⟩ offen ja ja nein = offen ∧ umfasst ⟨2027, 1, 1⟩ offen nein nein nein = offen := by decide

/-- § 24c Abs 2 Satz 1: Eine Rechtseinräumung für eine beim Abschluss unbekannte Verwertungsart ohne Schriftform ist (insoweit) unwirksam; die Schriftform allein macht sie nicht wirksam.
    Gilt für Verträge ab 2022.
    @key 10001848/p24c/abs2/satz1 -/
def formmangel (vertragstag : Datum) (verwertungsartUnbekannt schriftlich : Wertung) : Anspruchsfolge :=
  if ab2022 vertragstag then ausgeschlossenWenn (und verwertungsartUnbekannt (nicht schriftlich)) else .nichtAusDieser

theorem urhg_form_beispiele_unbekannt :
    formmangel ⟨2027, 1, 1⟩ ja nein = .ausgeschlossen ∧ formmangel ⟨2027, 1, 1⟩ ja ja = .nichtAusDieser ∧ formmangel ⟨2027, 1, 1⟩ nein nein = .nichtAusDieser ∧
    formmangel ⟨2027, 1, 1⟩ offen nein = .offen ∧ formmangel ⟨2021, 12, 31⟩ ja nein = .nichtAusDieser := by decide

/-- Die Gründe des § 24c Abs 3, aus denen kein Widerrufsrecht besteht. -/
structure Ausnahmen where
  filmwerkOderDafuerBenutzt : Wertung
  nachrangigerBeitrag : Wertung
  arbeitsverhaeltnis : Wertung
  gesonderteZusatzverguetung : Wertung
  deriving DecidableEq, Repr

def Ausnahmen.eine (a : Ausnahmen) : Wertung := oder a.filmwerkOderDafuerBenutzt (oder a.nachrangigerBeitrag (oder a.arbeitsverhaeltnis a.gesonderteZusatzverguetung))

/-- § 24c Abs 2 Satz 2 bis 4 und Abs 3: Darf der Urheber die Einräumung für die unbekannte Verwertungsart noch widerrufen? `mitteilungAbgesendet`: Tag, an dem der Partner die Mitteilung
    über die beabsichtigte neue Verwertung an die letzte bekannte Anschrift abgeschickt hat (`none`: noch nicht). Das Recht erlischt drei Monate danach. Ein Verzicht im Voraus ändert
    nichts. Nur für Verträge ab 2022; für die Lieferung am Wochenende beide Lesarten.
    @key 10001848/p24c/abs2/satz2
    @key 10001848/p24c/abs2/satz3
    @key 10001848/p24c/abs2/satz4
    @key 10001848/p24c/abs3/satz1
    @key 10001848/p24c/abs3/satz2 -/
def widerruf (vertragstag : Datum) (verwertungsartUnbekannt : Wertung) (a : Ausnahmen) (mitteilungAbgesendet : Option Datum) (widerrufstag : Datum)
    (_imVorausVerzichtet : Wertung) : Anspruchsfolge :=
  if ab2022 vertragstag then
    match verwertungsartUnbekannt, a.eine with
    | .nein, _ => .nichtAusDieser
    | _, .ja => .ausgeschlossen
    | u, x =>
      let nochOffen := match mitteilungAbgesendet with
        | none => ja
        | some m => rechtzeitigMitOderOhneVerschiebung (m.plusMonate 3) widerrufstag
      match und u (und (nicht x) nochOffen) with
      | .ja => .besteht
      | .nein => .ausgeschlossen
      | .offen => .offen
  else .nichtAusDieser

def keine : Ausnahmen := ⟨nein, nein, nein, nein⟩

/-- Ein Vorausverzicht ändert nichts am Ergebnis. -/
theorem urhg_widerruf_verzicht_unbeachtlich (v : Datum) (u : Wertung) (a : Ausnahmen) (m : Option Datum) (t : Datum) (x y : Wertung) :
    widerruf v u a m t x = widerruf v u a m t y := rfl

/-- **Drei Monate:** Mitteilung am 10. März 2027 abgeschickt, letzter Tag ist Donnerstag, der 10. Juni 2027. -/
theorem urhg_widerruf_beispiele :
    widerruf ⟨2027, 1, 1⟩ ja keine none ⟨2030, 1, 1⟩ nein = .besteht ∧
    widerruf ⟨2027, 1, 1⟩ ja keine (some ⟨2027, 3, 10⟩) ⟨2027, 6, 10⟩ nein = .besteht ∧
    widerruf ⟨2027, 1, 1⟩ ja keine (some ⟨2027, 3, 10⟩) ⟨2027, 6, 11⟩ nein = .ausgeschlossen ∧
    widerruf ⟨2027, 1, 1⟩ nein keine none ⟨2027, 2, 1⟩ nein = .nichtAusDieser ∧
    widerruf ⟨2027, 1, 1⟩ offen keine none ⟨2027, 2, 1⟩ nein = .offen ∧
    widerruf ⟨2027, 1, 1⟩ ja ⟨ja, nein, nein, nein⟩ none ⟨2027, 2, 1⟩ nein = .ausgeschlossen ∧
    widerruf ⟨2027, 1, 1⟩ ja ⟨nein, ja, nein, nein⟩ none ⟨2027, 2, 1⟩ nein = .ausgeschlossen ∧
    widerruf ⟨2027, 1, 1⟩ ja ⟨nein, nein, ja, nein⟩ none ⟨2027, 2, 1⟩ nein = .ausgeschlossen ∧
    widerruf ⟨2027, 1, 1⟩ ja ⟨nein, nein, nein, ja⟩ none ⟨2027, 2, 1⟩ nein = .ausgeschlossen ∧
    widerruf ⟨2027, 1, 1⟩ ja ⟨offen, nein, nein, nein⟩ none ⟨2027, 2, 1⟩ nein = .offen ∧
    widerruf ⟨2021, 12, 31⟩ ja keine none ⟨2027, 2, 1⟩ nein = .nichtAusDieser := by decide

/-! ## Große Online-Plattformen und Videoabruf (§§ 24a, 24b) -/

/-- § 24a Satz 1: Deckt die Erlaubnis des Plattformanbieters auch den Nutzer? Ja, wenn es eine große Online-Plattform ist (`UrhG.Wiedergabe.grossePlattform`), der Anbieter die
    Erlaubnis oder das Werknutzungsrecht für Sendung oder Zurverfügungstellung nach § 18c hat, die Handlung in deren Umfang bleibt, und der Nutzer weder gewerblich handelt noch
    erhebliche Einnahmen erzielt. Für Urheber von Computerprogrammen gilt § 24a nicht (§ 37g). Sonst sagt die Regel nichts.
    @key 10001848/p24a/t1/satz1 -/
def nutzerGedeckt (tag : Datum) (grossePlattform anbieterErlaubnis imUmfang gewerblich erheblicheEinnahmen computerprogramm : Wertung) : Anspruchsfolge :=
  if ab2022 tag then
    folgtWenn (und grossePlattform (und anbieterErlaubnis (und imUmfang (und (nicht gewerblich) (und (nicht erheblicheEinnahmen) (nicht computerprogramm))))))
  else .offen

/-- § 24a Satz 2: Die Erlaubnis, die ein Nutzer hat, berechtigt auch den Anbieter des Dienstes zur erlaubten Nutzung.
    @key 10001848/p24a/t1/satz2 -/
def anbieterGedeckt (tag : Datum) (grossePlattform nutzerErlaubnis computerprogramm : Wertung) : Anspruchsfolge :=
  if ab2022 tag then folgtWenn (und grossePlattform (und nutzerErlaubnis (nicht computerprogramm))) else .offen

theorem urhg_plattformerlaubnis_beispiele :
    nutzerGedeckt ⟨2027, 1, 1⟩ ja ja ja nein nein nein = .besteht ∧ nutzerGedeckt ⟨2027, 1, 1⟩ ja ja ja ja nein nein = .nichtAusDieser ∧
    nutzerGedeckt ⟨2027, 1, 1⟩ ja ja ja nein ja nein = .nichtAusDieser ∧ nutzerGedeckt ⟨2027, 1, 1⟩ nein ja ja nein nein nein = .nichtAusDieser ∧
    nutzerGedeckt ⟨2027, 1, 1⟩ ja nein ja nein nein nein = .nichtAusDieser ∧ nutzerGedeckt ⟨2027, 1, 1⟩ ja ja nein nein nein nein = .nichtAusDieser ∧
    nutzerGedeckt ⟨2027, 1, 1⟩ ja ja ja nein nein ja = .nichtAusDieser ∧ nutzerGedeckt ⟨2027, 1, 1⟩ ja ja ja offen nein nein = .offen ∧
    nutzerGedeckt ⟨2021, 12, 31⟩ ja ja ja nein nein nein = .offen ∧
    anbieterGedeckt ⟨2027, 1, 1⟩ ja ja nein = .besteht ∧ anbieterGedeckt ⟨2027, 1, 1⟩ ja nein nein = .nichtAusDieser ∧ anbieterGedeckt ⟨2027, 1, 1⟩ nein ja nein = .nichtAusDieser ∧
    anbieterGedeckt ⟨2027, 1, 1⟩ ja ja ja = .nichtAusDieser ∧ anbieterGedeckt ⟨2021, 12, 31⟩ ja ja nein = .offen := by decide

/-- § 24b: Kann ein Beteiligter beim Schlichtungsausschuss Vertragshilfe beantragen? Ja, wenn ein Vertrag über die Bewilligung der Zugänglichmachung audiovisueller Werke über
    Videoabrufdienste nicht zustande kommt.
    @key 10001848/p24b/t1/satz1
    @nicht-modelliert p24b/t1/satz2: Der Ausschuss kann Vorschläge machen; das ist eine Befugnis ohne eigenes Tatbestandsmerkmal. -/
def vertragshilfe (tag : Datum) (audiovisuell videoabrufdienst zustandeGekommen : Wertung) : Anspruchsfolge :=
  if ab2022 tag then folgtWenn (und audiovisuell (und videoabrufdienst (nicht zustandeGekommen))) else .offen

theorem urhg_vertragshilfe_beispiele :
    vertragshilfe ⟨2027, 1, 1⟩ ja ja nein = .besteht ∧ vertragshilfe ⟨2027, 1, 1⟩ ja ja ja = .nichtAusDieser ∧ vertragshilfe ⟨2027, 1, 1⟩ nein ja nein = .nichtAusDieser ∧
    vertragshilfe ⟨2027, 1, 1⟩ ja nein nein = .nichtAusDieser ∧ vertragshilfe ⟨2021, 12, 31⟩ ja ja nein = .offen := by decide

/-! ## Exekution (§ 25; §§ 40 Abs 1) -/

/-- Worauf die Exekution wegen einer Geldforderung gerichtet ist. -/
inductive Gegenstand where
  /-- Ein Verwertungsrecht; `filmherstellerRecht`: es steht dem Filmhersteller zu (§ 40 Abs 1). -/
  | verwertungsrecht (filmherstellerRecht : Wertung)
  /-- Ein Werkstück; `verkaufVerletzteVerbreitung`: sein Verkauf würde das Verbreitungsrecht verletzen; `verpfaendetMitEinwilligung` (§ 25 Abs 3); `kunstZumVerkaufBereit`: Werk der
      bildenden Künste, vom Berechtigten zum Verkauf bereitgestellt (§ 25 Abs 4). -/
  | werkstueck (verkaufVerletzteVerbreitung verpfaendetMitEinwilligung kunstZumVerkaufBereit : Wertung)
  /-- Mittel, die ausschließlich zum Vervielfältigen oder (Filmwerk) Aufführen bestimmt sind und einem dazu Berechtigten gehören (§ 25 Abs 5 und 6). -/
  | herstellungsmittel (ausschliesslichBestimmtUndGehoertBerechtigtem zusammenMitDemRecht filmherstellerRecht : Wertung)
  deriving DecidableEq, Repr

/-- § 25 mit § 40 Abs 1 Satz 1: Ist die Exekution wegen einer Geldforderung gesperrt? Verwertungsrechte ja (außer denen des Filmherstellers); Werkstücke, wenn ihr Verkauf das
    Verbreitungsrecht verletzte, außer sie wurden mit Einwilligung verpfändet oder das Kunstwerk steht zum Verkauf bereit; Herstellungsmittel, wenn sie allein, ohne das Recht,
    gepfändet werden sollen. Mit dem Recht zusammen darf man sie pfänden, wenn das Recht selbst pfändbar ist (Filmhersteller); sonst ist das Recht nach Abs 1 entzogen, und Abs 5 erlaubt die
    Pfändung nur »mit diesem« (`offen`). Für andere Gegenstände sagt Abs 5 nichts, Abs 2 kann trotzdem sperren (`offen`). Werknutzungsrechte nennt Abs 1 nicht (Lesart: nur Verwertungsrechte).
    @key 10001848/p25/abs1
    @key 10001848/p25/abs2
    @key 10001848/p25/abs3
    @key 10001848/p25/abs4
    @key 10001848/p25/abs5
    @key 10001848/p25/abs6
    @key 10001848/p40/abs1/satz1 -/
def exekutionGesperrt : Gegenstand → Wertung
  | .verwertungsrecht f => nicht f
  | .werkstueck v p k => und v (nicht (oder p k))
  | .herstellungsmittel b m f =>
    match b with
    | .ja =>
      match m with
      | .nein => ja
      | .ja => if f = ja then nein else offen
      | .offen => offen
    | _ => offen

theorem urhg_exekution_beispiele :
    exekutionGesperrt (.verwertungsrecht nein) = ja ∧ exekutionGesperrt (.verwertungsrecht ja) = nein ∧ exekutionGesperrt (.werkstueck ja nein nein) = ja ∧
    exekutionGesperrt (.werkstueck ja ja nein) = nein ∧ exekutionGesperrt (.werkstueck ja nein ja) = nein ∧ exekutionGesperrt (.werkstueck nein nein nein) = nein ∧
    exekutionGesperrt (.werkstueck offen nein nein) = offen ∧ exekutionGesperrt (.herstellungsmittel ja nein nein) = ja ∧ exekutionGesperrt (.herstellungsmittel ja ja ja) = nein ∧
    exekutionGesperrt (.herstellungsmittel ja ja nein) = offen ∧ exekutionGesperrt (.herstellungsmittel ja offen nein) = offen ∧ exekutionGesperrt (.herstellungsmittel nein nein nein) = offen := by decide

end AustrianLawLean.UrhG.Lizenzen
