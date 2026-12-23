import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.AussStrG.Fristen
import AustrianLawLean.AussStrG.Geltung
import AustrianLawLean.AussStrG.ErwachsenenvertreterBeschluss
import AustrianLawLean.AussStrG.ErwachsenenvertreterVerfahren

/-!
# Berichte, Auskünfte und Genehmigungsverfahren in Angelegenheiten der Personensorge (§§ 130 und 131 AußStrG)

Wann der gerichtliche Erwachsenenvertreter berichten muss, wem das Gericht Auskunft über die Vertretung gibt und wie Anträge auf Genehmigung bei medizinischen Behandlungen, Wohnortänderung und Fortpflanzung zu behandeln sind. **Ab wann:** seit
1. Juli 2018 (§ 207m Abs 1); § 131 Abs 4 Satz 2 (Videoübertragung) seit 14. Juli 2023 (§ 207q), Abs 4 Satz 1, 3 und 4 standen schon in der Fassung vom 15. Juli 2018 gleichlautend da (`NOR40192623`). Für frühere Tage ‚none‘. Die ältere Regel für den Bericht eines Sachwalters (§ 204 Abs 8) steht in `AussStrG.Geltung.bericht204Abs8`. Die materiellen
Zustimmungserfordernisse (§§ 253 ff ABGB) stehen in `ABGB.ErwachsenenschutzBehandlung`.

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, AußStrG (Gesetzesnummer `20003047`): § 130 (`NOR40192622`), § 131 (`NOR40254145`).

Zitate:
* **§ 130 AußStrG:**
  * § 130 Abs 1: „Im Rahmen der Kontrolle der Erwachsenenvertretung im Sinn des § 259 Abs. 1 ABGB hat der Erwachsenenvertreter dem Gericht binnen vier Wochen nach Beginn seiner Vertretungsbefugnis einen Bericht über die Lebenssituation der vertretenen Person vorzulegen.“
  * § 130 Abs 2 Satz 1: „Das Gericht kann dem Erwachsenenvertreter auch einen Auftrag zu einem solchen Bericht erteilen.“
  * § 130 Abs 2 Satz 2: „Soweit dadurch kein Nachteil für die vertretene Person zu besorgen ist, kann das Gericht die Verpflichtung zum Lebenssituationsbericht auch einschränken.“
  * § 130 Abs 3: „Das Gericht hat jeder Person, die ein rechtliches Interesse glaubhaft macht, auf schriftliche Anfrage über die Person eines Vorsorgebevollmächtigten oder Erwachsenenvertreters und – soweit dies dem Gericht bekannt ist – über dessen Wirkungsbereich Auskunft zu erteilen.“
