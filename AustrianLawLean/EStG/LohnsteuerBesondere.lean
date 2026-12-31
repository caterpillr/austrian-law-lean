import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.EStG.Lohnzettel

/-!
# Lohnsteuerabzug in besonderen Fällen, beschränkt Steuerpflichtige, mehrere Arbeitgeber, Nichtvorlage der Lohnsteuerkarte (§§ 69, 70, 71, 75 EStG 1988)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, EStG 1988 (Gesetzesnummer `10004570`): § 69 (`NOR40254910`), § 70 (`NOR40263370`), § 71 (`NOR12049973`), § 75 (`NOR12049977`).
**Bezugszeitraum:** Die RIS-Dokumente der §§ 71 und 75 tragen den Vermerk ‚Ende des Bezugszeitraums: bis 31.12.1993‘ (§ 127 Abs 1 idF BGBl. Nr. 818/1993; § 127 selbst nicht gelesen).
Das Modul rechnet die Pauschbeträge und besonderen Einbehalte des § 69 (Höchstsätze, Lohngrenzen, 20 %-Einbehalte, 100-Euro-Grenzen, Siebentel, Lohnzettel-Stichtage), die Lohnsteuer der beschränkt Steuerpflichtigen (§ 70: 20 % und 25 %, 20 000 Euro), die Berechnungsart bei mehreren Arbeitgebern (§ 71) und die Hinzurechnung bei Nichtvorlage der Lohnsteuerkarte (§ 75, in Schilling). Die Stichtage des Lohnzettels stammen aus `Lohnzettel`. Die Berechnung nach dem Lohnsteuertarif (§ 66) und die Sonderzahlungen (§ 67) stehen nicht in diesem Modul (siehe `Sonderzahlungen`).

Zitate:
* **§ 69 EStG 1988:**
  * § 69 Abs 1 Satz 1: „Der Bundesminister für Finanzen kann für bestimmte Gruppen von“
  * § 69 Abs 1 Strich 1: „Arbeitnehmern, die ausschließlich körperlich tätig sind,“
  * § 69 Abs 1 Strich 2: „Arbeitnehmern, die statistische Erhebungen für Gebietskörperschaften durchführen,“
  * § 69 Abs 1 Strich 3: „Arbeitnehmern der Berufsgruppen Musiker, Bühnenangehörige, Artisten und Filmschaffende,“
  * § 69 Abs 1 Schlussteil Satz 1: „die ununterbrochen nicht länger als eine Woche beschäftigt werden, die Einbehaltung und Abfuhr der Lohnsteuer abweichend von den §§ 33, 62 bis 64 und 66 mit einem Pauschbetrag gestatten.“
  * § 69 Abs 1 Schlussteil Satz 2: „Der Pauschbetrag für ausschließlich körperlich tätige Arbeitnehmer darf höchstens 7,5%, für andere Berufsgruppen höchstens 15% des vollen Betrages der Bezüge betragen.“
  * § 69 Abs 1 Schlussteil Satz 3: „Diese Bestimmungen sind nicht anzuwenden, wenn der Taglohn 55 Euro oder der Wochenlohn 220 Euro übersteigt.“
  * § 69 Abs 2 Satz 1: „Bei Auszahlung von Bezügen aus einer gesetzlichen Kranken- oder Unfallversorgung sowie aus einer Kranken- oder Unfallversorgung der Versorgungs- und Unterstützungseinrichtungen der Kammern der selbständig Erwerbstätigen gemäß § 25 Abs. 1 Z 1 lit. c und e, bei Auszahlung von Rehabilitationsgeld gemäß § 143a ASVG und bei Auszahlung von Wiedereingliederungsgeld gemäß § 143d ASVG sind 20% Lohnsteuer einzubehalten, soweit diese Bezüge 30 Euro täglich übersteigen.“
  * § 69 Abs 2 Satz 2: „Wird ein 13. bzw. 14. Bezug zusätzlich ausgezahlt, hat ein vorläufiger Lohnsteuerabzug von diesen Bezügen zu unterbleiben.“
  * § 69 Abs 2 Satz 3: „Zur Berücksichtigung dieser Bezüge im Veranlagungsverfahren haben die Versicherungsträger bis zum 31. Jänner des folgenden Kalenderjahres einen Lohnzettel (§ 84) auszustellen und an ihr Finanzamt zu übermitteln.“
  * § 69 Abs 2 Satz 4: „In diesem Lohnzettel ist ein Siebentel gesondert als sonstiger Bezug gemäß § 67 Abs. 1 auszuweisen.“
  * § 69 Abs 3 Satz 1: „Bei Auszahlung von einkommensteuerpflichtigen Bezügen nach dem Heeresgebührengesetz 2001 sind 20% der Lohnsteuer einzubehalten, soweit diese Bezüge 20 Euro täglich übersteigen.“
  * § 69 Abs 3 Satz 2: „Zur Berücksichtigung dieser Bezüge im Veranlagungsverfahren hat die auszahlende Stelle bis zum 31. Jänner des Folgejahres einen Lohnzettel (§ 84) auszustellen und an ihr Finanzamt zu übermitteln.“
  * § 69 Abs 3 Satz 3: „In diesem Lohnzettel ist ein Siebentel der einkommensteuerpflichtigen Bezüge nach dem Heeresgebührengesetz 2001 gesondert als sonstiger Bezug gemäß § 67 Abs. 1 auszuweisen.“
  * § 69 Abs 4 Z 1: „Bei Auszahlung der Winterfeiertagsvergütung gemäß § 13j Bauarbeiter-Urlaubs- und Abfertigungsgesetz, BGBl. Nr. 414/1972, durch die Bauarbeiter-Urlaubs- und Abfertigungskasse sind 20% Lohnsteuer einzubehalten.“
  * § 69 Abs 4 Z 2 Satz 1: „Bei Auszahlung von Urlaubsentgelt gemäß § 8 Abs. 8 BUAG oder Urlaubsersatzleistung gemäß § 9 BUAG durch die Bauarbeiter-Urlaubs- und Abfertigungskasse ist Lohnsteuer unter Berücksichtigung des § 67 Abs. 5 erster Teilstrich einzubehalten.“
  * § 69 Abs 4 Z 2 Satz 2: „Die laufenden Bezüge sind nach dem Lohnsteuertarif unter Berücksichtigung des § 77 Abs. 1 zweiter Satz zu versteuern, die sonstigen Bezüge sind mit 6% zu versteuern.“
  * § 69 Abs 4 Z 3: „Zur Berücksichtigung der Bezüge nach Z 1 und 2 im Veranlagungsverfahren hat die Bauarbeiter-Urlaubs- und Abfertigungskasse bis zum 31. Jänner des Folgejahres einen Lohnzettel (§ 84) auszustellen und an ihr Finanzamt zu übermitteln.“
  * § 69 Abs 5 Satz 1: „Bei Auszahlung von Bezügen im Sinne des § 25 Abs. 1 Z 3 lit. d hat die auszahlende Stelle bis 31. Jänner des folgenden Kalenderjahres einen Lohnzettel (§ 84) zur Berücksichtigung dieser Bezüge im Veranlagungsverfahren auszustellen und an ihr Finanzamt zu übermitteln.“
  * § 69 Abs 5 Satz 2: „In diesem Lohnzettel sind ein Siebentel der ausgezahlten Bezüge als sonstiger Bezug gemäß § 67 Abs. 1 auszuweisen.“
  * § 69 Abs 5 Satz 3: „Ein vorläufiger Lohnsteuerabzug hat zu unterbleiben.“
  * § 69 Abs 6 Satz 1: „Die auszahlende Stelle hat in folgenden Fällen zur Berücksichtigung der Bezüge im Veranlagungsverfahren bis zum 31. Jänner des folgenden Kalenderjahres einen Lohnzettel (§ 84) auszustellen und an ihr Finanzamt zu übermitteln:“
  * § 69 Abs 6 Z 1: „Bei Auszahlung von Insolvenz-Entgelt durch den Insolvenz-Entgelt-Fonds sowie“
  * § 69 Abs 6 Z 2 Satz 1: „bei quotaler Auszahlung zur Erfüllung von Dienstnehmerforderungen, die nicht auf den Insolvenz-Entgelt-Fonds übergegangen sind, durch den Insolvenzverwalter.“
  * § 69 Abs 6 Z 2 Satz 2: „Die Ausstellung eines Lohnzettels hat in diesem Fall zu unterbleiben, wenn die Bezüge 100 Euro nicht übersteigen.“
  * § 69 Abs 6 Z 2 Satz 3: „In diesem Lohnzettel ist die bei der Ermittlung des Auszahlungsbetrages gemäß § 67 Abs. 8 lit. g berechnete Lohnsteuer, soweit sie nicht auf Bezüge im Sinne des § 67 Abs. 3, 6 oder 8 lit. e oder f entfällt, als anrechenbare Lohnsteuer auszuweisen.“
  * § 69 Abs 6 Schlussteil: „Betrifft eine Auszahlung im Sinne der Z 1 oder 2 ein abgelaufenes Kalenderjahr, ist der Lohnzettel bis zum Ende des Kalendermonats zu übermitteln, das dem Quartal der Auszahlung folgt.“
  * § 69 Abs 7 Satz 1: „Bei Auszahlung von Bezügen im Sinne des Dienstleistungsscheckgesetzes hat die Österreichische Gesundheitskasse bis 31. Jänner des folgenden Kalenderjahres einen Lohnzettel (§ 84) zur Berücksichtigung dieser Bezüge im Veranlagungsverfahren auszustellen und an ihr Finanzamt zu übermitteln.“
  * § 69 Abs 7 Satz 2: „In diesem Lohnzettel ist ein Siebentel der ausgezahlten Bezüge als sonstiger Bezug gemäß § 67 Abs. 1 auszuweisen.“
  * § 69 Abs 7 Satz 3: „Ein vorläufiger Lohnsteuerabzug hat zu unterbleiben.“
  * § 69 Abs 8 Satz 1: „Bei Auszahlung von Bezügen gemäß § 33f Abs. 1 Bauarbeiter-Urlaubs- und Abfertigungsgesetz, BGBl. Nr. 414/1972, in der Fassung des Bundesgesetzes BGBl. I Nr. 104/2005, durch die Bauarbeiter- Urlaubs- und Abfertigungskasse ist die Lohnsteuer nach § 70 Abs. 2 Z 1 in Verbindung mit § 67 Abs. 5 zu berechnen.“
  * § 69 Abs 8 Satz 2: „Die Bauarbeiter- Urlaubs- und Abfertigungskasse hat die Lohnsteuer nur dann einzubehalten und abzuführen, wenn sie für das laufende Kalenderjahr den Betrag von 100 Euro übersteigt.“
  * § 69 Abs 8 Satz 3: „Zur Berücksichtigung dieser Bezüge im Veranlagungsverfahren hat die Bauarbeiter-Urlaubs- und Abfertigungskasse bis 31. Jänner des folgenden Kalenderjahres einen Lohnzettel (§ 84) auszustellen und an ihr Finanzamt zu übermitteln.“
  * § 69 Abs 9 Satz 1: „Bei Auszahlung von Bezügen im Sinne des § 25 Abs. 1 Z 3 lit. e erster Satz hat die auszahlende Stelle bis 31. Jänner des Folgejahres einen Lohnzettel (§ 84) zur Berücksichtigung dieser Bezüge im Veranlagungsverfahren auszustellen und an ihr Finanzamt zu übermitteln.“
  * § 69 Abs 9 Satz 2: „Ein vorläufiger Lohnsteuerabzug hat zu unterbleiben.“
