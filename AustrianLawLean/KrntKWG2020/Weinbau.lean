import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.WeinbauLaender.Gemeinsam

/-!
# Kärnten: Weingartenflächen, Neuauspflanzung und Rodung (Kärntner Weinbaugesetz 2020 – K-WG 2020)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Kärntner Weinbaugesetz 2020 – K-WG 2020 (Gesetzesnummer `20000379`), in Kraft seit 15. Dezember 2020
(§ 16 Abs 1), jeweils in der Fassung vom 15. Dezember 2020 (`LKT40015106` § 2, `LKT40015108` § 3, `LKT40015109` § 4, `LKT40015112` § 7,
`LKT40015116` § 11, `LKT40015118` § 13, `LKT40015119` § 14, `LKT40015121` § 16). Eine frühere Fassung dieses Gesetzes gibt es nicht;
das Kärntner Weinbaugesetz 2005 tritt mit diesem außer Kraft (§ 16 Abs 1).

Zitate (wörtlich):
* **§ 2 Z 2:** „eine mit Reben bepflanzte Fläche im Gesamtausmaß von weniger als 500 m 2, deren Weine oder Weinbauerzeugnisse
  ausschließlich zum Verbrauch im Haushalt des Weinbautreibenden bestimmt sind (Selbstversorgung);“
* **§ 2 Z 1 lit b:** „deren Gesamtausmaß mindestens 500 m 2 umfasst;“ und lit a: „die ein Weinbautreibender zum Zwecke des
  Inverkehrbringens von hochwertigen und uneingeschränkt verwendbaren Trauben bewirtschaftet“
* **§ 3 Abs 2:** „Anträge können bei der Landesregierung nur in der Zeit von 15. Jänner bis einschließlich 15. Februar eines jeden
  Jahres … eingebracht werden.“
* **§ 3 Abs 4:** „Übersteigt in einem Jahr die den Anträgen zugrundeliegende Gesamtfläche 1% der tatsächlich mit Reben bepflanzten
  Fläche, ist gemäß Art. 64 Abs. 2 der Verordnung (EU) Nr. 1308/2013 das Prioritätskriterium „Vergrößerung kleinerer und mittlerer
  Betriebe“ anzuwenden.“
* **§ 11 Abs 5:** „Weingartenflächen geringfügigen Ausmaßes sind von der Aufnahme in den Weinbaukataster ausgenommen.“
* **§ 7 Abs 4:** „Der Weinbautreibende hat den Abschluss des Versuchs binnen sechs Wochen der Behörde zu melden. Die Pflanzungen sind
  innerhalb von zwei Monaten nach Abschluss des Versuches zu roden, sofern die Erzeugungen daraus nicht ausschließlich für den Verbrauch
  durch den Weinbauern und dessen Angehörige bestimmt sind.“
* **§ 14 Abs 4 Z 2:** „Das Strafausmaß erhöht sich auf 1,2 Euro je m 2 zu rodender Fläche, wenn die Rodung im ersten Jahr nach Ablauf einer
  Frist gemäß Z 1 nicht vollständig erfolgt und auf 2 Euro je m 2 zu rodender Fläche, wenn die Rodung nach Ablauf eines Jahres nach Ablauf
  der Frist gemäß Z 1 nicht vollständig erfolgt.“
* **§ 14 Abs 2:** „… nicht innerhalb ihrer Befristungsdauer zu mindestens 80 vH der genehmigten Fläche in Anspruch nimmt, begeht eine
  Verwaltungsübertretung und ist mit einer Geldstrafe bis zu 250 Euro je nicht in Anspruch genommenen Hektar zu bestrafen …“
* **§ 14 Abs 3:** „… ist von der Bezirksverwaltungsbehörde mit einer Geldstrafe von 15 Cent bis zu 35 Cent pro Quadratmeter
  gesetzwidrig ausgepflanzter Weingartenfläche zu bestrafen.“
* **§ 14 Abs 4 Z 1:** „den Auftrag zur Rodung gemäß § 13 Z 1 nicht binnen vier Monaten nach Ablauf der gesetzten Frist nicht
  vollständig umsetzt, begeht eine Verwaltungsstrafe und ist mit einer Geldstrafe von 0,60 Euro je m 2 zu rodender Fläche zu bestrafen.“
