import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UGB.Schiffer

/-!
# Seehandel: Ausstellung und Inhalt des Konnossements (§§ 642 bis 646 UGB)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 642 (`NOR12022177`), § 643 (`NOR12022178`), § 644 (`NOR12022179`), § 645 (`NOR12022180`), § 646 (`NOR12022181`).

Fünftes Buch ‚Seehandel‘, Vierter Abschnitt ‚Frachtgeschäft zur Beförderung von Gütern‘. §§ 642 bis 646 stehen laut RIS seit 1. 1. 1940 in Kraft (zuletzt geändert durch dRGBl. I S 2501/1939); eine frühere Fassung ist nicht gespeichert. **Vorrang:** Die Hamburger Regeln (BGBl. Nr. 836/1993, für Österreich in Kraft seit 1. 8. 1994) gehen in ihrem Anwendungsbereich (Art. 2) vor. **Geltung:** Es gilt, was im Kopf des Moduls zu den Allgemeinen Vorschriften des Seehandels (Paket 10) belegt ist: formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w. Wo der Text schweigt, ist das Ergebnis `offen`.

Zitate:
* **§ 642 UGB:**
  * § 642 Abs 1: „Der Verfrachter hat, sobald die Güter an Bord genommen sind, dem Ablader unverzüglich gegen Rückgabe des etwa bei der Annahme der Güter erteilten vorläufigen Empfangsscheins oder Übernahmekonnossements (Abs. 5) ein Konnossement in so vielen Ausfertigungen auszustellen, als der Ablader verlangt (Bordkonnossement).“
  * § 642 Abs 2: „Alle Ausfertigungen des Konnossements müssen gleichlautend sein; in ihnen muß angegeben sein, wie viele Ausfertigungen ausgestellt sind.“
  * § 642 Abs 3: „Der Ablader hat dem Verfrachter auf Verlangen eine von ihm unterschriebene Abschrift des Konnossements zu erteilen.“
  * § 642 Abs 4: „Der Schiffer und jeder andere dazu ermächtigte Vertreter des Reeders ist zur Ausstellung des Konnossements auch ohne besondere Ermächtigung des Verfrachters befugt.“
  * § 642 Abs 5 Satz 1: „Das Konnossement kann mit Zustimmung des Abladers auch über Güter ausgestellt werden, die zur Beförderung übernommen, aber noch nicht an Bord genommen sind (Übernahmekonnossement).“
  * § 642 Abs 5 Satz 2: „Der Ausstellung eines Bordkonnossement steht es gleich, wenn in dem Übernahmekonnossement vermerkt wird, wann und in welches Schiff die Güter an Bord genommen sind.“
* **§ 643 UGB:**
  * § 643 Satz 1: „Das Konnossement enthält:“
  * § 643 Z 1: „den Namen des Verfrachters;“
  * § 643 Z 2: „den Namen des Schiffers;“
  * § 643 Z 3: „den Namen und die Nationalität des Schiffes;“
  * § 643 Z 4: „den Namen des Abladers;“
  * § 643 Z 5: „den Namen des Empfängers;“
  * § 643 Z 6: „den Abladungshafen;“
  * § 643 Z 7: „den Löschungshafen oder den Ort, an dem Weisung über ihn einzuholen ist;“
  * § 643 Z 8: „die Art der an Bord genommenen oder zur Beförderung übernommenen Güter, deren Maß, Zahl oder Gewicht, ihre Merkzeichen und ihre äußerlich erkennbare Verfassung und Beschaffenheit;“
  * § 643 Z 9: „die Bestimmung über die Fracht;“
  * § 643 Z 10: „den Ort und den Tag der Ausstellung;“
  * § 643 Z 11: „die Zahl der ausgestellten Ausfertigungen.“
