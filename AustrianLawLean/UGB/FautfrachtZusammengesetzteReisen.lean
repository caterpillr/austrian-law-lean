import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UGB.Schiffer
import AustrianLawLean.UGB.WartezeitRuecktrittFautfracht

/-!
# Seehandel: Fautfracht bei zusammengesetzten Reisen und Ausbleiben der Ladung (§§ 583 bis 585 UGB)

Fassung: RIS, geltende Fassung vom 17. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 583 (`NOR12022117`), § 584 (`NOR12022118`), § 585 (`NOR12022119`).

Fünftes Buch ‚Seehandel‘, Vierter Abschnitt ‚Frachtgeschäft zur Beförderung von Gütern‘, im Anschluss an den Rücktritt des Befrachters gegen Fautfracht (§§ 577 bis 582, Modul zu Teilladung, Wartezeit und Rücktritt); Inkrafttreten laut RIS: 1. 3. 1939. **Vorrang:** Die Hamburger Regeln (BGBl. Nr. 836/1993, für Österreich in Kraft seit 1. 8. 1994) gehen in ihrem Anwendungsbereich (Art. 2) vor. **Geltung (RIS, 17. 12. 2026):** Der RIS-Text der §§ 583 bis 585 trägt keinen Aufhebungs- und keinen Derogationsvermerk; die Konsolidierung nennt keine spätere Änderung. Zur Geltung des Fünften Buches insgesamt gilt, was im Kopf des Moduls zu den Allgemeinen Vorschriften des Seehandels (Paket 10, §§ 474 bis 480) belegt ist: formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w (nach der RIS-Anmerkung zu § 662 gibt es keine österreichischen Häfen), kein authentischer Text, Vermerke ‚aufgehoben‘ nur bei § 474 und ‚derogiert‘ bei § 521 und § 566 Abs 2. Das Modell rechnet nach dem RIS-Text. Modelliert ist, wann bei Rückladung oder Anfahrt zwei Dritteile der Fracht als Fautfracht gelten (§ 583), wann bei anderen zusammengesetzten Reisen von der vollen Fracht ein angemessener Bruchteil abgezogen wird und wie weit (§ 584), und dass der Verfrachter bei ausbleibender Ladung nicht mehr gebunden ist und dieselben Ansprüche wie bei Rücktritt hat (§ 585). Wo der Text schweigt, ist das Ergebnis `offen` oder `none`, nie `nein`; ‚nein‘ steht nur, wo der Text es bestimmt oder eine notwendige Bedingung feststehend fehlt.

Zitate:
* **§ 583 UGB:**
  * § 583: „Der Befrachter ist statt der vollen Fracht nur zwei Dritteile als Fautfracht zu zahlen verpflichtet, wenn das Schiff zugleich auf Rückladung verfrachtet ist oder in Ausführung des Vertrags zur Einnahme der Ladung eine Fahrt aus einem anderen Hafen zu machen hat und in diesen beiden Fällen der Rücktritt früher erklärt wird, als die Rückreise oder die Reise aus dem Abladungshafen im Sinne des § 580 angetreten ist.“
* **§ 584 UGB:**
  * § 584 Abs 1: „Bei anderen zusammengesetzten Reisen erhält der Verfrachter, wenn der Befrachter den Rücktritt erklärt, bevor in Bezug auf den letzten Reiseabschnitt die Reise im Sinne des § 580 angetreten ist, als Fautfracht zwar die volle Fracht, es kommt von dieser jedoch ein angemessener Bruchteil in Abzug, sofern die Umstände die Annahme begründen, daß der Verfrachter infolge der Aufhebung des Vertrags Kosten erspart und Gelegenheit zu anderweitigem Frachtverdienste gehabt habe.“
  * § 584 Abs 2: „Der Abzug darf in keinem Falle die Hälfte der Fracht übersteigen.“
