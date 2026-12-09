import AustrianLawLean.ABGB.Schadenersatz
import AustrianLawLean.Grundlagen.Datum

/-!
# Luftfahrtgesetz: Haftung für Drittschäden, Höchstbeträge, Anzeige (§§ 13, 148, 149, 150 bis 153, 155, 161 LFG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Luftfahrtgesetz (LFG, Gesetzesnummer 10011306):
§ 13 (`NOR12159870`), § 148 (`NOR40078306`), § 149 (`NOR40078307`), § 150 (`NOR40078308`), § 151 (`NOR40151639`),
§ 152 (`NOR40078310`), § 153 (`NOR40078311`), § 155 (`NOR40078313`), § 161 (`NOR40078319`). Eine Abfrage mit
`--datum 2030-01-01` liefert für alle diese Paragraphen dieselben Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht.

Die Haftung für Schäden, die ein Luftfahrzeug oder ein „selbständig im Fluge verwendbares Luftfahrtgerät“ Dritten
zufügt, steht im 10. Teil des LFG. Für Drohnen gilt sie nach § 24f Abs 4 LFG (Klasse 1) und § 24j Abs 3 LFG
(Betreiber nach Unionsrecht), siehe `LFG.Betrieb` und `LFG.Versicherung`. Die unmittelbar anwendbaren Verordnungen der Union
über unbemannte Luftfahrzeuge (Verordnung (EU) 2018/1139, delegierte Verordnung (EU) 2019/945, Durchführungsverordnung
(EU) 2019/947) stehen nicht im RIS-Bundesrecht und sind hier nicht modelliert; auch Verordnung (EG) Nr. 785/2004 über
Versicherungsanforderungen kommt nur über die Verweise im LFG vor.

Zitate:
* **§ 13 LFG:** „Halter eines Zivilluftfahrzeuges ist, wer das Zivilluftfahrzeug auf eigene Rechnung betreibt und jene
  Verfügungsmacht darüber besitzt, die ein solcher Betrieb voraussetzt.“
* **§ 148 Abs 1 LFG:** „Wird durch einen Unfall beim Betrieb eines Luftfahrzeugs oder eines selbständig im Fluge verwendbaren
  Luftfahrtgeräts ein Mensch getötet oder am Körper verletzt oder eine körperliche Sache beschädigt, so haftet der Halter des
  Luftfahrzeugs oder des selbständig im Fluge verwendbaren Luftfahrtgeräts für den Ersatz des Schadens.“
* **§ 148 Abs 2 LFG:** „Der Halter eines Luftfahrzeugs oder eines selbständig im Fluge verwendbaren Luftfahrtgeräts haftet nicht
  nach den Bestimmungen dieses Abschnittes, wenn 1. eine Person an Bord oder beim Ein- oder Aussteigen getötet oder am Körper
  verletzt wird oder 2. Sachen beschädigt werden, die eine an Bord befindliche oder ein- oder aussteigende Person an sich trägt
  oder die sich als Frachtgut oder aufgegebenes Reisegepäck während der Luftbeförderung in der Obhut des Halters befinden.“
* **§ 149 Abs 1 LFG:** „Wer zur Zeit des Unfalls das Luftfahrzeug oder das selbständig im Fluge verwendbare Luftfahrtgerät ohne
  den Willen des Halters benutzt, haftet an dessen Stelle. Daneben bleibt der Halter für den Ersatz des Schadens haftbar, wenn
  die Benutzung des Luftfahrzeugs oder des selbständig im Fluge verwendbaren Luftfahrtgeräts durch sein Verschulden oder das
  Verschulden derjenigen Personen ermöglicht worden ist, die mit seinem Willen beim Betrieb des Luftfahrzeugs oder des
  selbständig im Fluge verwendbaren Luftfahrtgeräts tätig gewesen sind.“
* **§ 149 Abs 2 Satz 1 LFG:** „Abs. 1 gilt nicht, wenn der Benutzer vom Halter für den Betrieb des Luftfahrzeugs oder des
  selbständig im Fluge verwendbaren Luftfahrtgeräts angestellt oder wenn ihm das Luftfahrzeug oder das selbständig im Fluge
  verwendbare Luftfahrtgerät vom Halter überlassen war.“
* **§ 150 Satz 1 und 3 LFG:** „Hat ein Luftfahrzeug oder ein selbständig im Fluge verwendbares Luftfahrtgerät mehrere Halter,
  so haften diese zur ungeteilten Hand. […] Es haftet jedoch jeder Beteiligte nach den für seine Ersatzpflicht geltenden
  Vorschriften und, soweit seine Ersatzpflicht begrenzt ist, nur bis zu den für ihn maßgeblichen Haftungshöchstbeträgen.“
* **§ 151 Abs 1 LFG:** „Der Halter des Luftfahrzeugs oder des selbständig im Fluge verwendbaren Luftfahrtgeräts haftet für jeden
  Unfall entsprechend der höchstzulässigen Abflugmasse (Maximum Take-Off Mass – MTOM) bis zu folgenden Beträgen: 1. MTOM von
  weniger als 500 kg 750 000 SZR; 2. MTOM von weniger als 1 000 kg 1 500 000 SZR; 3. MTOM von weniger als 2 700 kg 3 000 000
  SZR; 4. MTOM von weniger als 6 000 kg 7 000 000 SZR; 5. MTOM von weniger als 12 000 kg 18 000 000 SZR; 6. MTOM von weniger
  als 25 000 kg 80 000 000 SZR; 7. MTOM von weniger als 50 000 kg 150 000 000 SZR; 8. MTOM von weniger als 200 000 kg 300 000 000
  SZR; 9. MTOM von weniger als 500 000 kg 500 000 000 SZR; 10. MTOM gleich oder über 500 000 kg 700 000 000 SZR.“