* **§ 131 AußStrG:**
  * § 131 Abs 1 Satz 1: „Im Verfahren über“
  * § 131 Abs 1 Z 1: „die Genehmigung der Zustimmung des Vorsorgebevollmächtigten oder Erwachsenenvertreters zu einer medizinischen Behandlung der betroffenen Person,“
  * § 131 Abs 1 Z 2: „die Ersetzung der von einem solchen Vertreter verweigerten Zustimmung sowie“
  * § 131 Abs 1 Z 3: „die Genehmigung der Zustimmung des Erwachsenenvertreters oder Vorsorgebevollmächtigten zu einer Forschung an der betroffenen Person, die diese ablehnt,“
  * § 131 Abs 1 Schlussteil Satz 1: „hat das Gericht zur Vertretung der betroffenen Person den Erwachsenenschutzverein (§ 1 ErwSchVG), soweit er nicht bereits Erwachsenenvertreter der betroffenen Person ist, zum besonderen Rechtsbeistand im Verfahren zu bestellen.“
  * § 131 Abs 1 Schlussteil Satz 2: „Das Gericht hat überdies einen Sachverständigen beizuziehen.“
  * § 131 Abs 1 Schlussteil Satz 3: „Das Verfahren ist auch dann fortzusetzen, wenn die medizinische Behandlung zwischenzeitig beendet worden ist.“
  * § 131 Abs 2 Satz 1: „Im Verfahren über die Genehmigung der Entscheidung des Erwachsenenvertreters oder Vorsorgebevollmächtigten über eine dauerhafte Änderung des Wohnortes hat sich das Gericht einen persönlichen Eindruck von der betroffenen Person zu machen und, wenn die betroffene Person zu erkennen gibt, dass sie ihren Wohnort nicht ändern will, den Erwachsenenschutzverein (§ 1 ErwSchVG) mit der Abklärung (§ 4b ErwSchVG) zu beauftragen.“
  * § 131 Abs 2 Satz 2: „Ergeben sich bereits im Rahmen der Abklärung nach §§ 117a bzw. 128 Abs. 3 Anhaltspunkte für die ablehnende Haltung der betroffenen Person, so ist das Gericht zu verständigen und mit dessen Einvernehmen sogleich die ergänzende Abklärung vorzunehmen.“
  * § 131 Abs 2 Satz 3: „Den persönlichen Eindruck von der betroffenen Person kann das Gericht diesfalls im Rahmen der Erstanhörung nach § 118 gewinnen.“
  * § 131 Abs 3 Satz 1: „Im Verfahren über die Genehmigung der Zustimmung zu einer medizinischen Maßnahme, die eine dauernde Fortpflanzungsunfähigkeit der betroffenen Person zum Ziel hat, hat das Gericht den Erwachsenenschutzverein (§ 1 ErwSchVG), soweit er nicht bereits Erwachsenenvertreter der betroffenen Person ist, zum besonderen Rechtsbeistand im Verfahren zu bestellen.“
  * § 131 Abs 3 Satz 2: „Das Gericht hat dem Verfahren außerdem zwei voneinander unabhängige Sachverständige beizuziehen.“
  * § 131 Abs 4 Satz 1: „Das Gericht hat die in den Abs. 1 bis 3 genannten Verfahren auf Antrag der vertretenen Person und des Vorsorgebevollmächtigten oder Erwachsenenvertreters sowie von Amts wegen, etwa auf Grund der Mitteilung einer behandelnden Person oder eines Trägers der Sozial- oder Behindertenhilfe, einzuleiten.“
  * § 131 Abs 4 Satz 2: „Die Zulässigkeit der Verwendung geeigneter technischer Kommunikationsmittel zur Wort- und Bildübertragung ist nach § 118 Abs. 4, § 120a und § 121 Abs. 6 zu beurteilen.“
  * § 131 Abs 4 Satz 3: „Die dem Bund erwachsenen Kosten sind der betroffenen Person aufzuerlegen, soweit dadurch nicht ihr notwendiger Unterhalt oder der ihrer Familie, für die sie zu sorgen hat, gefährdet wird.“
  * § 131 Abs 4 Satz 4: „Im Übrigen hat der Bund die Kosten endgültig zu tragen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz, mit Text, alle Treffer geholt: § 130: 14, § 131: 11. VwGH nicht abgefragt; VfGH abgefragt (Rechtssätze je Norm, 23. Dezember 2026): keine Treffer, keine Aufhebung.
* § 131, OGH **RS0128129** (`ECLI:AT:OGH0002:2012:RS0128129`, 4Ob59/12y; 2012-06-12): »Im nach § 131 AußStrG durchzuführenden Verfahren über die Genehmigung der Zustimmung zu einer medizinischen Maßnahme, die eine dauernde Fortpflanzungsunfähigkeit der behinderten Person zum Ziel hat, ist vom Pflegschaftsgericht ein „besonderer Sachwalter“ zu bestellen, dessen Wirkungskreis die Vertretung der behinderten Person in diesem Verfahren umfasst. Liegt bereits ein verfahrenseinleitender Antrag des bestellten Sachwalters vor, kommt es im Genehmigungsverfahren auf eine weitere (formale) Zustimmung des besonderen Sachwalters zur beantragten Maßnahme nicht an.« Einordnung: gelesen: bei der Genehmigung einer Sterilisation ist ein besonderer Sachwalter für dieses Verfahren zu bestellen; liegt schon ein Antrag des Sachwalters vor, braucht es dessen weitere Zustimmung nicht. Im Modell nicht gerechnet.
* § 130: gelesen und nicht übernommen (Wortlaut der älteren Fassung, anderer Gegenstand oder bloße Wiederholung): RS0007909, RS0008110, RS0006692, RS0008109, RS0008111, RS0006709, RS0006724, RS0006717, RS0006702, RS0111921, RS0006269, RS0006332, RS0006726, RS0006733.
* § 131: gelesen und nicht übernommen (Wortlaut der älteren Fassung, anderer Gegenstand oder bloße Wiederholung): RS0006519, RS0008117, RS0008113, RS0007717, RS0006747, RS0007721, RS0008119, RS0008115, RS0008116.