* **§ 644 UGB:**
  * § 644 Satz 1: „Ist in einem vom Schiffer oder einem anderen Vertreter des Reeders ausgestellten Konnossement der Name des Verfrachters nicht angegeben, so gilt der Reeder als Verfrachter.“
  * § 644 Satz 2: „Ist der Name des Verfrachters unrichtig angegeben, so haftet der Reeder dem Empfänger für den Schaden, der aus der Unrichtigkeit der Angabe entsteht.“
* **§ 645 UGB:**
  * § 645 Abs 1: „Maß, Zahl oder Gewicht der Güter, ihre Merkzeichen sowie ihre äußerlich erkennbare Verfassung und Beschaffenheit sind auf Verlangen des Abladers im Konnossement so anzugeben, wie sie der Ablader vor dem Beginn des Einladens schriftlich mitgeteilt hat.“
  * § 645 Abs 2 Satz 1: „Dies gilt nicht:“
  * § 645 Abs 2 Z 1: „für solche Merkzeichen, die nicht auf den Gütern selbst oder im Fall der Verpackung auf deren Behältnissen oder Umhüllungen aufgedruckt oder in anderer Weise derart angebracht sind, daß sie unter gewöhnlichen Umständen bis zum Ende der Reise lesbar bleiben;“
  * § 645 Abs 2 Z 2: „wenn der Verfrachter Grund zu der Annahme hat, daß die Angaben des Abladers ungenau sind, oder wenn er keine ausreichende Gelegenheit hat, diese Angaben nachzuprüfen.“
* **§ 646 UGB:**
  * § 646: „Im Fall des § 645, Abs. 2, kann das Konnossement die Angaben des Abladers wiedergeben, wenn es einen entsprechenden Zusatz enthält.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz, mit Text: ‚UGB §N‘ und ‚HGB §N‘ für N = 642 bis 646 (je 0 Treffer) und das Suchwort ‚Konnossement‘ in Rechtssätzen und Entscheidungstexten. In OGH 3 Ob 168/11v (18. 1. 2012) stehen die §§ 642 ff. UGB in der Begründung: Das Konnossement ist ein Wertpapier des Seefrachtrechts mit den Funktionen Empfangsbekenntnis und Herausgabeanspruch, Beweisurkunde und Traditionspapier. Die Entscheidung legt die §§ 642 bis 646 nicht aus. VwGH und VfGH sind nur mit den Suchworten ‚Konnossement‘, ‚Verfrachter‘ und ‚Seefracht‘ abgefragt; nichts Einschlägiges.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt (keine Rechtssätze).

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 643 zählt elf Angaben auf und nennt keine Folge für ein fehlendes Stück. Das Modell stellt nur fest, was fehlt, nicht ob das Konnossement gültig ist.
* § 644 Satz 2 wiederholt die Voraussetzung des Satzes 1 nicht (Ausstellung durch den Schiffer oder einen Vertreter des Reeders); das Modell liest Satz 2 für dasselbe Konnossement.
* § 645 Abs 2 Z 2 nennt Gründe in der Person des Verfrachters; ob er sie im Konnossement angeben muss, sagt der Text nicht (§ 646 erlaubt die Wiedergabe mit Zusatz).

## Befunde

* **Ausstellung (`ausstellung_642_gdw`):** Bordkonnossement, sobald die Güter an Bord sind, gegen Rückgabe eines vorläufigen Papiers; Übernahmekonnossement nur mit Zustimmung des Abladers; der Vermerk von Zeit und Schiff macht es einem Bordkonnossement gleich.
* **Inhalt (`angaben_643_beispiele`):** Elf Angaben; was fehlt, wird aufgezählt, eine Folge des Fehlens nennt § 643 nicht.
* **Name des Verfrachters (`name_644_beispiele`):** Fehlt er, gilt der Reeder als Verfrachter; ist er unrichtig, haftet der Reeder dem Empfänger für den Schaden.
* **Angaben des Abladers (`angaben_645_gdw`):** Auf Verlangen und nach schriftlicher Mitteilung vor dem Einladen, außer bei nicht lesbar angebrachten Merkzeichen, Zweifeln an der Genauigkeit oder fehlender Prüfgelegenheit; dann Wiedergabe mit Zusatz möglich.

