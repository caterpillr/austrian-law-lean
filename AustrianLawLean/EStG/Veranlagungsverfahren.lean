import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.EStG.Veranlagung

/-!
# Erstattungsveranlagung, Steuererklärung, Vorauszahlungen und Anrechnung (§§ 40, 43 bis 46 EStG 1988)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, EStG 1988 (Gesetzesnummer `10004570`): § 40 (`NOR40124309`), § 43 (`NOR40105842`), § 44 (`NOR40263367`), § 45 (`NOR40174045`), § 46 (`NOR40246167`).

Dieses Modul rechnet die Verfahrensvorschriften nach, die auf die Veranlagung folgen: die Veranlagung ohne Einkommen zur Erstattung des Alleinverdiener- oder Alleinerzieherabsetzbetrags (§ 40), die Beilagen zur Steuererklärung (§ 44), die Vorauszahlungen mit Bemessung, Zuschlag, Terminen und Fristen (§ 45) und die Anrechnung von Vorauszahlungen und Steuerabzügen samt Gutschrift (§ 46). Die Tatbestände der Pflichtveranlagung, die Antragsveranlagung und die antragslose Veranlagung (§ 41) stehen in `EStG.Veranlagung`; § 41 gehört zu diesem Paket, ist aber dort schon abgedeckt. Die Steuererklärung der Gesellschaften (§ 43) ist reine Verfahrensvorschrift. Der Gesetzeskopf (§ 0) und die Paragraphen bis § 23 gehören zum ersten Paket der Einkommensteuer (`EStG.Gesetzeskopf` und weitere dort).

Zitate:
* **§ 40 EStG 1988:**
  * § 40 Satz 1: „Eine Veranlagung nach § 39 erfolgt auch bei Steuerpflichtigen, die kein Einkommen, aber Anspruch auf den Alleinverdienerabsetzbetrag oder auf den Alleinerzieherabsetzbetrag haben und die Erstattung dieses Absetzbetrages beantragen.“
  * § 40 Satz 2: „Der Antrag kann innerhalb von fünf Jahren ab dem Ende des jeweiligen Veranlagungszeitraums gestellt werden.“
* **§ 43 EStG 1988:**
  * § 43 Abs 1: „Die zur Geschäftsführung oder Vertretung einer Gesellschaft oder Gemeinschaft befugten Personen sind, wenn die Einkünfte festzustellen sind (§ 188 BAO), verpflichtet, eine Steuererklärung zur Feststellung der Einkünfte der einzelnen Beteiligten abzugeben.“
  * § 43 Abs 2 Satz 1: „Die Übermittlung der Steuererklärung hat elektronisch zu erfolgen.“
  * § 43 Abs 2 Satz 2: „Ist die elektronische Übermittlung der Steuererklärung mangels technischer Voraussetzungen unzumutbar, hat die Übermittlung der Steuererklärung unter Verwendung des amtlichen Vordrucks zu erfolgen.“
  * § 43 Abs 2 Satz 3: „Der Bundesminister für Finanzen wird ermächtigt, den Inhalt und das Verfahren der elektronischen Übermittlung der Steuererklärung mit Verordnung festzulegen.“
  * § 43 Abs 2 Satz 4: „In der Verordnung kann vorgesehen werden, dass sich die zur Übermittlung verpflichteten Personen einer bestimmten geeigneten öffentlich-rechtlichen oder privatrechtlichen Übermittlungsstelle zu bedienen haben.“
* **§ 44 EStG 1988:**
  * § 44 Abs 1 Satz 1: „Wer Bücher führt und regelmäßig Abschlüsse macht, muss anlässlich der Einreichung der Steuererklärung der Abgabenbehörde eine Abschrift der Vermögensübersicht (Jahresabschluss, Bilanz) und der Gewinn- und Verlustrechnung vorlegen.“
  * § 44 Abs 1 Satz 2: „Diese müssen auf dem Zahlenwerk der Buchführung beruhen.“
  * § 44 Abs 2: „Beträge, die in den Übersichten nicht den steuerlichen Erfordernissen entsprechen, sind durch geeignete Zusätze oder Anmerkungen diesen anzupassen, wenn nicht eine besondere Übersicht mit dem Zusatz … für steuerliche Zwecke … beigefügt wird.“
  * § 44 Abs 3: „Liegen Jahresberichte (Geschäftsberichte) oder Treuhandberichte (Wirtschaftsprüfungsberichte) vor, so müssen diese anlässlich der Einreichung der Steuererklärung der Abgabenbehörde vorgelegt werden.“
  * § 44 Abs 4: „Wer den Gewinn gemäß § 4 Abs. 3 ermittelt, muss nach der in der Steuererklärung vorgesehenen gruppenweisen Gliederung die Betriebseinnahmen und Betriebsausgaben ausweisen.“
  * § 44 Abs 5: „Wer Einkünfte aus Vermietung und Verpachtung erzielt, muss nach der in der Steuererklärung vorgesehenen gruppenweisen Gliederung die Einnahmen und Werbungskosten ausweisen.“
  * § 44 Abs 6: „Hat eine natürliche Person, eine Personengesellschaft oder eine juristische Person, die geschäftsmäßig Hilfe in Steuersachen leistet, bei der Anfertigung der Anlagen (Abs. 1 bis 5) mitgewirkt, so sind ihr Name und ihre Anschrift in der Steuererklärung anzugeben.“
  * § 44 Abs 7: „In der Einkommensteuererklärung ist die Sozialversicherungsnummer anzuführen.“
  * § 44 Abs 8 Satz 1: „Der Bundesminister für Finanzen wird ermächtigt, die Übermittlung der in Abs. 1 und 3 genannten Unterlagen auf elektronischem Weg vorzusehen.“
  * § 44 Abs 8 Satz 2: „Inhalt und Verfahren der elektronischen Übermittlung sind mit Verordnung festzulegen.“
  * § 44 Abs 8 Satz 3: „In der Verordnung kann vorgesehen werden, dass sich der Steuerpflichtige einer bestimmten geeigneten öffentlich-rechtlichen oder privatrechtlichen Übermittlungsstelle zu bedienen hat.“
  * § 44 Abs 8 Satz 4: „Im Fall einer der Verordnung entsprechenden elektronischen Übermittlung müssen die genannten Unterlagen der Abgabenbehörde anlässlich der Einreichung der Steuererklärung nicht vorgelegt werden.“
