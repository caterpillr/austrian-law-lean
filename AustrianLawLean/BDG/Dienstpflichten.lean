import AustrianLawLean.Grundlagen.Datum

/-!
# Bundesbeamte: Dienstpflichten, Weisungen, Geheimhaltung, Befangenheit und Nebenbeschäftigung (§§ 43, 44, 46, 47, 56 BDG 1979)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Beamten-Dienstrechtsgesetz 1979 (BDG 1979)
§ 43 (`NOR40265547`), § 44 (`NOR12116757`), § 46 (`NOR40270940`, in Kraft seit 1. September 2025: „Geheimhaltung“
statt der früheren „Amtsverschwiegenheit“), § 47 (`NOR40185493`), § 56 (`NOR40274165`). Alle fünf Bestimmungen lauten in der
Fassung vom 2. Jänner 2027 gleich; eine kundgemachte künftige Fassung gibt es nicht. Die Folgen einer Verletzung stehen im
Disziplinarrecht (`Disziplinar`).

Zitate:
* **§ 43 Abs 2 BDG:** „Die Beamtin oder der Beamte hat in ihrem oder seinem gesamten Verhalten darauf Bedacht zu nehmen, dass
  das Vertrauen der Allgemeinheit in die sachliche Wahrnehmung ihrer oder seiner dienstlichen Aufgaben erhalten bleibt. Dabei hat
  sie oder er insbesondere tatsächliche und vermeintliche Interessenkonflikte zu vermeiden, soweit dies zumutbar ist. Ein
  solcher Interessenkonflikt liegt vor, wenn die Beamtin oder der Beamte aufgrund von bestehenden persönlichen Interessen ihre
  oder seine Aufgaben nicht in voller Unvoreingenommenheit, Unparteilichkeit und Objektivität wahrnehmen kann (tatsächlicher
  Interessenkonflikt) oder ein solcher Anschein erweckt werden könnte (vermeintlicher Interessenkonflikt).“
* **§ 44 Abs 1 bis 3 BDG:** „Der Beamte hat seine Vorgesetzten zu unterstützen und ihre Weisungen, soweit verfassungsgesetzlich
  nicht anderes bestimmt ist, zu befolgen. […] (2) Der Beamte kann die Befolgung einer Weisung ablehnen, wenn die Weisung
  entweder von einem unzuständigen Organ erteilt worden ist oder die Befolgung gegen strafgesetzliche Vorschriften verstoßen
  würde. (3) Hält der Beamte eine Weisung eines Vorgesetzten aus einem anderen Grund für rechtswidrig, so hat er, wenn es sich
  nicht wegen Gefahr im Verzug um eine unaufschiebbare Maßnahme handelt, vor Befolgung der Weisung seine Bedenken dem
  Vorgesetzten mitzuteilen. Der Vorgesetzte hat eine solche Weisung schriftlich zu erteilen, widrigenfalls sie als
  zurückgezogen gilt.“
* **§ 46 Abs 1 BDG:** „Die Beamtin oder der Beamte ist verpflichtet, die ihr oder ihm ausschließlich aus ihrer oder seiner
  amtlichen Tätigkeit bekannt gewordenen Tatsachen gegenüber jedermann, dem sie oder er über solche Tatsachen nicht eine
  amtliche Mitteilung zu machen hat, geheim zu halten, soweit und solange dies 1. aus zwingenden integrations- oder
  außenpolitischen Gründen oder 2. im Interesse der nationalen Sicherheit oder 3. im Interesse der umfassenden
  Landesverteidigung oder 4. im Interesse der Aufrechterhaltung der öffentlichen Ordnung und Sicherheit oder 5. zur Vorbereitung
  einer Entscheidung oder 6. zur Abwehr eines erheblichen wirtschaftlichen oder finanziellen Schadens einer Gebietskörperschaft
  oder eines sonstigen Selbstverwaltungskörpers oder 7. zur Wahrung überwiegender berechtigter Interessen eines anderen
  erforderlich und verhältnismäßig ist (Geheimhaltung).“
* **§ 46 Abs 2 BDG:** „Die Pflicht zur Geheimhaltung besteht auch nach Beendigung des Dienstverhältnisses.“
* **§ 46 Abs 3 Satz 1 und 2 BDG:** „Hat die Beamtin oder der Beamte vor Gericht oder vor einer Verwaltungsbehörde auszusagen und
  läßt sich aus der Ladung erkennen, daß der Gegenstand der Aussage der Pflicht zur Geheimhaltung unterliegen könnte, so hat sie
  oder er dies ihrer oder seiner Dienstbehörde zu melden. Die Dienstbehörde hat zu entscheiden, ob die Beamtin oder der Beamte
  von der Pflicht zur Geheimhaltung zu entbinden ist.“