* **§ 16 Abs 2:** „§ 14 Abs. 1 Z 1 iVm § 11 Abs. 2 oder 3 sowie § 14 Abs. 1 Z 2 treten am 1. Jänner 2021 in Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Funktionen mit Datum rechnen erst ab dem 15. Dezember 2020 (§ 16 Abs 1): `antragZeit` ab dem Antragsjahr 2021, `versuchsMeldung`,
`versuchsRodungVersaeumt` und `rodungsStrafbar` geben für frühere Ereignisse `none` (dort galt das Kärntner Weinbaugesetz 2005, nicht
modelliert). Die Frist im Frühjahr 2020 (COVID) spielt keine Rolle, weil das Gesetz damals noch nicht galt. Die Meldestrafe des § 14 Abs 1 Z 1 gilt für die Katastermeldungen
nach § 11 Abs 2 oder 3 erst ab dem 1. Jänner 2021 (§ 16 Abs 2), für die Meldung nach § 7 Abs 4 ab dem 15. Dezember 2020; davor gibt
`meldeStrafeGiltAm` `false`: Der Tatbestand gilt dort nicht, das ist keine Aussage über die Strafbarkeit
nach dem Kärntner Weinbaugesetz 2005.

## Rechtsprechung

Abgefragt im RIS (Titel ‚Kärntner Weinbaugesetz 2020‘ bei Vwgh, Lvwg und Vfgh, 1. 1. 2027): keine Entscheidung mit diesem Gesetz als
Fundstelle. Die Lesarten unten sind Lesarten des Modells.

## Lesarten

* **Fristende (§ 3 Abs 2, § 7 Abs 4, § 14 Abs 4 Z 1):** Ob ein Samstag, Sonntag oder Feiertag das Ende auf den nächsten Werktag
  rückt: Beim Antrag (§ 3 Abs 2) und bei der Meldung (§ 7 Abs 4) nach § 33 Abs 2 AVG oder Art 5 EuFrÜb, `offen` nur, wo beide
  verschieden ausgehen (Lesart: Verfahrensfrist). Bei der Rodung (§ 7 Abs 4, § 14 Abs 4 Z 1) ist offen, ob überhaupt verschoben wird;
  an den Tagen zwischen rechnerischem Ende und nächstem Werktag antworten die Funktionen `offen`.
* **Prioritätsschwelle (§ 3 Abs 4):** Geprüft ist nur die Schwelle von 1 %. Dass die Antragsteller schon eine Weingartenfläche haben
  (Voraussetzung der Reihung), ist eine Tatsache außerhalb des Modells.
* **Genehmigung nicht genutzt (§ 14 Abs 2):** Ob die Befristung abgelaufen ist und ob höhere Gewalt vorliegt, sind Eingaben. „je … Hektar“
  wird nur für ganze Hektar gerechnet; wie Bruchteile zählen, sagt das Gesetz nicht.
* **Vier Monate (§ 14 Abs 4 Z 1):** „nicht binnen vier Monaten … nicht vollständig umsetzt“ enthält ein doppeltes „nicht“. Das Modell liest
  die Bestimmung wie ihren Sinn: strafbar ist, wer nach vier Monaten nicht vollständig gerodet hat.
* **Erhöhung (§ 14 Abs 4 Z 2):** Z 2 nennt 1,2 Euro, wenn die Rodung im ersten Jahr nach Ablauf der Frist nicht vollständig erfolgt, und
  2 Euro, wenn sie nach Ablauf eines Jahres nicht vollständig erfolgt. Ob die erste Erhöhung schon mit dem Ende der Vier-Monats-Frist gilt
  oder erst am Ende des Jahres, ist offen. Gerechnet ist deshalb nur der Grundbetrag der Z 1 als Untergrenze
  (`rodungsStrafeMindestensCent`).

**Annahme:** Die Fläche liegt in Kärnten; die Landesregierung ist die Behörde (§ 9).

## Spannungen

### Keine Strafe mehr für viele nicht genutzte Pflanzgenehmigungen
**Art:** Unionsrecht

**Wortlaut:** § 14 Abs 2 bestraft, wer eine Genehmigung „nicht innerhalb ihrer Befristungsdauer zu mindestens 80 vH der genehmigten Fläche
in Anspruch nimmt“ (LKT40015119). Art 62 Abs 3 der Verordnung (EU) Nr. 1308/2013 in der Fassung der Verordnung (EU) 2026/471 (CELEX
32026R0471) schließt Verwaltungssanktionen für Wiederbepflanzungen aus, die am 18. März 2026 gültig waren oder danach erteilt wurden,
und unter Bedingungen für vor 2025 erteilte Genehmigungen zur Neuauspflanzung.

**Modell:** `nichtInanspruchnahmeStrafbar` folgt dem Unionsrecht (`unionsrechtOhneSanktion`).

**Annahme:** Kein Verzicht nach einer Verlängerung wegen höherer Gewalt in einem festgelegten Gebiet (`WeinbauLaender.Gemeinsam`, nicht
modelliert); auch dann entfiele die Sanktion.

