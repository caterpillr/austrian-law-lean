import AustrianLawLean.NO.Wirkungskreis
import AustrianLawLean.GBG.RangordnungWirkung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Freiwillige Feilbietung einer Liegenschaft durch den Notar (§§ 87a bis 87d NO)

Wie läuft eine freiwillige Versteigerung meiner Wohnung oder meines Hauses ab: Auftrag, Bedingungen, Bekanntmachung, Versteigerung, Rückzug und Amtsbestätigung?

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, Notariatsordnung (NO, Gesetzesnummer `10001677`): § 87a (`NOR40097916`), § 87b (`NOR40097917`), § 87c (`NOR40233225`), § 87d (`NOR40097919`).

Zitate:
* **§ 87a NO:**
  * § 87a Abs 1 Satz 1: „Der Notar kann mit der freiwilligen Feilbietung einer Liegenschaft oder eines Superädifikats im Wege öffentlicher Versteigerung beauftragt werden.“
  * § 87a Abs 1 Satz 2: „Der Eigentümer der Liegenschaft oder des Superädifikats hat dem Auftrag Feilbietungsbedingungen anzuschließen und dem Notar nachzuweisen, dass er die freie Verfügung über den Gegenstand hat und dass alle für die Veräußerung erforderlichen Genehmigungen und Zustimmungen vorliegen.“
  * § 87a Abs 2 Satz 1: „Die Feilbietungsbedingungen müssen jedenfalls enthalten:“
  * § 87a Abs 2 Z 1: „Namen (Firma), Anschrift (Geschäftsanschrift), sowie gegebenenfalls Tag der Geburt, Firmenbuchnummer oder ZVR-Zahl des Eigentümers;“
  * § 87a Abs 2 Z 2: „die Bezeichnung des feilzubietenden Gegenstands und den Ort der Feilbietung;“
  * § 87a Abs 2 Z 3: „das geringste Gebot;“
  * § 87a Abs 2 Z 4: „die Angabe, ob die Bietinteressenten vor der Versteigerung eine Sicherheit erlegen müssen, sowie Art und Höhe dieser Sicherheit;“
  * § 87a Abs 2 Z 5: „Bestimmungen über die Zahlung des erzielten Meistbots;“
  * § 87a Abs 2 Z 6: „Bestimmungen über die Verteilung und Verwendung des Meistbots unter Berücksichtigung allfälliger Lasten sowie deren Übernahme oder Lastenfreistellung;“
  * § 87a Abs 2 Z 7: „Bestimmungen über die Sicherung des Rechtserwerbs, insbesondere durch Anmerkung der Rangordnung für die beabsichtigte Veräußerung und die treuhändige Verwahrung des Rangordnungsbeschlusses;“
  * § 87a Abs 2 Z 8: „Hinweise auf gerichtliche und verwaltungsrechtliche Genehmigungen, die für die Rechtswirksamkeit des Rechtserwerbs allenfalls erforderlich sind;“
  * § 87a Abs 2 Z 9: „Bestimmungen über die Folgen der Nichterfüllung der Feilbietungsbedingungen durch den Meistbieter und die Tragung der Kosten einer aus diesem Grund fehlgeschlagenen Feilbietung;“
  * § 87a Abs 2 Z 10: „die ausdrückliche Einwilligung des Eigentümers (§ 31 Allgemeines Grundbuchsgesetz 1955), dass das Eigentumsrecht des Meistbieters aufgrund der vom Notar auszustellenden Amtsbestätigung (§ 87d) im Grundbuch eingetragen oder zu diesem Zweck diese Amtsbestätigung in die Sammlung der gerichtlich zu hinterlegenden Urkunden aufgenommen wird.“
  * § 87a Abs 3 Satz 1: „Soll der Rechtserwerb durch eine Anmerkung der Rangordnung gesichert werden, dann muss die Rangordnung im Zeitpunkt der Auftragserteilung noch mindestens zehn Monate wirksam sein.“
  * § 87a Abs 3 Satz 2: „Die Ausfertigung des die Anmerkung bewilligenden Beschlusses ist dem Notar treuhändig im Original zu übergeben.“
  * § 87a Abs 4 Satz 1: „Die Feilbietungsbedingungen dürfen nicht von dem mit der Versteigerung beauftragten Notar oder einer Person, die zu diesem Notar in einem in § 6a Abs. 2 Gerichtskommissärsgesetz genannten Naheverhältnis steht, erstellt werden.“
  * § 87a Abs 4 Satz 2: „Entsprechen die dem Auftrag beigeschlossenen Feilbietungsbedingungen nicht den Anforderungen des Abs. 2 oder enthalten sie unerlaubte oder ungültige Bestimmungen, so hat der Notar den Eigentümer zu deren Verbesserung anzuleiten.“
  * § 87a Abs 5 Satz 1: „Die Kosten der freiwilligen Feilbietung trägt der Eigentümer.“
  * § 87a Abs 5 Satz 2: „Eine Bestimmung in den Feilbietungsbedingungen über deren Ersatz durch den Meistbieter ist zulässig.“
