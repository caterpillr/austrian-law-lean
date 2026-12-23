import AustrianLawLean.Energieabgaben.Gemeinsam

/-!
# Elektrizitätsabgabe: Steuergegenstand, Schuldner, Befreiungen und Sätze 2022 bis 2027 (§§ 1 bis 5, 7 ElAbgG)

Fassung: RIS, geltende Fassung vom 7. Dezember 2026 (und vom 2. Jänner 2027 und 2. Jänner 2028, unverändert), CC BY 4.0.
Elektrizitätsabgabegesetz (ElAbgG, BGBl. Nr. 201/1996, Art 60 des Strukturanpassungsgesetzes 1996) § 1 (`NOR40241795`), § 2
(`NOR40246252`), § 3 (`NOR40163388`), § 4 (`NOR40246253`), § 5 (`NOR40258734`), § 6 (`NOR40043791`), § 7 (`NOR40273847`, zuletzt
geändert durch BGBl. I Nr. 95/2025).

Stromkostenzuschussgesetz (SKZG, BGBl. I Nr. 156/2022) § 4 (`NOR40250760`) und Anlage I
(`NOR40250766`), beide in der Fassung vom 1. Dezember 2025: Das SKZG ist mit Ablauf des 31. Dezember 2025 außer Kraft getreten
(§ 14 SKZG, `NOR40259270`); sein § 4 Abs 1 wird in § 7 Abs 16 ElAbgG nur noch als Beschreibung des Personenkreises verwendet.

## Zitate

* **§ 1 Abs 1 bis 3 ElAbgG:** „Der Elektrizitätsabgabe unterliegen 1. die Lieferung von elektrischer Energie im Steuergebiet,
  ausgenommen an Elektrizitätsunternehmen im Sinne des § 7 Abs. 1 Z 11 des Elektrizitätswirtschafts- und-organisationsgesetzes
  2010 – ElWOG 2010, BGBl. I Nr. 110/2010, und an sonstige Wiederverkäufer, soweit die elektrische Energie zur Weiterlieferung
  bestimmt ist, 2. der Verbrauch von elektrischer Energie durch Elektrizitätsunternehmen sowie der Verbrauch von selbst
  hergestellter oder in das Steuergebiet verbrachter elektrischer Energie im Steuergebiet.“ „Die Lieferung im Sinne des Abs. 1
  Z 1 erfolgt an dem Ort, an dem der Empfänger über die elektrische Energie verfügen kann.“ „Steuergebiet im Sinne dieses
  Bundesgesetzes ist das Bundesgebiet, ausgenommen das Gebiet der Ortsgemeinden Jungholz (Tirol) und Mittelberg (Vorarlberg).“
* **§ 2 Abs 1 Z 1 bis 3 ElAbgG:** „Von der Abgabe sind befreit: 1. elektrische Energie, soweit sie für die Erzeugung und
  Fortleitung von elektrischer Energie, Erdgas oder Mineralöl verwendet wird; 2. elektrische Energie, soweit sie für
  nichtenergetische Zwecke verwendet wird; 3. von Elektrizitätserzeugern selbst erzeugte elektrische Energie, wenn deren Menge,
  die nicht in das Netz eingespeist, sondern von diesen Elektrizitätserzeugern selbst verbraucht wird, nicht größer als 5 000 kWh
  pro Jahr ist;“
* **§ 2 Abs 1 Z 4 und 5 ElAbgG** (Auszug): „4. aus erneuerbaren Energieträgern von Elektrizitätserzeugern, einschließlich
  gemeinschaftlicher Erzeugungsanlagen […], selbst erzeugte elektrische Energie, soweit sie nicht in das Netz eingespeist, sondern
  von diesen Elektrizitätserzeugern, ihren teilnehmenden Berechtigten, Mitgliedern oder Gesellschaftern selbst verbraucht wird,
  für die jährlich bilanziell nachweisbar selbst verbrauchte elektrische Energie; 5. aus erneuerbaren Energieträgern von
  Eisenbahnunternehmen selbst erzeugter Bahnstrom, soweit dieser nachweislich von ihnen selbst oder von anderen
  Eisenbahnunternehmen zum Antrieb und Betrieb von Schienenfahrzeugen verwendet wird.“
* **§ 2 Abs 2 ElAbgG:** „Die Befreiung nach Abs. 1 Z 2 erfolgt im Wege einer Vergütung an denjenigen, der die elektrische Energie
  verwendet. Die Befreiung nach Abs. 1 Z 1 kann auf Antrag im Wege einer Vergütung an denjenigen, der die elektrische Energie
  verwendet, gewährt werden.“
* **§ 3 Abs 1 und 2 ElAbgG:** „Abgabenschuldner ist 1. im Falle des § 1 Abs. 1 Z 1 der Lieferer der elektrischen Energie, 2. im
  Falle des § 1 Abs. 1 Z 2 derjenige, der die elektrische Energie verbraucht.“ „Wird bei der Lieferung von elektrischer Energie im
  Steuergebiet (§ 1 Abs. 1 Z 1), beim Verbrauch von selbst hergestellter elektrischer Energie oder bei der Verbringung der
  elektrischen Energie in das Steuergebiet (§ 1 Abs. 1 Z 2) das Leitungsnetz eines oder mehrerer Netzbetreiber im Sinne des § 7
  Abs. 1 Z 51 ElWOG 2010 gegen Entgelt verwendet, so hat jener Netzbetreiber, aus dessen Leitungsnetz die elektrische Energie vom
  Empfänger der Lieferung oder vom Verbraucher entnommen wird, die auf diese Lieferung bzw. den Verbrauch entfallende
  Elektrizitätsabgabe als Haftender für Rechnung des Abgabenschuldners zu entrichten.“
