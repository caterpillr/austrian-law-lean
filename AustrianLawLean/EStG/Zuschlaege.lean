import AustrianLawLean.Grundlagen.Wertung

/-!
# Zulagen und Zuschläge (§ 68 EStG 1988)

Fassung: RIS, geltende Fassung vom 30. Dezember 2026, CC BY 4.0, EStG 1988 (Gesetzesnummer `10004570`): § 68 (`NOR40282703`).
Das Modul rechnet die Steuerfreiheit von Schmutz-, Erschwernis- und Gefahrenzulagen sowie von Zuschlägen für Sonntags-, Feiertags- und Nachtarbeit (400 Euro monatlich, bei überwiegender Nachtarbeit 600 Euro) und von Zuschlägen für die ersten zehn Überstunden (zusätzlich 120 Euro) und prüft, wann Arbeitszeit eine Überstunde und eine Zulage begünstigt ist. Die Besteuerung nach dem Tarif steht in `Tarif`, die Lohnsteuer im Ganzen in `Lohnsteuer`.
Zitate ohne Änderungsvermerk wurden am 15. Dezember 2026 gelesen, damals: § 68 `NOR40278426`.

Zitate:
* **§ 68 EStG 1988:**
  * § 68 Abs 1: „Schmutz-, Erschwernis- und Gefahrenzulagen, Zuschläge für Sonntags-, Feiertags- und Nachtarbeit und mit diesen Arbeiten zusammenhängende Überstundenzuschläge sowie Feiertagsarbeitsentgelt gemäß § 9 Abs. 5 Arbeitsruhegesetz (ARG) oder vergleichbarer gesetzlicher Regelungen sind insgesamt bis 400 Euro monatlich steuerfrei.“
  * § 68 Abs 2: „Zusätzlich zu Abs. 1 sind Zuschläge für die ersten zehn Überstunden im Monat im Ausmaß von höchstens 50% des Grundlohnes, insgesamt höchstens jedoch 120 Euro monatlich, steuerfrei.“
  * § 68 Abs 3: „Soweit Zulagen und Zuschläge durch Abs. 1 und 2 nicht erfaßt werden, sind sie nach dem Tarif zu versteuern.“
  * § 68 Abs 4 Satz 1: „Als Überstunde gilt jede über die Normalarbeitszeit hinaus geleistete Arbeitsstunde.“
  * § 68 Abs 4 Satz 2: „Als Normalarbeitszeit gilt jene Arbeitszeit, die auf Grund“
  * § 68 Abs 4 Z 1: „gesetzlicher Vorschriften,“
  * § 68 Abs 4 Z 2: „von Dienstordnungen der Gebietskörperschaften,“
  * § 68 Abs 4 Z 3: „aufsichtsbehördlich genehmigter Dienst(Besoldungs)ordnungen der Körperschaften des öffentlichen Rechts,“
  * § 68 Abs 4 Z 4: „der vom Österreichischen Gewerkschaftsbund für seine Bediensteten festgelegten Arbeitsordnung,“
  * § 68 Abs 4 Z 5: „von Kollektivverträgen oder Betriebsvereinbarungen, die auf Grund besonderer kollektivvertraglicher Ermächtigungen abgeschlossen worden sind,“
  * § 68 Abs 4 Z 6: „von Betriebsvereinbarungen, die wegen Fehlens eines kollektivvertragsfähigen Vertragsteiles (§ 4 des Arbeitsverfassungsgesetzes, BGBl. Nr. 22/1974) auf der Arbeitgeberseite zwischen einem einzelnen Arbeitgeber und dem kollektivvertragsfähigen Vertragsteil auf der Arbeitnehmerseite abgeschlossen wurden,“
  * § 68 Abs 4 Schlussteil: „festgesetzt wird oder die“
  * § 68 Abs 4 Z 7 Satz 1: „innerbetrieblich für alle Arbeitnehmer oder bestimmte Gruppen von Arbeitnehmern allgemein übliche Normalarbeitszeit.“
  * § 68 Abs 4 Z 7 Satz 2: „Als Überstunde gilt jedoch nur jene Arbeitszeit, die 40 Stunden in der Woche übersteigt oder durch die die Tagesarbeitszeit überschritten wird, die sich auf Grund der Verteilung einer mindestens 40stündigen wöchentlichen Normalarbeitszeit auf die einzelnen Arbeitstage ergibt.“
  * § 68 Abs 4 Schlussteil: „Als Überstundenzuschläge gelten die durch die Vorschriften im Sinne der Z 1 bis 6 festgelegten Zuschläge oder die im Sinne der Z 7 innerbetrieblich für alle Arbeitnehmer oder bestimmte Gruppen von Arbeitnehmern allgemein gewährten Zuschläge.“
  * § 68 Abs 5 Satz 1: „Unter Schmutz-, Erschwernis- und Gefahrenzulagen sind jene Teile des Arbeitslohnes zu verstehen, die dem Arbeitnehmer deshalb gewährt werden, weil die von ihm zu leistenden Arbeiten überwiegend unter Umständen erfolgen, die“
  * § 68 Abs 5 Strich 1: „in erheblichem Maß zwangsläufig eine Verschmutzung des Arbeitnehmers und seiner Kleidung bewirken,“
  * § 68 Abs 5 Strich 2: „im Vergleich zu den allgemein üblichen Arbeitsbedingungen eine außerordentliche Erschwernis darstellen, oder“
  * § 68 Abs 5 Strich 3: „infolge der schädlichen Einwirkungen von gesundheitsgefährdenden Stoffen oder Strahlen, von Hitze, Kälte oder Nässe, von Gasen, Dämpfen, Säuren, Laugen, Staub oder Erschütterungen oder infolge einer Sturz- oder anderen Gefahr zwangsläufig eine Gefährdung von Leben, Gesundheit oder körperlicher Sicherheit des Arbeitnehmers mit sich bringen.“
  * § 68 Abs 5 Schlussteil: „Diese Zulagen sind nur begünstigt, soweit sie“
  * § 68 Abs 5 Z 1: „auf Grund gesetzlicher Vorschriften,“
  * § 68 Abs 5 Z 2: „auf Grund von Gebietskörperschaften erlassener Dienstordnungen,“
  * § 68 Abs 5 Z 3: „auf Grund aufsichtsbehördlich genehmigter Dienst(Besoldungs)ordnungen der Körperschaften des öffentlichen Rechts,“
  * § 68 Abs 5 Z 4: „auf Grund der vom Österreichischen Gewerkschaftsbund für seine Bediensteten festgelegten Arbeitsordnung,“
  * § 68 Abs 5 Z 5: „auf Grund von Kollektivverträgen oder Betriebsvereinbarungen, die auf Grund besonderer kollektivvertraglicher Ermächtigungen abgeschlossen worden sind,“
  * § 68 Abs 5 Z 6: „auf Grund von Betriebsvereinbarungen, die wegen Fehlens eines kollektivvertragsfähigen Vertragsteiles (§ 4 des Arbeitsverfassungsgesetzes, BGBl. Nr. 22/1974) auf der Arbeitgeberseite zwischen einem einzelnen Arbeitgeber und dem kollektivvertragsfähigen Vertragsteil auf der Arbeitnehmerseite abgeschlossen wurden,“
  * § 68 Abs 5 Z 7: „innerbetrieblich für alle Arbeitnehmer oder bestimmte Gruppen von Arbeitnehmern“
  * § 68 Abs 5 Schlussteil: „gewährt werden.“
  * § 68 Abs 6 Satz 1: „Als Nachtarbeit gelten zusammenhängende Arbeitszeiten von mindestens 3 Stunden, die auf Grund betrieblicher Erfordernisse zwischen 19 Uhr und 7 Uhr erbracht werden müssen.“
  * § 68 Abs 6 Satz 2: „Für Arbeitnehmer, deren Normalarbeitszeit im Lohnzahlungszeitraum überwiegend in der Zeit von 19 Uhr bis 7 Uhr liegt, erhöht sich der Freibetrag gemäß Abs. 1 um 50%.“
  * § 68 Abs 7 Satz 1: „Gemäß Abs. 1 bis 5 sind auch zu behandeln“
  * § 68 Abs 7 Strich 1: „Zulagen und Zuschläge, die in dem an freigestellte Mitglieder des Betriebsrates fortgezahlten Entgelt enthalten sind,“
  * § 68 Abs 7 Strich 2: „gleichartige Zulagen und Zuschläge an Personalvertreter im Sinne des Bundes-Personalvertretungsgesetzes und ähnlicher landesgesetzlicher Vorschriften,“
  * § 68 Abs 7 Strich 3: „Zulagen und Zuschläge, die im Arbeitslohn, der an den Arbeitnehmer im Krankheitsfall weitergezahlt wird, enthalten sind.“
  * § 68 Abs 8: „Schmutz-, Erschwernis- und Gefahrenzulagen, in Überstundenentlohnungen enthaltene Zuschläge für Mehrarbeit und Zuschläge für Sonntags-, Feiertags- und Nachtarbeit sind bei den im § 67 Abs. 11 genannten Personen unter Anwendung der Abs. 1 bis 6 zu versteuern, sofern auf Grund eines Vertrages über Rechtsschutz und Rechtshilfe in Abgabensachen überprüft werden kann, daß die Voraussetzungen der Abs. 1 bis 6 vorliegen.“
  * § 68 Abs 9: „Sieht eine lohngestaltende Vorschrift im Sinne des Abs. 5 Z 1 bis 6 vor, dass an Sonntagen regelmäßig Arbeitsleistungen zu erbringen sind und dafür ein Wochentag als Ersatzruhetag (Wochenruhe) zusteht, sind Zuschläge und Überstundenzuschläge am Ersatzruhetag wie Zuschläge gemäß Abs. 1 zu behandeln, wenn derartige Zuschläge für an Sonntagen geleistete Arbeit nicht zustehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 68 (0 Treffer); 0 Treffer heißt nur, dass unter dieser Zitierung nichts verzeichnet ist. Nicht abgefragt: VwGH und VfGH.