* **§ 151 Abs 2 LFG:** „Für Schäden, die durch einen Hängegleiter, Paragleiter, Fallschirm oder durch selbständig im Fluge
  verwendbares Luftfahrtgerät mit einem Gewicht von weniger als 20 kg verursacht werden, haftet der Halter für jeden Unfall bis
  zu einem Betrag von 500 000 SZR.“
* **§ 151 Abs 3 LFG:** „Ein Drittel der in den Abs. 1 und 2 genannten Summe dient dem Ersatz von Sachschäden, zwei Drittel dem
  Ersatz von Personenschäden. Wird der für den Ersatz von Sachschäden oder den Ersatz von Personenschäden jeweils vorgesehene
  Höchstbetrag nicht oder nicht zur Gänze in Anspruch genommen, so kann er für den Ersatz der Schäden der anderen Art
  beansprucht werden.“
* **§ 151 Abs 4 LFG:** „Die Haftung mehrerer Halter eines Luftfahrzeugs oder eines selbständig im Fluge verwendbaren
  Luftfahrtgeräts für einen Unfall ist durch die in den Abs. 1 bis 3 vorgesehenen Höchstbeträge begrenzt.“
* **§ 152 Abs 2 LFG:** „Übersteigen die Entschädigungen, die mehreren Geschädigten auf Grund desselben Ereignisses zustehen, die
  Höchstbeträge nach § 151, so verringern sich die einzelnen Entschädigungen in dem Verhältnis, in dem ihr Gesamtbetrag zum
  Höchstbetrag steht.“
* **§ 153 LFG:** „Die Haftungsgrenzen der §§ 151 und 152 gelten nicht für Schäden, die durch Luftfahrzeuge oder selbständig im
  Fluge verwendbares Luftfahrtgerät des Bundesheers oder der Sicherheitsbehörden im Sinn des § 4 Sicherheitspolizeigesetz,
  BGBl. Nr. 566/1991, verursacht werden.“
* **§ 155 LFG:** „Der Geschädigte verliert die Ersatzansprüche nach diesem Abschnitt, wenn er nicht innerhalb von drei Monaten,
  nachdem er vom Schaden und von der Person des Halters Kenntnis erlangte, diesem den Unfall anzeigt. Der Rechtsverlust tritt
  nicht ein, wenn die Anzeige zufolge eines vom Geschädigten nicht zu vertretenden Umstands unterblieben ist oder der Halter
  innerhalb der Frist auf andere Weise vom Unfall Kenntnis erlangt hat.“
