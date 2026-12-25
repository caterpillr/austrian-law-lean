import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.ZPO.Prozessfaehigkeit

/-!
# Aktiengesellschaft: Aktienbuch, Übertragung und Vinkulierung von Namensaktien (§§ 61 und 62 AktG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, Aktiengesetz (Gesetzesnummer `10002070`): § 61 (`NOR40162300`) (Geltungsbeginn 1. Oktober 2014), § 62 (`NOR40233220`) (Geltungsbeginn 1. Juli 2021). Gelesene Vorfassungen: § 61 `NOR40130134`, § 62 `NOR40130135`; für sie gibt das Modul keine Antwort.

**Übergang (§ 262 Abs 32):** § 61 Abs 5 gilt für Dividendenansprüche aus Gewinnverwendungsbeschlüssen, die nach dem 30. September 2014 gefasst werden. Für frühere Beschlüsse gibt `dividendeVerfallen61` keine Antwort.

Erklärungen der Begriffe: Das **Aktienbuch** ist das Verzeichnis der Namensaktionäre, das die Gesellschaft führt. Das **Indossament** ist die Übertragung durch schriftlichen Vermerk auf der Urkunde. **Vinkulierung** heißt: Die Übertragung braucht die Zustimmung der Gesellschaft.

Zitate:
* **§ 61 AktG:**
  * § 61 Abs 1 Satz 1: „Alle Aktien, die nach Gesetz oder Satzung Namensaktien sind, sind mit folgenden Angaben in das Aktienbuch der Gesellschaft einzutragen:“
  * § 61 Abs 1 Z 1: „Name (Firma) und für die Zustellung maßgebliche Anschrift des Aktionärs, bei natürlichen Personen das Geburtsdatum, bei juristischen Personen gegebenenfalls das Register und die Nummer, unter der die juristische Person in ihrem Herkunftsstaat geführt wird;“
  * § 61 Abs 1 Z 2: „Stückzahl oder Aktiennummer, bei Nennbetragsaktien der Betrag;“
  * § 61 Abs 1 Z 3: „bei einer nicht börsenotierten Gesellschaft eine vom Aktionär bekanntzugebende, auf diesen lautende Kontoverbindung bei einem Kreditinstitut im Sinn des § 10a Abs. 1, auf das sämtliche Zahlungen zu leisten sind;“
  * § 61 Abs 1 Z 4: „wenn die Aktien einer anderen als der im Aktienbuch eingetragenen Person gehören, die Angaben nach Z 1 und Z 2 auch über diese andere Person, sofern der Aktionär kein Kreditinstitut im Sinn des § 10a Abs. 1 ist.“
  * § 61 Abs 2 Satz 1: „Im Verhältnis zur Gesellschaft gilt als Aktionär nur, wer als solcher im Aktienbuch eingetragen ist.“
  * § 61 Abs 2 Satz 2: „Ein im Aktienbuch eingetragenes Kreditinstitut, dem die Aktien nicht gehören (Abs. 1 Z 4), benötigt zur Ausübung des Stimmrechts eine in Textform erteilte Ermächtigung der Person, der die Aktien gehören.“
  * § 61 Abs 2 Satz 3: „Das Fehlen einer Ermächtigung lässt die Gültigkeit der Stimmabgabe unberührt.“
  * § 61 Abs 3: „Geht die Namensaktie auf einen anderen über, so erfolgen Löschung und Neueintragung im Aktienbuch auf Mitteilung und Nachweis.“
  * § 61 Abs 4 Satz 1: „Wurde jemand nach Ansicht der Gesellschaft zu Unrecht als Aktionär in das Aktienbuch eingetragen, so kann die Gesellschaft die Eintragung nur löschen, wenn sie vorher die Beteiligten von der beabsichtigten Löschung nachweislich benachrichtigt und ihnen eine angemessene Frist zur Erhebung eines Widerspruchs gesetzt hat.“
  * § 61 Abs 4 Satz 2: „Widerspricht ein Beteiligter innerhalb der Frist, so hat die Löschung zu unterbleiben.“
  * § 61 Abs 5: „Dividendenansprüche aus Namensaktien, für die niemand als Aktionär im Aktienbuch eingetragen ist, verfallen mit Ablauf des Geschäftsjahres, in dem der betreffende Gewinnverwendungsbeschluss gefasst wurde.“