* **§ 45 EStG 1988:**
  * § 45 Abs 1 Satz 1: „Der Steuerpflichtige hat auf die Einkommensteuer nach dem allgemeinen Steuertarif und nach einem besonderen Steuersatz gemäß § 27a Vorauszahlungen zu entrichten.“
  * § 45 Abs 1 Satz 2: „Vorauszahlungen sind auf volle Euro abzurunden.“
  * § 45 Abs 1 Satz 3: „Für Lohnsteuerpflichtige sind Vorauszahlungen nur in den Fällen des § 41 Abs. 1 Z 1 und 2 festzusetzen.“
  * § 45 Abs 1 Satz 4: „Die Vorauszahlung für ein Kalenderjahr wird wie folgt berechnet:“
  * § 45 Abs 1 Strich 1: „Einkommensteuerschuld für das letztveranlagte Kalenderjahr abzüglich der Beträge gemäß § 46 Abs. 1 Z 2 und Z 3.“
  * § 45 Abs 1 Strich 2: „Der so ermittelte Betrag wird, wenn die Vorauszahlung erstmals für das dem Veranlagungszeitraum folgende Kalenderjahr wirkt, um 4%, wenn sie erstmals für ein späteres Kalenderjahr wirkt, um weitere 5% für jedes weitere Jahr erhöht.“
  * § 45 Abs 1 Schlussteil Satz 1: „Scheiden Einkünfte, die der Veranlagung zugrunde gelegt wurden, für den Vorauszahlungszeitraum infolge gesetzlicher Maßnahmen aus der Besteuerung aus, kann die Vorauszahlung pauschal mit einem entsprechend niedrigeren Betrag festgesetzt werden.“
  * § 45 Abs 1 Schlussteil Satz 2: „Vorauszahlungen, deren Jahresbetrag 300 Euro nicht übersteigen würde, sind mit Null festzusetzen.“
  * § 45 Abs 2: „Die Vorauszahlungen sind zu je einem Viertel am 15. Februar, 15. Mai, 15. August und 15. November zu leisten.“
  * § 45 Abs 3 Satz 1: „Bereits fällig gewordene oder innerhalb eines Monates ab Bekanntgabe einer Erhöhung der Vorauszahlungen fällig werdende Vorauszahlungsteilbeträge werden durch eine Änderung in der Höhe der Vorauszahlung (Abs. 1) nicht berührt.“
  * § 45 Abs 3 Satz 2: „Der Unterschiedsbetrag ist, sofern er nicht eine Gutschrift ergibt, erst bei Fälligkeit des nächsten Vorauszahlungsteilbetrages auszugleichen (Ausgleichsviertel).“
  * § 45 Abs 3 Satz 3: „Nach dem 30. September darf das Finanzamt Bescheide über die Änderung der Vorauszahlung für das laufende Kalenderjahr nicht mehr erlassen; dies gilt nicht für Bescheide auf Grund eines Antrages, den der Steuerpflichtige bis zum 30. September gestellt hat, sowie für eine Änderung in einem Rechtsmittelverfahren.“
  * § 45 Abs 3 Satz 4: „Erfolgt die Bekanntgabe von Bescheiden über die Erhöhung oder die erstmalige Festsetzung der Vorauszahlung nach dem 15. Oktober, dann ist der Unterschiedsbetrag (der Jahresbetrag der Vorauszahlung) innerhalb eines Monates nach Bekanntgabe des Bescheides zu entrichten.“
  * § 45 Abs 4 Satz 1: „Das Finanzamt kann die Vorauszahlung der Steuer anpassen, die sich für das laufende Kalenderjahr voraussichtlich ergeben wird.“
  * § 45 Abs 4 Satz 2: „Dabei ist Abs. 3 anzuwenden.“
  * § 45 Abs 4 Satz 3: „Scheiden Einkünfte, die der Veranlagung zugrunde gelegt wurden, für den Vorauszahlungszeitraum infolge gesetzlicher Maßnahmen aus der Besteuerung aus, so kann die Vorauszahlung pauschal entsprechend angepaßt werden.“
  * § 45 Abs 4 Satz 4: „Dabei sind Abs. 1 und Abs. 3 anzuwenden.“
  * § 45 Abs 5: „Ist ein Steuerpflichtiger von Katastrophenschäden (insbesondere Hochwasser-, Erdrutsch-, Vermurungs- und Lawinenschäden) betroffen, kann ein Antrag auf eine Änderung der Vorauszahlung abweichend von Abs. 3 bis zum 31. Oktober gestellt werden.“
* **§ 46 EStG 1988:**
  * § 46 Abs 1 Satz 1: „Auf die Einkommensteuerschuld werden angerechnet:“
  * § 46 Abs 1 Z 1: „Die für den Veranlagungszeitraum festgesetzten Vorauszahlungen,“
  * § 46 Abs 1 Z 2: „die besondere Vorauszahlung gemäß § 30b Abs. 4 und die Immobilienertragsteuer gemäß § 30b Abs. 1, soweit sie auf veranlagte Einkünfte entfällt,“
  * § 46 Abs 1 Z 3: „die durch Steuerabzug einbehaltenen Beträge, soweit sie auf veranlagte Einkünfte entfallen,“
  * § 46 Abs 1 Z 4: „bei unbeschränkt Steuerpflichtigen die durch Steuerabzug vom Arbeitslohn (Lohnsteuer) einbehaltenen Beträge, die auf jenen Teil des Arbeitslohns entfallen, der bei der Berechnung der Einkommensteuer unter Berücksichtigung eines Abkommens zur Vermeidung der Doppelbesteuerung oder einer Maßnahme gemäß § 48 Abs. 5 BAO aus der inländischen Steuerbemessungsgrundlage auszuscheiden ist.“
  * § 46 Abs 1 Schlussteil: „Lohnsteuer, die im Haftungsweg (§ 82) beim Arbeitgeber nachgefordert wurde, ist nur insoweit anzurechnen, als sie dem Arbeitgeber vom Arbeitnehmer ersetzt wurde.“
  * § 46 Abs 2: „Ist die Einkommensteuerschuld kleiner als die Summe der Beträge, die nach Abs. 1 anzurechnen sind, so wird der Unterschiedsbetrag gutgeschrieben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 40 (0 Treffer), § 43 (0 Treffer), § 44 (0 Treffer), § 45 (0 Treffer), § 46 (0 Treffer), § 47 (0 Treffer), § 48 (0 Treffer); § 41 (1 Treffer, in `EStG.Veranlagung` modelliert). Nicht abgefragt: VwGH und VfGH.