## Spannungen

**Wortlautfragen ohne Rechtsprechung** (nicht als Spannung geführt):
* Abs 2: „Zuschläge für die ersten zehn Überstunden im Monat“ sind „zusätzlich zu Abs. 1“ steuerfrei; Abs 1 nennt aber auch „mit diesen Arbeiten zusammenhängende Überstundenzuschläge“. Wie ein Überstundenzuschlag verteilt wird, der unter beide Absätze fällt, sagt der Text nicht; das Modell führt die Zuschläge des Abs 2 und des Abs 1 als getrennte Eingaben (der Aufrufer ordnet zu).
* Abs 2 „im Ausmaß von höchstens 50% des Grundlohnes“: Das Modell vergleicht mit der Hälfte des Grundlohnes der zehn Überstunden (abgerundet auf ganze Cent); der Text sagt nicht, ob der Grundlohn je Stunde oder der Grundlohn der Überstunden gemeint ist.
* Abs 5: Nicht ausdrücklich geregelt ist, was „überwiegend“ im Satz über die Umstände der Arbeiten bedeutet; die Umstände sind Wertungen. Zur Zahl „überwiegend“ in Abs 6 Satz 2 (Nachtarbeit in der Normalarbeitszeit) nimmt das Modell „mehr als die Hälfte“ an (`ueberwiegend_nachts_grenze`).
* Abs 6 Satz 2 erhöht den Freibetrag des Abs 1 „um 50%“; ob damit auch der Betrag des Abs 2 steigt, sagt der Text nicht, das Modell erhöht nur Abs 1 (`nacht_erhoeht_nicht_abs2`).

