import AustrianLawLean.StPO.KraftTretenDaten

/-!
# Umsetzung von Richtlinien der Europäischen Union (§ 516a StPO und Übergangsartikel)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 516a (`NOR40267210`), Art. 1 (`NOR40168816`) aus BGBl. I Nr. 34/2015, Art. 3 (`NOR40152336`) aus BGBl. I Nr. 116/2003, Art. 5 (`NOR40219962`) aus BGBl. I Nr. 111/2019, Art. 12 (`NOR40229373`) aus BGBl. I Nr. 148/2020, Art. 13 (`NOR40173781`) aus BGBl. I Nr. 112/2015, Art. 115 (`NOR40202533`) aus BGBl. I Nr. 32/2018.

Diese Bestimmungen sagen nicht, was zu tun ist, sondern **welche Novelle welchen Rechtsakt der Europäischen Union umsetzt**. Das Modul erfasst sie als Katalog (`Umsetzung`: Novelle und Rechtsakt; `Rechtsakt` führt jede Richtlinie einmal, mit einheitlicher Kennung) und rechnet daraus: welche Rechtsakte eine Novelle umsetzt (`rechtsakteDerNovelle`), welche Novellen einen Rechtsakt umsetzen (`novellenZuRechtsakt`) und seit wann (`umsetzungSeit`: der früheste angeordnete Beginn des Inkrafttretens der umsetzenden Novellen aus `StPO.KraftTretenDaten`; hängt ein Beginn vom Kundmachungstag ab oder steht eine Novelle nicht in § 514, ist er nicht bestimmbar). Die einzelnen Bestimmungen, die jede Novelle umsetzt (Paragraphen und Absätze), sind Text der Stellen und nicht eigene Daten.

