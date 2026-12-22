import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# Spielerschutz in der Spielbank (§ 25 GSpG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026 (`--datum 2028-01-01`: dasselbe Dokument, keine
künftige Fassung kundgemacht). GSpG § 25 (`NOR40250726`).

Zitate:
* **§ 25 Abs 1 GSpG:** „Der Besuch der Spielbank ist nur Personen gestattet, die das achtzehnte
  Lebensjahr vollendet haben.“
* **§ 25 Abs 2 Satz 1 GSpG:** „Die Spielbankleitung kann Personen ohne Angabe von Gründen vom Besuch
  der Spielbank ausschließen.“
* **§ 25 Abs 3 GSpG** (Auszug; die lit a und b und die Z 2 sind durch VfGH, BGBl. I Nr. 3/2023,
  aufgehoben): „Entsteht bei einem Staatsbürger eines Mitgliedstaates der Europäischen Union oder
  eines Staates des Europäischen Wirtschaftsraumes die begründete Annahme, dass Häufigkeit und
  Intensität seiner Teilnahme am Spiel für den Zeitraum, in welchem er mit dieser Intensität und
  Häufigkeit spielt, das Existenzminimum gefährden, hat die Spielbankleitung wie folgt vorzugehen: 1.
  Es sind Auskünfte bei einer unabhängigen Einrichtung einzuholen, die Bonitätsauskünfte erteilt
  (unabhängige Bonitätsauskünfte). […] a) durch besonders geschulte Mitarbeiter mit dem
  Spielteilnehmer ein Beratungsgespräch zu führen, in welchem der Spielteilnehmer auf die Gefahren der
  Spielteilnahme und der möglichen Gefährdung des Existenzminimums hingewiesen wird und sind dem
  Spielteilnehmer Informationen über Beratungseinrichtungen anzubieten. b) Im Anschluss daran ist der
  Spielteilnehmer zu befragen, ob seine Einkommens- und Vermögenssituation derart ist, dass durch seine
  Teilnahme am Spiel sein konkretes Existenzminimum gefährdet ist. c) Wird durch das Beratungsgespräch
  und die Befragung des Spielteilnehmers über eine allfällige Gefährdung seines Existenzminimums die
  begründete Annahme bestätigt, dass die fortgesetzte und nach Häufigkeit und Intensität unveränderte
  Teilnahme am Spiel sein konkretes Existenzminimum gefährden würde, oder verweigert der
  Spielteilnehmer das Beratungsgespräch oder die Auskunft, ob eine Gefährdung seines Existenzminimums
  vorliegt, ist die Spielbankleitung verpflichtet, ihm den Besuch der Spielbank dauernd oder auf eine
  bestimmte Zeit zu untersagen oder die Anzahl der Besuche einzuschränken. Verletzt die
  Spielbankleitung die vorgeschriebenen Pflichten und beeinträchtigt der Spielteilnehmer durch die
  deshalb unveränderte Teilnahme am Spiel sein konkretes Existenzminimum, haftet die Spielbankleitung
  für die dadurch während der unveränderten Teilnahme am Spiel eintretenden Verluste. […] Die Haftung
  ist innerhalb von drei Jahren nach dem jeweiligen Verlust gerichtlich geltend zu machen. Die
  Spielbankleitung haftet nicht, sofern der Spielteilnehmer bei seiner Befragung nicht offensichtlich
  unrichtige oder unvollständige Angaben macht.“
* **§ 25 Abs 4 GSpG:** „Den Spielbankbesuchern ist das Mitführen technischer Hilfsmittel, die geeignet
  sind, sich oder anderen einen Spielvorteil zu verschaffen, nicht gestattet.“