## Befunde

* **Freibeträge (`abs1_grenzen`, `abs2_grenzen`, `abs1_und_abs2_zusammen`, `freibetrag_beispiele`):** 400 Euro (bei überwiegender Nachtarbeit 600 Euro) nach Abs 1, zusätzlich bis 120 Euro und höchstens die Hälfte des Grundlohnes nach Abs 2; ein Cent darüber ist tarifpflichtig.
* **Nichts geht verloren (`besteuerung_summe`, `freiAbs1_monoton`, `freiAbs1_ist_minimum`):** Steuerfreier und tarifpflichtiger Teil ergeben zusammen die Summe der Zulagen; mehr Zulagen ergeben nie weniger steuerfreien Betrag.
* **Überwiegend (`ueberwiegend_nachts_grenze`):** Genau die Hälfte ist nicht überwiegend.
* **Überstunden (`ueberstunde_gesetz`, `ueberstunde_innerbetrieblich`, `ueberstundenzuschlag_beispiele`):** Bei innerbetrieblich üblicher Normalarbeitszeit zählt nur Arbeitszeit über 40 Wochenstunden oder über der Tagesgrenze.
* **Zulagen und Nachtarbeit (`grundlagen_beispiele`, `zulageart_beispiele`, `nachtarbeit_grenzen`, `ersatzruhetag_beispiele`):** Z 1 bis 6 des Abs 5 genügen, Z 7 nur bei allgemeiner Gewährung, andere Grundlagen nie; Nachtarbeit setzt drei zusammenhängende Stunden zwischen 19 und 7 Uhr voraus.

**Annahmen:**

Beträge in Cent, Zeiten in Minuten, Monat als Lohnzahlungszeitraum. Ob die Zulagen und Zuschläge dem Abs 1 oder dem Abs 2 zuzuordnen sind, ist Eingabe. Die Hälfte des Grundlohnes wird auf ganze Cent abgerundet. Die Umstände des Abs 5 (Verschmutzung, Erschwernis, Gefährdung), die „allgemeine“ Gewährung nach Z 7 und das betriebliche Erfordernis der Nachtarbeit sind Wertungen des Aufrufers.