Zitate:
* **§ 516a StPO:**
  * § 516a Abs 1: „§§ 50, 171 Abs. 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 195/2013 dienen der Umsetzung der Richtlinie 2012/13/EU über das Recht auf Belehrung und Unterrichtung in Strafverfahren ABl. Nr. L 142 vom 01. 06. 2012 S 1.“
  * § 516a Abs 2: „§§ 56, 164 Abs. 1, 381 Abs. 6 und 393 Abs. 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 195/2013 dienen der Umsetzung der Richtlinie 2010/64/EU über das Recht auf Dolmetschleistungen und Übersetzungen in Strafverfahren, ABl. Nr. L 280 vom 26. 10.2010 S 1.“
  * § 516a Abs 3: „§ 445 Abs. 2a in der Fassung des Bundesgesetzblattes BGBl. I Nr. 112/2015 dient der Umsetzung der Richtlinie 2014/42/EU des Europäischen Parlaments und des Rates über die Sicherstellung und Einziehung von Erträgen aus Straftaten in der EU ABl. Nr. L 127 vom 29.04.2014 S 39 in der Fassung der Berichtigung ABl. Nr. L 138 vom 13.05.2014 S 114. §§ 10 Abs. 2, 25 Abs. 7, 65 Z 1 lit. a und b, 66 Abs. 1 Z 1a, 1b und 5, Abs. 3 und 4, 66a, 70, 80 Abs. 1, 156 Abs. 1 Z 2, 165 Abs. 3 und 4, 172 Abs. 4, 177 Abs. 5, 181a, 195 Abs. 2 und 196 Abs. 2 in der Fassung des Bundesgesetzblattes BGBl. I Nr. 26/2016 dienen der Umsetzung der Richtlinie 2012/29/EU über Mindeststandards für die Rechte, die Unterstützung und den Schutz von Opfern von Straftaten sowie zur Ersetzung des Rahmenbeschlusses 2001/220/JI ABl. Nr. L 315 vom 14.11.2012 S 57.“
  * § 516a Abs 4: „§§ 50 Abs. 3, 59 Abs. 1 und 2, 157 Abs. 2, 163 Abs. 4, 164 Abs. 2, 171 Abs. 4 Z 2 lit. a und c und 249 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 26/2016 dienen der Umsetzung der Richtlinie 2013/48/EU über das Recht auf Zugang zu einem Rechtsbeistand in Strafverfahren und in Verfahren zur Vollstreckung des Europäischen Haftbefehls sowie über das Recht auf Benachrichtigung eines Dritten bei Freiheitsentzug und das Recht auf Kommunikation mit Dritten und mit Konsularbehörden während des Freiheitsentzugs, ABl. Nr. L 294 vom 06. 11.2013 S 1.“
  * § 516a Abs 5: „§ 409 Abs. 2 in der Fassung des Bundesgesetzblattes BGBl. I Nr. 26/2016 dient der Umsetzung der Richtlinie 2014/42/EU über die Sicherstellung und Einziehung von Tatwerkzeugen und Erträgen aus Straftaten in der Europäischen Union, ABl. Nr. L 127 vom 29.04.2014 S 39, in der Fassung der Berichtigung ABl. Nr. L 138 vom 13.05.2014 S 114.“
  * § 516a Abs 6: „§§ 59 Abs. 1 und 4 und 174 Abs. 1 in der Fassung des Bundesgesetzblattes BGBl. I Nr. 121/2016 dienen der Umsetzung der Richtlinie 2013/48/EU über das Recht auf Zugang zu einem Rechtsbeistand in Strafverfahren und in Verfahren zur Vollstreckung des Europäischen Haftbefehls sowie über das Recht auf Benachrichtigung eines Dritten bei Freiheitsentzug und das Recht auf Kommunikation mit Dritten und mit Konsularbehörden während des Freiheitsentzugs, ABl. Nr. L 294 vom 06.11.2013 S. 1.“
  * § 516a Abs 7: „§§ 20a Abs. 3 und 99 Abs. 5 in der Fassung des BGBl. I Nr. 28/2018 dienen der Umsetzung der Richtlinie (EU) 2014/41 über die Europäische Ermittlungsanordnung, ABl. Nr. L 130 vom 01.05.2014, S. 1.“
  * § 516a Abs 8: „§ 221 Abs. 1 und § 430 Abs. 5 in der Fassung des Bundesgesetzes BGBl. I Nr. 27/2018 dienen der Umsetzung der Richtlinie (EU) 2016/343 über die Stärkung bestimmter Aspekte der Unschuldsvermutung und des Rechts auf Anwesenheit in der Verhandlung im Strafverfahren, ABl. Nr. L 65 vom 11.03.2016 S. 1.“
  * § 516a Abs 9: „§ 135a, § 136 Abs. 1 Z 3, § 137 Abs. 1, § 138 Abs. 1 und 2, § 140 Abs. 1 Z 2 und 4, § 144 Abs. 3, § 145 Abs. 3 und 4, § 147 Abs. 1 Z 2a und 5 und Abs. 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 27/2018 dienen der Umsetzung der Richtlinie (EU) 2017/541 zur Terrorismusbekämpfung und zur Ersetzung des Rahmenbeschlusses 2002/475/JI des Rates und zur Änderung des Beschlusses 2005/671/JI des Rates, ABl. Nr. L 88 vom 15.03.2017 S. 6.“
  * § 516a Abs 10: „§ 66 Abs. 2 und § 70 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 70/2018 dienen der Umsetzung der Richtlinie (EU) 2017/541 zur Terrorismusbekämpfung und zur Ersetzung des Rahmenbeschlusses 2002/475/JI des Rates und zur Änderung des Beschlusses 2005/671/JI des Rates, ABl. Nr. L 88 vom 15.03.2017 S. 6.“
  * § 516a Abs 11: „§ 59 Abs. 5, § 61 Abs. 2, § 62 Abs. 2a und § 171 Abs. 4 Z 2 in der Fassung des Bundesgesetzes BGBl. I. Nr. 20/2020 dienen der Umsetzung der Richtlinie (EU) 2016/1919 über Prozesskostenhilfe für Verdächtige und beschuldigte Personen in Strafverfahren sowie für gesuchte Personen in Verfahren zur Vollstreckung eines Europäischen Haftbefehls, ABl. Nr. L 297 vom 04.11.2016 S. 1.“
  * § 516a Abs 12: „§ 66b in der Fassung des Bundesgesetzblattes BGBl. I Nr. 148/2020 dient der Umsetzung der Richtlinie 2012/29/EU über Mindeststandards für die Rechte, die Unterstützung und den Schutz von Opfern von Straftaten sowie zur Ersetzung des Rahmenbeschlusses 2001/220/JI, ABl. Nr. L 315 vom 14.11.2012, S. 57.“
  * § 516a Abs 13: „§ 209b in der Fassung des Bundesgesetzes BGBl. I Nr. 243/2021 dient der Umsetzung der Richtlinie 2019/1/EU zur Stärkung der Wettbewerbsbehörden der Mitgliedstaaten im Hinblick auf eine wirksamere Durchsetzung der Wettbewerbsvorschriften und zur Gewährleistung des reibungslosen Funktionierens des Binnenmarkts, ABl. Nr. L 11 vom 14.01.2019 S. 3.“
  * § 516a Abs 14: „§ 66a Abs. 2 Z 5, § 431 Abs. 4 und § 434g Abs. 7 in der Fassung des Bundesgesetzblattes BGBl. I Nr. 223/2022 dienen der Umsetzung der Richtlinie 2012/29/EU über Mindeststandards für die Rechte, die Unterstützung und den Schutz von Opfern von Straftaten sowie zur Ersetzung des Rahmenbeschlusses 2001/220/JI, ABl. Nr. L 315 vom 14.11.2012 S. 57.“
  * § 516a Abs 15: „§ 59 Abs. 1, § 164 Abs. 2 und § 171 Abs. 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 34/2024 dienen der Umsetzung der Richtlinie 2013/48/EU über das Recht auf Zugang zu einem Rechtsbeistand in Strafverfahren und in Verfahren zur Vollstreckung des Europäischen Haftbefehls sowie über das Recht auf Benachrichtigung eines Dritten bei Freiheitsentzug und das Recht auf Kommunikation mit Dritten und mit Konsularbehörden während des Freiheitsentzugs, ABl. Nr. L 294 vom 06.11.2013 S. 1.“
  * § 516a Abs 16 Satz 1: „§ 69 Abs. 3, § 109 Z 1 lit. a, Z 1a, § 110 Abs. 3, § 113 Abs. 2, § 114 Abs. 1, Abs. 1a und Abs. 2, § 115 Abs. 1, § 115e Abs. 2, § 367, § 379, § 408 Abs. 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 157/2024 dienen der Umsetzung der Richtlinie 2024/1260/EU über die Abschöpfung und Einziehung von Vermögenswerten, ABl. Nr. L 1260 vom 24.04.2024 S 1. § 115i in der Fassung des Bundesgesetzes BGBl. I Nr. 157/2024 dient der Umsetzung der Richtlinie 2016/680/EU zum Schutz natürlicher Personen bei der Verarbeitung personenbezogener Daten durch die zuständigen Behörden zum Zwecke der Verhütung, Ermittlung, Aufdeckung oder Verfolgung von Straftaten oder der Strafvollstreckung sowie zum freien Datenverkehr und zur Aufhebung des Rahmenbeschlusses 2008/977/JI des Rates, ABl. Nr. L 119 vom 27.4.2016 S. 1.“
  * § 516a Abs 16 Satz 2: „§ 195 Abs. 2, § 197a, § 197b und § 197c in der Fassung des Bundesgesetzes BGBl. I Nr. 157/2024 dienen der Umsetzung der Richtlinie 2012/29/EU über Mindeststandards für die Rechte, die Unterstützung und den Schutz von Opfern von Straftaten sowie zur Ersetzung des Rahmenbeschlusses 2001/220/JI, ABl. Nr. L 315 vom 14.11.2012 S. 57.“
  * § 516a Abs 16 Satz 3: „§ 286 Abs. 1 und 2, § 294 Abs. 5, § 296 Abs. 3 und § 471 in der Fassung des Bundesgesetzes BGBl. I Nr. 157/2024 dienen der Umsetzung der Richtlinie 2016/343/EU über die Stärkung bestimmter Aspekte der Unschuldsvermutung und des Rechts auf Anwesenheit in der Verhandlung im Strafverfahren, ABl. Nr. L 65 vom 11.03.2016 S. 1.“
