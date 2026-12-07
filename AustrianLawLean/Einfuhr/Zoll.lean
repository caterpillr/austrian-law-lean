import AustrianLawLean.Grundlagen.Abgabenarten

/-!
# Zoll bei der Einfuhr: das österreichische Durchführungsrecht (ZollR-DG) und die Parameter des Unionsrechts

Fassung: RIS, geltende Fassung vom 7. Dezember 2026, CC BY 4.0. Zollrechts-Durchführungsgesetz (ZollR-DG, BGBl. Nr. 659/1994, Gesetzesnummer 10004913) § 1
(`NOR40178619`), § 2 (`NOR40178620`), § 4 (`NOR40218122`), § 5 (`NOR12053809`), § 63 (`NOR40178665`), § 86 (`NOR40178683`), § 87 (`NOR40218152`), § 108
(`NOR40178690`); Bundesabgabenordnung (BAO) § 204 (`NOR40246305`).

Zitate:
* **§ 1 Abs 2 ZollR-DG:** „Das Zollrecht umfasst die zollrechtlichen Vorschriften der Europäischen Union, dieses Bundesgesetz und die in Durchführung dieses
  Bundesgesetzes ergangenen Verordnungen, soweit sie sich auf die Einfuhr oder Ausfuhr von Waren beziehen.“
* **§ 2 Abs 4 ZollR-DG:** „Soweit die Anwendung von Bestimmungen des Zollrechts von Wertgrenzen abhängig ist, ist als Wert der Rechnungspreis unter Abzug von Rabatten
  und Skonti, in Ermangelung eines solchen Preises der Zollwert maßgebend. Das gilt nicht, wenn in der betreffenden Regelung ausdrücklich anderes bestimmt ist.“
* **§ 4 Abs 2 Z 2 ZollR-DG:** Im Zollrecht bedeutet „Bemessungsgrundlage“: „alle für die Ermittlung eines Einfuhr- oder Ausfuhrabgabenbetrages erforderlichen Grundlagen, wie Menge,
  Beschaffenheit, Zollsatz, Ursprung oder Zollwert“.
* **§ 5 ZollR-DG:** „Wer im Verfahren der Zollbehörden eine abgabenrechtliche Begünstigung oder eine Verfahrenserleichterung in Anspruch nehmen will oder einen
  Wegfall der Folgen einer Zollzuwiderhandlung anstrebt, hat dies geltend zu machen und das Vorliegen der hiefür maßgebenden Voraussetzungen der Zollbehörde
  nachzuweisen. Wenn der Nachweis nach den Umständen nicht zumutbar ist, genügt die Glaubhaftmachung.“
* **§ 63 ZollR-DG:** „Einfuhr- und Ausfuhrabgaben werden mit Beginn des Tages, an dem sie nach dem Zollrecht spätestens zu entrichten sind, im Sinn der
  abgabenrechtlichen Vorschriften fällig.“
* **§ 86 Abs 1 ZollR-DG:** „Die außertariflichen Einfuhr- und Ausfuhrabgabenbefreiungen bestimmen sich nach den in § 1 genannten zollrechtlichen Vorschriften der
  Europäischen Union, dem in der Republik Österreich anwendbaren Völkerrecht, soweit es solche Befreiungen betrifft, sowie den §§ 89 bis 97.“
* **§ 87 Abs 1 ZollR-DG:** „Für die Feststellung der Einfuhrabgabenfreiheit bedarf es eines Antrags. Die Feststellung erfolgt 1. in jenen Fällen, in denen a) für die
  Feststellung, ob die für die Verwirklichung des Tatbestandes maßgeblichen Umstände gegeben sind, Ermittlungen erforderlich sind, die nicht im Zuge der Abfertigung
  abgeschlossen werden können, oder b) der Antrag nicht in der Anmeldung gestellt wird, mit gesonderter Entscheidung (§ 185 BAO), 2. in allen übrigen Fällen durch
  die Annahme der Anmeldung.“