**Annahmen:**
* ‚Lesbar angebracht‘, ‚Grund zur Annahme‘ und ‚ausreichende Gelegenheit‘ sind Wertungen des Aufrufers.

## Nicht modelliert

* Form des Konnossements, Inhalt der einzelnen Angaben, Unterschriftsform.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 642 bis 646 UGB (Seehandel: Bord- und Übernahmekonnossement, Ausfertigungen, Aussteller, elf Angaben, Name des Verfrachters, Angaben des Abladers mit Ausnahmen) | `ausstellung_642_gdw`, `angaben_643_beispiele`, `name_644_beispiele`, `angaben_645_gdw`

namespace AustrianLawLean.UGB.KonnossementAusstellung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.Schiffer (nurJa)

/-! ## § 642: Ausstellung -/

/-- § 642 Abs 1: Das Bordkonnossement ist geschuldet, sobald die Güter an Bord sind, gegen Rückgabe des etwa erteilten vorläufigen Empfangsscheins oder Übernahmekonnossements.
    @key p642/abs1 -/
def bordkonnossementGeschuldet (gueterAnBord keinPapierOderZurueckgegeben : Wertung) : Wertung :=
  Wertung.und gueterAnBord keinPapierOderZurueckgegeben

/-- § 642 Abs 2: Alle Ausfertigungen müssen gleich lauten und angeben, wie viele ausgestellt sind.
    @key p642/abs2 -/
def ausfertigungenOrdnungsgemaess (gleichlautend anzahlAngegeben : Wertung) : Wertung := Wertung.und gleichlautend anzahlAngegeben

/-- § 642 Abs 3: Auf Verlangen des Verfrachters schuldet der Ablader eine von ihm unterschriebene Abschrift.
    @key p642/abs3 -/
def abladerSchuldetAbschrift (verfrachterVerlangt : Wertung) : Wertung := nurJa verfrachterVerlangt

/-- Wer ein Konnossement ausstellt. -/
inductive Aussteller where
  | schiffer
  | ermaechtigterVertreterDesReeders
  | andere
  deriving DecidableEq, Repr

/-- § 642 Abs 4: Schiffer und jeder dazu ermächtigte Vertreter des Reeders sind zur Ausstellung auch ohne besondere Ermächtigung des Verfrachters befugt; zu anderen sagt Abs 4 nichts.
    @key p642/abs4 -/
def zurAusstellungBefugt (a : Aussteller) : Wertung :=
  match a with
  | .andere => .offen
  | _ => .ja

/-- § 642 Abs 5 Satz 1: Ein Übernahmekonnossement über übernommene, noch nicht an Bord genommene Güter ist nur mit Zustimmung des Abladers möglich.
    @key p642/abs5/satz1 -/
def uebernahmekonnossementZulaessig (uebernommenNochNichtAnBord abladerStimmtZu : Wertung) : Wertung :=
  Wertung.und uebernommenNochNichtAnBord abladerStimmtZu

/-- § 642 Abs 5 Satz 2: Dem Bordkonnossement steht es gleich, wenn im Übernahmekonnossement vermerkt wird, wann und in welches Schiff die Güter an Bord genommen sind.
    @key p642/abs5/satz2 -/
def stehtBordkonnossementGleich (vermerkWann vermerkWelchesSchiff : Wertung) : Wertung :=
  nurJa (Wertung.und vermerkWann vermerkWelchesSchiff)

/-! ## § 643: Die Angaben -/

/-- Die elf Angaben des § 643. -/
inductive Angabe643 where
  | verfrachter | schiffer | schiffNameNationalitaet | ablader | empfaenger | abladungshafen
  | loeschungshafenOderWeisungsort | gueterArtMassMerkzeichenVerfassung | fracht | ortUndTagDerAusstellung | zahlDerAusfertigungen
  deriving DecidableEq, Repr