* § 41, OGH **RS0123500** (`ECLI:AT:OGH0002:2008:RS0123500`, 7Ob97/08b; 2008-05-15): »Der Unterhaltspflichtige ist darauf anzuspannen, eine Arbeitnehmerveranlagung zwecks Lohnsteuerrückvergütung - ungeachtet der fünfjährigen Frist des § 41 Abs 2 EStG 1988 - jährlich zu beantragen.« Einordnung: betrifft § 41 Abs 2 (Antragsveranlagung) und das Unterhaltsrecht: Die Frist von fünf Jahren ist an sich lang, der Unterhaltspflichtige ist aber anzuspannen, die Arbeitnehmerveranlagung jährlich zu beantragen. Das ändert die Rechenregel der Frist (`Veranlagung.antragRechtzeitig`, hier auch für § 40 verwendet) nicht; es ist eine Obliegenheit nach Unterhaltsrecht, kein Inhalt des Einkommensteuergesetzes. Nicht modelliert.

## Spannungen

Keine belegten Spannungen zwischen Wortlaut und Rechtsprechung in den modellierten Teilen.

## Befunde

* § 40 verweist für die Frist nicht auf § 41 Abs 2, wiederholt aber dessen Wortlaut („innerhalb von fünf Jahren ab dem Ende des jeweiligen Veranlagungszeitraums“); beide Fristen fallen zusammen (`erstattungsveranlagung_beispiele`).
* **Ob die 300-Euro-Grenze vor oder nach dem Abrunden gilt, sagt der Wortlaut nicht (Offenes Recht Befund 16).** Abs 1 Satz 2 rundet auf volle Euro ab, der Schlussteil setzt Vorauszahlungen, deren Jahresbetrag 300 Euro nicht übersteigen würde, mit null fest. Ein Jahresbetrag von 300,0088 Euro ist vor dem Abrunden über, danach gleich 300 Euro. Die Lesarten weichen ab genau dann, wenn der ungerundete Betrag über 300 und unter 301 Euro liegt (`vorauszahlung_lesarten_weichen_ab_gdw`); das Ergebnis ist dort offen. **EStR 2000 Rz 7561** (Register-Id `bmf-findok/estr-2000/rz-7561`): „Die 300 Euro-Grenze ist unter Berücksichtigung der Zuschläge (4% bzw. 5%) zu ermitteln.“ Die Randzahl sagt zum Abrunden nichts. Für Abstand 0 (Vorauszahlung wirkt schon im Veranlagungsjahr) nennt das Gesetz keinen Zuschlag; das Ergebnis ist `none`. VwGH: Rechtssätze zu § 45 mit dem Suchwort 300, keine Treffer (abgefragt am 28. Dezember 2026).
* Die Rangfolge von Zuschlag und Abzug bleibt offen: Das Gesetz zieht die Beträge nach § 46 Abs 1 Z 2 und 3 vor dem Zuschlag ab (erster Strich vor zweitem); das Modell folgt dem.
* Wer nach dem 30. September keinen Antrag gestellt hat, kann nur noch bei Katastrophenschäden bis 31. Oktober eine Änderung verlangen, nach dem 31. Oktober nicht mehr (`fristen_beispiele`).

**Annahmen:** Beträge sind ganze Cent. Der Zuschlag nach § 45 Abs 1 (4 %, dann je weiteres Jahr 5 %) ist als Summe der Prozentsätze gelesen (nicht verzinseszinst). Das Ausgleichsviertel (§ 45 Abs 3 Satz 2) ist als Unterschied zwischen k Vierteln des neuen und des alten Jahresbetrags gelesen (Lesart; der Text nennt die Rechnung nicht). Die Aufteilung des Jahresbetrags in vier Viertel lässt einen Rest bei der Division durch vier dem vierten Teilbetrag zufallen; das Gesetz sagt nur „je einem Viertel“. Die Haftungslohnsteuer nach § 46 Abs 1 letzter Satz wird zur Summe der anrechenbaren Beträge gezählt. Alle Beträge (Schuld, Anrechnungen, Basis) sind Eingabe; die Zuordnung eines Steuerabzugs zu veranlagten Einkünften ist Sache des Aufrufers.

## Nicht modelliert

* @nicht-modelliert p43/abs1: Pflicht der zur Geschäftsführung oder Vertretung befugten Personen, bei Feststellung der Einkünfte nach § 188 BAO eine Steuererklärung abzugeben: Pflicht zur Abgabe einer Erklärung ohne Rechenregel.
* @nicht-modelliert p43/abs2: Form der Steuererklärung (elektronisch, ersatzweise Vordruck) und Verordnungsermächtigung: Form- und Ermächtigungsvorschriften.
* @nicht-modelliert p43/abs3: Anmerkung: Absatz aufgehoben, kein Normtext.
* @nicht-modelliert p44/abs1/satz2: Der Abschluss muss auf dem Zahlenwerk der Buchführung beruhen: Qualitätsanforderung an die Unterlagen, kein Rechenschritt.
* @nicht-modelliert p44/abs2: Anpassung nicht steuerlicher Beträge durch Zusätze oder eine besondere Übersicht „für steuerliche Zwecke“: Darstellungsvorschrift.
* @nicht-modelliert p44/abs4: Gruppenweise Gliederung von Betriebseinnahmen und Betriebsausgaben bei Einnahmen-Ausgaben-Rechnung: Gliederungsvorschrift nach der Steuererklärung.
* @nicht-modelliert p44/abs5: Gruppenweise Gliederung bei Einkünften aus Vermietung und Verpachtung: Gliederungsvorschrift.
* @nicht-modelliert p44/abs6: Angabe von Name und Anschrift mitwirkender Steuerhelfer: Angabepflicht.
* @nicht-modelliert p44/abs7: Sozialversicherungsnummer in der Einkommensteuererklärung: Angabepflicht.
* @nicht-modelliert p44/abs8/satz1: Ermächtigung des Bundesministers für Finanzen zur elektronischen Übermittlung der Unterlagen: Verordnungsermächtigung.
* @nicht-modelliert p44/abs8/satz2: Inhalt und Verfahren der elektronischen Übermittlung mit Verordnung: Verweis auf Verordnung.
* @nicht-modelliert p44/abs8/satz3: Verordnung kann Übermittlungsstelle vorsehen: Verordnungsermächtigung.
* @nicht-modelliert p46/abs3: Anmerkung: Absatz aufgehoben, kein Normtext.
* @nicht-modelliert p45/abs1/s1/satz1: Pauschal niedrigere Vorauszahlung, wenn Einkünfte durch gesetzliche Maßnahmen ausscheiden: Ermessensentscheidung des Finanzamts („kann“) ohne Rechenregel.
* @nicht-modelliert p45/abs4: Anpassung der Vorauszahlung an die voraussichtliche Steuer des laufenden Jahres: Ermessensvorschrift des Finanzamts („kann“), verweist auf Abs 3 und Abs 1, die modelliert sind.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 40, 43 bis 46 EStG 1988 | `zahllast_oder_gutschrift`, `saldo`, `vorauszahlung_beispiele`, `fristen_beispiele`