* **§ 87b NO:**
  * § 87b Abs 1 Satz 1: „Der Notar hat die Feilbietung für die Dauer von zumindest drei Wochen in der Ediktsdatei bekannt zu machen.“
  * § 87b Abs 1 Satz 2: „In der Bekanntmachung ist darauf hinzuweisen,“
  * § 87b Abs 1 Z 1: „dass es sich um eine freiwillige Feilbietung handelt und pfandrechtlich sichergestellte Darlehen oder Kredite und sonstige Lasten – soweit sich aus den Feilbietungsbedingungen nichts anderes ergibt – durch die Feilbietung nicht berührt und auf das Meistbot nicht angerechnet werden, sowie“
  * § 87b Abs 1 Z 2: „dass jeder Bieter vor Durchführung der Versteigerung die Feilbietungsbedingungen zu unterfertigen hat und sich mit der Teilnahme an der Versteigerung den Feilbietungsbedingungen unterwirft.“
  * § 87b Abs 2 Satz 1: „Die Bekanntmachung hat folgende Informationen zu enthalten:“
  * § 87b Abs 2 Z 1: „die Bezeichnung des feilzubietenden Gegenstands;“
  * § 87b Abs 2 Z 2: „das geringste Gebot;“
  * § 87b Abs 2 Z 3 Satz 1: „Ort und Zeit der Versteigerung sowie der Besichtigung.“
  * § 87b Abs 2 Z 3 Satz 2: „Der Bekanntmachung können insbesondere die Feilbietungsbedingungen, ein Lageplan und bei Gebäuden auch ein Grundriss sowie zumindest ein Bild angeschlossen werden.“
  * § 87b Abs 2 Z 3 Satz 3: „Werden die Feilbietungsbedingungen nicht angeschlossen, so sind Ort und Zeit, zu der in die Feilbietungsbedingungen und sonstigen Unterlagen Einsicht genommen werden kann, anzugeben.“
  * § 87b Abs 3: „Von der Bekanntmachung in der Ediktsdatei sind der Eigentümer und der Vorkaufsberechtigte zu verständigen.“
* **§ 87c NO:**
  * § 87c Abs 1 Satz 1: „Begehrt der Eigentümer die Versteigerung durch einen Rechtsanwalt oder einen hiezu befugten Gewerbetreibenden, so ist die Versteigerung durch diesen durchzuführen.“
  * § 87c Abs 1 Satz 2: „Dieser muss zur Deckung der aus der Durchführung der Versteigerung gegen ihn entstehenden Schadenersatzansprüche über eine dem § 21a RAO entsprechende Haftpflichtversicherung verfügen.“
  * § 87c Abs 1 Satz 3: „In diesem Fall hat der Notar die Versteigerung zu beurkunden.“
  * § 87c Abs 1 Satz 4: „Andernfalls hat der Notar die Versteigerung selbst durchzuführen und zu beurkunden.“
  * § 87c Abs 1 Satz 5: „Die Beurkundung des tatsächlichen Vorgangs der Versteigerung erfolgt in jedem Fall in sinngemäßer Anwendung des § 88 durch Aufnahme eines Protokolls, dem die unterfertigten Feilbietungsbedingungen als Beilage beizuheften sind.“
  * § 87c Abs 2 Satz 1: „Mit der Teilnahme an der Versteigerung unterwerfen sich die Bieter den Feilbietungsbedingungen.“
  * § 87c Abs 2 Satz 2: „Der Eigentümer und die Bieter haben vor der Versteigerung die Feilbietungsbedingungen zu unterfertigen.“
  * § 87c Abs 2 Satz 3: „Die Unterfertigung durch einen Machthaber des Eigentümers ist nur dann statthaft, wenn der Machtgeber eine auf dieses Geschäft lautende beglaubigte Vollmacht ausgestellt hat, die zum Versteigerungszeitpunkt nicht älter als einen Monat ist.“
  * § 87c Abs 3 Satz 1: „Für die Versteigerung sind, soweit nicht durch die Feilbietungsbedingungen anderes angeordnet ist, die Bestimmungen der Exekutionsordnung, insbesondere §§ 85 und 86, mit Ausnahme von § 85 Abs. 2 erster und zweiter Satz EO, sinngemäß anzuwenden.“
  * § 87c Abs 3 Satz 2: „Das Meistbot hat der Meistbieter beim Notar zu erlegen.“
  * § 87c Abs 4: „Der Eigentümer kann seinen Auftrag zur Feilbietung zurückziehen, solange kein gültiges Gebot abgegeben wurde; später nur dann, wenn alle, die bereits geboten haben, ausdrücklich zustimmen oder der Eigentümer sich die Genehmigung des Verkaufs auf eine bestimmte Zeit vorbehalten hat, worauf in der Bekanntmachung in der Ediktsdatei hinzuweisen ist.“
* **§ 87d NO:**
  * § 87d Satz 1: „Der Notar hat das Meistbot nach dessen Einlangen entsprechend den Feilbietungsbedingungen zu verteilen und zu verwenden und entsprechend den Feilbietungsbedingungen und nach Vorliegen allenfalls noch erforderlicher Genehmigungen eine als Grundlage für die Verbücherung im Grundbuch oder für die Hinterlegung in der Sammlung der gerichtlich zu hinterlegenden Urkunden geeignete Amtsbestätigung auszustellen.“
  * § 87d Satz 2: „Der Amtsbestätigung ist eine beglaubigte Abschrift der Feilbietungsbedingungen beizuheften.“
  * § 87d Satz 3: „Sie ist eine öffentliche Urkunde im Sinne des § 33 des Allgemeinen Grundbuchsgesetzes 1955, BGBl. Nr. 39/1955 in der jeweils geltenden Fassung.“
  * § 87d Satz 4: „Die Amtsbestätigung reicht für die darin bezeichneten Eintragungen oder Hinterlegungen in der Sammlung der gerichtlich zu hinterlegenden Urkunden aus.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz: ‚NO §87a‘ bis ‚§87d‘ (0 Treffer); Volltextsuche ‚freiwillige Feilbietung Notar § 87a NO‘ (1 Treffer, 3 Ob 112/12k, ohne Aussage zu §§ 87a bis 87d). Nicht abgefragt: VfGH. Die Verweise auf §§ 85 und 86 EO wurden am heutigen Text gelesen (`NOR40233627`, `NOR40233628`: die allgemeinen Regeln zum Ablauf der Versteigerung, § 85 Abs 9 nennt unbewegliche Sachen, und zu Bieterabsprachen).

* §§ 87a ff, VwGH 25. Februar 2022, Ra 2020/11/0196 (`ECLI:AT:VWGH:2022:RA2020110196.L01`, VwGH-Abfrage zu ‚NO §87a‘, 4 Rechtssätze gelesen): Die Ausnahme des Salzburger Grundverkehrsgesetzes für die freiwillige Feilbietung gilt für die Feilbietung nach §§ 87a ff NO. Einordnung: Grundverkehrsrecht, hier nicht gerechnet.