/-- § 643 Z 1 bis 11: Was das Konnossement enthält, in der Reihenfolge des Gesetzes.
    @key p643/t1/satz1, p643/z1, p643/z2, p643/z3, p643/z4, p643/z5, p643/z6, p643/z7, p643/z8, p643/z9, p643/z10, p643/z11 -/
def angaben643 : List Angabe643 :=
  [.verfrachter, .schiffer, .schiffNameNationalitaet, .ablader, .empfaenger, .abladungshafen, .loeschungshafenOderWeisungsort,
    .gueterArtMassMerkzeichenVerfassung, .fracht, .ortUndTagDerAusstellung, .zahlDerAusfertigungen]

/-- Die Angaben des § 643, die ein Konnossement mit den Angaben `vorhanden` nicht enthält; § 643 nennt keine Folge des Fehlens.
    @key p643/t1/satz1 -/
def fehlendeAngaben643 (vorhanden : List Angabe643) : List Angabe643 := angaben643.filter (fun a => a ∉ vorhanden)

/-! ## § 644: Der Name des Verfrachters -/

/-- Wie der Name des Verfrachters angegeben ist. -/
inductive Namensangabe where
  | fehlt
  | unrichtig
  | richtig
  deriving DecidableEq, Repr

/-- Die Folge des § 644. -/
inductive Folge644 where
  | reederGiltAlsVerfrachter
  | reederHaftetDemEmpfaengerFuerSchaden
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- § 644: In einem vom Schiffer oder einem anderen Vertreter des Reeders ausgestellten Konnossement gilt bei fehlendem Namen der Reeder als Verfrachter; bei unrichtigem Namen haftet er dem Empfänger für den Schaden aus der Unrichtigkeit.
    @key p644/t1/satz1, p644/t1/satz2 -/
def folge644 (vonSchifferOderReedervertreterAusgestellt : Wertung) (name : Namensangabe) : Folge644 :=
  match vonSchifferOderReedervertreterAusgestellt, name with
  | .ja, .fehlt => .reederGiltAlsVerfrachter
  | .ja, .unrichtig => .reederHaftetDemEmpfaengerFuerSchaden
  | _, .richtig => .nichtGeregelt
  | .nein, _ => .nichtGeregelt
  | .offen, _ => .offen

/-! ## §§ 645 und 646: Die Angaben des Abladers -/

/-- Welche Angabe des Abladers (§ 645 Abs 1). -/
inductive Abladerangabe where
  | massZahlGewicht
  | merkzeichen
  | verfassungUndBeschaffenheit
  deriving DecidableEq, Repr

/-- § 645: Ob die Angabe so ins Konnossement muss, wie der Ablader sie mitgeteilt hat: auf sein Verlangen und bei schriftlicher Mitteilung vor Beginn des Einladens (Abs 1), nicht für Merkzeichen, die nicht lesbar auf Gütern oder Verpackung angebracht sind (Abs 2 Z 1), und nicht, wenn der Verfrachter Grund zur Annahme der Ungenauigkeit oder keine ausreichende Prüfgelegenheit hat (Abs 2 Z 2).
    @key p645/abs1, p645/abs2/satz1, p645/abs2/z1, p645/abs2/z2 -/
def angabeAufzunehmen645 (art : Abladerangabe) (verlangt schriftlichVorEinladen lesbarAngebracht grundZurAnnahmeUngenau keineAusreichendePruefgelegenheit : Wertung) : Wertung :=
  let ausnahme := Wertung.oder grundZurAnnahmeUngenau keineAusreichendePruefgelegenheit
  let ausnahme := if art = .merkzeichen then Wertung.oder ausnahme (Wertung.nicht lesbarAngebracht) else ausnahme
  Wertung.und (Wertung.und verlangt schriftlichVorEinladen) (Wertung.nicht ausnahme)