**Gültigkeitsdauer:** Derselbe Art 62 Abs 3 neu bestimmt die Dauer selbst: Eine Genehmigung zur Neuauspflanzung gilt bis zum letzten Tag des
dritten, eine zur Wiederbepflanzung (ab 18. März 2026 erteilt oder an diesem Tag gültig) bis zum letzten Tag des achten Wirtschaftsjahres nach
dem Jahr der Erteilung. Soweit das Landesgesetz drei Jahre ab Erteilung nennt, ist das überholt; das Ende ist im Modell die Eingabe `ablauf`.

## Befunde

* **Die Kleinfläche fällt aus dem Kataster (`geringfuegig_nicht_im_kataster`):** Eine Fläche unter 500 m2 nur für den Haushalt wird
  nicht in den Weinbaukataster aufgenommen (§ 11 Abs 5); ab 500 m2 wird sie aufgenommen.
* **Das Antragsfenster 2027 schließt am 15. Februar (`antrag_endet_15_februar`):** Der 15. Februar 2027 ist ein Montag; am 16. Februar
  ist ein Antrag nach § 3 Abs 2 zu spät.
* **Die Rodungsstrafe beginnt erst nach vier Monaten (`rodung_vier_monate_dann_60_cent`):** Die Strafe nach § 14 Abs 4 Z 1 trifft nicht
  schon, wer die im Rodungsauftrag gesetzte Frist versäumt, sondern wer vier Monate danach noch nicht gerodet hat.

## Nicht modelliert

* § 1, § 2a: Ziel des Gesetzes und Bezeichnung der Weinbauriede durch Verordnung (nicht gerechnet).
* § 2 Z 3 bis 6: Begriffe (Weinbautreibende, Nachpflanzen, Schlag, Weinbauriede), ohne eigene Rechtsfolge im Modell.
* § 3 Abs 1, 3, 5 und 6: Genehmigung durch Bescheid, ungeeignete Lagen (Nordhänge, Frostgefahr), Verfahrensgemeinschaft und die
  dreijährige Befristung der Genehmigung. Die Befristung wäre eine Frist mit Ende am Jahrestag; sie bleibt ungerechnet, weil die
  Lesart wie beim Salzburger Jahresintervall noch nicht gesondert belegt ist.
* § 4 Abs 2 und 3: Wiederbepflanzung mit dem vereinfachten Verfahren und dem Ende des zweiten Weinwirtschaftsjahres. Das
  Weinwirtschaftsjahr ist in der Verordnung (EU) Nr. 1308/2013 definiert, nicht im Gesetz; nicht gerechnet.
* § 5 Abs 1 und 2: Nachpflanzen, Bewässerung und das Verbot der Vermarktung von Selbstversorgungswein (kein Zahlenwert).
* § 6: Klassifizierung der Rebsorten durch Verordnung. § 7 Abs 1 bis 3 und 5: Antrag, Versuchszwecke, Bewilligung und Kontrolle der
  Versuchspflanzungen.
* § 8: Vorstufen- und Basisanlagen zur Gewinnung von Vermehrungsgut (Rodung bis zum Ende des laufenden Weinjahres).
* § 9, § 10, § 12: Behörde, Weinbauaufsicht, Datenverarbeitung.
* § 11 Abs 1 bis 4: Weinbaukataster, Meldung der Flächen, Schläge (nur der Befund zu Abs 5 ist gerechnet).
* § 13: Liste der Rodungsgründe; der Rodungsauftrag ist der Bescheid, seine Frist eine Eingabe des Modells.
* § 14 Abs 1: Von den Tatbeständen der Z 1 bis 4 sind nur der Höchstbetrag (3 000 Euro) und der Beginn der Z 1 (§ 16 Abs 2)
  gerechnet.
  Abs 4 Z 2 (erhöhte Beträge): zwei Lesarten des Zeitpunkts, siehe oben.
* § 14 Abs 5: Subsidiarität gegenüber strengeren Verwaltungsstrafnormen (Eingabe). § 14 Abs 6: keine Ersatzfreiheitsstrafe.
* § 15: Verweise auf Bundesgesetze und EU-Verordnungen in der genannten Fassung.
* § 16 Abs 1, 3 bis 5: Außerkrafttreten des K-WG 2005, Bewilligungen nach dem alten Gesetz, Rebsorten nach der Durchführungsverordnung.