* **§ 25 Abs 5 GSpG:** „Ergeben sich begründete Anhaltspunkte dafür, daß eine Person technische
  Hilfsmittel im Sinne des Abs. 4 mit sich führt, so hat die Spielbankleitung diese vom Besuch der
  Spielbank auszuschließen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "GSpG §25"` (Vwgh, 1 Treffer), 5. Dezember 2026.
* **VwGH 2010/17/0055 (ECLI:AT:VWGH:2011:2010170055.X01):** nur eine Vorlage an den EuGH zur Werbung
  für Spielbanken im Ausland und den dortigen Spielerschutzbestimmungen; keine Aussage zum Modell.
Weitere Rechtssätze zu § 25 Abs 3 (`ris.py judikatur "GSpG §25" --gericht Justiz`, 15 Treffer, die ersten 10
gelesen):
* **OGH RS0111940 (u.a. 1Ob214/98x):** Abs 3 schützt zumindest auch die Vermögensinteressen des einzelnen
  Spielers; deshalb ist die Haftung nach Abs 3 ein zivilrechtlicher Schadenersatzanspruch (Schutzgesetz).
* **OGH RS0117007 (1Ob175/02w):** Dass der Spieler weiter spielt und sich nicht selbst sperren lässt, fällt
  beim Mitverschulden nicht entscheidend ins Gewicht; das Modell kennt kein Mitverschulden.
* **OGH RS0127849 (2Ob186/11h):** Der Kontrahierungszwang schließt das Vorgehen nach Abs 3 nicht aus.
* **OGH RS0125821 (2Ob252/09m):** Der Schutz erstreckt sich über den Wortlaut hinaus auf Unionsbürger;
  `drittstaat_keine_haftung` folgt dagegen dem Wortlaut (EU- und EWR-Bürger sind im Modell erfasst).
Der VfGH hat Teile des Abs 3 aufgehoben (BGBl. I Nr. 3/2023); der Wortlaut ist oben mit den
Auslassungen zitiert. Das Modell setzt nur den verbliebenen Text um.

## Befunde

* **Ab 18, aber nicht automatisch drin (`unter18_nie_zutritt`, `volljaehrig_ohne_ausschluss`):** Wer
  unter 18 ist, darf nie hinein, gleich was sonst vorliegt; wer 18 ist, kann dennoch wegen Abs 2, 4
  oder 5 draußen bleiben. Die Altersgrenze ist eine Untergrenze, kein Anspruch.
* **Falsche Angaben schließen die Haftung aus (`falsche_angaben_keine_haftung`):** Die Haftung der
  Spielbankleitung nach Abs 3 entfällt bei offensichtlich unrichtigen oder unvollständigen Angaben.
  Ohne Staatsbürgerschaft eines EU- oder EWR-Staates gilt Abs 3 nicht (`drittstaat_keine_haftung`):
  nach dem Wortlaut trifft die Pflicht nur die genannten Staatsbürger. Ob das mit dem Unionsrecht
  vereinbar ist, ist nicht untersucht.
* **Klagefrist (`klagefrist_drei_jahre`):** Die Haftung ist innerhalb von drei Jahren nach dem jeweiligen Verlust gerichtlich
  geltend zu machen, gerechnet in Kalendertagen; jeder Verlust hat seine eigene Frist. Nach einer behaupteten Hemmung oder
  Unterbrechung ist sie nicht abgelaufen, sondern `offen`.
* **Verluste vor dem 20. Juli 2010 (`klagefrist_uebergang_2010`):** Die drei Jahre brachte erst BGBl. I Nr. 54/2010 (`NOR40119838`, in
  Kraft am Tag nach der Kundmachung, § 60 Abs 22 GSpG, `NOR40279918`; so auch VfGH G 113/2023 vom 27. 2. 2023). Vom 1. Jänner 2009 bis zum
  19. Juli 2010 stand dort: „Die Haftung ist innerhalb von sechs Monaten nach dem jeweiligen Verlust gerichtlich geltend zu machen.“
  (BGBl. I Nr. 126/2008, § 60 Abs 20; `NOR40101228`, `NOR40118587`). Eine Übergangsregel zur Frist enthält § 60 nicht. **Folgerung:**
  Waren die sechs Monate vor dem 20. Juli 2010 abgelaufen, bleibt es dabei: `nein`. Liefen sie noch, ist nach den sechs Monaten und vor
  dem Ende der drei Jahre `offen`, ob die längere Frist gilt.
* **Verluste vor dem 1. Jänner 2009:** immer `offen`. Der VfGH hat die Frist von sechs Monaten in der Fassung BGBl. I Nr. 105/2005
  (`NOR40068713`) aufgehoben und ausgesprochen, dass sie auf die am 25. September 2008 anhängigen Verfahren nicht mehr anzuwenden ist
  (G 162/07 vom 25. 9. 2008, `JFT_09919075_07G00162_00`; BGBl. I Nr. 141/2008). Ohne den Satz gilt nach diesem Erkenntnis § 1489 ABGB.
  In der Fassung 2009 kam die Frist von sechs Monaten wieder ins Gesetz; eine Aufhebung dieser Fassung vermerkt das RIS nicht.

**Annahmen:** Die Wertungen (begründete Annahme der Gefährdung, offensichtlich unrichtige Angaben,
begründete Anhaltspunkte) sind Parameter. Fällt das Ende der Klagefrist auf einen Samstag, Sonntag oder Feiertag, genügt der nächste
Werktag, am Karfreitag ist das `offen`: Folgerung aus der Regel für materielle Fristen (`Grundlagen.MaterielleFrist`; § 903 Satz 3 ABGB, Art 5
EuFrÜb), eine Entscheidung zu dieser Frist fand sich nicht. Nicht modelliert ist, ob die Klage gehörig fortgesetzt wurde (§ 1497 ABGB).
Lesart zum letzten Satz des Abs 3 („Die Spielbankleitung haftet nicht, sofern der Spielteilnehmer bei seiner
Befragung nicht offensichtlich unrichtige oder unvollständige Angaben macht“): Das Modell liest ihn so, dass
offensichtlich unrichtige oder unvollständige Angaben die Haftung ausschließen (`haftet … true = false`).
Wörtlich steht dort „haftet nicht, sofern … nicht offensichtlich unrichtig“, was sich auch umgekehrt lesen
ließe. Entschieden ist die Frage nicht (Issue 76, offen): Die Fassungen im RIS zeigen, dass der Satz bis
2008 ohne das Wort „nicht“ lautete (BGBl. I Nr. 71/2003: „Macht der Spielteilnehmer bei seiner Befragung
unrichtige oder unvollständige Angaben, haftet die Spielbankleitung nicht für einen Schaden des
Spielteilnehmers.“; in der RIS-Fassung vom 1. 1. 2006: „haftet nicht, sofern der Spielteilnehmer bei
seiner Befragung unrichtige oder unvollständige Angaben macht oder wenn ihr bei der Erfüllung ihrer
Pflichten nur leichte Fahrlässigkeit vorwerfbar ist“). Das Wort „nicht offensichtlich“ kam mit der Novelle BGBl. I Nr. 126/2008
hinein, und zwar durch einen Abänderungsantrag im Nationalrat (Stenographisches Protokoll XXIII. GP,
68. Sitzung, S 146 f); dessen Begründung (S 149) sagt zu Abs 3 nur: „Es sollen jedoch die Bestimmungen
für den Rechtsanwender klarer und übersichtlicher gefasst werden.“ Das stützt die Lesart des Modells nur
als Rechtsentwicklung (keine Quelle sagt, dass die Regel umgekehrt werden sollte), entscheidet sie aber
nicht. Der OGH zitiert den Satz in 5 Ob 33/23y (5. 2. 2024) nur im Gesetzestext und legt ihn nicht aus; der
VfGH hat in G 259/2022 (14. 12. 2022) die Wortfolge „oder wenn ihr bei der Erfüllung ihrer Pflichten nur
leichte Fahrlässigkeit vorwerfbar ist“ aufgehoben, den Satz im Übrigen nicht.
Issue 76, teilweise (Abgefragt am 10. 12. 2026: RIS Justiz, Vfgh, Vwgh, Bvwg, Suchwort „Spielbankleitung“, dazu die
Entscheidungstexte 1 Ob 77/24s, 2 Ob 186/11h, 6 Ob 118/12i, 5 Ob 33/23y ohne Auslegung des Satzes): Der VfGH gibt in
G 259/2022 (RIS-Dokument JFT_20221214_22G00259_00) im Abschnitt über die Äußerung der Bundesregierung deren
Darstellung der Rechtslage wieder: „Mit der Änderung durch BGBl I Nr 126/2008 wurde der Bestimmung des §25 Abs3 GSpG
im Wesentlichen eine übersichtlichere Struktur gegeben.“ Das ist eine Parteiäußerung, keine Entscheidung des VfGH,
und sie sagt nichts zum Wort „nicht“; sie passt zur Lesart des Modells als Neufassung ohne Inhaltsänderung, entscheidet
aber nichts. Derselbe Text zitiert die Fassung BGBl. I Nr. 71/2003 („Macht der Spielteilnehmer bei seiner Befragung
unrichtige oder unvollständige Angaben, haftet die Spielbankleitung nicht für einen Schaden des Spielteilnehmers.“).
Eine Entscheidung, die den heutigen Satz auslegt, wurde nicht gefunden.

## Nicht modelliert

* Abs 2 Satz 2 („Die Spielbankleitung hat ihre Mitarbeiter in Zusammenarbeit mit zumindest einer
  Spielerschutzeinrichtung im Umgang mit Spielsucht zu schulen.“, im Zitat oben nicht enthalten), das
  Mitverschulden des Spielers (RS0117007), die Haftungshöhe, der Kontrahierungszwang (RS0127849).
* Weitere Pflichten der Spielbank (§§ 21 ff, Zutrittsregister, Identitätsfeststellung, Spielbanken-
  abgabe), die Einholung der Bonitätsauskunft nach Abs 3 Z 1 als Verfahrensschritt, das Existenzminimum
  nach der Exekutionsordnung (allgemeiner monatlicher Grundbetrag), die Höhe des Verlustes.
* Spielerschutz bei Landesausspielungen (§ 5 Abs 3 bis 5, Zutrittssystem), bei Video-Lotterien und
  elektronischen Lotterien (§§ 12a ff), Werbung (§ 56), Spielersperren.
* Die Aufhebung durch den VfGH im Einzelnen (Gründe, Fristen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 25 GSpG (Abs 1 bis 5) | `unter18_nie_zutritt`, `falsche_angaben_keine_haftung`, `drittstaat_keine_haftung`, `klagefrist_drei_jahre`

namespace AustrianLawLean.GSpG.Spielbank

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist inFristMitHemmung)

/-- Der Besucher einer Spielbank. -/
structure Besucher where
  /-- Alter in vollendeten Lebensjahren. -/
  alter : Nat
  /-- § 25 Abs 2: Die Spielbankleitung hat die Person ausgeschlossen (ohne Angabe von Gründen). -/
  ausgeschlossen : Bool := false
  /-- § 25 Abs 4: Die Person führt technische Hilfsmittel für einen Spielvorteil mit. -/
  fuehrtHilfsmittel : Bool := false
  /-- § 25 Abs 5: begründete Anhaltspunkte, dass die Person solche Hilfsmittel mit sich führt. -/
  anhaltspunktHilfsmittel : Bool := false
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung des Zutritts nach § 25 Abs 1, 2, 4 und 5. -/
inductive Zutritt where
  /-- § 25 Abs 1: unter 18, der Besuch ist nicht gestattet. -/
  | verwehrtMinderjaehrig
  /-- § 25 Abs 5: Die Spielbankleitung hat die Person auszuschließen. -/
  | muessenAusschliessenHilfsmittel
  /-- § 25 Abs 4: Das Mitführen der Hilfsmittel ist nicht gestattet. -/
  | hilfsmittelVerboten
  /-- § 25 Abs 2: durch die Spielbankleitung ausgeschlossen. -/
  | ausgeschlossenDurchLeitung
  /-- Weder Abs 1, 2, 4 noch 5 stehen dem Besuch entgegen (nicht: der Besuch ist „erlaubt“;
      andere Regeln des Gesetzes, etwa Abs 3, sind nicht geprüft). -/
  | keinHindernisNachAbs1Bis5
  deriving DecidableEq, Repr

/-- § 25 Abs 1, 2, 4 und 5: Zutritt zur Spielbank. Reihenfolge: Alter, Anhaltspunkte, Mitführen,
    Ausschluss durch die Leitung. -/
def zutritt (b : Besucher) : Zutritt :=
  if b.alter < 18 then .verwehrtMinderjaehrig
  else if b.anhaltspunktHilfsmittel then .muessenAusschliessenHilfsmittel
  else if b.fuehrtHilfsmittel then .hilfsmittelVerboten
  else if b.ausgeschlossen then .ausgeschlossenDurchLeitung
  else .keinHindernisNachAbs1Bis5

/-- Angaben zu § 25 Abs 3. -/
structure Gefaehrdung where
  /-- Staatsbürgerschaft eines Mitgliedstaates der EU oder eines EWR-Staates. -/
  euEwrStaatsbuerger : Bool
  /-- Begründete Annahme, dass Häufigkeit und Intensität des Spiels das Existenzminimum gefährden. -/
  begruendeteAnnahme : Bool
  /-- Beratungsgespräch und Befragung bestätigen die Annahme, oder der Spielteilnehmer verweigert
      Gespräch oder Auskunft (Abs 3 lit c). -/
  bestaetigtOderVerweigert : Bool
  deriving DecidableEq, Repr

/-- § 25 Abs 3 lit c: Die Spielbankleitung muss den Besuch untersagen oder einschränken. -/
def mussUntersagen (g : Gefaehrdung) : Bool :=
  g.euEwrStaatsbuerger && g.begruendeteAnnahme && g.bestaetigtOderVerweigert

/-- § 25 Abs 3 lit c, Sätze 2 und 6: Haftung der Spielbankleitung für Verluste. Voraussetzungen: Abs 3
    gilt, die Leitung hat Pflichten verletzt, der Spielteilnehmer hat durch die unveränderte Teilnahme
    sein Existenzminimum beeinträchtigt, und er hat bei der Befragung nicht offensichtlich unrichtige
    oder unvollständige Angaben gemacht. -/
def haftet (g : Gefaehrdung) (pflichtVerletzt beeintraechtigt offensichtlichUnrichtig : Bool) : Bool :=
  g.euEwrStaatsbuerger && g.begruendeteAnnahme && pflichtVerletzt && beeintraechtigt
    && !offensichtlichUnrichtig

/-- War die frühere Frist von sechs Monaten (Verluste vom 1. Jänner 2009 bis zum 19. Juli 2010) schon abgelaufen, als am 20. Juli 2010 die
    drei Jahre in Kraft traten? Das ist so, wenn eine Klage an diesem Tag verspätet gewesen wäre. -/
def sechsMonateFeststehendAbgelaufen (k : Fristkalender) (verlust : Datum) : Bool :=
  inFrist k (Datum.plusMonate verlust 6) ⟨2010, 7, 20⟩ = .nein

/-- § 25 Abs 3: Die Haftung ist innerhalb von drei Jahren nach dem jeweiligen Verlust gerichtlich
    geltend zu machen. Ist die Klage am Tag `klage` für den Verlust vom Tag `verlust` rechtzeitig? Die drei Jahre gelten für Verluste ab dem
    20. Juli 2010. Für Verluste vom 1. Jänner 2009 an galten sechs Monate: Waren sie am 20. Juli 2010 abgelaufen, bleibt es dabei
    (Folgerung), sonst ist das Ergebnis `offen`, wo die beiden Fristen verschieden ausgehen. Für Verluste davor ist es `offen` (siehe Kopf).
    `hemmungBehauptet`: Eine Hemmung oder Unterbrechung ist behauptet; dann ist eine abgelaufene Frist `offen`. -/
def klagefristGewahrt (k : Fristkalender) (verlust klage : Datum) (hemmungBehauptet : Bool) : Wertung :=
  let sechsMonate := inFristMitHemmung k (Datum.plusMonate verlust 6) klage hemmungBehauptet
  let dreiJahre := inFristMitHemmung k (Datum.plusJahre verlust 3) klage hemmungBehauptet
  if Datum.lt verlust ⟨2009, 1, 1⟩ then .offen
  else if Datum.lt verlust ⟨2010, 7, 20⟩ then
    if sechsMonateFeststehendAbgelaufen k verlust then sechsMonate
    else if sechsMonate = dreiJahre then dreiJahre
    else .offen
  else dreiJahre

/-- Beispiele für jeden Ausgang von `zutritt`. -/
theorem zutritt_beispiele :
    zutritt { alter := 17 } = .verwehrtMinderjaehrig ∧
    zutritt { alter := 30, anhaltspunktHilfsmittel := true } = .muessenAusschliessenHilfsmittel ∧
    zutritt { alter := 30, fuehrtHilfsmittel := true } = .hilfsmittelVerboten ∧
    zutritt { alter := 30, ausgeschlossen := true } = .ausgeschlossenDurchLeitung ∧
    zutritt { alter := 18 } = .keinHindernisNachAbs1Bis5 := by
  decide

/-- Befund: Wer unter 18 ist, kommt nie hinein, was sonst auch vorliegt. -/
theorem unter18_nie_zutritt (b : Besucher) (h : b.alter < 18) :
    zutritt b = .verwehrtMinderjaehrig := by
  simp [zutritt, h]

/-- Befund: Die Volljährigkeit allein genügt nicht: Gibt es keinen Ausschluss und keine Hilfsmittel,
    ist ein Volljähriger nicht verwehrt; mit Ausschluss oder Hilfsmitteln schon. -/
theorem volljaehrig_ohne_ausschluss (b : Besucher) (h : 18 ≤ b.alter)
    (h1 : b.ausgeschlossen = false) (h2 : b.fuehrtHilfsmittel = false)
    (h3 : b.anhaltspunktHilfsmittel = false) : zutritt b = .keinHindernisNachAbs1Bis5 := by
  have : ¬ b.alter < 18 := by omega
  simp [zutritt, this, h1, h2, h3]

/-- Befund: Offensichtlich unrichtige oder unvollständige Angaben des Spielteilnehmers schließen die
    Haftung aus. -/
theorem falsche_angaben_keine_haftung (g : Gefaehrdung) (p b : Bool) :
    haftet g p b true = false := by
  simp [haftet]

/-- Befund: Abs 3 gilt nur für Staatsbürger der EU und des EWR; andere haben nach dem Wortlaut weder
    die Schutzpflicht noch die Haftung. -/
theorem drittstaat_keine_haftung (g : Gefaehrdung) (h : g.euEwrStaatsbuerger = false)
    (p b u : Bool) : haftet g p b u = false ∧ mussUntersagen g = false := by
  simp [haftet, mussUntersagen, h]

/-- Beispiel (Nicht-Leerheit): Eine EU-Bürgerin, deren Existenzminimum gefährdet ist, verweigert die
    Auskunft; die Spielbank muss den Besuch untersagen. Hat sie den Besuch trotz Pflichtverletzung
    weiter ermöglicht und die Spielerin ehrlich geantwortet, haftet sie. -/
theorem haftung_beispiel :
    mussUntersagen { euEwrStaatsbuerger := true, begruendeteAnnahme := true,
                     bestaetigtOderVerweigert := true } = true ∧
    haftet { euEwrStaatsbuerger := true, begruendeteAnnahme := true, bestaetigtOderVerweigert := true }
      true true false = true ∧
    mussUntersagen { euEwrStaatsbuerger := true, begruendeteAnnahme := true,
                     bestaetigtOderVerweigert := false } = false := by
  decide

/-- Grenzfall zur Lesart des letzten Satzes von Abs 3 (Issue 76): Bei sonst gleichen Voraussetzungen haftet die
    Spielbankleitung, wenn die Angaben des Spielteilnehmers nicht offensichtlich unrichtig waren, und
    haftet nicht, wenn sie offensichtlich unrichtig waren (Lesart des Modells). -/
theorem haftung_angaben_grenze :
    haftet { euEwrStaatsbuerger := true, begruendeteAnnahme := true, bestaetigtOderVerweigert := true }
      true true false = true ∧
    haftet { euEwrStaatsbuerger := true, begruendeteAnnahme := true, bestaetigtOderVerweigert := true }
      true true true = false := by
  decide

/-- Befund (§ 25 Abs 3): Verlust am 10. Juni 2024: Die Klage am Donnerstag, 10. Juni 2027, wahrt die Frist, am 11. nicht, mit behaupteter
    Hemmung `offen`. Verlust am 14. Juli 2026, Ende am Samstag, 14. Juli 2029: am Montag, 16. Juli, gewahrt, am 17. nicht. -/
theorem klagefrist_drei_jahre :
    klagefristGewahrt (argKalender .offen) ⟨2024, 6, 10⟩ ⟨2027, 6, 10⟩ false = .ja ∧
    klagefristGewahrt (argKalender .offen) ⟨2024, 6, 10⟩ ⟨2027, 6, 11⟩ false = .nein ∧
    klagefristGewahrt (argKalender .offen) ⟨2024, 6, 10⟩ ⟨2027, 6, 11⟩ true = .offen ∧
    klagefristGewahrt (argKalender .offen) ⟨2026, 7, 14⟩ ⟨2029, 7, 16⟩ false = .ja ∧
    klagefristGewahrt (argKalender .offen) ⟨2026, 7, 14⟩ ⟨2029, 7, 17⟩ false = .nein := by
  decide +kernel

/-- Befund (Übergang, Folgerung): Verlust am 31. Dezember 2008: `offen`. Verlust am 1. Jänner 2009: Die sechs Monate enden am 1. Juli 2009, die
    Klage an diesem Tag wahrt die Frist, am 2. nicht mehr, mit behaupteter Hemmung `offen`. Verlust am 19. Jänner 2010, Ende am Montag,
    19. Juli 2010: Die Klage am 20. Juli ist verspätet. Verlust am 20. Jänner 2010: Am 20. Juli 2010 lief die Frist noch; die Klage am 21. ist
    `offen`, nach den drei Jahren (Montag, 21. Jänner 2013) verspätet. Verlust am 19. Juli 2010: die Klage am 20. Jänner 2011 ist `offen`,
    nach einem Verlust am 20. Juli 2010 ist sie auch am 21. Jänner 2011 rechtzeitig; Ende am Samstag, 20. Juli 2013, also am Montag, 22. -/
theorem klagefrist_uebergang_2010 :
    klagefristGewahrt (argKalender .offen) ⟨2008, 12, 31⟩ ⟨2009, 2, 2⟩ false = .offen ∧
    klagefristGewahrt (argKalender .offen) ⟨2009, 1, 1⟩ ⟨2009, 7, 1⟩ false = .ja ∧
    klagefristGewahrt (argKalender .offen) ⟨2009, 1, 1⟩ ⟨2009, 7, 2⟩ false = .nein ∧
    klagefristGewahrt (argKalender .offen) ⟨2009, 1, 1⟩ ⟨2009, 7, 2⟩ true = .offen ∧
    klagefristGewahrt (argKalender .offen) ⟨2009, 1, 1⟩ ⟨2012, 1, 2⟩ false = .nein ∧
    klagefristGewahrt (argKalender .offen) ⟨2010, 1, 19⟩ ⟨2010, 7, 19⟩ false = .ja ∧
    klagefristGewahrt (argKalender .offen) ⟨2010, 1, 19⟩ ⟨2010, 7, 20⟩ false = .nein ∧
    klagefristGewahrt (argKalender .offen) ⟨2010, 1, 20⟩ ⟨2010, 7, 20⟩ false = .ja ∧
    klagefristGewahrt (argKalender .offen) ⟨2010, 1, 20⟩ ⟨2010, 7, 21⟩ false = .offen ∧
    klagefristGewahrt (argKalender .offen) ⟨2010, 1, 20⟩ ⟨2013, 1, 21⟩ false = .offen ∧
    klagefristGewahrt (argKalender .offen) ⟨2010, 1, 20⟩ ⟨2013, 1, 22⟩ false = .nein ∧
    klagefristGewahrt (argKalender .offen) ⟨2010, 7, 19⟩ ⟨2011, 1, 20⟩ false = .offen ∧
    klagefristGewahrt (argKalender .offen) ⟨2010, 7, 20⟩ ⟨2011, 1, 21⟩ false = .ja ∧
    klagefristGewahrt (argKalender .offen) ⟨2010, 7, 20⟩ ⟨2013, 7, 22⟩ false = .ja ∧
    klagefristGewahrt (argKalender .offen) ⟨2010, 7, 20⟩ ⟨2013, 7, 23⟩ false = .nein := by
  decide +kernel

end AustrianLawLean.GSpG.Spielbank