* **§ 585 UGB:**
  * § 585: „Liefert der Befrachter bis zum Ablauf der Wartezeit keine Ladung, so ist der Verfrachter an seine Verpflichtungen aus dem Vertrage nicht länger gebunden und befugt, gegen den Befrachter dieselben Ansprüche geltend zu machen, welche ihm zugestanden haben würden, wenn der Befrachter von dem Vertrage zurückgetreten wäre (§§ 580, 583, 584).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 17. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 583, § 584 und § 585 (je 0 Treffer). Nicht abgefragt: VwGH und VfGH. Zu diesen Paragraphen keine Rechtssätze gefunden (0 Treffer heißt nur: unter „UGB §583“ bis „UGB §585“ ist im RIS nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmungen anders zitiert, ist nicht geprüft).

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt (keine Rechtssätze).

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 583 sagt, der Befrachter sei ‚statt der vollen Fracht nur zwei Dritteile als Fautfracht‘ zu zahlen verpflichtet. Nach § 580 Abs 1 beträgt die Fautfracht aber die Hälfte der bedungenen Fracht, und § 582 Abs 1 verlangt nach dem Antritt der Reise die volle Fracht. Wie zwei Dritteile ‚statt der vollen Fracht‘ zur Hälfte nach § 580 Abs 1 stehen (ob § 583 die Hälfte verdrängt, ergänzt oder anders gemeint ist), sagt der Text nicht. Gegen eine Aufteilung nach der Art der Reise spricht § 580 Abs 1 (‚sei diese eine einfache oder eine zusammengesetzte‘); für sie sprechen ‚statt der vollen Fracht nur‘ (§ 583), ‚Bei anderen zusammengesetzten Reisen‘ (§ 584) und die Aufzählung ‚§§ 580, 583, 584‘ in § 585. **Offene Lesart:** Das Modell rechnet § 580 Abs 1, § 583 und § 584 je für sich (Modul zu Teilladung, Wartezeit und Rücktritt für § 580) und führt keine Rangfolge ein; die Wertungen `zweiDrittelFall` und `abzugsfall` zeigen nur, ob die Voraussetzungen der jeweiligen Vorschrift vorliegen. Für dieselbe zusammengesetzte Reise können die Beträge nach den drei Vorschriften verschieden sein (`fautfracht_konkurrenz_beispiel`).
* § 583 sagt ‚in diesen beiden Fällen‘ und ‚früher erklärt wird, als die Rückreise oder die Reise aus dem Abladungshafen im Sinne des § 580 angetreten ist‘: Wann die Rückreise oder die Reise aus dem Abladungshafen als angetreten gilt, richtet sich nach § 580 Abs 2 (Modul zu Teilladung, Wartezeit und Rücktritt); das Modell nimmt die Wertung ‚früher erklärt‘ als Eingabe.
* § 583 gibt ‚zwei Dritteile‘: Bei einer Fracht, die nicht durch drei teilbar ist, sagt der Text nicht, ob auf- oder abzurunden ist. **Offene Lesart:** Das Modell gibt die Spanne zwischen abgerundetem und aufgerundetem Betrag (`zweiDritteilSpanne`).
* § 584 Abs 1 nennt zwei Umstände, die die ‚Annahme begründen‘ müssen: dass der Verfrachter Kosten erspart habe und dass er Gelegenheit zu anderweitigem Frachtverdienste gehabt habe. Das Modell verlangt beide (Kleene-`und` der beiden Wertungen). Was ein ‚angemessener Bruchteil‘ ist, sagt der Text nicht; der Abzug ist eine Eingabe in Cent.
* § 584 Abs 2 sagt, der Abzug dürfe ‚in keinem Falle die Hälfte der Fracht übersteigen‘: Das Modell kappt den Abzug bei der abgerundeten Hälfte der Fracht in ganzen Cent (`abzugBegrenzt`); ob ein höherer angemessener Bruchteil gekappt oder der Abzug insgesamt unzulässig wird, sagt der Text nicht; das Modell nimmt die Kappung.
* § 585 sagt ‚dieselben Ansprüche … welche ihm zugestanden haben würden, wenn der Befrachter von dem Vertrage zurückgetreten wäre (§§ 580, 583, 584)‘: Je nach Reise und Zeitpunkt kommen §§ 580, 583 und 584 in Betracht; der Text ordnet das nicht (siehe die erste Wortlautfrage), und das Modell gibt nur, dass die Ansprüche ‚wie bei Rücktritt‘ bestehen (`anspruchWieBeiRuecktritt`), und rechnet den Betrag nicht neu.

## Befunde