namespace AustrianLawLean.EStG.Veranlagungsverfahren

open AustrianLawLean.Grundlagen (Datum)

/-! ## § 40: Veranlagung zur Erstattung des Alleinverdiener- oder Alleinerzieherabsetzbetrags -/

/-- § 40 Satz 1 und 2: Eine Veranlagung nach § 39 erfolgt auch bei Steuerpflichtigen ohne Einkommen,
    die Anspruch auf den Alleinverdiener- oder den Alleinerzieherabsetzbetrag haben und dessen
    Erstattung beantragen; der Antrag ist „innerhalb von fünf Jahren ab dem Ende des jeweiligen
    Veranlagungszeitraums“ zu stellen. Die Frist ist dieselbe wie bei der Antragsveranlagung
    (`Veranlagung.antragRechtzeitig`).
    @key p40/t1/satz1, p40/t1/satz2 -/
def erstattungsveranlagung (keinEinkommen anspruchAvabOderAeab erstattungBeantragt : Bool)
    (veranlagungsjahr antragsjahr : Nat) : Bool :=
  keinEinkommen && anspruchAvabOderAeab && erstattungBeantragt &&
    Veranlagung.antragRechtzeitig veranlagungsjahr antragsjahr

/-- Die Frist des § 40 ist die des § 41 Abs 2: Das Veranlagungsjahr 2021 ist mit einem Antrag im Jahr
    2026 noch rechtzeitig, das Jahr 2020 nicht mehr. Jede einzelne Voraussetzung ist nötig. -/
theorem erstattungsveranlagung_beispiele :
    erstattungsveranlagung true true true 2021 2026 = true ∧
    erstattungsveranlagung true true true 2020 2026 = false ∧
    erstattungsveranlagung false true true 2021 2026 = false ∧
    erstattungsveranlagung true false true 2021 2026 = false ∧
    erstattungsveranlagung true true false 2021 2026 = false := by
  decide

/-! ## § 46: Anrechnung auf die Einkommensteuerschuld -/

/-- Die nach § 46 Abs 1 anrechenbaren Beträge in Cent. -/
structure Anrechnung where
  /-- Z 1: die für den Veranlagungszeitraum festgesetzten Vorauszahlungen. -/
  vorauszahlungenCent : Nat := 0
  /-- Z 2: besondere Vorauszahlung (§ 30b Abs 4) und Immobilienertragsteuer (§ 30b Abs 1), soweit sie auf
      veranlagte Einkünfte entfällt. -/
  immoEStCent : Nat := 0
  /-- Z 3: durch Steuerabzug einbehaltene Beträge, soweit sie auf veranlagte Einkünfte entfallen. -/
  steuerabzugCent : Nat := 0
  /-- Z 4: Lohnsteuer, die auf den Teil des Arbeitslohns entfällt, der wegen eines
      Doppelbesteuerungsabkommens oder einer Maßnahme nach § 48 Abs 5 BAO auszuscheiden ist. -/
  lohnsteuerZ4Cent : Nat := 0
  /-- Im Haftungsweg (§ 82) beim Arbeitgeber nachgeforderte Lohnsteuer. -/
  haftungNachgefordertCent : Nat := 0
  /-- Davon hat der Arbeitnehmer dem Arbeitgeber ersetzt. -/
  haftungErsetztCent : Nat := 0

/-- Abs 1 letzter Satz: Haftungslohnsteuer „ist nur insoweit anzurechnen, als sie dem Arbeitgeber vom
    Arbeitnehmer ersetzt wurde“; mehr als nachgefordert kann nicht angerechnet werden.
    @key p46/abs1/s1 -/
def haftungAnrechenbarCent (a : Anrechnung) : Nat := min a.haftungNachgefordertCent a.haftungErsetztCent

/-- Abs 1 Satz 1, Z 1 bis 4: die Summe aller anrechenbaren Beträge. Die Haftungslohnsteuer zählt wie
    die Lohnsteuer nach Z 4 mit (Lesart: der Satz am Ende des Absatzes bezieht sich auf Lohnsteuer
    jeder Art).
    @key p46/abs1/satz1, p46/abs1/z1, p46/abs1/z2, p46/abs1/z3, p46/abs1/z4 -/
def angerechnetCent (a : Anrechnung) : Nat :=
  a.vorauszahlungenCent + a.immoEStCent + a.steuerabzugCent + a.lohnsteuerZ4Cent + haftungAnrechenbarCent a

/-- Die nach der Anrechnung verbleibende Zahllast in Cent (null bei Überhang). -/
def zahllastCent (schuldCent : Nat) (a : Anrechnung) : Nat := schuldCent - angerechnetCent a

/-- Abs 2: Ist die Einkommensteuerschuld kleiner als die Summe der anzurechnenden Beträge, „so wird der
    Unterschiedsbetrag gutgeschrieben“.
    @key p46/abs2 -/
def gutschriftCent (schuldCent : Nat) (a : Anrechnung) : Nat := angerechnetCent a - schuldCent