* **§ 62 AktG:**
  * § 62 Abs 1 Satz 1: „Namensaktien können durch Indossament übertragen werden.“
  * § 62 Abs 1 Satz 2: „Für die Form des Indossaments, den Rechtsausweis des Inhabers und seine Verpflichtung zur Herausgabe gelten die Art. 12, 13 und 16 des Wechselgesetzes 1955, BGBl. Nr. 49, sinngemäß.“
  * § 62 Abs 1 Satz 3: „Bei der Anmeldung zur Eintragung des Erwerbers in das Aktienbuch ist der Gesellschaft die Aktienurkunde vorzulegen.“
  * § 62 Abs 1 Satz 4: „Die Gesellschaft hat die Ordnungsmäßigkeit der Reihe der Indossamente und der Abtretungserklärungen, nicht aber die Unterschriften zu prüfen.“
  * § 62 Abs 2 Satz 1: „Die Satzung kann die Übertragung von Namensaktien an die Zustimmung der Gesellschaft binden.“
  * § 62 Abs 2 Satz 2: „Die Zustimmung gibt der Vorstand, wenn die Satzung nichts anderes bestimmt.“
  * § 62 Abs 2 Satz 3: „Die Zustimmung darf nur aus wichtigem Grund verweigert werden.“
  * § 62 Abs 3 Satz 1: „Ist nach der Satzung die Zustimmung der Gesellschaft zur Übertragung der Aktien notwendig, so ist, falls die Zustimmung versagt wird, dem Aktionär bei Nachweis der Einzahlung des auf die Einlage eingeforderten Betrags vom Gericht die Übertragung der Aktie zu gestatten, wenn kein wichtiger Grund für die Verweigerung der Zustimmung vorliegt und die Übertragung ohne Schädigung der Gesellschaft, der übrigen Aktionäre und der Gläubiger erfolgen kann.“
  * § 62 Abs 3 Satz 2: „Das Gericht hat vor der Entscheidung den Vorstand zu hören.“
  * § 62 Abs 3 Satz 3: „Ungeachtet der erteilten Zustimmung des Gerichts zur Übertragung kann diese dennoch nicht wirksam stattfinden, wenn die Gesellschaft innerhalb eines Monats nach Rechtskraft der Entscheidung dem Aktionär durch eingeschriebenen Brief mitteilt, daß sie die Übertragung der Aktie zu den gleichen Bedingungen an einen anderen von ihr bezeichneten Erwerber gestatte.“
  * § 62 Abs 3 Satz 4: „(Anm.: Abs. 4 aufgehoben durch Art. 11 Z 2, BGBl. I Nr. 86/2021)“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz: ‚AktG §61‘ (4 Rechtssätze, alle gelesen), ‚AktG §62‘ (10, alle gelesen); ‚Aktienbuch‘ (4 Rechtssätze, 14 Entscheidungstexte), ‚Vinkulierung‘ (24 Rechtssätze), ‚Vinkulierung UND Aktien UND wichtiger Grund‘ (3 Entscheidungstexte: 7Ob176/24v, 6Ob108/21g, 6Ob18/19v, gelesen). In den drei gelesenen Entscheidungstexten steht nichts dazu, ob beim eingeschriebenen Brief die Absendung oder der Zugang zählt. VwGH und VfGH: nicht abgefragt.

* § 61, OGH **RS0035082** (`ECLI:AT:OGH0002:1965:RS0035082`, 8Ob260/65; zur Fassung 1965): »Die Namensaktionäre haben ein Recht auf Einsicht in das ganze Aktienbuch.« Einordnung: älter als die geltende Fassung; nicht gerechnet.
* § 62, OGH **RS0132794** (`ECLI:AT:OGH0002:2019:RS0132794`, 6Ob18/19v): »Für die Beurteilung des Vorliegens eines wichtigen, der Gestattung entgegen stehenden Grundes hat ein Ausgleich zwischen den Interessen des veräußerungswilligen Aktionärs und jenen der Gesellschaft stattzufinden.« Dazu RS0132795 (nur im Einzelfall): Eingabe `wichtigerGrund`.
* § 62, OGH **RS0132796** (`ECLI:AT:OGH0002:2019:RS0132796`, 6Ob18/19v): »Die gemäß § 62 Abs 3 Satz 2 AktG vorgesehene Stellungnahme des Vorstands steht diesem jedoch auch dann zu, wenn die Zustimmung kraft Satzung einem anderen Organ obliegt.« Einordnung: `entscheidung62` verlangt die Anhörung des Vorstands.
* § 62, OGH **RS0132797** (`ECLI:AT:OGH0002:2019:RS0132797`, 6Ob18/19v): »Die Entscheidung über die gerichtliche Gestattung gemäß § 62 Abs 3 AktG erfolgt im Außerstreitverfahren. Als Antragsteller muss der übertragungswillige Aktionär und nicht etwa der Erwerber auftreten.« Einordnung: Verfahren nicht gerechnet.
* § 62, OGH **RS0134022** (`ECLI:AT:OGH0002:2022:RS0134022`, 6Ob108/21g): »Ist für die Zustimmung zur Veräußerung von vinkulierten Aktien nach der Satzung die Hauptversammlung zuständig, so bedarf es auch für die Nominierung eines Ersatzerwerbers gemäß § 62 Abs 3 letzter Satz AktG der entsprechenden Zustimmung der Hauptversammlung.« Einordnung: `nominierungErsatzerwerber62`.
* § 62, OGH **RS0128832** (`ECLI:AT:OGH0002:2013:RS0128832`, 6Ob28/13f): Vorkaufsrecht der Aktionäre bei vinkulierten Aktien einer nicht börsenotierten Gesellschaft zulässig. Nicht gerechnet.
* § 61, OGH **RS0049347** (`ECLI:AT:OGH0002:1959:RS0049347`, 7Os204/58; zur Rechtslage von 1938): »Bei Verweigerung der Zustimmung zur Übertragung von gebundenen Namensaktien (§§ 10, 61 Abs 3 AktG) wird das Geschäft nichtig, der Erwerber ist nicht Aktionär gewesen« (Auszug). Einordnung: Für die geltende Fassung mit der Gestattung durch das Gericht (§ 62 Abs 3) nicht gerechnet.
* § 62, OGH **RS0049351** (`ECLI:AT:OGH0002:1967:RS0049351`, 1Ob38/67; zum AktG 1965): eine nachträgliche Vinkulierung durch Satzungsänderung bedarf der Zustimmung aller Betroffenen. Nicht Gegenstand der §§ 61 und 62.

## Spannungen

**Wortlautfragen (§§ 61 und 62):**