Nebenaussagen, die nur im Kommentar stehen: die Gleichstellung des Abs 7 (freigestellte Betriebsräte und Personalvertreter, weitergezahlter Arbeitslohn im Krankheitsfall) und der Verweis des Abs 8 auf § 67 Abs 11 sind nicht gerechnet (siehe „Nicht modelliert“).

## Mutationstest

`tools/mutiere.py` (Stand der Korrekturrunde): 69 Mutanten, 68 gültig, 66 getötet, 2 überlebt, 1 ungültig; Sätze ohne brechenden Mutanten: `freiAbs1_monoton`; Definitionen ohne Killer: keine.
Überlebende Mutanten und ihre Behandlung:
* `zulageArt`, `zulageBegruenstigt` (vertauschte Argumente von `Wertung.oder` und `Wertung.und`): gleichwertig, beide Verknüpfungen sind kommutativ.
* `freiAbs1_monoton` gilt für jede monotone Definition und bricht daher keinen Mutanten; `freiAbs1_ist_minimum` und `freiAbs1_beispiele` binden `freiAbs1Cent` an das Minimum aus Zulagen und Freibetrag.

## Nicht modelliert

* @nicht-modelliert p68/abs7: Gleichstellungsverweis: Zulagen und Zuschläge für freigestellte Betriebsräte, Personalvertreter und im Krankheitsfall weitergezahlter Arbeitslohn „sind auch zu behandeln“ wie nach Abs 1 bis 5; ohne eigene Zahl oder Frist, die Rechenregeln stehen in Abs 1 bis 6
* @nicht-modelliert p68/abs8: Verweis auf die Personen des § 67 Abs 11 und eine Überprüfbarkeit auf Grund eines Rechtsschutz- und Rechtshilfevertrages in Abgabensachen, Voraussetzung ohne Zahl oder Frist; § 67 Abs 11 steht nicht in diesem Modul


**Änderung BGBl. I Nr. 129/2026** (§ 68 Abs 5 erster Teilstrich, `NOR40282703`, erstmalig für Lohnzahlungszeiträume nach dem 31. Dezember 2026, § 124b Z 512): Verschmutzung zählt „unabhängig davon, ob der Arbeitnehmer den Aufwand zur Beseitigung der Verschmutzung selbst zu tragen hat“. Die Verschmutzung bleibt Eingabe (Wertung), das Ergebnis ändert sich nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 68 EStG 1988 (Schmutz-, Erschwernis- und Gefahrenzulagen, Sonntags-, Feiertags- und Nachtzuschläge, Überstundenzuschläge: 400 und 120 Euro monatlich) | `abs1_grenzen`, `abs2_grenzen`, `besteuerung_summe`, `ueberstunde_innerbetrieblich`

namespace AustrianLawLean.EStG.Zuschlaege

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Steuerfreie Beträge (Abs 1, 2, 3 und 6) -/

/-- 400 Euro in Cent. -/
def grenzeAbs1Cent : Nat := 40000

/-- 120 Euro in Cent. -/
def grenzeAbs2Cent : Nat := 12000

/-- @key p68/abs6/satz2
    Überwiegt die Nachtarbeit in der Normalarbeitszeit des Lohnzahlungszeitraums (mehr als die Hälfte
    liegt zwischen 19 Uhr und 7 Uhr; genau die Hälfte überwiegt nicht), erhöht sich der Freibetrag des
    Abs 1 um 50 %. Zeiten in Minuten. -/
def ueberwiegendNachts (nachtMinuten normalarbeitszeitMinuten : Nat) : Bool :=
  normalarbeitszeitMinuten < 2 * nachtMinuten

/-- @key p68/abs1, p68/abs6/satz2
    Der Freibetrag des Abs 1: 400 Euro monatlich, bei überwiegender Nachtarbeit um 50 % mehr (600 Euro). -/
def freibetragAbs1Cent (ueberwiegendNachts : Bool) : Nat :=
  if ueberwiegendNachts then grenzeAbs1Cent + grenzeAbs1Cent * 50 / 100 else grenzeAbs1Cent

/-- Die Zulagen und Zuschläge eines Monats (Lohnzahlungszeitraum), in Cent. -/
structure Monat where
  /-- Begünstigte Schmutz-, Erschwernis- und Gefahrenzulagen, Zuschläge für Sonntags-, Feiertags- und
      Nachtarbeit und damit zusammenhängende Überstundenzuschläge sowie Feiertagsarbeitsentgelt (Abs 1). -/
  abs1Cent : Nat
  /-- Zuschläge für die ersten zehn Überstunden im Monat (Abs 2). -/
  ueberstundenzuschlag10Cent : Nat
  /-- Der Grundlohn dieser Überstunden (Bezugsgröße der 50 %). -/
  grundlohn10Cent : Nat
  /-- Zulagen und Zuschläge, die Abs 1 und 2 nicht erfassen (Abs 3). -/
  weitereCent : Nat
  /-- Überwiegt die Nachtarbeit (Abs 6 Satz 2)? -/
  ueberwiegendNachts : Bool