* **§ 46 Abs 4 Satz 1 BDG:** „Läßt sich hingegen aus der Ladung nicht erkennen, daß der Gegenstand der Aussage der Pflicht zur
  Geheimhaltung unterliegen könnte, und stellt sich dies erst bei der Aussage der Beamtin oder des Beamten heraus, so hat die
  Beamtin oder der Beamte die Beantwortung weiterer Fragen zu verweigern.“
* **§ 46 Abs 6 Satz 1 BDG:** „Eine Meldung oder Hinweisgebung gemäß § 53a zweiter Satz unterliegt nicht der Pflicht zur
  Geheimhaltung und stellt keine Verletzung der Verschwiegenheitspflicht gemäß § 4 des Informationssicherheitsgesetzes – InfoSiG,
  BGBl. I Nr. 23/2002, dar.“
* **§ 47 BDG:** „Der Beamte hat sich der Ausübung seines Amtes zu enthalten und seine Vertretung zu veranlassen, wenn wichtige
  Gründe vorliegen, die geeignet sind, seine volle Unbefangenheit in Zweifel zu setzen. Bei Gefahr im Verzug hat, wenn die
  Vertretung durch ein anderes Organ nicht sogleich bewirkt werden kann, auch der befangene Beamte die unaufschiebbaren
  Amtshandlungen selbst vorzunehmen.“
* **§ 56 Abs 1 bis 3 BDG:** „Nebenbeschäftigung ist jede Beschäftigung, die der Beamte außerhalb seines Dienstverhältnisses und
  einer allfälligen Nebentätigkeit ausübt. (2) Der Beamte darf keine Nebenbeschäftigung ausüben, die ihn an der Erfüllung seiner
  dienstlichen Aufgaben behindert, die Vermutung seiner Befangenheit hervorruft oder sonstige wesentliche dienstliche Interessen
  gefährdet. (3) Der Beamte hat seiner Dienstbehörde jede erwerbsmäßige Nebenbeschäftigung und jede Änderung einer solchen
  unverzüglich zu melden. Eine Nebenbeschäftigung ist erwerbsmäßig, wenn sie die Schaffung von nennenswerten Einkünften in
  Geld- oder Güterform bezweckt.“
* **§ 56 Abs 4 BDG:** „Der Beamte, 1. dessen regelmäßige Wochendienstzeit nach den §§ 50a, 50b, 50e, 50f oder 50g herabgesetzt
  worden ist oder 2. der eine Teilzeitbeschäftigung nach dem MSchG oder nach dem VKG in Anspruch nimmt oder 3. der sich in
  einem Karenzurlaub nach § 75c befindet, darf eine erwerbsmäßige Nebenbeschäftigung nur ausüben, wenn und insoweit die
  Dienstbehörde dies genehmigt. Die Genehmigung ist in den Fällen des Abs. 2 sowie dann zu versagen, wenn die Ausübung dieser
  Nebenbeschäftigung dem Grund der nach den Z 1 bis 3 getroffenen Maßnahme widerstreitet.“