/-- § 646: Im Fall des § 645 Abs 2 kann das Konnossement die Angaben des Abladers wiedergeben, wenn es einen entsprechenden Zusatz enthält.
    @key p646/t1 -/
def wiedergabeMitZusatz646 (fall645Abs2 enthaeltZusatz : Wertung) : Wertung := nurJa (Wertung.und fall645Abs2 enthaeltZusatz)

/-! ## Sätze -/

theorem ausstellung_642_gdw (a b : Wertung) :
    (bordkonnossementGeschuldet a b = .ja ↔ a = .ja ∧ b = .ja) ∧ (bordkonnossementGeschuldet a b = .nein ↔ a = .nein ∨ b = .nein) ∧
    (uebernahmekonnossementZulaessig a b = .ja ↔ a = .ja ∧ b = .ja) ∧ (uebernahmekonnossementZulaessig a .nein = .nein) ∧
    (ausfertigungenOrdnungsgemaess a b = .nein ↔ a = .nein ∨ b = .nein) ∧ (stehtBordkonnossementGleich a b = .ja ↔ a = .ja ∧ b = .ja) ∧
    abladerSchuldetAbschrift .ja = .ja ∧ abladerSchuldetAbschrift .nein = .offen ∧
    zurAusstellungBefugt .schiffer = .ja ∧ zurAusstellungBefugt .ermaechtigterVertreterDesReeders = .ja ∧ zurAusstellungBefugt .andere = .offen := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, rfl, rfl, rfl, rfl, rfl⟩ <;> cases a <;> first | decide | (cases b <;> decide)

theorem angaben_643_beispiele :
    angaben643.length = 11 ∧ angaben643.Nodup ∧ fehlendeAngaben643 angaben643 = [] ∧ fehlendeAngaben643 [] = angaben643 ∧
    fehlendeAngaben643 (angaben643.filter (fun a => a ≠ .fracht ∧ a ≠ .schiffer)) = [.schiffer, .fracht] := by decide

theorem name_644_beispiele :
    folge644 .ja .fehlt = .reederGiltAlsVerfrachter ∧ folge644 .ja .unrichtig = .reederHaftetDemEmpfaengerFuerSchaden ∧
    folge644 .ja .richtig = .nichtGeregelt ∧ folge644 .nein .fehlt = .nichtGeregelt ∧ folge644 .nein .unrichtig = .nichtGeregelt ∧
    folge644 .offen .fehlt = .offen ∧ folge644 .offen .unrichtig = .offen ∧ folge644 .offen .richtig = .nichtGeregelt := by decide

/-- **Befund (§ 645):** Die Angabe ist genau dann aufzunehmen, wenn Verlangen und schriftliche Mitteilung feststehen und keine Ausnahme in Betracht kommt; bei Merkzeichen gehört die lesbare Anbringung dazu. -/
theorem angaben_645_gdw (art : Abladerangabe) (v s l g k : Wertung) :
    angabeAufzunehmen645 art v s l g k = .ja ↔ v = .ja ∧ s = .ja ∧ g = .nein ∧ k = .nein ∧ (art = .merkzeichen → l = .ja) := by
  cases art <;> cases v <;> cases s <;> cases l <;> cases g <;> cases k <;> decide

theorem zusatz_646_beispiele :
    wiedergabeMitZusatz646 .ja .ja = .ja ∧ wiedergabeMitZusatz646 .ja .nein = .offen ∧ wiedergabeMitZusatz646 .nein .ja = .offen ∧
    angabeAufzunehmen645 .merkzeichen .ja .ja .nein .nein .nein = .nein ∧ angabeAufzunehmen645 .massZahlGewicht .ja .ja .nein .nein .nein = .ja ∧
    angabeAufzunehmen645 .verfassungUndBeschaffenheit .ja .ja .ja .ja .nein = .nein ∧ angabeAufzunehmen645 .massZahlGewicht .nein .ja .ja .nein .nein = .nein := by decide

end AustrianLawLean.UGB.KonnossementAusstellung
