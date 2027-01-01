import AustrianLawLean.GSVG.Sozialhilfeersatz
import AustrianLawLean.GSVG.Schadenersatz
import AustrianLawLean.BSVG.PvAusgleichszulage

/-!
# BSVG: Ersatz an den Sozialhilfeträger, Übergang von Schadenersatzansprüchen und Verjährung (§§ 172 bis 180)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gesetzesnummer `10008431`.
Fassung: § 172 (`NOR40006274`), § 173 (`NOR40256492`), § 174 (`NOR40006276`), § 175 (`NOR40264428`), § 176
(`NOR40006278`), § 177 (`NOR40006279`), § 178 (`NOR40062088`), § 179 (`NOR40006281`), § 180 (`NOR40006282`). Ergänzend
gelesen: §§ 324, 332, 336, 337 ASVG, § 1489 ABGB, § 141 Abs 1 und § 140 Abs 3 BSVG. § 181 besteht nicht. BGBl. I Nr.
146/2026 ändert diese Paragraphen nicht.

Personenkreis: Bezieher von Leistungen nach dem BSVG, die Sozialhilfe bekommen oder Schadenersatz beanspruchen können; kein
Geburtsjahrgang.

**Vergleich mit dem GSVG:** §§ 172 bis 180 gleichen §§ 184 bis 192 GSVG bis auf die Verweise (§ 156 statt § 164,
§ 141 statt § 150). Gerechnetes ist aus `GSVG.Sozialhilfeersatz` und `GSVG.Schadenersatz` importiert.

Zitate:
* **§ 173 Abs 3 BSVG:** „höchstens jedoch bis zu 80 vH“
* **§ 176 BSVG:** „den halben Betrag der einzelnen fälligen Geldleistung nicht übersteigen.“
* **§ 178 Abs 1 BSVG:** „Ansprüche auf Schmerzengeld gehen auf den Versicherungsträger nicht über.“
* **§ 179 BSVG:** „Ein gerichtlich festgestellter Schmerzengeldanspruch geht hiebei den Ersatzansprüchen der
  Versicherungsträger im Range vor.“
* **§ 180 BSVG:** „gelten die Bestimmungen des § 1489 des Allgemeinen Bürgerlichen Gesetzbuches.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 1. Jänner 2027 (Justiz, Rechtssätze): `BSVG §173` 3 Treffer, `§178` 2 Treffer (beide gelesen als Rechtssatz);
`§172`, `§174` bis `§177`, `§179`, `§180` je 0 Treffer. Entscheidungstexte, VwGH, VfGH und BVwG nicht abgefragt.

* **OGH RS0109544** (`ECLI:AT:OGH0002:1998:RS0109544`): Ersatzanspruch nach § 173 Abs 1 und Anspruchsübergang nach Abs 3 und
  4 sind zu unterscheiden; beim Anspruchsübergang gilt für die Klage § 65 Abs 1 Z 1 ASGG. Verfahrensweg, nicht gerechnet.
* **OGH RS0131969** (`ECLI:AT:OGH0002:2018:RS0131969`): »Durch den Anspruchsübergang nach § 173 Abs 3 und 4 BSVG kommt es zu
  einem Übergang der Pension samt Zuschlägen und Zulagen, also auch der Ausgleichszulage in der zum Zeitpunkt der Wirkungen
  der Legalzession aktuellen Höhe, ohne dass vorweg ein Sachbezug für die während der Unterbringung in der Anstalt gewährte
  Unterkunft und Verpflegung angerechnet wird.« (`BSVG.Ersatz.uebergang`: als Pension zählt die Pension samt Ausgleichszulage).
* **OGH RS0109547** (`ECLI:AT:OGH0002:1998:RS0109547`): Zu Unrecht erbrachte Geldleistungen fordert der Träger auch bei
  Legalzession nach § 72 zurück, mit Bescheid; nicht Teil dieses Moduls.
* **OGH RS0085258** (`ECLI:AT:OGH0002:1988:RS0085258`): »Die Bestimmung des § 178 Abs 1 erster Satz BSVG entspricht
  inhaltlich vollkommen der des § 332 Abs 1 erster Satz ASVG, sodaß zu ihrer Auslegung ohne weiteres die zur letztgenannten
  Gesetzesstelle vorhandene Lehre und Rechtsprechung herangezogen werden kann.« (Grundlage für die Übernahme aus dem ASVG).