## Befunde

* **Der Bericht ist binnen vier Wochen ab Beginn der Vertretungsbefugnis zu erstatten; fällt das Ende auf einen freien Tag, rückt es (`ausstr_bericht130`).**
* **Über die Vertretung bekommt Auskunft, wer ein rechtliches Interesse glaubhaft macht und schriftlich anfragt (`ausstr_auskunft130`).**
* **Geht es um eine dauernde Fortpflanzungsunfähigkeit, sind zwei unabhängige Sachverständige nötig, bei Behandlungen einer (`ausstr_genehmigung131`).**

## Annahmen

* Die vier Wochen rechnen ab dem Tag des Beginns nach § 23 Abs 1 mit §§ 125 und 126 ZPO (`AussStrG.Fristen.wochenfrist23`); Tage sind fortlaufende Tage.

## Nicht modelliert

* Die Form des Berichts und wie das Gericht ihn verlangt (§ 130 Abs 1 Satz 2) über die Pflicht hinaus.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 130, 131 AußStrG, OGH RS0128129 (Berichtspflicht, Auskunft, Genehmigungsverfahren in Personensorge) | `ausstr_bericht130`, `ausstr_genehmigung131`

namespace AustrianLawLean.AussStrG.ErwachsenenvertretungKontrolle

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.AussStrG.Fristen (wochenfrist23)
open AustrianLawLean.AussStrG.Geltung (nurAb nurGeltend fassungAb116a)
open AustrianLawLean.AussStrG.ErwachsenenvertreterBeschluss (Kostenteilung kostenteilung124)

/-- **§ 130 Abs 1:** Der letzte Tag für den ersten Bericht: vier Wochen ab Beginn der Vertretungsbefugnis (`beginn`, Tag `beginnTag`), mit Verschiebung vom freien Tag.
    * @key 20003047/p130/abs1/satz1 -/
def berichtBis (tag : Datum) (k : Fristkalender) (beginnTag : Tag) : Option Tag := nurGeltend 130 1 tag (wochenfrist23 k beginnTag 4)

/-- **§ 130 Abs 2 Satz 1:** Kann das Gericht (weitere) Berichte verlangen? Ja, mit einem Auftrag.
    * @key 20003047/p130/abs2/satz1 -/
def berichtAufAnordnung (tag : Datum) (angeordnet : Bool) : Option Ausgang :=
  nurGeltend 130 2 tag (if angeordnet then .besteht else .nichtGeregelt)

/-- **§ 130 Abs 2 Satz 2:** Darf das Gericht die Berichtspflicht einschränken? Nur, soweit davon kein Nachteil für die vertretene Person zu besorgen ist.
    * @key 20003047/p130/abs2/satz2 -/
def berichtEinschraenkbar (tag : Datum) (nachteilZuBesorgen : Wertung) : Option Ausgang :=
  nurGeltend 130 2 tag (match nachteilZuBesorgen with | .nein => .besteht | .ja => .ausgeschlossen | .offen => .offen)