* **§ 161 LFG:** „Trifft den Geschädigten oder jemanden, dessen Verhalten er zu vertreten hat, ein Verschulden, so ist § 1304
  des allgemeinen bürgerlichen Gesetzbuchs (ABGB) sinngemäß anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "LFG §148" --gericht Justiz --text` (6 Rechtssätze), `"LFG §151"` (1), `"LFG §13"` (2); zu
§§ 149, 150, 152, 153, 155 und 161 sowie zu Drohnen gibt es keine Treffer der Form „LFG §…“ (Justiz). Zu § 169 gibt es beim
Bundesverwaltungsgericht Entscheidungstexte, aber keine Rechtssätze.
* **OGH RS0126658** (2 Ob 166/10s, `ECLI:AT:OGH0002:2011:RS0126658`, Norm § 148 Abs 1 LFG): „Im Hinblick auf die wortgleiche
  Umschreibung der Haftungsvoraussetzungen („beim Betrieb“) gemäß § 148 Abs 1 LFG und § 1 (iVm § 5) EKHG, ist die Frage, wann ein
  stehendes Luftfahrzeug in Betrieb ist, nach den Kriterien, die in der Rechtsprechung zum EKHG entwickelt wurden, zu lösen.“
  Das Modell fragt deshalb nicht nach „Betrieb“, sondern nimmt beimBetrieb als Tatsache (Parameter).
* **OGH RS0125651** (2 Ob 119/09b, `ECLI:AT:OGH0002:2009:RS0125651`, Norm LFG idF BGBl I 1997/102 § 148): „Der Pilot eines
  Luftfahrzeugs haftet für Drittschäden nach den allgemeinen Schadenersatzregeln der §§ 1293 ff ABGB. Haftet er neben dem Halter,
  kommt es zur solidarischen Haftung, wobei Pilot und Halter aber nur nach den für sie geltenden Vorschriften und bis zu den
  allenfalls maßgeblichen Haftungshöchstgrenzen haften.“ Der Rechtssatz betrifft ein Luftfahrzeug und eine ältere Fassung. Dass
  er auch für den Piloten einer Drohne gilt, ist **Analogie**; das Modell rechnet die Haftung des Piloten nicht.

## Annahmen (Lesart)

* **Einheit.** Die Höchstbeträge stehen im Gesetz in Sonderziehungsrechten (SZR). Das LFG sagt nicht, wie viel Euro ein SZR sind;
  § 146 Abs 2 LFG nennt nur den Zeitpunkt der Umrechnung (Zahlung, bei Klage das Urteil). Das Modell rechnet deshalb in SZR und
  wandelt mit einem Parameter `Kurs` um (Cent je 1000 SZR). Der Kurs in den Beispielen ist **erfunden**, kein Wert aus einer Quelle.
* **Rundung.** § 151 Abs 3 sagt „ein Drittel“ und „zwei Drittel“. Das Modell rundet den Anteil für Sachschäden ab (`H / 3`) und gibt
  den Rest den Personenschäden; beide Teile ergeben immer die ganze Summe. Die Rundung steht nicht im Gesetz; sie wirkt, wo der Höchstbetrag nicht
  durch drei teilbar ist (etwa 500 000 SZR: 166 666 für Sachschäden, 333 334 für Personenschäden; 7 000 000 SZR: 2 333 333 und 4 666 667), und
  je nach Einheit, in der `verteilung` aufgerufen wird (SZR oder Cent). Ebenso rundet `kuerzung` (§ 152 Abs 2) jeden gekürzten Betrag ab
  (zugunsten des Halters, höchstens um einen Cent je Geschädigtem) und `inCent` den Umrechnungsbetrag auf ganze Cent ab.
* **Gewicht und MTOM.** Abs 2 spricht vom „Gewicht“, Abs 1 von der höchstzulässigen Abflugmasse. Das Modell führt beide Größen
  getrennt (`gewichtGramm`, `mtomGramm`); Abs 2 entscheidet nach dem Gewicht, die Staffel des Abs 1 nach der MTOM.
* **Drohne ist Luftfahrzeug, nicht Luftfahrtgerät.** § 22 Abs 1 Z 2 LFG (`NOR40280126`, Fassung 9. 12. 2026) nennt als Luftfahrtgerät „ein Gerät,
  das selbständig im Fluge verwendet werden kann, ohne Luftfahrzeug (§ 11) oder unbemanntes Luftfahrzeug zu sein (zB Fesselballone)“; die Fassung
  davor (`NOR40236142`, bis zur Novelle BGBl. I Nr. 80/2026) sagt „ohne Luftfahrzeug (§ 11) oder unbemanntes Luftfahrzeug (§ 24f und § 24g) zu sein“.
  In beiden Fassungen ist ein unbemanntes Luftfahrzeug ausdrücklich **kein** Luftfahrtgerät. § 11 Abs 1 Satz 2 LFG (`NOR40236136`) („Für
  unbemannte Luftfahrzeuge sind die Begriffsbestimmungen gemäß den §§ 24f und 24g anzuwenden.“) rechnet sie zu den Luftfahrzeugen, und § 24f Abs 4
  und § 24j Abs 3 wenden „die für Luftfahrzeuge geltenden Bestimmungen“ der §§ 146 bis 168 an. Die Erläuterungen zum Ministerialentwurf 119/ME
  XXVIII. GP (Z 17, § 22 Abs 1) bestätigen die Abgrenzung: „Da in der Definition des ‚Luftfahrtgerät‘ die in der Z 2 enthaltene Abgrenzung zu
  unbemannten Luftfahrzeugen nicht nur die nationalen UAV Kl. 1 und Kl. 2, sondern auch die UAV im unionsrechtlichen Sinn umfasst, sollen die
  Verweise auf die nationalen UAV entfallen.“ **Folge:** Eine Drohne haftet nach der Staffel des Abs 1 (750 000 SZR bei weniger als 500 kg
  MTOM); die 500 000 SZR des Abs 2 gelten nicht für Drohnen, sondern für Hängegleiter, Paragleiter, Fallschirme und selbständig im Fluge
  verwendbares Luftfahrtgerät unter 20 kg (zB Fesselballone). Das Modell führt dafür `Art.luftfahrzeug` (Drohne) und `Art.luftfahrtgeraet`
  (Fesselballon und Ähnliches); es gibt keine Entscheidung dazu (Auslegung aus dem Wortlaut des § 22 und den Verweisen der §§ 24f, 24j).
* **Anzeigefrist.** § 155 LFG nennt drei Monate ab Kenntnis, aber keine Rechenregel. Das Modell nimmt § 902 Abs 2 ABGB (Ende am
  gleich bezifferten Tag des dritten Monats, fehlt er, am letzten Tag des Monats). Eine Verschiebung bei Sonntag oder Feiertag
  (§ 903 ABGB) ist **nicht modelliert**; die Beispiele meiden solche Tage.

## Befunde

* `staffel_monoton`: Je schwerer die höchstzulässige Abflugmasse, desto höher der Höchstbetrag des Abs 1.
* `kleine_drohne_unter_staffel`: Für Luftfahrtgerät unter 20 kg (zB einen Fesselballon, **keine** Drohne, siehe Annahme „Drohne ist Luftfahrzeug“)
  gilt Abs 2 mit 500 000 SZR; die Staffel des Abs 1 würde dafür 750 000 SZR geben. Die leichteste Staffelstufe ist also höher als die Grenze für
  leichte Geräte.
* `drohne_haftet_nach_staffel`: Eine Drohne ist Luftfahrzeug; auch eine Drohne unter 20 kg haftet nach der Staffel des Abs 1 mit 750 000 SZR (unter
  500 kg MTOM), nicht mit den 500 000 SZR des Abs 2.
* `verteilung_summe`: Sach- und Personenschäden zusammen werden nie über den Höchstbetrag ersetzt, und ein Höchstbetrag, den die
  eine Schadenart nicht ausschöpft, geht an die andere (`verteilung_summe`, `person_nutzt_freien_sachanteil`).
* `zwei_geschaedigte_summe_hoechstens`: Die verhältnismäßige Kürzung nach § 152 Abs 2 lässt die Summe nie über den Höchstbetrag
  wachsen (die Kürzung rundet jeden Betrag ab; das steht nicht im Gesetz, siehe Annahme „Rundung“).
* `bundesheer_ohne_grenze`: Für Geräte des Bundesheers oder der Sicherheitsbehörden gibt es keinen Höchstbetrag (§ 153); eine
  Polizeidrohne haftet nach dem LFG der Höhe nach unbegrenzt.
* `unbefugter_benutzer_haftet_statt_halter`: Wer eine Drohne ohne den Willen des Halters benutzt, haftet an dessen Stelle; der Halter
  bleibt daneben nur haftbar, wenn sein Verschulden die Benutzung ermöglicht hat (§ 149 Abs 1).

## Nicht modelliert

* Was „Unfall beim Betrieb“ ist (RS0126658: Kriterien des EKHG), Verschulden und Verursachung im Einzelnen, die Haftung des Piloten
  nach ABGB (RS0125651), die Haftung für Fluggäste und beförderte Sachen (§§ 156 bis 160), Jahresrenten (§ 152 Abs 1), der Rückgriff
  zwischen Haltern (§ 154), der Gerichtsstand (§ 163), Verjährung (siehe `ABGB.Verjaehrung`), die Währungsumrechnung von SZR in Euro
  (Parameter), der Ausnahmetatbestand des § 148 Abs 2 Z 2 (Sachen an Bord), Verfassungs- und Unionsrecht.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.LFG.Haftung

open AustrianLawLean.Grundlagen (Datum)

/-! ## § 13 und § 148: Halter und Haftung -/

/-- § 13 LFG: Halter ist, wer das Luftfahrzeug auf eigene Rechnung betreibt und die dafür nötige Verfügungsmacht besitzt (beides
    nötig). -/
def istHalter (aufEigeneRechnung verfuegungsmacht : Bool) : Bool := aufEigeneRechnung && verfuegungsmacht

/-- Ergebnis der Prüfung des § 148 LFG. -/
inductive Drittschaden where
  /-- § 148 Abs 1: Der Halter haftet für den Ersatz des Schadens (der Höhe nach begrenzt nach § 151, soweit § 153 nicht gilt). -/
  | halterHaftet
  /-- § 148 Abs 2: Der Halter haftet nicht nach den Bestimmungen dieses Abschnitts (Person an Bord oder beim Ein- oder Aussteigen). -/
  | nichtNachDiesemAbschnitt
  /-- Der Unfall ereignete sich nicht beim Betrieb: § 148 Abs 1 greift nicht (die Frage nach ABGB bleibt offen). -/
  | keinUnfallBeimBetrieb
  deriving DecidableEq, Repr

/-- § 148 Abs 1 und 2 LFG: beimBetrieb ist Tatsache (RS0126658), anBordOderEinAussteigen ist die Ausnahme des Abs 2 Z 1 (bei einer
    Drohne gibt es niemanden an Bord). Abs 2 Z 2 ist nicht modelliert. -/
def drittschaden (beimBetrieb anBordOderEinAussteigen : Bool) : Drittschaden :=
  if !beimBetrieb then .keinUnfallBeimBetrieb
  else if anBordOderEinAussteigen then .nichtNachDiesemAbschnitt
  else .halterHaftet

/-! ## § 149: unbefugter Benutzer -/

/-- Wer haftet nach § 149 LFG? -/
inductive Haftender where
  /-- Der Halter allein (§ 148). -/
  | halter
  /-- Der Benutzer ohne den Willen des Halters an dessen Stelle (§ 149 Abs 1 Satz 1). -/
  | benutzer
  /-- Benutzer und daneben der Halter, weil sein Verschulden die Benutzung ermöglicht hat (§ 149 Abs 1 Satz 2). -/
  | beide
  deriving DecidableEq, Repr

/-- § 149 LFG: ohneWillenDesHalters: der Benutzer benutzt das Gerät ohne den Willen des Halters (Benutzer ist, wer sich den Gebrauch
    mit Herrschaftswillen anmaßt, Abs 3). angestelltOderUeberlassen: Abs 2 Satz 1, der Benutzer war vom Halter angestellt oder
    ihm war das Gerät überlassen. halterVerschuldet: Verschulden des Halters oder seiner Leute ermöglichte die Benutzung. -/
def haftender (ohneWillenDesHalters angestelltOderUeberlassen halterVerschuldet : Bool) : Haftender :=
  if !ohneWillenDesHalters || angestelltOderUeberlassen then .halter
  else if halterVerschuldet then .beide
  else .benutzer

/-- Befund: Wer die Drohne ohne den Willen des Halters benutzt (nicht angestellt, nicht überlassen), haftet an dessen Stelle; der
    Halter bleibt nur dann daneben haftbar, wenn sein Verschulden die Benutzung ermöglicht hat. -/
theorem unbefugter_benutzer_haftet_statt_halter :
    haftender true false false = .benutzer ∧ haftender true false true = .beide ∧
    haftender true true true = .halter ∧ haftender false false false = .halter := by
  decide

/-! ## § 151: Höchstbeträge in SZR -/

/-- Die Art des Geräts für § 151 (siehe Annahmen). -/
inductive Art where
  /-- Luftfahrzeug (Abs 1), auch ein unbemanntes Luftfahrzeug (Drohne): § 22 Abs 1 Z 2 LFG nimmt unbemannte Luftfahrzeuge aus dem Luftfahrtgerät aus. -/
  | luftfahrzeug
  /-- Selbständig im Fluge verwendbares Luftfahrtgerät, das weder Luftfahrzeug noch unbemanntes Luftfahrzeug ist, zB ein Fesselballon (Abs 1; bei
      einem Gewicht unter 20 kg Abs 2). -/
  | luftfahrtgeraet
  /-- Hängegleiter, Paragleiter oder Fallschirm (Abs 2). -/
  | gleiter
  deriving DecidableEq, Repr

/-- Ein Gerät für die Prüfung des § 151. -/
structure Geraet where
  /-- Art des Geräts. -/
  art : Art
  /-- Höchstzulässige Abflugmasse (MTOM) in Gramm. -/
  mtomGramm : Nat
  /-- Gewicht in Gramm (für Abs 2). -/
  gewichtGramm : Nat
  deriving DecidableEq, Repr

/-- § 151 Abs 1: Höchstbetrag in SZR nach der Staffel der höchstzulässigen Abflugmasse (in Gramm; 500 kg sind 500 000 g). -/
def staffel (mtomGramm : Nat) : Nat :=
  if mtomGramm < 500000 then 750000
  else if mtomGramm < 1000000 then 1500000
  else if mtomGramm < 2700000 then 3000000
  else if mtomGramm < 6000000 then 7000000
  else if mtomGramm < 12000000 then 18000000
  else if mtomGramm < 25000000 then 80000000
  else if mtomGramm < 50000000 then 150000000
  else if mtomGramm < 200000000 then 300000000
  else if mtomGramm < 500000000 then 500000000
  else 700000000

/-- § 151 Abs 2: Höchstbetrag für Gleiter und für Luftfahrtgerät unter 20 kg Gewicht (20 000 g). -/
def kleinGrenzeGramm : Nat := 20000

/-- § 151 Abs 2 LFG: der Höchstbetrag für leichte Geräte, 500 000 SZR. -/
def kleinBetragSZR : Nat := 500000

/-- § 151 Abs 1 und 2 LFG: Höchstbetrag in SZR je Unfall. Abs 2 gilt für Hängegleiter, Paragleiter und Fallschirme (ohne Gewichtsgrenze, der
    Wortlaut hängt die Gewichtsgrenze nur an das Luftfahrtgerät) und für Luftfahrtgerät unter 20 kg; sonst die Staffel nach der MTOM. -/
def hoechstbetragSZR (g : Geraet) : Nat :=
  match g.art with
  | .gleiter => kleinBetragSZR
  | .luftfahrtgeraet => if g.gewichtGramm < kleinGrenzeGramm then kleinBetragSZR else staffel g.mtomGramm
  | .luftfahrzeug => staffel g.mtomGramm

/-- Hilfssatz: Untere Schranken der Staffel (jede Stufe gibt mindestens ihren Betrag, sobald die Masse die Stufengrenze erreicht). -/
theorem staffel_untere_schranken (m : Nat) :
    750000 ≤ staffel m ∧ (500000 ≤ m → 1500000 ≤ staffel m) ∧ (1000000 ≤ m → 3000000 ≤ staffel m) ∧
    (2700000 ≤ m → 7000000 ≤ staffel m) ∧ (6000000 ≤ m → 18000000 ≤ staffel m) ∧
    (12000000 ≤ m → 80000000 ≤ staffel m) ∧ (25000000 ≤ m → 150000000 ≤ staffel m) ∧
    (50000000 ≤ m → 300000000 ≤ staffel m) ∧ (200000000 ≤ m → 500000000 ≤ staffel m) ∧
    (500000000 ≤ m → 700000000 ≤ staffel m) := by
  unfold staffel
  repeat' split
  all_goals omega

/-- Hilfssatz: Obere Schranken der Staffel (unterhalb einer Stufengrenze gibt die Staffel höchstens den Betrag dieser Stufe). -/
theorem staffel_obere_schranken (m : Nat) :
    (m < 500000 → staffel m ≤ 750000) ∧ (m < 1000000 → staffel m ≤ 1500000) ∧ (m < 2700000 → staffel m ≤ 3000000) ∧
    (m < 6000000 → staffel m ≤ 7000000) ∧ (m < 12000000 → staffel m ≤ 18000000) ∧
    (m < 25000000 → staffel m ≤ 80000000) ∧ (m < 50000000 → staffel m ≤ 150000000) ∧
    (m < 200000000 → staffel m ≤ 300000000) ∧ (m < 500000000 → staffel m ≤ 500000000) ∧ staffel m ≤ 700000000 := by
  unfold staffel
  repeat' split
  all_goals omega

/-- Befund: Je schwerer die höchstzulässige Abflugmasse, desto höher (nie niedriger) der Höchstbetrag nach der Staffel des Abs 1. -/
theorem staffel_monoton (a b : Nat) (h : a ≤ b) : staffel a ≤ staffel b := by
  have ha := staffel_obere_schranken a
  have hb := staffel_untere_schranken b
  omega

/-- Befund: Ein Luftfahrtgerät (zB ein Fesselballon, keine Drohne) unter 20 kg Gewicht haftet nach Abs 2 mit 500 000 SZR; die Staffel des Abs 1
    gäbe für jede Abflugmasse unter 500 kg 750 000 SZR (Abs 2 ist die engere Grenze). Der Name ist historisch: Drohnen sind Luftfahrzeuge
    (`drohne_haftet_nach_staffel`). -/
theorem kleine_drohne_unter_staffel (g : Geraet) (h : g.art = .luftfahrtgeraet) (hg : g.gewichtGramm < kleinGrenzeGramm)
    (hm : g.mtomGramm < 500000) : hoechstbetragSZR g = 500000 ∧ staffel g.mtomGramm = 750000 := by
  refine ⟨?_, ?_⟩
  · simp [hoechstbetragSZR, h, hg, kleinBetragSZR]
  · simp [staffel, hm]

/-- Befund: Eine Drohne ist ein Luftfahrzeug (§ 22 Abs 1 Z 2 LFG); auch eine Drohne unter 20 kg haftet nach der Staffel des Abs 1, bei weniger
    als 500 kg Abflugmasse also mit 750 000 SZR, nicht mit den 500 000 SZR des Abs 2 (die gelten für Gleiter und leichtes Luftfahrtgerät). -/
theorem drohne_haftet_nach_staffel (mtom gewicht : Nat) (hm : mtom < 500000) (_hg : gewicht < kleinGrenzeGramm) :
    hoechstbetragSZR ⟨.luftfahrzeug, mtom, gewicht⟩ = 750000 ∧ hoechstbetragSZR ⟨.luftfahrzeug, mtom, gewicht⟩ ≠ kleinBetragSZR := by
  simp [hoechstbetragSZR, staffel, hm, kleinBetragSZR]

/-- Beispiele: 900 g Luftfahrtgerät (MTOM 1 kg, zB ein kleiner Fesselballon): 500 000 SZR; 25 kg Luftfahrtgerät (MTOM 30 kg): 750 000 SZR (Staffel,
    Stufe 1); ein Luftfahrzeug mit MTOM 600 kg: 1 500 000 SZR; ein Paragleiter: 500 000 SZR; MTOM 500 000 kg: 700 000 000 SZR. Eine 3-kg-Drohne ist
    Luftfahrzeug und mit 750 000 SZR belastet (nicht mit 500 000 SZR); Luftfahrtgerät mit genau 20 kg: Staffel (750 000 SZR), mit 19,999 kg: 500 000 SZR. -/
theorem hoechstbetrag_beispiele :
    hoechstbetragSZR ⟨.luftfahrtgeraet, 1000, 900⟩ = 500000 ∧
    hoechstbetragSZR ⟨.luftfahrtgeraet, 30000, 25000⟩ = 750000 ∧
    hoechstbetragSZR ⟨.luftfahrzeug, 600000, 600000⟩ = 1500000 ∧
    hoechstbetragSZR ⟨.gleiter, 150000, 150000⟩ = 500000 ∧
    hoechstbetragSZR ⟨.luftfahrzeug, 500000000, 500000000⟩ = 700000000 ∧
    hoechstbetragSZR ⟨.luftfahrzeug, 3000, 3000⟩ = 750000 ∧
    hoechstbetragSZR ⟨.luftfahrtgeraet, 30000, 20000⟩ = 750000 ∧ hoechstbetragSZR ⟨.luftfahrtgeraet, 30000, 19999⟩ = 500000 := by
  decide

/-! ## Umrechnung von SZR in Cent -/

/-- Der Umrechnungskurs: Cent je 1000 SZR (Parameter; § 146 Abs 2 LFG: maßgeblich ist der Wert im Zeitpunkt der Zahlung, bei Klage der
    Urteilsfällung). -/
structure Kurs where
  /-- Cent je 1000 SZR. -/
  centJeTausendSZR : Nat
  deriving DecidableEq, Repr

/-- SZR in Cent (abgerundet auf ganze Cent). -/
def inCent (k : Kurs) (szr : Nat) : Nat := szr * k.centJeTausendSZR / 1000

/-- Befund: Ein höherer Kurs oder ein höherer Betrag in SZR gibt nie weniger Cent. -/
theorem inCent_monoton (k k' : Kurs) (a b : Nat) (hk : k.centJeTausendSZR ≤ k'.centJeTausendSZR) (hab : a ≤ b) :
    inCent k a ≤ inCent k' b := by
  unfold inCent
  apply Nat.div_le_div_right
  exact Nat.mul_le_mul hab hk

/-! ## § 151 Abs 3: Sach- und Personenschäden -/

/-- Der Teil des Höchstbetrags `h` für Sachschäden: ein Drittel (abgerundet, siehe Annahmen). -/
def sachAnteil (h : Nat) : Nat := h / 3

/-- Der Teil des Höchstbetrags `h` für Personenschäden: der Rest, zwei Drittel. -/
def personAnteil (h : Nat) : Nat := h - h / 3

/-- § 151 Abs 3 LFG: Ersatz für Personenschäden `p` und Sachschäden `s` bei dem Höchstbetrag `h`. Jede Schadenart hat ihren Anteil und kann den
    von der anderen Art nicht ausgeschöpften Teil beanspruchen. Ergebnis: (Ersatz für Personenschäden, Ersatz für Sachschäden). -/
def verteilung (h p s : Nat) : Nat × Nat :=
  (min p (personAnteil h + (sachAnteil h - s)), min s (sachAnteil h + (personAnteil h - p)))

/-- Befund: Insgesamt wird höchstens der Höchstbetrag ersetzt, und was darunter bleibt, wird ersetzt: die Summe beider Ersätze ist
    `min (p + s) h`. -/
theorem verteilung_summe (h p s : Nat) :
    (verteilung h p s).1 + (verteilung h p s).2 = min (p + s) h := by
  unfold verteilung personAnteil sachAnteil
  omega

/-- Befund: Hat der Geschädigte Sachschäden unter ihrem Drittel, so kann der Rest des Drittels für Personenschäden beansprucht werden:
    Personenschäden werden dann bis `h − s` ersetzt (nicht nur bis zwei Drittel). -/
theorem person_nutzt_freien_sachanteil (h p s : Nat) (hs : s ≤ sachAnteil h) :
    (verteilung h p s).1 = min p (h - s) := by
  unfold verteilung personAnteil sachAnteil at *
  omega

/-- Beispiel: Höchstbetrag 6 000 000 (zwei Drittel 4 000 000, ein Drittel 2 000 000). Personenschaden 5 000 000 und Sachschaden 500 000:
    Personen werden bis 5 500 000 ersetzt, also voll; Sachschaden 500 000 voll. Personenschaden 5 000 000 und Sachschaden 2 500 000:
    Personen 4 000 000, Sachen 2 000 000. -/
theorem verteilung_beispiele :
    verteilung 6000000 5000000 500000 = (5000000, 500000) ∧
    verteilung 6000000 5000000 2500000 = (4000000, 2000000) ∧
    verteilung 6000000 1000000 2500000 = (1000000, 2500000) := by
  decide

/-! ## § 152 Abs 2: Kürzung bei mehreren Geschädigten -/

/-- § 152 Abs 2 LFG: Übersteigen die Entschädigungen aller Geschädigten (`gesamt`) den Höchstbetrag `h`, so verringert sich jede im
    Verhältnis `h / gesamt` (abgerundet). -/
def kuerzung (e gesamt h : Nat) : Nat := if gesamt ≤ h then e else e * h / gesamt

/-- Befund: Die Kürzung erhöht nie. -/
theorem kuerzung_le (e gesamt h : Nat) : kuerzung e gesamt h ≤ e := by
  unfold kuerzung
  split
  · exact Nat.le_refl _
  · rename_i hg
    by_cases h0 : gesamt = 0
    · simp [h0]
    · have hpos : 0 < gesamt := Nat.pos_of_ne_zero h0
      have hlt : h < gesamt := by omega
      apply Nat.div_le_of_le_mul
      calc e * h ≤ e * gesamt := Nat.mul_le_mul_left e (Nat.le_of_lt hlt)
        _ = gesamt * e := Nat.mul_comm _ _

/-- Befund: Bei zwei Geschädigten mit den Entschädigungen `a` und `b` bleibt die Summe der gekürzten Beträge höchstens beim Höchstbetrag
    `h` (bleiben `a + b` unter `h`, wird nicht gekürzt, und die Summe ist `a + b ≤ h`; darüber wird abgerundet gekürzt). -/
theorem zwei_geschaedigte_summe_hoechstens (a b h : Nat) :
    kuerzung a (a + b) h + kuerzung b (a + b) h ≤ h := by
  unfold kuerzung
  by_cases hg : a + b ≤ h
  · simp [hg]
  · simp [hg]
    have hpos : 0 < a + b := by omega
    have h1 : a * h / (a + b) * (a + b) ≤ a * h := Nat.div_mul_le_self _ _
    have h2 : b * h / (a + b) * (a + b) ≤ b * h := Nat.div_mul_le_self _ _
    have h3 : (a * h / (a + b) + b * h / (a + b)) * (a + b) ≤ h * (a + b) := by
      calc (a * h / (a + b) + b * h / (a + b)) * (a + b)
          = a * h / (a + b) * (a + b) + b * h / (a + b) * (a + b) := Nat.add_mul _ _ _
        _ ≤ a * h + b * h := Nat.add_le_add h1 h2
        _ = h * (a + b) := by rw [Nat.mul_comm h (a + b), Nat.add_mul]
    exact Nat.le_of_mul_le_mul_right h3 hpos

/-- Beispiel: Höchstbetrag 100 000, Entschädigungen 90 000 und 60 000 (zusammen 150 000): gekürzt auf 60 000 und 40 000. Bleiben sie
    zusammen unter dem Höchstbetrag, wird nicht gekürzt. -/
theorem kuerzung_beispiele :
    kuerzung 90000 150000 100000 = 60000 ∧ kuerzung 60000 150000 100000 = 40000 ∧
    kuerzung 40000 80000 100000 = 40000 := by
  decide

/-! ## § 153: Bundesheer und Sicherheitsbehörden -/

/-- Wessen Gerät hat den Schaden verursacht (für § 153)? -/
inductive Halterart where
  /-- Bundesheer. -/
  | bundesheer
  /-- Sicherheitsbehörde im Sinn des § 4 Sicherheitspolizeigesetz. -/
  | sicherheitsbehoerde
  /-- Jeder andere Halter. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 153 LFG: Der Höchstbetrag in SZR, der für den Halter gilt; `none`: keine Haftungsgrenze für Geräte des Bundesheers oder der
    Sicherheitsbehörden. -/
def geltenderHoechstbetrag (h : Halterart) (g : Geraet) : Option Nat :=
  match h with
  | .sonstiger => some (hoechstbetragSZR g)
  | _ => none

/-- Befund: Für Geräte des Bundesheers und der Sicherheitsbehörden gilt keine Haftungsgrenze, für jeden anderen Halter die Grenze des § 151. -/
theorem bundesheer_ohne_grenze (g : Geraet) :
    geltenderHoechstbetrag .bundesheer g = none ∧ geltenderHoechstbetrag .sicherheitsbehoerde g = none ∧
    geltenderHoechstbetrag .sonstiger g = some (hoechstbetragSZR g) := by
  simp [geltenderHoechstbetrag]

/-! ## § 151 Abs 4: mehrere Halter -/

/-- § 151 Abs 4 LFG: Alle Halter eines Geräts haften für einen Unfall zusammen höchstens bis zum Höchstbetrag `h`. Die Gesamthaftung ist
    das Kleinere von Schaden und Höchstbetrag. -/
def gesamthaftung (schaden h : Nat) : Nat := min schaden h

/-! ## § 155: Anzeige des Unfalls -/

/-- Ergebnis des § 155 LFG. -/
inductive Anzeige where
  /-- Die Ersatzansprüche nach diesem Abschnitt bleiben bestehen. -/
  | bleibtBestehen
  /-- Der Geschädigte verliert die Ersatzansprüche nach diesem Abschnitt. -/
  | verloren
  deriving DecidableEq, Repr

/-- § 155 LFG: letzter Tag der Frist von drei Monaten ab Kenntnis von Schaden und Person des Halters (§ 902 Abs 2 ABGB, Lesart). -/
def anzeigeEnde (kenntnis : Datum) : Datum := Datum.plusMonate kenntnis 3

/-- § 155 LFG: Der Geschädigte verliert die Ansprüche, wenn die Anzeige nicht binnen drei Monaten ab Kenntnis erfolgt; ausgenommen, die
    Anzeige unterblieb aus einem Grund, den der Geschädigte nicht zu vertreten hat, oder der Halter erfuhr in der Frist auf andere Weise
    vom Unfall. `anzeige = none`: nicht angezeigt. -/
def anzeigeFolge (kenntnis : Datum) (anzeige : Option Datum) (nichtZuVertreten halterKenntAnders : Bool) : Anzeige :=
  match anzeige with
  | some a => if Datum.le a (anzeigeEnde kenntnis) then .bleibtBestehen
              else if nichtZuVertreten || halterKenntAnders then .bleibtBestehen else .verloren
  | none => if nichtZuVertreten || halterKenntAnders then .bleibtBestehen else .verloren

/-- Beispiele (Kenntnis Dienstag 12. Jänner 2027): Anzeige am Montag 12. April 2027 ist rechtzeitig (der Endtag zählt mit), am 13. April
    nicht; wer unverschuldet verhindert war oder wessen Halter es anders erfuhr, behält den Anspruch. -/
theorem anzeige_beispiele :
    anzeigeEnde ⟨2027, 1, 12⟩ = ⟨2027, 4, 12⟩ ∧
    anzeigeFolge ⟨2027, 1, 12⟩ (some ⟨2027, 4, 12⟩) false false = .bleibtBestehen ∧
    anzeigeFolge ⟨2027, 1, 12⟩ (some ⟨2027, 4, 13⟩) false false = .verloren ∧
    anzeigeFolge ⟨2027, 1, 12⟩ (some ⟨2027, 4, 13⟩) true false = .bleibtBestehen ∧
    anzeigeFolge ⟨2027, 1, 12⟩ none false true = .bleibtBestehen ∧
    anzeigeFolge ⟨2027, 1, 12⟩ none false false = .verloren := by
  decide

/-- Fristende am letzten Tag eines kürzeren Monats: Kenntnis am 30. November 2026, drei Monate später gibt es keinen 30. Februar; Ende
    ist der 28. Februar 2027 (§ 902 Abs 2 ABGB, letzter Tag des Monats). -/
theorem anzeige_monatsende :
    anzeigeEnde ⟨2026, 11, 30⟩ = ⟨2027, 2, 28⟩ ∧ anzeigeEnde ⟨2026, 11, 29⟩ = ⟨2027, 2, 28⟩ := by
  decide

/-! ## § 161: Mitverschulden -/

/-- § 161 LFG: Ersatz bei Mitverschulden des Geschädigten nach § 1304 ABGB sinngemäß: der Schaden verhältnismäßig geteilt (Anteil des
    Geschädigten als Bruch `zaehler / nenner`; `none` heißt „nicht bestimmbar“, dann zu gleichen Teilen). -/
def ersatzMitMitverschulden (schaden : Nat) (anteilGeschaedigter : ABGB.Schadenersatz.Anteil) : Nat :=
  ABGB.Schadenersatz.ersatz schaden anteilGeschaedigter

/-- Befund: Der Ersatz mit Mitverschulden übersteigt nie den Schaden (§ 161 mit § 1304 ABGB). -/
theorem mitverschulden_nie_ueber_schaden (schaden : Nat) (a : ABGB.Schadenersatz.Anteil) :
    ersatzMitMitverschulden schaden a ≤ schaden := by
  exact (ABGB.Schadenersatz.mitverschulden_summe schaden a).2

/-- Beispiele zu § 148 und § 151 mit Mitverschulden: Ein Personenschaden von 3 000 000 Cent mit einem Viertel Mitverschulden wird mit
    2 250 000 Cent ersetzt. Der Höchstbetrag beschränkt den Ersatz, nicht den Schaden. -/
theorem mitverschulden_beispiel :
    ersatzMitMitverschulden 3000000 (some (1, 4)) = 2250000 ∧
    ersatzMitMitverschulden 3000000 none = 1500000 ∧
    drittschaden true false = .halterHaftet ∧ drittschaden true true = .nichtNachDiesemAbschnitt ∧
    drittschaden false false = .keinUnfallBeimBetrieb ∧
    istHalter true true = true ∧ istHalter true false = false := by
  decide

end AustrianLawLean.LFG.Haftung