* **§ 70 EStG 1988:**
  * § 70 Abs 1: „Beschränkt lohnsteuerpflichtig sind Arbeitnehmer, bei denen die Voraussetzungen der §§ 1 Abs. 3 und 98 Abs. 1 Z 4 vorliegen.“
  * § 70 Abs 2 Satz 1: „Die Lohnsteuer wird berechnet:“
  * § 70 Abs 2 Z 1: „Soweit nicht Z 2 zur Anwendung kommt, nach § 33 Abs. 5 sowie Abs. 6 und § 66 mit der Maßgabe, dass Absetzbeträge nach § 33 Abs. 3a und § 33 Abs. 4 Z 1 und Z 2 nicht zu berücksichtigen sind.“
  * § 70 Abs 2 Z 2 Satz 1: „Bei Bezügen als Arbeitnehmer aus einer Tätigkeit im Sinne des § 99 Abs. 1 Z 1 mit 20% des vollen Betrages dieser Bezüge.“
  * § 70 Abs 2 Z 2 Satz 2: „Mit den Bezügen unmittelbar zusammenhängende Werbungskosten können vom vollen Betrag der Bezüge abgezogen werden, wenn sie ein in einem Mitgliedstaat der Europäischen Union oder Staat des Europäischen Wirtschaftsraumes ansässiger beschränkt steuerpflichtiger Arbeitnehmer dem Arbeitgeber vor Zufließen der Bezüge schriftlich mitteilt.“
  * § 70 Abs 2 Z 2 Satz 3: „Zieht der Arbeitgeber diese Werbungskosten ab, beträgt die Lohnsteuer 20% von den zugeflossenen Einkünften, soweit diese einen Betrag von 20 000 Euro im Kalenderjahr nicht übersteigen; für den übersteigenden Teil beträgt die Lohnsteuer 25%.“
  * § 70 Abs 4 Satz 1: „Der an ausländische Arbeitnehmer gezahlte Arbeitslohn unterliegt nicht der Lohnsteuer, wenn es sich um eine Arbeitsleistung von nur vorübergehender Dauer während des Aufenthaltes eines österreichischen Schiffes in einem ausländischen Hafen handelt.“