* **§ 4 Abs 1 bis 3 ElAbgG:** „Bemessungsgrundlage der Elektrizitätsabgabe ist 1. im Falle des § 1 Abs. 1 Z 1 die gelieferte
  elektrische Energie, 2. im Falle des § 1 Abs. 1 Z 2 die verbrauchte elektrische Energie in kWh.“ „Die Abgabe beträgt 0,015 Euro
  je kWh.“ „Die Abgabe auf Bahnstrom aus anderen als erneuerbaren Energieträgern und auf Bahnstrom, der nicht von
  Eisenbahnunternehmen selbst erzeugt wurde, beträgt 0,0018 Euro je kWh. Auf Antrag des Eisenbahnunternehmens, das nicht selbst
  erzeugten nachweislich zum Steuersatz nach Abs. 2 versteuerten Bahnstrom zum Antrieb und Betrieb von Schienenfahrzeugen
  verwendet hat, kommt eine Vergütung in Höhe von 0,0132 Euro je kWh zur Anwendung.“
* **§ 5 Abs 1 Satz 1, Abs 6 und 7 ElAbgG:** „Der Abgabenschuldner gemäß § 3 Abs. 1 sowie der Netzbetreiber gemäß § 3 Abs. 2 hat bis
  zum 15. des auf den Kalendermonat zweitfolgenden Monates (Fälligkeitstag) die Abgabe für die im Kalendermonat gelieferte oder
  verbrauchte bzw. weitergeleitete Menge elektrischer Energie selbst zu berechnen und zu entrichten.“ „Beträgt die monatliche
  Steuerschuld nicht mehr als 50 Euro, so ist sie jahresweise nur einmal für das gesamte Jahr zu entrichten.“ „Ist die gesamte
  Steuerschuld eines Jahres nicht höher als 50 Euro, so wird die Abgabe nicht erhoben.“
* **§ 5 Abs 8 ElAbgG:** „Anträge auf Vergütung nach § 2 Abs. 1 Z 1 und 2 sowie § 4 Abs. 3 sind nur für volle Kalendermonate zulässig
  und bei sonstigem Verlust des Anspruchs bis zum Ablauf des auf die Verwendung folgenden Kalenderjahrs bei dem nach Abs. 5
  zuständigen Finanzamt zu stellen.“
* **§ 6 Abs 2 und 3 Satz 1 ElAbgG:** „Der Abgabenschuldner sowie der Netzbetreiber sind verpflichtet, im Falle der Lieferung bzw.
  Weiterleitung elektrischer Energie dem Empfänger spätestens in der Jahresabrechung die Elektrizitätsabgabe offen auszuweisen.“
  „Der Empfänger der Lieferung der elektrischen Energie hat dem Abgabenschuldner sowie dem Netzbetreiber die weiterverrechnete
  Elektrizitätsabgabe zu ersetzen.“
* **§ 7 Abs 11 ElAbgG:** „Abweichend von § 4 Abs. 2 und Abs. 3 erster Satz, jeweils in der Fassung des Bundesgesetzes BGBl. I
  Nr. 10/2022, beträgt die Abgabe 0,001 Euro je kWh für Vorgänge nach dem 30. April 2022 und vor dem 1. Jänner 2025.“
* **§ 7 Abs 12 ElAbgG:** „Für Vorgänge nach dem 30. April 2022 und vor dem 1. Jänner 2025 besteht kein Vergütungsanspruch nach § 4
  Abs. 3 zweiter Satz.“
* **§ 7 Abs 16 und 17 ElAbgG:** „Abweichend von § 4 Abs. 2 beträgt die Abgabe für Vorgänge nach dem 31. Dezember 2025 und vor dem
  1. Jänner 2027 1. 0,001 Euro je kWh für die Lieferung von elektrischer Energie an natürliche Personen, die nach dem
  31. Dezember 2025 die Voraussetzungen gemäß § 4 Abs. 1 Stromkostenzuschussgesetz, BGBl. I Nr. 156/2022 in der Fassung
  BGBl. I Nr. 199/2023 (SKZG) erfüllen, 2. 0,0082 Euro je kWh für sonstige Lieferungen von elektrischer Energie sowie den
  Verbrauch von elektrischer Energie gemäß § 1 Abs. 1 Z 2.“ „Für Vorgänge nach dem 31. Dezember 2025 und vor dem 1. Jänner 2027
  beträgt der Vergütungsbetrag abweichend von § 4 Abs. 3 zweiter Satz 0,0064 Euro je kWh. Für Vorgänge nach dem
  31. Dezember 2024 und vor dem im ersten Satz genannten Zeitraum bleibt der Vergütungsanspruch nach § 4 Abs. 3 zweiter Satz für
  zum Steuersatz von 0,015 Euro je kWh (§ 4 Abs. 2) versteuerten Bahnstrom aufrecht.“
* **§ 4 Abs 1 SKZG** (Fassung vom 1. Dezember 2025): „Der Stromkostenzuschuss wird natürlichen Personen gewährt, die aus einem
  Stromlieferungsvertrag für einen Zählpunkt mit Entnahme, dem gemäß § 17 Abs. 2 ElWOG 2010 ein in der Anlage I genanntes
  standardisiertes Lastprofil zugeordnet ist, zahlungspflichtig sind.“