## Spannungen

**Wortlautfragen:**
* § 87a Abs 3 verlangt die Rangordnung ‚im Zeitpunkt der Auftragserteilung noch mindestens zehn Monate wirksam‘; § 55 GBG gibt der Rangordnung ein Jahr. Zwischen Bewilligung und Auftrag dürfen also höchstens zwei Monate liegen.
* § 87b Abs 1 verlangt die Bekanntmachung ‚für die Dauer von zumindest drei Wochen‘; wie die Tage zu zählen sind, sagt der Text nicht. Das Modell nimmt die Dauer in Tagen als Eingabe.
* § 87c Abs 3 verweist auf ‚insbesondere §§ 85 und 86‘ EO mit Ausnahme von § 85 Abs 2 erster und zweiter Satz (Schätzung und geringstes Gebot; das geringste Gebot kommt aus den Feilbietungsbedingungen).

## Befunde

* **Rückzug:** vor einem gültigen Gebot frei, danach nur mit Zustimmung aller Bieter oder bei angekündigtem Genehmigungsvorbehalt (`no_rueckzug_beispiele`).
* **Vollmacht** des Vertreters des Eigentümers beglaubigt, auf dieses Geschäft, höchstens ein Monat alt (`no_vollmacht_alter`).
* **Kosten** trägt der Eigentümer, eine Überwälzung auf den Meistbieter ist zulässig (`no_kosten`).

## Annahmen

* Die §§ 87a bis 87e gelten für Aufträge, die dem Notar nach dem 31. Dezember 2008 erteilt werden (Art. 12 § 1 Abs 2, `NO.Uebergangsrecht`). Die Funktionen fragen nach dem Stichtag; wer für einen früheren Auftrag fragt, muss dessen Tag als Stichtag angeben. `rangordnungGenuegt87a` kennt den Auftragstag und antwortet für Aufträge bis 31. Dezember 2008 nicht.
* Ob die Versicherung dem § 21a RAO entspricht und ob jemand in einem Naheverhältnis nach § 6a Abs 2 GKG steht, ist Eingabe (das GKG ist hier nicht gelesen). Die Funktionen gelten ab den Fassungen: §§ 87a, 87b und 87d ab 1. 1. 2009, § 87c ab 1. 7. 2021; davor `none`.

## Nicht modelliert

* @nicht-modelliert p87c/abs1/satz3: Dass der Notar auch beurkundet, wenn ein anderer versteigert, ist mit Satz 5 (‚in jedem Fall‘) in `protokollGehoerig87c` gerechnet.
* @nicht-modelliert p87a/abs2/satz1: Einleitung der Aufzählung der Mindestinhalte; die Ziffern sind gerechnet.
* @nicht-modelliert p87b/abs1/satz2: Einleitung der Hinweispflichten; die Ziffern sind gerechnet.
* @nicht-modelliert p87b/abs2/satz1: Einleitung der Informationspflichten; die Ziffern sind gerechnet.
* @nicht-modelliert p87b/abs2/z3/satz2: Erlaubnis, weitere Unterlagen anzuschließen; keine Pflicht.
* Die Rechtsfolgen eines fehlenden Bedingungsinhalts für die Gültigkeit der Versteigerung sagt das Gesetz nicht; Satz 2 des Abs 4 ordnet nur die Anleitung zur Verbesserung an.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 87a bis 87d NO (freiwillige Feilbietung: Auftrag, Bedingungen, Ediktsdatei, Versteigerung, Rückzug, Amtsbestätigung) | `no_bedingungen_beispiele`, `no_rangordnung_beispiele`, `no_rueckzug_beispiele`, `no_vollmacht_alter`

namespace AustrianLawLean.NO.FreiwilligeFeilbietung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.NO.Wirkungskreis (abFassung)

/-! ## § 87a: Auftrag und Bedingungen -/

/-- **§ 87a Abs 1:** Darf der Notar beauftragt werden und was muss der Eigentümer vorlegen? Feilbietungsbedingungen, Nachweis der freien Verfügung und aller Genehmigungen und Zustimmungen.
    * @key p87a/abs1/satz1
    * @key p87a/abs1/satz2 -/
def auftragVollstaendig87a (stichtag : Datum) (bedingungenAngeschlossen freieVerfuegungNachgewiesen genehmigungenNachgewiesen : Bool) : Option Bool :=
  abFassung ⟨2009, 1, 1⟩ stichtag (bedingungenAngeschlossen && freieVerfuegungNachgewiesen && genehmigungenNachgewiesen)

/-- Die Pflichtinhalte der Bedingungen (§ 87a Abs 2 Z 1 bis 10). -/
structure Bedingungen87a where
  eigentuemerDaten : Bool
  gegenstandUndOrt : Bool
  geringstesGebot : Bool
  sicherheitAngabe : Bool
  zahlungMeistbot : Bool
  verteilungUndLasten : Bool
  sicherungRechtserwerb : Bool
  genehmigungshinweise : Bool
  nichterfuellungsfolgen : Bool
  einwilligungEintragung : Bool
  deriving DecidableEq, Repr

/-- **§ 87a Abs 2:** Welche Ziffern fehlen? (Z 1 bis 10 als Zahlen.)
    * @key p87a/abs2/z1
    * @key p87a/abs2/z2
    * @key p87a/abs2/z3
    * @key p87a/abs2/z4
    * @key p87a/abs2/z5
    * @key p87a/abs2/z6
    * @key p87a/abs2/z7
    * @key p87a/abs2/z8
    * @key p87a/abs2/z9
    * @key p87a/abs2/z10 -/