/-- Zahllast und Gutschrift schließen einander aus. -/
theorem zahllast_oder_gutschrift (schuld : Nat) (a : Anrechnung) :
    zahllastCent schuld a = 0 ∨ gutschriftCent schuld a = 0 := by
  unfold zahllastCent gutschriftCent
  omega

/-- Eine Gutschrift gibt es genau dann, wenn die Schuld kleiner als die Summe der Anrechnungsbeträge
    ist (Wortlaut des Abs 2). -/
theorem gutschrift_genau_bei_ueberhang (schuld : Nat) (a : Anrechnung) :
    0 < gutschriftCent schuld a ↔ schuld < angerechnetCent a := by
  unfold gutschriftCent
  omega

/-- Bei Schuld und Anrechnung bleibt der Saldo erhalten: Schuld plus Gutschrift ist Anrechnung plus
    Zahllast. -/
theorem saldo (schuld : Nat) (a : Anrechnung) :
    schuld + gutschriftCent schuld a = angerechnetCent a + zahllastCent schuld a := by
  unfold gutschriftCent zahllastCent
  omega

/-- Haftungslohnsteuer zählt nur in Höhe des Ersatzes: 1 000 Euro nachgefordert, 400 Euro ersetzt:
    400 Euro; ohne Ersatz nichts; mehr Ersatz als Nachforderung erhöht nichts. -/
theorem haftung_nur_soweit_ersetzt :
    haftungAnrechenbarCent { haftungNachgefordertCent := 100000, haftungErsetztCent := 40000 } = 40000 ∧
    haftungAnrechenbarCent { haftungNachgefordertCent := 100000, haftungErsetztCent := 0 } = 0 ∧
    haftungAnrechenbarCent { haftungNachgefordertCent := 100000, haftungErsetztCent := 150000 } = 100000 := by
  decide

/-- Beispiel: Schuld 5 000 Euro, Vorauszahlungen 3 000 Euro, Immobilienertragsteuer 1 000 Euro,
    Steuerabzug 500 Euro: Zahllast 500 Euro. Bei Vorauszahlungen von 6 000 Euro: Gutschrift 500 Euro
    (3 000 + 1 000 + 500 sind 4 500 Euro). -/
theorem anrechnung_beispiel :
    let a : Anrechnung := { vorauszahlungenCent := 300000, immoEStCent := 100000, steuerabzugCent := 50000 }
    zahllastCent 500000 a = 0 + 50000 ∧ gutschriftCent 500000 a = 0 ∧
    gutschriftCent 400000 a = 50000 ∧ zahllastCent 400000 a = 0 := by
  decide

/-! ## § 45: Vorauszahlungen -/

/-- Abs 1 Satz 3: Für Lohnsteuerpflichtige sind Vorauszahlungen „nur in den Fällen des § 41 Abs 1 Z 1
    und 2“ festzusetzen, also bei anderen Einkünften über 730 Euro oder bei gleichzeitigem
    Bezug von zwei lohnsteuerpflichtigen Einkünften.
    @key p45/abs1/satz3 -/
def festzusetzen (lohnsteuerpflichtig : Bool) (t : Veranlagung.Tatbestaende) : Bool :=
  !lohnsteuerpflichtig || Veranlagung.z1 t || t.gleichzeitigGesondert

/-- Abs 1 Satz 4, erster Strich: Die Bemessung beginnt mit der Einkommensteuerschuld des letztveranlagten
    Jahres „abzüglich der Beträge gemäß § 46 Abs. 1 Z 2 und Z 3“ (Cent; bei Überhang null).
    @key p45/abs1/satz4, p45/abs1/strich1 -/
def vorauszahlungBasisCent (schuldCent : Nat) (a : Anrechnung) : Nat :=
  schuldCent - (a.immoEStCent + a.steuerabzugCent)

/-- Abs 1 Satz 4, zweiter Strich: Der Zuschlag in Prozent. Wirkt die Vorauszahlung erstmals für das auf den
    Veranlagungszeitraum folgende Jahr (`abstand` 1), 4 %; für jedes weitere Jahr weitere 5 %.
    Lesart: Die Prozentsätze werden zusammengezählt (4 %, 9 %, 14 % usw.), nicht
    verzinseszinst. Abstand 0 (Wirkung im Veranlagungsjahr selbst) kennt das Gesetz nicht: `none`
    (der Text schweigt, kein Zuschlag von 0 % wird behauptet).
    @key p45/abs1/strich2 -/
def zuschlagProzent (abstand : Nat) : Option Nat :=
  if abstand = 0 then none else some (4 + 5 * (abstand - 1))

/-- Der Jahresbetrag in Hundertstel Cent, noch nicht abgerundet: Basis mal (100 + Zuschlagsprozent). -/
def vorauszahlungUngerundet (basisCent prozent : Nat) : Nat := basisCent * (100 + prozent)

/-- § 45 Abs 1 Satz 2: Der Jahresbetrag auf volle Euro abgerundet, in Cent. -/
def vorauszahlungGerundetCent (basisCent prozent : Nat) : Nat :=
  vorauszahlungUngerundet basisCent prozent / 100 / 100 * 100

/-- Lesart A zu § 45 Abs 1 Schlussteil Satz 2: Die 300-Euro-Grenze gilt für den noch nicht abgerundeten
    Jahresbetrag. -/
def vorauszahlungLesartVorAbrunden (basisCent prozent : Nat) : Nat :=
  if vorauszahlungUngerundet basisCent prozent ≤ 3000000 then 0 else vorauszahlungGerundetCent basisCent prozent

/-- Lesart B zu § 45 Abs 1 Schlussteil Satz 2: Die 300-Euro-Grenze gilt für den auf volle Euro abgerundeten
    Jahresbetrag. -/
def vorauszahlungLesartNachAbrunden (basisCent prozent : Nat) : Nat :=
  if vorauszahlungGerundetCent basisCent prozent ≤ 30000 then 0 else vorauszahlungGerundetCent basisCent prozent

/-- Die beiden Lesarten weichen genau dann ab, wenn der ungerundete Jahresbetrag über 300 Euro liegt und
    unter 301 Euro (in Hundertstel Cent: über 3 000 000 und unter 3 010 000). -/