* **Art. 1 StPO (BGBl. I Nr. 34/2015):**
  * Art 1: „Dieses Bundesgesetz dient der Umsetzung der Richtlinie 2009/138/EG betreffend die Aufnahme und Ausübung der Versicherungs- und der Rückversicherungstätigkeit (Solvabilität II) (Neufassung), (ABl. Nr. L 335 vom 17.12.2009 S. 1), zuletzt geändert durch die Richtlinie 2014/51/EU ABl. Nr. L 153 vom 22.05.2014 S. 1“
* **Art. 3 StPO (BGBl. I Nr. 116/2003):**
  * Art 3 Abs 1: „Artikel 1 Z 3, 4, 12 bis 18 sowie 22 und Artikel 2 Z 1 dieses Bundesgesetzes dienen der Umsetzung der Richtlinie 2011/93/EU zur Bekämpfung des sexuellen Missbrauchs und der sexuellen Ausbeutung von Kindern sowie der Kinderpornografie sowie zur Ersetzung des Rahmenbeschlusses 2004/68/JI, ABl. Nr. L 335 vom 17.12.2011 S. 1, in der Fassung der Berichtigung ABl. Nr. L 18 vom 21.1.2012 S. 7.“
  * Art 3 Abs 2: „Artikel 1 Z 5 dieses Bundesgesetzes dient der Umsetzung der Richtlinie 2011/36/EU zur Verhütung und Bekämpfung des Menschenhandels und zum Schutz seiner Opfer sowie zur Ersetzung des Rahmenbeschlusses 2002/629/JI, ABl. Nr. L 101 vom 15.4.2011 S. 1.“
* **Art. 5 StPO (BGBl. I Nr. 111/2019):**
  * Art 5: „Dieses Bundesgesetz dient der Umsetzung der Richtlinie (EU) 2017/1371 über die strafrechtliche Bekämpfung von gegen die finanziellen Interessen der Union gerichtetem Betrug, ABl. Nr. L 198 vom 28.07.2017 S 29, in der Fassung der Berichtigung ABl. Nr. L 350 vom 29.12.2017 S. 50.“
* **Art. 12 StPO (BGBl. I Nr. 148/2020):**
  * Art 12: „Der Inhalt dieser Vorschrift wurde nach den Bestimmungen der Richtlinie (EU) 2015/1535 des Europäischen Parlaments und des Rates vom 9. September 2015 über ein Informationsverfahren auf dem Gebiet der technischen Vorschriften und der Vorschriften für die Dienste der Informationsgesellschaft zu den Notifizierungsnummern 2020/547/A und 2020/548/A notifiziert.“