/-- @key p68/abs2
    Zusätzlich steuerfrei sind Zuschläge für die ersten zehn Überstunden im Ausmaß von höchstens 50 % des
    Grundlohnes, insgesamt höchstens 120 Euro (die Hälfte des Grundlohnes abgerundet auf ganze Cent). -/
def freiAbs2Cent (m : Monat) : Nat :=
  min (min m.ueberstundenzuschlag10Cent (m.grundlohn10Cent / 2)) grenzeAbs2Cent

/-- @key p68/abs1
    Steuerfrei nach Abs 1: die Zulagen bis zum Freibetrag. -/
def freiAbs1Cent (m : Monat) : Nat := min m.abs1Cent (freibetragAbs1Cent m.ueberwiegendNachts)

/-- Das Ergebnis: steuerfreier und tarifpflichtiger Teil. -/
structure Ergebnis where
  steuerfreiCent : Nat
  tarifCent : Nat
  deriving DecidableEq, Repr

/-- @key p68/abs3
    Was Abs 1 und 2 nicht erfassen, wird nach dem Tarif versteuert: der Rest über den Freibeträgen und
    die weiteren Zulagen. -/
def besteuerung (m : Monat) : Ergebnis :=
  { steuerfreiCent := freiAbs1Cent m + freiAbs2Cent m,
    tarifCent := (m.abs1Cent - freiAbs1Cent m) + (m.ueberstundenzuschlag10Cent - freiAbs2Cent m) + m.weitereCent }

/-- @key p68/abs9
    Zuschläge und Überstundenzuschläge am Ersatzruhetag (Wochenruhe) gelten wie Zuschläge nach Abs 1, wenn
    eine lohngestaltende Vorschrift regelmäßige Sonntagsarbeit mit einem Wochentag als Ersatzruhetag
    vorsieht und für die Sonntagsarbeit solche Zuschläge nicht zustehen. -/
def ersatzruhetagWieAbs1 (sonntagsarbeitRegelmaessigVorgesehen sonntagszuschlagStehtZu : Bool) : Bool :=
  sonntagsarbeitRegelmaessigVorgesehen && !sonntagszuschlagStehtZu

/-! ## Überstunden (Abs 4) -/

/-- Auf welcher Grundlage die Normalarbeitszeit festgesetzt ist. -/
inductive Normalarbeitszeit where
  /-- Z 1: gesetzliche Vorschriften. -/
  | gesetz
  /-- Z 2: Dienstordnungen der Gebietskörperschaften. -/
  | dienstordnungGebietskoerperschaft
  /-- Z 3: aufsichtsbehördlich genehmigte Dienst(Besoldungs)ordnungen der Körperschaften des öffentlichen Rechts. -/
  | dienstordnungKoerperschaft
  /-- Z 4: die vom ÖGB für seine Bediensteten festgelegte Arbeitsordnung. -/
  | oegbArbeitsordnung
  /-- Z 5: Kollektivverträge oder Betriebsvereinbarungen auf Grund besonderer kollektivvertraglicher Ermächtigung. -/
  | kollektivvertragErmaechtigt
  /-- Z 6: Betriebsvereinbarungen bei fehlendem kollektivvertragsfähigen Vertragsteil auf Arbeitgeberseite. -/
  | betriebsvereinbarungOhneKvFaehigen
  /-- Z 7: die innerbetrieblich allgemein übliche Normalarbeitszeit. -/
  | innerbetrieblich
  deriving DecidableEq, Repr

/-- 40 Stunden in Minuten. -/
def vierzigStundenMinuten : Nat := 2400

/-- @key p68/abs4/satz1, p68/abs4/satz2, p68/abs4/z1, p68/abs4/z2, p68/abs4/z3, p68/abs4/z4, p68/abs4/z5, p68/abs4/z6, p68/abs4/s1, p68/abs4/z7
    Ist Arbeitszeit eine Überstunde? Sie liegt über der Normalarbeitszeit des Tages; bei der
    innerbetrieblich üblichen Normalarbeitszeit (Z 7) zählt sie jedoch nur, wenn sie 40 Stunden in der
    Woche übersteigt oder die Tagesarbeitszeit überschreitet, die sich aus der Verteilung einer
    mindestens 40-stündigen Wochen-Normalarbeitszeit ergibt (`tagesgrenzeMinuten`). Zeiten in Minuten. -/
