import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UGB.Schiffer
import AustrianLawLean.UGB.FrachtvertragSeetuechtigkeitLadeplatz
import AustrianLawLean.UGB.UmladungVerdeckLadezeit

/-!
# Seehandel: Form der Erklärungen, Liegegeld und Berechnung der Ladezeit (§§ 571 bis 576 UGB)

Fassung: RIS, geltende Fassung vom 17. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 571 (`NOR12022105`), § 572 (`NOR12022106`), § 573 (`NOR12022107`), § 574 (`NOR12022108`), § 575 (`NOR12022109`), § 576 (`NOR12022110`).

Fünftes Buch ‚Seehandel‘, Vierter Abschnitt ‚Frachtgeschäft zur Beförderung von Gütern‘, im Anschluss an Ladezeit, Überliegezeit und Wartepflicht (§§ 565 bis 570, Modul zu Umladung, Verdeck und Ladezeit); Inkrafttreten laut RIS: 1. 3. 1939. **Vorrang:** Die Hamburger Regeln (BGBl. Nr. 836/1993, für Österreich in Kraft seit 1. 8. 1994) gehen in ihrem Anwendungsbereich (Art. 2) vor. **Geltung (RIS, 17. 12. 2026):** Der RIS-Text der §§ 571 bis 576 trägt keinen Aufhebungs- und keinen Derogationsvermerk; die Konsolidierung nennt keine spätere Änderung. Zur Geltung des Fünften Buches insgesamt gilt, was im Kopf des Moduls zu den Allgemeinen Vorschriften des Seehandels (Paket 10, §§ 474 bis 480) belegt ist: formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w (nach der RIS-Anmerkung zu § 662 gibt es keine österreichischen Häfen), kein authentischer Text, Vermerke ‚aufgehoben‘ nur bei § 474 und ‚derogiert‘ bei § 521 und § 566 Abs 2. Das Modell rechnet nach dem RIS-Text. Modelliert ist die Formfreiheit der Erklärungen und die öffentliche Urkunde bei Weigerung (§ 571), die Bestimmung des Liegegeldes nach Vertrag oder billigem Ermessen samt den zu berücksichtigenden Umständen (§ 572), welche Tage bei der Berechnung von Lade- und Überliegezeit in Ansatz kommen (§ 573), wann bei Verhinderung Liegegeld gebührt (§ 574), der Vorrang abweichender Verordnungen und Ortsgebräuche (§ 575) und der Fall des ausbedungenen Endtags (§ 576). Wo der Text schweigt, ist das Ergebnis `offen` oder `none`, nie `nein`; ‚nein‘ steht nur, wo der Text es bestimmt oder eine notwendige Bedingung feststehend fehlt.

Zitate:
* **§ 571 UGB:**
  * § 571 Satz 1: „Die in den §§ 569, 570 bezeichneten Erklärungen des Verfrachters sind an keine besondere Form gebunden.“
  * § 571 Satz 2: „Weigert sich der Befrachter, den Empfang einer solchen Erklärung in genügender Weise zu bescheinigen, so ist der Verfrachter befugt, eine öffentliche Urkunde darüber auf Kosten des Befrachters errichten zu lassen.“
* **§ 572 UGB:**
  * § 572 Abs 1: „Das Liegegeld ist, wenn es nicht durch Vertrag bestimmt ist, nach billigem Ermessen zu bestimmen.“
  * § 572 Abs 2: „Hierbei ist auf die näheren Umstände des Falles, insbesondere auf die Heuerbeträge und die Unterhaltskosten der Schiffsbesatzung, sowie auf den dem Verfrachter entgehenden Frachtverdienst Rücksicht zu nehmen.“
* **§ 573 UGB:**
  * § 573 Abs 1: „Bei der Berechnung der Lade- und Überliegezeit werden die Tage in ununterbrochen fortlaufender Reihenfolge gezählt; insbesondere kommen in Ansatz die Sonntage und die Feiertage sowie diejenigen Tage, an welchen der Befrachter durch Zufall die Ladung zu liefern verhindert ist.“
  * § 573 Abs 2 Satz 1: „Nicht in Ansatz kommen jedoch die Tage, an denen durch Wind und Wetter oder durch irgendeinen anderen Zufall entweder“
  * § 573 Abs 2 Z 1: „die Lieferung nicht nur der bedungenen, sondern jeder Art von Ladung an das Schiff oder“
  * § 573 Abs 2 Z 2: „die Übernahme der Ladung“
  * § 573 Abs 2 Schlussteil: „verhindert ist.“