def fehlend87a (stichtag : Datum) (b : Bedingungen87a) : Option (List Nat) :=
  abFassung ⟨2009, 1, 1⟩ stichtag
    ((if b.eigentuemerDaten then [] else [1]) ++ (if b.gegenstandUndOrt then [] else [2]) ++ (if b.geringstesGebot then [] else [3]) ++
     (if b.sicherheitAngabe then [] else [4]) ++ (if b.zahlungMeistbot then [] else [5]) ++ (if b.verteilungUndLasten then [] else [6]) ++
     (if b.sicherungRechtserwerb then [] else [7]) ++ (if b.genehmigungshinweise then [] else [8]) ++
     (if b.nichterfuellungsfolgen then [] else [9]) ++ (if b.einwilligungEintragung then [] else [10]))

/-- **§ 87a Abs 3:** Ist der Rechtserwerb durch die Rangordnung gesichert? Die Rangordnung muss beim Auftrag noch mindestens zehn Monate wirksam sein (Ende nach § 55 GBG: ein Jahr ab der Bewilligung, ein genannter Tag geht vor),
    und die Ausfertigung des Beschlusses ist dem Notar treuhändig im Original zu übergeben. Soll der Erwerb nicht durch die Rangordnung gesichert werden, sagt der Absatz nichts.
    `none` für Aufträge, die nicht nach dem 31. Dezember 2008 erteilt wurden (Art. 12 § 1 Abs 2), und für Stichtage vor 2009.
    * @key p87a/abs3/satz1
    * @key p87a/abs3/satz2 -/
def rangordnungGenuegt87a (stichtag bewilligung : Datum) (imBeschlussGenannt : Option Datum) (auftrag : Datum) (durchRangordnungGesichert originalTreuhaendigUebergeben : Bool) : Option Ausgang :=
  if Datum.le auftrag ⟨2008, 12, 31⟩ then none else
  abFassung ⟨2009, 1, 1⟩ stichtag
    (if !durchRangordnungGesichert then .nichtGeregelt
     else if Datum.lt (AustrianLawLean.GBG.RangordnungWirkung.fristEnde55 bewilligung imBeschlussGenannt) (auftrag.plusMonate 10) || !originalTreuhaendigUebergeben then .ausgeschlossen else .besteht)

/-- **§ 87a Abs 4 Satz 1:** Darf diese Person die Bedingungen erstellen? Weder der beauftragte Notar noch, wer zu ihm in einem Naheverhältnis nach § 6a Abs 2 GKG steht.
    * @key p87a/abs4/satz1 -/
def darfErstellen87a (stichtag : Datum) (istBeauftragterNotar naheverhaeltnis6a : Bool) : Option Ausgang :=
  abFassung ⟨2009, 1, 1⟩ stichtag (if istBeauftragterNotar || naheverhaeltnis6a then .ausgeschlossen else .nichtGeregelt)

/-- **§ 87a Abs 4 Satz 2:** Entsprechen die Bedingungen nicht oder enthalten sie Unerlaubtes, leitet der Notar zur Verbesserung an.
    * @key p87a/abs4/satz2 -/
def verbesserungsanleitung87a (stichtag : Datum) (entsprichtNicht unerlaubtOderUngueltig : Bool) : Option Bool :=
  abFassung ⟨2009, 1, 1⟩ stichtag (entsprichtNicht || unerlaubtOderUngueltig)

/-- Wer die Kosten trägt. -/
inductive Kostentraeger87a where
  | eigentuemer
  /-- Der Meistbieter ersetzt sie nach den Feilbietungsbedingungen. -/
  | ersatzDurchMeistbieter
  deriving DecidableEq, Repr

/-- **§ 87a Abs 5:** Die Kosten trägt der Eigentümer; die Bedingungen dürfen den Ersatz durch den Meistbieter vorsehen.
    * @key p87a/abs5/satz1
    * @key p87a/abs5/satz2 -/
def kosten87a (stichtag : Datum) (bedingungenSehenErsatzVor : Bool) : Option (List Kostentraeger87a) :=
  abFassung ⟨2009, 1, 1⟩ stichtag (.eigentuemer :: (if bedingungenSehenErsatzVor then [.ersatzDurchMeistbieter] else []))

/-! ## § 87b: Bekanntmachung -/

/-- **§ 87b Abs 1 Satz 1:** Ist die Ediktsdatei lange genug? Mindestens drei Wochen.
    * @key p87b/abs1/satz1 -/
def ediktsdauerGenuegt87b (stichtag : Datum) (tageInDerEdiktsdatei : Nat) : Option Bool :=
  abFassung ⟨2009, 1, 1⟩ stichtag (decide (21 ≤ tageInDerEdiktsdatei))

/-- Die Bekanntmachung. -/
structure Edikt87b where
  /-- Hinweis: freiwillige Feilbietung, Lasten werden nicht berührt. -/
  hinweisFreiwilligUndLasten : Bool
  /-- Hinweis: Bedingungen vor der Versteigerung unterfertigen, Teilnahme unterwirft. -/
  hinweisUnterfertigung : Bool
  gegenstand : Bool
  geringstesGebot : Bool
  ortUndZeitVersteigerungUndBesichtigung : Bool
  bedingungenAngeschlossen : Bool
  einsichtOrtUndZeit : Bool
  deriving DecidableEq, Repr

/-- **§ 87b Abs 1 und 2:** Ist die Bekanntmachung vollständig? Beide Hinweise, die drei Informationen und, ohne angeschlossene Bedingungen, Ort und Zeit der Einsicht.
    * @key p87b/abs1/z1
    * @key p87b/abs1/z2
    * @key p87b/abs2/z1
    * @key p87b/abs2/z2
    * @key p87b/abs2/z3/satz1
    * @key p87b/abs2/z3/satz3 -/
def ediktVollstaendig87b (stichtag : Datum) (e : Edikt87b) : Option Bool :=
  abFassung ⟨2009, 1, 1⟩ stichtag
    (e.hinweisFreiwilligUndLasten && e.hinweisUnterfertigung && e.gegenstand && e.geringstesGebot && e.ortUndZeitVersteigerungUndBesichtigung &&
      (e.bedingungenAngeschlossen || e.einsichtOrtUndZeit))