@nicht-modelliert 20000379/p1@LKT40015105: Zielbestimmung, Qualität, kein Rechtsfolge im Modell
@nicht-modelliert 20000379/p2a@LKT40015107: Bezeichnung der Weinbauriede durch Verordnung (Kammer anhören)
@nicht-modelliert 20000379/p2@LKT40015106/z3: Begriff Weinbautreibender, Eingabe als Tatsache
@nicht-modelliert 20000379/p2@LKT40015106/z4: Begriff Nachpflanzen, ohne eigene Rechtsfolge
@nicht-modelliert 20000379/p2@LKT40015106/z5: Begriff Schlag, GIS-Polygon, Unterteilung nach § 11 Abs 4
@nicht-modelliert 20000379/p2@LKT40015106/z6: Begriff Weinbauriede
@nicht-modelliert 20000379/p2@LKT40015106/t1: Einleitung der Begriffsbestimmungen
@nicht-modelliert 20000379/p3@LKT40015108/abs1: Genehmigung durch Bescheid (Ermessen der Landesregierung)
@nicht-modelliert 20000379/p3@LKT40015108/abs3: ungeeignete Lagen (Nordhänge, Frostgefahr), Eignung als Tatsache
@nicht-modelliert 20000379/p3@LKT40015108/abs5: Verfahrensgemeinschaft, Entscheidung in einem Bescheid
@nicht-modelliert 20000379/p3@LKT40015108/abs6: Befristung der Genehmigung auf drei Jahre (Frist mit Ende am Jahrestag, Lesart nicht belegt)
@nicht-modelliert 20000379/p4@LKT40015109/abs1: Wiederbepflanzung auf Antrag
@nicht-modelliert 20000379/p4@LKT40015109/abs2: vereinfachtes Verfahren, Meldung am Ende des Weinwirtschaftsjahres (Begriff aus EU-Recht)
@nicht-modelliert 20000379/p4@LKT40015109/abs3: Antrag bis zum Ende des zweiten Weinwirtschaftsjahres nach der Rodung (Begriff aus EU-Recht)
@nicht-modelliert 20000379/p5@LKT40015110/abs1: Nachpflanzen und Bewässerung zulässig (Befugnis ohne Frist)
@nicht-modelliert 20000379/p5@LKT40015110/abs2: Selbstversorgung und Verbot der Vermarktung (Verbot ohne Zahl)
@nicht-modelliert 20000379/p6@LKT40015111: Klassifizierung der Rebsorten durch Verordnung
@nicht-modelliert 20000379/p7@LKT40015112/abs1: Antrag für Versuchspflanzungen mit Angaben
@nicht-modelliert 20000379/p7@LKT40015112/abs2: Versuchszwecke (Aufzählung ohne Rechtsfolge im Modell)
@nicht-modelliert 20000379/p7@LKT40015112/abs3: Bewilligung bei glaubhaft gemachtem Zweck, Bedingungen und Auflagen (Ermessen)
@nicht-modelliert 20000379/p7@LKT40015112/abs5: jährliche Überprüfung der Versuchsanlage
@nicht-modelliert 20000379/p8@LKT40015113: Vorstufen- und Basisanlagen für Vermehrungsgut, Rodung bis Ende des Weinjahres
@nicht-modelliert 20000379/p9@LKT40015114: Behörde ist die Landesregierung (Zuständigkeit, in den Annahmen)
@nicht-modelliert 20000379/p10@LKT40015115/abs1: Überwachung, Auskunft, Begehung, Stammquerschnitte (Befugnisse)
@nicht-modelliert 20000379/p10@LKT40015115/abs2: Begehung mit Gemeindeorganen, Schonung der Interessen
@nicht-modelliert 20000379/p11@LKT40015116/abs1: Weinbaukataster nach dem integrierten Verwaltungs- und Kontrollsystem
@nicht-modelliert 20000379/p11@LKT40015116/abs2: jährliche Meldung mit dem Mehrfachantrag-Flächen
@nicht-modelliert 20000379/p11@LKT40015116/abs3: Meldung jeder Auspflanzung oder Rodung, spätestens mit dem nächsten Mehrfachantrag
@nicht-modelliert 20000379/p11@LKT40015116/abs4: Bildung der Schläge nach Rebsorte und Auspflanzungsjahr (Unterteilung unter 500 m2)
@nicht-modelliert 20000379/p12@LKT40015117: Datenverarbeitung, Übermittlung, AMA als Auftragsverarbeiter
@nicht-modelliert 20000379/p13@LKT40015118: Rodungsauftrag bei unerlaubter Pflanzung; die Frist des Auftrags ist Eingabe des Modells
@nicht-modelliert 20000379/p14@LKT40015119/abs1/satz1: Einleitungswort der Aufzählung
@nicht-modelliert 20000379/p14@LKT40015119/abs4/satz1: Einleitungswort der Aufzählung
@nicht-modelliert 20000379/p14@LKT40015119/abs1/z1: Meldepflicht nach § 7 Abs 4 oder § 11 Abs 2 oder 3 (Tatbestand; Geltungsbeginn in `meldeStrafeGiltAm`)
@nicht-modelliert 20000379/p14@LKT40015119/abs1/z2: wissentlich falsche Meldung (Vorsatz als Tatsache)
@nicht-modelliert 20000379/p14@LKT40015119/abs1/z3: Nichterfüllung von Bedingungen nach § 7 Abs 3
@nicht-modelliert 20000379/p14@LKT40015119/abs1/z4: Verweigerung der Befugnisse nach § 10 Abs 1
@nicht-modelliert 20000379/p14@LKT40015119/abs3/z1: unzulässige oder unbewilligte Pflanzung nicht klassifizierter Rebsorten (Strafrahmen nach Fläche)
@nicht-modelliert 20000379/p14@LKT40015119/abs3/z2: Pflanzung von Vermehrungsgut ohne Bewilligung nach § 8
@nicht-modelliert 20000379/p14@LKT40015119/abs4/z2: Erhöhung auf 1,20 und 2 Euro je m2 (zwei Lesarten des Zeitpunkts)
@nicht-modelliert 20000379/p14@LKT40015119/abs5: Subsidiarität gegenüber strengeren Verwaltungsstrafnormen (Eingabe)
@nicht-modelliert 20000379/p14@LKT40015119/abs6: keine Ersatzfreiheitsstrafe (kein Rechnungsergebnis)
@nicht-modelliert 20000379/p15@LKT40015120: Verweise auf AMA-Gesetz, Rebenverkehrsgesetz, Weingesetz 2009, Verordnungen der EU, DSGVO in genannter Fassung
@nicht-modelliert 20000379/p16@LKT40015121/abs1: Außerkrafttreten des K-WG 2005 am Tag des Inkrafttretens
@nicht-modelliert 20000379/p16@LKT40015121/abs3: Bewilligungen nach §§ 4 und 5 des K-WG 2005 gelten für den genannten Zeitraum
@nicht-modelliert 20000379/p16@LKT40015121/abs4: Bewilligungen nach §§ 7 und 8 des K-WG 2005 gelten weiter
@nicht-modelliert 20000379/p16@LKT40015121/abs5: Rebsorten der K-WGDV bis zur Verordnung nach § 6 Abs 2
-/