* **§ 574 UGB:**
  * § 574 Satz 1: „Für die Tage, die der Verfrachter wegen Verhinderung der Lieferung jeder Art von Ladung länger warten muß, gebührt ihm Liegegeld, selbst wenn die Verhinderung während der Ladezeit eintritt.“
  * § 574 Satz 2: „Dagegen ist für die Tage, die er wegen Verhinderung der Übernahme der Ladung länger warten muß, Liegegeld nicht zu entrichten, selbst wenn die Verhinderung während der Überliegezeit eintritt.“
* **§ 575 UGB:**
  * § 575: „Sind für die Dauer der Ladezeit nach § 568 die örtlichen Verordnungen oder der Ortsgebrauch maßgebend, so kommen bei der Berechnung der Ladezeit die Vorschriften der §§ 573, 574 nur insoweit zur Anwendung, als die örtlichen Verordnungen oder der Ortsgebrauch nichts Abweichendes bestimmen.“
* **§ 576 UGB:**
  * § 576: „Hat sich der Verfrachter ausbedungen, daß die Abladung bis zu einem bestimmten Tage beendigt sein muß, so wird er durch die Verhinderung der Lieferung jeder Art von Ladung (§ 573, Abs. 2, Nr. 1) zum längeren Warten nicht verpflichtet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 17. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 571, § 572, § 573, § 574, § 575 und § 576 (je 0 Treffer). Nicht abgefragt: VwGH und VfGH. Zu diesen Paragraphen keine Rechtssätze gefunden (0 Treffer heißt nur: unter „UGB §571“ bis „UGB §576“ ist im RIS nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmungen anders zitiert, ist nicht geprüft).

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt (keine Rechtssätze).

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 571 Satz 1 nennt die ‚in den §§ 569, 570 bezeichneten Erklärungen des Verfrachters‘: Das sind die Erklärung, dass die Ladezeit abgelaufen sei, die Erklärung des Tages, an dem er sie für abgelaufen hält (§ 569 Abs 2), und die Erklärung, nicht länger zu warten (§ 570). Für andere Erklärungen sagt § 571 nichts (`offen`). Was eine ‚genügende‘ Bescheinigung nach Satz 2 ist, sagt der Text nicht; das Modell nimmt die Weigerung, in genügender Weise zu bescheinigen, als Wertung der Eingabe.
* § 572 Abs 2 sagt, bei der Bestimmung nach billigem Ermessen sei auf die näheren Umstände, ‚insbesondere‘ die Heuerbeträge, die Unterhaltskosten und den entgehenden Frachtverdienst, Rücksicht zu nehmen. Das Gewicht der Umstände und die Höhe bestimmt der Text nicht; das Modell nennt nur, was zu berücksichtigen ist (`rueckSichtZuNehmen`), und rechnet keinen Betrag aus.
* § 573 Abs 1 sagt, Sonntage, Feiertage und Tage, an denen der Befrachter durch Zufall die Ladung zu liefern verhindert ist, kämen ‚in Ansatz‘. Abs 2 nimmt Tage der Verhinderung jeder Art von Ladung und der Übernahme aus. Das Modell liest Abs 1 für die bedungene Ladung (nur diese Ladung verhindert) als ‚kommt in Ansatz‘ und Abs 2 als Ausnahme für die dort genannten Verhinderungen. **Lesart des Modells:** Die Verhinderung nur der bedungenen Ladung (nicht jeder Art) lässt den Tag in Ansatz kommen, die Verhinderung jeder Art von Ladung oder der Übernahme nicht; der Satz `in_ansatz_gdw` zeigt es.
* Verhältnis von § 573 Abs 1 zum Ende der Lade- und Überliegezeit: Dass Sonntage und Feiertage ‚in Ansatz‘ kommen und die Tage ‚in ununterbrochen fortlaufender Reihenfolge gezählt‘ werden, regelt das Zählen der Tage. Ob es auch ausschließt, dass ein auf einen freien Tag fallendes Ende der Lade- oder Überliegezeit auf den nächsten Werktag rückt (Art 5 EuFrÜb), sagt der Wortlaut nicht; der Gedanke, dass die Zeit an einem Sonn- oder Feiertag enden kann und nicht verschoben wird, liegt nahe, ist aber Auslegung, und § 570 Abs 3 ordnet die ununterbrochene Zählung ausdrücklich nur für die drei Tage der Erklärung an. **Offene Lesart:** Das Modell lässt die Verschiebung offen (Ende ohne und mit Verschiebung, dazwischen `offen`; Modul zu Umladung, Verdeck und Ladezeit, `UmladungVerdeckLadezeit.nachAblaufLadezeit`) und entscheidet sie hier nicht.
* § 573 Abs 2 sagt ‚durch Wind und Wetter oder durch irgendeinen anderen Zufall‘; Verschulden eines Beteiligten ist damit nicht ausdrücklich ausgeschlossen oder eingeschlossen. Das Modell nimmt die Verhinderung als Wertung (`ja` heißt: durch Zufall verhindert).
* § 574 sagt nichts für den Fall, dass an demselben Tag die Lieferung jeder Art von Ladung und die Übernahme verhindert sind: Satz 1 gibt dann Liegegeld, Satz 2 verneint es. Das Modell gibt dann `offen` (Satz `liegegeld_beide_offen`).
* § 575 sagt, die §§ 573, 574 kämen ‚nur insoweit‘ zur Anwendung, als die Verordnungen oder der Ortsgebrauch nichts Abweichendes bestimmen: Wie weit eine abweichende Bestimmung reicht, bestimmt der Text nicht; das Modell nimmt die Wertung ‚weicht ab‘ als Eingabe für die Frage selbst und rechnet keine Teilanwendung.
* § 576 betrifft den Fall, dass der Verfrachter sich ausbedungen hat, dass die Abladung bis zu einem bestimmten Tage beendigt sein muss. Was ohne einen solchen Endtag gilt, sagt der Paragraph nicht; das Modell gibt dann `offen`.

