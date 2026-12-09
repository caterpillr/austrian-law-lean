import AustrianLawLean.GelverkG.Konzession

/-!
# Gelegenheitsverkehr: Ausübung, Fahrzeuge, Mietfahrzeuge, Grenzverkehr, Assistenzhunde (§§ 10, 10a, 11, 13 Abs 3a GelverkG 1996)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Gelegenheitsverkehrs-Gesetz 1996 (GelverkG) § 10 (`NOR40216005`), § 10a (`NOR40270589`, ab 25. Juli 2025),
§ 11 (`NOR40229010`), § 13 (`NOR40229013`). Eine Abfrage mit Datum 1. Jänner 2027 und 1. Jänner 2030 liefert dieselben Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht.

Zitate:
* **§ 10 Abs 1 GelverkG:** „Die Fahrten des Ausflugswagen-(Stadtrundfahrten-)Gewerbes müssen zum Ausgangspunkt zurückführen; Fahrgäste dürfen nur für die gesamte Fahrtstrecke aufgenommen werden.“
* **§ 10 Abs 2 GelverkG:** „Gewerbetreibende, die zur Ausübung des Mietwagen-Gewerbes (§ 3 Abs. 1 Z 2) berechtigt sind, dürfen Plätze weder einzeln noch in Gruppen vergeben, es sei denn, daß sie die
  Berechtigung zur gewerbsmäßigen Veranstaltung von Gesellschaftsfahrten nach den für Reisebüros geltenden Vorschriften (§ 126 GewO 1994) besitzen.“
* **§ 10 Abs 5 GelverkG:** „Kraftfahrzeuge müssen während ihrer Verwendung zur Ausübung des Gästewagen-Gewerbes außen mit einer Bezeichnung versehen sein, die zumindest den Namen des
  Gewerbetreibenden (§ 63 GewO 1994), die Art des Betriebes im Sinne des § 3 Abs. 1 Z 4 (zB Hotel, Heilanstalt, Erholungsheim) und den Standort dieses Betriebes in vollständig sichtbarer,
  dauernd gut lesbarer und unverwischbarer Schrift enthält.“
* **§ 10 Abs 6 GelverkG:** „Die zur gewerbsmäßigen Beförderung von Personen verwendeten Kraftfahrzeuge müssen im Zulassungsschein bzw. in der Zulassungsbescheinigung die der Gewerbeart entsprechende
  Verwendungsbestimmung gemäß Anlage 4 der Zulassungsstellenverordnung – ZustV, BGBl. II Nr. 464/1998 in der jeweils geltenden Fassung, eingetragen haben. Die Zulassung des Fahrzeuges hat am
  dauernden Standort gem. § 40 Abs. 1 KFG zu erfolgen.“
* **§ 10a GelverkG:** „Der Unternehmer hat die amtlichen Kennzeichen der Mietfahrzeuge der Fahrzeugklassen M2 und M3, sowie die Anhänger der Klassen O1, O2, O3 und O4, über die das Unternehmen verfügt,
  unverzüglich nach Beginn und Ende der Miete an die konzessionserteilende Behörde zu melden.“
* **§ 11 Abs 1 GelverkG:** „Die gewerbsmäßige Beförderung von Personen mit Kraftfahrzeugen von Orten, die außerhalb des Bundesgebietes liegen, in das Bundesgebiet oder durch das Bundesgebiet hindurch, oder von
  innerhalb des Bundesgebietes liegenden Orten in das Ausland, ist außer den nach §§ 2 und 7 berechtigten Personen auch Unternehmern gestattet, die nach den im Staat des Standortes ihres Unternehmens
  geltenden gesetzlichen Vorschriften zur Beförderung von Personen befugt sind und Inhaber einer 1. Gemeinschaftslizenz gemäß der Verordnung (EG) Nr. 1073/09 oder 2. Genehmigung der Bundesministerin/des
  Bundesministers für Klimaschutz, Umwelt, Energie, Mobilität, Innovation und Technologie für den Verkehr nach, durch oder aus Österreich oder 3. […] oder 4. auf Grund zwischenstaatlicher Vereinbarungen
  gemäß § 12 vergebenen Genehmigung der Bundesministerin/des Bundesministers für Klimaschutz, Umwelt, Energie, Mobilität, Innovation und Technologie oder 5. […] sind oder eine genehmigungsfreie
  Gelegenheitsfahrt gemäß einer in Z 4 und 5 genannten Rechtsvorschrift […] durchführen.“