* **Eingeschriebener Brief:** Die Gesellschaft muss dem Aktionär ‚mitteilen‘. Ob es genügt, den Brief innerhalb des Monats abzusenden, oder ob er zugehen muss, sagt der Text nicht. `ersatzerwerberSperrt62` sagt `offen`, wenn beides auseinanderfällt.
* **Löschung vor Fristablauf:** § 61 Abs 4 verlangt eine Frist zum Widerspruch; ob vor ihrem Ablauf gelöscht werden darf, sagt er nicht ausdrücklich. `loeschungErlaubt61` verneint es, weil die Frist sonst leer liefe.

## Befunde

* **Wer als Aktionär gilt (`aktionaer_nur_wenn_eingetragen_ag61`):** Gegenüber der Gesellschaft nur, wer im Aktienbuch steht.
* **Kreditinstitut (`stimmabgabe_bleibt_gueltig_ag61`):** Ohne Ermächtigung in Textform darf es nicht stimmen; seine Stimmen sind trotzdem gültig.
* **Verfall (`dividende_verfaellt_ag61`):** Ist bis zum Ende des Geschäftsjahres niemand eingetragen, verfällt die Dividende mit diesem Ende; das gilt für Beschlüsse seit Oktober 2014.
* **Gestattung (`gestattung_alle_voraussetzungen_ag62`):** Nur bei versagter Zustimmung, eingezahltem eingefordertem Betrag, ohne wichtigen Grund und ohne Schaden für Gesellschaft, Aktionäre und Gläubiger.
* **Ersatzerwerber (`ersatzerwerber_ein_monat_ag62`):** Teilt die Gesellschaft binnen eines Monats eingeschrieben mit, sie gestatte die Übertragung an einen anderen, so wirkt die Gestattung nicht.

**Annahmen:** (1) Die Eintragungsangaben gelten je Aktionär; die Angaben über die Aktien zählen als eine Angabe. (2) Die Monatsfrist rückt an einem freien Tag nach Art 5 EuFrÜb. (3) Die Indossamentsregeln des Wechselgesetzes (Art 12, 13, 16) werden nicht geprüft; die Ordnungsmäßigkeit der Reihe ist eine Eingabe.

## Nicht modelliert

* @nicht-modelliert p62/abs3/satz4: nur der Vermerk über aufgehobene Absätze.
* @nicht-modelliert p62/abs1/satz1: Befugnis zur Übertragung durch Indossament; ohne die Regeln des Wechselgesetzes wird sie nicht geprüft.
* @nicht-modelliert p62/abs1/satz2: Form des Indossaments, Rechtsausweis und Herausgabe nach Art 12, 13 und 16 WG; dazu gibt es kein Modul.
* Das Einsichtsrecht in das Aktienbuch (RS0035082) und das Verfahren vor Gericht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 61, 62 AktG, OGH RS0035082, RS0132794, RS0132795, RS0132796, RS0132797, RS0134022 | `aktionaer_nur_wenn_eingetragen_ag61`, `stimmabgabe_bleibt_gueltig_ag61`, `dividende_verfaellt_ag61`, `gestattung_alle_voraussetzungen_ag62`, `ersatzerwerber_ein_monat_ag62`

namespace AustrianLawLean.AktG.Aktienbuch61

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- Erster Tag der gelesenen Fassung des § 61. -/
def ab61 : Datum := ⟨2014, 10, 1⟩
/-- Erster Tag der gelesenen Fassung des § 62. -/
def ab62 : Datum := ⟨2021, 7, 1⟩

private def gelesen {α : Type} (ab tag : Datum) (x : α) : Option α := if Datum.lt tag ab then none else some x

/-! ## Was einzutragen ist (§ 61 Abs 1) -/

/-- Natürliche oder juristische Person; bei der juristischen, ob sie in einem Register ihres Herkunftsstaats geführt wird. -/
inductive Person61 where
  | natuerlich
  | juristisch (imRegister : Bool)
  deriving DecidableEq, Repr

/-- Eine Angabe im Aktienbuch. -/
inductive Angabe61 where
  | name
  | anschrift
  | geburtsdatum
  | registerUndNummer
  /-- Stückzahl oder Aktiennummer, bei Nennbetragsaktien der Betrag. -/
  | aktien
  | kontoverbindung
  /-- Name, Anschrift und Personenangabe der Person, der die Aktien gehören, und die Aktien. -/
  | eigentuemerName
  | eigentuemerAnschrift
  | eigentuemerGeburtsdatum
  | eigentuemerRegisterUndNummer
  | eigentuemerAktien
  deriving DecidableEq, Repr

/-- Der Eintrag, um den es geht. -/
structure Eintrag61 where
  aktionaer : Person61
  boersennotiert : Bool
  /-- Die Person, der die Aktien gehören, wenn sie nicht der eingetragene Aktionär ist. -/
  anderer : Option Person61
  aktionaerIstKreditinstitut : Bool
  deriving DecidableEq

private def personAngabe (p : Person61) (geburt register : Angabe61) : List Angabe61 :=
  match p with
  | .natuerlich => [geburt]
  | .juristisch true => [register]
  | .juristisch false => []

/-- **§ 61 Abs 1:** Welche Angaben sind einzutragen? Name, Anschrift, Geburtsdatum oder Register, die Aktien, bei nicht
    börsenotierten Gesellschaften die Kontoverbindung und, wenn die Aktien einem anderen gehören und der Aktionär kein
    Kreditinstitut ist, die Angaben nach Z 1 und 2 auch über den anderen.
    @key 10002070/p61/abs1/satz1
    @key 10002070/p61/abs1/z1
    @key 10002070/p61/abs1/z2
    @key 10002070/p61/abs1/z3
    @key 10002070/p61/abs1/z4 -/