-- Modultabelle: §§ 2, 3, 7, 11, 14, 16 Kärntner Weinbaugesetz 2020 (Kleinfläche, Antragsfrist, Versuchspflanzung, Rodungsstrafe) | `geringfuegig_nicht_im_kataster`, `antrag_endet_15_februar`, `rodung_vier_monate_dann_60_cent`

namespace AustrianLawLean.KrntKWG2020.Weinbau

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung (ja nein offen und oder nicht ofBool)
open AustrianLawLean.WeinbauLaender

/-- Tag des Inkrafttretens (§ 16 Abs 1). -/
def inkrafttreten : Datum := ⟨2020, 12, 15⟩

/-- § 2 Z 1: Weingartenfläche ist eine Weinbauparzelle, die zum Inverkehrbringen bewirtschaftet wird (lit a), oder deren
Gesamtausmaß mindestens 500 m2 beträgt (lit b). @key 20000379/p2@LKT40015106/z1 -/
def weingartenflaeche (f : Flaeche) : Bool := istWeingartenflaeche f

/-- § 2 Z 2: Weingartenfläche geringfügigen Ausmaßes: weniger als 500 m2 und nur für die Selbstversorgung.
@key 20000379/p2@LKT40015106/z2 -/
def geringfuegig (f : Flaeche) : Bool := istGeringfuegig f

/-- § 11 Abs 5: Weingartenflächen geringfügigen Ausmaßes sind von der Aufnahme in den Weinbaukataster ausgenommen.
@key 20000379/p11@LKT40015116/abs5 -/
def imKatasterAufgenommen (f : Flaeche) : Bool :=
  !geringfuegig f

/-- § 3 Abs 2: Wird der Antrag auf Neuauspflanzung am Tag `t` des Jahres `jahr` in der Zeit von 15. Jänner bis 15. Februar gestellt?
`none` vor dem Antragsjahr 2021 (das Gesetz trat erst am 15. Dezember 2020 in Kraft). @key 20000379/p3@LKT40015108/abs2 -/
def antragZeit (jahr : Nat) (t : Datum) : Option Wertung :=
  if jahr < 2021 then none else some (fensterAntrag jahr t)

/-- § 3 Abs 4: Das Prioritätskriterium gilt, wenn die Gesamtfläche der Anträge 1 % der bepflanzten Fläche übersteigt. Die Reihung
setzt zusätzlich voraus, dass die Antragsteller schon eine Weingartenfläche haben (nicht Teil dieser Funktion).
@key 20000379/p3@LKT40015108/abs4 -/
def prioritaetsKriteriumGilt (antragM2 bepflanztM2 : Nat) : Bool := ueberEinProzent antragM2 bepflanztM2