* **§ 11 Abs 2 GelverkG:** „Eine Genehmigung nach Abs. 1 Z 2 wird für Einzelfahrten oder auf Zeit erteilt. Die Genehmigung ist zu versagen, wenn (insbesondere auch im Hinblick auf die im Bundesgebiet
  bereits bestehenden Verkehrseinrichtungen) ein Bedürfnis für die beantragte Personenbeförderung nicht besteht oder der Genehmigungswerber bereits wegen eines schweren Verstoßes oder wiederholter
  geringfügiger Verstöße gegen die Vorschriften dieses Gesetzes oder des Kraftfahrliniengesetzes, BGBl. I Nr. 203/1999 rechtskräftig bestraft wurde.“
* **§ 11 Abs 5 GelverkG** (Schluss): „[…] die Aufnahme neuer Fahrgäste durch ausländische Unternehmen im Bundesgebiet bedarf aber jedenfalls der in Abs. 1 Z 2 vorgeschriebenen Genehmigung.“
* **§ 13 Abs 3a GelverkG:** „Unbeschadet der aufgrund von Abs. 2 und 3 erlassenen Verordnungen besteht für Hunde Beförderungspflicht, wenn die zu befördernde Person auf die Begleitung eines
  Assistenzhundes gemäß § 39a Bundesbehindertengesetz angewiesen ist. Für diese Tiere besteht keine Maulkorb- und Leinenpflicht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "GelVerkG 1996 §10" --gericht Vwgh --text` (1 Treffer, Ra 2023/09/0023: betrifft die Betriebsstätte nach den COVID-19-Maßnahmen, nicht den modellierten Inhalt) und
`ris.py judikatur "GelVerkG 1996 §11" --gericht Vwgh --text` (2 Treffer). Zu § 11 sagt **VwGH Ra 2020/03/0074** (ECLI:AT:VWGH:2020:RA2020030074.L01): „Beim "Protokoll der Minister der Republik Österreich
und der Republik Ungarn vom 12.05.1998" handelt es sich, ausgehend vom verfassungsrechtlichen Rechtstypenzwang - schon mangels Kundmachung - um keine für die VwG oder den VwGH verbindliche Rechtsnorm
[…].“ Das Modell hat daher bei den Titeln des Abs 1 nur solche, die das Gesetz nennt; ein nicht kundgemachtes Abkommen ist kein Titel. Zu § 10 Abs 1, 2, 5 und 6, § 10a und § 13 Abs 3a wurde keine
Rechtsprechung gefunden.

## Annahmen (Lesart)

* **Gästewagen-Kennzeichnung (Abs 5):** Das Modell verlangt alle vier Merkmale (Name, Art des Betriebs, Standort, vollständig sichtbare, lesbare und unverwischbare Schrift); was als
  „vollständig sichtbar“ gilt, ist eine Wertung des Aufrufers.
* **Fahrgastaufnahme nach Abs 5:** Die Anordnung der Bundesministerin oder des Bundesministers, die die Genehmigung entbehrlich macht, ist ein Parameter; das Modell kennt weder Inhalt noch Gegenseitigkeit.
* **Verweis in § 11 Abs 2 Satz 3:** „Eine Genehmigung ist jedoch nicht erforderlich, wenn eine anderslautende Anordnung nach Abs. 4 ergangen ist.“ Die Ermächtigung zur Anordnung, dass die Genehmigung entbehrlich ist, steht in Abs 5; Abs 4 betrifft die Ermächtigung nachgeordneter
  Behörden zur Ausgabe der Genehmigung. Das Modell folgt Abs 5 (Parameter `anordnungNachAbs5`); der Verweis „Abs. 4“ im Wortlaut ist vermutlich ein Verweisfehler: **Lesart**.
* **Fahrzeugklassen:** Die Klassen M1 bis M3, N1 bis N3 und O1 bis O4 sind die Klassen der Fahrzeugkategorien; ihre Definition steht nicht im GelverkG und wird nicht geprüft.

## Befunde

* **Mietfahrzeuge: nur M2, M3 und Anhänger (`meldepflichtig_nur_grosse_klassen`):** Die Meldung der Kennzeichen von Mietfahrzeugen gilt nur für Busse der Klassen M2 und M3 und für Anhänger der Klassen O1 bis O4,
  nicht für Personenkraftwagen (M1) und Lastwagen (N1 bis N3).
* **Mietwagen mit Omnibussen: Platzvergabe nur mit Reisebüro-Berechtigung (`platzvergabe_nur_mit_reisebuero`):** Das Mietwagen-Gewerbe darf Plätze weder einzeln noch in Gruppen vergeben, außer mit der Berechtigung
  eines Reisebüros; die Berechtigung hilft nur dort, wo Plätze vergeben werden.
* **Assistenzhund: Beförderungspflicht ohne Maulkorb (`assistenzhund_immer_befoerdern`, Definitionssatz, ausgewiesen):** Für Hunde, auf deren Begleitung die Person als Assistenzhund angewiesen ist, besteht nach § 13 Abs 3a Beförderungspflicht
  ohne Maulkorb- und Leinenpflicht, „unbeschadet der aufgrund von Abs. 2 und 3 erlassenen Verordnungen“. Das Wort „unbeschadet“ lässt die Verordnungen (hier die Wiener LBO, siehe `GelverkG.Betriebsordnung`) bestehen; ob sie Ausschließungsgründe
  gegen die Beförderungspflicht durchsetzen können (etwa Sicherheitsbedenken), sagt Abs 3a nicht: Das Modell sagt „besteht“ nur für die Frage des Maulkorbs und der Leine, nicht für jeden Fall.
* **Ausländische Unternehmer (`grenzverkehr_beispiele`, `kabotage_braucht_genehmigung`):** Ausländische Unternehmer dürfen grenzüberschreitend fahren, wenn sie im Heimatstaat befugt sind und einen der genannten Titel haben;
  neue Fahrgäste im Bundesgebiet dürfen sie auch bei einer Anordnung nach Abs 5 nur mit Genehmigung aufnehmen.

## Nicht modelliert

* Die Einzelheiten der Titel (Gemeinschaftslizenz § 11a, Genehmigung auf Zeit, Abs 3 Mitführen, Abs 4 Ermächtigung nachgeordneter Behörden), die zwischenstaatlichen Vereinbarungen (§ 12), die Betriebsstätten nach § 10 Abs 7 und die Verwendungsbestimmungen der ZustV im Einzelnen.
* Die Rückkehr zum Ausgangspunkt und die Aufnahme „für die gesamte Fahrtstrecke“ im Einzelnen (Abs 1: Parameter), die Gruppe als Begriff (Abs 2), Fahrzeuge des Gästewagen-Gewerbes in Zeiten ohne Fahrgäste.
* Die Strafen: siehe `GelverkG.Strafen`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.GelverkG.Ausuebung

open AustrianLawLean.GelverkG.Konzession

/-! ## Ausflugswagen und Mietwagen mit Omnibussen (§ 10 Abs 1 und 2) -/

/-- Ergebnis einer Prüfung der Ausübungsvorschrift. -/
inductive Zulaessigkeit where
  /-- Die Vorschrift ist eingehalten. -/
  | zulaessig
  /-- Ein Verstoß gegen § 10 (Verwaltungsübertretung nach § 15 Abs 1 Z 2). -/
  | unzulaessig
  deriving DecidableEq, Repr

/-- § 10 Abs 1 GelverkG: Eine Fahrt des Ausflugswagen-(Stadtrundfahrten-)Gewerbes führt zum Ausgangspunkt zurück, und die Fahrgäste werden nur für die gesamte Fahrtstrecke aufgenommen. -/
def pruefeAusflugsfahrt (fuehrtZumAusgangspunktZurueck nurGesamtstrecke : Bool) : Zulaessigkeit :=
  if fuehrtZumAusgangspunktZurueck && nurGesamtstrecke then .zulaessig else .unzulaessig

/-- § 10 Abs 2 GelverkG: Das Mietwagen-Gewerbe darf Plätze weder einzeln noch in Gruppen vergeben, es sei denn, es besitzt die Reisebüro-Berechtigung nach § 126 GewO 1994. -/
def pruefePlatzvergabe (vergibtEinzelnOderInGruppen reisebueroBerechtigung : Bool) : Zulaessigkeit :=
  if vergibtEinzelnOderInGruppen && !reisebueroBerechtigung then .unzulaessig else .zulaessig

/-- Befund: Die Reisebüro-Berechtigung macht die Platzvergabe zulässig; wer keine Plätze vergibt, braucht sie nicht. -/
theorem platzvergabe_nur_mit_reisebuero :
    pruefePlatzvergabe true false = .unzulaessig ∧ pruefePlatzvergabe true true = .zulaessig ∧
    pruefePlatzvergabe false false = .zulaessig ∧ pruefePlatzvergabe false true = .zulaessig := by
  decide

/-- Beispiele zu § 10 Abs 1: Eine Rundfahrt ohne Rückkehr oder mit Zustieg auf halber Strecke ist unzulässig. -/
theorem ausflugsfahrt_beispiele :
    pruefeAusflugsfahrt true true = .zulaessig ∧ pruefeAusflugsfahrt false true = .unzulaessig ∧
    pruefeAusflugsfahrt true false = .unzulaessig := by
  decide

/-! ## Kennzeichnung und Zulassung (§ 10 Abs 5 und 6) -/

/-- Die Außenbezeichnung eines Gästewagens. -/
structure Bezeichnung where
  /-- Name des Gewerbetreibenden. -/
  name : Bool
  /-- Art des Betriebes (Hotel, Heilanstalt, Erholungsheim). -/
  artDesBetriebs : Bool
  /-- Standort des Betriebes. -/
  standort : Bool
  /-- Schrift vollständig sichtbar, dauernd gut lesbar und unverwischbar. -/
  schriftSichtbarUndDauerhaft : Bool
  deriving DecidableEq, Repr

/-- § 10 Abs 5 GelverkG: Die Bezeichnung entspricht, wenn alle vier Merkmale vorliegen. -/
def Bezeichnung.entspricht (b : Bezeichnung) : Zulaessigkeit :=
  if b.name && b.artDesBetriebs && b.standort && b.schriftSichtbarUndDauerhaft then .zulaessig else .unzulaessig

/-- § 10 Abs 6 GelverkG: Verwendungsbestimmung der Gewerbeart im Zulassungsschein und Zulassung am dauernden Standort. -/
def pruefeZulassung (verwendungsbestimmungEingetragen zugelassenAmDauerndenStandort : Bool) : Zulaessigkeit :=
  if verwendungsbestimmungEingetragen && zugelassenAmDauerndenStandort then .zulaessig else .unzulaessig

/-- Beispiele: Ein Hotelbus ohne Standort auf der Außenbezeichnung entspricht nicht; ein Fahrzeug ohne Verwendungsbestimmung darf nicht verwendet werden. -/
theorem kennzeichnung_beispiele :
    ({ name := true, artDesBetriebs := true, standort := true, schriftSichtbarUndDauerhaft := true } : Bezeichnung).entspricht = .zulaessig ∧
    ({ name := true, artDesBetriebs := true, standort := false, schriftSichtbarUndDauerhaft := true } : Bezeichnung).entspricht = .unzulaessig ∧
    pruefeZulassung true true = .zulaessig ∧ pruefeZulassung false true = .unzulaessig ∧ pruefeZulassung true false = .unzulaessig := by
  decide

/-! ## Meldung der Mietfahrzeuge (§ 10a) -/

/-- Fahrzeugklassen der Kraftfahrzeuge und Anhänger. -/
inductive Fahrzeugklasse where
  | m1 | m2 | m3 | n1 | n2 | n3 | o1 | o2 | o3 | o4
  deriving DecidableEq, Repr

/-- § 10a GelverkG: Die Kennzeichen von Mietfahrzeugen der Klassen M2 und M3 und von Anhängern der Klassen O1 bis O4 sind unverzüglich nach Beginn und Ende der Miete der konzessionserteilenden
    Behörde zu melden; für die übrigen Klassen ordnet § 10a keine Meldung an. -/
def meldepflichtigeMiete : Fahrzeugklasse → Bool
  | .m2 | .m3 | .o1 | .o2 | .o3 | .o4 => true
  | .m1 | .n1 | .n2 | .n3 => false

/-- (Definitionssatz, ausgewiesen: entfaltet `meldepflichtigeMiete`.) Befund: Genau die Busklassen M2 und M3 und die Anhängerklassen O1 bis O4 sind meldepflichtig; ein gemieteter Pkw (M1) oder Lastwagen (N1 bis N3) nicht. -/
theorem meldepflichtig_nur_grosse_klassen (k : Fahrzeugklasse) :
    meldepflichtigeMiete k = true ↔ (k = .m2 ∨ k = .m3 ∨ k = .o1 ∨ k = .o2 ∨ k = .o3 ∨ k = .o4) := by
  cases k <;> simp [meldepflichtigeMiete]

/-! ## Grenzüberschreitender Verkehr (§ 11 Abs 1, 2 und 5) -/

/-- Die Titel nach § 11 Abs 1 Z 1 bis 5 und die genehmigungsfreie Gelegenheitsfahrt. -/
inductive Grenztitel where
  /-- Z 1: Gemeinschaftslizenz nach der Verordnung (EG) Nr. 1073/09. -/
  | gemeinschaftslizenz
  /-- Z 2: Genehmigung der Bundesministerin oder des Bundesministers. -/
  | ministeriumsgenehmigung
  /-- Z 3: Genehmigung aufgrund des Landverkehrsabkommens mit der Schweiz. -/
  | landverkehrsabkommenSchweiz
  /-- Z 4: Genehmigung aufgrund zwischenstaatlicher Vereinbarungen (§ 12). -/
  | zwischenstaatlicheVereinbarung
  /-- Z 5: Genehmigung aufgrund des Interbus-Übereinkommens. -/
  | interbus
  /-- Genehmigungsfreie Gelegenheitsfahrt nach einer in Z 4 und 5 genannten Rechtsvorschrift oder dem ASOR-Durchführungsgesetz. -/
  | genehmigungsfreieFahrt
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung nach § 11 Abs 1. -/
inductive Grenzverkehr where
  /-- Der Unternehmer ist nach Abs 1 gestattet. -/
  | gestattet
  /-- Abs 1 gestattet es nicht (es kann sich noch aus §§ 2 und 7 ergeben: nicht modelliert). -/
  | nichtNachAbs1Gestattet
  deriving DecidableEq, Repr

/-- § 11 Abs 1 GelverkG: Ein ausländischer Unternehmer ist gestattet, wenn er nach den Vorschriften seines Standortstaates zur Personenbeförderung befugt ist und einen der Titel hat. -/
def pruefeGrenzverkehr (befugtImStandortstaat : Bool) (titel : Option Grenztitel) : Grenzverkehr :=
  if befugtImStandortstaat && titel.isSome then .gestattet else .nichtNachAbs1Gestattet

/-- Ergebnis der Prüfung nach § 11 Abs 2 Satz 2. -/
inductive Genehmigung where
  /-- Die Genehmigung ist zu versagen. -/
  | zuVersagen
  /-- Die Versagungsgründe des Abs 2 Satz 2 liegen nicht vor; ob die Genehmigung zu erteilen ist, regelt Abs 2 nicht. -/
  | keinVersagungsgrundNachAbs2
  deriving DecidableEq, Repr

/-- § 11 Abs 2 Satz 2 GelverkG: Die Genehmigung ist zu versagen, wenn ein Bedürfnis für die Personenbeförderung nicht besteht oder der Genehmigungswerber bereits wegen eines schweren Verstoßes oder wiederholter geringfügiger
    Verstöße gegen das GelverkG oder das Kraftfahrliniengesetz rechtskräftig bestraft wurde. -/
def pruefeGenehmigung (beduerfnisBesteht rechtskraeftigWegenSchwerenOderWiederholtenVerstossesBestraft : Bool) : Genehmigung :=
  if !beduerfnisBesteht || rechtskraeftigWegenSchwerenOderWiederholtenVerstossesBestraft then .zuVersagen else .keinVersagungsgrundNachAbs2

/-- Genehmigungsbedarf bei der Aufnahme neuer Fahrgäste (§ 11 Abs 5). -/
inductive Genehmigungsbedarf where
  /-- Die Genehmigung nach Abs 1 Z 2 ist jedenfalls erforderlich: neue Fahrgäste im Bundesgebiet. -/
  | genehmigungJedenfalls
  /-- Es werden keine neuen Fahrgäste im Bundesgebiet aufgenommen und es gibt eine Anordnung nach Abs 5: die Genehmigung ist entbehrlich. -/
  | durchAnordnungEntbehrlich
  /-- Keine Anordnung: die Genehmigung nach Abs 1 Z 2 ist nötig (sofern kein anderer Titel vorliegt). -/
  | genehmigungNoetig
  deriving DecidableEq, Repr

/-- § 11 Abs 5 GelverkG: Auch bei einer Anordnung der Bundesministerin oder des Bundesministers bedarf die Aufnahme neuer Fahrgäste im Bundesgebiet jedenfalls der Genehmigung. -/
def genehmigungsbedarf (anordnungNachAbs5 neueFahrgaesteImBundesgebiet : Bool) : Genehmigungsbedarf :=
  if neueFahrgaesteImBundesgebiet then .genehmigungJedenfalls
  else if anordnungNachAbs5 then .durchAnordnungEntbehrlich
  else .genehmigungNoetig

/-- (Definitionssatz, ausgewiesen: entfaltet `genehmigungsbedarf`.) Befund: Mit neuen Fahrgästen im Bundesgebiet ist die Genehmigung auch bei einer Anordnung nach Abs 5 nötig. -/
theorem kabotage_braucht_genehmigung (anordnung : Bool) :
    genehmigungsbedarf anordnung true = .genehmigungJedenfalls := by
  simp [genehmigungsbedarf]

/-- Beispiele: ein ausländischer Unternehmer mit Gemeinschaftslizenz ist gestattet, ohne Titel oder ohne Befugnis nicht; die Genehmigung ist ohne Bedürfnis zu versagen. -/
theorem grenzverkehr_beispiele :
    pruefeGrenzverkehr true (some .gemeinschaftslizenz) = .gestattet ∧ pruefeGrenzverkehr true none = .nichtNachAbs1Gestattet ∧
    pruefeGrenzverkehr false (some .interbus) = .nichtNachAbs1Gestattet ∧
    pruefeGenehmigung false false = .zuVersagen ∧ pruefeGenehmigung true true = .zuVersagen ∧
    pruefeGenehmigung true false = .keinVersagungsgrundNachAbs2 ∧
    genehmigungsbedarf true false = .durchAnordnungEntbehrlich ∧ genehmigungsbedarf false false = .genehmigungNoetig := by
  decide

/-! ## Assistenzhunde (§ 13 Abs 3a) -/

/-- Folge für die Beförderung eines Hundes im Personenbeförderungsgewerbe. -/
inductive Hundebefoerderung where
  /-- Beförderungspflicht ohne Maulkorb- und Leinenpflicht, unbeschadet der Verordnungen nach Abs 2 und 3. -/
  | befoerderungspflichtOhneMaulkorb
  /-- Abs 3a ordnet nichts an; es gelten die Verordnungen und Beförderungsbedingungen (siehe `GelverkG.Betriebsordnung`). -/
  | durchAbs3aNichtGeregelt
  deriving DecidableEq, Repr

/-- § 13 Abs 3a GelverkG: Ist die zu befördernde Person auf die Begleitung eines Assistenzhundes nach § 39a Bundesbehindertengesetz angewiesen, besteht für den Hund Beförderungspflicht. -/
def hundebefoerderung (aufAssistenzhundAngewiesen : Bool) : Hundebefoerderung :=
  if aufAssistenzhundAngewiesen then .befoerderungspflichtOhneMaulkorb else .durchAbs3aNichtGeregelt

/-- (Definitionssatz, ausgewiesen: entfaltet `hundebefoerderung`.) Befund: Für einen Assistenzhund, auf den die Person angewiesen ist, besteht die Pflicht nach Abs 3a (unbeschadet der Verordnungen nach Abs 2 und 3, siehe Dateikopf); für andere Hunde regelt Abs 3a nichts. -/
theorem assistenzhund_immer_befoerdern :
    hundebefoerderung true = .befoerderungspflichtOhneMaulkorb ∧ hundebefoerderung false = .durchAbs3aNichtGeregelt := by
  decide

end AustrianLawLean.GelverkG.Ausuebung