def pflichtangaben61 (tag : Datum) (e : Eintrag61) : Option (List Angabe61) :=
  gelesen ab61 tag
    ([.name, .anschrift] ++ personAngabe e.aktionaer .geburtsdatum .registerUndNummer ++ [.aktien] ++
      (if e.boersennotiert then [] else [.kontoverbindung]) ++
      (match e.anderer with
        | some p =>
          if e.aktionaerIstKreditinstitut then []
          else [.eigentuemerName, .eigentuemerAnschrift] ++
            personAngabe p .eigentuemerGeburtsdatum .eigentuemerRegisterUndNummer ++ [.eigentuemerAktien]
        | none => []))

/-- Welche Pflichtangaben fehlen? -/
def fehlendeAngaben61 (tag : Datum) (e : Eintrag61) (enthalten : List Angabe61) : Option (List Angabe61) :=
  (pflichtangaben61 tag e).map (fun l => l.filter (fun a => !enthalten.contains a))

/-! ## Wer als Aktionär gilt, Stimmrecht, Umschreibung, Löschung, Verfall (§ 61 Abs 2 bis 5) -/

/-- **§ 61 Abs 2 Satz 1:** Gilt die Person als Aktionär? Im Verhältnis zur Gesellschaft nur, wenn sie eingetragen ist; für
    andere Verhältnisse sagt der Satz nichts.
    @key 10002070/p61/abs2/satz1 -/
def giltAlsAktionaer61 (tag : Datum) (imVerhaeltnisZurGesellschaft eingetragen : Bool) : Option Ausgang :=
  gelesen ab61 tag
    (if !imVerhaeltnisZurGesellschaft then .nichtGeregelt else if eingetragen then .besteht else .ausgeschlossen)

/-- Stimmrechtsausübung durch ein eingetragenes Kreditinstitut. -/
structure Stimmrecht61 where
  /-- Darf es das Stimmrecht ausüben? -/
  befugt : Ausgang
  /-- Macht das Fehlen der Ermächtigung die Stimmabgabe ungültig? -/
  gueltigkeitBeruehrt : Ausgang
  deriving DecidableEq

/-- **§ 61 Abs 2 Satz 2 und 3:** Gehören die Aktien dem eingetragenen Kreditinstitut nicht, so braucht es zum Stimmen
    eine Ermächtigung in Textform; ihr Fehlen lässt die Gültigkeit der Stimmabgabe unberührt. Sonst regelt der Satz nichts.
    @key 10002070/p61/abs2/satz2
    @key 10002070/p61/abs2/satz3 -/
def stimmrechtKreditinstitut61 (tag : Datum) (kreditinstitutEingetragen aktienGehoerenAnderem ermaechtigungInTextform : Bool) :
    Option Stimmrecht61 :=
  let betroffen := kreditinstitutEingetragen && aktienGehoerenAnderem
  gelesen ab61 tag
    { befugt := if betroffen then (if ermaechtigungInTextform then .besteht else .ausgeschlossen) else .nichtGeregelt,
      gueltigkeitBeruehrt := if betroffen && !ermaechtigungInTextform then .ausgeschlossen else .nichtGeregelt }

/-- **§ 61 Abs 3:** Erfolgen Löschung und Neueintragung, wenn die Aktie übergegangen ist? Auf Mitteilung und Nachweis.
    Ohne sie sagt Abs 3 nichts (Abs 4 kennt eine Löschung durch die Gesellschaft).
    @key 10002070/p61/abs3 -/
def umschreibung61 (tag : Datum) (mitgeteilt nachgewiesen : Bool) : Option Ausgang :=
  gelesen ab61 tag (if mitgeteilt && nachgewiesen then .besteht else .nichtGeregelt)

/-- **§ 61 Abs 4:** Darf die Gesellschaft eine nach ihrer Ansicht unrichtige Eintragung löschen? Nur nach nachweislicher
    Benachrichtigung der Beteiligten und Setzen einer angemessenen Frist, nach deren Ablauf und ohne Widerspruch innerhalb
    der Frist.
    @key 10002070/p61/abs4/satz1
    @key 10002070/p61/abs4/satz2 -/
def loeschungErlaubt61 (tag : Datum) (nachweislichBenachrichtigt fristGesetzt : Bool) (fristAngemessen : Wertung)
    (fristAbgelaufen widerspruchInDerFrist : Bool) : Option Ausgang :=
  gelesen ab61 tag
    (match Wertung.und
        (Wertung.ofBool (nachweislichBenachrichtigt && fristGesetzt && fristAbgelaufen && !widerspruchInDerFrist))
        fristAngemessen with
      | .ja => .besteht
      | .nein => .ausgeschlossen
      | .offen => .offen)

/-- **§ 61 Abs 5:** Ist der Dividendenanspruch verfallen? Wenn bis zum Ablauf des Geschäftsjahres des Gewinnverwendungs-
    beschlusses (`beschluss`, Ende `geschaeftsjahrEnde`) niemand als Aktionär eingetragen ist, mit diesem Ablauf. `stand`
    ist der gefragte Tag; der Zeitablauf rückt nicht. `none`: Beschluss vor dem 1. Oktober 2014 (§ 262 Abs 32) oder nach
    dem Ende des Geschäftsjahres.
    @key 10002070/p61/abs5
    * @key p262/abs32/satz2 -/
def dividendeVerfallen61 (beschluss geschaeftsjahrEnde stand : Datum) (eingetragenBisEnde : Bool) : Option Bool :=
  if Datum.lt beschluss ab61 || Datum.lt geschaeftsjahrEnde beschluss then none
  else some (!eingetragenBisEnde && Datum.lt geschaeftsjahrEnde stand)