* **Art. 13 StPO (BGBl. I Nr. 112/2015):**
  * Art 13 Abs 1: „Artikel 1 Z 2 und Artikel 3 Z 28 dieses Bundesgesetzes dient der Umsetzung der Richtlinie 2014/42/EU des Europäischen Parlaments und des Rates über die Sicherstellung und Einziehung von Erträgen aus Straftaten in der EU ABl. Nr. L 127 vom 29.04.2014 S 39 in der Fassung der Berichtigung ABl. Nr. L 138 vom 13.05.2014 S 114.“
  * Art 13 Abs 2: „Artikel 1 Z 13 und 182 dieses Bundesgesetzes dienen der Umsetzung der Richtlinie 2014/62/EU des Europäischen Parlaments und des Rates zum strafrechtlichen Schutz des Euro und anderer Währungen gegen Geldfälschung und zur Ersetzung des Rahmenbeschlusses 2000/383/JI des Rates, ABl. Nr. L 151 vom 21.05.2014 S 1.“
  * Art 13 Abs 3: „Artikel 1 Z 6, 54, 65 bis 69 dieses Bundesgesetzes dienen der Umsetzung Richtlinie des Europäischen Parlaments und des Rates über Angriffe auf Informationssysteme und zur Aufhebung des Rahmenbeschlusses 2005/222/JI des Rates ABl. Nr. L 218 vom 14.08.2013 S 8.“
* **Art. 115 StPO (BGBl. I Nr. 32/2018):**
  * Art 115 Abs 1: „Art. 103, 104, 105, 106, 107, 108, 109, 112 und 114 dieses Bundesgesetzes dienen der Durchführung der Verordnung (EU) 2016/679 zum Schutz natürlicher Personen bei der Verarbeitung personenbezogener Daten, zum freien Datenverkehr und zur Aufhebung der Richtlinie 95/46/EG (Datenschutz-Grundverordnung), ABl. Nr. L 119 vom 4.5.2016 S. 1.“
  * Art 115 Abs 2: „Art. 101, 102, 110, 111 und 113 dieses Bundesgesetzes dienen der Umsetzung der Richtlinie (EU) 2016/680 zum Schutz natürlicher Personen bei der Verarbeitung personenbezogener Daten durch die zuständigen Behörden zum Zwecke der Verhütung, Ermittlung, Aufdeckung oder Verfolgung von Straftaten oder der Strafvollstreckung sowie zum freien Datenverkehr und zur Aufhebung des Rahmenbeschlusses 2008/977/JI des Rates, ABl. Nr. L 119 vom 4.5.2016 S. 89.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026, RIS Justiz, mit Text, erste 10 Treffer: § 516a (0 Treffer). 0 Treffer heißt nur, dass unter der Norm im RIS nichts verzeichnet ist. Nicht abgefragt: die Artikel Art. 1, 3, 5, 12, 13 und 115 (Rechtsprechung dazu führt das RIS nicht unter ‚StPO Art. …‘), VwGH und VfGH.

## Spannungen

## Befunde

* **Katalog (`zahlen`):** 20 Umsetzungen in § 516a (Abs 1 bis 16), neun in den Übergangsartikeln; der Katalog führt jede Novelle mit ihrem Rechtsakt.
* **Abfragen (`rechtsakte_beispiele`, `novellen_beispiele`):** BGBl. I Nr. 157/2024 setzt vier Rechtsakte um (2024/1260, 2016/680, 2012/29, 2016/343); die Richtlinie 2012/29 (Opferrechte) setzen die Novellen 26/2016, 148/2020, 223/2022 und 157/2024 um, die Richtlinie 2016/680 die Novellen 157/2024 (§ 516a) und 32/2018 (Art. 115).
* **Seit wann (`umsetzung_seit_beispiele`):** 2016/343 seit 1. Juni 2018, 2012/29 seit 1. Juni 2016, 2016/680 seit 25. Mai 2018. Nicht bestimmbar (none) sind 2014/42 (§ 514 Abs 31: § 126 Abs 4 ab dem Tag nach der Kundmachung), 2013/48 (Abs 54: 34/2024 ebenso), 2017/541 (70/2018 ohne Eintrag in § 514) und 2011/93, 2011/36 (116/2003 ohne Eintrag).
* **Keine Richtlinie doppelt (`keine_richtlinie_doppelt`):** Der Text schreibt ‚2016/680/EU‘ (§ 516a) und ‚(EU) 2016/680‘ (Art. 115); beides ist ein Rechtsakt.
* **Kreuzprüfung mit § 514 (`novellen_in_514`):** Jede in § 516a genannte Novelle außer BGBl. I Nr. 70/2018 hat in § 514 einen Eintrag. § 516a Abs 10 nennt BGBl. I Nr. 70/2018; § 514 Abs 40 setzt am 1. November 2018 ‚§ 66 Abs 2, § 70 Abs 1 … und § 516a Abs 8 bis 10‘ in Kraft, ohne ein Bundesgesetz zu nennen.
* **Art. 3 (Dokument ‚BGBl. I Nr. 116/2003‘):** Das RIS führt Art. 3 mit der Überschrift ‚Übergangsbestimmungen aus BGBl. I Nr. 116/2003‘, der Text nennt aber Richtlinien von 2011 und 2012; § 514 Abs 23 kennt ‚BGBl. I Nr. 116/2013‘. Das Modell übernimmt die Bezeichnung des RIS (Novelle 2003/116) und rechnet damit nicht (`novellen_in_514` betrifft nur § 516a); die Abweichung ist unbelegt und steht auf der Kandidatenliste zur Prüfung am PDF.
* **Art. 12:** Er enthält keine Umsetzung, sondern den Notifikationsvermerk nach der Richtlinie (EU) 2015/1535 (Notifizierungsnummern 2020/547/A und 2020/548/A) und steht deshalb nicht im Katalog (siehe ‚Nicht modelliert‘).