* **Rückladung und Anfahrt (`zwei_drittel_fall_gdw`, `zwei_dritteil_spanne`):** Bei zusammengesetzter Reise mit Rückladung oder Anfahrt aus einem anderen Hafen und einem Rücktritt vor dem Antritt der Rückreise bzw. der Reise aus dem Abladungshafen sind nach § 583 zwei Dritteile der Fracht statt der vollen Fracht als Fautfracht zu zahlen; der Betrag nach § 580 Abs 1 (Hälfte) und der nach § 584 sind davon verschieden, und welche Vorschrift im Einzelfall vorgeht, lässt das Modell offen.
* **Andere zusammengesetzte Reisen (`abzugsfall_gdw`, `fautfracht_584_spanne`, `abzug_hoechstens_haelfte`):** Bei anderen zusammengesetzten Reisen mit Rücktritt vor dem letzten Reiseabschnitt gebührt die volle Fracht abzüglich eines angemessenen Bruchteils, wenn Kostenersparnis und anderweitiger Frachtverdienst anzunehmen sind; der Abzug beträgt höchstens die Hälfte.
* **Ausbleibende Ladung (`bindung_585_gdw`, `anspruch_585_gdw`):** Liefert der Befrachter bis zum Ablauf der Wartezeit keine Ladung, ist der Verfrachter nicht mehr gebunden und hat dieselben Ansprüche wie bei einem Rücktritt.

**Annahmen:**
* Beträge in ganzen Cent. Die Fracht ist eine Eingabe; das Modell rechnet nur, was der Text anordnet (zwei Dritteile, volle Fracht, Abzug bis zur Hälfte). Tatsachen (Art der zusammengesetzten Reise) sind Pflichteingaben ohne Voreinstellung; ungewisse Tatsachen (früherer Rücktritt, Kostenersparnis, Gelegenheit, ausbleibende Ladung) sind Wertungen, ebenfalls Pflichteingaben ohne Vorgabewert (der Aufrufer übergibt `.offen`, wo etwas nicht feststeht).
* Alle Aussagen gelten nach dem RIS-Text der geltenden Fassung; zur Geltung des Fünften Buches siehe den Absatz ‚Geltung‘ im Kopf.

## Nicht modelliert

* Die Rangfolge von § 580 Abs 1, § 583 und § 584 (Wortlautfrage, siehe oben), die Berechnung des Zeitpunkts, zu dem die Rückreise oder die Reise aus dem Abladungshafen als angetreten gilt (§ 580 Abs 2, Modul zu Teilladung, Wartezeit und Rücktritt), die Höhe eines ‚angemessenen‘ Bruchteils und das Ende der Wartezeit (Modul zu Umladung, Verdeck und Ladezeit).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 583 bis 585 UGB (Seehandel, Frachtgeschäft: Fautfracht bei Rückladung und Anfahrt, Abzug bei anderen zusammengesetzten Reisen, Ausbleiben der Ladung) | `zwei_drittel_fall_gdw`, `zwei_dritteil_spanne`, `abzugsfall_gdw`, `fautfracht_584_spanne`, `abzug_hoechstens_haelfte`, `bindung_585_gdw`, `anspruch_585_gdw`

namespace AustrianLawLean.UGB.FautfrachtZusammengesetzteReisen

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.Schiffer (nurJa)
open AustrianLawLean.UGB.WartezeitRuecktrittFautfracht (fautfrachtHaelfte)

/-! ## § 583: Rückladung und Anfahrt -/

/-- Die Art einer zusammengesetzten Reise (§§ 583, 584). -/
inductive Zusammensetzung where
  /-- Das Schiff ist zugleich auf Rückladung verfrachtet (§ 583). -/
  | rueckladung
  /-- Das Schiff hat in Ausführung des Vertrags zur Einnahme der Ladung eine Fahrt aus einem anderen Hafen zu machen (§ 583). -/
  | anfahrtAusAnderemHafen
  /-- Eine andere zusammengesetzte Reise (§ 584). -/
  | andere
  deriving DecidableEq, Repr

/-- § 583: Der Befrachter ist statt der vollen Fracht nur zwei Dritteile als Fautfracht zu zahlen verpflichtet, wenn das Schiff zugleich auf Rückladung verfrachtet ist oder zur Einnahme der Ladung eine Fahrt aus einem anderen Hafen zu machen hat und der Rücktritt früher erklärt wird, als die Rückreise oder die Reise aus dem Abladungshafen im Sinne des § 580 angetreten ist. Die Voraussetzungen liegen vor (`ja`) bei Rückladung oder Anfahrt und feststehend früherem Rücktritt; sie fehlen (`nein`) bei einer anderen zusammengesetzten Reise oder feststehend späterem Rücktritt; sonst `offen`.
    @key p583/t1 -/