/-! ## Indossament (§ 62 Abs 1) -/

/-- **§ 62 Abs 1 Satz 3 und 4:** Kann die Eintragung des Erwerbers erfolgen? Die Urkunde ist vorzulegen, die Gesellschaft
    prüft die Ordnungsmäßigkeit der Reihe der Indossamente und Abtretungserklärungen (nicht die Unterschriften); bei
    vinkulierten Aktien muss die Zustimmung erteilt oder die Übertragung gerichtlich gestattet sein (Abs 2 und 3).
    @key 10002070/p62/abs1/satz3
    @key 10002070/p62/abs1/satz4 -/
def erwerberEintragbar62 (tag : Datum) (urkundeVorgelegt : Bool) (reiheOrdnungsgemaess : Wertung)
    (vinkuliert zustimmungOderGestattung : Bool) : Option Wertung :=
  gelesen ab62 tag (Wertung.und (Wertung.ofBool (urkundeVorgelegt && (!vinkuliert || zustimmungOderGestattung)))
    reiheOrdnungsgemaess)

/-! ## Vinkulierung (§ 62 Abs 2 und 3) -/

/-- Welches Organ die Satzung für die Zustimmung bestimmt. -/
inductive Organ62 where
  | vorstand
  | aufsichtsrat
  | hauptversammlung
  | mehrereOrgane
  deriving DecidableEq, Repr

/-- **§ 62 Abs 2 Satz 2:** Wer gibt die Zustimmung? Der Vorstand, wenn die Satzung nichts anderes bestimmt
    (`none`: keine Bestimmung).
    @key 10002070/p62/abs2/satz2 -/
def zustaendig62 (tag : Datum) (satzung : Option Organ62) : Option Organ62 := gelesen ab62 tag (satzung.getD .vorstand)

/-- **§ 62 Abs 3 Satz 3 mit RS0134022:** Braucht die Nominierung eines Ersatzerwerbers die Zustimmung der
    Hauptversammlung? Wenn diese nach der Satzung für die Zustimmung zur Übertragung zuständig ist (RS0134022): dann ist
    die Nominierung ohne sie ausgeschlossen. Für andere Organe ist nichts entschieden. -/
def nominierungErsatzerwerber62 (tag : Datum) (satzung : Option Organ62) (hauptversammlungStimmtZu : Bool) :
    Option Ausgang :=
  (zustaendig62 tag satzung).map (fun o =>
    if o = .hauptversammlung then (if hauptversammlungStimmtZu then .besteht else .ausgeschlossen) else .nichtGeregelt)

/-- **§ 62 Abs 2 Satz 1 und 3:** Darf die Gesellschaft die Zustimmung verweigern? Nur aus wichtigem Grund. Ohne
    Vinkulierung in der Satzung braucht es keine Zustimmung.
    @key 10002070/p62/abs2/satz1
    @key 10002070/p62/abs2/satz3 -/
def verweigerungErlaubt62 (tag : Datum) (satzungVinkuliert : Bool) (wichtigerGrund : Wertung) : Option Ausgang :=
  gelesen ab62 tag
    (if !satzungVinkuliert then .nichtGeregelt
     else match wichtigerGrund with
       | .ja => .besteht
       | .nein => .ausgeschlossen
       | .offen => .offen)

/-- Der Antrag des Aktionärs, die Übertragung zu gestatten. -/
structure Antrag62 where
  satzungVinkuliert : Bool
  zustimmungVersagt : Bool
  /-- Nachweis der Einzahlung des auf die Einlage eingeforderten Betrags. -/
  eingeforderterBetragEingezahlt : Bool
  wichtigerGrund : Wertung
  schaedigtGesellschaft : Wertung
  schaedigtAktionaere : Wertung
  schaedigtGlaeubiger : Wertung
  vorstandGehoert : Bool
  deriving DecidableEq

/-- Was das Gericht tut. -/
inductive Entscheidung62 where
  | gestatten
  | abweisen
  | vorstandAnhoeren
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- **§ 62 Abs 3 Satz 1 und 2:** Wie entscheidet das Gericht? Erst den Vorstand hören. Gestattet wird nur bei versagter
    Zustimmung, nachgewiesener Einzahlung, ohne wichtigen Grund und ohne Schädigung der Gesellschaft, der übrigen
    Aktionäre und der Gläubiger.
    @key 10002070/p62/abs3/satz1
    @key 10002070/p62/abs3/satz2 -/
def entscheidung62 (tag : Datum) (a : Antrag62) : Option Entscheidung62 :=
  gelesen ab62 tag
    (if !a.satzungVinkuliert || !a.zustimmungVersagt then .nichtGeregelt
     else if !a.vorstandGehoert then .vorstandAnhoeren
     else
       match Wertung.und (Wertung.ofBool a.eingeforderterBetragEingezahlt)
         (Wertung.und (Wertung.nicht a.wichtigerGrund)
           (Wertung.und (Wertung.nicht a.schaedigtGesellschaft)
             (Wertung.und (Wertung.nicht a.schaedigtAktionaere) (Wertung.nicht a.schaedigtGlaeubiger)))) with
       | .ja => .gestatten
       | .nein => .abweisen
       | .offen => .offen)

/-- Die Mitteilung der Gesellschaft, sie gestatte die Übertragung an einen anderen Erwerber. -/
structure Mitteilung62 where
  eingeschrieben : Bool
  gleicheBedingungen : Bool
  andererErwerberBezeichnet : Bool
  /-- Tag der Absendung. -/
  abgesendet : Datum
  /-- Tag des Zugangs beim Aktionär (`none`: nicht zugegangen). -/
  zugegangen : Option Datum
  deriving DecidableEq