* **OGH RS0085679** (`ECLI:AT:OGH0002:1991:RS0085679`): §§ 333 und 334 ASVG (Haftungsprivileg des Dienstgebers) gelten über
  § 148 BSVG auch für die Unfallversicherung nach dem BSVG; in diesem Modul nicht gerechnet.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz**
* § 178 Abs 3 beschränkt den Regress nur gegen Dienstnehmer desselben Betriebes; über mithelfende Angehörige ohne
  Dienstverhältnis sagt er nichts. Das Modell nimmt dafür die Lehre aus RS0081296 (ASVG) als Analogie, sonst offen.

## Befunde

* **Schmerzengeld bleibt der verletzten Person ganz (`bsvg_ersatz_schaden`).**
* **Von wiederkehrenden Pensionsleistungen darf höchstens die Hälfte für die Sozialhilfe abgezogen werden
  (`bsvg_ersatz_abzug`).**
* **Aus der Heimpension gehen höchstens vier Fünftel an den Kostenträger (`bsvg_ersatz_heim`).**

## Annahmen und Lesarten

* Der Richtsatz nach § 141 Abs 1 lit a sublit bb ist der nach § 150 GSVG gerechnete, gleich hohe (`bsvg_ersatz_richtsatz`).

## Mutation

Geprüft am 1. Jänner 2027 mit tools/mutiere.py. Die aus dem GSVG übernommenen Regeln tragen keine eigenen Mutanten.
Überlebende: Vertauschungen in `ersatzAusKv` und `leistungMitFonds` (Vergleich und Summe sind symmetrisch), in
`uebergegangen` (kleinerer der beiden Beträge) und die Negation der Zustimmung in `abzug` (sie ist unerheblich) sind
gleichwertig.

## Nicht modelliert

* @nicht-modelliert p172/t1: Die Pflichten der Sozialhilfeträger bleiben unberührt; keine eigene Rechtsfolge nach diesem Gesetz.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 172 bis 180 BSVG (Sozialhilfeersatz, Pension im Heim, Schadenersatz, Verjährung), OGH RS0085258, RS0131969 | `bsvg_ersatz_schaden`, `bsvg_ersatz_heim`, `bsvg_ersatz_abzug`

set_option autoImplicit false

namespace AustrianLawLean.BSVG.Ersatz

open AustrianLawLean.ABGB.Schadenersatz (Verschuldensgrad)
open AustrianLawLean.AVG.Fristen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG (Legalzession332.Posten Legalzession332.Regress)
open AustrianLawLean.ASVG.Sozialhilfeersatz324 (Lesart Unterbringung Empfaenger Sozialhilfeleistung Zweig)
open AustrianLawLean.GSVG.Sozialhilfeersatz (Unterstuetzung PvLeistung)

/-! ## §§ 173 bis 177: Sozialhilfe -/

/-- § 173 Abs 1 und 2: Wie viel ersetzt der Versicherungsträger? Nur mit Anspruch auf die Versicherungsleistung in der Zeit; bei
    Geld nur während des Verfahrens oder bei nachgewiesen verspäteter Auszahlung; höchstens die Leistung, bei Angehörigen der
    auf sie entfallende Teil (Cent).
    @key p173/abs1/satz1
    @key p173/abs1/satz2
    @key p173/abs2 -/
def ersatz (anspruchInDerZeit : Bool) (art : Unterstuetzung) (geleistet leistung : Nat)
    (angehoerigeUnterstuetzt : Option Nat) : Nat :=
  GSVG.Sozialhilfeersatz.ersatz185 anspruchInDerZeit art geleistet leistung angehoerigeUnterstuetzt

/-- § 173 Abs 3: der auf den Kostenträger übergehende Teil der Pension samt Zulagen und Ausgleichszulage (RS0131969, Cent);
    `angehoerige` je Unterhaltsberechtigtem (verbleibender Teil der Pension, sonstiges Nettoeinkommen nach § 140 Abs 3).
    `none`: Richtsatz des Jahres nicht bekannt und Angehörige da.
    @key p173/abs3/satz1
    @key p173/abs3/satz2
    @key p173/abs3/satz3 -/