* **§ 56 Abs 5 und 6 BDG:** „Eine Tätigkeit im Vorstand, Aufsichtsrat, Verwaltungsrat oder in einem sonstigen Organ einer auf
  Gewinn gerichteten juristischen Person des privaten Rechts hat der Beamte jedenfalls zu melden. (6) Die Ausübung einer aus den
  Gründen des Abs. 2 unzulässigen Nebenbeschäftigung oder Tätigkeit im Sinne des Abs. 5 ist von der Dienstbehörde unverzüglich
  mit schriftlicher Weisung zu untersagen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "BDG 1979 §56" --gericht Vwgh --text` (292 Treffer, die ersten zehn gelesen).
* **VwGH Ra 2020/12/0044 (ECLI:AT:VWGH:2021:RA2020120044.L02, Stammrechtssatz):** „Jeder der in dieser Bestimmung genannten
  Tatbestände rechtfertigt für sich allein die Feststellung der Unzulässigkeit der Nebenbeschäftigung“ (zu § 56 Abs 2). Das
  Modell verknüpft die drei Tatbestände deshalb mit „oder“ (`nebenbeschaeftigung_unzulaessig_je_tatbestand`).
* **VwGH Ra 2017/12/0123 (ECLI:AT:VWGH:2018:RA2017120123.L05):** „Das bloße Innehaben von Vermögensrechten wird vom Begriff der
  Nebenbeschäftigung nicht umfasst. So ist beispielsweise die Stellung als Mehrheitsgesellschafter, mit der die bloße Innehabung
  von Vermögenswerten einhergeht, für sich genommen keine Nebenbeschäftigung“ (Normen im RIS: BDG 1979 §56 und § 32 Abs 1 DPL NÖ
  1972; die Entscheidung betraf die niederösterreichische Dienstpragmatik, die Übertragung auf § 56 BDG beruht auf dem Verweis des
  Gerichtshofs auf die Materialien zu § 56 BDG). Das Modell hat dafür den Parameter `bloßesInnehaben` (Feld `blossesInnehaben`).
* **VwGH Ra 2020/12/0044 (ECLI:AT:VWGH:2021:RA2020120044.L01):** Die Beurteilung, ob eine Gefährdung wesentlicher dienstlicher
  Interessen anzunehmen ist, ist „eine Entscheidung anhand der jeweiligen Umstände des Einzelfalls“. Sie bleibt Parameter.
* Zu § 44, § 46 und § 47 wurden keine Rechtssätze abgefragt (Kandidaten für eine spätere Runde).

## Befunde

* **Drei Wege zu „unzulässig“ (`nebenbeschaeftigung_unzulaessig_je_tatbestand`):** Behinderung des Dienstes, Vermutung der
  Befangenheit oder Gefährdung wesentlicher dienstlicher Interessen genügt je für sich; sie geht jeder Meldung und Genehmigung vor
  (`unzulaessig_geht_vor`).
* **Genehmigung nur bei Teilzeit und Karenz (`genehmigung_nur_bei_erwerbsmaessiger`):** Die Genehmigungspflicht des Abs 4 trifft nur
  erwerbsmäßige Nebenbeschäftigungen von Beamten in Teilzeit oder Karenz; sonst genügt die Meldung.
* **Meldung ohne Erwerb (`organ_immer_meldepflichtig`):** Wer in einem Organ einer auf Gewinn gerichteten juristischen Person des
  privaten Rechts tätig ist, muss das „jedenfalls“ melden, auch ohne Einkünfte.
* **Weisungen (`ablehnen_nur_bei_unzustaendig_oder_strafgesetz`, `sonst_rechtswidrig_nie_ablehnen`):** Ablehnen darf der Beamte nur bei
  unzuständigem Organ oder Verstoß gegen eine strafgesetzliche Vorschrift; hält er eine Weisung aus anderem Grund für rechtswidrig,
  muss er Bedenken äußern und dann, wenn die Weisung schriftlich wiederholt wird, befolgen (`weisung_nach_bedenken`).
* **Geheimhaltung (`beendigung_aendert_nichts`, `hinweisgebung_nie_geheim`):** Die Pflicht endet nicht mit dem Dienstverhältnis. Eine
  Meldung oder Hinweisgebung nach § 53a zweiter Satz unterliegt ihr nicht.
* **Befangenheit (`befangen_selbst_bei_gefahr_ohne_vertretung`):** Bei Gefahr im Verzug nimmt auch der befangene Beamte die unaufschiebbaren
  Amtshandlungen selbst vor, wenn die Vertretung nicht sogleich möglich ist.

**Annahmen:** Alle Wertungen (Gefährdung, Befangenheit, Zumutbarkeit, Erforderlichkeit der Geheimhaltung, Anschein) sind
Parameter des Aufrufers; das Modell ordnet ihnen nur die Rechtsfolge zu. ‚Nicht geheim zu halten nach § 46‘ heißt nicht „darf
weitergegeben werden“: Datenschutz, andere Verschwiegenheitspflichten und Informationsfreiheit bleiben daneben (siehe
`IFG`-Module, `DSG`).

## Nicht modelliert

* Die übrigen Dienstpflichten (§ 43 Abs 1, 3, 4, § 43a Mobbingverbot, § 45 Dienststellenleiter, §§ 48 ff. Dienstzeit), die
  Verfassungsschranken für Weisungen (Art 20 B-VG) und die Remonstration im Einzelnen.
* Die Verordnung nach § 56 Abs 7, welche Nebenbeschäftigungen jedenfalls unzulässig sind, und die Nebentätigkeit (§ 37).
* § 46 Abs 3 Satz 3 und 4 (Abwägung durch die Dienstbehörde, Ausschluss der Öffentlichkeit), Abs 5 (Disziplinarverfahren),
  Informationssicherheitsgesetz und Geheimschutz.
* Gehaltsfolgen und Disziplinarstrafen bei einer Pflichtverletzung (siehe `Disziplinar` und AP 133).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BDG.Dienstpflichten

/-! ## Interessenkonflikte (§ 43 Abs 2 BDG) -/

/-- Art des Interessenkonflikts nach § 43 Abs 2 BDG. -/
inductive Interessenkonflikt where
  /-- Kein Interessenkonflikt und kein Anschein. -/
  | keiner
  /-- Tatsächlicher Interessenkonflikt: Die Aufgaben können nicht in voller Unvoreingenommenheit wahrgenommen werden. -/
  | tatsaechlich
  /-- Vermeintlicher Interessenkonflikt: ein solcher Anschein könnte erweckt werden. -/
  | vermeintlich
  deriving DecidableEq, Repr

/-- § 43 Abs 2: Ein tatsächlicher Konflikt geht dem vermeintlichen vor. `kannUnvoreingenommenHandeln` und `anscheinMoeglich` sind
    Wertungen des Aufrufers. -/
def konfliktart (kannUnvoreingenommenHandeln anscheinMoeglich : Bool) : Interessenkonflikt :=
  if !kannUnvoreingenommenHandeln then .tatsaechlich
  else if anscheinMoeglich then .vermeintlich
  else .keiner

/-- § 43 Abs 2 Satz 2: Tatsächliche und vermeintliche Interessenkonflikte sind zu vermeiden, soweit zumutbar. -/
def zuVermeiden (k : Interessenkonflikt) (zumutbar : Bool) : Bool :=
  decide (k ≠ .keiner) && zumutbar

example :
    konfliktart false false = .tatsaechlich ∧ konfliktart true true = .vermeintlich ∧ konfliktart true false = .keiner ∧
    zuVermeiden .vermeintlich true = true ∧ zuVermeiden .vermeintlich false = false ∧ zuVermeiden .keiner true = false := by
  decide

/-! ## Weisungen (§ 44 BDG) -/

/-- Was der Beamte bei einer Weisung tun muss oder darf (§ 44 Abs 1 bis 3 BDG). -/
inductive Weisungsreaktion where
  /-- Keine Bedenken: befolgen (Abs 1). -/
  | befolgen
  /-- Ablehnen ist zulässig: unzuständiges Organ oder Verstoß gegen strafgesetzliche Vorschriften (Abs 2). -/
  | ablehnenZulaessig
  /-- Aus anderem Grund rechtswidrig, keine Gefahr im Verzug: vor der Befolgung Bedenken mitteilen (Abs 3). -/
  | bedenkenMitteilenVorBefolgung
  /-- Aus anderem Grund rechtswidrig, Gefahr im Verzug (unaufschiebbar): befolgen, ohne vorherige Mitteilung (Abs 3). -/
  | befolgenOhneVorherigeMitteilung
  deriving DecidableEq, Repr

/-- § 44 Abs 1 bis 3 BDG: Die Reaktion auf eine Weisung. `sonstRechtswidrig` heißt: Der Beamte hält die Weisung aus einem
    anderen als den Gründen des Abs 2 für rechtswidrig. -/
def weisungsreaktion (unzustaendig strafgesetzwidrig sonstRechtswidrig gefahrImVerzug : Bool) : Weisungsreaktion :=
  if unzustaendig || strafgesetzwidrig then .ablehnenZulaessig
  else if sonstRechtswidrig then
    (if gefahrImVerzug then .befolgenOhneVorherigeMitteilung else .bedenkenMitteilenVorBefolgung)
  else .befolgen

/-- Befund: Ablehnen darf der Beamte genau dann, wenn die Weisung von einem unzuständigen Organ stammt oder die Befolgung
    gegen strafgesetzliche Vorschriften verstieße. -/
theorem ablehnen_nur_bei_unzustaendig_oder_strafgesetz (u s r g : Bool) :
    weisungsreaktion u s r g = .ablehnenZulaessig ↔ (u = true ∨ s = true) := by
  cases u <;> cases s <;> cases r <;> cases g <;> simp [weisungsreaktion]

/-- Befund: Hält der Beamte eine Weisung nur aus einem anderen Grund für rechtswidrig, darf er sie nicht ablehnen. -/
theorem sonst_rechtswidrig_nie_ablehnen (g : Bool) :
    weisungsreaktion false false true g ≠ .ablehnenZulaessig := by
  cases g <;> simp [weisungsreaktion]

/-- Beispiele (alle Ausgänge). -/
example :
    weisungsreaktion true false false false = .ablehnenZulaessig ∧
    weisungsreaktion false false true false = .bedenkenMitteilenVorBefolgung ∧
    weisungsreaktion false false true true = .befolgenOhneVorherigeMitteilung ∧
    weisungsreaktion false false false false = .befolgen := by
  decide

/-- Was aus einer Weisung wird, nachdem der Beamte Bedenken mitgeteilt hat (§ 44 Abs 3 Satz 2). -/
inductive Weisungslage where
  /-- Der Vorgesetzte hat sie schriftlich erteilt: sie ist zu befolgen. -/
  | zuBefolgen
  /-- Nicht schriftlich erteilt: sie gilt als zurückgezogen. -/
  | giltAlsZurueckgezogen
  deriving DecidableEq, Repr

/-- § 44 Abs 3 Satz 2 BDG: Nach den Bedenken des Beamten ist die Weisung schriftlich zu erteilen, sonst gilt sie als
    zurückgezogen. -/
def weisungNachBedenken (schriftlichErteilt : Bool) : Weisungslage :=
  if schriftlichErteilt then .zuBefolgen else .giltAlsZurueckgezogen

/-- Befund: Wird die Weisung nach den Bedenken schriftlich erteilt, ist sie zu befolgen; sonst gilt sie als zurückgezogen. -/
theorem weisung_nach_bedenken :
    weisungNachBedenken true = .zuBefolgen ∧ weisungNachBedenken false = .giltAlsZurueckgezogen := by
  decide

/-! ## Geheimhaltung (§ 46 BDG) -/

/-- Die sieben Gründe der Geheimhaltung nach § 46 Abs 1 BDG. -/
inductive Geheimhaltungsgrund where
  /-- Z 1: zwingende integrations- oder außenpolitische Gründe. -/
  | integrationAussenpolitik
  /-- Z 2: nationale Sicherheit. -/
  | nationaleSicherheit
  /-- Z 3: umfassende Landesverteidigung. -/
  | landesverteidigung
  /-- Z 4: öffentliche Ordnung und Sicherheit. -/
  | oeffentlicheOrdnung
  /-- Z 5: Vorbereitung einer Entscheidung. -/
  | entscheidungsvorbereitung
  /-- Z 6: Abwehr eines erheblichen wirtschaftlichen oder finanziellen Schadens einer Gebietskörperschaft. -/
  | wirtschaftlicherSchaden
  /-- Z 7: Wahrung überwiegender berechtigter Interessen eines anderen. -/
  | berechtigteInteressen
  deriving DecidableEq, Repr

/-- Sachverhalt für § 46 Abs 1 und 6 BDG; die Wertungen liefert der Aufrufer. -/
structure Tatsache where
  /-- Die Tatsache ist der Beamtin oder dem Beamten ausschließlich aus der amtlichen Tätigkeit bekannt geworden. -/
  ausschliesslichAusAmtlicherTaetigkeit : Bool
  /-- Der Empfänger ist jemand, dem die Beamtin oder der Beamte darüber eine amtliche Mitteilung zu machen hat. -/
  amtlicheMitteilungAnEmpfaenger : Bool
  /-- Die Gründe der Z 1 bis 7, die im Einzelfall vorliegen. -/
  gruende : List Geheimhaltungsgrund
  /-- Geheimhaltung ist aus diesen Gründen erforderlich und verhältnismäßig (Wertung). -/
  erforderlichUndVerhaeltnismaessig : Bool
  /-- Es handelt sich um eine Meldung oder Hinweisgebung nach § 53a zweiter Satz (Abs 6). -/
  hinweisgebungNach53a : Bool

/-- Ergebnis der Prüfung nach § 46: Geheimhaltung oder ‚kein Gebot nach dieser Bestimmung‘. Das zweite heißt nicht, dass
    die Weitergabe erlaubt ist. -/
inductive Geheimhaltung where
  /-- Die Tatsache ist gegenüber dem Empfänger geheim zu halten (Gründe nennt der Sachverhalt). -/
  | geheimzuhalten
  /-- Ein Gebot nach § 46 besteht nicht; andere Regeln (Datenschutz, andere Verschwiegenheit) bleiben offen. -/
  | keinGebotNachParagraph46
  deriving DecidableEq, Repr

/-- § 46 Abs 1 und 6 BDG: Besteht die Pflicht zur Geheimhaltung gegenüber dem Empfänger? `dienstverhaeltnisBeendet` ändert
    nichts (Abs 2). -/
def geheimhaltung (t : Tatsache) (_dienstverhaeltnisBeendet : Bool) : Geheimhaltung :=
  if !t.hinweisgebungNach53a && t.ausschliesslichAusAmtlicherTaetigkeit && !t.amtlicheMitteilungAnEmpfaenger
      && !t.gruende.isEmpty && t.erforderlichUndVerhaeltnismaessig then .geheimzuhalten
  else .keinGebotNachParagraph46

/-- Befund (ausgewiesen: Das Modell wertet den Parameter nicht aus, der Satz folgt aus der Definition; er hält die Aussage
    des § 46 Abs 2 fest): Die Beendigung des Dienstverhältnisses ändert die Pflicht nicht. -/
theorem beendigung_aendert_nichts (t : Tatsache) :
    geheimhaltung t true = geheimhaltung t false := rfl

/-- Befund: Eine Meldung oder Hinweisgebung nach § 53a zweiter Satz unterliegt nie der Geheimhaltung (§ 46 Abs 6). -/
theorem hinweisgebung_nie_geheim (t : Tatsache) (b : Bool) (h : t.hinweisgebungNach53a = true) :
    geheimhaltung t b = .keinGebotNachParagraph46 := by
  simp [geheimhaltung, h]

/-- Beispiele (beide Ausgänge): Eine Auskunft aus der Akte an einen Dritten, die zur Vorbereitung einer Entscheidung
    erforderlich zurückgehalten werden muss, ist geheim zu halten (auch nach der Pensionierung); an einen, dem amtlich
    mitzuteilen ist, nicht. -/
example :
    let t : Tatsache := ⟨true, false, [.entscheidungsvorbereitung], true, false⟩
    geheimhaltung t false = .geheimzuhalten ∧ geheimhaltung t true = .geheimzuhalten ∧
    geheimhaltung { t with amtlicheMitteilungAnEmpfaenger := true } false = .keinGebotNachParagraph46 ∧
    geheimhaltung { t with gruende := [] } false = .keinGebotNachParagraph46 ∧
    geheimhaltung { t with hinweisgebungNach53a := true } false = .keinGebotNachParagraph46 := by
  decide

/-- Vorgehen bei einer Aussage vor Gericht oder einer Verwaltungsbehörde (§ 46 Abs 3 und 4). -/
inductive Aussagevorgehen where
  /-- Die Aussage kann das Geheimnis nicht berühren: keine besondere Pflicht nach § 46. -/
  | keineBesonderePflicht
  /-- Aus der Ladung erkennbar (Abs 3): der Dienstbehörde melden, sie entscheidet über die Entbindung. -/
  | meldenUndEntbindungAbwarten
  /-- Erst bei der Aussage erkennbar (Abs 4): weitere Antworten verweigern. -/
  | weitereFragenVerweigern
  deriving DecidableEq, Repr

/-- § 46 Abs 3 und 4: `unterliegtGeheimhaltung` heißt, der Gegenstand der Aussage könnte der Geheimhaltung unterliegen;
    `ausLadungErkennbar`, dass sich das schon aus der Ladung erkennen lässt. -/
def aussagevorgehen (unterliegtGeheimhaltung ausLadungErkennbar : Bool) : Aussagevorgehen :=
  if !unterliegtGeheimhaltung then .keineBesonderePflicht
  else if ausLadungErkennbar then .meldenUndEntbindungAbwarten
  else .weitereFragenVerweigern

example :
    aussagevorgehen false false = .keineBesonderePflicht ∧ aussagevorgehen true true = .meldenUndEntbindungAbwarten ∧
    aussagevorgehen true false = .weitereFragenVerweigern := by
  decide

/-! ## Befangenheit (§ 47 BDG) -/

/-- Pflicht des Beamten bei Befangenheit (§ 47 BDG). -/
inductive Befangenheitspflicht where
  /-- Keine wichtigen Gründe: Das Amt wird ausgeübt. -/
  | keine
  /-- Sich des Amtes enthalten und die Vertretung veranlassen (Satz 1). -/
  | enthaltenUndVertretungVeranlassen
  /-- Gefahr im Verzug und keine sogleiche Vertretung: unaufschiebbare Amtshandlungen selbst vornehmen (Satz 2). -/
  | unaufschiebbaresSelbstVornehmen
  deriving DecidableEq, Repr

/-- § 47 BDG. `wichtigeGruende` heißt: Es liegen wichtige Gründe vor, die geeignet sind, die volle Unbefangenheit in Zweifel zu
    setzen (Wertung). -/
def befangenheit (wichtigeGruende gefahrImVerzug vertretungSogleichMoeglich : Bool) : Befangenheitspflicht :=
  if !wichtigeGruende then .keine
  else if gefahrImVerzug && !vertretungSogleichMoeglich then .unaufschiebbaresSelbstVornehmen
  else .enthaltenUndVertretungVeranlassen

/-- Befund: Auch der befangene Beamte handelt, wenn Gefahr im Verzug ist und die Vertretung nicht sogleich möglich ist. -/
theorem befangen_selbst_bei_gefahr_ohne_vertretung :
    befangenheit true true false = .unaufschiebbaresSelbstVornehmen ∧
    befangenheit true true true = .enthaltenUndVertretungVeranlassen ∧
    befangenheit true false false = .enthaltenUndVertretungVeranlassen ∧
    befangenheit false true false = .keine := by
  decide

/-! ## Nebenbeschäftigung (§ 56 BDG) -/

/-- Sachverhalt einer Nebenbeschäftigung für § 56 BDG; die Wertungen liefert der Aufrufer. -/
structure Nebenbeschaeftigung where
  /-- Es ist nur das bloße Innehaben von Vermögensrechten, keine Beschäftigung (VwGH Ra 2017/12/0123). -/
  blossesInnehaben : Bool
  /-- Sie behindert den Beamten an der Erfüllung seiner dienstlichen Aufgaben (Abs 2). -/
  behindertDienst : Bool
  /-- Sie ruft die Vermutung der Befangenheit hervor (Abs 2). -/
  vermutungBefangenheit : Bool
  /-- Sie gefährdet sonstige wesentliche dienstliche Interessen (Abs 2). -/
  gefaehrdetInteressen : Bool
  /-- Sie bezweckt die Schaffung nennenswerter Einkünfte in Geld- oder Güterform (Abs 3 Satz 2). -/
  erwerbsmaessig : Bool
  /-- Tätigkeit im Vorstand, Aufsichtsrat, Verwaltungsrat oder sonstigen Organ einer auf Gewinn gerichteten juristischen Person
      des privaten Rechts (Abs 5). -/
  organEinerGewinngerichtetenPerson : Bool
  /-- Wochendienstzeit herabgesetzt, Teilzeit nach MSchG oder VKG oder Karenzurlaub nach § 75c (Abs 4 Z 1 bis 3). -/
  herabgesetztOderKarenz : Bool
  /-- Sie widerstreitet dem Grund der Maßnahme nach Abs 4 Z 1 bis 3 (Wertung). -/
  widerstreitetGrundDerMassnahme : Bool

/-- Ergebnis der Prüfung einer Nebenbeschäftigung nach § 56. -/
inductive Nebenbeschaeftigungspruefung where
  /-- Keine Nebenbeschäftigung im Sinn des Abs 1. -/
  | keineNebenbeschaeftigung
  /-- Unzulässig nach Abs 2; die Dienstbehörde hat sie unverzüglich mit schriftlicher Weisung zu untersagen (Abs 6). -/
  | unzulaessigUntersagen
  /-- Genehmigung der Dienstbehörde erforderlich (Abs 4), die zu versagen wäre, wenn sie dem Grund der Maßnahme widerstreitet. -/
  | genehmigungErforderlich
  /-- Genehmigung erforderlich und zu versagen, weil sie dem Grund der Maßnahme widerstreitet (Abs 4 Satz 2). -/
  | genehmigungZuVersagen
  /-- Meldepflichtig (Abs 3 oder Abs 5), keine Genehmigung. -/
  | meldepflichtig
  /-- Weder zu melden noch zu genehmigen. -/
  | frei
  deriving DecidableEq, Repr

/-- § 56 Abs 1 bis 5 BDG: Prüfung in der Reihenfolge Abs 1, Abs 2 (unzulässig), Abs 4 (Genehmigung), Abs 3 und 5 (Meldung). -/
def pruefeNebenbeschaeftigung (n : Nebenbeschaeftigung) : Nebenbeschaeftigungspruefung :=
  if n.blossesInnehaben then .keineNebenbeschaeftigung
  else if n.behindertDienst || n.vermutungBefangenheit || n.gefaehrdetInteressen then .unzulaessigUntersagen
  else if n.erwerbsmaessig && n.herabgesetztOderKarenz then
    (if n.widerstreitetGrundDerMassnahme then .genehmigungZuVersagen else .genehmigungErforderlich)
  else if n.erwerbsmaessig || n.organEinerGewinngerichtetenPerson then .meldepflichtig
  else .frei

/-- Befund: Jeder der drei Tatbestände des Abs 2 macht die Nebenbeschäftigung für sich allein unzulässig (VwGH Ra 2020/12/0044). -/
theorem nebenbeschaeftigung_unzulaessig_je_tatbestand (n : Nebenbeschaeftigung) (hb : n.blossesInnehaben = false)
    (h : n.behindertDienst = true ∨ n.vermutungBefangenheit = true ∨ n.gefaehrdetInteressen = true) :
    pruefeNebenbeschaeftigung n = .unzulaessigUntersagen := by
  rcases h with h | h | h <;> simp [pruefeNebenbeschaeftigung, hb, h]

/-- Befund: Die Unzulässigkeit geht der Genehmigungs- und der Meldepflicht vor, auch bei erwerbsmäßiger Tätigkeit eines
    Beamten in Teilzeit oder eines Organs einer auf Gewinn gerichteten juristischen Person. -/
theorem unzulaessig_geht_vor (n : Nebenbeschaeftigung) (hb : n.blossesInnehaben = false)
    (h : n.behindertDienst = true) :
    pruefeNebenbeschaeftigung
      { n with erwerbsmaessig := true, herabgesetztOderKarenz := true, organEinerGewinngerichtetenPerson := true } =
      .unzulaessigUntersagen := by
  simp [pruefeNebenbeschaeftigung, hb, h]

/-- Befund: Eine Genehmigung ist nur für erwerbsmäßige Nebenbeschäftigungen nötig: Ohne Erwerb ist das Ergebnis weder
    „Genehmigung erforderlich“ noch „zu versagen“. -/
theorem genehmigung_nur_bei_erwerbsmaessiger (n : Nebenbeschaeftigung) (h : n.erwerbsmaessig = false) :
    pruefeNebenbeschaeftigung n ≠ .genehmigungErforderlich ∧ pruefeNebenbeschaeftigung n ≠ .genehmigungZuVersagen := by
  unfold pruefeNebenbeschaeftigung
  cases hb : n.blossesInnehaben <;> cases hd : n.behindertDienst <;> cases hv : n.vermutungBefangenheit <;>
    cases hi : n.gefaehrdetInteressen <;> cases ho : n.organEinerGewinngerichtetenPerson <;>
    cases hk : n.herabgesetztOderKarenz <;> cases hw : n.widerstreitetGrundDerMassnahme <;> simp [h]

/-- Befund: Wer in einem Organ einer auf Gewinn gerichteten juristischen Person des privaten Rechts tätig ist (und die Tätigkeit
    nicht schon unzulässig oder bloßes Innehaben ist), hat das zu melden, auch ohne Einkünfte. -/
theorem organ_immer_meldepflichtig (n : Nebenbeschaeftigung) (hb : n.blossesInnehaben = false)
    (hu : n.behindertDienst = false) (hv : n.vermutungBefangenheit = false) (hi : n.gefaehrdetInteressen = false)
    (ho : n.organEinerGewinngerichtetenPerson = true) (he : n.erwerbsmaessig = false) :
    pruefeNebenbeschaeftigung n = .meldepflichtig := by
  simp [pruefeNebenbeschaeftigung, hb, hu, hv, hi, ho, he]

/-- Beispiele (alle sechs Ausgänge). Die Felder: bloßes Innehaben, behindert, Befangenheit, Gefährdung, erwerbsmäßig, Organ,
    Teilzeit oder Karenz, widerstreitet. -/
example :
    pruefeNebenbeschaeftigung ⟨true, false, false, false, false, false, false, false⟩ = .keineNebenbeschaeftigung ∧
    pruefeNebenbeschaeftigung ⟨false, true, false, false, true, false, false, false⟩ = .unzulaessigUntersagen ∧
    pruefeNebenbeschaeftigung ⟨false, false, false, false, true, false, true, false⟩ = .genehmigungErforderlich ∧
    pruefeNebenbeschaeftigung ⟨false, false, false, false, true, false, true, true⟩ = .genehmigungZuVersagen ∧
    pruefeNebenbeschaeftigung ⟨false, false, false, false, true, false, false, false⟩ = .meldepflichtig ∧
    pruefeNebenbeschaeftigung ⟨false, false, false, false, false, false, false, false⟩ = .frei := by
  decide

end AustrianLawLean.BDG.Dienstpflichten