/-- **§ 62 Abs 3 Satz 3:** Verhindert die Mitteilung, dass die gestattete Übertragung wirksam wird? Ja, wenn sie
    eingeschrieben, innerhalb eines Monats nach Rechtskraft, mit einem anderen Erwerber und zu den gleichen Bedingungen
    ergeht. Rechtzeitig abgesendet, aber verspätet zugegangen: offen; nie zugegangen: nein.
    @key 10002070/p62/abs3/satz3 -/
def ersatzerwerberSperrt62 (k : Fristkalender) (rechtskraft : Datum) (m : Mitteilung62) : Option Wertung :=
  let ende := Regel.zivilrecht.ende k (Datum.plusMonate rechtskraft 1).toTag
  gelesen ab62 rechtskraft
    (Wertung.und (Wertung.ofBool (m.eingeschrieben && m.gleicheBedingungen && m.andererErwerberBezeichnet))
      (match m.zugegangen with
        | none => .nein
        | some z =>
          let zugang := ende.rechtzeitig z.toTag
          if zugang = .ja then .ja
          else if ende.rechtzeitig m.abgesendet.toTag = .nein then zugang
          else .offen))

/-! ## Sätze -/

/-- Eine natürliche Person, börsenotiert, hält die Aktien selbst. -/
def beispiel61 : Eintrag61 :=
  { aktionaer := .natuerlich, boersennotiert := true, anderer := none, aktionaerIstKreditinstitut := false }

theorem pflichtangaben_je_fall_ag61 :
    pflichtangaben61 ⟨2026, 1, 1⟩ beispiel61 = some [.name, .anschrift, .geburtsdatum, .aktien] ∧
    pflichtangaben61 ⟨2026, 1, 1⟩ { beispiel61 with boersennotiert := false } =
      some [.name, .anschrift, .geburtsdatum, .aktien, .kontoverbindung] ∧
    pflichtangaben61 ⟨2026, 1, 1⟩ { beispiel61 with aktionaer := .juristisch true } =
      some [.name, .anschrift, .registerUndNummer, .aktien] ∧
    pflichtangaben61 ⟨2026, 1, 1⟩ { beispiel61 with aktionaer := .juristisch false } = some [.name, .anschrift, .aktien] ∧
    pflichtangaben61 ⟨2026, 1, 1⟩ { beispiel61 with anderer := some (.juristisch true) } =
      some [.name, .anschrift, .geburtsdatum, .aktien, .eigentuemerName, .eigentuemerAnschrift,
        .eigentuemerRegisterUndNummer, .eigentuemerAktien] ∧
    pflichtangaben61 ⟨2026, 1, 1⟩ { beispiel61 with anderer := some .natuerlich, aktionaerIstKreditinstitut := true } =
      some [.name, .anschrift, .geburtsdatum, .aktien] ∧
    fehlendeAngaben61 ⟨2026, 1, 1⟩ beispiel61 [.name, .aktien] = some [.anschrift, .geburtsdatum] ∧
    pflichtangaben61 ⟨2014, 9, 30⟩ beispiel61 = none := by
  decide

theorem aktionaer_nur_wenn_eingetragen_ag61 :
    giltAlsAktionaer61 ⟨2026, 1, 1⟩ true true = some .besteht ∧
    giltAlsAktionaer61 ⟨2026, 1, 1⟩ true false = some .ausgeschlossen ∧
    giltAlsAktionaer61 ⟨2026, 1, 1⟩ false true = some .nichtGeregelt := by
  decide

theorem stimmabgabe_bleibt_gueltig_ag61 :
    stimmrechtKreditinstitut61 ⟨2026, 1, 1⟩ true true false =
      some { befugt := .ausgeschlossen, gueltigkeitBeruehrt := .ausgeschlossen } ∧
    stimmrechtKreditinstitut61 ⟨2026, 1, 1⟩ true true true =
      some { befugt := .besteht, gueltigkeitBeruehrt := .nichtGeregelt } ∧
    stimmrechtKreditinstitut61 ⟨2026, 1, 1⟩ true false false =
      some { befugt := .nichtGeregelt, gueltigkeitBeruehrt := .nichtGeregelt } ∧
    stimmrechtKreditinstitut61 ⟨2026, 1, 1⟩ false true false =
      some { befugt := .nichtGeregelt, gueltigkeitBeruehrt := .nichtGeregelt } := by
  decide

/-- Umschreibung nur auf Mitteilung und Nachweis; Löschung nur nach Benachrichtigung, angemessener Frist, deren Ablauf
    und ohne Widerspruch. -/
theorem loeschung_nur_nach_verfahren_ag61 :
    umschreibung61 ⟨2026, 1, 1⟩ true true = some .besteht ∧
    umschreibung61 ⟨2026, 1, 1⟩ true false = some .nichtGeregelt ∧
    umschreibung61 ⟨2026, 1, 1⟩ false true = some .nichtGeregelt ∧
    loeschungErlaubt61 ⟨2026, 1, 1⟩ true true .ja true false = some .besteht ∧
    loeschungErlaubt61 ⟨2026, 1, 1⟩ false true .ja true false = some .ausgeschlossen ∧
    loeschungErlaubt61 ⟨2026, 1, 1⟩ true false .ja true false = some .ausgeschlossen ∧
    loeschungErlaubt61 ⟨2026, 1, 1⟩ true true .nein true false = some .ausgeschlossen ∧
    loeschungErlaubt61 ⟨2026, 1, 1⟩ true true .ja false false = some .ausgeschlossen ∧
    loeschungErlaubt61 ⟨2026, 1, 1⟩ true true .ja true true = some .ausgeschlossen ∧
    loeschungErlaubt61 ⟨2026, 1, 1⟩ true true .offen true false = some .offen := by
  decide