/-- **§ 130 Abs 3:** Bekommt die anfragende Person Auskunft über den Vorsorgebevollmächtigten oder Erwachsenenvertreter? Auf schriftliche Anfrage, wenn sie ein rechtliches Interesse glaubhaft macht; Auskunft über die
    Person und, soweit dem Gericht bekannt, den Wirkungsbereich.
    * @key 20003047/p130/abs3 -/
def auskunftVertretung (tag : Datum) (schriftlicheAnfrage : Bool) (rechtlichesInteresseGlaubhaft : Wertung) : Option Ausgang :=
  nurGeltend 130 3 tag
    (if !schriftlicheAnfrage then .nichtGeregelt else match rechtlichesInteresseGlaubhaft with | .ja => .besteht | .nein => .ausgeschlossen | .offen => .offen)

/-- Der Gegenstand der Genehmigung. -/
inductive Genehmigungsgegenstand where
  /-- Medizinische Behandlung, Ersetzung der verweigerten Zustimmung oder Forschung an der ablehnenden Person (§ 131 Abs 1 Z 1 bis 3). -/
  | behandlung
  /-- Dauerhafte Änderung des Wohnorts (§ 131 Abs 2). -/
  | wohnortaenderung
  /-- Maßnahme, die eine dauernde Fortpflanzungsunfähigkeit zum Ziel hat (§ 131 Abs 3). -/
  | fortpflanzungsunfaehigkeit
  deriving DecidableEq, Repr

/-- **§ 131 Abs 1 und 3:** Ist der Erwachsenenschutzverein als besonderer Rechtsbeistand zu bestellen? Bei Behandlung und Fortpflanzungsunfähigkeit, „soweit er nicht bereits Erwachsenenvertreter“ ist; bei der Wohnortänderung nicht geregelt.
    * @key 20003047/p131/abs1/s1/satz1
    * @key 20003047/p131/abs1/satz1
    * @key 20003047/p131/abs1/z1
    * @key 20003047/p131/abs1/z2
    * @key 20003047/p131/abs1/z3
    * @key 20003047/p131/abs3/satz1 -/
def vereinAlsRechtsbeistand (tag : Datum) (vereinSchonVertreter : Bool) : Genehmigungsgegenstand → Option Ausgang
  | .behandlung => nurGeltend 131 1 tag (if vereinSchonVertreter then .ausgeschlossen else .besteht)
  | .fortpflanzungsunfaehigkeit => nurGeltend 131 3 tag (if vereinSchonVertreter then .ausgeschlossen else .besteht)
  | .wohnortaenderung => nurGeltend 131 2 tag .nichtGeregelt

/-- Wie viele Sachverständige beizuziehen sind. -/
inductive Anzahl131 where
  | zahl (n : Nat)
  /-- Der Text verlangt keinen. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- **§ 131 Abs 1 und 3:** Wie viele Sachverständige sind beizuziehen? Bei der Behandlung einer, bei der Fortpflanzungsunfähigkeit zwei voneinander unabhängige; bei der Wohnortänderung verlangt Abs 2 keinen.
    * @key 20003047/p131/abs1/s1/satz2
    * @key 20003047/p131/abs3/satz2 -/
def sachverstaendigeAnzahl131 (tag : Datum) : Genehmigungsgegenstand → Option Anzahl131
  | .behandlung => nurGeltend 131 1 tag (.zahl 1)
  | .fortpflanzungsunfaehigkeit => nurGeltend 131 3 tag (.zahl 2)
  | .wohnortaenderung => nurGeltend 131 2 tag .nichtGeregelt

/-- **§ 131 Abs 2 Satz 1:** Muss sich das Gericht einen persönlichen Eindruck machen? Bei der Wohnortänderung ja; für die anderen Gegenstände sagt Abs 2 nichts.
    * @key 20003047/p131/abs2/satz1 -/
def eindruck131 (tag : Datum) : Genehmigungsgegenstand → Option Ausgang
  | .wohnortaenderung => nurGeltend 131 2 tag .besteht
  | _ => nurGeltend 131 2 tag .nichtGeregelt