## Befunde

* **Form (`erklaerung_formfrei_gdw`, `urkunde_kosten_gdw`):** Die Erklärungen nach §§ 569 und 570 sind formfrei; bei Weigerung, den Empfang zu bescheinigen, darf der Verfrachter eine öffentliche Urkunde auf Kosten des Befrachters errichten lassen.
* **Liegegeld (`liegegeld_bestimmung_gdw`, `ruecksicht_gdw`):** Das Liegegeld bestimmt der Vertrag; sonst gilt billiges Ermessen mit Rücksicht auf die näheren Umstände, die Heuerbeträge, die Unterhaltskosten und den entgehenden Frachtverdienst.
* **Berechnung der Ladezeit (`in_ansatz_gdw`, `tage_in_ansatz_spanne`):** Die Tage zählen ununterbrochen; ein Tag kommt nicht in Ansatz, wenn die Lieferung jeder Art von Ladung oder die Übernahme durch Zufall verhindert ist. Sonntage, Feiertage und die Verhinderung nur der bedungenen Ladung wirken im Modell nicht (die Eingaben gehen nicht in `inAnsatz` ein, was zwei eigens als `rfl` gekennzeichnete Sätze festhalten); ob das Ende der Zeit auf einem freien Tag verschoben wird, bleibt offen (siehe Spannungen).
* **Liegegeld bei Verhinderung (`liegegeld_verhinderung_gdw`, `liegegeld_beide_offen`):** Bei Verhinderung der Lieferung jeder Art von Ladung gebührt Liegegeld, bei Verhinderung der Übernahme nicht, unabhängig davon, ob die Verhinderung in die Ladezeit oder die Überliegezeit fällt (der Abschnitt geht im Modell nicht ein, `rfl`-Satz).
* **Verordnung, Ortsgebrauch und Endtag (`anwendung_575_gdw`, `warten_576_gdw`):** Die §§ 573 und 574 weichen vor abweichenden Verordnungen und Ortsgebräuchen; bei ausbedungenem Endtag verpflichtet die Verhinderung der Lieferung jeder Art von Ladung nicht zum längeren Warten.