* **§ 108 Abs 2 ZollR-DG:** „Durch Entrichtung einer Abgabenerhöhung in Höhe des verkürzten Eingangs- oder Ausgangsabgabenbetrages kann sich eine Person, die
  hinsichtlich von in das Zollgebiet der Union verbrachten oder aus dem Zollgebiet der Union verbrachten Waren eine Zollzuwiderhandlung begeht, von der Verfolgung
  eines dadurch begangenen Finanzvergehens befreien, wenn der auf die Waren entfallende Eingangs- oder Ausgangsabgabenbetrag nicht mehr als 1 000 Euro beträgt und
  diese Person schriftlich auf die Einbringung eines Rechtsbehelfs (§§ 42 ff) und auf einen Antrag auf Erstattung oder Erlass nach Art. 116 des Zollkodex
  verzichtet.“
* **§ 204 Abs 1 BAO:** „Der festgesetzte Abgabenbetrag oder die Summe der in einem Bescheid festgesetzten Abgabenbeträge ist auf volle Cent abzurunden oder
  aufzurunden. Hiebei sind Beträge unter 0,5 Cent abzurunden, Beträge ab 0,5 Cent aufzurunden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen: `ris.py judikatur "ZollR-DG §2" --gericht Vwgh` und `"ZollR-DG §108"` (je 0 Treffer). Zur Wertgrenze und zum Pauschalzoll gibt es keine Rechtsprechung (die Regelung gilt seit 1. Juli 2026); die Zahlen der
Beispiele sind erfunden. Zur Einfuhrumsatzsteuer siehe `Einfuhr.Einfuhrumsatzsteuer`.

## Unionsrecht (nicht im RIS; Parameter und, wo der Wortlaut schweigt, Annahmen)

Der Zollkodex der Union (Verordnung (EU) Nr. 952/2013), der Zolltarif (Verordnung (EWG) Nr. 2658/87) und die Zollbefreiungsverordnung (Verordnung (EG)
Nr. 1186/2009) sind Unionsrecht und stehen nicht im RIS (das ZollR-DG verweist auf sie, § 1 Abs 2 und 3, in der jeweils geltenden Fassung). Das Modul liest sie nicht
im Wortlaut. Das Modell nimmt **Zollwert**, **Zollsatz** und **Zahl der Waren** als Eingabe (`Sendung`); es erfindet keinen Zolltarif. Die Abgabenschuld selbst
(Entstehung der Zollschuld, Zollschuldner, Art. 77 des Zollkodex) ist nicht modelliert; für die Einfuhrumsatzsteuer steht der Schuldner in `Einfuhr.Einfuhrumsatzsteuer`.

**Die Pauschale (Verordnung (EU) 2026/382 des Rates vom 11. Februar 2026, ABl. L 2026/382 vom 18. 2. 2026; im Amtsblatt gelesen, EUR-Lex, CELEX 32026R0382, nicht im RIS):**
Art. 1: „Titel II Kapitel V der Verordnung (EG) Nr. 1186/2009 wird gestrichen.“ (die Befreiung für Sendungen bis 150 Euro). Art. 2: „Vom 1. Juli 2026 bis zum 1. Juli 2028 gilt anstelle der gemäß
Artikel 1 der vorliegenden Verordnung aufgehobenen Befreiung, ein Zollsatz von 3 EUR pro Ware in einer Sendung, deren Sachwert insgesamt 150 EUR nicht übersteigt, wenn a) die Einfuhr der Waren gemäß
Artikel 143 Absatz 1 Buchstabe ca der Richtlinie 2006/112/EG von der Mehrwertsteuer befreit ist oder b) die Waren in einer Postsendung im Sinne von Artikel 1 Nummer 24 der Delegierten Verordnung
(EU) 2015/2446 enthalten sind.“ Art. 4: Sie gilt ab dem 1. Juli 2026. Erwägungsgrund 6: eine Behandlung „auf der Grundlage eines einzigen spezifischen Zollsatzes pro Ware“, „bei der der Ursprung der Waren nicht berücksichtigt wird“; „Dagegen sollte der Gemeinsame
Zolltarif […] weiterhin für alle anderen Wirtschaftsbeteiligten gelten“. Art. 3 Abs 2: Die Kommission bewertet bis 1. Dezember 2027, ob eine zentrale IT-Infrastruktur bis 1. Juli 2028 betriebsbereit sein wird, und legt
sonst „einen Vorschlag zur Verlängerung der Übergangsmaßnahme“ vor. In Österreich ist die Einfuhr nach Art. 143 Abs. 1 Buchstabe ca der Richtlinie die des § 6 Abs 4 Z 9 UStG (Sonderregelung nach § 25b, `Einfuhr.Befreiungen.sonderregelungBefreit`).