/-- **§ 131 Abs 2 Satz 1:** Ist der Verein mit der Abklärung zu beauftragen? Bei der Wohnortänderung, wenn die Person zu erkennen gibt, dass sie den Wohnort nicht ändern will.
    * @key 20003047/p131/abs2/satz1 -/
def abklaerung131 (tag : Datum) (g : Genehmigungsgegenstand) (personWillNichtAendern : Wertung) : Option Ausgang :=
  nurGeltend 131 2 tag
    (if g != .wohnortaenderung then .nichtGeregelt
     else match personWillNichtAendern with | .ja => .besteht | .nein => .nichtGeregelt | .offen => .offen)

/-- **§ 131 Abs 2 Satz 2:** Ist das Gericht zu verständigen? Wenn sich schon bei der Abklärung nach §§ 117a oder 128 Abs 3 Anhaltspunkte für die ablehnende Haltung ergeben.
    * @key 20003047/p131/abs2/satz2 -/
def verstaendigungGericht131 (tag : Datum) (anhaltspunkteSchonBeiAbklaerung : Bool) : Option Ausgang :=
  nurGeltend 131 2 tag (if anhaltspunkteSchonBeiAbklaerung then .besteht else .nichtGeregelt)

/-- **§ 131 Abs 2 Satz 2:** Ist die ergänzende Abklärung sogleich vorzunehmen? Bei solchen Anhaltspunkten, mit dem Einvernehmen des Gerichts.
    * @key 20003047/p131/abs2/satz2 -/
def ergaenzendeAbklaerung131 (tag : Datum) (anhaltspunkteSchonBeiAbklaerung einvernehmenDesGerichts : Bool) : Option Ausgang :=
  nurGeltend 131 2 tag
    (if !anhaltspunkteSchonBeiAbklaerung then .nichtGeregelt else if einvernehmenDesGerichts then .besteht else .ausgeschlossen)

/-- **§ 131 Abs 2 Satz 3:** Kann der Eindruck bei der Erstanhörung (§ 118) gewonnen werden? Ja, in diesem Fall.
    * @key 20003047/p131/abs2/satz3 -/
def eindruckInErstanhoerung131 (tag : Datum) (ablehnungSchonBeiAbklaerungErkennbar : Bool) : Option Ausgang :=
  nurGeltend 131 2 tag (if ablehnungSchonBeiAbklaerungErkennbar then .besteht else .nichtGeregelt)

/-- **§ 131 Abs 1 Schlussteil Satz 3:** Ist das Verfahren fortzusetzen, obwohl die medizinische Behandlung schon beendet ist? Ja (Abs 1); für die anderen Gegenstände sagt der Text das nicht.
    * @key 20003047/p131/abs1/s1/satz3 -/
def fortsetzungNachBehandlung (tag : Datum) (g : Genehmigungsgegenstand) (behandlungBeendet : Bool) : Option Ausgang :=
  nurGeltend 131 1 tag (if g == .behandlung && behandlungBeendet then .besteht else .nichtGeregelt)

/-- Ein Schritt, für den § 131 Abs 4 Satz 2 die Bild- und Tonübertragung nach anderen Bestimmungen beurteilt. -/
inductive Videoschritt131 where
  /-- § 118 Abs 4. -/
  | erstanhoerung (krisensituation gesundheitErnstlichGefaehrdet nichtAndersAbwendbar : Wertung)
  /-- § 120a. -/
  | gutachten (videotagsatzungNach18Abs2 : Bool) (personBegreiftEroerterung : Wertung)
  /-- § 121 Abs 6. -/
  | verhandlung (krisensituation gesundheitErnstlichGefaehrdet nichtAndersAbwendbar : Wertung)

/-- **§ 131 Abs 4 Satz 2:** Ist die Verwendung technischer Kommunikationsmittel zulässig? Nach §§ 118 Abs 4, 120a und 121 Abs 6, je nach Schritt. Seit 14. Juli 2023.
    * @key 20003047/p131/abs4/satz2 -/