def istUeberstunde (q : Normalarbeitszeit) (tagMinuten wocheMinuten normalTagMinuten tagesgrenzeMinuten : Nat) : Bool :=
  normalTagMinuten < tagMinuten &&
    (match q with
     | .innerbetrieblich => vierzigStundenMinuten < wocheMinuten || tagesgrenzeMinuten < tagMinuten
     | _ => true)

/-- @key p68/abs4/s2
    Als Überstundenzuschläge gelten die durch die Vorschriften der Z 1 bis 6 festgelegten Zuschläge oder
    die im Sinn der Z 7 innerbetrieblich allgemein gewährten Zuschläge. Trifft keines zu, sagt der Text nicht,
    dass es kein Überstundenzuschlag ist (`none`). -/
def istUeberstundenzuschlag (festgelegtNachZ1bis6 innerbetrieblichAllgemeinGewaehrt : Bool) : Option Bool :=
  if festgelegtNachZ1bis6 || innerbetrieblichAllgemeinGewaehrt then some true else none

/-! ## Zulagen (Abs 5) und Nachtarbeit (Abs 6) -/

/-- Auf welcher Grundlage eine Schmutz-, Erschwernis- oder Gefahrenzulage gewährt wird. -/
inductive Grundlage where
  | gesetz
  | dienstordnungGebietskoerperschaft
  | dienstordnungKoerperschaft
  | oegbArbeitsordnung
  | kollektivvertragErmaechtigt
  | betriebsvereinbarungOhneKvFaehigen
  /-- Z 7: innerbetrieblich für alle oder bestimmte Gruppen von Arbeitnehmern gewährt. -/
  | innerbetrieblich
  /-- Eine andere Grundlage, etwa ein Einzelvertrag. -/
  | andere
  deriving DecidableEq, Repr

/-- @key p68/abs5/s1, p68/abs5/z1, p68/abs5/z2, p68/abs5/z3, p68/abs5/z4, p68/abs5/z5, p68/abs5/z6, p68/abs5/z7, p68/abs5/s2
    Die Zulagen sind nur begünstigt, soweit sie auf einer der sieben Grundlagen beruhen. Z 1 bis 6 genügen;
    Z 7 verlangt, dass die Zulage für alle Arbeitnehmer oder bestimmte Gruppen allgemein gewährt wird
    (Wertung `allgemein`); jede andere Grundlage genügt nicht („nur“). -/
def grundlageBegruenstigt (g : Grundlage) (allgemein : Wertung) : Wertung :=
  match g with
  | .innerbetrieblich => allgemein
  | .andere => .nein
  | _ => .ja

/-- @key p68/abs5/satz1, p68/abs5/strich1, p68/abs5/strich2, p68/abs5/strich3
    Eine Schmutz-, Erschwernis- oder Gefahrenzulage liegt vor, wenn die Arbeiten überwiegend unter
    Umständen erfolgen, die eine erhebliche Verschmutzung, eine außerordentliche Erschwernis oder eine
    Gefährdung bewirken: es genügt einer der drei Umstände (Wertungen). -/
def zulageArt (verschmutzung erschwernis gefaehrdung : Wertung) : Wertung :=
  Wertung.oder verschmutzung (Wertung.oder erschwernis gefaehrdung)

/-- Die Zulage ist begünstigt, wenn sie von der Art her eine solche ist und auf einer der Grundlagen beruht. -/
def zulageBegruenstigt (verschmutzung erschwernis gefaehrdung : Wertung) (g : Grundlage) (allgemein : Wertung) : Wertung :=
  Wertung.und (zulageArt verschmutzung erschwernis gefaehrdung) (grundlageBegruenstigt g allgemein)

/-- @key p68/abs6/satz1
    Nachtarbeit sind zusammenhängende Arbeitszeiten von mindestens drei Stunden, die zwischen 19 Uhr und
    7 Uhr erbracht werden; dass sie auf Grund betrieblicher Erfordernisse erbracht werden müssen, ist eine
    Wertung (`erfordernis`). Fehlt Dauer oder Lage, ist es feststehend keine Nachtarbeit. -/
def nachtarbeit (zusammenhaengendMinuten : Nat) (zwischen19Und7 : Bool) (erfordernis : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (180 ≤ zusammenhaengendMinuten && zwischen19Und7)) erfordernis

/-! ## Sätze -/

/-- Muster-Monat. -/
def musterMonat : Monat :=
  { abs1Cent := 0, ueberstundenzuschlag10Cent := 0, grundlohn10Cent := 0, weitereCent := 0, ueberwiegendNachts := false }