**Was der Wortlaut der Verordnung offen lässt (Annahmen des Modells):** (1) „Pro Ware“ ist nicht definiert; das Modell zählt mit der Kommission und dem Bundesministerium für Finanzen die Waren nach Zolltarifposition, nicht nach Stück
(fünf T-Shirts sind eine Ware; Wegweiser: Hinweise der Kommission, Seite vom 8. Juni 2026, und BMF-Seite zum Internethandel, kein Beleg im Sinn von AGENTS.md 4.7), als Parameter `anzahlWaren`. (2) „Sachwert“ ist nicht der Rechnungspreis nach
§ 2 Abs 4 ZollR-DG; das Modell nimmt für die 150 Euro dennoch den Rechnungspreis nach Abzug von Rabatten und Skonti (ohne ihn den Zollwert), weil es keinen Sachwert kennt (Lesart, siehe Befunde). (3) Was nach dem 1. Juli 2028 gilt:
Die Befreiung ist durch Art. 1 aufgehoben und die Pauschale läuft nach Art. 2 aus; das Modell nimmt den Regelzoll ohne Befreiung an (`Rechtslage.nachPauschale`), eine Verlängerung nach Art. 3 Abs 2 ist nicht modelliert. „Bis zum 1. Juli 2028“
lässt den 1. Juli 2028 selbst offen. (4) Präferenzwaren: Der Wortlaut nennt keine Ausnahme (Erwägungsgrund 6: ohne Berücksichtigung des Ursprungs); die Kommission nimmt auf ihrer Seite Waren mit Präferenzbehandlung ohne
IOSS aus (Wegweiser, nicht nachgeprüft); nicht modelliert. Laut BMF-Seite zum Internethandel kommen ab 1. November 2026 eine Bearbeitungsgebühr und Produktkennungen dazu (nicht gelesen, nicht modelliert).

## Befunde

* **Die Wertfreigrenze von 150 Euro ist keine Zollfreigrenze mehr (`ab_juli_2026_nie_zollfrei`, `pauschale_ersetzt_befreiung`):** Im Modell zahlt jede Sendung bis 150
  Euro, die eine Postsendung ist oder deren Einfuhr von der Mehrwertsteuer befreit ist, vom 1. Juli 2026 an 3 Euro je Ware, vorher nichts; Sendungen über 150 Euro
  tragen in allen drei Rechtslagen denselben Regelzoll (`ueber_grenze_unveraendert`). Das gilt nach Art. 2 der Verordnung (EU) 2026/382 (oben) und unter den dort genannten Annahmen des Modells.
* **Der Pauschalzoll hängt nicht vom Wert ab (`pauschale_unabhaengig_vom_wert`):** Zwei Sendungen unter der Grenze mit gleicher Zahl der Waren zahlen gleich viel,
  auch wenn der eine Warenwert 5 Euro und der andere 149 Euro beträgt (Beispiel `fuenf_euro_gegen_149_euro`). Dass der Pauschalzoll den Regelzoll auch dann ersetzt,
  wenn dieser niedriger wäre (auch bei einem Zollsatz von 0), folgt aus Art. 2 („gilt anstelle“ der Befreiung) und Erwägungsgrund 6 („auf der Grundlage eines einzigen spezifischen Zollsatzes pro Ware“; der Gemeinsame Zolltarif gilt „für alle anderen Wirtschaftsbeteiligten“).
* **Wertgrenzen nach dem Rechnungspreis (`wertFuerGrenze`):** Nach § 2 Abs 4 ZollR-DG zählt für Wertgrenzen der Rechnungspreis nach Abzug von Rabatten und Skonti, ohne
  Rechnungspreis der Zollwert. Ob das auch die 150 Euro des Unionsrechts bestimmt, ist offen: Art. 2 der Verordnung (EU) 2026/382 spricht vom „Sachwert“, und Abs 4 Satz 2 nimmt Regelungen aus, in denen
  „ausdrücklich anderes bestimmt ist“; das Modell nimmt den Rechnungspreis (Lesart, ohne Rechtsprechung; was „Sachwert“ umfasst, ist in der Verordnung nicht bestimmt).