**Annahmen:**
* Beträge in ganzen Cent; das Liegegeld ist nur dann ein Betrag, wenn der Vertrag es bestimmt, sonst nicht angegeben (`none`, nie null). Tatsachen (Vertragsinhalt, Quelle der Ladezeit, Sonntag oder Feiertag) sind Pflichteingaben ohne Voreinstellung. Ungewisse Tatsachen sind Wertungen: Die Voreinstellung `.offen` haben nur die drei Verhinderungen eines Tages in `Tagesumstand`; Weigerung und abweichende Bestimmung sind Pflichteingaben ohne Vorgabewert (der Aufrufer übergibt `.offen`, wo nichts feststeht).
* Alle Aussagen gelten nach dem RIS-Text der geltenden Fassung; zur Geltung des Fünften Buches siehe den Absatz ‚Geltung‘ im Kopf.

## Nicht modelliert

* Die Rechnung des Endes der Ladezeit und der Überliegezeit über die gezählten Tage (Modul zu Umladung, Verdeck und Ladezeit, §§ 567 bis 570), die Höhe eines Liegegeldes nach billigem Ermessen (der Text nennt nur die Kriterien, keine Formel), die Einzelheiten der ‚genügenden‘ Bescheinigung und der Form der öffentlichen Urkunde (Beurkundungsrecht außerhalb des Seehandels) und die Folgen abweichender Verordnungen im Einzelnen (Inhalt der Verordnung, nicht abgefragt).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 571 bis 576 UGB (Seehandel, Frachtgeschäft: Formfreiheit der Erklärungen des Verfrachters, Liegegeld, Berechnung der Lade- und Überliegezeit, Verhinderung, Verordnung und Ortsgebrauch, ausbedungener Endtag) | `erklaerung_formfrei_gdw`, `urkunde_kosten_gdw`, `liegegeld_bestimmung_gdw`, `ruecksicht_gdw`, `in_ansatz_gdw`, `tage_in_ansatz_spanne`, `liegegeld_verhinderung_gdw`, `anwendung_575_gdw`, `warten_576_gdw`

namespace AustrianLawLean.UGB.LiegegeldLadezeitBerechnung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.Schiffer (nurJa)
open AustrianLawLean.UGB.FrachtvertragSeetuechtigkeitLadeplatz (Kostentraeger)
open AustrianLawLean.UGB.UmladungVerdeckLadezeit (Ladezeitquelle)

/-! ## § 571: Form der Erklärungen -/

/-- Welche Erklärung des Verfrachters gemeint ist. -/
inductive Erklaerung where
  /-- Die Erklärung, dass die Ladezeit abgelaufen sei, oder des Tages, an dem er sie für abgelaufen hält (§ 569). -/
  | ladezeitAbgelaufen
  /-- Die Erklärung, nicht länger zu warten (§ 570). -/
  | nichtLaengerWarten
  /-- Jede andere Erklärung: § 571 sagt dazu nichts. -/
  | andere
  deriving DecidableEq, Repr

/-- § 571 Satz 1: Die in den §§ 569, 570 bezeichneten Erklärungen des Verfrachters sind an keine besondere Form gebunden: Bei diesen Erklärungen ist keine besondere Form erforderlich (`nein`); für andere Erklärungen sagt der Text nichts (`offen`).
    @key p571/t1/satz1 -/
def besondereFormErforderlich (e : Erklaerung) : Wertung :=
  match e with
  | .andere => .offen
  | _ => .nein

/-- **Befund (§ 571 Satz 1):** Keine besondere Form ist erforderlich genau bei den Erklärungen nach §§ 569, 570; sonst offen, nie `ja`. -/
theorem erklaerung_formfrei_gdw (e : Erklaerung) :
    (besondereFormErforderlich e = .nein ↔ e ≠ .andere) ∧ besondereFormErforderlich e ≠ .ja := by
  cases e <;> simp [besondereFormErforderlich]

/-- § 571 Satz 2: Weigert sich der Befrachter, den Empfang einer solchen Erklärung in genügender Weise zu bescheinigen, so ist der Verfrachter befugt, eine öffentliche Urkunde darüber auf Kosten des Befrachters errichten zu lassen: Die Befugnis besteht (`ja`) bei einer Erklärung nach §§ 569, 570 und feststehender Weigerung; sonst `offen`.
    @key p571/t1/satz2 -/
def befugnisOeffentlicheUrkunde (e : Erklaerung) (weigerung : Wertung) : Wertung :=
  match e with
  | .andere => .offen
  | _ => nurJa weigerung