/-- Wer von der Bekanntmachung zu verständigen ist. -/
inductive Verstaendigte87b where
  | eigentuemer | vorkaufsberechtigter
  deriving DecidableEq, Repr

/-- **§ 87b Abs 3:** Eigentümer und Vorkaufsberechtigter sind zu verständigen.
    * @key p87b/abs3 -/
def zuVerstaendigen87b (stichtag : Datum) (vorkaufsberechtigterVorhanden : Bool) : Option (List Verstaendigte87b) :=
  abFassung ⟨2009, 1, 1⟩ stichtag (.eigentuemer :: (if vorkaufsberechtigterVorhanden then [.vorkaufsberechtigter] else []))

/-! ## § 87c: Versteigerung -/

/-- Wer versteigert. -/
inductive Durchfuehrende87c where
  | notar
  | rechtsanwaltOderGewerbetreibender
  /-- Der Eigentümer begehrt es, die Haftpflichtversicherung fehlt. -/
  | unzulaessig
  | offen
  deriving DecidableEq, Repr

/-- **§ 87c Abs 1:** Wer führt die Versteigerung durch? Auf Begehren des Eigentümers ein Rechtsanwalt oder befugter Gewerbetreibender mit Haftpflicht nach § 21a RAO, sonst der Notar; der Notar beurkundet in beiden Fällen.
    * @key p87c/abs1/satz1
    * @key p87c/abs1/satz2
    * @key p87c/abs1/satz4 -/
def durchfuehrende87c (stichtag : Datum) (anderenBegehrt befugt : Bool) (versicherung21a : Wertung) : Option Durchfuehrende87c :=
  abFassung ⟨2021, 7, 1⟩ stichtag
    (if !anderenBegehrt then .notar
     else if !befugt then .unzulaessig
     else match versicherung21a with
       | .ja => .rechtsanwaltOderGewerbetreibender
       | .nein => .unzulaessig
       | .offen => .offen)

/-- **§ 87c Abs 1 Satz 5:** Der tatsächliche Vorgang wird in jedem Fall durch ein Protokoll beurkundet, dem die unterfertigten Bedingungen beigeheftet sind.
    * @key p87c/abs1/satz5 -/
def protokollGehoerig87c (stichtag : Datum) (protokollAufgenommen bedingungenBeigeheftet : Bool) : Option Bool :=
  abFassung ⟨2021, 7, 1⟩ stichtag (protokollAufgenommen && bedingungenBeigeheftet)

/-- **§ 87c Abs 2 Satz 1:** Mit der Teilnahme unterwirft sich der Bieter den Bedingungen. Ohne Teilnahme sagt der Satz nichts.
    * @key p87c/abs2/satz1 -/
def unterworfen87c (stichtag : Datum) (nimmtTeil : Bool) : Option Ausgang :=
  abFassung ⟨2021, 7, 1⟩ stichtag (if nimmtTeil then .besteht else .nichtGeregelt)

/-- **§ 87c Abs 2 Satz 2:** Eigentümer und Bieter unterfertigen die Bedingungen vor der Versteigerung.
    * @key p87c/abs2/satz2 -/
def unterfertigtVorher87c (stichtag : Datum) (eigentuemerVorher bieterVorher : Bool) : Option Bool :=
  abFassung ⟨2021, 7, 1⟩ stichtag (eigentuemerVorher && bieterVorher)

/-- **§ 87c Abs 2 Satz 3:** Darf ein Machthaber des Eigentümers unterfertigen? Nur mit beglaubigter, auf dieses Geschäft lautender Vollmacht, die bei der Versteigerung nicht älter als einen Monat ist.
    * @key p87c/abs2/satz3 -/
def machthaberZulaessig87c (stichtag vollmachtDatum versteigerung : Datum) (beglaubigt aufDiesesGeschaeft : Bool) : Option Ausgang :=
  abFassung ⟨2021, 7, 1⟩ stichtag
    (if beglaubigt && aufDiesesGeschaeft && !Datum.lt (vollmachtDatum.plusMonate 1) versteigerung then .besteht else .ausgeschlossen)

/-- Die Regeln für den Ablauf (§ 87c Abs 3). -/
inductive Regelquelle87c where
  | feilbietungsbedingungen | exekutionsordnung
  deriving DecidableEq, Repr

/-- **§ 87c Abs 3 Satz 1:** Ordnen die Bedingungen etwas anderes an, gehen sie vor; sonst gilt sinngemäß die Exekutionsordnung, ohne § 85 Abs 2 erster und zweiter Satz.
    * @key p87c/abs3/satz1 -/
def regelquelle87c (stichtag : Datum) (bedingungenOrdnenAnderesAn : Bool) : Option Regelquelle87c :=
  abFassung ⟨2021, 7, 1⟩ stichtag (if bedingungenOrdnenAnderesAn then .feilbietungsbedingungen else .exekutionsordnung)

/-- Bei wem das Meistbot erlegt wurde. -/
inductive Erlagstelle87c where
  | notar | rechtsanwaltOderGewerbetreibender | eigentuemer | gericht
  deriving DecidableEq, Repr

/-- **§ 87c Abs 3 Satz 2:** Ist das Meistbot richtig erlegt? Beim Notar, auch wenn ein anderer versteigert.
    * @key p87c/abs3/satz2 -/
def meistbotRichtigErlegt87c (stichtag : Datum) (bei : Erlagstelle87c) : Option Bool :=
  abFassung ⟨2021, 7, 1⟩ stichtag (bei == .notar)

/-- **§ 87c Abs 4:** Darf der Eigentümer den Auftrag zurückziehen? Ohne gültiges Gebot frei; danach nur, wenn alle bisherigen Bieter ausdrücklich zustimmen oder er sich die Genehmigung auf bestimmte Zeit vorbehalten hat und darauf in der Ediktsdatei hingewiesen wurde.
    Ein Vorbehalt ohne Hinweis ist offen.
    * @key p87c/abs4 -/