def uebergang (l : Lesart) (jahr pension verpflegskosten : Nat) (angehoerige : List (Nat × Nat)) : Option Nat :=
  GSVG.Sozialhilfeersatz.uebergang185 l jahr pension verpflegskosten angehoerige

/-- § 173 Abs 3 Satz 4: Die für Angehörige belassenen Beträge können unmittelbar an sie gezahlt werden.
    @key p173/abs3/satz4 -/
def direktAnAngehoerige (belassen : Nat) : Wertung := GSVG.Sozialhilfeersatz.direktAnAngehoerige185 belassen

/-- § 173 Abs 4: Wem der übergehende Teil gebührt (bei Unterbringung nach § 21 Abs 1 StGB oder § 179a StVG dem Bund).
    @key p173/abs4/satz1
    @key p173/abs4/satz2 -/
def empfaenger (u : Unterbringung) (rundumbetreuung : Bool) : Option Empfaenger :=
  GSVG.Sozialhilfeersatz.empfaenger185 u rundumbetreuung

theorem bsvg_ersatz_heim :
    uebergang .grenze 2030 150000 300000 [] = some 120000 ∧
    uebergang .grenze 2026 150000 300000 [(75000, 90000)] = some 75000 ∧
    uebergang .grenze 2030 150000 300000 [(75000, 40000)] = none ∧
    ersatz false (.geld true false) 500 1000 none = 0 ∧ ersatz true (.geld true false) 500 400 none = 400 ∧
    ersatz true (.geld false false) 500 1000 none = 0 ∧ ersatz true .sachleistung 500 1000 (some 300) = 300 ∧
    direktAnAngehoerige 100 = offen ∧ direktAnAngehoerige 0 = nein ∧
    empfaenger .sozialhilfe false = some .sozialhilfetraeger ∧ empfaenger .massnahmenvollzugBund true = some .bund ∧
    empfaenger .sonstige true = none := by
  decide +kernel

/-- § 141 Abs 1 lit a sublit bb BSVG: derselbe Betrag, den die übernommene Regel als Richtsatz verwendet. -/
theorem bsvg_ersatz_richtsatz (jahr : Nat) :
    GSVG.Sozialhilfeersatz.richtsatz185 jahr = BSVG.PvAusgleichszulage.grundrichtsatz jahr (.eigene false) := rfl

/-- § 174 Abs 1: Aus der Krankenversicherung nur, wenn die Sozialhilfe wegen derselben Krankheit oder Mutterschaft gewährt wurde.
    @key p174/abs1 -/
def ersatzAusKv (sozialhilfeWegenFall anspruchAusFall : Nat) : Bool :=
  GSVG.Sozialhilfeersatz.ersatzAusKv sozialhilfeWegenFall anspruchAusFall

/-- § 174 Abs 2 und § 175 Satz 1: Aus welcher Versicherung wird ersetzt?
    @key p174/abs2
    @key p175/t1/satz1 -/
def zweig (art : Sozialhilfeleistung) (anspruchKvOderUv : Bool) : Zweig :=
  GSVG.Sozialhilfeersatz.zweig187 art anspruchKvOderUv

/-- § 175 Satz 2: Nur Pensionen und das Übergangsgeld nach § 156 werden herangezogen (der übernommene Wert für § 164 GSVG steht hier für jenes
    nach § 156).
    @key p175/t1/satz2 -/
def heranziehbar (l : PvLeistung) : Bool := GSVG.Sozialhilfeersatz.heranziehbar187 l

/-- § 176: Abzug von den Geldleistungen, bei wiederkehrenden Geldleistungen der Pensionsversicherung nie mehr als die Hälfte;
    ohne Zustimmung.
    @key p176/t1/satz1
    @key p176/t1/satz2 -/
def abzug (offenerBetrag leistung : Nat) (wiederkehrend ausPensionsversicherung zugestimmt : Bool) : Nat :=
  GSVG.Sozialhilfeersatz.abzug188 offenerBetrag leistung wiederkehrend ausPensionsversicherung zugestimmt