* **§ 71 EStG 1988:**
  * § 71 Satz 1: „Bezieht ein Arbeitnehmer Arbeitslohn (§ 25) gleichzeitig von mehreren Arbeitgebern, so ist die Lohnsteuer von jedem Arbeitslohn gesondert zu berechnen, soweit nicht § 47 Abs. 4 angewendet wird.“
  * § 71 Satz 2: „Dies gilt auch, wenn vom selben Arbeitgeber neben Bezügen und Vorteilen aus einem bestehenden oder früheren Dienstverhältnis Bezüge oder Vorteile im Sinne des § 25 Abs. 1 Z 1 oder 2 für frühere Dienstverhältnisse, Pensionen und gleichartige Bezüge im Sinne des § 25 Abs. 1 Z 3 oder Bezüge oder Ruhe(Versorgungs)bezüge im Sinne des § 25 Abs. 1 Z 4 gezahlt werden.“
* **§ 75 EStG 1988:**
  * § 75 Abs 1 Satz 1: „Legt der Arbeitnehmer seine Lohnsteuerkarte dem Arbeitgeber schuldhaft nicht vor oder verzögert er schuldhaft die Rückgabe der Lohnsteuerkarte, so hat der Arbeitgeber für die Berechnung der Lohnsteuer vor Anwendung des Lohnsteuertarifes dem tatsächlichen Arbeitslohn (laufende Bezüge) monatlich wöchentlich täglich 4 810 S 1 110 S 185 S hinzuzurechnen und § 57 Abs. 2 und 4 nicht anzuwenden.“
  * § 75 Abs 1 Satz 2: „Wird der Arbeitslohn für andere als die hier genannten Lohnzahlungszeiträume gezahlt, so sind die vorstehend genannten Beträge nach § 66 Abs. 1 umzurechnen.“
  * § 75 Abs 1 Satz 3: „Von dem nach der Hinzurechnung sich ergebenden Betrag ist die Lohnsteuer nach dem Lohnsteuertarif (§ 66) so lange einzubehalten, bis der Arbeitnehmer die Lohnsteuerkarte dem Arbeitgeber vorlegt oder zurückgibt.“
  * § 75 Abs 1 Satz 4: „Sonstige Bezüge sind mit 6% zu versteuern.“
  * § 75 Abs 2: „Abs. 1 ist auf Arbeitnehmer, für die nach den §§ 69, 70 und 92 keine Lohnsteuerkarten auszuschreiben sind, nicht anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 69 (0 Treffer), § 70 (0 Treffer), § 71 (0 Treffer), § 75 (0 Treffer); 0 Treffer heißt nur, dass unter dieser Zitierung nichts verzeichnet ist. Nicht abgefragt: VwGH und VfGH.

## Spannungen

**Wortlautfragen ohne Rechtsprechung** (nicht als Spannung geführt):
* § 69 Abs 3 Satz 1 sagt „20 % der Lohnsteuer“, Abs 2 und Abs 4 Z 1 dagegen „20 % Lohnsteuer“. Ob 20 % des Überschusses (Lesart A) oder 20 % der nach dem Tarif berechneten Lohnsteuer (Lesart B) gemeint sind, sagt der Wortlaut nicht; das Modell zeigt beide Lesarten (`heeres_lesarten`, `heeres_lesarten_weichen_ab_gdw`), ohne zu entscheiden (Offenes Recht Befund 33). Für Lesart A spricht viel: Abs 2 und Abs 4 Z 1 sagen „20% Lohnsteuer“, die frühere Fassung von Abs 3 (Stand 1. Juni 1993 und 1. Juli 2001) hatte ‚22% Lohnsteuer‘ ohne „der“, das Wort kam mit der Umstellung auf das Heeresgebührengesetz 2001 (Stand 1. Juni 2002), und **LStR 2002 Rz 1173** (Register-Id `bmf-findok/lstr-2002/rz-1173`) spricht von „20% Lohnsteuer“. VwGH: Rechtssätze zu § 69 mit dem Suchwort Heeresgebühren, keine Treffer (28. Dezember 2026).
* § 69 Abs 1: Dass der Bundesminister für Finanzen den Pauschbetrag „gestatten“ kann, ist Ermessen; das Modell gibt bei erfüllten Voraussetzungen `offen`, nie `ja` (`pauschbetrag_voraussetzungen`). Offen ist auch, ob „ununterbrochen nicht länger als eine Woche“ sieben Kalendertage meint; das Modell nimmt sieben Tage an.
* § 69 Abs 2 „soweit diese Bezüge 30 Euro täglich übersteigen“: Das Modell verteilt die Bezüge gleichmäßig auf die Tage (`ueberschussCent`).
* § 69 Abs 6 Z 2 Satz 3 und Abs 4 Z 2 Satz 1 verweisen auf Einzelheiten des § 67; § 69 Abs 4 Z 2 Satz 2 verweist auf § 77 Abs 1 zweiter Satz.
* § 75: Der Text nennt Schillingbeträge und die Lohnsteuerkarte; ob und wie sie heute angewendet werden, sagt der Text nicht; das Modell rechnet in ganzen Schilling ohne Umrechnung.

## Befunde

* **Pauschbeträge (`hoechstsaetze`, `lohngrenzen`, `pauschbetrag_voraussetzungen`):** Ohne eine der drei Gruppen des Abs 1 kommt die Gestattung nach dieser Bestimmung nicht in Betracht; 7,5 % bzw. 15 %; 55 und 220 Euro sind noch erfasst; die Gestattung bleibt offen, solange nichts entscheidet.
* **Besondere Einbehalte (`einbehalt_kranken`, `heeres_lesarten`, `prozentsaetze`, `hundert_euro_grenzen`):** Nur der Teil über der Tagesgrenze trägt den Einbehalt; 100 Euro sind noch ohne Lohnzettel bzw. ohne Einbehalt.
* **Lohnzettel (`siebentel_beispiele`, `stichtage_beispiele`, `vorlaeufiger_abzug`):** Siebentel bei Abs 2, 3, 5, 7; Stichtag Ende Jänner, bei Insolvenz-Entgelt für ein abgelaufenes Jahr Quartalsfolgemonat.
* **Beschränkt Steuerpflichtige (`beschraenkt_beide_noetig`, `steuer_beschraenkt`, `werbungskosten_voraussetzungen`, `absetzbetraege_beschraenkt`, `schiffsausnahme_beispiele`):** 20 % der Bezüge, mit Werbungskosten 20 % bis 20 000 Euro und 25 % darüber; Familienbonus Plus und die beiden Absetzbeträge der Z 1 und 2 entfallen.
* **Mehrere Arbeitgeber, Lohnsteuerkarte (`berechnungsart_beispiele`, `hinzurechnung_beispiele`, `bemessung_hinzurechnung`):** Gesonderte Berechnung außer bei § 47 Abs 4; Hinzurechnung 4 810 S, 1 110 S, 185 S bei schuldhafter Nichtvorlage.