/-- Grenzfälle des Abs 1: 400 Euro sind noch frei, ein Cent mehr ist tarifpflichtig; bei überwiegender
    Nachtarbeit sind es 600 Euro. -/
theorem abs1_grenzen :
    besteuerung { musterMonat with abs1Cent := 40000 } = ⟨40000, 0⟩ ∧
    besteuerung { musterMonat with abs1Cent := 40001 } = ⟨40000, 1⟩ ∧
    besteuerung { musterMonat with abs1Cent := 60000, ueberwiegendNachts := true } = ⟨60000, 0⟩ ∧
    besteuerung { musterMonat with abs1Cent := 60001, ueberwiegendNachts := true } = ⟨60000, 1⟩ ∧
    besteuerung { musterMonat with abs1Cent := 60001, ueberwiegendNachts := false } = ⟨40000, 20001⟩ := by decide

/-- Abs 2: höchstens 120 Euro, höchstens die Hälfte des Grundlohnes, höchstens der tatsächliche Zuschlag. -/
theorem abs2_grenzen :
    freiAbs2Cent { musterMonat with ueberstundenzuschlag10Cent := 12000, grundlohn10Cent := 24000 } = 12000 ∧
    freiAbs2Cent { musterMonat with ueberstundenzuschlag10Cent := 12001, grundlohn10Cent := 30000 } = 12000 ∧
    freiAbs2Cent { musterMonat with ueberstundenzuschlag10Cent := 12000, grundlohn10Cent := 23999 } = 11999 ∧
    freiAbs2Cent { musterMonat with ueberstundenzuschlag10Cent := 5000, grundlohn10Cent := 24000 } = 5000 := by decide

/-- Abs 3: Der Teil über den Freibeträgen und weitere Zulagen sind tarifpflichtig; Abs 2 ergänzt Abs 1,
    ersetzt es nicht: beide Freibeträge sind unabhängig voneinander voll nutzbar. -/
theorem abs1_und_abs2_zusammen :
    besteuerung { abs1Cent := 40000, ueberstundenzuschlag10Cent := 12000, grundlohn10Cent := 24000, weitereCent := 500,
                  ueberwiegendNachts := false } = ⟨52000, 500⟩ ∧
    besteuerung { abs1Cent := 50000, ueberstundenzuschlag10Cent := 13000, grundlohn10Cent := 26000, weitereCent := 0,
                  ueberwiegendNachts := false } = ⟨52000, 11000⟩ := by decide

/-- Es geht nichts verloren: steuerfreier und tarifpflichtiger Teil ergeben zusammen die Summe aller
    Zulagen. -/
theorem besteuerung_summe (m : Monat) :
    (besteuerung m).steuerfreiCent + (besteuerung m).tarifCent = m.abs1Cent + m.ueberstundenzuschlag10Cent + m.weitereCent := by
  unfold besteuerung freiAbs1Cent freiAbs2Cent
  simp only
  omega

/-- Mehr Zulagen bedeuten nie weniger steuerfreien Betrag. -/
theorem freiAbs1_monoton (m : Monat) (x : Nat) (h : m.abs1Cent ≤ x) :
    freiAbs1Cent m ≤ freiAbs1Cent { m with abs1Cent := x } := by
  unfold freiAbs1Cent
  simp only
  omega

/-- Der Freibetrag ist 400 Euro, mit überwiegender Nachtarbeit 600 Euro. -/
theorem freibetrag_beispiele : freibetragAbs1Cent false = 40000 ∧ freibetragAbs1Cent true = 60000 := by decide

/-- „Überwiegend“ heißt mehr als die Hälfte: genau die Hälfte überwiegt nicht. -/
theorem ueberwiegend_nachts_grenze :
    ueberwiegendNachts 241 480 = true ∧ ueberwiegendNachts 240 480 = false ∧ ueberwiegendNachts 0 0 = false := by decide

/-- Der Freibetrag der Nachtarbeit gilt nur für Abs 1, nicht für Abs 2: ein Zuschlag über den 120 Euro bleibt
    auch bei überwiegender Nachtarbeit tarifpflichtig. -/
theorem nacht_erhoeht_nicht_abs2 :
    freiAbs2Cent { musterMonat with ueberstundenzuschlag10Cent := 20000, grundlohn10Cent := 90000, ueberwiegendNachts := true } = 12000 := by
  decide

/-- Überstunde bei gesetzlicher Normalarbeitszeit: schon eine Minute über der Normalarbeitszeit des Tages. -/
theorem ueberstunde_gesetz :
    istUeberstunde .gesetz 481 2000 480 500 = true ∧ istUeberstunde .gesetz 480 3000 480 500 = false := by decide