def zweiDrittelFall (z : Zusammensetzung) (fruehererRuecktritt : Wertung) : Wertung :=
  match z with
  | .andere => .nein
  | _ => fruehererRuecktritt

/-- **Befund (§ 583):** Die Voraussetzungen liegen genau bei Rückladung oder Anfahrt und früherem Rücktritt vor; sie fehlen genau bei einer anderen zusammengesetzten Reise oder spätem Rücktritt. -/
theorem zwei_drittel_fall_gdw (z : Zusammensetzung) (w : Wertung) :
    (zweiDrittelFall z w = .ja ↔ z ≠ .andere ∧ w = .ja) ∧ (zweiDrittelFall z w = .nein ↔ z = .andere ∨ w = .nein) := by
  cases z <;> cases w <;> simp [zweiDrittelFall]

/-- § 583: Die zwei Dritteile der bedungenen Fracht in Cent: Bei einer Fracht, die nicht durch drei teilbar ist, steht nicht fest, ob auf- oder abzurunden ist; die Spanne reicht vom abgerundeten bis zum aufgerundeten Betrag (Offene Lesart).
    @key p583/t1 -/
def zweiDritteilSpanne (bedungeneFrachtCent : Nat) : Nat × Nat :=
  (2 * bedungeneFrachtCent / 3, (2 * bedungeneFrachtCent + 2) / 3)

/-- **Befund (§ 583):** Die zwei Dritteile liegen zwischen dem abgerundeten und dem aufgerundeten Betrag, höchstens einen Cent auseinander; bei durch drei teilbarer Fracht steht der Betrag fest und ist höchstens die volle Fracht. -/
theorem zwei_dritteil_spanne (f : Nat) :
    (zweiDritteilSpanne f).1 ≤ (zweiDritteilSpanne f).2 ∧ (zweiDritteilSpanne f).2 ≤ (zweiDritteilSpanne f).1 + 1 ∧
    (f % 3 = 0 → (zweiDritteilSpanne f).1 = (zweiDritteilSpanne f).2) ∧ (zweiDritteilSpanne f).2 ≤ f := by
  unfold zweiDritteilSpanne
  simp only
  omega

/-! ## § 584: Andere zusammengesetzte Reisen -/

/-- § 584 Abs 1 (Voraussetzungen des Abzugs): Der Verfrachter erhält die volle Fracht, doch kommt ein angemessener Bruchteil in Abzug, sofern die Umstände die Annahme begründen, dass er Kosten erspart (`kostenErspart`) und Gelegenheit zu anderweitigem Frachtverdienste gehabt habe (`gelegenheitAnderweitig`). Der Abzug ist anzunehmen (`ja`), wenn beide Umstände feststehen; er entfällt (`nein`), wenn einer feststehend fehlt; sonst `offen`.
    @key p584/abs1 -/
def annahmeBegruendet (kostenErspart gelegenheitAnderweitig : Wertung) : Wertung := Wertung.und kostenErspart gelegenheitAnderweitig

/-- § 584 Abs 1: Der Fall (andere zusammengesetzte Reise, Rücktritt vor dem Antritt des letzten Reiseabschnitts im Sinne des § 580) liegt vor (`ja`), wenn die Reise eine andere zusammengesetzte ist und der Rücktritt vor dem Antritt des letzten Abschnitts feststeht; er fehlt (`nein`) bei Rückladung oder Anfahrt (dafür gilt § 583) oder feststehend späterem Rücktritt; sonst `offen`.
    @key p584/abs1 -/
def abzugsfall (z : Zusammensetzung) (vorLetztemAbschnitt : Wertung) : Wertung :=
  match z with
  | .andere => vorLetztemAbschnitt
  | _ => .nein

/-- **Befund (§ 584 Abs 1):** Der Abzugsfall liegt genau bei einer anderen zusammengesetzten Reise und Rücktritt vor dem letzten Abschnitt vor; die Annahme der Kostenersparnis ist genau begründet, wenn beide Umstände feststehen. -/
theorem abzugsfall_gdw (z : Zusammensetzung) (w k g : Wertung) :
    (abzugsfall z w = .ja ↔ z = .andere ∧ w = .ja) ∧ (abzugsfall z w = .nein ↔ z ≠ .andere ∨ w = .nein) ∧
    (annahmeBegruendet k g = .ja ↔ k = .ja ∧ g = .ja) ∧ (annahmeBegruendet k g = .nein ↔ k = .nein ∨ g = .nein) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · cases z <;> cases w <;> simp [abzugsfall]
  · cases z <;> cases w <;> simp [abzugsfall]
  · cases k <;> cases g <;> simp [annahmeBegruendet, Wertung.und]
  · cases k <;> cases g <;> simp [annahmeBegruendet, Wertung.und]