* **Rundung:** Das Gesetz nennt für den Zoll keine Rundungsregel; das Modell rundet den Zollbetrag nach § 204 Abs 1 BAO kaufmännisch auf volle Cent (`rundeProm`,
  `rundeProm_abweichung`: nie mehr als einen halben Cent vom genauen Betrag). Das ist eine Annahme (Lesart), siehe „Nicht modelliert“.
* **Zoll ist ausschließliche Bundesabgabe (`zollTyp_in_gruppe`):** Der Typ nach `Grundlagen.Abgabenarten` (Zoll, Bund, ausschließlich Bund; § 9 Z 3 FAG 2024) liegt in der
  Gruppe der Zölle der Steuernseite.
* **Abgabenerhöhung bis 1 000 Euro (`abgabenerhoehung_grenze`):** Wer eine Zollzuwiderhandlung begeht und den verkürzten Betrag als Abgabenerhöhung entrichtet, kann
  sich von der Verfolgung befreien, wenn der Eingangsabgabenbetrag nicht mehr als 1 000 Euro beträgt und er schriftlich verzichtet; ein Cent mehr schließt das aus. Ob
  die Einfuhrumsatzsteuer zum „Eingangsabgabenbetrag“ zählt, sagt der Wortlaut nicht; der Betrag ist Eingabe.

**Annahmen:** (1) Zollwert, Zollsatz (Promille), Zahl der Waren und die Eigenschaft „Postsendung“ sind Eingaben. (2) Beträge in Cent, Rundung kaufmännisch je Abgabenbetrag.
(3) Die Annahmen zum Unionsrecht oben (Zählung der Waren, Wertbegriff, Recht nach dem 1. Juli 2028); der Satz von 3 Euro und die Bedingungen sind Art. 2 der Verordnung (EU) 2026/382.

## Nicht modelliert