/-- Verfall erst nach dem Ende des Geschäftsjahres, nie bei rechtzeitig eingetragenem Aktionär; Beschlüsse vor Oktober
    2014 bleiben ohne Antwort. -/
theorem dividende_verfaellt_ag61 :
    dividendeVerfallen61 ⟨2026, 5, 4⟩ ⟨2026, 12, 31⟩ ⟨2026, 12, 31⟩ false = some false ∧
    dividendeVerfallen61 ⟨2026, 5, 4⟩ ⟨2026, 12, 31⟩ ⟨2027, 1, 1⟩ false = some true ∧
    dividendeVerfallen61 ⟨2026, 5, 4⟩ ⟨2026, 12, 31⟩ ⟨2027, 1, 1⟩ true = some false ∧
    dividendeVerfallen61 ⟨2012, 5, 4⟩ ⟨2012, 12, 31⟩ ⟨2026, 1, 1⟩ false = none ∧
    dividendeVerfallen61 ⟨2014, 9, 30⟩ ⟨2014, 12, 31⟩ ⟨2026, 1, 1⟩ false = none ∧
    dividendeVerfallen61 ⟨2014, 10, 1⟩ ⟨2014, 12, 31⟩ ⟨2026, 1, 1⟩ false = some true ∧
    dividendeVerfallen61 ⟨2026, 12, 31⟩ ⟨2026, 12, 31⟩ ⟨2027, 1, 1⟩ false = some true ∧
    dividendeVerfallen61 ⟨2027, 1, 1⟩ ⟨2026, 12, 31⟩ ⟨2027, 1, 2⟩ false = none := by
  decide

/-- Ein vinkulierter Aktionär, dem die Zustimmung versagt wurde: eingezahlt, nichts spricht dagegen. -/
def beispiel62 : Antrag62 :=
  { satzungVinkuliert := true, zustimmungVersagt := true, eingeforderterBetragEingezahlt := true, wichtigerGrund := .nein,
    schaedigtGesellschaft := .nein, schaedigtAktionaere := .nein, schaedigtGlaeubiger := .nein, vorstandGehoert := true }

theorem gestattung_alle_voraussetzungen_ag62 :
    entscheidung62 ⟨2026, 1, 1⟩ beispiel62 = some .gestatten ∧
    entscheidung62 ⟨2026, 1, 1⟩ { beispiel62 with satzungVinkuliert := false } = some .nichtGeregelt ∧
    entscheidung62 ⟨2026, 1, 1⟩ { beispiel62 with zustimmungVersagt := false } = some .nichtGeregelt ∧
    entscheidung62 ⟨2026, 1, 1⟩ { beispiel62 with vorstandGehoert := false } = some .vorstandAnhoeren ∧
    entscheidung62 ⟨2026, 1, 1⟩ { beispiel62 with eingeforderterBetragEingezahlt := false } = some .abweisen ∧
    entscheidung62 ⟨2026, 1, 1⟩ { beispiel62 with wichtigerGrund := .ja } = some .abweisen ∧
    entscheidung62 ⟨2026, 1, 1⟩ { beispiel62 with schaedigtGesellschaft := .ja } = some .abweisen ∧
    entscheidung62 ⟨2026, 1, 1⟩ { beispiel62 with schaedigtAktionaere := .ja } = some .abweisen ∧
    entscheidung62 ⟨2026, 1, 1⟩ { beispiel62 with schaedigtGlaeubiger := .ja } = some .abweisen ∧
    entscheidung62 ⟨2026, 1, 1⟩ { beispiel62 with wichtigerGrund := .offen } = some .offen ∧
    entscheidung62 ⟨2021, 6, 30⟩ beispiel62 = none := by
  decide

theorem verweigerung_nur_aus_wichtigem_grund_ag62 :
    verweigerungErlaubt62 ⟨2026, 1, 1⟩ true .ja = some .besteht ∧
    verweigerungErlaubt62 ⟨2026, 1, 1⟩ true .nein = some .ausgeschlossen ∧
    verweigerungErlaubt62 ⟨2026, 1, 1⟩ true .offen = some .offen ∧
    verweigerungErlaubt62 ⟨2026, 1, 1⟩ false .ja = some .nichtGeregelt ∧
    zustaendig62 ⟨2026, 1, 1⟩ none = some .vorstand ∧
    zustaendig62 ⟨2026, 1, 1⟩ (some .hauptversammlung) = some .hauptversammlung ∧
    nominierungErsatzerwerber62 ⟨2026, 1, 1⟩ (some .hauptversammlung) false = some .ausgeschlossen ∧
    nominierungErsatzerwerber62 ⟨2026, 1, 1⟩ (some .hauptversammlung) true = some .besteht ∧
    nominierungErsatzerwerber62 ⟨2026, 1, 1⟩ (some .aufsichtsrat) false = some .nichtGeregelt ∧
    erwerberEintragbar62 ⟨2026, 1, 1⟩ true .ja false false = some .ja ∧
    erwerberEintragbar62 ⟨2026, 1, 1⟩ false .ja false false = some .nein ∧
    erwerberEintragbar62 ⟨2026, 1, 1⟩ true .nein false false = some .nein ∧
    erwerberEintragbar62 ⟨2026, 1, 1⟩ true .ja true false = some .nein ∧
    erwerberEintragbar62 ⟨2026, 1, 1⟩ true .ja true true = some .ja ∧
    erwerberEintragbar62 ⟨2026, 1, 1⟩ true .offen true true = some .offen := by
  decide