theorem bsvg_ersatz_abzug :
    abzug 900 1000 true true false = 500 ∧ abzug 900 1000 false true false = 900 ∧ abzug 900 1000 true false true = 900 ∧
    ersatzAusKv 1 1 = true ∧ ersatzAusKv 1 2 = false ∧ heranziehbar .andere = false ∧
    heranziehbar .uebergangsgeld164 = true := by decide

/-- § 177 Abs 1: Sachleistungsersatz spätestens sechs Monate nach Ablauf der Leistung der Sozialhilfe.
    @key p177/abs1 -/
def sachErsatzRechtzeitig (leistungsende geltend : Datum) : Wertung :=
  GSVG.Sozialhilfeersatz.sachErsatzRechtzeitig189 leistungsende geltend

/-- § 177 Abs 2: Für Geldleistungen Anzeige binnen 14 Tagen und Geltendmachung binnen zwei Monaten nach Benachrichtigung.
    @key p177/abs2/satz1
    @key p177/abs2/z1
    @key p177/abs2/z2 -/
def geldErsatzRechtzeitig (zuerkennung : Datum) (kenntnis : Option Datum) (anzeige benachrichtigung geltend : Datum) :
    Wertung :=
  GSVG.Sozialhilfeersatz.geldErsatzRechtzeitig189 zuerkennung kenntnis anzeige benachrichtigung geltend

/-- § 177 Abs 3: Kein Ersatz für eine Zeit, für die eine Geldleistung schon fällig war.
    @key p177/abs3 -/
def ausgeschlossen (angezeigt benachrichtigt leistungFaellig : Bool) : Bool :=
  GSVG.Sozialhilfeersatz.ausgeschlossen189 angezeigt benachrichtigt leistungFaellig

theorem bsvg_ersatz_fristen_und_zweig :
    zweig .bestattung true = .unfallversicherung ∧ zweig .bestattung false = .pensionsversicherung ∧
    zweig .wegenKrankheit true = .krankenversicherung ∧ sachErsatzRechtzeitig ⟨2027, 1, 15⟩ ⟨2027, 7, 15⟩ = ja ∧
    sachErsatzRechtzeitig ⟨2027, 1, 15⟩ ⟨2027, 7, 16⟩ = nein ∧
    geldErsatzRechtzeitig ⟨2027, 1, 4⟩ none ⟨2027, 1, 18⟩ ⟨2027, 2, 1⟩ ⟨2027, 4, 1⟩ = ja ∧
    geldErsatzRechtzeitig ⟨2027, 1, 4⟩ none ⟨2027, 1, 18⟩ ⟨2027, 2, 1⟩ ⟨2027, 4, 2⟩ = nein ∧
    geldErsatzRechtzeitig ⟨2027, 1, 4⟩ none ⟨2027, 1, 19⟩ ⟨2027, 2, 1⟩ ⟨2027, 4, 1⟩ = nein ∧
    ausgeschlossen true true true = true ∧ ausgeschlossen false true true = false ∧ ausgeschlossen true false true = false ∧
    ausgeschlossen true true false = false := by decide +kernel

/-! ## §§ 178 bis 180: Schadenersatz -/

/-- § 178 Abs 1 Sätze 1 und 4: Der auf den Träger übergehende Teil des Anspruchs (Cent); Schmerzengeld geht nie über. `none`:
    die Person hat keinen Anspruch auf Leistungen nach dem BSVG und ist nicht Angehörige (§ 78).
    @key p178/abs1/satz1
    @key p178/abs1/satz4 -/
def uebergegangen (berechtigt : Bool) (art : Legalzession332.Posten) (anspruch leistung : Nat) : Option Nat :=
  GSVG.Schadenersatz.uebergang190 berechtigt art anspruch leistung

/-- Was der verletzten Person nach dem Übergang bleibt. -/
def bleibt (berechtigt : Bool) (art : Legalzession332.Posten) (anspruch leistung : Nat) : Option Nat :=
  GSVG.Schadenersatz.bleibt190 berechtigt art anspruch leistung