def rueckzug87c (stichtag : Datum) (gueltigesGebot alleBieterZustimmen vorbehaltAufZeit hinweisImEdikt : Bool) : Option Ausgang :=
  abFassung ⟨2021, 7, 1⟩ stichtag
    (if !gueltigesGebot then .besteht
     else if alleBieterZustimmen then .besteht
     else if !vorbehaltAufZeit then .ausgeschlossen
     else if hinweisImEdikt then .besteht else .offen)

/-! ## § 87d: Meistbot und Amtsbestätigung -/

/-- **§ 87d Satz 1:** Ist die Amtsbestätigung auszustellen? Nach Einlangen des Meistbots und Vorliegen der allenfalls noch nötigen Genehmigungen.
    * @key p87d/t1/satz1 -/
def amtsbestaetigungFaellig87d (stichtag : Datum) (meistbotEingelangt genehmigungenVorhanden : Bool) : Option Bool :=
  abFassung ⟨2009, 1, 1⟩ stichtag (meistbotEingelangt && genehmigungenVorhanden)

/-- **§ 87d Satz 1 und 2:** Ist die ausgestellte Amtsbestätigung gehörig? Sie muss als Grundlage für die Verbücherung oder Hinterlegung geeignet sein, und eine beglaubigte Abschrift der Bedingungen ist beizuheften.
    * @key p87d/t1/satz2 -/
def amtsbestaetigungGehoerig87d (stichtag : Datum) (alsGrundlageGeeignet beglaubigteAbschriftBeigeheftet : Bool) : Option Bool :=
  abFassung ⟨2009, 1, 1⟩ stichtag (alsGrundlageGeeignet && beglaubigteAbschriftBeigeheftet)

/-- **§ 87d Satz 3 und 4:** Die Amtsbestätigung ist eine öffentliche Urkunde im Sinn des § 33 GBG und genügt für die darin bezeichneten Eintragungen oder Hinterlegungen; für andere sagt der Satz nichts.
    * @key p87d/t1/satz3
    * @key p87d/t1/satz4 -/
def amtsbestaetigungReicht87d (stichtag : Datum) (eintragungDarinBezeichnet : Bool) : Option Ausgang :=
  abFassung ⟨2009, 1, 1⟩ stichtag (if eintragungDarinBezeichnet then .besteht else .nichtGeregelt)

/-! ## Beispiele -/

def vollstaendigeBedingungen : Bedingungen87a := ⟨true, true, true, true, true, true, true, true, true, true⟩

theorem no_bedingungen_beispiele :
    fehlend87a ⟨2026, 12, 24⟩ vollstaendigeBedingungen = some [] ∧ fehlend87a ⟨2026, 12, 24⟩ { vollstaendigeBedingungen with eigentuemerDaten := false } = some [1] ∧
    fehlend87a ⟨2026, 12, 24⟩ { vollstaendigeBedingungen with gegenstandUndOrt := false } = some [2] ∧ fehlend87a ⟨2026, 12, 24⟩ { vollstaendigeBedingungen with geringstesGebot := false } = some [3] ∧
    fehlend87a ⟨2026, 12, 24⟩ { vollstaendigeBedingungen with sicherheitAngabe := false } = some [4] ∧ fehlend87a ⟨2026, 12, 24⟩ { vollstaendigeBedingungen with zahlungMeistbot := false } = some [5] ∧
    fehlend87a ⟨2026, 12, 24⟩ { vollstaendigeBedingungen with verteilungUndLasten := false } = some [6] ∧ fehlend87a ⟨2026, 12, 24⟩ { vollstaendigeBedingungen with sicherungRechtserwerb := false } = some [7] ∧
    fehlend87a ⟨2026, 12, 24⟩ { vollstaendigeBedingungen with genehmigungshinweise := false } = some [8] ∧ fehlend87a ⟨2026, 12, 24⟩ { vollstaendigeBedingungen with nichterfuellungsfolgen := false } = some [9] ∧
    fehlend87a ⟨2026, 12, 24⟩ { vollstaendigeBedingungen with einwilligungEintragung := false } = some [10] ∧ fehlend87a ⟨2008, 12, 31⟩ vollstaendigeBedingungen = none ∧
    auftragVollstaendig87a ⟨2026, 12, 24⟩ true true true = some true ∧ auftragVollstaendig87a ⟨2026, 12, 24⟩ false true true = some false ∧ auftragVollstaendig87a ⟨2026, 12, 24⟩ true false true = some false ∧ auftragVollstaendig87a ⟨2026, 12, 24⟩ true true false = some false ∧ auftragVollstaendig87a ⟨2008, 12, 31⟩ true true true = none ∧
    darfErstellen87a ⟨2026, 12, 24⟩ true false = some .ausgeschlossen ∧ darfErstellen87a ⟨2026, 12, 24⟩ false true = some .ausgeschlossen ∧ darfErstellen87a ⟨2026, 12, 24⟩ false false = some .nichtGeregelt ∧ darfErstellen87a ⟨2008, 12, 31⟩ false false = none ∧
    verbesserungsanleitung87a ⟨2026, 12, 24⟩ true false = some true ∧ verbesserungsanleitung87a ⟨2026, 12, 24⟩ false true = some true ∧ verbesserungsanleitung87a ⟨2026, 12, 24⟩ false false = some false ∧ verbesserungsanleitung87a ⟨2008, 12, 31⟩ false false = none := by decide