/-- Rechtskraft am 2. März 2026: Zugang bis 2. April sperrt; abgesendet in der Frist und später zugegangen: offen;
    abgesendet und zugegangen nach der Frist: nein. Ein Ende am Sonntag (Rechtskraft 5. März) rückt auf den 7. April. -/
theorem ersatzerwerber_ein_monat_ag62 :
    let m : Mitteilung62 := {
      eingeschrieben := true, gleicheBedingungen := true, andererErwerberBezeichnet := true,
      abgesendet := ⟨2026, 3, 30⟩, zugegangen := some ⟨2026, 4, 2⟩ }
    ersatzerwerberSperrt62 argKalender ⟨2026, 3, 2⟩ m = some .ja ∧
    ersatzerwerberSperrt62 argKalender ⟨2026, 3, 2⟩ { m with zugegangen := some ⟨2026, 4, 3⟩ } = some .offen ∧
    ersatzerwerberSperrt62 argKalender ⟨2026, 3, 2⟩
      { m with abgesendet := ⟨2026, 4, 3⟩, zugegangen := some ⟨2026, 4, 8⟩ } = some .nein ∧
    ersatzerwerberSperrt62 argKalender ⟨2026, 3, 2⟩ { m with zugegangen := none } = some .nein ∧
    ersatzerwerberSperrt62 argKalender ⟨2026, 3, 2⟩ { m with eingeschrieben := false } = some .nein ∧
    ersatzerwerberSperrt62 argKalender ⟨2026, 3, 2⟩ { m with gleicheBedingungen := false } = some .nein ∧
    ersatzerwerberSperrt62 argKalender ⟨2026, 3, 2⟩ { m with andererErwerberBezeichnet := false } = some .nein ∧
    ersatzerwerberSperrt62 argKalender ⟨2026, 3, 5⟩
      { m with zugegangen := some ⟨2026, 4, 7⟩ } = some .ja := by
  decide +kernel

/-- § 61 antwortet ab dem 1. Oktober 2014, § 62 ab dem 1. Juli 2021, je nicht am Vortag. -/
theorem geltungstage_ag61 :
    (pflichtangaben61 ⟨2014, 10, 1⟩ beispiel61).isSome = true ∧
    pflichtangaben61 ⟨2014, 9, 30⟩ beispiel61 = none ∧
    (giltAlsAktionaer61 ⟨2014, 10, 1⟩ true true).isSome = true ∧
    giltAlsAktionaer61 ⟨2014, 9, 30⟩ true true = none ∧
    (stimmrechtKreditinstitut61 ⟨2014, 10, 1⟩ true true true).isSome = true ∧
    stimmrechtKreditinstitut61 ⟨2014, 9, 30⟩ true true true = none ∧
    (umschreibung61 ⟨2014, 10, 1⟩ true true).isSome = true ∧
    umschreibung61 ⟨2014, 9, 30⟩ true true = none ∧
    (loeschungErlaubt61 ⟨2014, 10, 1⟩ true true .ja true false).isSome = true ∧
    loeschungErlaubt61 ⟨2014, 9, 30⟩ true true .ja true false = none ∧
    (erwerberEintragbar62 ⟨2021, 7, 1⟩ true .ja false false).isSome = true ∧
    erwerberEintragbar62 ⟨2021, 6, 30⟩ true .ja false false = none ∧
    (zustaendig62 ⟨2021, 7, 1⟩ none).isSome = true ∧
    zustaendig62 ⟨2021, 6, 30⟩ none = none ∧
    (nominierungErsatzerwerber62 ⟨2021, 7, 1⟩ none false).isSome = true ∧
    nominierungErsatzerwerber62 ⟨2021, 6, 30⟩ none false = none ∧
    (verweigerungErlaubt62 ⟨2021, 7, 1⟩ true .ja).isSome = true ∧
    verweigerungErlaubt62 ⟨2021, 6, 30⟩ true .ja = none ∧
    (entscheidung62 ⟨2021, 7, 1⟩ beispiel62).isSome = true ∧
    entscheidung62 ⟨2021, 6, 30⟩ beispiel62 = none ∧
    (ersatzerwerberSperrt62 argKalender ⟨2021, 7, 1⟩ { eingeschrieben := true, gleicheBedingungen := true, andererErwerberBezeichnet := true, abgesendet := ⟨2021, 1, 1⟩, zugegangen := none }).isSome = true ∧
    ersatzerwerberSperrt62 argKalender ⟨2021, 6, 30⟩ { eingeschrieben := true, gleicheBedingungen := true, andererErwerberBezeichnet := true, abgesendet := ⟨2021, 1, 1⟩, zugegangen := none } = none := by
  decide +kernel

/-- Gehören die Aktien einer natürlichen Person und ist kein Kreditinstitut eingetragen, stehen auch deren Name, Anschrift,
    Geburtsdatum und Aktien im Buch. -/
theorem eigentuemer_natuerlich_ag61 :
    pflichtangaben61 ⟨2026, 1, 1⟩ { beispiel61 with anderer := some .natuerlich } =
      some [.name, .anschrift, .geburtsdatum, .aktien, .eigentuemerName, .eigentuemerAnschrift, .eigentuemerGeburtsdatum,
        .eigentuemerAktien] := by
  decide

end AustrianLawLean.AktG.Aktienbuch61