* **Anlage I zu § 4 SKZG** (Auszug): „Folgende standardisierte Lastprofile, die gemäß Kapitel 6 der sonstigen Marktregeln
  Zählpunkten im österreichischen Netzgebiet zuzuordnen sind, sind begünstigt: 1. H0: Haushalt; 2. HA: Haushalt mit
  Warmwasserspeicher an einem Zählpunkt; 3. HF: Haushalt mit Speicherheizung an einem Zählpunkt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "ElAbgG §1"`, `"ElAbgG §2"` und `"ElAbgG"` (Vwgh): je 0 Treffer, die Bezeichnung im RIS ist offenbar eine andere;
daher eine Volltextsuche (OGD-Schnittstelle, Rechtssätze des VwGH) nach ‚Elektrizitätsabgabegesetz‘: 1 Treffer, VwGH 2013/15/0168,
15. September 2016 (Rechtssatz `JWR_2013150168_20160915X01`, zum Verhältnis von Energieabgabenvergütung und Elektrizitätsabgabe,
siehe `EnAbgVergG.Verguetung`). Keine Entscheidung zu den Tatbeständen, Befreiungen und Sätzen des ElAbgG. Alles Weitere ist
Wortlaut.

## Befunde

* **Haushalte zahlen 2026 ein Fünfzehntel des Satzes, ab Jänner 2027 wieder den vollen (`jaenner_2027_fuenfzehnfach`):** Für Vorgänge im
  Jahr 2026 beträgt die Abgabe bei der Lieferung an natürliche Personen, die die Voraussetzungen des § 4 Abs 1 SKZG erfüllen (Zählpunkt
  mit Haushalts-Lastprofil H0, HA oder HF), 0,001 Euro je kWh, sonst 0,0082 Euro; ab 1. Jänner 2027 gilt wieder § 4 Abs 2 mit
  0,015 Euro je kWh, für alle (`satz_ab_2027`). Das RIS kennt (7. Dezember 2026) keine Fortsetzung der Absenkung für 2027.
* **Die Absenkung 2022 bis 2024 betraf alle, 2025 nicht mehr (`satz_2022_2024`, `satz_2025`):** Für Vorgänge nach dem 30. April 2022
  und vor dem 1. Jänner 2025 galten 0,001 Euro je kWh (auch beim Bahnstrom nach Abs 3 erster Satz); 2025 gilt der Satz von 0,015
  Euro (Bahnstrom 0,0018 Euro). Für Vorgänge vor dem 1. Mai 2022 rechnet das Modell nicht (`none`).
* **Wer selbst erzeugt, ist bis 5 000 kWh im Jahr befreit, darüber nach dieser Lesart gar nicht (Freigrenze, Annahme 3) (`eigenerzeugung_freigrenze`):** Nach dem Wortlaut
  der Z 3 ist „selbst erzeugte elektrische Energie“ befreit, wenn ihre selbst verbrauchte Menge nicht größer als 5 000 kWh
  im Jahr ist; bei 5 001 kWh gilt die Befreiung der Z 3 für keine kWh (Lesart des Wortlauts, keine Rechtsprechung). Die Befreiung der
  Z 4 (erneuerbar) hat keine Mengengrenze und bleibt daneben möglich.
* **Zwei Befreiungen laufen über die Vergütung, drei sind unmittelbar (`weg_der_befreiung`):** Z 2 (nichtenergetische Zwecke) im Wege der
  Vergütung, Z 1 (Erzeugung und Fortleitung) auf Antrag im Wege der Vergütung; die Z 3 bis 5 stehen ohne diese Einschränkung im
  Gesetz (Abs 2 nennt nur Z 1 und 2). Der Antrag ist bis zum Ablauf des auf die Verwendung folgenden Kalenderjahrs zu stellen
  (`Gemeinsam.antrag_ende_beispiele`).
* **Bis 50 Euro im Jahr wird gar nichts erhoben (`bagatelle_freigrenze`):** Ist die Steuerschuld eines Jahres nicht höher als 50 Euro,
  wird die Abgabe nicht erhoben; bei 50,01 Euro in voller Höhe, also keine Freibetragswirkung. Die Grenze betrifft die Steuerschuld des
  Abgabenschuldners (des Lieferers), nicht die Rechnung des einzelnen Haushalts.

**Annahme 1 (Voraussetzungen des SKZG):** § 7 Abs 16 Z 1 verweist auf die Voraussetzungen des § 4 Abs 1 SKZG in der Fassung
BGBl. I Nr. 199/2023 (die Fassung nennt das Gesetz ausdrücklich); das SKZG ist mit Ablauf des 31. Dezember 2025 außer Kraft
getreten. Das Modell liest den Verweis als statisch und legt den Text von § 4 Abs 1 und Anlage I in der Fassung vom
1. Dezember 2025 zugrunde (im Wortlaut gegenüber der genannten Fassung unverändert gelesen): eine natürliche Person, die aus einem
Stromlieferungsvertrag für einen Zählpunkt mit Haushalts-Lastprofil (Anlage I: H0, HA, HF) zahlungspflichtig ist
(`Abnehmer.skzgVoraussetzung`). Ob ein Verweis auf ein ausgelaufenes Gesetz trägt, sagt das Gesetz nicht (offen, kein
Rechtsprechungsbeleg). Das Ergebnis jeder Frage und jedes Falls zum Haushaltssatz 2026 hängt an dieser Annahme.

**Annahme 2 (Steuergebiet beim Verbrauch):** „im Steuergebiet“ steht am Ende der Z 2; das Modell bezieht es auf beide Alternativen
(Verbrauch durch Elektrizitätsunternehmen und Verbrauch von selbst Hergestelltem oder Verbrachtem). Der Wortlaut lässt auch die
Lesart zu, dass es nur die zweite Alternative betrifft.

**Annahme 3 (Freigrenze der Z 3):** Das Modell liest „nicht größer als 5 000 kWh pro Jahr“ als Freigrenze: Bei 5 001 kWh ist
nach Z 3 gar keine kWh befreit. Der Wortlaut sagt das nicht ausdrücklich; die Lesart als Freibetrag (die ersten 5 000 kWh bleiben
befreit) widerspricht ihm nicht und ist nicht durch Rechtsprechung ausgeschlossen. Das ist eine Lesart, keine gesicherte Rechtslage.

**Annahme 4 (Weiterlieferung):** Zur Ausnahme für Energie, die zur Weiterlieferung bestimmt ist, in § 1 Abs 1 Z 1 siehe
`Energieabgaben.Gemeinsam.Vorgang.zurWeiterlieferung`: Das Modell kennt nur das Ganze oder nichts.

**Annahme 5 (Rundung):** Das Modell rechnet in Millicent (`Energieabgaben.Gemeinsam`) und rundet beim Übergang zu Cent nach § 204 BAO
kaufmännisch. Diese Regel gilt für den selbstberechneten Abgabenbetrag (die Summe), nicht für den einzelnen Rechnungsposten.

## Stellen außerhalb der Kernregel

@nicht-modelliert 10005027/p1/abs2: Der Ort der Lieferung ist Eingabe des Vorgangs (Steuergebiet ja oder nein), keine Rechenregel.
@nicht-modelliert 10005027/p2/abs1/z5/satz2-4: Der Begriff des Eisenbahnunternehmens, der Bahnstrom und die selbst erzeugten Mengen sind Eingaben (Verwendung.bahnstromErneuerbar), nicht abgebildet.
@nicht-modelliert 10005027/p2/abs3: Verordnungsermächtigung ohne Rechtsfolge im Modell.
@nicht-modelliert 10005027/p6/abs1-3: Aufzeichnung, Ausweis der Abgabe auf der Rechnung und Ersatz durch den Empfänger sind keine Rechenregeln (der Ersatz ist im Fall `Faelle.Energierechnung` als Voraussetzung angenommen).
@nicht-modelliert 10005027/p7/abs12/satz2: Für Vorgänge vor dem 1. Mai 2022 rechnet das Modell nicht (`bahnstromVerguetung` liefert dort `none`).
@nicht-modelliert 20012046/p4/abs2: Der Stromkostenzuschuss für Hauptwohnsitze ist nicht Teil des Verweises in § 7 Abs 16 Z 1.

## Nicht modelliert

* Die Zuordnung zu Elektrizitätsunternehmen (§ 7 Abs 1 Z 11 ElWOG 2010), „sonstige Wiederverkäufer“ und die Netzbetreiber im Einzelnen
  (Haftung: nur als Person, § 3 Abs 2); die Erhebung (§ 5 Abs 2 bis 5: Ausgleich zum letzten Fälligkeitstag, Jahresabgabenerklärung bis
  30. Juni, Zuständigkeit), die Aufzeichnungspflichten (§ 6 Abs 1), die Verordnungen nach § 2 Abs 3 und § 5 Abs 9.
* Die Befreiung der Z 4 im Einzelnen (gemeinschaftliche Erzeugungsanlagen, Erneuerbare-Energie-Gemeinschaften, Nachweis der
  jährlichen bilanziellen Selbstverbrauchsmenge); der Bahnstrom nach Abs 3 nur als Satz.
* Die Beihilfevorbehalte in § 7 Abs 8, 9, 10, 13 und 14 (Befreiungen Z 3 bis 5 und der Satz des Abs 3 „vorbehaltlich der
  zeitgerechten Erfüllung allfälliger EU-rechtlicher, insbesondere beihilfenrechtlicher Verpflichtungen“): Das Modell wendet die
  Befreiungen und Sätze wie im Wortlaut an; eine Kundmachung über eine Verschiebung nach Abs 8 zweiter Satz wurde im RIS nicht gesucht.
* Vorgänge vor dem 1. Mai 2022 und die Fassungen vor 2022.
* Der Netzbetrieb als solcher; ob die Abgabe im Strompreis weitergegeben wird (§ 6 Abs 3 verpflichtet den Empfänger zum Ersatz der
  „weiterverrechneten“ Abgabe, das ist im Fall `Faelle.Energierechnung` als Voraussetzung angenommen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 7 ElAbgG, §§ 4, 14 SKZG samt Anlage I, VwGH 2013/15/0168 | `skzg_nie_teurer`, `jaenner_2027_fuenfzehnfach`, `satz_ab_2027`, `satz_2022_2024`, `satz_2025`, `eigenerzeugung_freigrenze`, `erneuerbar_ohne_grenze`, `weg_der_befreiung`, `bagatelle_freigrenze`, `abgabe_monoton`, `eigenverbrauch_steuerbar`, `lieferung_an_haushalt`, `bahnstrom_saetze`

namespace AustrianLawLean.ElAbgG.Abgabe

open Energieabgaben.Gemeinsam

/-! ## Steuergegenstand und Schuldner -/

/-- § 1 Abs 1 ElAbgG: die Tatbestände eines Vorgangs. Elektrizität: Der Verbrauch von selbst hergestellter elektrischer Energie
    zählt (`selbstHergestelltZaehlt = true`). Siehe `Energieabgaben.Gemeinsam.tatbestaende`.
    @key 10005027/p1/abs1, 10005027/p1/abs3 -/
def tatbestaende (v : Vorgang) : List Tatbestand := Energieabgaben.Gemeinsam.tatbestaende true v

/-- § 3 Abs 2 ElAbgG: Wird das Leitungsnetz eines Netzbetreibers gegen Entgelt verwendet, entrichtet der Netzbetreiber, aus dessen
    Netz entnommen wird, die Abgabe „als Haftender für Rechnung des Abgabenschuldners“.
    @key 10005027/p3/abs2 -/
def haftender (netzGegenEntgelt : Bool) : Option Person := if netzGegenEntgelt then some .netzbetreiber else none

/-! ## Befreiungen (§ 2) -/

/-- Die Befreiungen des § 2 Abs 1 ElAbgG (Z 1 bis 5). -/
inductive Befreiung where
  /-- Z 1: für die Erzeugung und Fortleitung von elektrischer Energie, Erdgas oder Mineralöl. -/
  | erzeugungFortleitung
  /-- Z 2: für nichtenergetische Zwecke. -/
  | nichtenergetisch
  /-- Z 3: Eigenerzeugung, nicht eingespeist, selbst verbraucht, nicht größer als 5 000 kWh pro Jahr. -/
  | eigenerzeugungKlein
  /-- Z 4: erneuerbare Eigenerzeugung, nicht eingespeist, selbst verbraucht. -/
  | erneuerbarEigenverbrauch
  /-- Z 5: erneuerbarer Bahnstrom von Eisenbahnunternehmen. -/
  | bahnstromErneuerbar
  deriving DecidableEq, Repr

/-- Wie die Befreiung gewährt wird (§ 2 Abs 2). -/
inductive Weg where
  /-- Die Abgabe wird gar nicht erhoben. -/
  | unmittelbar
  /-- Im Wege einer Vergütung an den Verwender (Anspruch). -/
  | verguetung
  /-- Auf Antrag im Wege einer Vergütung („kann“). -/
  | verguetungAufAntrag
  deriving DecidableEq, Repr

/-- Die Verwendung der elektrischen Energie, soweit § 2 Abs 1 daran anknüpft. -/
structure Verwendung where
  /-- Z 1: Die Energie wird für die Erzeugung und Fortleitung von elektrischer Energie, Erdgas oder Mineralöl verwendet. -/
  fuerErzeugungFortleitung : Bool
  /-- Z 2: Die Energie wird für nichtenergetische Zwecke verwendet. -/
  nichtenergetisch : Bool
  /-- Z 3: Elektrizitätserzeuger verbraucht selbst erzeugte Energie, die nicht in das Netz eingespeist wird. -/
  eigenerzeugungNichtEingespeist : Bool
  /-- Z 3: Die selbst verbrauchte, nicht eingespeiste Menge in kWh pro Jahr. -/
  selbstVerbrauchtKwhJahr : Nat
  /-- Z 4: Aus erneuerbaren Energieträgern selbst erzeugt, nicht eingespeist, selbst verbraucht (bilanziell nachweisbar). -/
  erneuerbarEigenverbrauch : Bool
  /-- Z 5: Erneuerbarer Bahnstrom eines Eisenbahnunternehmens, selbst erzeugt und für Schienenfahrzeuge verwendet. -/
  bahnstromErneuerbar : Bool
  deriving DecidableEq, Repr

/-- Keine Befreiungsvoraussetzung ist erfüllt (Ausgangspunkt der Beispiele; die Voraussetzungen stehen auf `false`, damit keine
    Befreiung angenommen wird, die nicht angegeben ist). -/
def Verwendung.keine : Verwendung := ⟨false, false, false, 0, false, false⟩

/-- § 2 Abs 1 Z 1 bis 5 ElAbgG: die Befreiungen, die für die Verwendung zutreffen. Z 3 gilt nur, wenn die selbst verbrauchte Menge
    „nicht größer als 5 000 kWh pro Jahr“ ist (Freigrenze, siehe `eigenerzeugung_freigrenze`). Die leere Liste: keine
    Befreiung nach § 2 Abs 1.
    @key 10005027/p2/abs1/satz1, 10005027/p2/abs1/z1, 10005027/p2/abs1/z2, 10005027/p2/abs1/z3, 10005027/p2/abs1/z4, 10005027/p2/abs1/z5/satz1 -/
def befreiungen (v : Verwendung) : List Befreiung :=
  (if v.fuerErzeugungFortleitung then [Befreiung.erzeugungFortleitung] else []) ++
  (if v.nichtenergetisch then [Befreiung.nichtenergetisch] else []) ++
  (if v.eigenerzeugungNichtEingespeist && decide (v.selbstVerbrauchtKwhJahr ≤ 5000) then [Befreiung.eigenerzeugungKlein] else []) ++
  (if v.erneuerbarEigenverbrauch then [Befreiung.erneuerbarEigenverbrauch] else []) ++
  (if v.bahnstromErneuerbar then [Befreiung.bahnstromErneuerbar] else [])

/-- § 2 Abs 2 ElAbgG: Z 2 im Wege der Vergütung, Z 1 auf Antrag im Wege der Vergütung; für Z 3 bis 5 sagt Abs 2 nichts, die
    Abgabe fällt dann nicht an (Modell: unmittelbar).
    @key 10005027/p2/abs2 -/
def weg : Befreiung → Weg
  | .erzeugungFortleitung => .verguetungAufAntrag
  | .nichtenergetisch => .verguetung
  | _ => .unmittelbar

/-! ## Sätze (§ 4, § 7) -/

/-- Voraussetzungen des § 4 Abs 1 SKZG (Fassung vom 1. Dezember 2025): natürliche Person, aus einem Stromlieferungsvertrag für einen
    Zählpunkt mit Haushalts-Lastprofil (Anlage I: H0, HA, HF) zahlungspflichtig. -/
structure Abnehmer where
  /-- Der Abnehmer ist eine natürliche Person. -/
  natuerlichePerson : Bool
  /-- Er ist aus einem Stromlieferungsvertrag für einen Zählpunkt mit Entnahme zahlungspflichtig. -/
  zahlungspflichtig : Bool
  /-- Dem Zählpunkt ist ein Lastprofil der Anlage I (H0, HA oder HF) zugeordnet. -/
  haushaltsLastprofil : Bool
  deriving DecidableEq, Repr

/-- § 7 Abs 16 Z 1 ElAbgG mit § 4 Abs 1 SKZG und Anlage I: Der Abnehmer erfüllt die Voraussetzungen (Annahme 1 im Kopf).
    @key 10005027/p7/abs16/z1, 20012046/p4/abs1 -/
def Abnehmer.skzgVoraussetzung (a : Abnehmer) : Bool := a.natuerlichePerson && a.zahlungspflichtig && a.haushaltsLastprofil

/-- Der Satz der Abgabe in Millicent je kWh (`0,001 Euro` sind 100, `0,0082 Euro` sind 820, `0,015 Euro` sind 1 500 Millicent) für
    einen Vorgang im Monat `z`: § 4 Abs 2, § 7 Abs 11 (nach dem 30. April 2022 und vor 2025: 0,001 Euro), § 7 Abs 16 (2026: bei
    Lieferung an Personen, die die Voraussetzungen des SKZG erfüllen (`skzg`), 0,001 Euro, sonst 0,0082 Euro; Verbrauch nach Z 2
    ebenfalls 0,0082 Euro); ab 1. Jänner 2027 wieder 0,015 Euro. `none`: Vorgänge vor dem 1. Mai 2022 (nicht modelliert).
    @key 10005027/p4/abs2, 10005027/p4/abs3/satz5, 10005027/p4/abs3/z1, 10005027/p4/abs3/z2, 10005027/p7/abs11, 10005027/p7/abs16/satz1, 10005027/p7/abs16/z1, 10005027/p7/abs16/z2 -/
def satz (z : Zeitpunkt) (t : Tatbestand) (skzg : Bool) : Option Nat :=
  if z.nichtVor 2027 1 then some 1500
  else if z.nichtVor 2026 1 then
    (match t with
     | .lieferung => if skzg then some 100 else some 820
     | .verbrauch => some 820)
  else if z.nichtVor 2025 1 then some 1500
  else if z.nichtVor 2022 5 then some 100
  else none

/-- Die Abgabe in Millicent: Bemessungsgrundlage (gelieferte oder verbrauchte Menge in kWh, § 4 Abs 1) mal Satz.
    @key 10005027/p4/abs1 -/
def abgabe (kwh satz : Nat) : Millicent := kwh * satz

/-- § 4 Abs 3 Satz 1 mit § 7 Abs 11: der Satz für Bahnstrom aus anderen als erneuerbaren Energieträgern oder nicht selbst erzeugten
    (Millicent je kWh): 0,001 Euro vom 1. Mai 2022 bis Ende 2024, sonst 0,0018 Euro. `none` vor dem 1. Mai 2022.
    @key 10005027/p4/abs3/satz1, 10005027/p4/abs3/satz3 -/
def bahnstromSatz (z : Zeitpunkt) : Option Nat :=
  if z.nichtVor 2025 1 then some 180 else if z.nichtVor 2022 5 then some 100 else none

/-- § 4 Abs 3 Satz 2 mit § 7 Abs 12 und 17: der Vergütungsbetrag für nicht selbst erzeugten, zum Satz nach Abs 2 versteuerten
    Bahnstrom (Millicent je kWh): 2025 und ab 2027 0,0132 Euro, 2026 0,0064 Euro; vom 1. Mai 2022 bis Ende 2024 kein Anspruch (0).
    @key 10005027/p4/abs3/satz2, 10005027/p4/abs3/s1/satz1, 10005027/p4/abs3/s1/satz2, 10005027/p7/abs12/satz1, 10005027/p7/abs17/satz1, 10005027/p7/abs17/satz2 -/
def bahnstromVerguetung (z : Zeitpunkt) : Option Nat :=
  if z.nichtVor 2027 1 then some 1320
  else if z.nichtVor 2026 1 then some 640
  else if z.nichtVor 2025 1 then some 1320
  else if z.nichtVor 2022 5 then some 0
  else none

/-! ## Bagatellgrenzen (§ 5 Abs 6 und 7) -/

/-- § 5 Abs 7 ElAbgG: Ist die gesamte Steuerschuld eines Jahres (in Cent) nicht höher als 50 Euro, wird die Abgabe nicht erhoben;
    sonst in voller Höhe (Freigrenze, kein Freibetrag).
    @key 10005027/p5/abs7 -/
def jahresabgabeErhoben (jahresschuldCent : Nat) : Nat := if jahresschuldCent ≤ 5000 then 0 else jahresschuldCent

/-- § 5 Abs 6 ElAbgG: Beträgt die monatliche Steuerschuld (in Cent) nicht mehr als 50 Euro, ist sie nur einmal jahresweise zu
    entrichten.
    @key 10005027/p5/abs6 -/
def nurJaehrlichZuEntrichten (monatsschuldCent : Nat) : Bool := decide (monatsschuldCent ≤ 5000)

/-! ## Beispiele (jeder Ausgang) -/

/-- Ein Haushalt (natürliche Person, zahlungspflichtig, Lastprofil H0) erfüllt die Voraussetzungen; juristische Person oder
    gewerbliches Lastprofil nicht. -/
example :
    Abnehmer.skzgVoraussetzung ⟨true, true, true⟩ = true ∧ Abnehmer.skzgVoraussetzung ⟨false, true, true⟩ = false ∧
    Abnehmer.skzgVoraussetzung ⟨true, true, false⟩ = false := by
  decide

/-- Die Sätze: 2022 bis 2024 ein Hundertstel Cent (100 Millicent), 2025 und ab 2027 1,5 Cent (1 500), 2026 für Haushalte 0,1 Cent
    (100), sonst 0,82 Cent (820); vor Mai 2022 nicht modelliert. -/
example :
    satz ⟨2022, 4⟩ .lieferung false = none ∧ satz ⟨2022, 5⟩ .lieferung false = some 100 ∧
    satz ⟨2024, 12⟩ .lieferung false = some 100 ∧ satz ⟨2025, 1⟩ .lieferung false = some 1500 ∧
    satz ⟨2026, 6⟩ .lieferung true = some 100 ∧ satz ⟨2026, 6⟩ .lieferung false = some 820 ∧
    satz ⟨2026, 6⟩ .verbrauch true = some 820 ∧ satz ⟨2027, 1⟩ .lieferung true = some 1500 := by
  decide

/-- Ein Haushalt mit 3 500 kWh im Jahr 2026 (Lastprofil H0): Abgabe 3,50 Euro (350 Cent); 2025 wären es 52,50 Euro, ohne die
    Voraussetzungen des SKZG 28,70 Euro, ab 2027 wieder 52,50 Euro. -/
example :
    inCentGerundet (abgabe 3500 100) = 350 ∧ inCentGerundet (abgabe 3500 1500) = 5250 ∧
    inCentGerundet (abgabe 3500 820) = 2870 := by
  decide

/-- Die Befreiungen: Jeder Grund wird erreicht; die leere Verwendung hat keine Befreiung. -/
example :
    befreiungen Verwendung.keine = [] ∧
    befreiungen { Verwendung.keine with fuerErzeugungFortleitung := true } = [Befreiung.erzeugungFortleitung] ∧
    befreiungen { Verwendung.keine with nichtenergetisch := true } = [Befreiung.nichtenergetisch] ∧
    befreiungen { Verwendung.keine with eigenerzeugungNichtEingespeist := true, selbstVerbrauchtKwhJahr := 5000 } =
      [Befreiung.eigenerzeugungKlein] ∧
    befreiungen { Verwendung.keine with erneuerbarEigenverbrauch := true } = [Befreiung.erneuerbarEigenverbrauch] ∧
    befreiungen { Verwendung.keine with bahnstromErneuerbar := true } = [Befreiung.bahnstromErneuerbar] := by
  decide

/-- Die Haftung: Wird das Netz eines Netzbetreibers gegen Entgelt verwendet, haftet er; sonst gibt es keinen Haftenden. -/
example : haftender true = some .netzbetreiber ∧ haftender false = none := by decide

/-! ## Sätze -/

/-- Befund: Die Absenkung 2026 gilt nur für die Lieferung an Personen mit Haushalts-Voraussetzungen; ein solcher Satz ist in
    keinem Monat höher als der Satz ohne diese Voraussetzungen (in Millicent je kWh). (Definitionssatz, ausgewiesen: wertet die
    Definition aus, die Aussage steckt im Wortlaut und in der Definition; der Haushaltssatz selbst hängt an Annahme 1.) -/
theorem skzg_nie_teurer (z : Zeitpunkt) (t : Tatbestand) (a b : Nat)
    (ha : satz z t true = some a) (hb : satz z t false = some b) : a ≤ b := by
  unfold satz at ha hb
  cases t <;> cases h1 : z.nichtVor 2027 1 <;> cases h2 : z.nichtVor 2026 1 <;> cases h3 : z.nichtVor 2025 1 <;>
    cases h4 : z.nichtVor 2022 5 <;> simp [h1, h2, h3, h4] at ha hb <;> omega

/-- Befund: Haushalte (Voraussetzungen des SKZG) zahlten im Dezember 2026 0,001 Euro je kWh (100 Millicent), ab Jänner 2027 wieder
    0,015 Euro (1 500): das Fünfzehnfache. Das RIS kennt (7. Dezember 2026) keine Fortsetzung der Absenkung für 2027. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem jaenner_2027_fuenfzehnfach :
    satz ⟨2026, 12⟩ .lieferung true = some 100 ∧ satz ⟨2027, 1⟩ .lieferung true = some 1500 ∧ 1500 = 15 * 100 := by
  decide

/-- Befund: Ab 1. Jänner 2027 gilt für jede Lieferung und jeden Verbrauch wieder der Satz des § 4 Abs 2 von 0,015 Euro je kWh,
    auch für die Haushalte. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem satz_ab_2027 (z : Zeitpunkt) (t : Tatbestand) (skzg : Bool) (h : 2027 ≤ z.jahr)
    (hm : 1 ≤ z.monat) : satz z t skzg = some 1500 := by
  unfold satz Zeitpunkt.nichtVor Zeitpunkt.index
  have : decide (2027 * 12 + 1 ≤ z.jahr * 12 + z.monat) = true := by simp; omega
  simp [this]

/-- Befund: Für Vorgänge nach dem 30. April 2022 und vor dem 1. Jänner 2025 gilt für Lieferung und Verbrauch 0,001 Euro je kWh. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem satz_2022_2024 (z : Zeitpunkt) (t : Tatbestand) (skzg : Bool) (h1 : 2022 * 12 + 5 ≤ z.jahr * 12 + z.monat)
    (h2 : z.jahr * 12 + z.monat < 2025 * 12 + 1) : satz z t skzg = some 100 := by
  unfold satz Zeitpunkt.nichtVor Zeitpunkt.index
  have a : decide (2027 * 12 + 1 ≤ z.jahr * 12 + z.monat) = false := by simp; omega
  have b : decide (2026 * 12 + 1 ≤ z.jahr * 12 + z.monat) = false := by simp; omega
  have c : decide (2025 * 12 + 1 ≤ z.jahr * 12 + z.monat) = false := by simp; omega
  have d : decide (2022 * 12 + 5 ≤ z.jahr * 12 + z.monat) = true := by simp; omega
  simp [a, b, c, d]

/-- Befund: Das Jahr 2025 hat wieder den vollen Satz von 0,015 Euro je kWh (15 Mal so viel wie 2024). (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem satz_2025 :
    satz ⟨2025, 6⟩ .lieferung false = some 1500 ∧ satz ⟨2024, 6⟩ .lieferung false = some 100 ∧ 1500 = 15 * 100 := by
  decide

/-- Befund: Wer selbst erzeugt und selbst verbraucht, ist nach Z 3 bei einer Menge bis 5 000 kWh im Jahr befreit, bei 5 001 kWh nicht
    für eine einzige kWh (Freigrenze, Lesart des Wortlauts, Annahme 3 im Kopf): Z 3 wird nur bei höchstens 5 000 kWh genannt. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem eigenerzeugung_freigrenze (kwh : Nat) :
    (Befreiung.eigenerzeugungKlein ∈
        befreiungen { Verwendung.keine with eigenerzeugungNichtEingespeist := true, selbstVerbrauchtKwhJahr := kwh }) ↔
      kwh ≤ 5000 := by
  unfold befreiungen Verwendung.keine
  by_cases h : kwh ≤ 5000 <;> simp [h]

/-- Beispiel zu `eigenerzeugung_freigrenze`: 5 000 kWh befreit, 5 001 kWh nicht. -/
example :
    befreiungen { Verwendung.keine with eigenerzeugungNichtEingespeist := true, selbstVerbrauchtKwhJahr := 5000 } ≠ [] ∧
    befreiungen { Verwendung.keine with eigenerzeugungNichtEingespeist := true, selbstVerbrauchtKwhJahr := 5001 } = [] := by
  decide

/-- Befund: Die erneuerbare Eigenerzeugung (Z 4) hat keine Mengengrenze: Auch bei 20 000 kWh im Jahr bleibt sie befreit, Z 3 nicht. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem erneuerbar_ohne_grenze :
    befreiungen { Verwendung.keine with erneuerbarEigenverbrauch := true, eigenerzeugungNichtEingespeist := true, selbstVerbrauchtKwhJahr := 20000 } =
      [Befreiung.erneuerbarEigenverbrauch] := by
  decide

/-- Befund: Zwei Befreiungen laufen über die Vergütung (Z 2 als Anspruch, Z 1 auf Antrag), die übrigen drei sind unmittelbar. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem weg_der_befreiung :
    weg .nichtenergetisch = .verguetung ∧ weg .erzeugungFortleitung = .verguetungAufAntrag ∧
    weg .eigenerzeugungKlein = .unmittelbar ∧ weg .erneuerbarEigenverbrauch = .unmittelbar ∧
    weg .bahnstromErneuerbar = .unmittelbar := by
  decide

/-- Befund: Bis 50 Euro Steuerschuld im Jahr (5 000 Cent) wird nichts erhoben, bei 5 001 Cent alles (Freigrenze, kein Freibetrag). (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem bagatelle_freigrenze :
    jahresabgabeErhoben 5000 = 0 ∧ jahresabgabeErhoben 5001 = 5001 ∧ jahresabgabeErhoben 0 = 0 := by
  decide

/-- Bei der monatlichen Steuerschuld bis 50 Euro wird nur einmal jährlich entrichtet; darüber monatlich. -/
example : nurJaehrlichZuEntrichten 5000 = true ∧ nurJaehrlichZuEntrichten 5001 = false := by decide

/-- Die Abgabe wächst mit der Menge (schwach monoton in den kWh bei festem Satz). -/
theorem abgabe_monoton (satz : Nat) {a b : Nat} (h : a ≤ b) : abgabe a satz ≤ abgabe b satz := by
  unfold abgabe
  exact Nat.mul_le_mul_right _ h

/-- Befund: Der Verbrauch von selbst hergestelltem Strom ist ein steuerbarer Vorgang, auch wenn er nicht geliefert wird
    (Z 2); der Abgabenschuldner ist dann der Verbraucher. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem eigenverbrauch_steuerbar :
    tatbestaende ⟨true, false, false, false, true, false⟩ = [Tatbestand.verbrauch] ∧
    schuldner Tatbestand.verbrauch = Person.verbraucher := by
  decide

/-- Befund: Die Lieferung an einen Haushalt in Österreich ist steuerbar, Schuldner ist der Lieferer (nicht der Haushalt); der
    Haushalt hat dem Lieferer die weiterverrechnete Abgabe zu ersetzen (§ 6 Abs 3). Eine Lieferung in Jungholz oder Mittelberg
    ist nicht steuerbar. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.)
    @key 10005027/p3/abs1 -/
theorem lieferung_an_haushalt :
    tatbestaende ⟨true, true, false, false, false, false⟩ = [Tatbestand.lieferung] ∧
    schuldner Tatbestand.lieferung = Person.lieferer ∧
    tatbestaende ⟨false, true, false, false, false, false⟩ = [] := by
  decide

/-- Befund Bahnstrom: 2026 beträgt der Satz nach Abs 3 0,0018 Euro (180 Millicent), der Vergütungsbetrag 0,0064 Euro (640); 2025
    der Vergütungsbetrag 0,0132 Euro (1320); von Mai 2022 bis Ende 2024 gibt es keinen Vergütungsanspruch (0). (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem bahnstrom_saetze :
    bahnstromSatz ⟨2026, 6⟩ = some 180 ∧ bahnstromSatz ⟨2023, 6⟩ = some 100 ∧ bahnstromSatz ⟨2022, 1⟩ = none ∧
    bahnstromVerguetung ⟨2026, 6⟩ = some 640 ∧ bahnstromVerguetung ⟨2025, 6⟩ = some 1320 ∧
    bahnstromVerguetung ⟨2023, 6⟩ = some 0 ∧ bahnstromVerguetung ⟨2027, 1⟩ = some 1320 := by
  decide

end AustrianLawLean.ElAbgG.Abgabe
