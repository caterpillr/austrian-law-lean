import AustrianLawLean.HeizKG.Aufteilung
import AustrianLawLean.HeizKG.Begriffe
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Heizkosten: Voraussetzungen, Ausstattung, Betrieb und Stammblatt (§§ 5 bis 8 HeizKG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, HeizKG (Gesetzesnummer `10007277`): § 5 (`NOR40234264`),
§ 6 (`NOR40234265`), § 7 (`NOR40234266`), § 8 (`NOR40234267`); für § 7 auch § 4 Abs 2 (`NOR40234263`). Zum Vergleich die Vorfassungen, die am 1. Juni 2020
galten: § 5 (`NOR12078877`), § 6 (`NOR12081734`), § 7 (`NOR12078879`), § 8 (`NOR12078880`).

Zitate:
* **§ 5 HeizKG:**
  * § 5 Abs 1: „Können die Verbrauchsanteile durch Verfahren, die dem Stand der Technik entsprechen, ermittelt werden und ist der Energieverbrauch – bezogen auf das Gebäude (wirtschaftliche Einheit) – überwiegend von den Abnehmern beeinflussbar, so sind die Energiekosten überwiegend nach den Verbrauchsanteilen aufzuteilen.“
  * § 5 Abs 2: „Ist die Erfassung (Messung) des Wärme- oder Kälteverbrauchs nicht wirtschaftlich oder aus technischen Gründen, insbesondere infolge der wärmetechnischen Ausgestaltung des Gebäudes oder der Gestaltung der gemeinsamen Versorgungsanlage und der Heiz- oder der Kühlsysteme zur zumindest näherungsweisen Ermittlung der Verbrauchsanteile nicht tauglich, so hat das Gericht auf Antrag auszusprechen, dass die Energiekosten mit Wirksamkeit für die der Entscheidung folgenden Abrechnungen zur Gänze nach der versorgbaren Nutzfläche aufzuteilen sind.“
  * § 5 Abs 3: „Eine Untauglichkeit im Sinn des Abs. 2 liegt jedenfalls dann vor, wenn der Wärme- oder Kälteverbrauch im Gebäude (wirtschaftliche Einheit) nicht überwiegend von den Abnehmern beeinflusst werden kann.“
  * § 5 Abs 4: „Eine Unwirtschaftlichkeit im Sinne des Abs. 2 liegt jedenfalls dann vor, wenn die Summe der laufenden Kosten für den Betrieb der Vorrichtungen zur Erfassung der Verbrauchsanteile und der laufenden Kosten für die Erfassung höher ist als die Energiekosten.“
* **§ 6 HeizKG:**
  * § 6 Abs 1: „Soweit sonst keine Verpflichtung zur Ausstattung des Gebäudes mit Vorrichtungen zur Erfassung (Messung) der Verbrauchsanteile besteht, kann jeder Abnehmer auch nachträglich eine solche Ausstattung verlangen, wenn“ „jeder Abnehmer den Energieverbrauch im Sinn des § 5 Abs. 1 beeinflussen kann und“ „sich die Wirtschaftlichkeit einer solchen Ausstattung aus einem Vergleich der dafür entstehenden Kosten mit dem daraus zu erzielenden Nutzen ergibt.“ „Die Wirtschaftlichkeit ist gegeben, wenn die aus der Ermittlung der Verbrauchsanteile innerhalb der üblichen Nutzungsdauer zu erwartende Einsparung an Energiekosten“ „mindestens 10 vH beträgt und“ „höher ist als die Summe aus den nach dem Stand der Technik erforderlichen Kosten der Ausstattung einerseits und aus den innerhalb der üblichen Nutzungsdauer laufend anfallenden Aufwendungen für die Ermittlung der Verbrauchsanteile andererseits.“
  * § 6 Abs 2: „Ein Antrag nach Abs. 1 ist nur zulässig, wenn zugleich ein von einem Ziviltechniker des hiefür in Betracht kommenden Fachgebiets (insbesondere Maschinenbau, Wirtschaftsingenieurwesen im Maschinenbau, Technische Chemie) oder von einem allgemein beeideten gerichtlichen Sachverständigen für Gas-, Heiz- und Feuerungstechnik oder von einem einschlägigen Technischen Büro im Sinne der Gewerbeordnung 1994 erstellter Kosten-Nutzen-Vergleich im Sinn des Abs. 1 Z 2 vorgelegt wird.“
  * § 6 Abs 3: „Bei Vorliegen der Voraussetzungen des Abs. 1 Z 1 und 2 hat jeder Abnehmer die nachträgliche Ausstattung seines Nutzungsobjekts mit Vorrichtungen im Sinn des Abs. 1 zu dulden.“
* **§ 4 HeizKG:**
  * § 4 Abs 2 Schlussteil (Versorgung von außen oder durch einen gewerbsmäßigen Versorger): „richten sich die Erhaltungspflichten betreffend die gemeinsame Versorgungsanlage nach den vertraglichen Vereinbarungen in den Wärme- oder Kältelieferungsverträgen.“ „Liegen solche Vereinbarungen nicht vor, ist § 7 anzuwenden.“
* **§ 7 HeizKG:**
  * § 7 Abs 1 (die RIS-Anmerkung zum Wort „Versorgungsanlagen“ ausgelassen): „Gemeinsame Versorgungsanlagen“ „sind in allen Teilen der durch sie versorgten Liegenschaft in einem solchen Zustand zu erhalten, zu warten und zu betreiben, daß ein nach Art und Zweck der Anlage unnötiger Energieverbrauch vermieden wird.“ „Jedenfalls nach thermisch-energetischen Sanierungsmaßnahmen am Gebäude ist der Betrieb der gemeinsamen Versorgungsanlage an den geänderten Raumwärmebedarf anzupassen, um einerseits einen unnötigen Energieverbrauch der gemeinsamen Versorgungsanlage zu vermeiden und andererseits die überwiegende Beeinflussbarkeit gemäß § 5 Abs. 1 zu gewährleisten.“
  * § 7 Abs 2: „Im Interesse der Senkung des Energieverbrauchs gelegene und nach einem Kosten-Nutzen-Vergleich wirtschaftliche Arbeiten zur Veränderung bestehender Anlagen sind wie Erhaltungsarbeiten zu behandeln.“
* **§ 8 HeizKG:**
  * § 8 Abs 1: „Der Abgeber hat ein Stammblatt über die für die Ermittlung der Verbrauchsanteile notwendigen Daten zu führen.“ „Das Stammblatt hat insbesondere die wesentlichen Merkmale der wärmetechnischen Ausgestaltung des Gebäudes, der Gestaltung der gemeinsamen Versorgungsanlage und der Heiz- oder Kühlsysteme zu enthalten.“ „Die Angabe bezüglich der Heiz- oder Kühlsysteme entfällt bei der Ausstattung mit Zählern.“
  * § 8 Abs 2 (die RIS-Anmerkung zum Wort „Abgebers“ ausgelassen): „Bedient sich der Abgeber zur Abrechnung der Wärme oder Kälte eines besonders darauf ausgerichteten Unternehmens, so hat dieses anstelle des Abgebers“ „nicht nur aus Anlaß der Auftragsübernahme, sondern auch für jede Abrechnungsperiode zu prüfen, ob die Voraussetzungen für die Verbrauchsermittlung im Sinn des § 5 gegeben sind.“ „Der Abgeber hat dem Abrechnungsunternehmen das Stammblatt als Grundlage für dessen Tätigkeit zur Verfügung zu stellen.“
* **Anwendungszeitpunkt (§ 29 Abs 1e HeizKG, gerechnet in `HeizKG.Uebergang`):** Die §§ 5, 6, 7 Abs 1 und 8 in der Fassung
  BGBl. I Nr. 101/2021 gelten seit dem 5. Juni 2021 (mit Ablauf des Tages der Kundmachung).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026, Justiz, mit Text, je erste zehn Treffer: § 5 (1 Treffer), § 6 (7 Treffer), § 7 und § 8 (0 Treffer). Nicht abgefragt: VwGH und VfGH. Die Rechtssätze sind zu Fällen der früheren Fassung ergangen; das Modell überträgt sie.
* OGH **RS0122086** (`ECLI:AT:OGH0002:2007:RS0122086`, 5Ob23/07d; 2007-05-08): »Dass für ein Objekt eines Wohnungseigentümers eine besonders hohe Energieabnahme von Nöten ist, um die Temperatur von Objekten in günstigerer Lage zu erreichen, ist für sich allein kein rechtliches Kriterium für die Unzulässigkeit (Untauglichkeit) einer Aufteilung der Heizkosten nach Verbrauchsanteilen aus technischen Gründen.« Zu § 5 Abs 2: nicht modelliert, die technische Untauglichkeit bleibt Wertung.
* OGH **RS0134298** (`ECLI:AT:OGH0002:2023:RS0134298`, 5Ob203/22x; 2023-02-16): »Nur ein Wärmeabnehmer, dessen Räumlichkeiten mit beiden Arten der Wärme (also sowohl Heizungswärme als auch Warmwasser) versorgt sind, ist für beide Bereiche zur umfassenden Antragstellung im Sinne des § 6 HeizKG berechtigt. Fehlt hingegen eine Versorgung mit Warmwasser, so können diese Wärmeabnehmer nicht verlangen, dass das Gebäude nachträglich mit entsprechenden Vorrichtungen zur Erfassung des Warmwasserverbrauchs ausgestattet wird.« Zu § 6 (und § 9): im Modell `antragsUmfang`.
* OGH **RS0115397** (`ECLI:AT:OGH0002:2001:RS0115397`, 5Ob70/01g; 10Ob36/21y; 5Ob203/22x; 2023-02-16): »Die Ermittlung der tatsächlichen in der Zukunft zu erzielenden Ersparnis ist nicht nur naturnotwendig nicht möglich, sondern vom Gesetzgeber gar nicht gefordert. Durch die Möglichkeit der verbrauchsabhängigen Verrechnung der Wärmekosten soll der einzelne Wärmeabnehmer zur sparsameren Verwendung von Wärme motiviert werden. Es bestehen Erfahrungswerte von dem zu erwartenden Einsparungspotential. Dieses ist zwar unter Bedachtnahme auf das konkrete Wohnobjekt für den Einzelfall zu ermitteln, kann aber immer nur eine nach dem Stand der Technik abzuschätzende hypothetische Größe sein, wobei der Sachverständige seine Beurteilung nach dem Stand der Technik vorzunehmen hat.« Zu § 6 Abs 1 Z 2: die Ersparnis ist eine geschätzte Größe; im Modell ist sie eine Eingabe (`KostenNutzen`).
* OGH **RS0115398** (`ECLI:AT:OGH0002:2001:RS0115398`, 5Ob70/01g; 5Ob40/07d; 5Ob193/09g; 5Ob5/22d; 5Ob203/22x; 2023-02-16): »Ziel des Heizkostenabrechnungsgesetzes ist es, zu erreichen, dass beim Einsatz von Energie zur Erzeugung von Wärme so sparsam wie möglich vorgegangen wird, um einerseits die nicht unerschöpflichen Ressourcen an Energieträgern nicht zu vergeuden und andererseits die bei der Energieumwandlung entstehenden Umweltbelastungen zu minimieren. Es steht primär die Energiereduktion im Interesse des Umweltschutzes im Vordergrund steht und nicht die Ersparnis der einzelnen Wohnungseigentümer. Die zu erwartende Einsparung an Energiekosten soll aber höher anzusetzen sein, als die durch die Erfassung der Verbrauchsanteile entstehenden Kosten.« Zum Zweck des Gesetzes; nicht als Regel modelliert.
* OGH **RS0122298** (`ECLI:AT:OGH0002:2007:RS0122298`, 5Ob40/07d; 5Ob193/09g; 5Ob169/12g; 10Ob6/20k; 5Ob5/22d; 10Ob36/21y; 2022-06-21): »Wirtschaftliche Einheiten sind nach dem HeizKG nach den technischen Möglichkeiten der Zuordnung des Energieverbrauches zu bilden und nicht durch autonome Willensbildung, sei es im Rahmen der ordentlichen oder außerordentlichen Verwaltung nach WEG, sei es im Rahmen der Verwaltung nach ABGB. Liegen die technischen Voraussetzungen für die Abrechnung getrennter wirtschaftlicher Einheiten im Rahmen des Anforderungsprofiles des HeizKG an Messgenauigkeit und Beeinflussbarkeit der Energieabnahme vor, sind zur Erreichung der Ziele des HeizKG den technischen Möglichkeiten entsprechend getrennte wirtschaftliche Einheiten zu bilden, ohne dass eine davon abweichende autonome Festlegung durch den Wärmeabgeber oder gemeinsam mit den Wärmeabnehmern möglich wäre.« Zur wirtschaftlichen Einheit (`HeizKG.Begriffe.getrennteEinheiten`).
* OGH **RS0112973** (`ECLI:AT:OGH0002:1999:RS0112973`, 2Ob333/99f; 5Ob193/09g; 2010-04-20): »Der Geltungsbereich des Gesetzes erstreckt sich auf solche Gebäude, die mit Messvorrichtungen ausgestattet sind und auch auf solche, in denen zwar noch keine Vorrichtungen vorhanden sind, hinsichtlich derer aber eine Verpflichtung zur Ausstattung mit Messvorrichtungen besteht. Das in § 6 HeizKG normierte Recht jedes Wärmeabnehmers zur Erwirkung der Installation von Messvorrichtungen und die damit korrespondierende Installationspflicht des Wärmeabgebers ist nur eine Ausformung des in § 3 Abs 1 Z 2 HeizKG angeführten Tatbestandselementes einer Ausstattungspflicht. Daneben kommen auch andere zivilrechtliche, vor allem aber öffentlich-rechtliche Pflichten zur Ausstattung des Gebäudes mit Messvorrichtungen in Betracht.« Zu § 6 und § 3 Abs 1 Z 2: die Ausstattungspflicht kann auch aus anderen Vorschriften folgen (`ausstattungsanspruch`, sonstige Pflicht).

## Spannungen

* **Betriebsanpassung bei Lieferung:** Nach § 4 Abs 2 richten sich die „Erhaltungspflichten“ nach dem Liefervertrag. Ob dazu auch die Pflicht zur Anpassung des Betriebs (§ 7 Abs 1 Satz 3) gehört, sagt der Wortlaut nicht; `betriebsanpassung` nimmt diesen Fall nicht als Eingabe und steht unter diesem Vorbehalt.
* **Erfassung oder Aufteilung nach Fläche:** § 5 Abs 1 verlangt für die Aufteilung nach Verbrauch Erfassbarkeit und überwiegende Beeinflussbarkeit. Abs 2 gibt erst dem Gericht auf Antrag die Befugnis, die Aufteilung nach Fläche auszusprechen. Was ohne einen solchen Ausspruch gilt, wenn eine der Voraussetzungen des Abs 1 fehlt, sagt Abs 1 nicht.

## Befunde

* **Ohne Antrag kein Ausspruch (`kein_ausspruch_ohne_antrag`)**, und die Wirkung trifft erst die nachfolgenden Abrechnungen (`wirkt_nur_auf_spaetere`).
* **Jedenfalls-Fälle (`ausspruch_jedenfalls`):** Fehlt die überwiegende Beeinflussbarkeit oder übersteigen die laufenden Kosten die Energiekosten, kommt es auf die andere Wertung nicht mehr an.
* **Vergleich über die Nutzungsdauer (`kosten_nutzen_grenzen`):** Genau 10 vH Ersparnis genügen, wenn sie die Kosten übersteigt.
* **Der Kosten-Nutzen-Vergleich ist Zulässigkeitsbedingung (`ohne_vergleich_unzulaessig`)**, sein Vorliegen allein macht den Antrag nicht begründet.

**Annahmen:**
1. Für den Ausspruch nach § 5 Abs 2 ist der Tag der Entscheidung maßgeblich; vor dem 5. Juni 2021 liefert das Modell ‚altes Recht‘. Die Vorfassung (`NOR12078877`) kannte als Grund nur die technische Untauglichkeit.
2. Die laufenden Beträge des Vergleichs nach § 6 Abs 1 sind je Jahr gleich; die Summe über die Nutzungsdauer ist dann Jahreszahl mal Jahresbetrag.
3. Lesart zu § 8 Abs 2: Weil das Unternehmen „anstelle des Abgebers“ prüft, prüft ohne Unternehmen der Abgeber selbst, mindestens für jede Abrechnungsperiode (eine Auftragsübernahme gibt es dann nicht).

**Mutation** (`tools/mutiere.py`, 22. Dezember 2026, Stand nach dem Review): die geänderten Definitionen 58 gültige Mutanten, 56 getötet; die zwei Überlebenden vertauschen die Operanden von `Wertung.oder` bzw. `und` (gleichwertig).

## Nicht modelliert

* @nicht-modelliert p7/abs2/satz2-3: RIS-Anmerkung zum ersetzten Wort „Wärmeversorgungsanlage“, keine Rechtsregel.
* @nicht-modelliert p8/abs2/satz4: RIS-Anmerkung zum ersetzten Wort „Wärmeabgeber“, keine Rechtsregel.
* @nicht-modelliert p4/abs1: Verhältnis zu anderen Regelungen; kein Gegenstand der §§ 5 bis 8.
* @nicht-modelliert p4/abs2/satz1: Einleitung des Tatbestands der Versorgung nach Abs 2; ob er vorliegt, ist Teil der Eingabe `liefervertragRegeltErhaltung`.
* @nicht-modelliert p4/abs2/z1-2: die beiden Fälle der Versorgung nach Abs 2, ebenfalls Teil dieser Eingabe.
* Das Verfahren vor dem Gericht (§ 25) und der Nachweis der Wertungen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5 bis 8 HeizKG, OGH RS0134298 | `ausspruch_jedenfalls`, `kosten_nutzen_grenzen`, `ohne_vergleich_unzulaessig`

namespace AustrianLawLean.HeizKG.Ausstattung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.HeizKG.Aufteilung
open AustrianLawLean.HeizKG.Begriffe

/-- Ergebnis einer Prüfung, die bejaht wird, offen bleibt oder vom Gesetz nicht beantwortet wird. -/
inductive Folge where
  | ja
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-! ## Aufteilung nach Verbrauch (§ 5 Abs 1) -/

/-- § 5 Abs 1: Sind die Anteile nach dem Stand der Technik ermittelbar und der Verbrauch überwiegend
    beeinflussbar (beides Wertungen), sind die Energiekosten überwiegend nach Verbrauchsanteilen aufzuteilen
    (`ja`). Fehlt eines, sagt Abs 1 nichts (§ 5 Abs 2 regelt den Ausspruch des Gerichts).

    @key p5/abs1 -/
def ueberwiegendNachVerbrauch (ermittelbar beeinflussbar : Wertung) : Folge :=
  match Wertung.und ermittelbar beeinflussbar with
  | .ja => .ja
  | .nein => .nichtGeregelt
  | .offen => .offen

/-- Beide Voraussetzungen sind nötig. -/
theorem verbrauch_nur_mit_beidem :
    ueberwiegendNachVerbrauch .ja .ja = .ja ∧ ueberwiegendNachVerbrauch .ja .nein = .nichtGeregelt ∧
    ueberwiegendNachVerbrauch .nein .offen = .nichtGeregelt ∧ ueberwiegendNachVerbrauch .ja .offen = .offen := by
  decide

/-! ## Ausspruch zur Aufteilung nach Fläche (§ 5 Abs 2 bis 4) -/

/-- Ergebnis eines Antrags nach § 5 Abs 2. -/
inductive Ausspruch where
  /-- Die Energiekosten sind für die folgenden Abrechnungen zur Gänze nach der versorgbaren Nutzfläche aufzuteilen. -/
  | nachFlaeche
  /-- § 5 Abs 2: „auf Antrag“; ohne Antrag spricht das Gericht nichts aus. -/
  | ohneAntrag
  | nichtGeregelt
  | offen
  /-- Entscheidung vor dem 5. Juni 2021 (Annahme 1). -/
  | altesRecht
  deriving DecidableEq, Repr

/-- § 5 Abs 3: Untauglichkeit liegt jedenfalls vor, wenn nicht überwiegend beeinflussbar; sonst zählt die
    technische Wertung.

    @key p5/abs3 -/
def untauglich (ueberwiegendBeeinflussbar technischUntauglich : Wertung) : Wertung :=
  Wertung.oder (Wertung.nicht ueberwiegendBeeinflussbar) technischUntauglich

/-- § 5 Abs 4: Unwirtschaftlichkeit liegt jedenfalls vor, wenn die laufenden Kosten die Energiekosten
    übersteigen (`jedenfallsUnwirtschaftlich`, seit 5. Juni 2021); sonst zählt die Wertung.

    @key p5/abs4 -/
def unwirtschaftlich (entscheidung : Datum) (laufendeMesskosten energiekosten : Nat) (sonstUnwirtschaftlich : Wertung) :
    Wertung :=
  if jedenfallsUnwirtschaftlich entscheidung laufendeMesskosten energiekosten = some true then .ja
  else sonstUnwirtschaftlich

/-- § 5 Abs 2: Der Ausspruch auf Antrag, wenn die Erfassung unwirtschaftlich oder untauglich ist. Ein Grund
    genügt; ist keiner feststehend gegeben, wird nichts ausgesagt (`nichtGeregelt`), bei einem offenen Grund
    `offen`.

    @key p5/abs2 -/
def ausspruch (entscheidung : Datum) (antrag : Bool) (unwirtschaft untauglichkeit : Wertung) : Ausspruch :=
  if Datum.lt entscheidung inkrafttreten2021 then .altesRecht
  else if antrag = false then .ohneAntrag
  else match Wertung.oder unwirtschaft untauglichkeit with
    | .ja => .nachFlaeche
    | .nein => .nichtGeregelt
    | .offen => .offen

/-- Ohne Antrag wird bei beliebigen Gründen nichts ausgesprochen. -/
theorem kein_ausspruch_ohne_antrag (u v : Wertung) : ausspruch ⟨2025, 1, 1⟩ false u v = .ohneAntrag := by
  cases u <;> cases v <;> decide

/-- Nicht überwiegend beeinflussbar oder laufende Kosten über den Energiekosten: Ausspruch, auch wenn die
    andere Wertung offen ist. Genau gleiche Kosten genügen nicht. Der Tag vor dem 5. Juni 2021 ist altes Recht. -/
theorem ausspruch_jedenfalls :
    ausspruch ⟨2025, 1, 1⟩ true .offen (untauglich .nein .offen) = .nachFlaeche ∧
    ausspruch ⟨2025, 1, 1⟩ true (unwirtschaftlich ⟨2025, 1, 1⟩ 101 100 .offen) .offen = .nachFlaeche ∧
    ausspruch ⟨2025, 1, 1⟩ true (unwirtschaftlich ⟨2025, 1, 1⟩ 100 100 .offen) (untauglich .ja .nein) = .offen ∧
    ausspruch ⟨2025, 1, 1⟩ true (unwirtschaftlich ⟨2025, 1, 1⟩ 100 100 .nein) (untauglich .ja .nein) = .nichtGeregelt ∧
    ausspruch ⟨2021, 6, 4⟩ true .ja .ja = .altesRecht ∧ ausspruch ⟨2021, 6, 5⟩ true .ja .ja = .nachFlaeche := by
  decide

/-- § 5 Abs 2: „mit Wirksamkeit für die der Entscheidung folgenden Abrechnungen“: eine Abrechnung nach dem Tag
    der Entscheidung ist betroffen, eine davor nicht. Am selben Tag sagt der Wortlaut nichts (`none`). -/
def ausspruchWirkt (entscheidung abrechnung : Datum) : Option Bool :=
  if Datum.lt entscheidung abrechnung then some true
  else if Datum.lt abrechnung entscheidung then some false
  else none

/-- Der Tag danach, der Tag davor und derselbe Tag. -/
theorem wirkt_nur_auf_spaetere :
    ausspruchWirkt ⟨2025, 3, 10⟩ ⟨2025, 3, 11⟩ = some true ∧ ausspruchWirkt ⟨2025, 3, 10⟩ ⟨2025, 3, 9⟩ = some false ∧
    ausspruchWirkt ⟨2025, 3, 10⟩ ⟨2025, 3, 10⟩ = none := by decide

/-! ## Nachträgliche Ausstattung (§ 6 Abs 1) -/

/-- Zahlen für den Vergleich nach § 6 Abs 1 Z 2 (Cent; Jahresbeträge und übliche Nutzungsdauer in Jahren). -/
structure KostenNutzen where
  nutzungsdauerJahre : Nat
  einsparungJeJahr : Nat
  energiekostenJeJahr : Nat
  /-- Nach dem Stand der Technik erforderliche Kosten der Ausstattung. -/
  ausstattung : Nat
  laufendJeJahr : Nat
  deriving DecidableEq, Repr

/-- § 6 Abs 1 Z 2: Wirtschaftlichkeit über die Nutzungsdauer (mindestens 10 vH Einsparung und Einsparung über
    Ausstattungs- und laufenden Kosten; Rechnung mit `HeizKG.Aufteilung.wirtschaftlich`).

    @key p6/abs1/z2/satz1-2, p6/abs1/z2/lita, p6/abs1/z2/litb -/
def lohntSich (k : KostenNutzen) : Bool :=
  wirtschaftlich (k.nutzungsdauerJahre * k.einsparungJeJahr) (k.nutzungsdauerJahre * k.energiekostenJeJahr)
    k.ausstattung (k.nutzungsdauerJahre * k.laufendJeJahr)

/-- Zehn Jahre, 100 Einsparung von 1000 (genau 10 vH): lohnt sich bei Ausstattung 799 und laufend 20 je Jahr
    (999 < 1000), nicht bei Ausstattung 800 (1000 = 1000), nicht bei 99 Einsparung je Jahr. -/
theorem kosten_nutzen_grenzen :
    lohntSich ⟨10, 100, 1000, 799, 20⟩ = true ∧ lohntSich ⟨10, 100, 1000, 800, 20⟩ = false ∧
    lohntSich ⟨10, 99, 1000, 0, 0⟩ = false ∧ lohntSich ⟨0, 100, 1000, 0, 0⟩ = false := by decide

/-- Ergebnis des Anspruchs nach § 6 Abs 1. -/
inductive Anspruch where
  | besteht
  /-- Eine Voraussetzung der Z 1 oder 2 fehlt: kein Anspruch nach § 6 Abs 1. -/
  | keinerNachAbsatz1
  /-- § 6 Abs 1 Eingang: besteht die Pflicht zur Ausstattung schon aus anderem Grund, regelt Abs 1 nichts. -/
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- § 6 Abs 1: Der Anspruch eines Abnehmers auf nachträgliche Ausstattung. `alleKoennenBeeinflussen` ist die
    Wertung nach § 5 Abs 1 für jeden Abnehmer. RS0112973 weist auf andere Ausstattungspflichten hin.

    @key p6/abs1/satz1, p6/abs1/z1 -/
def ausstattungsanspruch (sonstigePflicht : Bool) (alleKoennenBeeinflussen : Wertung) (k : KostenNutzen) :
    Anspruch :=
  if sonstigePflicht then .nichtGeregelt
  else if lohntSich k = false then .keinerNachAbsatz1
  else match alleKoennenBeeinflussen with
    | .ja => .besteht
    | .nein => .keinerNachAbsatz1
    | .offen => .offen

/-- Alle vier Ausgänge; ein nicht lohnender Vergleich schlägt die offene Wertung. -/
theorem ausstattungsanspruch_beispiele :
    ausstattungsanspruch false .ja ⟨10, 100, 1000, 0, 0⟩ = .besteht ∧
    ausstattungsanspruch false .nein ⟨10, 100, 1000, 0, 0⟩ = .keinerNachAbsatz1 ∧
    ausstattungsanspruch false .offen ⟨10, 100, 1000, 0, 0⟩ = .offen ∧
    ausstattungsanspruch false .offen ⟨10, 99, 1000, 0, 0⟩ = .keinerNachAbsatz1 ∧
    ausstattungsanspruch true .ja ⟨10, 100, 1000, 0, 0⟩ = .nichtGeregelt ∧
    ausstattungsanspruch true .ja ⟨10, 99, 1000, 0, 0⟩ = .nichtGeregelt := by decide

/-- Was verlangt wird. -/
inductive Messbereich where
  | heizung
  | warmwasser
  deriving DecidableEq, Repr

/-- RS0134298 (zu § 6 und § 9): Wer mit Heizungswärme und Warmwasser versorgt ist, kann für beide Bereiche
    umfassend beantragen; wer kein Warmwasser bezieht, kann die Ausstattung für Warmwasser nicht verlangen. Zu
    anderen Fällen sagt der Rechtssatz nichts (`none`). -/
def antragsUmfang (versorgtHeizung versorgtWarmwasser : Bool) (verlangt : Messbereich) : Option Bool :=
  if versorgtHeizung && versorgtWarmwasser then some true
  else match verlangt with
    | .warmwasser => if versorgtWarmwasser then none else some false
    | .heizung => none

/-- Die Fälle des Rechtssatzes und die offenen. -/
theorem antragsumfang_beispiele :
    antragsUmfang true true .warmwasser = some true ∧ antragsUmfang true true .heizung = some true ∧
    antragsUmfang true false .warmwasser = some false ∧ antragsUmfang false true .warmwasser = none ∧
    antragsUmfang true false .heizung = none := by decide

/-! ## Kosten-Nutzen-Vergleich und Duldung (§ 6 Abs 2 und 3) -/

/-- Wer den Kosten-Nutzen-Vergleich erstellt hat. -/
inductive Ersteller where
  /-- Ziviltechniker eines in Betracht kommenden Fachgebiets. -/
  | ziviltechnikerFachgebiet
  /-- Allgemein beeideter gerichtlicher Sachverständiger für Gas-, Heiz- und Feuerungstechnik. -/
  | beeideterSachverstaendiger
  /-- Einschlägiges Technisches Büro im Sinne der Gewerbeordnung 1994. -/
  | technischesBuero
  | sonstigePerson
  deriving DecidableEq, Repr

/-- Folge der Vorlage nach § 6 Abs 2. -/
inductive Vorlage where
  | unzulaessig
  /-- Die Zulässigkeitsbedingung ist erfüllt; daraus allein folgt nichts Weiteres. -/
  | bedingungErfuellt
  deriving DecidableEq, Repr

/-- § 6 Abs 2: „nur zulässig, wenn zugleich“ ein Kosten-Nutzen-Vergleich einer der drei Ersteller vorgelegt wird.

    @key p6/abs2 -/
def vergleichVorlage (ersteller : Option Ersteller) (zugleichMitAntrag : Bool) : Vorlage :=
  match ersteller with
  | none => .unzulaessig
  | some .sonstigePerson => .unzulaessig
  | some _ => if zugleichMitAntrag then .bedingungErfuellt else .unzulaessig

/-- Ohne Vergleich, mit dem Vergleich einer nicht genannten Person oder nachträglich vorgelegt ist der Antrag
    unzulässig. -/
theorem ohne_vergleich_unzulaessig :
    vergleichVorlage none true = .unzulaessig ∧ vergleichVorlage (some .sonstigePerson) true = .unzulaessig ∧
    vergleichVorlage (some .technischesBuero) false = .unzulaessig ∧
    vergleichVorlage (some .technischesBuero) true = .bedingungErfuellt ∧
    vergleichVorlage (some .ziviltechnikerFachgebiet) true = .bedingungErfuellt ∧
    vergleichVorlage (some .beeideterSachverstaendiger) true = .bedingungErfuellt := by decide

/-- § 6 Abs 3: Liegen die Voraussetzungen der Z 1 und 2 vor, hat jeder Abnehmer die Ausstattung seines
    Nutzungsobjekts zu dulden. Sonst sagt Abs 3 nichts.

    @key p6/abs3 -/
def duldetAusstattung (alleKoennenBeeinflussen : Wertung) (k : KostenNutzen) : Folge :=
  if lohntSich k = false then .nichtGeregelt
  else match alleKoennenBeeinflussen with
    | .ja => .ja
    | .nein => .nichtGeregelt
    | .offen => .offen

/-- Die Duldung folgt nur, wenn beide Voraussetzungen vorliegen. -/
theorem duldung_beispiele :
    duldetAusstattung .ja ⟨10, 100, 1000, 0, 0⟩ = .ja ∧ duldetAusstattung .offen ⟨10, 100, 1000, 0, 0⟩ = .offen ∧
    duldetAusstattung .nein ⟨10, 100, 1000, 0, 0⟩ = .nichtGeregelt ∧
    duldetAusstattung .ja ⟨10, 99, 1000, 0, 0⟩ = .nichtGeregelt := by decide

/-! ## Betrieb der Anlage (§ 7) -/

/-- § 7 Abs 1 Satz 1 und 2: Der Zustand ist in allen Teilen der versorgten Liegenschaft so zu halten, dass kein
    unnötiger Energieverbrauch entsteht. Je Teil eine Wertung ‚unnötiger Verbrauch‘; ein bejahter Teil genügt für
    die Verletzung, verneint ist sie nur, wenn jeder Teil verneint ist; ohne geprüften Teil bleibt es offen.
    `liefervertragRegeltErhaltung`: Versorgung nach § 4 Abs 2, und der Liefervertrag regelt die
    Erhaltungspflichten; dann richten sie sich nach ihm und die Funktion sagt nichts (`none`).

    @key p7/abs1/satz1-2, p4/abs2/s1/satz1-2 -/
def erhaltungspflichtVerletzt (liefervertragRegeltErhaltung : Bool) (unnoetigJeTeil : List Wertung) :
    Option Wertung :=
  if liefervertragRegeltErhaltung then none
  else some (match unnoetigJeTeil with
    | [] => .offen
    | teile => teile.foldr Wertung.oder .nein)

/-- Ein Teil mit unnötigem Verbrauch genügt; ein offener Teil lässt es offen; alle verneint ergibt nein; ohne Teil
    offen; mit Vereinbarung im Liefervertrag nichts. -/
theorem erhaltungszustand_anlage_beispiele :
    erhaltungspflichtVerletzt false [.nein, .ja, .offen] = some .ja ∧
    erhaltungspflichtVerletzt false [.nein, .offen] = some .offen ∧
    erhaltungspflichtVerletzt false [.nein, .nein] = some .nein ∧
    erhaltungspflichtVerletzt false [] = some .offen ∧
    erhaltungspflichtVerletzt true [.ja] = none := by decide

/-- Ergebnis zur Anpassungspflicht nach § 7 Abs 1 Satz 3. -/
inductive Anpassung where
  | pflicht
  | nichtGeregelt
  | offen
  /-- Stichtag vor dem 5. Juni 2021: die Vorfassung enthielt den Satz nicht. -/
  | altesRecht
  deriving DecidableEq, Repr

/-- § 7 Abs 1 Satz 3: Jedenfalls nach thermisch-energetischen Sanierungsmaßnahmen ist der Betrieb an den
    geänderten Raumwärmebedarf anzupassen. Zu einer Sanierung vor dem 5. Juni 2021 sagt das Modell ‚offen‘
    (ob der Satz dafür gilt, ist nicht geregelt); ohne Sanierung sagt „jedenfalls“ nichts über andere Fälle.

    @key p7/abs1/satz3 -/
def betriebsanpassung (stichtag : Datum) (sanierung : Option Datum) : Anpassung :=
  if Datum.lt stichtag inkrafttreten2021 then .altesRecht
  else match sanierung with
    | none => .nichtGeregelt
    | some t =>
      if Datum.lt t inkrafttreten2021 then .offen
      else if Datum.le t stichtag then .pflicht else .nichtGeregelt

/-- Sanierung vor, am und nach dem Stichtag. -/
theorem betriebsanpassung_beispiele :
    betriebsanpassung ⟨2025, 1, 1⟩ (some ⟨2024, 6, 1⟩) = .pflicht ∧
    betriebsanpassung ⟨2025, 1, 1⟩ (some ⟨2025, 1, 1⟩) = .pflicht ∧
    betriebsanpassung ⟨2025, 1, 1⟩ (some ⟨2025, 1, 2⟩) = .nichtGeregelt ∧
    betriebsanpassung ⟨2025, 1, 1⟩ (some ⟨2021, 6, 4⟩) = .offen ∧
    betriebsanpassung ⟨2025, 1, 1⟩ (some ⟨2021, 6, 5⟩) = .pflicht ∧
    betriebsanpassung ⟨2025, 1, 1⟩ none = .nichtGeregelt ∧
    betriebsanpassung ⟨2021, 6, 4⟩ (some ⟨2021, 6, 4⟩) = .altesRecht ∧
    betriebsanpassung ⟨2021, 6, 5⟩ none = .nichtGeregelt := by decide

/-- § 7 Abs 2: Im Interesse der Senkung des Energieverbrauchs gelegene und wirtschaftliche Arbeiten zur
    Veränderung bestehender Anlagen sind wie Erhaltungsarbeiten zu behandeln; sonst sagt der Satz nichts. Auch
    nichts, wenn bei Versorgung nach § 4 Abs 2 der Liefervertrag die Erhaltungspflichten regelt.

    @key p7/abs2/satz1, p4/abs2/s1/satz1-2 -/
def wieErhaltungsarbeit (liefervertragRegeltErhaltung veraenderungBestehenderAnlage : Bool)
    (imInteresse wirtschaftlichNachVergleich : Wertung) : Folge :=
  if liefervertragRegeltErhaltung || !veraenderungBestehenderAnlage then .nichtGeregelt
  else match Wertung.und imInteresse wirtschaftlichNachVergleich with
    | .ja => .ja
    | .nein => .nichtGeregelt
    | .offen => .offen

/-- Veränderungsarbeit und beide Wertungen sind nötig; mit Vereinbarung im Liefervertrag sagt § 7 nichts. -/
theorem erhaltungsarbeit_beispiele :
    wieErhaltungsarbeit false true .ja .ja = .ja ∧ wieErhaltungsarbeit false true .ja .nein = .nichtGeregelt ∧
    wieErhaltungsarbeit false true .offen .ja = .offen ∧
    wieErhaltungsarbeit false false .ja .ja = .nichtGeregelt ∧
    wieErhaltungsarbeit true true .ja .ja = .nichtGeregelt := by decide

/-! ## Stammblatt und Prüfpflichten (§ 8) -/

/-- Angaben, die das Stammblatt „insbesondere“ enthalten muss. -/
inductive Angabe where
  | waermetechnischeAusgestaltung
  | gestaltungDerAnlage
  | heizOderKuehlsysteme
  deriving DecidableEq, Repr

/-- § 8 Abs 1: die Mindestangaben. Bei Zählern entfällt die Angabe zu den Heiz- oder Kühlsystemen. `none`:
    Stichtag vor dem 5. Juni 2021 (die Vorfassung kannte die Ausnahme nicht und nannte die Heizkörper).

    @key p8/abs1/satz1-3 -/
def mindestangaben (stichtag : Datum) (ausstattungMitZaehlern : Bool) : Option (List Angabe) :=
  if Datum.lt stichtag inkrafttreten2021 then none
  else some (if ausstattungMitZaehlern then [.waermetechnischeAusgestaltung, .gestaltungDerAnlage]
    else [.waermetechnischeAusgestaltung, .gestaltungDerAnlage, .heizOderKuehlsysteme])

/-- § 8 Abs 1: welche Mindestangaben im vorgelegten Stammblatt fehlen. Ohne fehlende Angabe ist nicht gesagt, dass
    das Stammblatt vollständig ist („insbesondere“, „notwendigen Daten“). -/
def fehlendeAngaben (stichtag : Datum) (ausstattungMitZaehlern : Bool) (vorhanden : List Angabe) :
    Option (List Angabe) :=
  (mindestangaben stichtag ausstattungMitZaehlern).map (fun l => l.filter (fun a => !vorhanden.contains a))

/-- Die Listen der Mindestangaben. -/
theorem mindestangaben_beispiele :
    mindestangaben ⟨2025, 1, 1⟩ false
      = some [.waermetechnischeAusgestaltung, .gestaltungDerAnlage, .heizOderKuehlsysteme] ∧
    mindestangaben ⟨2025, 1, 1⟩ true = some [.waermetechnischeAusgestaltung, .gestaltungDerAnlage] := by decide

/-- Ohne Zähler fehlen die Heizsysteme, mit Zählern nicht. -/
theorem stammblatt_beispiele :
    fehlendeAngaben ⟨2025, 1, 1⟩ false [.waermetechnischeAusgestaltung, .gestaltungDerAnlage]
      = some [.heizOderKuehlsysteme] ∧
    fehlendeAngaben ⟨2025, 1, 1⟩ true [.waermetechnischeAusgestaltung, .gestaltungDerAnlage] = some [] ∧
    fehlendeAngaben ⟨2025, 1, 1⟩ true [] = some [.waermetechnischeAusgestaltung, .gestaltungDerAnlage] ∧
    fehlendeAngaben ⟨2021, 6, 4⟩ true [] = none ∧ fehlendeAngaben ⟨2021, 6, 5⟩ true [] ≠ none := by decide

/-- Wann nach § 8 Abs 2 zu prüfen ist. -/
inductive Anlass where
  | auftragsuebernahme
  | abrechnungsperiode
  deriving DecidableEq, Repr

/-- Wer nach § 8 Abs 2 die Voraussetzungen des § 5 zu prüfen hat. -/
inductive Pruefer where
  | abrechnungsunternehmen
  | abgeber
  deriving DecidableEq, Repr

/-- § 8 Abs 2 Satz 1 und 2: Bedient sich der Abgeber eines Abrechnungsunternehmens, hat dieses anstelle des
    Abgebers bei den genannten Anlässen (Auftragsübernahme und jede Abrechnungsperiode) die Voraussetzungen des
    § 5 zu prüfen. Ohne Unternehmen prüft der Abgeber für jede Abrechnungsperiode (Lesart, Annahme 3: Schluss
    aus „anstelle des Abgebers“).

    @key p8/abs2/satz1-2 -/
def pruefpflicht (unternehmenBeauftragt : Bool) : Pruefer × List Anlass :=
  if unternehmenBeauftragt then (.abrechnungsunternehmen, [.auftragsuebernahme, .abrechnungsperiode])
  else (.abgeber, [.abrechnungsperiode])

/-- Mit Unternehmen prüft dieses bei beiden Anlässen, ohne der Abgeber je Abrechnungsperiode. -/
theorem pruefpflicht_beispiele :
    pruefpflicht true = (.abrechnungsunternehmen, [.auftragsuebernahme, .abrechnungsperiode]) ∧
    pruefpflicht false = (.abgeber, [.abrechnungsperiode]) := by decide

/-- § 8 Abs 2 Satz 3: Der Abgeber hat dem Abrechnungsunternehmen das Stammblatt zur Verfügung zu stellen;
    ohne Unternehmen gibt es keine solche Pflicht aus diesem Satz.

    @key p8/abs2/satz3 -/
def mussStammblattUebergeben (unternehmenBeauftragt stammblattUebergeben : Bool) : Option Bool :=
  if unternehmenBeauftragt then some (!stammblattUebergeben) else none

/-- Nicht übergeben heißt: noch zu übergeben; ohne Unternehmen keine Aussage. -/
theorem stammblatt_uebergabe :
    mussStammblattUebergeben true false = some true ∧ mussStammblattUebergeben true true = some false ∧
    mussStammblattUebergeben false false = none := by decide

end AustrianLawLean.HeizKG.Ausstattung