/-- § 14 Abs 2: Ist die Nichtnutzung einer Genehmigung eine Verwaltungsübertretung? Nötig sind: die Befristungsdauer ist abgelaufen,
weniger als 80 vH sind in Anspruch genommen, keine höhere Gewalt, und das Unionsrecht schließt die Sanktion nicht aus
(`unionsrechtOhneSanktion`, Verordnung (EU) 2026/471). Ob das strenger in einer anderen Strafnorm steht (Abs 5), prüft die
Funktion nicht. § 14 Abs 2 nennt nur Neuauspflanzung und Wiederbepflanzung; für ein umgewandeltes Pflanzungsrecht daher höchstens `offen`.
`ablauf` ist das Ende der Gültigkeit nach Unionsrecht (Spannungen), nicht der Jahrestag. @key 20000379/p14@LKT40015119/abs2 -/
def nichtInanspruchnahmeStrafbar (art : Genehmigungsart) (erteilt ablauf : Datum) (mitgeteilt : Option Datum)
    (befristungAbgelaufen : Bool) (genehmigtM2 inAnspruchM2 : Nat) (hoehereGewalt : Wertung) : Wertung :=
  und (ofBool (befristungAbgelaufen && unterAchtzig genehmigtM2 inAnspruchM2 &&
    !unionsrechtOhneSanktion art erteilt ablauf mitgeteilt)) (und (nicht hoehereGewalt) (if art = .umgewandelt then offen else ja))

/-- § 14 Abs 2: Höchstbetrag der Geldstrafe in Cent bei `ungenutztHa` ganzen Hektar (250 Euro je Hektar). Bruchteile nicht gerechnet.
@key 20000379/p14@LKT40015119/abs2 -/
def hoechststrafeAchtzigProzentCent (ungenutztHa : Nat) : Nat := 25000 * ungenutztHa

/-- § 14 Abs 3: Strafrahmen für unzulässig ausgepflanzte Fläche: 15 bis 35 Cent je Quadratmeter, in Cent als (Untergrenze,
Obergrenze). @key 20000379/p14@LKT40015119/abs3 -/
def strafrahmenAuspflanzungCent (flaecheM2 : Nat) : Nat × Nat := (15 * flaecheM2, 35 * flaecheM2)

/-- § 7 Abs 4 Satz 1: Wurde der Abschluss des Versuchs binnen sechs Wochen gemeldet? `none` bei Abschluss vor dem Inkrafttreten.
@key 20000379/p7@LKT40015112/abs4/satz1 -/
def versuchsMeldung (abschluss meldung : Datum) : Option Wertung :=
  if Datum.lt abschluss inkrafttreten then none
  else some (Fristende.rechtzeitigAvgOderArt5 (abschluss.plusTage 42) meldung)

/-- § 7 Abs 4 Satz 2: Besteht am Tag `t` noch eine Rodungspflicht in der Frist, oder ist sie versäumt? `ja`, wenn die Rodung versäumt
ist: die Erzeugungen sind nicht ausschließlich für den Weinbauern und seine Angehörigen bestimmt, die zwei Monate sind vorbei, und
nicht vollständig gerodet. `gerodet` meint: innerhalb der Frist gerodet. `none` bei Abschluss vor dem Inkrafttreten. @key 20000379/p7@LKT40015112/abs4/satz2 -/
def versuchsRodungVersaeumt (abschluss t : Datum) (nurEigenverbrauch gerodet : Bool) : Option Wertung :=
  if Datum.lt abschluss inkrafttreten then none
  else some (und (ofBool (!nurEigenverbrauch && !gerodet))
    (nicht (Fristende.rechtzeitigMitOderOhneVerschiebung (abschluss.plusMonate 2) t)))

/-- § 14 Abs 4 Z 1: Der Rodungsauftrag (§ 13 Z 1) ist nicht binnen vier Monaten nach Ablauf der gesetzten Frist vollständig
umgesetzt. `gesetzteFrist` ist das Ende der im Auftrag gesetzten Frist; `vollstaendig` meint: innerhalb der vier Monate vollständig umgesetzt. `none`, wenn diese Frist vor dem Inkrafttreten endet.
@key 20000379/p14@LKT40015119/abs4/z1 -/
def rodungsStrafbar (gesetzteFrist t : Datum) (vollstaendig : Wertung) : Option Wertung :=
  if Datum.lt gesetzteFrist inkrafttreten then none
  else some (und (nicht (Fristende.rechtzeitigMitOderOhneVerschiebung (gesetzteFrist.plusMonate 4) t)) (nicht vollstaendig))

/-- § 14 Abs 4 Z 1: Grundbetrag der Geldstrafe für die unterlassene Rodung: 0,60 Euro je Quadratmeter, in Cent. Z 2 kann den Betrag
erhöhen (1,2 oder 2 Euro); darunter fällt er nach dem K-WG nach keiner Lesart (§ 20 VStG nicht geprüft). @key 20000379/p14@LKT40015119/abs4/z1 -/
def rodungsStrafeMindestensCent (flaecheM2 : Nat) : Nat := 60 * flaecheM2