/-- § 178 Abs 1 Sätze 2 und 3: Aufwendungen des Landesgesundheitsfonds zählen mit; der ungedeckte Teil der Regresseinnahmen geht
    an ihn.
    @key p178/abs1/satz2 -/
def leistungMitFonds (traeger fonds : Nat) : Nat := GSVG.Schadenersatz.leistungMitFonds190 traeger fonds

/-- § 178 Abs 1 Satz 3.
    @key p178/abs1/satz3 -/
def ueberweisungAnFonds (ungedeckt verwaltungskostenAnteil : Nat) : Nat :=
  GSVG.Schadenersatz.ueberweisungAnFonds190 ungedeckt verwaltungskostenAnteil

/-- § 178 Abs 1 Satz 5: Krankenbehandlung wird mit dem doppelten Betrag der ärztlichen Hilfe abgegolten.
    @key p178/abs1/satz5 -/
def abgeltungKrankenbehandlung (aerztlicheHilfe : Nat) : Nat := GSVG.Schadenersatz.abgeltungKrankenbehandlung aerztlicheHilfe

/-- § 178 Abs 2: Rechnet der Träger Zahlungen an, die der Ersatzpflichtige in Unkenntnis des Übergangs geleistet hat, erlischt der
    übergegangene Anspruch insoweit.
    @key p178/abs2/satz1
    @key p178/abs2/satz2 -/
def anspruchNachAnrechnung (uebergegangen gezahlt angerechnet : Nat) (inUnkenntnis : Bool) : Nat :=
  GSVG.Schadenersatz.anspruchNachAnrechnung190 uebergegangen gezahlt angerechnet inUnkenntnis

/-- § 178 Abs 3: Gegen Dienstnehmer desselben Betriebes nur bei Vorsatz oder grober Fahrlässigkeit oder bei einem Verkehrsmittel
    mit erhöhter Haftpflicht (dann bis zur Haftpflichtsumme).
    @key p178/abs3/satz1
    @key p178/abs3/lita
    @key p178/abs3/litb
    @key p178/abs3/s1 -/
def regress (dienstnehmerImSelbenBetrieb : Bool) (verschulden : Verschuldensgrad) (verkehrsmittel : Bool) (summe : Nat) :
    Legalzession332.Regress :=
  GSVG.Schadenersatz.regress190 dienstnehmerImSelbenBetrieb verschulden verkehrsmittel summe

/-- § 179: Reicht die Haftpflichtsumme nicht, geht das gerichtlich festgestellte Schmerzengeld vor; die Träger teilen den Rest im
    Verhältnis ihrer Forderungen (Cent).
    @key p179/t1/satz1
    @key p179/t1/satz2 -/
def anteil (summe festgestelltesSchmerzengeld forderung alleForderungen : Nat) : Nat :=
  GSVG.Schadenersatz.anteil191 summe festgestelltesSchmerzengeld forderung alleForderungen

/-- § 180: Für die Verjährung der Ersatzansprüche gilt § 1489 ABGB.
    @key p180/t1 -/
def verjaehrung (f : ABGB.VerjaehrungSchadenersatz.Fall) (klage : AustrianLawLean.AVG.Fristen.Tag) : Wertung :=
  GSVG.Schadenersatz.verjaehrung192 f klage

theorem bsvg_ersatz_schaden :
    uebergegangen true .schmerzengeld 500000 300000 = some 0 ∧ uebergegangen false .schmerzengeld 500000 300000 = none ∧
    bleibt true .schmerzengeld 500000 300000 = some 500000 ∧ abgeltungKrankenbehandlung 400 = 800 ∧
    anspruchNachAnrechnung 1000 300 300 true = 700 ∧ anspruchNachAnrechnung 1000 300 300 false = 1000 ∧
    anteil 100000 40000 60000 90000 = 40000 ∧ anteil 200000 40000 60000 90000 = 60000 ∧ leistungMitFonds 100 30 = 130 ∧
    regress true .leicht false 0 = .ausgeschlossen ∧ ueberweisungAnFonds 500 100 = 400 := by decide +kernel

end AustrianLawLean.BSVG.Ersatz