/-- Bewilligung am 1. Februar 2026: die Rangordnung läuft bis 1. Februar 2027. Ein Auftrag am 1. April 2026 liegt genau zehn Monate davor, einer am 2. April nicht mehr. -/
theorem no_rangordnung_beispiele :
    rangordnungGenuegt87a ⟨2026, 4, 1⟩ ⟨2026, 2, 1⟩ none ⟨2026, 4, 1⟩ true true = some .besteht ∧ rangordnungGenuegt87a ⟨2026, 4, 2⟩ ⟨2026, 2, 1⟩ none ⟨2026, 4, 2⟩ true true = some .ausgeschlossen ∧
    rangordnungGenuegt87a ⟨2026, 4, 1⟩ ⟨2026, 2, 1⟩ (some ⟨2027, 1, 31⟩) ⟨2026, 4, 1⟩ true true = some .ausgeschlossen ∧ rangordnungGenuegt87a ⟨2026, 4, 1⟩ ⟨2026, 2, 1⟩ none ⟨2026, 4, 1⟩ false true = some .nichtGeregelt ∧
    rangordnungGenuegt87a ⟨2008, 12, 31⟩ ⟨2008, 1, 1⟩ none ⟨2008, 12, 31⟩ true true = none ∧
    rangordnungGenuegt87a ⟨2009, 1, 5⟩ ⟨2008, 1, 1⟩ (some ⟨2011, 1, 1⟩) ⟨2008, 12, 31⟩ true true = none ∧
    rangordnungGenuegt87a ⟨2009, 1, 5⟩ ⟨2008, 1, 1⟩ (some ⟨2011, 1, 1⟩) ⟨2009, 1, 1⟩ true true = some .besteht ∧
    rangordnungGenuegt87a ⟨2026, 4, 1⟩ ⟨2026, 2, 1⟩ none ⟨2026, 4, 1⟩ true false = some .ausgeschlossen ∧
    ediktsdauerGenuegt87b ⟨2026, 12, 24⟩ 21 = some true ∧ ediktsdauerGenuegt87b ⟨2026, 12, 24⟩ 20 = some false ∧ ediktsdauerGenuegt87b ⟨2008, 12, 31⟩ 30 = none ∧
    ediktVollstaendig87b ⟨2026, 12, 24⟩ ⟨true, true, true, true, true, true, false⟩ = some true ∧ ediktVollstaendig87b ⟨2026, 12, 24⟩ ⟨true, true, true, true, true, false, true⟩ = some true ∧ ediktVollstaendig87b ⟨2026, 12, 24⟩ ⟨true, true, true, true, true, false, false⟩ = some false ∧
    ediktVollstaendig87b ⟨2026, 12, 24⟩ ⟨false, true, true, true, true, true, true⟩ = some false ∧ ediktVollstaendig87b ⟨2026, 12, 24⟩ ⟨true, false, true, true, true, true, true⟩ = some false ∧ ediktVollstaendig87b ⟨2026, 12, 24⟩ ⟨true, true, false, true, true, true, true⟩ = some false ∧
    ediktVollstaendig87b ⟨2026, 12, 24⟩ ⟨true, true, true, false, true, true, true⟩ = some false ∧ ediktVollstaendig87b ⟨2026, 12, 24⟩ ⟨true, true, true, true, false, true, true⟩ = some false ∧ ediktVollstaendig87b ⟨2008, 12, 31⟩ ⟨true, true, true, true, true, true, true⟩ = none ∧
    zuVerstaendigen87b ⟨2026, 12, 24⟩ false = some [.eigentuemer] ∧ zuVerstaendigen87b ⟨2026, 12, 24⟩ true = some [.eigentuemer, .vorkaufsberechtigter] ∧ zuVerstaendigen87b ⟨2008, 12, 31⟩ true = none := by decide

theorem no_rueckzug_beispiele :
    rueckzug87c ⟨2026, 12, 24⟩ false false false false = some .besteht ∧ rueckzug87c ⟨2026, 12, 24⟩ true false false false = some .ausgeschlossen ∧ rueckzug87c ⟨2026, 12, 24⟩ true true false false = some .besteht ∧
    rueckzug87c ⟨2026, 12, 24⟩ true false true true = some .besteht ∧ rueckzug87c ⟨2026, 12, 24⟩ true false true false = some .offen ∧ rueckzug87c ⟨2021, 6, 30⟩ false false false false = none ∧
    durchfuehrende87c ⟨2026, 12, 24⟩ false false .nein = some .notar ∧ durchfuehrende87c ⟨2026, 12, 24⟩ true true .ja = some .rechtsanwaltOderGewerbetreibender ∧ durchfuehrende87c ⟨2026, 12, 24⟩ true false .ja = some .unzulaessig ∧
    durchfuehrende87c ⟨2026, 12, 24⟩ true true .nein = some .unzulaessig ∧ durchfuehrende87c ⟨2026, 12, 24⟩ true true .offen = some .offen ∧ durchfuehrende87c ⟨2021, 6, 30⟩ false false .ja = none ∧
    protokollGehoerig87c ⟨2026, 12, 24⟩ true true = some true ∧ protokollGehoerig87c ⟨2026, 12, 24⟩ false true = some false ∧ protokollGehoerig87c ⟨2026, 12, 24⟩ true false = some false ∧ protokollGehoerig87c ⟨2021, 6, 30⟩ true true = none ∧
    unterworfen87c ⟨2026, 12, 24⟩ true = some .besteht ∧ unterworfen87c ⟨2026, 12, 24⟩ false = some .nichtGeregelt ∧ unterworfen87c ⟨2021, 6, 30⟩ true = none ∧
    unterfertigtVorher87c ⟨2026, 12, 24⟩ true true = some true ∧ unterfertigtVorher87c ⟨2026, 12, 24⟩ false true = some false ∧ unterfertigtVorher87c ⟨2026, 12, 24⟩ true false = some false ∧ unterfertigtVorher87c ⟨2021, 6, 30⟩ true true = none ∧
    regelquelle87c ⟨2026, 12, 24⟩ true = some .feilbietungsbedingungen ∧ regelquelle87c ⟨2026, 12, 24⟩ false = some .exekutionsordnung ∧ regelquelle87c ⟨2021, 6, 30⟩ false = none ∧
    meistbotRichtigErlegt87c ⟨2026, 12, 24⟩ .notar = some true ∧ meistbotRichtigErlegt87c ⟨2026, 12, 24⟩ .rechtsanwaltOderGewerbetreibender = some false ∧ meistbotRichtigErlegt87c ⟨2026, 12, 24⟩ .eigentuemer = some false ∧
    meistbotRichtigErlegt87c ⟨2026, 12, 24⟩ .gericht = some false ∧ meistbotRichtigErlegt87c ⟨2021, 6, 30⟩ .notar = none := by decide