/-- § 14 Abs 1 Z 1 und § 16 Abs 2: Steht der Tatbestand der versäumten Meldung am Tag `t` schon in Kraft? Für Meldungen nach § 11 Abs 2
oder 3 (`katasterMeldung`) ab dem 1. Jänner 2021, für die Meldung nach § 7 Abs 4 ab dem Inkrafttreten des Gesetzes.
@key 20000379/p16@LKT40015121/abs2 -/
def meldeStrafeGiltAm (katasterMeldung : Bool) (t : Datum) : Bool :=
  Datum.le (if katasterMeldung then ⟨2021, 1, 1⟩ else inkrafttreten) t

/-- § 14 Abs 1 Schlussteil: Höchstbetrag der Geldstrafe für die Tatbestände des Abs 1 (hier: versäumte Meldung), in Cent: 3 000 Euro.
`none`, solange der Tatbestand nicht gilt (§ 16 Abs 2, `meldeStrafeGiltAm`). @key 20000379/p14@LKT40015119/abs1/s1 -/
def meldeStrafeHoechstensCent (katasterMeldung : Bool) (t : Datum) : Option Nat :=
  if meldeStrafeGiltAm katasterMeldung t then some 300000 else none

example : meldeStrafeHoechstensCent true ⟨2021, 1, 1⟩ = some 300000 := rfl
example : meldeStrafeHoechstensCent true ⟨2020, 12, 31⟩ = none := rfl
example : meldeStrafeHoechstensCent false ⟨2020, 12, 15⟩ = some 300000 := rfl
example : meldeStrafeHoechstensCent false ⟨2020, 12, 14⟩ = none := rfl

/-! ## Beispiele und Sätze -/

example : weingartenflaeche ⟨499, false, true⟩ = false := rfl
example : weingartenflaeche ⟨500, false, true⟩ = true := rfl
example : geringfuegig ⟨499, false, true⟩ = true := rfl
example : geringfuegig ⟨500, false, true⟩ = false := rfl
example : imKatasterAufgenommen ⟨499, false, true⟩ = false := rfl
example : imKatasterAufgenommen ⟨100, true, false⟩ = true := rfl
example : antragZeit 2020 ⟨2020, 2, 1⟩ = none := rfl
example : antragZeit 2027 ⟨2027, 1, 14⟩ = some nein := rfl
example : antragZeit 2027 ⟨2027, 1, 15⟩ = some ja := rfl
example : prioritaetsKriteriumGilt 100 10000 = false := rfl
example : prioritaetsKriteriumGilt 101 10000 = true := rfl
example : nichtInanspruchnahmeStrafbar .neuauspflanzung ⟨2025, 3, 1⟩ ⟨2028, 7, 31⟩ none true 10000 7999 nein = ja := rfl
example : nichtInanspruchnahmeStrafbar .neuauspflanzung ⟨2025, 3, 1⟩ ⟨2028, 7, 31⟩ none true 10000 8000 nein = nein := rfl
example : nichtInanspruchnahmeStrafbar .neuauspflanzung ⟨2025, 3, 1⟩ ⟨2028, 7, 31⟩ none false 10000 0 nein = nein := rfl
example : nichtInanspruchnahmeStrafbar .neuauspflanzung ⟨2025, 3, 1⟩ ⟨2028, 7, 31⟩ none true 10000 0 ja = nein := rfl
example : nichtInanspruchnahmeStrafbar .neuauspflanzung ⟨2025, 3, 1⟩ ⟨2028, 7, 31⟩ none true 10000 0 offen = offen := rfl
example : nichtInanspruchnahmeStrafbar .wiederbepflanzung ⟨2023, 5, 1⟩ ⟨2026, 7, 31⟩ none true 10000 0 nein = nein := rfl
example : nichtInanspruchnahmeStrafbar .wiederbepflanzung ⟨2022, 5, 1⟩ ⟨2025, 7, 31⟩ none true 10000 0 nein = ja := rfl
example : hoechststrafeAchtzigProzentCent 2 = 50000 := rfl
example : strafrahmenAuspflanzungCent 100 = (1500, 3500) := rfl
example : versuchsMeldung ⟨2027, 3, 1⟩ ⟨2027, 4, 12⟩ = some ja := by decide +kernel
example : versuchsMeldung ⟨2027, 3, 1⟩ ⟨2027, 4, 13⟩ = some nein := by decide +kernel
example : versuchsMeldung ⟨2020, 12, 14⟩ ⟨2020, 12, 20⟩ = none := rfl
example : versuchsRodungVersaeumt ⟨2027, 3, 3⟩ ⟨2027, 5, 4⟩ false false = some ja := by decide +kernel
example : versuchsRodungVersaeumt ⟨2027, 3, 3⟩ ⟨2027, 5, 4⟩ true false = some nein := by decide +kernel
example : versuchsRodungVersaeumt ⟨2027, 3, 3⟩ ⟨2027, 5, 4⟩ false true = some nein := by decide +kernel
example : versuchsRodungVersaeumt ⟨2027, 3, 3⟩ ⟨2027, 5, 3⟩ false false = some nein := by decide +kernel
/-- Zwei Monate nach dem 2. März 2027 ist Sonntag, 2. Mai: Am Montag, 3. Mai, ist offen, ob die Frist schon vorbei ist. -/
example : versuchsRodungVersaeumt ⟨2027, 3, 2⟩ ⟨2027, 5, 3⟩ false false = some offen := by decide +kernel
example : versuchsRodungVersaeumt ⟨2020, 12, 14⟩ ⟨2021, 5, 2⟩ false false = none := rfl
example : rodungsStrafbar ⟨2027, 3, 12⟩ ⟨2027, 7, 13⟩ nein = some ja := by decide +kernel
example : rodungsStrafbar ⟨2027, 3, 12⟩ ⟨2027, 7, 12⟩ nein = some nein := by decide +kernel
example : rodungsStrafbar ⟨2027, 3, 12⟩ ⟨2027, 7, 13⟩ ja = some nein := by decide +kernel
example : rodungsStrafbar ⟨2027, 3, 12⟩ ⟨2027, 7, 13⟩ offen = some offen := by decide +kernel
/-- Vier Monate nach dem 10. März 2027 ist Samstag, 10. Juli: Am Sonntag, 11. Juli, ist offen, ob die Frist schon vorbei ist. -/
example : rodungsStrafbar ⟨2027, 3, 10⟩ ⟨2027, 7, 11⟩ nein = some offen := by decide +kernel
example : rodungsStrafbar ⟨2020, 12, 14⟩ ⟨2021, 7, 11⟩ nein = none := rfl
example : rodungsStrafeMindestensCent 1000 = 60000 := rfl
example : meldeStrafeGiltAm true ⟨2020, 12, 31⟩ = false := rfl
example : meldeStrafeGiltAm true ⟨2021, 1, 1⟩ = true := rfl
example : meldeStrafeGiltAm false ⟨2020, 12, 31⟩ = true := rfl
example : meldeStrafeGiltAm false ⟨2020, 12, 14⟩ = false := rfl