/-- § 584 Abs 2: Der Abzug darf in keinem Falle die Hälfte der Fracht übersteigen: Der Abzug in Cent ist höchstens die abgerundete Hälfte der Fracht (Kappung).
    @key p584/abs2 -/
def abzugBegrenzt (bedungeneFrachtCent abzugCent : Nat) : Nat := min abzugCent (bedungeneFrachtCent / 2)

/-- **Befund (§ 584 Abs 2):** Der begrenzte Abzug übersteigt nie die Hälfte der Fracht und nie den angemessenen Abzug; ein Abzug bis zur Hälfte bleibt unverändert. -/
theorem abzug_hoechstens_haelfte (f a : Nat) :
    2 * abzugBegrenzt f a ≤ f ∧ abzugBegrenzt f a ≤ a ∧ (a ≤ f / 2 → abzugBegrenzt f a = a) := by
  unfold abzugBegrenzt
  omega

/-- § 584 Abs 1, 2: Die Fautfracht im Abzugsfall in Cent, als Spanne (kleinster, größter Betrag): Ist die Annahme begründet (`ja`), so ist es die volle Fracht abzüglich des begrenzten Abzugs (ohne Angabe des Abzugs bis zur Hälfte der Fracht: die Spanne reicht von der Fracht abzüglich ihrer abgerundeten Hälfte bis zur vollen Fracht); fehlt die Annahme feststehend (`nein`), so ist es die volle Fracht; bei offener Annahme reicht die Spanne bis zur vollen Fracht.
    @key p584/abs1, p584/abs2 -/
def fautfracht584 (bedungeneFrachtCent : Nat) (annahme : Wertung) (abzugCent : Option Nat) : Nat × Nat :=
  let abzug := match abzugCent with
    | some a => abzugBegrenzt bedungeneFrachtCent a
    | none => bedungeneFrachtCent / 2
  match annahme with
  | .ja =>
    match abzugCent with
    | some _ => (bedungeneFrachtCent - abzug, bedungeneFrachtCent - abzug)
    | none => (bedungeneFrachtCent - abzug, bedungeneFrachtCent)
  | .nein => (bedungeneFrachtCent, bedungeneFrachtCent)
  | .offen => (bedungeneFrachtCent - abzug, bedungeneFrachtCent)

/-- **Befund (§ 584):** Die Fautfracht ist nie höher als die volle Fracht und nie niedriger als die aufgerundete Hälfte; fehlt die Annahme, so ist sie die volle Fracht; mit angegebenem Abzug steht sie bei begründeter Annahme fest. -/
theorem fautfracht_584_spanne (f : Nat) (w : Wertung) (a : Option Nat) :
    (fautfracht584 f w a).1 ≤ (fautfracht584 f w a).2 ∧ (fautfracht584 f w a).2 ≤ f ∧ f - f / 2 ≤ (fautfracht584 f w a).1 ∧
    (w = .nein → fautfracht584 f w a = (f, f)) ∧
    (∀ x, w = .ja → a = some x → fautfracht584 f w a = (f - abzugBegrenzt f x, f - abzugBegrenzt f x)) := by
  cases w <;> cases a <;> simp [fautfracht584, abzugBegrenzt] <;> omega

/-! ## § 585: Ausbleibende Ladung -/

/-- § 585: Liefert der Befrachter bis zum Ablauf der Wartezeit keine Ladung, so ist der Verfrachter an seine Verpflichtungen aus dem Vertrag nicht länger gebunden: Er ist nicht mehr gebunden (`nein`), wenn feststeht, dass bis zum Ablauf der Wartezeit keine Ladung geliefert ist; sonst `offen`.
    @key p585/t1 -/
def verfrachterGebunden585 (keineLadungBisWartezeitende : Wertung) : Wertung :=
  match keineLadungBisWartezeitende with
  | .ja => .nein
  | _ => .offen

/-- § 585: Der Verfrachter ist befugt, dieselben Ansprüche geltend zu machen, welche ihm zugestanden haben würden, wenn der Befrachter zurückgetreten wäre (§§ 580, 583, 584): Die Befugnis besteht (`ja`), wenn feststeht, dass bis zum Ablauf der Wartezeit keine Ladung geliefert ist; sonst `offen`.
    @key p585/t1 -/