theorem no_vollmacht_alter :
    machthaberZulaessig87c ⟨2026, 12, 24⟩ ⟨2026, 11, 24⟩ ⟨2026, 12, 24⟩ true true = some .besteht ∧ machthaberZulaessig87c ⟨2026, 12, 24⟩ ⟨2026, 11, 23⟩ ⟨2026, 12, 24⟩ true true = some .ausgeschlossen ∧
    machthaberZulaessig87c ⟨2026, 12, 24⟩ ⟨2026, 12, 1⟩ ⟨2026, 12, 24⟩ false true = some .ausgeschlossen ∧ machthaberZulaessig87c ⟨2026, 12, 24⟩ ⟨2026, 12, 1⟩ ⟨2026, 12, 24⟩ true false = some .ausgeschlossen ∧
    machthaberZulaessig87c ⟨2021, 6, 30⟩ ⟨2021, 6, 1⟩ ⟨2021, 6, 30⟩ true true = none := by decide

theorem no_kosten :
    kosten87a ⟨2026, 12, 24⟩ false = some [.eigentuemer] ∧ kosten87a ⟨2026, 12, 24⟩ true = some [.eigentuemer, .ersatzDurchMeistbieter] ∧ kosten87a ⟨2008, 12, 31⟩ true = none ∧
    amtsbestaetigungFaellig87d ⟨2026, 12, 24⟩ true true = some true ∧ amtsbestaetigungFaellig87d ⟨2026, 12, 24⟩ false true = some false ∧ amtsbestaetigungFaellig87d ⟨2026, 12, 24⟩ true false = some false ∧ amtsbestaetigungFaellig87d ⟨2008, 12, 31⟩ true true = none ∧
    amtsbestaetigungGehoerig87d ⟨2026, 12, 24⟩ true true = some true ∧ amtsbestaetigungGehoerig87d ⟨2026, 12, 24⟩ false true = some false ∧ amtsbestaetigungGehoerig87d ⟨2026, 12, 24⟩ true false = some false ∧ amtsbestaetigungGehoerig87d ⟨2008, 12, 31⟩ true true = none ∧
    amtsbestaetigungReicht87d ⟨2026, 12, 24⟩ true = some .besteht ∧ amtsbestaetigungReicht87d ⟨2026, 12, 24⟩ false = some .nichtGeregelt ∧ amtsbestaetigungReicht87d ⟨2008, 12, 31⟩ true = none := by decide

/-! Am ersten Tag der jeweiligen Fassung wird schon geantwortet. -/

set_option maxRecDepth 10000 in
theorem no_fassungsbeginn1_FreiwilligeFeilbietung :
    auftragVollstaendig87a ⟨2009, 1, 1⟩ true true true = some true ∧
    fehlend87a ⟨2009, 1, 1⟩ vollstaendigeBedingungen = some [] ∧
    rangordnungGenuegt87a ⟨2009, 1, 1⟩ ⟨2026, 2, 1⟩ none ⟨2026, 4, 1⟩ true true = some .besteht ∧
    darfErstellen87a ⟨2009, 1, 1⟩ true false = some .ausgeschlossen := by decide

set_option maxRecDepth 10000 in
theorem no_fassungsbeginn2_FreiwilligeFeilbietung :
    verbesserungsanleitung87a ⟨2009, 1, 1⟩ true false = some true ∧
    kosten87a ⟨2009, 1, 1⟩ false = some [.eigentuemer] ∧
    ediktsdauerGenuegt87b ⟨2009, 1, 1⟩ 21 = some true ∧
    ediktVollstaendig87b ⟨2009, 1, 1⟩ ⟨true, true, true, true, true, true, false⟩ = some true := by decide

set_option maxRecDepth 10000 in
theorem no_fassungsbeginn3_FreiwilligeFeilbietung :
    zuVerstaendigen87b ⟨2009, 1, 1⟩ false = some [.eigentuemer] ∧
    durchfuehrende87c ⟨2021, 7, 1⟩ false false .nein = some .notar ∧
    protokollGehoerig87c ⟨2021, 7, 1⟩ true true = some true ∧
    unterworfen87c ⟨2021, 7, 1⟩ true = some .besteht := by decide

set_option maxRecDepth 10000 in
theorem no_fassungsbeginn4_FreiwilligeFeilbietung :
    unterfertigtVorher87c ⟨2021, 7, 1⟩ true true = some true ∧
    machthaberZulaessig87c ⟨2021, 7, 1⟩ ⟨2026, 11, 24⟩ ⟨2026, 12, 24⟩ true true = some .besteht ∧
    regelquelle87c ⟨2021, 7, 1⟩ true = some .feilbietungsbedingungen ∧
    meistbotRichtigErlegt87c ⟨2021, 7, 1⟩ .notar = some true := by decide

set_option maxRecDepth 10000 in
theorem no_fassungsbeginn5_FreiwilligeFeilbietung :
    rueckzug87c ⟨2021, 7, 1⟩ false false false false = some .besteht ∧
    amtsbestaetigungFaellig87d ⟨2009, 1, 1⟩ true true = some true ∧
    amtsbestaetigungGehoerig87d ⟨2009, 1, 1⟩ true true = some true ∧
    amtsbestaetigungReicht87d ⟨2009, 1, 1⟩ true = some .besteht := by decide

end AustrianLawLean.NO.FreiwilligeFeilbietung