theorem vorauszahlung_lesarten_weichen_ab_gdw (basisCent prozent : Nat) :
    vorauszahlungLesartVorAbrunden basisCent prozent ≠ vorauszahlungLesartNachAbrunden basisCent prozent ↔
      3000000 < vorauszahlungUngerundet basisCent prozent ∧ vorauszahlungUngerundet basisCent prozent < 3010000 := by
  unfold vorauszahlungLesartVorAbrunden vorauszahlungLesartNachAbrunden vorauszahlungGerundetCent
  generalize vorauszahlungUngerundet basisCent prozent = x
  split <;> split <;> omega

/-- § 45 Abs 1: Der Jahresbetrag der Vorauszahlung in Cent: Basis mit Zuschlag, auf volle Euro abgerundet
    („Vorauszahlungen sind auf volle Euro abzurunden“); würde der Jahresbetrag 300 Euro nicht übersteigen, wird er
    „mit Null“ festgesetzt (Schlussteil Satz 2, Schlüssel `s1/satz2`). Ob dafür der Betrag vor oder nach dem
    Abrunden zählt, sagt der Text nicht: Weichen die beiden Lesarten ab, ist das Ergebnis `none`. Ebenso bei
    Abstand 0 (kein Zuschlag genannt).
    @key p45/abs1/satz1, p45/abs1/satz2, p45/abs1/s1/satz2 -/
def vorauszahlungCent (schuldCent : Nat) (a : Anrechnung) (abstand : Nat) : Option Nat :=
  (zuschlagProzent abstand).bind fun p =>
    let b := vorauszahlungBasisCent schuldCent a
    if vorauszahlungLesartVorAbrunden b p = vorauszahlungLesartNachAbrunden b p then
      some (vorauszahlungLesartNachAbrunden b p)
    else none

/-- Beispiele: Schuld 10 000 Euro ohne Abzüge, Wirkung im Folgejahr (+4 %): 10 400 Euro; zwei Jahre später
    (+9 %): 10 900 Euro; bei Abstand 0 nichts. -/
theorem vorauszahlung_beispiele :
    vorauszahlungCent 1000000 {} 1 = some 1040000 ∧ vorauszahlungCent 1000000 {} 2 = some 1090000 ∧
    vorauszahlungCent 1000000 {} 3 = some 1140000 ∧ vorauszahlungCent 1000000 {} 0 = none ∧
    vorauszahlungCent 1000000 { immoEStCent := 200000, steuerabzugCent := 300000 } 1 = some 520000 := by
  decide

/-- Die Grenze von 300 Euro (Abstand 1, Zuschlag 4 %): 288,46 Euro Basis ergeben ungerundet unter 300 Euro
    (null in beiden Lesarten); 288,47 Euro ergeben 300,0088 Euro und 289,42 Euro ergeben 300,9968 Euro (offen);
    289,43 Euro ergeben 301,0072 Euro und damit 301 Euro. -/
theorem vorauszahlung_grenze_300_euro :
    vorauszahlungCent 28846 {} 1 = some 0 ∧ vorauszahlungCent 28847 {} 1 = none ∧
    vorauszahlungCent 28942 {} 1 = none ∧ vorauszahlungCent 28943 {} 1 = some 30100 ∧
    vorauszahlungCent 0 {} 1 = some 0 := by
  decide

/-- Fall zum Register: Bei 288,47 Euro Basis und 4 % Zuschlag setzt die Lesart vor dem Abrunden 300 Euro fest,
    die Lesart danach null. -/
theorem vorauszahlung_lesarten_fall :
    vorauszahlungLesartVorAbrunden 28847 4 = 30000 ∧ vorauszahlungLesartNachAbrunden 28847 4 = 0 := by
  decide

/-- Der Zuschlag steigt mit jedem Jahr Abstand um 5 Prozentpunkte. -/
theorem zuschlag_steigt (n : Nat) (h : 1 ≤ n) :
    zuschlagProzent (n + 1) = (zuschlagProzent n).map (· + 5) := by
  unfold zuschlagProzent
  have h1 : n ≠ 0 := by omega
  have h2 : n + 1 ≠ 0 := by omega
  simp only [h1, h2, ↓reduceIte, Option.map_some]
  congr 1
  omega

/-- Die Vorauszahlung ist, wenn bestimmt, stets ein ganzer Euro-Betrag. -/
theorem vorauszahlung_ganze_euro (schuld : Nat) (a : Anrechnung) (n v : Nat)
    (h : vorauszahlungCent schuld a n = some v) : v % 100 = 0 := by
  unfold vorauszahlungCent at h
  cases hz : zuschlagProzent n with
  | none => simp [hz] at h
  | some p =>
    simp only [hz, Option.bind_some] at h
    split at h
    · simp only [Option.some.injEq] at h
      subst h
      unfold vorauszahlungLesartNachAbrunden vorauszahlungGerundetCent
      split <;> omega
    · simp at h

/-- Abs 2: Die Vorauszahlungen sind „zu je einem Viertel am 15. Februar, 15. Mai, 15. August und
    15. November“ zu leisten. `nr` ist 1 bis 4; Werte darüber zählen als 4. Der Rest der
    Division durch vier (Lesart) fällt dem vierten Teilbetrag zu.
    @key p45/abs2 -/
def teilbetragCent (jahresbetragCent nr : Nat) : Nat :=
  if nr < 4 then jahresbetragCent / 4 else jahresbetragCent - 3 * (jahresbetragCent / 4)

/-- Fälligkeit des Teilbetrags `nr` im Kalenderjahr `jahr`. -/
def teilbetragFaellig (jahr nr : Nat) : Datum :=
  if nr ≤ 1 then ⟨jahr, 2, 15⟩ else if nr = 2 then ⟨jahr, 5, 15⟩ else if nr = 3 then ⟨jahr, 8, 15⟩
  else ⟨jahr, 11, 15⟩