**Annahmen:**

Beträge in Cent, die Beträge des § 75 in ganzen Schilling. Prozentsätze werden abgerundet. Ob Verschulden vorliegt (§ 75), ob die Dauer „vorübergehend“ ist (§ 70 Abs 4), und wer die Voraussetzungen der §§ 1 Abs 3 und 98 Abs 1 Z 4 erfüllt, sind Eingaben des Aufrufers. Die Ermittlung der Lohnsteuer nach dem Tarif ist nicht Teil des Moduls.

## Mutationstest

`tools/mutiere.py` (Stand der Korrekturrunde): 162 Mutanten, 155 gültig, 154 getötet, 1 überlebt, 7 ungültig; Sätze ohne brechenden Mutanten: keine; Definitionen ohne Killer: keine.
Überlebende Mutanten und ihre Behandlung:
* `heeresBemessungCent` (`ueberschussCent bezuegeCent tage 2000` zu `ueberschussCent bezuegeCent 2000 tage`): gleichwertig, das Produkt aus Tagen und Tagesgrenze ist kommutativ.

## Nicht modelliert

Hinweis zu den Schlüsseln: Die Stellenschlüssel `p69/abs3/satz4`, `p69/abs3/z2/…` und `p69/abs3/z3` folgen der Zählung von `tools/saetze.py`, die Abs 4 des RIS-Textes noch Abs 3 zurechnet; gemeint sind § 69 Abs 4 Z 1, Z 2 und Z 3.

* @nicht-modelliert p69/abs3/z2/satz1: Verweis auf § 67 Abs 5 erster Teilstrich; die Berechnung der Lohnsteuer aus Urlaubsentgelt steht nicht in diesem Modul
* @nicht-modelliert p69/abs6/z2/satz3: Weisung, in dem Lohnzettel die nach § 67 Abs 8 lit g berechnete Lohnsteuer als anrechenbare Lohnsteuer auszuweisen; die Berechnung nach § 67 Abs 8 steht nicht in diesem Modul
* @nicht-modelliert p69/abs8/satz1: Verweis auf die Berechnung nach § 70 Abs 2 Z 1 in Verbindung mit § 67 Abs 5; die Berechnung steht nicht in diesem Modul
* @nicht-modelliert p70/abs4/satz2: Aufhebungshinweis „Abs. 5 aufgehoben durch BGBl. Nr. 818/1993“, kein Rechtssatz


Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 69, 70, 71, 75 EStG 1988 (Pauschbeträge, besondere Einbehalte, beschränkt Steuerpflichtige, mehrere Arbeitgeber, Nichtvorlage der Lohnsteuerkarte) | `pauschbetrag_voraussetzungen`, `heeres_lesarten`, `steuer_beschraenkt`, `hinzurechnung_beispiele`

namespace AustrianLawLean.EStG.LohnsteuerBesondere

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.EStG.Lohnzettel (monatsende stichtagQuartal)

/-! ## Pauschbeträge (§ 69 Abs 1) -/

/-- Die Berufsgruppen des Abs 1. -/
inductive Gruppe where
  /-- Arbeitnehmer, die ausschließlich körperlich tätig sind. -/
  | koerperlich
  /-- Arbeitnehmer, die statistische Erhebungen für Gebietskörperschaften durchführen. -/
  | statistischeErhebungen
  /-- Musiker, Bühnenangehörige, Artisten und Filmschaffende. -/
  | kuenstler
  deriving DecidableEq, Repr

/-- @key p69/abs1/s1/satz2
    Der Pauschbetrag darf für ausschließlich körperlich tätige Arbeitnehmer höchstens 7,5 %, für die anderen
    Berufsgruppen höchstens 15 % des vollen Betrages der Bezüge betragen (Basispunkte). -/
def hoechstsatzBp (g : Gruppe) : Nat :=
  match g with
  | .koerperlich => 750
  | _ => 1500

/-- Der Höchstbetrag des Pauschbetrags in Cent (abgerundet). -/
def hoechstPauschbetragCent (g : Gruppe) (bezuegeCent : Nat) : Nat := bezuegeCent * hoechstsatzBp g / 10000

/-- Der Lohn, nach dem die Höchstgrenze des Abs 1 Satz 3 bemessen wird. -/
inductive Lohn where
  | taglohn (cent : Nat)
  | wochenlohn (cent : Nat)
  deriving DecidableEq, Repr

/-- @key p69/abs1/s1/satz3
    Die Pauschalierung ist nicht anzuwenden, wenn der Taglohn 55 Euro oder der Wochenlohn 220 Euro übersteigt
    (genau 55 und 220 Euro sind noch erfasst). -/
def lohnUeberGrenze (l : Lohn) : Bool :=
  match l with
  | .taglohn c => 5500 < c
  | .wochenlohn c => 22000 < c

/-- @key p69/abs1/satz1, p69/abs1/strich1, p69/abs1/strich2, p69/abs1/strich3, p69/abs1/s1/satz1
    Kann der Bundesminister für Finanzen den Pauschbetrag gestatten? Voraussetzung: der Arbeitnehmer gehört zu
    einer der drei Gruppen (`Gruppe`; `none`: keine der drei, dann trägt diese Bestimmung die Gestattung nicht),
    ununterbrochene Beschäftigung von höchstens einer Woche (sieben Tage) und kein Überschreiten der
    Lohngrenzen. Fehlt eine Voraussetzung, steht fest, dass die Gestattung nicht auf diese Bestimmung gestützt
    werden kann (`nein`); sind sie erfüllt, bleibt die Gestattung selbst (Ermessen, Verordnung) offen, nie
    `ja`. -/
def pauschbetragMoeglich (gruppe : Option Gruppe) (beschaeftigungsTage : Nat) (l : Lohn) : Wertung :=
  if gruppe.isSome && beschaeftigungsTage ≤ 7 && !lohnUeberGrenze l then .offen else .nein

/-! ## Besondere Einbehalte (Abs 2, 3, 8) und Lohnzettel -/

/-- Wie viel von den Bezügen die tägliche Grenze übersteigt (bei gleichmäßiger Verteilung auf die Tage;
    nicht unter null). -/
def ueberschussCent (bezuegeCent tage grenzeTaeglichCent : Nat) : Nat := bezuegeCent - tage * grenzeTaeglichCent

/-- @key p69/abs2/satz1
    Bezüge aus gesetzlicher Kranken- oder Unfallversorgung (und Rehabilitations- und Wiedereingliederungsgeld):
    20 % Lohnsteuer, soweit die Bezüge 30 Euro täglich übersteigen. -/