**Annahmen:**

* Die Kennung eines Rechtsakts ist Jahr und Nummer ohne ‚EU‘ oder ‚EG‘; Schreibweisen mit und ohne Zusatz meinen denselben Rechtsakt.
* ‚Dient der Umsetzung‘ ist nur Zuordnung; eine Frist zur Umsetzung nennt der Text nicht, das Modul rechnet sie nicht.

## Mutationstest

`tools/mutiere.py`, `-j 2` (ohne die Tabellen `umsetzungen516a` und `umsetzungenArtikel`), Endstand 21. 12. 2026 (nach dem Review): 18 Mutanten, 10 gültig, 9 getötet, 1 überlebt, 8 ungültig. Der Überlebende ist gleichwertig: `Datum.le` statt `Datum.lt` in `fruehester` (bei gleichen Tagen dasselbe Datum). `novellen_in_514` und `keine_richtlinie_doppelt` brechen keinen Funktionsmutanten (Aussagen über die Tabelle). `Rechtsakt.kennung`, `beginnDerNovelle` und `umsetzungSeit` bekommen keinen gültigen Mutanten. Ein Lauf mit den Tabellen ergab 163 Mutanten, 155 gültig, 130 getötet, 25 überlebt: Überlebende sind Zahlen und Rechtsakte in Tabellenzeilen, die kein Satz festlegt (und der Überlebende oben). Die Tabellenzellen sind extern gegen den RIS-Text geprüft, nicht durch Sätze. Einzelheiten im Paketbericht `reviews/2026-12-21-stpo-paket-19.md`.

## Nicht modelliert

* @nicht-modelliert art12@NOR40229373/t1: Notifikationsvermerk (Richtlinie (EU) 2015/1535, Nummern 2020/547/A und 2020/548/A) ohne Rechenregel; er ist keine Umsetzung und hat keine Wirkung auf die Anwendung des Gesetzes.

Alle übrigen Stellen sind einer Definition oder einem Satz zugeordnet (`@key`). Nicht modelliert sind die Einzelheiten der Rechtsakte (Artikel, Fristen) und die Frage, ob die Umsetzung vollständig oder richtig ist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 516a StPO, Art. 1, 3, 5, 12, 13, 115 (Umsetzung von Richtlinien) | `rechtsakte_beispiele`, `novellen_beispiele`, `umsetzung_seit_beispiele`, `novellen_in_514`, `zahlen`

namespace AustrianLawLean.StPO.UmsetzungRichtlinien

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.StPO.KraftTreten (Novelle Wirkung Zeit Eintrag)

/-- Die Rechtsakte, die § 516a und die Übergangsartikel nennen: jede Richtlinie genau einmal (die Verordnung (EU) 2016/679 wird durchgeführt, nicht umgesetzt). -/
inductive Rechtsakt where
  | r2009_138
  | r2010_64
  | r2011_36
  | r2011_93
  | r2012_13
  | r2012_29
  | r2013_48
  /-- Die Richtlinie über Angriffe auf Informationssysteme (Art. 13 Abs 3, ABl. L 218 vom 14.08.2013); der Text nennt keine Nummer. -/
  | angriffeAufInformationssysteme
  | r2014_41
  | r2014_42
  | r2014_62
  | r2016_343
  | r2016_679
  | r2016_680
  | r2016_1919
  | r2017_541
  | r2017_1371
  | r2019_1
  | r2024_1260
  deriving DecidableEq, Repr