/-- Wer die Kosten der öffentlichen Urkunde trägt: der Befrachter, wenn die Befugnis besteht (§ 571 Satz 2); sonst steht es nicht fest. -/
def urkundeKosten (e : Erklaerung) (weigerung : Wertung) : Kostentraeger :=
  if befugnisOeffentlicheUrkunde e weigerung = .ja then .befrachter else .offen

/-- **Befund (§ 571 Satz 2):** Die Befugnis besteht genau bei einer Erklärung nach §§ 569, 570 und feststehender Weigerung; dann trägt der Befrachter die Kosten, sonst steht der Träger nicht fest; die Befugnis ist nie `nein`. -/
theorem urkunde_kosten_gdw (e : Erklaerung) (w : Wertung) :
    (befugnisOeffentlicheUrkunde e w = .ja ↔ e ≠ .andere ∧ w = .ja) ∧ befugnisOeffentlicheUrkunde e w ≠ .nein ∧
    (urkundeKosten e w = .befrachter ↔ befugnisOeffentlicheUrkunde e w = .ja) ∧
    (befugnisOeffentlicheUrkunde e w ≠ .ja → urkundeKosten e w = .offen) := by
  cases e <;> cases w <;> simp [befugnisOeffentlicheUrkunde, urkundeKosten, nurJa]

/-! ## § 572: Bestimmung des Liegegeldes -/

/-- Wie das Liegegeld bestimmt wird (§ 572 Abs 1). -/
inductive LiegegeldBestimmung where
  /-- Durch Vertrag, in Cent. -/
  | vertrag (cent : Nat)
  /-- Nicht durch Vertrag bestimmt: nach billigem Ermessen. -/
  | billigesErmessen
  deriving DecidableEq, Repr

/-- Was bei der Bestimmung nach billigem Ermessen zu berücksichtigen ist (§ 572 Abs 2). -/
inductive Umstand where
  | naehereUmstaende
  | heuerbetraege
  | unterhaltskostenDerBesatzung
  | entgehenderFrachtverdienst
  deriving DecidableEq, Repr

/-- § 572 Abs 1: Das Liegegeld ist, wenn es nicht durch Vertrag bestimmt ist, nach billigem Ermessen zu bestimmen: Der Betrag steht fest (`some`), wenn der Vertrag ihn bestimmt; sonst ist er nicht angegeben (`none`, nie null).
    @key p572/abs1 -/
def liegegeldBetrag (b : LiegegeldBestimmung) : Option Nat :=
  match b with
  | .vertrag c => some c
  | .billigesErmessen => none

/-- § 572 Abs 2: Bei der Bestimmung nach billigem Ermessen ist auf die näheren Umstände des Falles, insbesondere auf die Heuerbeträge und die Unterhaltskosten der Schiffsbesatzung, sowie auf den dem Verfrachter entgehenden Frachtverdienst Rücksicht zu nehmen (`ja`); bei vertraglicher Bestimmung sagt § 572 dazu nichts (`offen`).
    @key p572/abs2 -/
def rueckSichtZuNehmen (b : LiegegeldBestimmung) (_u : Umstand) : Wertung :=
  match b with
  | .vertrag _ => .offen
  | .billigesErmessen => .ja

/-- **Befund (§ 572 Abs 1):** Der Betrag steht genau bei vertraglicher Bestimmung fest und ist sonst nicht angegeben. -/
theorem liegegeld_bestimmung_gdw (b : LiegegeldBestimmung) :
    (∀ c, liegegeldBetrag b = some c ↔ b = .vertrag c) ∧ (liegegeldBetrag b = none ↔ b = .billigesErmessen) := by
  cases b <;> simp [liegegeldBetrag]

/-- **Befund (§ 572 Abs 2):** Alle vier Umstände sind bei der Bestimmung nach billigem Ermessen zu berücksichtigen; bei vertraglicher Bestimmung steht nichts fest (`offen`, nie `nein`). -/
theorem ruecksicht_gdw (b : LiegegeldBestimmung) (u : Umstand) :
    (rueckSichtZuNehmen b u = .ja ↔ b = .billigesErmessen) ∧ rueckSichtZuNehmen b u ≠ .nein := by
  cases b <;> simp [rueckSichtZuNehmen]

/-! ## § 573: Berechnung der Lade- und Überliegezeit -/