def einbehaltKrankenCent (bezuegeCent tage : Nat) : Nat := ueberschussCent bezuegeCent tage 3000 * 20 / 100

/-- @key p69/abs3/satz1
    Bezüge nach dem Heeresgebührengesetz: die Bemessungsgrundlage ist der Teil über 20 Euro täglich. Der
    Wortlaut sagt „20 % der Lohnsteuer“ (Lesart B: 20 % der nach dem Tarif berechneten Lohnsteuer, nicht
    modelliert); Lesart A rechnet wie Abs 2 mit 20 % des Überschusses. -/
def heeresBemessungCent (bezuegeCent tage : Nat) : Nat := ueberschussCent bezuegeCent tage 2000

/-- Lesart A zu Abs 3 Satz 1: 20 % der Bemessungsgrundlage. -/
def heeresEinbehaltLesartA (bezuegeCent tage : Nat) : Nat := heeresBemessungCent bezuegeCent tage * 20 / 100

/-- Lesart B zu Abs 3 Satz 1: 20 % der Lohnsteuer (die Tarifsteuer des Überschusses ist Eingabe). -/
def heeresEinbehaltLesartB (tarifLohnsteuerCent : Nat) : Nat := tarifLohnsteuerCent * 20 / 100

/-- @key p69/abs3/satz4
    Winterfeiertagsvergütung nach dem BUAG: 20 % Lohnsteuer (abgerundet). -/
def winterfeiertagCent (verguetungCent : Nat) : Nat := verguetungCent * 20 / 100

/-- @key p69/abs3/z2/satz2
    Urlaubsentgelt und Urlaubsersatzleistung der Bauarbeiter-Urlaubs- und Abfertigungskasse: die sonstigen
    Bezüge sind mit 6 % zu versteuern (die laufenden nach dem Tarif). -/
def sonstigerBezug6Cent (bezugCent : Nat) : Nat := bezugCent * 6 / 100

/-- Die Auszahlungen, für die § 69 einen Lohnzettel oder besondere Regeln kennt. -/
inductive Auszahlung where
  /-- Abs 2: gesetzliche Kranken- oder Unfallversorgung, Rehabilitationsgeld, Wiedereingliederungsgeld. -/
  | krankenUnfall
  /-- Abs 3 Satz 1 bis 3: Bezüge nach dem Heeresgebührengesetz 2001. -/
  | heeresgebuehren
  /-- Abs 4 Z 1 bis 3, Abs 8: Auszahlungen der Bauarbeiter-Urlaubs- und Abfertigungskasse. -/
  | bauarbeiterKasse
  /-- Abs 5: Bezüge im Sinne des § 25 Abs 1 Z 3 lit d. -/
  | bezuegeNach25Z3d
  /-- Abs 6: Insolvenz-Entgelt und quotale Auszahlung durch den Insolvenzverwalter. -/
  | insolvenzEntgelt
  /-- Abs 7: Dienstleistungsscheck. -/
  | dienstleistungsscheck
  /-- Abs 9: Bezüge im Sinne des § 25 Abs 1 Z 3 lit e erster Satz. -/
  | bezuegeNach25Z3e
  deriving DecidableEq, Repr

/-- @key p69/abs5/satz3, p69/abs7/satz3, p69/abs9/satz2, p69/abs2/satz2
    Ein vorläufiger Lohnsteuerabzug hat bei den Bezügen der Abs 5, 7 und 9 zu unterbleiben; bei den anderen
    Auszahlungen sagt der Text dazu nichts (`none`; Abs 2 Satz 2 regelt nur den 13. und 14. Bezug). -/
def vorlaeufigerAbzugUnterbleibt (a : Auszahlung) : Option Bool :=
  match a with
  | .bezuegeNach25Z3d | .dienstleistungsscheck | .bezuegeNach25Z3e => some true
  | _ => none

/-- @key p69/abs2/satz2
    Wird ein 13. oder 14. Bezug zusätzlich ausgezahlt, unterbleibt der vorläufige Lohnsteuerabzug von
    diesen Bezügen; sonst ist nichts gesagt. -/
def abzugVom13Oder14Unterbleibt (zusaetzlichAusgezahlt : Bool) : Option Bool :=
  if zusaetzlichAusgezahlt then some true else none

/-- @key p69/abs2/satz4, p69/abs3/satz3, p69/abs5/satz2, p69/abs7/satz2
    Auf dem Lohnzettel ist ein Siebentel gesondert als sonstiger Bezug nach § 67 Abs 1 auszuweisen (bei den
    Bezügen nach Abs 2, 3 Satz 1 bis 3, 5 und 7); die Rundung sagt der Text nicht, das Modell rundet ab.
    Für die anderen Auszahlungen sagt der Text es nicht (`none`). -/
def siebentelAusweisen (a : Auszahlung) (bezuegeCent : Nat) : Option Nat :=
  match a with
  | .krankenUnfall | .heeresgebuehren | .bezuegeNach25Z3d | .dienstleistungsscheck => some (bezuegeCent / 7)
  | _ => none

/-- Der Stichtag des Lohnzettels der auszahlenden Stelle: Ende Jänner des folgenden Kalenderjahres. -/
def stichtagJaenner (zahlungsjahr : Nat) : Datum := monatsende (zahlungsjahr + 1) 1

/-- @key p69/abs2/satz3, p69/abs3/satz2, p69/abs3/z3, p69/abs5/satz1, p69/abs7/satz1, p69/abs8/satz3, p69/abs9/satz1, p69/abs6/satz1, p69/abs6/z1, p69/abs6/z2/satz1, p69/abs6/s1
    Der Lohnzettel der auszahlenden Stelle ist bis 31. Jänner des folgenden Kalenderjahres zu übermitteln. Bei
    Insolvenz-Entgelt und quotaler Auszahlung für ein abgelaufenes Kalenderjahr gilt: Ende des Kalendermonats,
    der auf das Quartal der Auszahlung folgt. -/
def stichtagAuszahlung (a : Auszahlung) (zahlung : Datum) (betrifftAbgelaufenesJahr : Bool) : Datum :=
  match a with
  | .insolvenzEntgelt => if betrifftAbgelaufenesJahr then stichtagQuartal zahlung else stichtagJaenner zahlung.jahr
  | _ => stichtagJaenner zahlung.jahr

/-- @key p69/abs6/z2/satz2
    Bei der quotalen Auszahlung durch den Insolvenzverwalter unterbleibt der Lohnzettel, wenn die Bezüge
    100 Euro nicht übersteigen (genau 100 Euro unterbleibt); bei höheren Bezügen unterbleibt er nicht (Satz 1
    ordnet ihn an, Satz 2 nimmt nur Bezüge bis 100 Euro aus). Bei einer anderen Auszahlung sagt diese
    Bestimmung nichts (`offen`). -/