def videoNach131 (tag : Datum) (s : Videoschritt131) : Option Ausgang :=
  (nurGeltend 131 4 tag ()).bind fun _ =>
    match s with
    | .erstanhoerung k g n => ErwachsenenvertreterVerfahren.videoErstanhoerung tag k g n
    | .gutachten v b => ErwachsenenvertreterBeschluss.gutachtenInVideotagsatzung120a tag v b
    | .verhandlung k g n => ErwachsenenvertreterBeschluss.videoVerhandlung tag k g n

/-- **§ 131 Abs 4 Satz 1:** Wird das Verfahren eingeleitet? Auf Antrag der vertretenen Person oder des Vertreters sowie von Amts wegen.
    * @key 20003047/p131/abs4/satz1 -/
def einleitung131 (tag : Datum) (antragPersonOderVertreter vonAmtsWegen : Bool) : Option Ausgang :=
  nurAb fassungAb116a tag (if antragPersonOderVertreter || vonAmtsWegen then .besteht else .nichtGeregelt)

/-- **§ 131 Abs 4 Satz 3 und 4:** Wer trägt die dem Bund erwachsenen Kosten? Die Person, soweit ihr notwendiger Unterhalt und der ihrer Familie nicht gefährdet wird (`tragbar`), sonst der Bund: dieselbe Teilung wie § 124.
    * @key 20003047/p131/abs4/satz3
    * @key 20003047/p131/abs4/satz4 -/
def kostenteilung131 (tag : Datum) (kosten : Nat) (tragbar : Option Nat) : Option Kostenteilung :=
  (nurAb fassungAb116a tag ()).bind fun _ => kostenteilung124 tag kosten tragbar

/-- Beginn am Montag, 2. März 2026: das Ende ist Montag, 30. März 2026; Beginn am Samstag, 4. April 2026: das rechnerische Ende Samstag, 2. Mai, rückt auf Montag, 4. Mai. -/
theorem ausstr_bericht130 :
    berichtBis ⟨2026, 3, 2⟩ kalender2026 (tagNr 2026 3 2) = some (tagNr 2026 3 30) ∧
    berichtBis ⟨2026, 4, 4⟩ kalender2026 (tagNr 2026 4 4) = some (tagNr 2026 5 4) ∧
    berichtBis ⟨2018, 6, 30⟩ kalender2026 (tagNr 2018 6 30) = none ∧
    berichtAufAnordnung ⟨2026, 3, 1⟩ true = some .besteht ∧ berichtAufAnordnung ⟨2026, 3, 1⟩ false = some .nichtGeregelt ∧
    berichtEinschraenkbar ⟨2026, 3, 1⟩ .nein = some .besteht ∧ berichtEinschraenkbar ⟨2026, 3, 1⟩ .ja = some .ausgeschlossen ∧
    berichtEinschraenkbar ⟨2026, 3, 1⟩ .offen = some .offen := by decide +kernel

theorem ausstr_auskunft130 :
    auskunftVertretung ⟨2026, 3, 1⟩ true .ja = some .besteht ∧ auskunftVertretung ⟨2026, 3, 1⟩ true .nein = some .ausgeschlossen ∧
    auskunftVertretung ⟨2026, 3, 1⟩ false .ja = some .nichtGeregelt ∧ auskunftVertretung ⟨2026, 3, 1⟩ true .offen = some .offen := by decide