/-- Die Umstände eines Tages der Lade- oder Überliegezeit (§ 573). -/
structure Tagesumstand where
  /-- Der Tag ist ein Sonntag oder Feiertag (Tatsache; ohne Einfluss). -/
  sonntagOderFeiertag : Bool
  /-- Der Befrachter ist durch Zufall verhindert, die bedungene Ladung zu liefern (Abs 1; ohne Einfluss, wenn nicht jede Art verhindert ist). -/
  bedungeneLadungVerhindert : Wertung := .offen
  /-- Durch Wind und Wetter oder einen anderen Zufall ist die Lieferung jeder Art von Ladung an das Schiff verhindert (Abs 2 Z 1). -/
  lieferungJederArtVerhindert : Wertung := .offen
  /-- Durch Wind und Wetter oder einen anderen Zufall ist die Übernahme der Ladung verhindert (Abs 2 Z 2). -/
  uebernahmeVerhindert : Wertung := .offen

/-- § 573 Abs 1 und 2: Die Tage werden ununterbrochen fortlaufend gezählt; nicht in Ansatz kommen die Tage, an denen die Lieferung jeder Art von Ladung oder die Übernahme der Ladung verhindert ist. Ein Tag kommt in Ansatz (`ja`), wenn beide Verhinderungen feststehend fehlen; er kommt nicht in Ansatz (`nein`), wenn eine davon feststeht; sonst `offen`.
    @key p573/abs1, p573/abs2/satz1, p573/abs2/z1, p573/abs2/z2, p573/abs2/s1 -/
def inAnsatz (u : Tagesumstand) : Wertung :=
  Wertung.nicht (Wertung.oder u.lieferungJederArtVerhindert u.uebernahmeVerhindert)

/-- **Befund (§ 573):** Ein Tag kommt in Ansatz genau, wenn weder die Lieferung jeder Art von Ladung noch die Übernahme verhindert ist; er kommt nicht in Ansatz genau, wenn eine von beiden feststehend verhindert ist. -/
theorem in_ansatz_gdw (u : Tagesumstand) :
    (inAnsatz u = .ja ↔ u.lieferungJederArtVerhindert = .nein ∧ u.uebernahmeVerhindert = .nein) ∧
    (inAnsatz u = .nein ↔ u.lieferungJederArtVerhindert = .ja ∨ u.uebernahmeVerhindert = .ja) := by
  obtain ⟨_, a, b, c⟩ := u
  cases a <;> cases b <;> cases c <;> simp [inAnsatz, Wertung.oder, Wertung.nicht]

/-- Entfaltet die Definition (`rfl`): Sonntage und Feiertage kommen in Ansatz, ob der Tag ein Sonntag oder Feiertag ist, geht nicht in `inAnsatz` ein (§ 573 Abs 1: vom Text verlangte Unerheblichkeit). Keine Aussage darüber, ob das Ende der Zeit auf einem freien Tag verschoben wird (siehe Spannungen). -/
theorem in_ansatz_sonntag_feiertag_unerheblich (u : Tagesumstand) (b : Bool) :
    inAnsatz { u with sonntagOderFeiertag := b } = inAnsatz u := rfl

/-- Entfaltet die Definition (`rfl`): Die Verhinderung nur der bedungenen Ladung geht nicht in `inAnsatz` ein; der Tag kommt dennoch in Ansatz, solange nicht jede Art von Ladung oder die Übernahme verhindert ist (§ 573 Abs 1, vom Text verlangte Unerheblichkeit). -/
theorem in_ansatz_bedungene_ladung_unerheblich (u : Tagesumstand) (w : Wertung) :
    inAnsatz { u with bedungeneLadungVerhindert := w } = inAnsatz u := rfl

/-- Wie viele Tage der Reihe in Ansatz kommen: die Zahl der sicher in Ansatz kommenden Tage und die Zahl der möglicherweise (nicht feststehend ausgenommenen) in Ansatz kommenden Tage (§ 573). -/
def tageInAnsatz (tage : List Tagesumstand) : Nat × Nat :=
  ((tage.filter fun u => inAnsatz u == .ja).length, (tage.filter fun u => inAnsatz u != .nein).length)