def lohnzettelUnterbleibt (quotalDurchInsolvenzverwalter : Bool) (bezuegeCent : Nat) : Wertung :=
  if !quotalDurchInsolvenzverwalter then .offen else if bezuegeCent ≤ 10000 then .ja else .nein

/-- @key p69/abs8/satz2
    Die Bauarbeiter-Urlaubs- und Abfertigungskasse hat die Lohnsteuer nur einzubehalten und abzuführen, wenn
    sie für das laufende Kalenderjahr 100 Euro übersteigt. -/
def einbehaltenErforderlich (lohnsteuerJahrCent : Nat) : Bool := 10000 < lohnsteuerJahrCent

/-! ## Beschränkt steuerpflichtige Arbeitnehmer (§ 70) -/

/-- @key p70/abs1
    Beschränkt lohnsteuerpflichtig sind Arbeitnehmer, bei denen die Voraussetzungen der §§ 1 Abs 3 und 98 Abs 1
    Z 4 vorliegen (beide zusammen). -/
def beschraenktLohnsteuerpflichtig (voraussetzung1Abs3 voraussetzung98Abs1Z4 : Bool) : Bool :=
  voraussetzung1Abs3 && voraussetzung98Abs1Z4

/-- @key p70/abs2/z2/satz1
    Bei Bezügen aus einer Tätigkeit im Sinne des § 99 Abs 1 Z 1 beträgt die Lohnsteuer 20 % des vollen
    Betrages der Bezüge (abgerundet). -/
def steuerZ2Cent (bezuegeCent : Nat) : Nat := bezuegeCent * 20 / 100

/-- @key p70/abs2/z2/satz2
    Mit den Bezügen unmittelbar zusammenhängende Werbungskosten können abgezogen werden, wenn sie ein in einem
    Mitgliedstaat der EU oder des EWR ansässiger Arbeitnehmer dem Arbeitgeber vor dem Zufließen schriftlich
    mitteilt. -/
def werbungskostenAbziehbar (ansaessigEuEwr schriftlichVorZufliessen : Bool) : Bool :=
  ansaessigEuEwr && schriftlichVorZufliessen

/-- 20 000 Euro in Cent. -/
def grenze20000Cent : Nat := 2000000

/-- @key p70/abs2/z2/satz3
    Zieht der Arbeitgeber die Werbungskosten ab, beträgt die Lohnsteuer 20 % der zugeflossenen Einkünfte, soweit
    diese 20 000 Euro im Kalenderjahr nicht übersteigen, für den übersteigenden Teil 25 % (abgerundet je Teil).
    `bisherCent` sind die im Kalenderjahr schon zugeflossenen Einkünfte. -/
def steuerZ2MitWerbungskostenCent (bisherCent bezuegeCent werbungskostenCent : Nat) : Nat :=
  let einkuenfte := bezuegeCent - werbungskostenCent
  let unter := min einkuenfte (grenze20000Cent - bisherCent)
  unter * 20 / 100 + (einkuenfte - unter) * 25 / 100

/-- Absetzbeträge, die im Zusammenhang mit § 70 Abs 2 Z 1 genannt sind. -/
inductive Absetzbetrag where
  | familienbonusPlus
  | alleinverdiener
  | alleinerzieher
  | andere
  deriving DecidableEq, Repr

/-- @key p70/abs2/satz1, p70/abs2/z1
    Nach § 33 Abs 5 und 6 und § 66 berechnet; Absetzbeträge nach § 33 Abs 3a (Familienbonus Plus) und Abs 4
    Z 1 und 2 (Alleinverdiener- und Alleinerzieherabsetzbetrag) sind nicht zu berücksichtigen. Für andere
    Absetzbeträge sagt § 70 nichts (`none`). -/
def absetzbetragBeruecksichtigt (a : Absetzbetrag) : Option Bool :=
  match a with
  | .andere => none
  | _ => some false

/-- @key p70/abs4/satz1
    Der an ausländische Arbeitnehmer gezahlte Arbeitslohn unterliegt nicht der Lohnsteuer bei einer
    Arbeitsleistung von nur vorübergehender Dauer während des Aufenthaltes eines österreichischen Schiffes in
    einem ausländischen Hafen. Ergebnis: `ja` (nicht lohnsteuerpflichtig), `nein` (fällt nicht unter die
    Ausnahme), `offen`, solange die vorübergehende Dauer nicht entschieden ist. -/
def schiffsausnahme (auslaendischerArbeitnehmer oesterreichischesSchiffImAuslaendischenHafen : Bool)
    (vorUebergehendeDauer : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (auslaendischerArbeitnehmer && oesterreichischesSchiffImAuslaendischenHafen)) vorUebergehendeDauer

/-! ## Mehrere Arbeitgeber (§ 71) -/

/-- Wie die Lohnsteuer berechnet wird. -/
inductive Berechnung where
  /-- Von jedem Arbeitslohn gesondert. -/
  | gesondert
  /-- Nach § 47 Abs 4 (Ausnahme). -/
  | nachAbs47Abs4
  /-- § 71 sagt nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- @key p71/t1/satz1, p71/t1/satz2
    Bezieht der Arbeitnehmer Arbeitslohn gleichzeitig von mehreren Arbeitgebern, oder zahlt derselbe Arbeitgeber
    neben dem Dienstverhältnis Bezüge aus früheren Dienstverhältnissen, Pensionen u. Ä. (§ 25 Abs 1 Z 1 bis 4),
    ist die Lohnsteuer von jedem Arbeitslohn gesondert zu berechnen, soweit nicht § 47 Abs 4 angewendet wird. -/
def berechnungsart (mehrereArbeitgeber mehrereBezugsartenDesselbenArbeitgebers wendetAbs47Abs4An : Bool) : Berechnung :=
  if mehrereArbeitgeber || mehrereBezugsartenDesselbenArbeitgebers then
    (if wendetAbs47Abs4An then .nachAbs47Abs4 else .gesondert)
  else .nichtGeregelt

/-! ## Nichtvorlage der Lohnsteuerkarte (§ 75) -/

/-- Der Lohnzahlungszeitraum. -/
inductive Zeitraum where
  | monat
  | woche
  | tag
  /-- Anderer Zeitraum: der Text verweist auf § 66 Abs 1; die Umrechnung ist im Text nicht bestimmbar. -/
  | anderer
  deriving DecidableEq, Repr

/-- Was § 75 Abs 1 und 2 für die Berechnung der Lohnsteuer anordnet. -/
inductive Hinzurechnung where
  /-- Dem tatsächlichen Arbeitslohn sind so viele ganze Schilling hinzuzurechnen. -/
  | schilling (betrag : Nat)
  /-- Abs 1 ist nach Abs 2 nicht anzuwenden. -/
  | nichtAnzuwenden
  /-- Der Text lässt es offen: Verschulden offen oder anderer Lohnzahlungszeitraum (die Umrechnung nach § 66 Abs 1 ist im Text nicht bestimmbar). -/
  | offen
  deriving DecidableEq, Repr