/-- Die vier Teilbeträge ergeben den Jahresbetrag, und die vier Termine stehen in der Reihenfolge. -/
theorem vier_viertel :
    teilbetragCent 1040000 1 + teilbetragCent 1040000 2 + teilbetragCent 1040000 3 +
      teilbetragCent 1040000 4 = 1040000 ∧
    teilbetragFaellig 2026 1 = ⟨2026, 2, 15⟩ ∧ teilbetragFaellig 2026 2 = ⟨2026, 5, 15⟩ ∧
    teilbetragFaellig 2026 3 = ⟨2026, 8, 15⟩ ∧ teilbetragFaellig 2026 4 = ⟨2026, 11, 15⟩ ∧
    Datum.lt (teilbetragFaellig 2026 1) (teilbetragFaellig 2026 2) = true := by
  decide

/-- Die Teilbeträge ergeben stets den Jahresbetrag. -/
theorem teilbetraege_summe (j : Nat) :
    teilbetragCent j 1 + teilbetragCent j 2 + teilbetragCent j 3 + teilbetragCent j 4 = j := by
  unfold teilbetragCent
  simp only [show (1:Nat) < 4 by decide, show (2:Nat) < 4 by decide, show (3:Nat) < 4 by decide,
    show ¬ (4:Nat) < 4 by decide, ↓reduceIte]
  omega

/-- Abs 3 Satz 1: „Bereits fällig gewordene oder innerhalb eines Monates ab Bekanntgabe einer Erhöhung“
    fällig werdende Teilbeträge werden durch die Änderung nicht berührt. Bereits fällige Teilbeträge
    (Fälligkeit bis zur Bekanntgabe) bleiben bei jeder Änderung unberührt, die Monatsfrist gilt nur
    bei einer Erhöhung.
    @key p45/abs3/satz1 -/
def teilbetragUnberuehrt (faellig bekanntgabe : Datum) (erhoehung : Bool) : Bool :=
  Datum.le faellig bekanntgabe || (erhoehung && Datum.le faellig (Datum.plusMonate bekanntgabe 1))

/-- Abs 3 Satz 2: Der Unterschiedsbetrag aus der Änderung des Jahresbetrags (alt zu neu) für die bereits
    fälligen `k` Teilbeträge (je ein Viertel, Cent; positiv: Nachzahlung, negativ: Gutschrift).
    Lesart: Die bereits fälligen Teilbeträge bleiben nach Satz 1 unberührt, der Unterschied zwischen
    `k` Vierteln des neuen und des alten Betrags ist nachzuholen.
    @key p45/abs3/satz2 -/
def unterschiedsbetragCent (alterJahresbetragCent neuerJahresbetragCent k : Nat) : Int :=
  ((k * (neuerJahresbetragCent / 4) : Nat) : Int) - ((k * (alterJahresbetragCent / 4) : Nat) : Int)

/-- Abs 3 Satz 2: Der Unterschiedsbetrag ist, „sofern er nicht eine Gutschrift ergibt, erst bei
    Fälligkeit des nächsten Vorauszahlungsteilbetrages auszugleichen (Ausgleichsviertel)“: Der nächste
    Teilbetrag (Nr. `k + 1`) ist das Viertel des neuen Betrags plus ein Nachzahlungsbetrag. Nach dem
    vierten Teilbetrag gibt es kein Ausgleichsviertel (`none`). Eine Gutschrift wird nicht
    aufgeschoben (`gutschriftSofortCent`).
    @key p45/abs3/satz2 -/
def ausgleichsviertelCent (alterJahresbetragCent neuerJahresbetragCent k : Nat) : Option Nat :=
  if 4 ≤ k then none
  else some (teilbetragCent neuerJahresbetragCent (k + 1) +
    (unterschiedsbetragCent alterJahresbetragCent neuerJahresbetragCent k).toNat)

/-- Ergibt der Unterschiedsbetrag eine Gutschrift, ist sie nicht erst mit dem nächsten Teilbetrag
    auszugleichen (Cent). -/
def gutschriftSofortCent (alterJahresbetragCent neuerJahresbetragCent k : Nat) : Nat :=
  (-(unterschiedsbetragCent alterJahresbetragCent neuerJahresbetragCent k)).toNat

theorem ausgleichsviertel_beispiele :
    -- Erhöhung von 4 000 auf 8 000 Euro nach dem zweiten Teilbetrag: Nachzahlung 2 000 Euro im dritten
    unterschiedsbetragCent 400000 800000 2 = 200000 ∧
    ausgleichsviertelCent 400000 800000 2 = some 400000 ∧
    ausgleichsviertelCent 400000 800000 0 = some 200000 ∧
    ausgleichsviertelCent 400000 800000 4 = none ∧
    -- Senkung: Gutschrift sofort, der nächste Teilbetrag ist nur das neue Viertel
    unterschiedsbetragCent 800000 400000 2 = -200000 ∧
    ausgleichsviertelCent 800000 400000 2 = some 100000 ∧
    gutschriftSofortCent 800000 400000 2 = 200000 ∧ gutschriftSofortCent 400000 800000 2 = 0 := by
  decide

/-- Abs 3 Satz 3: Nach dem 30. September darf das Finanzamt Änderungsbescheide für das laufende Jahr nicht
    mehr erlassen, außer auf einen bis 30. September gestellten Antrag oder im Rechtsmittelverfahren.
    `erlass` ist der Tag des Bescheids im laufenden Kalenderjahr.
    @key p45/abs3/satz3 -/
def aenderungsbescheidErlaubt (erlass : Datum) (antragBis30September rechtsmittelverfahren : Bool) : Bool :=
  erlass.monat ≤ 9 || antragBis30September || rechtsmittelverfahren

/-- Abs 3 Satz 4: Wird der Bescheid über die Erhöhung oder erstmalige Festsetzung nach dem 15. Oktober
    bekanntgegeben, ist der Unterschiedsbetrag (der Jahresbetrag) „innerhalb eines Monates nach
    Bekanntgabe“ zu entrichten. Rückgabe: der letzte Zahlungstag, sonst nichts.
    @key p45/abs3/satz4 -/
def sofortZahlung (bekanntgabe : Datum) : Option Datum :=
  if bekanntgabe.monat > 10 || (bekanntgabe.monat = 10 && 15 < bekanntgabe.tag) then
    some (Datum.plusMonate bekanntgabe 1)
  else none

/-- Abs 5: Bei Katastrophenschäden kann der Antrag auf Änderung abweichend von Abs 3 bis zum
    31. Oktober gestellt werden, sonst gilt der 30. September.
    @key p45/abs5 -/