/-- **Befund (§ 573):** Die sicheren Tage sind nie mehr als die möglichen; ein vorangestellter Tag mit feststehender Verhinderung (`inAnsatz u = .nein`) ändert keine der beiden Zahlen. -/
theorem tage_in_ansatz_spanne (tage : List Tagesumstand) :
    (tageInAnsatz tage).1 ≤ (tageInAnsatz tage).2 ∧
    (∀ u, inAnsatz u = .nein → tageInAnsatz (u :: tage) = tageInAnsatz tage) := by
  refine ⟨?_, fun u hu => ?_⟩
  · unfold tageInAnsatz
    simp only
    induction tage with
    | nil => simp
    | cons u t ih =>
      cases h : inAnsatz u <;> simp [h, List.length_cons] <;> omega
  · simp [tageInAnsatz, hu]

/-! ## § 574: Liegegeld bei Verhinderung -/

/-- In welchem Abschnitt die Verhinderung eintritt (§ 574: ‚selbst wenn‘). -/
inductive Abschnitt where
  | ladezeit
  | ueberliegezeit
  deriving DecidableEq, Repr

/-- § 574: Für die Tage, die der Verfrachter wegen Verhinderung der Lieferung jeder Art von Ladung länger warten muss, gebührt ihm Liegegeld, selbst wenn die Verhinderung während der Ladezeit eintritt (Satz 1: `ja`); für die Tage wegen Verhinderung der Übernahme der Ladung ist Liegegeld nicht zu entrichten, selbst wenn sie während der Überliegezeit eintritt (Satz 2: `nein`). Sind beide Verhinderungen oder keine feststehend, sagt der Text nichts (`offen`). Der Abschnitt (Ladezeit oder Überliegezeit) ist ohne Einfluss.
    @key p574/t1/satz1, p574/t1/satz2 -/
def liegegeldBeiVerhinderung (lieferungJederArt uebernahme : Wertung) (_abschnitt : Abschnitt) : Wertung :=
  match lieferungJederArt, uebernahme with
  | .ja, .nein => .ja
  | .nein, .ja => .nein
  | _, _ => .offen

/-- **Befund (§ 574):** Liegegeld gebührt genau, wenn nur die Lieferung jeder Art von Ladung verhindert ist, und gebührt nicht genau, wenn nur die Übernahme verhindert ist. -/
theorem liegegeld_verhinderung_gdw (l u : Wertung) (a : Abschnitt) :
    (liegegeldBeiVerhinderung l u a = .ja ↔ l = .ja ∧ u = .nein) ∧
    (liegegeldBeiVerhinderung l u a = .nein ↔ l = .nein ∧ u = .ja) := by
  cases l <;> cases u <;> simp [liegegeldBeiVerhinderung]

/-- Entfaltet die Definition (`rfl`): Ob die Verhinderung in die Ladezeit oder die Überliegezeit fällt, geht nicht in `liegegeldBeiVerhinderung` ein (§ 574 ‚selbst wenn‘, vom Text verlangte Unerheblichkeit). -/
theorem liegegeld_phase_unerheblich (l u : Wertung) :
    liegegeldBeiVerhinderung l u .ladezeit = liegegeldBeiVerhinderung l u .ueberliegezeit := rfl

/-- **Befund (§ 574):** Sind an demselben Tag die Lieferung jeder Art von Ladung und die Übernahme verhindert, sagt der Text nichts: `offen`. -/
theorem liegegeld_beide_offen (a : Abschnitt) : liegegeldBeiVerhinderung .ja .ja a = .offen := by
  cases a <;> rfl

/-! ## § 575: Verordnung und Ortsgebrauch -/

/-- § 575: Sind für die Dauer der Ladezeit die örtlichen Verordnungen oder der Ortsgebrauch maßgebend (§ 568), so kommen die §§ 573, 574 nur insoweit zur Anwendung, als diese nichts Abweichendes bestimmen. Die §§ 573, 574 gelten bei Verordnung oder Ortsgebrauch (`ja`), wenn die Bestimmungen feststehend nicht abweichen, und gelten nicht (`nein`), soweit eine abweichende Bestimmung feststeht; bei anderer Quelle sagt § 575 nichts (`offen`).
    @key p575/t1 -/
def anwendungDer573Und574 (quelle : Ladezeitquelle) (weichtAb : Wertung) : Wertung :=
  match quelle with
  | .verordnung => Wertung.nicht weichtAb
  | .ortsgebrauch => Wertung.nicht weichtAb
  | _ => .offen