/-- @key p75/abs1/satz1, p75/abs1/satz2, p75/abs2
    Legt der Arbeitnehmer die Lohnsteuerkarte schuldhaft nicht vor oder verzögert er ihre Rückgabe, sind dem
    Arbeitslohn monatlich 4 810 S, wöchentlich 1 110 S, täglich 185 S hinzuzurechnen. Für andere Zeiträume gilt
    die Umrechnung nach § 66 Abs 1 (im Text nicht bestimmbar; offen). Für Arbeitnehmer, für die nach den §§ 69, 70 und 92
    keine Lohnsteuerkarten auszuschreiben sind, gilt Abs 1 nicht. Ist das Verschulden offen, ist das Ergebnis
    offen; ist es verneint, ist Abs 1 Satz 1 nicht anwendbar (der Text sagt dazu nichts weiter). -/
def hinzurechnung (ausgenommenNach69Und70Und92 : Bool) (schuldhaft : Wertung) (z : Zeitraum) : Hinzurechnung :=
  if ausgenommenNach69Und70Und92 then .nichtAnzuwenden
  else match schuldhaft with
    | .nein => .nichtAnzuwenden
    | .offen => .offen
    | .ja =>
      match z with
      | .monat => .schilling 4810
      | .woche => .schilling 1110
      | .tag => .schilling 185
      | .anderer => .offen

/-- @key p75/abs1/satz3
    Von dem nach der Hinzurechnung sich ergebenden Betrag ist die Lohnsteuer nach dem Lohnsteuertarif
    einzubehalten (die Bemessungsgrundlage in ganzen Schilling). -/
def bemessungMitHinzurechnung (arbeitslohnSchilling hinzuSchilling : Nat) : Nat := arbeitslohnSchilling + hinzuSchilling

/-- @key p75/abs1/satz4
    Sonstige Bezüge sind mit 6 % zu versteuern (abgerundet). -/
def sonstigerBezug6ProzentCent (bezugCent : Nat) : Nat := bezugCent * 6 / 100

/-! ## Sätze -/

/-- Pauschbetrag: Höchstsätze 7,5 % und 15 % der Bezüge. -/
theorem hoechstsaetze :
    hoechstPauschbetragCent .koerperlich 10000 = 750 ∧ hoechstPauschbetragCent .statistischeErhebungen 10000 = 1500 ∧
    hoechstPauschbetragCent .kuenstler 10000 = 1500 ∧ hoechstPauschbetragCent .koerperlich 9999 = 749 := by decide

/-- Lohngrenzen des Abs 1 Satz 3: 55 Euro Taglohn und 220 Euro Wochenlohn sind noch erfasst. -/
theorem lohngrenzen :
    lohnUeberGrenze (.taglohn 5500) = false ∧ lohnUeberGrenze (.taglohn 5501) = true ∧
    lohnUeberGrenze (.wochenlohn 22000) = false ∧ lohnUeberGrenze (.wochenlohn 22001) = true := by decide

/-- Eine Woche Beschäftigung (sieben Tage) genügt, acht Tage nicht; erfüllt: offen (Ermessen), nie ja. -/
theorem pauschbetrag_voraussetzungen :
    pauschbetragMoeglich (some .koerperlich) 7 (.taglohn 5500) = .offen ∧ pauschbetragMoeglich (some .kuenstler) 7 (.wochenlohn 22000) = .offen ∧
    pauschbetragMoeglich (some .statistischeErhebungen) 1 (.taglohn 100) = .offen ∧ pauschbetragMoeglich (some .koerperlich) 8 (.taglohn 5500) = .nein ∧
    pauschbetragMoeglich (some .koerperlich) 7 (.taglohn 5501) = .nein ∧ pauschbetragMoeglich (some .koerperlich) 1 (.wochenlohn 22001) = .nein ∧
    pauschbetragMoeglich none 1 (.taglohn 100) = .nein := by decide

/-- Einbehalt bei Kranken- und Unfallversorgung: nur der Teil über 30 Euro täglich: 10 Tage à 40 Euro: 100 Euro
    über der Grenze, 20 Euro Lohnsteuer; genau 30 Euro täglich: nichts. -/
theorem einbehalt_kranken :
    einbehaltKrankenCent 40000 10 = 2000 ∧ einbehaltKrankenCent 30000 10 = 0 ∧ einbehaltKrankenCent 30001 10 = 0 ∧
    einbehaltKrankenCent 30010 10 = 2 ∧ einbehaltKrankenCent 3500 1 = 100 ∧ einbehaltKrankenCent 100 5 = 0 := by decide

/-- Heeresgebühren: die Grenze ist 20 Euro täglich; die beiden Lesarten des „20 % der Lohnsteuer“ gehen
    auseinander (Überschuss 100 Euro: Lesart A 20 Euro; bei einer Tarifsteuer von 30 Euro Lesart B 6 Euro). -/
theorem heeres_lesarten :
    heeresBemessungCent 10000 2 = 6000 ∧ heeresBemessungCent 4000 2 = 0 ∧
    heeresEinbehaltLesartA 12000 1 = 2000 ∧ heeresEinbehaltLesartB 3000 = 600 ∧
    heeresEinbehaltLesartA 12000 1 ≠ heeresEinbehaltLesartB 3000 := by decide

/-- Die Lesarten zu § 69 Abs 3 Satz 1 weichen genau dann ab, wenn 20 % des Überschusses und 20 % der Lohnsteuer
    verschieden sind. -/
theorem heeres_lesarten_weichen_ab_gdw (bezuege tage tarif : Nat) :
    heeresEinbehaltLesartA bezuege tage ≠ heeresEinbehaltLesartB tarif ↔
      heeresBemessungCent bezuege tage * 20 / 100 ≠ tarif * 20 / 100 := Iff.rfl

/-- Winterfeiertagsvergütung 20 %, Urlaubskassen-Bezüge 6 %. -/
theorem prozentsaetze :
    winterfeiertagCent 10000 = 2000 ∧ sonstigerBezug6Cent 10000 = 600 ∧ sonstigerBezug6ProzentCent 10000 = 600 ∧
    winterfeiertagCent 9 = 1 ∧ sonstigerBezug6Cent 16 = 0 := by decide