theorem ausstr_genehmigung131 :
    sachverstaendigeAnzahl131 ⟨2026, 3, 1⟩ .behandlung = some (.zahl 1) ∧ sachverstaendigeAnzahl131 ⟨2026, 3, 1⟩ .fortpflanzungsunfaehigkeit = some (.zahl 2) ∧
    sachverstaendigeAnzahl131 ⟨2026, 3, 1⟩ .wohnortaenderung = some .nichtGeregelt ∧
    vereinAlsRechtsbeistand ⟨2026, 3, 1⟩ false .behandlung = some .besteht ∧ vereinAlsRechtsbeistand ⟨2026, 3, 1⟩ false .fortpflanzungsunfaehigkeit = some .besteht ∧
    vereinAlsRechtsbeistand ⟨2026, 3, 1⟩ true .behandlung = some .ausgeschlossen ∧ vereinAlsRechtsbeistand ⟨2026, 3, 1⟩ true .fortpflanzungsunfaehigkeit = some .ausgeschlossen ∧
    vereinAlsRechtsbeistand ⟨2026, 3, 1⟩ false .wohnortaenderung = some .nichtGeregelt ∧
    eindruck131 ⟨2026, 3, 1⟩ .wohnortaenderung = some .besteht ∧ eindruck131 ⟨2026, 3, 1⟩ .behandlung = some .nichtGeregelt ∧
    abklaerung131 ⟨2026, 3, 1⟩ .wohnortaenderung .ja = some .besteht ∧ abklaerung131 ⟨2026, 3, 1⟩ .wohnortaenderung .nein = some .nichtGeregelt ∧
    abklaerung131 ⟨2026, 3, 1⟩ .wohnortaenderung .offen = some .offen ∧ abklaerung131 ⟨2026, 3, 1⟩ .behandlung .ja = some .nichtGeregelt ∧
    verstaendigungGericht131 ⟨2026, 3, 1⟩ true = some .besteht ∧ verstaendigungGericht131 ⟨2026, 3, 1⟩ false = some .nichtGeregelt ∧
    ergaenzendeAbklaerung131 ⟨2026, 3, 1⟩ true true = some .besteht ∧ ergaenzendeAbklaerung131 ⟨2026, 3, 1⟩ true false = some .ausgeschlossen ∧
    ergaenzendeAbklaerung131 ⟨2026, 3, 1⟩ false true = some .nichtGeregelt ∧
    eindruckInErstanhoerung131 ⟨2026, 3, 1⟩ true = some .besteht ∧ eindruckInErstanhoerung131 ⟨2026, 3, 1⟩ false = some .nichtGeregelt ∧
    fortsetzungNachBehandlung ⟨2026, 3, 1⟩ .behandlung true = some .besteht ∧ fortsetzungNachBehandlung ⟨2026, 3, 1⟩ .behandlung false = some .nichtGeregelt ∧
    fortsetzungNachBehandlung ⟨2026, 3, 1⟩ .fortpflanzungsunfaehigkeit true = some .nichtGeregelt ∧
    einleitung131 ⟨2026, 3, 1⟩ false true = some .besteht ∧ einleitung131 ⟨2026, 3, 1⟩ true false = some .besteht ∧
    einleitung131 ⟨2026, 3, 1⟩ false false = some .nichtGeregelt ∧ einleitung131 ⟨2023, 7, 13⟩ true false = some .besteht ∧
    einleitung131 ⟨2018, 6, 30⟩ true false = none ∧
    kostenteilung131 ⟨2026, 3, 1⟩ 500 (some 200) = some ⟨200, 300⟩ ∧ kostenteilung131 ⟨2026, 3, 1⟩ 500 none = none ∧
    kostenteilung131 ⟨2023, 7, 13⟩ 500 (some 200) = some ⟨200, 300⟩ ∧ kostenteilung131 ⟨2018, 6, 30⟩ 500 (some 200) = none ∧
    videoNach131 ⟨2026, 3, 1⟩ (.erstanhoerung .ja .ja .ja) = some .besteht ∧ videoNach131 ⟨2026, 3, 1⟩ (.erstanhoerung .ja .nein .ja) = some .nichtGeregelt ∧
    videoNach131 ⟨2026, 3, 1⟩ (.gutachten true .nein) = some .ausgeschlossen ∧ videoNach131 ⟨2026, 3, 1⟩ (.gutachten true .ja) = some .besteht ∧
    videoNach131 ⟨2026, 3, 1⟩ (.verhandlung .ja .ja .nein) = some .ausgeschlossen ∧ videoNach131 ⟨2026, 3, 1⟩ (.verhandlung .ja .ja .ja) = some .besteht ∧
    videoNach131 ⟨2023, 7, 13⟩ (.verhandlung .ja .ja .ja) = none := by decide