/-- **Befund (§ 575):** Bei Verordnung oder Ortsgebrauch gelten §§ 573, 574 genau, wenn keine abweichende Bestimmung besteht, und gelten nicht genau, wenn eine besteht; bei Vertrag oder angemessener Frist sagt § 575 nichts. -/
theorem anwendung_575_gdw (q : Ladezeitquelle) (w : Wertung) :
    (anwendungDer573Und574 q w = .ja ↔ (q = .verordnung ∨ q = .ortsgebrauch) ∧ w = .nein) ∧
    (anwendungDer573Und574 q w = .nein ↔ (q = .verordnung ∨ q = .ortsgebrauch) ∧ w = .ja) ∧
    ((q = .vertrag ∨ q = .angemesseneFrist) → anwendungDer573Und574 q w = .offen) := by
  cases q <;> cases w <;> simp [anwendungDer573Und574, Wertung.nicht]

/-! ## § 576: Ausbedungener Endtag -/

/-- § 576: Hat sich der Verfrachter ausbedungen, dass die Abladung bis zu einem bestimmten Tage beendigt sein muss, so wird er durch die Verhinderung der Lieferung jeder Art von Ladung zum längeren Warten nicht verpflichtet (`nein`); ohne ausbedungenen Endtag oder ohne feststehende Verhinderung sagt der Text nichts (`offen`).
    @key p576/t1 -/
def laengeresWartenDurchVerhinderung (endtagAusbedungen : Bool) (lieferungJederArtVerhindert : Wertung) : Wertung :=
  if endtagAusbedungen ∧ lieferungJederArtVerhindert = .ja then .nein else .offen

/-- **Befund (§ 576):** Zum längeren Warten verpflichtet die Verhinderung nicht genau, wenn der Endtag ausbedungen und die Lieferung jeder Art von Ladung feststehend verhindert ist; sonst `offen`, nie `ja`. -/
theorem warten_576_gdw (b : Bool) (w : Wertung) :
    (laengeresWartenDurchVerhinderung b w = .nein ↔ b = true ∧ w = .ja) ∧ laengeresWartenDurchVerhinderung b w ≠ .ja := by
  cases b <;> cases w <;> simp [laengeresWartenDurchVerhinderung]

/-- **Beispiele (§§ 571 bis 576):** Zwei Tage, einer frei, einer mit verhinderter Übernahme; Liegegeld nach Vertrag in Cent. -/
theorem berechnung_beispiele :
    besondereFormErforderlich .ladezeitAbgelaufen = .nein ∧ befugnisOeffentlicheUrkunde .nichtLaengerWarten .ja = .ja ∧
    befugnisOeffentlicheUrkunde .nichtLaengerWarten .offen = .offen ∧ urkundeKosten .nichtLaengerWarten .ja = .befrachter ∧
    liegegeldBetrag (.vertrag 5000) = some 5000 ∧ liegegeldBetrag .billigesErmessen = none ∧
    rueckSichtZuNehmen .billigesErmessen .heuerbetraege = .ja ∧
    inAnsatz { sonntagOderFeiertag := true, lieferungJederArtVerhindert := .nein, uebernahmeVerhindert := .nein } = .ja ∧
    inAnsatz { sonntagOderFeiertag := false, lieferungJederArtVerhindert := .nein, uebernahmeVerhindert := .ja } = .nein ∧
    inAnsatz { sonntagOderFeiertag := false } = .offen ∧
    tageInAnsatz [{ sonntagOderFeiertag := true, lieferungJederArtVerhindert := .nein, uebernahmeVerhindert := .nein },
      { sonntagOderFeiertag := false, lieferungJederArtVerhindert := .ja, uebernahmeVerhindert := .nein },
      { sonntagOderFeiertag := false, lieferungJederArtVerhindert := .nein, uebernahmeVerhindert := .ja },
      { sonntagOderFeiertag := false }] = (1, 2) ∧
    liegegeldBeiVerhinderung .ja .nein .ladezeit = .ja ∧ liegegeldBeiVerhinderung .nein .ja .ueberliegezeit = .nein ∧
    anwendungDer573Und574 .ortsgebrauch .nein = .ja ∧ anwendungDer573Und574 .verordnung .ja = .nein ∧
    laengeresWartenDurchVerhinderung true .ja = .nein ∧ laengeresWartenDurchVerhinderung false .ja = .offen := by
  decide +kernel

end AustrianLawLean.UGB.LiegegeldLadezeitBerechnung