/-- Vorläufiger Abzug: bei den Bezügen der Abs 5, 7 und 9 unterbleibt er, sonst nichts gesagt. -/
theorem vorlaeufiger_abzug :
    vorlaeufigerAbzugUnterbleibt .bezuegeNach25Z3d = some true ∧ vorlaeufigerAbzugUnterbleibt .dienstleistungsscheck = some true ∧
    vorlaeufigerAbzugUnterbleibt .bezuegeNach25Z3e = some true ∧ vorlaeufigerAbzugUnterbleibt .krankenUnfall = none ∧
    vorlaeufigerAbzugUnterbleibt .heeresgebuehren = none ∧ abzugVom13Oder14Unterbleibt true = some true ∧
    abzugVom13Oder14Unterbleibt false = none := by decide

/-- Siebentel: bei Abs 2, 3, 5 und 7; sonst nichts gesagt. -/
theorem siebentel_beispiele :
    siebentelAusweisen .krankenUnfall 700 = some 100 ∧ siebentelAusweisen .heeresgebuehren 706 = some 100 ∧
    siebentelAusweisen .bezuegeNach25Z3d 7 = some 1 ∧ siebentelAusweisen .dienstleistungsscheck 6 = some 0 ∧
    siebentelAusweisen .bauarbeiterKasse 700 = none ∧ siebentelAusweisen .insolvenzEntgelt 700 = none ∧
    siebentelAusweisen .bezuegeNach25Z3e 700 = none := by decide

/-- Stichtage der Lohnzettel: 31. Jänner des Folgejahres; Insolvenz-Entgelt für ein abgelaufenes Kalenderjahr:
    Ende des Monats nach dem Quartal. -/
theorem stichtage_beispiele :
    stichtagAuszahlung .krankenUnfall ⟨2026, 5, 1⟩ false = ⟨2027, 1, 31⟩ ∧
    stichtagAuszahlung .insolvenzEntgelt ⟨2026, 5, 1⟩ false = ⟨2027, 1, 31⟩ ∧
    stichtagAuszahlung .insolvenzEntgelt ⟨2026, 5, 1⟩ true = ⟨2026, 7, 31⟩ ∧
    stichtagAuszahlung .insolvenzEntgelt ⟨2026, 11, 1⟩ true = ⟨2027, 1, 31⟩ ∧
    stichtagAuszahlung .bauarbeiterKasse ⟨2026, 5, 1⟩ true = ⟨2027, 1, 31⟩ := by decide

/-- Beträge unter den 100-Euro-Grenzen: genau 100 Euro: kein Lohnzettel (Insolvenzverwalter) und keine
    Einbehaltung; ein Cent mehr: Lohnzettel nicht mehr entbehrlich, Einbehaltung nötig. -/
theorem hundert_euro_grenzen :
    lohnzettelUnterbleibt true 10000 = .ja ∧ lohnzettelUnterbleibt true 10001 = .nein ∧
    lohnzettelUnterbleibt false 10000 = .offen ∧
    einbehaltenErforderlich 10000 = false ∧ einbehaltenErforderlich 10001 = true := by decide

/-- Beschränkte Steuerpflicht verlangt beide Voraussetzungen. -/
theorem beschraenkt_beide_noetig :
    beschraenktLohnsteuerpflichtig true true = true ∧ beschraenktLohnsteuerpflichtig true false = false ∧
    beschraenktLohnsteuerpflichtig false true = false := by decide

/-- 20 % der vollen Bezüge; mit Werbungskosten 20 % bis 20 000 Euro Einkünfte, darüber 25 %. Beispiel:
    Bezüge 25 000 Euro, Werbungskosten 1 000 Euro: Einkünfte 24 000 Euro: 20 % von 20 000 = 4 000 und 25 % von
    4 000 = 1 000 Euro. -/
theorem steuer_beschraenkt :
    steuerZ2Cent 10000 = 2000 ∧
    steuerZ2MitWerbungskostenCent 0 2500000 100000 = 500000 ∧
    steuerZ2MitWerbungskostenCent 0 2100000 100000 = 400000 ∧
    steuerZ2MitWerbungskostenCent 0 2100001 100000 = 400000 ∧
    steuerZ2MitWerbungskostenCent 0 2100004 100000 = 400001 ∧
    steuerZ2MitWerbungskostenCent 2000000 100000 0 = 25000 ∧
    steuerZ2MitWerbungskostenCent 1990000 20000 0 = 2000 + 2500 := by decide

/-- Die Werbungskosten verlangen EU- oder EWR-Ansässigkeit und die schriftliche Mitteilung vorab. -/
theorem werbungskosten_voraussetzungen :
    werbungskostenAbziehbar true true = true ∧ werbungskostenAbziehbar true false = false ∧
    werbungskostenAbziehbar false true = false := by decide

/-- Absetzbeträge bei beschränkter Steuerpflicht: die drei genannten nicht, für andere schweigt § 70. -/
theorem absetzbetraege_beschraenkt :
    absetzbetragBeruecksichtigt .familienbonusPlus = some false ∧ absetzbetragBeruecksichtigt .alleinverdiener = some false ∧
    absetzbetragBeruecksichtigt .alleinerzieher = some false ∧ absetzbetragBeruecksichtigt .andere = none := by decide

/-- Schiffsausnahme: feststehendes Fehlen einer Voraussetzung schlägt das offene „vorübergehend“. -/
theorem schiffsausnahme_beispiele :
    schiffsausnahme true true .ja = .ja ∧ schiffsausnahme true true .offen = .offen ∧ schiffsausnahme true true .nein = .nein ∧
    schiffsausnahme false true .offen = .nein ∧ schiffsausnahme true false .offen = .nein := by decide

/-- § 71: mehrere Arbeitgeber oder mehrere Bezugsarten: gesondert, außer bei § 47 Abs 4; sonst nichts gesagt. -/
theorem berechnungsart_beispiele :
    berechnungsart true false false = .gesondert ∧ berechnungsart false true false = .gesondert ∧
    berechnungsart true false true = .nachAbs47Abs4 ∧ berechnungsart false false false = .nichtGeregelt ∧
    berechnungsart false false true = .nichtGeregelt := by decide

/-- § 75: Beträge je Zeitraum; offen bei offenem Verschulden und bei anderen Zeiträumen; nicht anzuwenden bei
    §§ 69, 70, 92 und bei verneintem Verschulden. -/
theorem hinzurechnung_beispiele :
    hinzurechnung false .ja .monat = .schilling 4810 ∧ hinzurechnung false .ja .woche = .schilling 1110 ∧
    hinzurechnung false .ja .tag = .schilling 185 ∧ hinzurechnung false .ja .anderer = .offen ∧
    hinzurechnung false .offen .monat = .offen ∧ hinzurechnung false .nein .monat = .nichtAnzuwenden ∧
    hinzurechnung true .ja .monat = .nichtAnzuwenden := by decide

/-- Die Bemessungsgrundlage ist Arbeitslohn plus Hinzurechnung. -/
theorem bemessung_hinzurechnung : bemessungMitHinzurechnung 20000 4810 = 24810 := by decide

end AustrianLawLean.EStG.LohnsteuerBesondere