/-! ## Befunde -/

/-- Höhere Gewalt nimmt die Strafbarkeit der nicht genutzten Genehmigung weg, wie weit die Nutzung auch zurückbleibt
(§ 14 Abs 2). -/
theorem hoehere_gewalt_befreit (art : Genehmigungsart) (e abl : Datum) (m : Option Datum) (a : Bool) (g i : Nat) :
    nichtInanspruchnahmeStrafbar art e abl m a g i ja = nein := by
  unfold nichtInanspruchnahmeStrafbar
  cases a && unterAchtzig g i && !unionsrechtOhneSanktion art e abl m <;> rfl

example : nichtInanspruchnahmeStrafbar .neuauspflanzung ⟨2025, 3, 1⟩ ⟨2028, 7, 31⟩ none true 20000 100 ja = nein :=
  hoehere_gewalt_befreit _ _ _ _ _ _ _

/-- Eine Fläche unter 500 m2 nur für den Haushalt fällt aus dem Weinbaukataster (§ 11 Abs 5), die mit 500 m2 nicht. -/
theorem geringfuegig_nicht_im_kataster :
    imKatasterAufgenommen ⟨499, false, true⟩ = false ∧ imKatasterAufgenommen ⟨500, false, true⟩ = true :=
  ⟨rfl, rfl⟩

/-- Der Antrag nach § 3 Abs 2 ist am 15. Februar 2027 (Montag) noch rechtzeitig, am 16. Februar nicht. -/
theorem antrag_endet_15_februar :
    antragZeit 2027 ⟨2027, 2, 15⟩ = some ja ∧ antragZeit 2027 ⟨2027, 2, 16⟩ = some nein := ⟨rfl, rfl⟩

/-- Endet die gesetzte Frist am 12. März 2027, ist erst ab 13. Juli 2027 strafbar, wer nicht fertig gerodet hat; der Grundbetrag ist 0,60 Euro je Quadratmeter. -/
theorem rodung_vier_monate_dann_60_cent :
    rodungsStrafbar ⟨2027, 3, 12⟩ ⟨2027, 7, 12⟩ nein = some nein ∧ rodungsStrafbar ⟨2027, 3, 12⟩ ⟨2027, 7, 13⟩ nein = some ja ∧
      rodungsStrafeMindestensCent 1 = 60 := by
  refine ⟨by decide +kernel, by decide +kernel, rfl⟩

end AustrianLawLean.KrntKWG2020.Weinbau