/-- Die einheitliche Kennung eines Rechtsakts: Jahr und Nummer ohne ‚EU‘ oder ‚EG‘ (der Text schreibt teils mit, teils ohne Zusatz). -/
def Rechtsakt.kennung : Rechtsakt → String
  | .r2009_138 => "2009/138"
  | .r2010_64 => "2010/64"
  | .r2011_36 => "2011/36"
  | .r2011_93 => "2011/93"
  | .r2012_13 => "2012/13"
  | .r2012_29 => "2012/29"
  | .r2013_48 => "2013/48"
  | .angriffeAufInformationssysteme => "Angriffe auf Informationssysteme (ABl. L 218 vom 14.08.2013)"
  | .r2014_41 => "2014/41"
  | .r2014_42 => "2014/42"
  | .r2014_62 => "2014/62"
  | .r2016_343 => "2016/343"
  | .r2016_679 => "2016/679"
  | .r2016_680 => "2016/680"
  | .r2016_1919 => "2016/1919"
  | .r2017_541 => "2017/541"
  | .r2017_1371 => "2017/1371"
  | .r2019_1 => "2019/1"
  | .r2024_1260 => "2024/1260"

/-- Eine Umsetzung: Welche Novelle welchen Rechtsakt umsetzt. -/
structure Umsetzung where
  novelle : Novelle
  rechtsakt : Rechtsakt
  deriving DecidableEq, Repr

/-- § 516a Abs 1 bis 16: Welche Novelle welche Richtlinie umsetzt (20 Umsetzungen; Abs 3 und Abs 16 nennen mehrere; die Kommentare nennen Absatz und Satz).
    @key p516a/abs1, p516a/abs2, p516a/abs3, p516a/abs4, p516a/abs5, p516a/abs6, p516a/abs7, p516a/abs8, p516a/abs9, p516a/abs10, p516a/abs11, p516a/abs12, p516a/abs13, p516a/abs14, p516a/abs15, p516a/abs16/satz1, p516a/abs16/satz2, p516a/abs16/satz3 -/
def umsetzungen516a : List Umsetzung :=
  [
    ⟨⟨2013, 195⟩, .r2012_13⟩, -- Abs 1
    ⟨⟨2013, 195⟩, .r2010_64⟩, -- Abs 2
    ⟨⟨2015, 112⟩, .r2014_42⟩, -- Abs 3 (§ 445 Abs 2a)
    ⟨⟨2016, 26⟩, .r2012_29⟩, -- Abs 3 (§§ 10 Abs 2, 25 Abs 7 u. a.)
    ⟨⟨2016, 26⟩, .r2013_48⟩, -- Abs 4
    ⟨⟨2016, 26⟩, .r2014_42⟩, -- Abs 5
    ⟨⟨2016, 121⟩, .r2013_48⟩, -- Abs 6
    ⟨⟨2018, 28⟩, .r2014_41⟩, -- Abs 7
    ⟨⟨2018, 27⟩, .r2016_343⟩, -- Abs 8
    ⟨⟨2018, 27⟩, .r2017_541⟩, -- Abs 9
    ⟨⟨2018, 70⟩, .r2017_541⟩, -- Abs 10
    ⟨⟨2020, 20⟩, .r2016_1919⟩, -- Abs 11
    ⟨⟨2020, 148⟩, .r2012_29⟩, -- Abs 12
    ⟨⟨2021, 243⟩, .r2019_1⟩, -- Abs 13
    ⟨⟨2022, 223⟩, .r2012_29⟩, -- Abs 14
    ⟨⟨2024, 34⟩, .r2013_48⟩, -- Abs 15
    ⟨⟨2024, 157⟩, .r2024_1260⟩, -- Abs 16 Satz 1 (§ 69 Abs 3 u. a.)
    ⟨⟨2024, 157⟩, .r2016_680⟩, -- Abs 16 Satz 1 (§ 115i)
    ⟨⟨2024, 157⟩, .r2012_29⟩, -- Abs 16 Satz 2
    ⟨⟨2024, 157⟩, .r2016_343⟩ -- Abs 16 Satz 3
  ]

/-- Art. 1 (Solvabilität II), Art. 3 (Kinderpornografie, Menschenhandel), Art. 5 (Schutz der finanziellen Interessen), Art. 13 (Einziehung, Euro, Informationssysteme) und Art. 115 (Datenschutz): Welche Novelle welchen Rechtsakt umsetzt oder durchführt (Art. 115 Abs 1: Durchführung der Verordnung (EU) 2016/679). Art. 3 trägt die Bezeichnung des RIS (BGBl. I Nr. 116/2003).
    @key art1/t1, art3/abs1, art3/abs2, art5/t1, art13/abs1, art13/abs2, art13/abs3, art115/abs1, art115/abs2 -/
def umsetzungenArtikel : List Umsetzung :=
  [
    ⟨⟨2015, 34⟩, .r2009_138⟩, -- Art 1
    ⟨⟨2003, 116⟩, .r2011_93⟩, -- Art 3 Abs 1
    ⟨⟨2003, 116⟩, .r2011_36⟩, -- Art 3 Abs 2
    ⟨⟨2019, 111⟩, .r2017_1371⟩, -- Art 5
    ⟨⟨2015, 112⟩, .r2014_42⟩, -- Art 13 Abs 1
    ⟨⟨2015, 112⟩, .r2014_62⟩, -- Art 13 Abs 2
    ⟨⟨2015, 112⟩, .angriffeAufInformationssysteme⟩, -- Art 13 Abs 3
    ⟨⟨2018, 32⟩, .r2016_679⟩, -- Art 115 Abs 1
    ⟨⟨2018, 32⟩, .r2016_680⟩ -- Art 115 Abs 2
  ]