/-- Innerbetriebliche Normalarbeitszeit: eine Überstunde nur, wenn die Woche 40 Stunden übersteigt oder die
    Tagesgrenze überschritten wird. -/
theorem ueberstunde_innerbetrieblich :
    istUeberstunde .innerbetrieblich 481 2401 480 600 = true ∧
    istUeberstunde .innerbetrieblich 481 2400 480 600 = false ∧
    istUeberstunde .innerbetrieblich 601 2400 480 600 = true ∧
    istUeberstunde .innerbetrieblich 600 2400 480 600 = false ∧
    istUeberstunde .innerbetrieblich 480 2500 480 600 = false := by decide

/-- Überstundenzuschläge: nach Z 1 bis 6 oder Z 7 ja, sonst sagt der Text nichts. -/
theorem ueberstundenzuschlag_beispiele :
    istUeberstundenzuschlag true false = some true ∧ istUeberstundenzuschlag false true = some true ∧
    istUeberstundenzuschlag false false = none := by decide

/-- Grundlagen der Zulagen: Z 1 bis 6 genügen, Z 7 nur bei „allgemein“, eine andere Grundlage nie. -/
theorem grundlagen_beispiele :
    grundlageBegruenstigt .gesetz .offen = .ja ∧ grundlageBegruenstigt .kollektivvertragErmaechtigt .nein = .ja ∧
    grundlageBegruenstigt .innerbetrieblich .ja = .ja ∧ grundlageBegruenstigt .innerbetrieblich .offen = .offen ∧
    grundlageBegruenstigt .innerbetrieblich .nein = .nein ∧ grundlageBegruenstigt .andere .ja = .nein := by decide

/-- Art der Zulage: ein Umstand genügt; sind alle verneint, ist es keine solche Zulage; feststehend schlägt
    offen (ein bejahter Umstand entscheidet trotz offener anderer). -/
theorem zulageart_beispiele :
    zulageArt .ja .offen .offen = .ja ∧ zulageArt .nein .nein .nein = .nein ∧ zulageArt .nein .offen .nein = .offen ∧
    zulageBegruenstigt .nein .nein .nein .gesetz .ja = .nein ∧ zulageBegruenstigt .ja .nein .nein .andere .ja = .nein ∧
    zulageBegruenstigt .ja .nein .nein .gesetz .offen = .ja := by decide

/-- Nachtarbeit: drei Stunden zusammenhängend, zwischen 19 und 7 Uhr; weniger oder außerhalb: nein, auch
    wenn das betriebliche Erfordernis offen ist; ist sie nach Dauer und Lage gegeben, hängt es am Erfordernis. -/
theorem nachtarbeit_grenzen :
    nachtarbeit 180 true .ja = .ja ∧ nachtarbeit 179 true .ja = .nein ∧ nachtarbeit 180 false .ja = .nein ∧
    nachtarbeit 179 true .offen = .nein ∧ nachtarbeit 180 true .offen = .offen ∧ nachtarbeit 180 true .nein = .nein := by
  decide

/-- Ersatzruhetag: nur wenn regelmäßige Sonntagsarbeit vorgesehen ist und kein Sonntagszuschlag zusteht. -/
theorem ersatzruhetag_beispiele :
    ersatzruhetagWieAbs1 true false = true ∧ ersatzruhetagWieAbs1 true true = false ∧
    ersatzruhetagWieAbs1 false false = false := by decide

/-- Der steuerfreie Teil nach Abs 1 ist der kleinere Wert aus Zulagen und Freibetrag (Beispiele am Rand). -/
theorem freiAbs1_beispiele :
    freiAbs1Cent ⟨39999, 0, 0, 0, false⟩ = 39999 ∧ freiAbs1Cent ⟨40000, 0, 0, 0, false⟩ = 40000 ∧
    freiAbs1Cent ⟨40001, 0, 0, 0, false⟩ = 40000 ∧ freiAbs1Cent ⟨60001, 0, 0, 0, true⟩ = 60000 := by decide

/-- Der steuerfreie Teil nach Abs 1 ist weder größer als die Zulagen noch als der Freibetrag, und er ist einer
    von beiden (das Minimum). Das bindet `freiAbs1Cent` anders als die Monotonie. -/
theorem freiAbs1_ist_minimum (m : Monat) :
    freiAbs1Cent m ≤ m.abs1Cent ∧ freiAbs1Cent m ≤ freibetragAbs1Cent m.ueberwiegendNachts ∧
    (freiAbs1Cent m = m.abs1Cent ∨ freiAbs1Cent m = freibetragAbs1Cent m.ueberwiegendNachts) := by
  unfold freiAbs1Cent
  omega

end AustrianLawLean.EStG.Zuschlaege