Der Zolltarif und die Zollwertermittlung (Art. 70 ff. des Zollkodex: Transaktionswert, Hinzurechnungen), Entstehung und Erlöschen der Zollschuld, Zollschuldner und
Gesamtschuld (Art. 77, 79, 84 des Zollkodex; ZollR-DG § 54, § 54a), Zollverfahren (Überlassung zum zollrechtlich freien Verkehr, Zollbefreiungen nach den Verordnungen:
Rückwaren, Übersiedlungsgut, Reisende, Diplomatengut nach §§ 89 bis 97), Präferenzzölle und Ursprung, Antidumping- und Ausgleichszölle, Zollkontingente, die Sicherheit
(§§ 55 bis 58), Zahlungsaufschub (§ 67), Erstattung und Erlass (Art. 116 ff.), Verjährung (§ 60), Rechtsbehelfe (§§ 42 ff.), die Bewilligungen und die Zollstellen. Die Zollbefreiung für Sendungen von
Privatpersonen und Reisefreimengen nach Unionsrecht ist nicht modelliert (die Befreiung der Einfuhrumsatzsteuer für Reisende steht in `Einfuhr.Befreiungen`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Einfuhr.Zoll

open AustrianLawLean.Grundlagen.Abgabenarten

/-! ## Rundung -/

/-- Betrag mal Promille, kaufmännisch auf Cent gerundet (§ 204 Abs 1 BAO: unter 0,5 Cent ab-, ab 0,5 Cent aufrunden): `(betrag * promille + 500) / 1000`.
    Der Betrag ist in Cent, der Satz in Promille (12 Prozent sind 120). -/
def rundeProm (betrag promille : Nat) : Nat := (betrag * promille + 500) / 1000

/-- Die Rundung weicht vom genauen Betrag um höchstens einen halben Cent ab (`gerundet * 1000` gegen `betrag * promille`, beides in Tausendstel Cent): Der gerundete Betrag liegt höchstens 500 über
    dem genauen (genau 500 bei 0,5 Cent, der aufgerundet wird) und weniger als 500 darunter. -/
theorem rundeProm_abweichung (betrag promille : Nat) :
    rundeProm betrag promille * 1000 ≤ betrag * promille + 500 ∧
    betrag * promille < rundeProm betrag promille * 1000 + 500 := by
  unfold rundeProm
  generalize betrag * promille = x
  omega

/-- Mehr Betrag, nie weniger gerundeter Betrag. -/
theorem rundeProm_monoton_betrag (promille : Nat) {a b : Nat} (h : a ≤ b) : rundeProm a promille ≤ rundeProm b promille := by
  unfold rundeProm
  exact Nat.div_le_div_right (Nat.add_le_add_right (Nat.mul_le_mul_right _ h) _)

/-- Höherer Satz, nie weniger gerundeter Betrag. -/
theorem rundeProm_monoton_satz (betrag : Nat) {p q : Nat} (h : p ≤ q) : rundeProm betrag p ≤ rundeProm betrag q := by
  unfold rundeProm
  exact Nat.div_le_div_right (Nat.add_le_add_right (Nat.mul_le_mul_left _ h) _)

/-! ## Die Rechtslage der Wertfreigrenze (Unionsrecht, Annahme) -/

/-- Die drei Rechtslagen für Sendungen bis 150 Euro (Unionsrecht, siehe Kopf). -/
inductive Rechtslage where
  /-- Bis 30. Juni 2026: Waren in Sendungen bis 150 Euro sind zollfrei. -/
  | befreiungBis150
  /-- 1. Juli 2026 bis 1. Juli 2028: Pauschalzoll von 3 Euro je Ware (Verordnung (EU) 2026/382). -/
  | pauschale
  /-- Nach dem 1. Juli 2028: Annahme des Modells, Regelzoll ohne Befreiung (nicht gelesen). -/
  | nachPauschale
  deriving DecidableEq, Repr

/-- Der Monat als `Jahr * 100 + Monat` (Dezember 2026 ist 202612). -/
def monat (jahr mon : Nat) : Nat := jahr * 100 + mon

/-- Die Rechtslage in einem Monat: vor Juli 2026 die Befreiung, von Juli 2026 an die Pauschale, von Juli 2028 an die Annahme „nachPauschale“. Der 1. Juli 2028 selbst ist nach
    dem Wortlaut („bis zum 1. Juli 2028“) offen; das Modell wertet den ganzen Juli 2028 als nach der Pauschale. -/
def rechtslageAm (m : Nat) : Rechtslage :=
  if m < monat 2026 7 then .befreiungBis150 else if m < monat 2028 7 then .pauschale else .nachPauschale

/-- Der Pauschalzoll je Ware: 3 Euro (Verordnung (EU) 2026/382 Art. 2), in Cent. -/
def pauschaleJeWare : Nat := 300

/-- Die Wertgrenze: 150 Euro in Cent. -/
def wertgrenze : Nat := 15000

/-! ## Die Sendung -/

/-- Eine Sendung aus einem Drittland (Eingaben, siehe Annahmen). -/
structure Sendung where
  /-- Der Rechnungspreis nach Abzug von Rabatten und Skonti in Cent, falls es einen gibt (§ 2 Abs 4 ZollR-DG); sonst `none`. -/
  rechnungspreis : Option Nat
  /-- Der Zollwert in Cent (Zollkodex Art. 70 ff., Eingabe). -/
  zollwert : Nat
  /-- Der Zollsatz des Zolltarifs in Promille (Eingabe; 12 Prozent sind 120). -/
  satzPromille : Nat
  /-- Die Zahl der Waren der Sendung im Sinn der Pauschale („je Ware“; Annahme: Zolltarifpositionen, Eingabe). -/
  anzahlWaren : Nat
  /-- Die Waren sind in einer Postsendung im Sinn von Art. 1 Nr. 24 der Delegierten Verordnung (EU) 2015/2446 enthalten (Eingabe). -/
  postsendung : Bool
  /-- Die Einfuhr der Waren ist nach Art. 143 Abs. 1 Buchstabe ca der Richtlinie 2006/112/EG von der Mehrwertsteuer befreit (in Österreich: Sonderregelung nach § 25b UStG, Eingabe). -/
  mwStBefreitNachSonderregelung : Bool
  deriving DecidableEq, Repr

/-- Der Wert für die Wertgrenze: nach § 2 Abs 4 ZollR-DG der Rechnungspreis (nach Abzug von Rabatten und Skonti), ohne ihn der Zollwert. Lesart: gilt auch für die 150 Euro
    des Unionsrechts (siehe Befunde). -/
def wertFuerGrenze (s : Sendung) : Nat :=
  match s.rechnungspreis with
  | some p => p
  | none => s.zollwert

/-- Die Sendung übersteigt die Wertgrenze nicht (150 Euro „nicht übersteigt“, also `≤`). -/
def unterGrenze (s : Sendung) : Bool := decide (wertFuerGrenze s ≤ wertgrenze)

/-- Der Regelzoll: Zollwert mal Zollsatz, auf Cent gerundet. -/
def regelzoll (s : Sendung) : Nat := rundeProm s.zollwert s.satzPromille

/-- Die Pauschale ist anzuwenden: Sendung unter der Grenze und (Postsendung oder Mehrwertsteuerbefreiung der Einfuhr); Art. 2 der Verordnung (EU) 2026/382 (Wertbegriff: Annahme, siehe Kopf). -/
def pauschaleAnwendbar (s : Sendung) : Bool := unterGrenze s && (s.postsendung || s.mwStBefreitNachSonderregelung)

/-- Der Zoll einer Sendung in Cent, je nach Rechtslage:
    * bis 30. 6. 2026: unter der Grenze nichts, sonst der Regelzoll;
    * 1. 7. 2026 bis 1. 7. 2028: die Pauschale (3 Euro je Ware), wenn sie anwendbar ist, sonst der Regelzoll;
    * danach: der Regelzoll (Annahme). -/
def zoll (r : Rechtslage) (s : Sendung) : Nat :=
  match r with
  | .befreiungBis150 => if unterGrenze s then 0 else regelzoll s
  | .pauschale => if pauschaleAnwendbar s then pauschaleJeWare * s.anzahlWaren else regelzoll s
  | .nachPauschale => regelzoll s

/-! ## Sätze -/

/-- Sendungen über der Grenze tragen in jeder Rechtslage denselben Regelzoll: Die Änderung betrifft nur Sendungen bis 150 Euro. -/
theorem ueber_grenze_unveraendert (r : Rechtslage) (s : Sendung) (h : unterGrenze s = false) : zoll r s = regelzoll s := by
  cases r <;> simp [zoll, pauschaleAnwendbar, h]

/-- Bis 30. Juni 2026 ist jede Sendung bis 150 Euro zollfrei (Befreiung nach Titel II Kapitel V der Verordnung (EG) Nr. 1186/2009, beschrieben im Erwägungsgrund 1 der Verordnung (EU) 2026/382; die Verordnung 1186/2009 selbst ist nicht gelesen). -/
theorem befreiung_unter_grenze (s : Sendung) (h : unterGrenze s = true) : zoll .befreiungBis150 s = 0 := by
  simp [zoll, h]

/-- Ab 1. Juli 2026 ist keine Sendung mit Waren, die die Pauschale trifft, mehr zollfrei: Für eine Sendung unter der Grenze, die eine Postsendung ist oder deren Einfuhr von der
    Mehrwertsteuer befreit ist, und mit mindestens einer Ware ist der Zoll positiv. -/
theorem ab_juli_2026_nie_zollfrei (s : Sendung) (hg : pauschaleAnwendbar s = true) (hw : 1 ≤ s.anzahlWaren) : 0 < zoll .pauschale s := by
  simp only [zoll, hg, ite_true, pauschaleJeWare]
  omega

/-- Die Pauschale ersetzt die Befreiung: Für jede Sendung, auf die die Pauschale anwendbar ist und die mindestens eine Ware enthält, ist der Zoll ab 1. Juli 2026 höher als bis
    30. Juni 2026 (nämlich 0 gegen 3 Euro je Ware). Die Aussage gilt nach Art. 2 der Verordnung (EU) 2026/382 und unter den Annahmen im Kopf. -/
theorem pauschale_ersetzt_befreiung (s : Sendung) (hg : pauschaleAnwendbar s = true) (hw : 1 ≤ s.anzahlWaren) :
    zoll .befreiungBis150 s < zoll .pauschale s := by
  have hu : unterGrenze s = true := by
    simp [pauschaleAnwendbar] at hg
    exact hg.1
  rw [befreiung_unter_grenze s hu]
  exact ab_juli_2026_nie_zollfrei s hg hw

/-- Der Pauschalzoll hängt nicht vom Wert ab: Zwei Sendungen, auf die die Pauschale anwendbar ist, mit gleicher Zahl der Waren zahlen gleich viel, was immer ihr Zollwert,
    Rechnungspreis oder Zollsatz ist. -/
theorem pauschale_unabhaengig_vom_wert (s t : Sendung) (hs : pauschaleAnwendbar s = true) (ht : pauschaleAnwendbar t = true)
    (hn : s.anzahlWaren = t.anzahlWaren) : zoll .pauschale s = zoll .pauschale t := by
  simp [zoll, hs, ht, hn]

/-- Der Regelzoll wächst mit dem Zollwert (bei gleichem Satz) und mit dem Satz (bei gleichem Zollwert). -/
theorem regelzoll_monoton (s t : Sendung) (hw : s.zollwert ≤ t.zollwert) (hp : s.satzPromille = t.satzPromille) :
    regelzoll s ≤ regelzoll t := by
  unfold regelzoll
  rw [hp]
  exact rundeProm_monoton_betrag _ hw

/-! ## Rechtslage im Monat -/

example : rechtslageAm (monat 2026 6) = .befreiungBis150 ∧ rechtslageAm (monat 2026 7) = .pauschale ∧
    rechtslageAm (monat 2026 12) = .pauschale ∧ rechtslageAm (monat 2027 1) = .pauschale ∧
    rechtslageAm (monat 2028 6) = .pauschale ∧ rechtslageAm (monat 2028 7) = .nachPauschale := by decide

/-! ## Beispiele (fiktive Sendungen) -/

/-- Ein T-Shirt aus einem Drittland: Rechnungspreis 5 Euro, Zollwert 5 Euro, Zollsatz 12 Prozent, Postsendung, eine Ware. -/
def tshirt : Sendung :=
  { rechnungspreis := some 500, zollwert := 500, satzPromille := 120, anzahlWaren := 1, postsendung := true,
    mwStBefreitNachSonderregelung := false }

/-- Eine Uhr: Rechnungspreis 149 Euro, Zollwert 149 Euro, Zollsatz 4,5 Prozent, Postsendung, eine Ware. -/
def uhr : Sendung :=
  { rechnungspreis := some 14900, zollwert := 14900, satzPromille := 45, anzahlWaren := 1, postsendung := true,
    mwStBefreitNachSonderregelung := false }

/-- Fünf Euro gegen 149 Euro: bis 30. Juni 2026 beides zollfrei, danach je 3 Euro (eine Ware); der Regelzoll wäre 0,60 Euro bzw. 6,71 Euro (6,705 aufgerundet). -/
theorem fuenf_euro_gegen_149_euro :
    zoll .befreiungBis150 tshirt = 0 ∧ zoll .befreiungBis150 uhr = 0 ∧
    zoll .pauschale tshirt = 300 ∧ zoll .pauschale uhr = 300 ∧
    regelzoll tshirt = 60 ∧ regelzoll uhr = 671 := by
  decide

/-- Genau 150 Euro ist noch unter der Grenze (nicht „übersteigt“), 150,01 Euro nicht: Die zweite Sendung trägt den Regelzoll (4,5 Prozent von 150,01 Euro sind 6,75045, gerundet 6,75 Euro). -/
theorem grenze_150 :
    unterGrenze { uhr with rechnungspreis := some 15000 } = true ∧
    unterGrenze { uhr with rechnungspreis := some 15001 } = false ∧
    zoll .pauschale { uhr with rechnungspreis := some 15001, zollwert := 15001 } = 675 := by
  decide

/-- Die Pauschale trifft nur Postsendungen oder Fernverkäufe mit Sonderregelung: Eine Sendung unter der Grenze, die weder das eine noch das andere ist (etwa im Reisegepäck
    eingeführt, nicht als Postsendung), trägt den Regelzoll (Annahme). -/
theorem keine_pauschale_ohne_post :
    zoll .pauschale { tshirt with postsendung := false } = 60 ∧
    zoll .pauschale { tshirt with postsendung := false, mwStBefreitNachSonderregelung := true } = 300 := by
  decide

/-- Ohne Rechnungspreis zählt der Zollwert für die Grenze (§ 2 Abs 4 ZollR-DG): Rechnungspreis 160 Euro mit Rabatt auf 140 Euro gibt eine Sendung unter der Grenze (die Eingabe ist schon
    der Preis nach Abzug), ohne Preis und mit Zollwert 160 Euro nicht. -/
theorem wert_fuer_grenze_beispiel :
    unterGrenze { uhr with rechnungspreis := some 14000, zollwert := 16000 } = true ∧
    unterGrenze { uhr with rechnungspreis := none, zollwert := 16000 } = false := by
  decide

/-! ## Zoll als Abgabe -/

/-- Der Zoll ist nach § 9 Z 3 FAG 2024 eine ausschließliche Bundesabgabe, der Bund erhebt (Zollamt). Der Typ im Sinn von `Grundlagen.Abgabenarten`. -/
def zollTyp : Typ := ⟨.zoll, .bund, .ausschliesslichBund⟩

/-- Der Typ liegt in der Gruppe der Zölle, nicht in der Gruppe der Steuern vom Umsatz. -/
theorem zollTyp_in_gruppe : Gruppe.zoelle.erlaubt zollTyp = true ∧ Gruppe.umsatzVerkehrVermoegen.erlaubt zollTyp = false := by decide

/-! ## Feststellung der Einfuhrabgabenfreiheit (§ 87 Abs 1 ZollR-DG) -/

/-- Wie die Einfuhrabgabenfreiheit festgestellt wird. -/
inductive Feststellung where
  /-- Z 1: mit gesonderter Entscheidung (§ 185 BAO). -/
  | gesondert
  /-- Z 2: durch die Annahme der Anmeldung. -/
  | durchAnnahme
  deriving DecidableEq, Repr

/-- § 87 Abs 1: gesonderte Entscheidung, wenn Ermittlungen nötig sind, die nicht im Zuge der Abfertigung abgeschlossen werden können (lit a), oder wenn der Antrag nicht in der
    Anmeldung gestellt wird (lit b); sonst durch die Annahme der Anmeldung. Der Antrag selbst ist immer nötig (Satz 1) und wird hier vorausgesetzt. -/
def feststellung (ermittlungenNoetig antragInAnmeldung : Bool) : Feststellung :=
  if ermittlungenNoetig || !antragInAnmeldung then .gesondert else .durchAnnahme

/-- Nur wenn keine Ermittlungen nötig sind und der Antrag in der Anmeldung steht, genügt die Annahme der Anmeldung. -/
theorem annahme_nur_ohne_ermittlung (e a : Bool) : feststellung e a = .durchAnnahme ↔ (e = false ∧ a = true) := by
  cases e <;> cases a <;> decide

/-- Jeder Ausgang kommt vor. -/
example : feststellung true true = .gesondert ∧ feststellung false false = .gesondert ∧ feststellung false true = .durchAnnahme := by decide

/-! ## Abgabenerhöhung (§ 108 Abs 2 ZollR-DG) -/

/-- Grenze: 1 000 Euro in Cent. -/
def grenzeAbgabenerhoehung : Nat := 100000

/-- § 108 Abs 2: Die Befreiung von der Verfolgung durch Entrichtung der Abgabenerhöhung ist möglich, wenn der auf die Waren entfallende Eingangsabgabenbetrag (Cent) nicht mehr als
    1 000 Euro beträgt und die Person schriftlich auf Rechtsbehelf und Erstattungsantrag verzichtet. Nicht geprüft: die zweite Voraussetzung (die Überlassung der Waren war zulässig, Satz 2). -/
def abgabenerhoehungMoeglich (eingangsabgaben : Nat) (schriftlicherVerzicht : Bool) : Bool :=
  decide (eingangsabgaben ≤ grenzeAbgabenerhoehung) && schriftlicherVerzicht

/-- Genau 1 000 Euro: möglich; 1 000,01 Euro: nicht; ohne schriftlichen Verzicht auch bei 100 Euro nicht. -/
theorem abgabenerhoehung_grenze :
    abgabenerhoehungMoeglich 100000 true = true ∧ abgabenerhoehungMoeglich 100001 true = false ∧
    abgabenerhoehungMoeglich 10000 false = false := by
  decide

/-- Über der Grenze ist die Abgabenerhöhung nie möglich, mit welchem Verzicht auch immer. -/
theorem abgabenerhoehung_nie_ueber_grenze (b : Nat) (v : Bool) (h : grenzeAbgabenerhoehung < b) : abgabenerhoehungMoeglich b v = false := by
  have h2 : ¬ b ≤ grenzeAbgabenerhoehung := by omega
  simp [abgabenerhoehungMoeglich, h2]

end AustrianLawLean.Einfuhr.Zoll