/-- Alle Umsetzungen des Katalogs. -/
def alle : List Umsetzung := umsetzungen516a ++ umsetzungenArtikel

/-- Die Rechtsakte, die eine Novelle umsetzt (in der Reihenfolge des Katalogs, jeder einmal). -/
def rechtsakteDerNovelle (n : Novelle) : List Rechtsakt :=
  ((alle.filter (fun u => u.novelle == n)).map (fun u => u.rechtsakt)).eraseDups

/-- Die Novellen, die einen Rechtsakt umsetzen (in der Reihenfolge des Katalogs, ohne Wiederholung). -/
def novellenZuRechtsakt (r : Rechtsakt) : List Novelle :=
  ((alle.filter (fun u => u.rechtsakt == r)).map (fun u => u.novelle)).eraseDups

/-- Der früheste der Tage, wenn jeder bekannt ist; fehlt einer (oder gibt es keinen), ist der früheste nicht bestimmbar (none). -/
def fruehester : List (Option Datum) → Option Datum
  | [] => none
  | [d] => d
  | d :: rest =>
    match d, fruehester rest with
    | some a, some b => some (if Datum.lt b a then b else a)
    | _, _ => none

/-- Beispiele zu `fruehester`: in beiden Reihenfolgen der frühere; ein unbekannter Tag macht das Ergebnis unbestimmt, gleich wo er steht; die leere Liste ebenso. -/
theorem fruehester_beispiele :
    fruehester [some ⟨2020, 1, 1⟩, some ⟨2019, 1, 1⟩] = some ⟨2019, 1, 1⟩ ∧
    fruehester [some ⟨2019, 1, 1⟩, some ⟨2020, 1, 1⟩] = some ⟨2019, 1, 1⟩ ∧
    fruehester [some ⟨2019, 1, 1⟩] = some ⟨2019, 1, 1⟩ ∧
    fruehester [some ⟨2019, 1, 1⟩, none] = none ∧
    fruehester [none, some ⟨2019, 1, 1⟩] = none ∧
    fruehester [] = none := by
  decide

/-- Der früheste Beginn des Inkrafttretens einer Novelle unter den Einträgen einer Liste; none, wenn die Liste keinen Beginn nennt oder der Beginn eines Eintrags vom Kundmachungstag abhängt (dann kann er früher liegen als die festen Daten). -/
def beginnIn (liste : List Eintrag) (n : Novelle) : Option Datum :=
  fruehester ((liste.filter (fun e => e.wirkung == Wirkung.inKraft && e.novellen.contains n)).map (fun e => e.zeit.wirksamAb none))

/-- Der früheste Beginn des Inkrafttretens einer Novelle in § 514 (alle Einträge aus `StPO.KraftTretenDaten`). -/
def beginnDerNovelle (n : Novelle) : Option Datum := beginnIn AustrianLawLean.StPO.KraftTretenDaten.alle n

/-- Seit wann ein Rechtsakt umgesetzt wird: der früheste Beginn unter den umsetzenden Novellen; none, wenn einer davon nicht bestimmbar ist (kundmachungsabhängiger Beginn oder kein Eintrag in § 514). -/
def umsetzungSeit (r : Rechtsakt) : Option Datum := fruehester ((novellenZuRechtsakt r).map beginnDerNovelle)

/-- Beispiele: Die Novelle 157/2024 setzt vier Rechtsakte um, die Novelle 70/2018 einen, die Novelle 112/2015 drei (die Richtlinie 2014/42 einmal, obwohl § 516a und Art. 13 sie nennen), eine unbekannte Novelle keinen. -/
theorem rechtsakte_beispiele :
    rechtsakteDerNovelle ⟨2024, 157⟩ = [.r2024_1260, .r2016_680, .r2012_29, .r2016_343] ∧
    rechtsakteDerNovelle ⟨2018, 70⟩ = [.r2017_541] ∧
    rechtsakteDerNovelle ⟨2016, 26⟩ = [.r2012_29, .r2013_48, .r2014_42] ∧
    rechtsakteDerNovelle ⟨2015, 112⟩ = [.r2014_42, .r2014_62, .angriffeAufInformationssysteme] ∧
    rechtsakteDerNovelle ⟨1999, 1⟩ = [] := by
  decide

/-- Beispiele: Die Novellen zu den Richtlinien 2012/29, 2016/680 (§ 516a und Art. 115 unter einer Kennung), 2016/343 und 2017/1371. -/
theorem novellen_beispiele :
    novellenZuRechtsakt .r2012_29 = [⟨2016, 26⟩, ⟨2020, 148⟩, ⟨2022, 223⟩, ⟨2024, 157⟩] ∧
    novellenZuRechtsakt .r2016_680 = [⟨2024, 157⟩, ⟨2018, 32⟩] ∧
    novellenZuRechtsakt .r2016_343 = [⟨2018, 27⟩, ⟨2024, 157⟩] ∧
    novellenZuRechtsakt .r2017_1371 = [⟨2019, 111⟩] := by
  decide