/-- Am Tag vor dem Beginn gibt keine Funktion ein Ergebnis (30. Juni 2018; § 131 Abs 4 Satz 2 erst ab 14. Juli 2023). -/
theorem ausstr_beginn130_131 :
    let d : Datum := ⟨2018, 6, 30⟩
    let e : Datum := ⟨2023, 7, 13⟩
    berichtAufAnordnung d true = none ∧ berichtEinschraenkbar d .nein = none ∧ auskunftVertretung d true .ja = none ∧
    vereinAlsRechtsbeistand d false .behandlung = none ∧ vereinAlsRechtsbeistand d false .fortpflanzungsunfaehigkeit = none ∧
    vereinAlsRechtsbeistand d false .wohnortaenderung = none ∧ sachverstaendigeAnzahl131 d .behandlung = none ∧ sachverstaendigeAnzahl131 d .fortpflanzungsunfaehigkeit = none ∧
    sachverstaendigeAnzahl131 d .wohnortaenderung = none ∧ eindruck131 d .wohnortaenderung = none ∧ eindruck131 d .behandlung = none ∧
    abklaerung131 d .wohnortaenderung .ja = none ∧ verstaendigungGericht131 d true = none ∧ ergaenzendeAbklaerung131 d true true = none ∧ eindruckInErstanhoerung131 d true = none ∧
    fortsetzungNachBehandlung d .behandlung true = none ∧ einleitung131 d true true = none ∧ videoNach131 e (.verhandlung .ja .ja .ja) = none := by decide

/-- Am ersten Geltungstag gibt jede Funktion ein Ergebnis (1. Juli bzw. 1. August 2018, 14. Juli 2023 oder, wo unverändert, 1. Jänner 2005). -/
theorem ausstr_erstertag130_131 :
    (berichtAufAnordnung ⟨2018, 7, 1⟩ true).isSome = true ∧ (berichtEinschraenkbar ⟨2018, 7, 1⟩ .nein).isSome = true ∧ (auskunftVertretung ⟨2018, 7, 1⟩ true .ja).isSome = true ∧
    (vereinAlsRechtsbeistand ⟨2018, 7, 1⟩ false .behandlung).isSome = true ∧ (vereinAlsRechtsbeistand ⟨2018, 7, 1⟩ false .fortpflanzungsunfaehigkeit).isSome = true ∧ (vereinAlsRechtsbeistand ⟨2018, 7, 1⟩ false .wohnortaenderung).isSome = true ∧
    (sachverstaendigeAnzahl131 ⟨2018, 7, 1⟩ .behandlung).isSome = true ∧ (sachverstaendigeAnzahl131 ⟨2018, 7, 1⟩ .fortpflanzungsunfaehigkeit).isSome = true ∧ (sachverstaendigeAnzahl131 ⟨2018, 7, 1⟩ .wohnortaenderung).isSome = true ∧
    (eindruck131 ⟨2018, 7, 1⟩ .wohnortaenderung).isSome = true ∧ (eindruck131 ⟨2018, 7, 1⟩ .behandlung).isSome = true ∧ (abklaerung131 ⟨2018, 7, 1⟩ .wohnortaenderung .ja).isSome = true ∧
    (verstaendigungGericht131 ⟨2018, 7, 1⟩ true).isSome = true ∧ (ergaenzendeAbklaerung131 ⟨2018, 7, 1⟩ true true).isSome = true ∧ (eindruckInErstanhoerung131 ⟨2018, 7, 1⟩ true).isSome = true ∧ (fortsetzungNachBehandlung ⟨2018, 7, 1⟩ .behandlung true).isSome = true ∧
    (einleitung131 ⟨2018, 7, 1⟩ true true).isSome = true ∧ (videoNach131 ⟨2023, 7, 14⟩ (.verhandlung .ja .ja .ja)).isSome = true := by decide

end AustrianLawLean.AussStrG.ErwachsenenvertretungKontrolle