def anspruchWieBeiRuecktritt (keineLadungBisWartezeitende : Wertung) : Wertung := nurJa keineLadungBisWartezeitende

/-- **Befund (§ 585):** Der Verfrachter ist nicht mehr gebunden und hat die Ansprüche wie bei Rücktritt genau, wenn bis zum Ablauf der Wartezeit feststehend keine Ladung geliefert ist; sonst `offen`, nie das Gegenteil. -/
theorem bindung_585_gdw (w : Wertung) :
    (verfrachterGebunden585 w = .nein ↔ w = .ja) ∧ verfrachterGebunden585 w ≠ .ja ∧
    (anspruchWieBeiRuecktritt w = .ja ↔ w = .ja) ∧ anspruchWieBeiRuecktritt w ≠ .nein := by
  cases w <;> simp [verfrachterGebunden585, anspruchWieBeiRuecktritt, nurJa]

/-- **Befund (§ 585):** Beide Rechtsfolgen treten zusammen ein: Der Verfrachter ist genau dann nicht mehr gebunden, wenn er die Ansprüche wie bei Rücktritt hat. -/
theorem anspruch_585_gdw (w : Wertung) :
    verfrachterGebunden585 w = .nein ↔ anspruchWieBeiRuecktritt w = .ja := by
  cases w <;> simp [verfrachterGebunden585, anspruchWieBeiRuecktritt, nurJa]

/-- **Beispiel (Konkurrenz der Vorschriften, §§ 580, 583, 584):** Bei einer zusammengesetzten Reise mit 90000 Cent Fracht ergibt § 580 Abs 1 allein 45000 Cent, § 583 allein 60000 Cent und § 584 (ohne angegebenen Abzug, bei begründeter Annahme) 45000 bis 90000 Cent. Das Modell wählt keinen dieser Beträge; es zeigt, dass die Frage, welche Vorschrift im Einzelfall vorgeht, die Zahl verändert. -/
theorem fautfracht_konkurrenz_beispiel :
    fautfrachtHaelfte 90000 .zusammengesetzt = (45000, 45000) ∧ zweiDritteilSpanne 90000 = (60000, 60000) ∧
    fautfracht584 90000 .ja none = (45000, 90000) := by
  decide +kernel

/-- **Beispiele (§§ 583 bis 585):** Bei 100001 Cent Fracht betragen zwei Dritteile 66667 bis 66668 Cent (2·100001 = 200002, ⌊200002/3⌋ = 66667, aufgerundet 66668); im Abzugsfall mit Fracht 10000 Cent und angemessenem Abzug 3000 Cent bleiben 7000 Cent, bei einem Abzug von 8000 Cent wird bei 5000 Cent gekappt (Fautfracht 5000). -/
theorem fautfracht_beispiele :
    zweiDrittelFall .rueckladung .ja = .ja ∧ zweiDrittelFall .anfahrtAusAnderemHafen .nein = .nein ∧
    zweiDrittelFall .andere .ja = .nein ∧ zweiDrittelFall .rueckladung .offen = .offen ∧
    zweiDritteilSpanne 100001 = (66667, 66668) ∧ zweiDritteilSpanne 99 = (66, 66) ∧
    annahmeBegruendet .ja .ja = .ja ∧ annahmeBegruendet .ja .nein = .nein ∧ annahmeBegruendet .offen .ja = .offen ∧
    abzugsfall .andere .ja = .ja ∧ abzugsfall .rueckladung .ja = .nein ∧ abzugsfall .andere .offen = .offen ∧
    abzugBegrenzt 10000 3000 = 3000 ∧ abzugBegrenzt 10000 8000 = 5000 ∧
    fautfracht584 10000 .ja (some 3000) = (7000, 7000) ∧ fautfracht584 10000 .ja (some 8000) = (5000, 5000) ∧
    fautfracht584 10000 .ja none = (5000, 10000) ∧ fautfracht584 10000 .nein none = (10000, 10000) ∧
    fautfracht584 10000 .offen (some 3000) = (7000, 10000) ∧
    verfrachterGebunden585 .ja = .nein ∧ verfrachterGebunden585 .nein = .offen ∧
    anspruchWieBeiRuecktritt .ja = .ja ∧ anspruchWieBeiRuecktritt .offen = .offen := by
  decide +kernel

end AustrianLawLean.UGB.FautfrachtZusammengesetzteReisen