def antragsfristEnde (jahr : Nat) (katastrophenschaden : Bool) : Datum :=
  if katastrophenschaden then ⟨jahr, 10, 31⟩ else ⟨jahr, 9, 30⟩

theorem fristen_beispiele :
    aenderungsbescheidErlaubt ⟨2026, 9, 30⟩ false false = true ∧
    aenderungsbescheidErlaubt ⟨2026, 10, 1⟩ false false = false ∧
    aenderungsbescheidErlaubt ⟨2026, 10, 1⟩ true false = true ∧
    aenderungsbescheidErlaubt ⟨2026, 12, 1⟩ false true = true ∧
    sofortZahlung ⟨2026, 10, 15⟩ = none ∧ sofortZahlung ⟨2026, 10, 16⟩ = some ⟨2026, 11, 16⟩ ∧
    sofortZahlung ⟨2026, 12, 31⟩ = some ⟨2027, 1, 31⟩ ∧
    antragsfristEnde 2026 true = ⟨2026, 10, 31⟩ ∧ antragsfristEnde 2026 false = ⟨2026, 9, 30⟩ ∧
    teilbetragUnberuehrt ⟨2026, 11, 15⟩ ⟨2026, 10, 20⟩ true = true ∧
    teilbetragUnberuehrt ⟨2026, 11, 15⟩ ⟨2026, 10, 14⟩ true = false ∧
    teilbetragUnberuehrt ⟨2026, 11, 15⟩ ⟨2026, 10, 20⟩ false = false ∧
    teilbetragUnberuehrt ⟨2026, 8, 15⟩ ⟨2026, 10, 20⟩ false = true := by
  decide

/-- Lohnsteuerpflichtige ohne die Tatbestände der Z 1 und Z 2 bekommen keine Vorauszahlung; mit anderen
    Einkünften über 730 Euro oder zwei gleichzeitigen Lohnbezügen schon; wer nicht lohnsteuerpflichtig
    ist, immer. -/
theorem festzusetzen_beispiele :
    festzusetzen true {} = false ∧ festzusetzen true { andereEinkuenfteCent := 73001 } = true ∧
    festzusetzen true { andereEinkuenfteCent := 73000 } = false ∧
    festzusetzen true { gleichzeitigGesondert := true } = true ∧
    festzusetzen true { z6 := true } = false ∧ festzusetzen false {} = true := by
  decide

/-! ## § 44: Beilagen zur Steuererklärung -/

/-- Abs 1 Satz 1 und Abs 8 Satz 4: Wer Bücher führt und regelmäßig Abschlüsse macht, muss mit der
    Steuererklärung Jahresabschluss und Gewinn- und Verlustrechnung vorlegen; bei einer der Verordnung
    entsprechenden elektronischen Übermittlung müssen die Unterlagen „nicht vorgelegt“ werden.
    @key p44/abs1/satz1, p44/abs8/satz4 -/
def abschlussVorzulegen (buecherUndAbschluesse elektronischNachVerordnung : Bool) : Bool :=
  buecherUndAbschluesse && !elektronischNachVerordnung

/-- Abs 3 und Abs 8 Satz 4: Vorhandene Jahres- und Treuhandberichte sind vorzulegen, ebenfalls nicht bei
    elektronischer Übermittlung nach der Verordnung.
    @key p44/abs3 -/
def berichteVorzulegen (berichteVorhanden elektronischNachVerordnung : Bool) : Bool :=
  berichteVorhanden && !elektronischNachVerordnung

theorem vorlage_beispiele :
    abschlussVorzulegen true false = true ∧ abschlussVorzulegen true true = false ∧
    abschlussVorzulegen false false = false ∧ berichteVorzulegen true false = true ∧
    berichteVorzulegen true true = false ∧ berichteVorzulegen false false = false := by
  decide

/-! ## Weitere Grenzfälle -/

/-- Alle Posten des § 46 Abs 1 werden zusammengezählt. -/
theorem angerechnet_alle_posten :
    angerechnetCent { vorauszahlungenCent := 100000, lohnsteuerZ4Cent := 20000,
                      haftungNachgefordertCent := 10000, haftungErsetztCent := 10000 } = 130000 ∧
    angerechnetCent { vorauszahlungenCent := 1, immoEStCent := 2, steuerabzugCent := 4, lohnsteuerZ4Cent := 8,
                      haftungNachgefordertCent := 16, haftungErsetztCent := 16 } = 31 := by
  decide

/-- Die Bemessung der Vorauszahlung zieht nur die Beträge nach § 46 Abs 1 Z 2 und 3 ab, nicht die
    Vorauszahlungen selbst. -/
theorem vorauszahlung_basis_nur_z2_z3 :
    vorauszahlungCent 1000000 { vorauszahlungenCent := 300000, immoEStCent := 200000, steuerabzugCent := 300000 } 1 =
      some 520000 := by
  decide

/-- Abs 3 Satz 1: Ein Teilbetrag, der genau einen Monat nach der Bekanntgabe fällig wird, bleibt unberührt. -/
theorem unberuehrt_genau_ein_monat :
    teilbetragUnberuehrt ⟨2026, 11, 20⟩ ⟨2026, 10, 20⟩ true = true ∧
    teilbetragUnberuehrt ⟨2026, 11, 21⟩ ⟨2026, 10, 20⟩ true = false ∧
    teilbetragUnberuehrt ⟨2026, 10, 20⟩ ⟨2026, 10, 20⟩ false = true := by
  decide

/-- Abs 3 Satz 4: Eine Bekanntgabe am 1. November löst die sofortige Zahlung aus. -/
theorem sofortzahlung_november :
    sofortZahlung ⟨2026, 11, 1⟩ = some ⟨2026, 12, 1⟩ := by
  decide

/-- Das Ausgleichsviertel gibt es nach dem dritten Teilbetrag noch (vierter Teilbetrag mit Rest der
    Division), nach dem vierten nicht mehr. -/
theorem ausgleichsviertel_rest_und_ende :
    ausgleichsviertelCent 1000001 1000001 3 = some 250001 ∧
    ausgleichsviertelCent 1000001 1000001 2 = some 250000 ∧
    ausgleichsviertelCent 1000001 1000001 4 = none := by
  decide

end AustrianLawLean.EStG.Veranlagungsverfahren