/-- Beispiele: Beginn der Umsetzung der Richtlinien 2016/343 (1. Juni 2018), 2012/29 (1. Juni 2016), 2016/680 (25. Mai 2018, die frühere der beiden Novellen) und 2017/1371; nicht bestimmbar für 2014/42 (§ 126 Abs 4 in der Fassung 112/2015 wirkt ab dem Tag nach der Kundmachung), 2017/541 (Novelle 70/2018 ohne Eintrag in § 514), 2013/48 (34/2024 ab Folgetag) und 2011/93 (Novelle 116/2003 ohne Eintrag). -/
theorem umsetzung_seit_beispiele :
    umsetzungSeit .r2016_343 = some ⟨2018, 6, 1⟩ ∧
    umsetzungSeit .r2012_29 = some ⟨2016, 6, 1⟩ ∧
    umsetzungSeit .r2016_680 = some ⟨2018, 5, 25⟩ ∧
    umsetzungSeit .r2017_1371 = some ⟨2019, 12, 28⟩ ∧
    umsetzungSeit .r2014_42 = none ∧
    umsetzungSeit .r2017_541 = none ∧
    umsetzungSeit .r2013_48 = none ∧
    umsetzungSeit .r2011_93 = none ∧
    beginnDerNovelle ⟨2018, 70⟩ = none ∧
    beginnDerNovelle ⟨2018, 27⟩ = some ⟨2018, 6, 1⟩ := by
  decide

/-- Beispiele zu `beginnIn`: Von mehreren festen Beginnen zählt der früheste, auch wenn er nicht zuerst steht; ‚mit Ablauf‘ zählt ab dem Folgetag; ein Außerkrafttreten und der Eintrag einer anderen Novelle zählen nicht; ein kundmachungsabhängiger Beginn macht das Ergebnis unbestimmt. -/
theorem beginn_in_beispiele :
    beginnIn [⟨"a", [⟨2020, 1⟩], .inKraft, .ab ⟨2020, 5, 1⟩⟩, ⟨"b", [⟨2020, 1⟩], .inKraft, .ab ⟨2019, 1, 1⟩⟩,
              ⟨"c", [⟨2020, 1⟩], .ausserKraft, .ab ⟨2018, 1, 1⟩⟩, ⟨"e", [⟨2021, 2⟩], .inKraft, .ab ⟨2017, 1, 1⟩⟩] ⟨2020, 1⟩ = some ⟨2019, 1, 1⟩ ∧
    beginnIn [⟨"a", [⟨2020, 1⟩], .inKraft, .mitAblauf ⟨2019, 12, 31⟩⟩] ⟨2020, 1⟩ = some ⟨2020, 1, 1⟩ ∧
    beginnIn [⟨"a", [⟨2020, 1⟩], .inKraft, .ab ⟨2020, 5, 1⟩⟩, ⟨"d", [⟨2020, 1⟩], .inKraft, .folgetagKundmachung⟩] ⟨2020, 1⟩ = none ∧
    beginnIn [] ⟨2020, 1⟩ = none := by
  decide

/-- Kreuzprüfung: Jede in § 516a genannte Novelle hat in § 514 einen Eintrag, außer BGBl. I Nr. 70/2018. -/
theorem novellen_in_514 :
    (umsetzungen516a.filter (fun u => !(AustrianLawLean.StPO.KraftTretenDaten.alle.any (fun e => e.novellen.contains u.novelle)))).map (fun u => u.novelle)
      = [⟨2018, 70⟩] := by
  decide

/-- Zahlen: 20 Umsetzungen in § 516a, neun in den Artikeln, 19 verschiedene Rechtsakte. -/
theorem zahlen : umsetzungen516a.length = 20 ∧ umsetzungenArtikel.length = 9 ∧ alle.length = 29 ∧
    (alle.map (fun u => u.rechtsakt)).eraseDups.length = 19 := by
  decide

/-- Allsatz über die Tabelle: Keine Richtlinie ist unter zwei Einträgen geführt: Zwei Zeilen mit gleicher Kennung meinen denselben Rechtsakt. -/
theorem keine_richtlinie_doppelt (u v : Umsetzung) (_hu : u ∈ alle) (_hv : v ∈ alle)
    (h : u.rechtsakt.kennung = v.rechtsakt.kennung) : u.rechtsakt = v.rechtsakt := by
  have key : ∀ a b : Rechtsakt, a.kennung = b.kennung → a = b := by
    intro a b
    cases a <;> cases b <;> simp [Rechtsakt.kennung]
  exact key _ _ h

end AustrianLawLean.StPO.UmsetzungRichtlinien
