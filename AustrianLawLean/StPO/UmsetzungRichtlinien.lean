import AustrianLawLean.StPO.KraftTretenDaten

/-!
# Umsetzung von Richtlinien der Europäischen Union (§ 516a StPO und Übergangsartikel)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 516a (`NOR40267210`), Art. 1 (`NOR40168816`) aus BGBl. I Nr. 34/2015, Art. 3 (`NOR40152336`) aus BGBl. I Nr. 116/2003, Art. 5 (`NOR40219962`) aus BGBl. I Nr. 111/2019, Art. 12 (`NOR40229373`) aus BGBl. I Nr. 148/2020, Art. 13 (`NOR40173781`) aus BGBl. I Nr. 112/2015, Art. 115 (`NOR40202533`) aus BGBl. I Nr. 32/2018.

Diese Bestimmungen sagen nicht, was zu tun ist, sondern **welche Novelle welchen Rechtsakt der Europäischen Union umsetzt**. Das Modul erfasst sie als Katalog (`Umsetzung`: Fundstelle, Novelle, Rechtsakt) und rechnet daraus: welche Rechtsakte eine Novelle umsetzt (`rechtsakteDerNovelle`), welche Novellen einen Rechtsakt umsetzen (`novellenZuRechtsakt`) und seit wann (`umsetzungSeit`: der früheste angeordnete Beginn des Inkrafttretens der umsetzenden Novellen aus `StPO.KraftTretenDaten`; kundmachungsabhängige Beginne bleiben außer Betracht). Die einzelnen Bestimmungen, die jede Novelle umsetzt (Paragraphen und Absätze), sind Text der Stellen und nicht eigene Daten.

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
* **Abfragen (`rechtsakte_beispiele`, `novellen_beispiele`):** BGBl. I Nr. 157/2024 setzt vier Rechtsakte um (2024/1260/EU, 2016/680/EU, 2012/29/EU, 2016/343/EU); die Richtlinie 2012/29/EU (Opferrechte) setzen die Novellen 26/2016, 148/2020, 223/2022 und 157/2024 um, die Richtlinie 2013/48/EU (Rechtsbeistand) die Novellen 26/2016, 121/2016 und 34/2024.
* **Seit wann (`umsetzung_seit_beispiele`):** Die Richtlinie 2016/343/EU wird seit dem 1. Juni 2018 umgesetzt (Novelle 27/2018, Abs 37 Z 1), die Richtlinie 2012/29/EU seit dem 1. Juni 2016 (Novelle 26/2016, Abs 32). Für die Richtlinie 2017/541 steht die Novelle 70/2018 nicht in § 514; es zählt nur 27/2018.
* **Kreuzprüfung mit § 514 (`novellen_in_514`):** Jede in § 516a genannte Novelle außer BGBl. I Nr. 70/2018 hat in § 514 einen Eintrag. § 516a Abs 10 nennt BGBl. I Nr. 70/2018; § 514 Abs 40 setzt am 1. November 2018 ‚§ 66 Abs 2, § 70 Abs 1 … und § 516a Abs 8 bis 10‘ in Kraft, ohne ein Bundesgesetz zu nennen.
* **Art. 3 (Dokument ‚BGBl. I Nr. 116/2003‘):** Das RIS führt Art. 3 mit der Überschrift ‚Übergangsbestimmungen aus BGBl. I Nr. 116/2003‘, der Text nennt aber Richtlinien von 2011 und 2012; § 514 Abs 23 kennt ‚BGBl. I Nr. 116/2013‘. Das Modell übernimmt die Bezeichnung des RIS (Novelle 2003/116) und rechnet damit nicht (`novellen_in_514` betrifft nur § 516a); die Abweichung ist unbelegt und steht auf der Kandidatenliste zur Prüfung am PDF.
* **Art. 12:** Er enthält keine Umsetzung, sondern den Notifikationsvermerk nach der Richtlinie (EU) 2015/1535 (Notifizierungsnummern 2020/547/A und 2020/548/A) und steht deshalb nicht im Katalog (siehe ‚Nicht modelliert‘).

**Annahmen:**

* Die Kennung eines Rechtsakts ist so geschrieben, wie der Text sie nennt (‚2012/29/EU‘, ‚2014/41‘ ohne Zusatz); verschieden geschriebene Kennungen desselben Rechtsakts gelten als verschieden.
* ‚Dient der Umsetzung‘ ist nur Zuordnung; eine Frist zur Umsetzung nennt der Text nicht, das Modul rechnet sie nicht.

## Mutationstest

`tools/mutiere.py`, `-j 2` (ohne die Tabellen `umsetzungen516a` und `umsetzungenArtikel`), Endstand 21. 12. 2026: 21 Mutanten, 13 gültig, 12 getötet, 1 überlebt, 8 ungültig. Der Überlebende ist gleichwertig: `Datum.le` statt `Datum.lt` in `frueherer` (bei gleichen Tagen dasselbe Datum). `novellen_in_514` bricht keinen Mutanten (Abgleich der Tabelle mit § 514). `beginnDerNovelle` und `umsetzungSeit` bekommen keinen gültigen Mutanten; dafür 2 Handmutanten, beide getötet. Die Tabellenzellen sind extern gegen den RIS-Text geprüft (0 Abweichungen), nicht mutiert. Einzelheiten im Paketbericht `reviews/2026-12-21-stpo-paket-19.md`.

## Nicht modelliert

* @nicht-modelliert art12@NOR40229373/t1: Notifikationsvermerk (Richtlinie (EU) 2015/1535, Nummern 2020/547/A und 2020/548/A) ohne Rechenregel; er ist keine Umsetzung und hat keine Wirkung auf die Anwendung des Gesetzes.

Alle übrigen Stellen sind einer Definition oder einem Satz zugeordnet (`@key`). Nicht modelliert sind die Einzelheiten der Rechtsakte (Artikel, Fristen) und die Frage, ob die Umsetzung vollständig oder richtig ist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 516a StPO, Art. 1, 3, 5, 12, 13, 115 (Umsetzung von Richtlinien) | `rechtsakte_beispiele`, `novellen_beispiele`, `umsetzung_seit_beispiele`, `novellen_in_514`, `zahlen`

namespace AustrianLawLean.StPO.UmsetzungRichtlinien

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.StPO.KraftTreten (Novelle Wirkung Zeit Eintrag)

/-- Die Art des Rechtsakts, auf den eine Novelle bezogen ist. -/
inductive Art where
  | richtlinie
  | verordnung
  deriving DecidableEq, Repr

/-- Ein Rechtsakt der Europäischen Union, bezeichnet mit der Kennung, wie der Text sie nennt (etwa ‚2012/29/EU‘). -/
structure Rechtsakt where
  art : Art
  kennung : String
  deriving DecidableEq, Repr

/-- Eine Umsetzung: In welcher Fundstelle der Text steht, welche Novelle und welcher Rechtsakt gemeint ist. -/
structure Umsetzung where
  fundstelle : String
  novelle : Novelle
  rechtsakt : Rechtsakt
  deriving DecidableEq, Repr

/-- § 516a Abs 1 bis 16: Welche Novelle welche Richtlinie umsetzt (20 Umsetzungen; Abs 3 und Abs 16 nennen mehrere).
    @key p516a/abs1, p516a/abs2, p516a/abs3, p516a/abs4, p516a/abs5, p516a/abs6, p516a/abs7, p516a/abs8, p516a/abs9, p516a/abs10, p516a/abs11, p516a/abs12, p516a/abs13, p516a/abs14, p516a/abs15, p516a/abs16/satz1, p516a/abs16/satz2, p516a/abs16/satz3 -/
def umsetzungen516a : List Umsetzung :=
  [
    ⟨"1", ⟨2013, 195⟩, ⟨.richtlinie, "2012/13/EU"⟩⟩,
    ⟨"2", ⟨2013, 195⟩, ⟨.richtlinie, "2010/64/EU"⟩⟩,
    ⟨"3 (§ 445 Abs 2a)", ⟨2015, 112⟩, ⟨.richtlinie, "2014/42/EU"⟩⟩,
    ⟨"3 (§§ 10 Abs 2, 25 Abs 7 u. a.)", ⟨2016, 26⟩, ⟨.richtlinie, "2012/29/EU"⟩⟩,
    ⟨"4", ⟨2016, 26⟩, ⟨.richtlinie, "2013/48/EU"⟩⟩,
    ⟨"5", ⟨2016, 26⟩, ⟨.richtlinie, "2014/42/EU"⟩⟩,
    ⟨"6", ⟨2016, 121⟩, ⟨.richtlinie, "2013/48/EU"⟩⟩,
    ⟨"7", ⟨2018, 28⟩, ⟨.richtlinie, "2014/41"⟩⟩,
    ⟨"8", ⟨2018, 27⟩, ⟨.richtlinie, "2016/343"⟩⟩,
    ⟨"9", ⟨2018, 27⟩, ⟨.richtlinie, "2017/541"⟩⟩,
    ⟨"10", ⟨2018, 70⟩, ⟨.richtlinie, "2017/541"⟩⟩,
    ⟨"11", ⟨2020, 20⟩, ⟨.richtlinie, "2016/1919"⟩⟩,
    ⟨"12", ⟨2020, 148⟩, ⟨.richtlinie, "2012/29/EU"⟩⟩,
    ⟨"13", ⟨2021, 243⟩, ⟨.richtlinie, "2019/1/EU"⟩⟩,
    ⟨"14", ⟨2022, 223⟩, ⟨.richtlinie, "2012/29/EU"⟩⟩,
    ⟨"15", ⟨2024, 34⟩, ⟨.richtlinie, "2013/48/EU"⟩⟩,
    ⟨"16/1 (§ 69 Abs 3 u. a.)", ⟨2024, 157⟩, ⟨.richtlinie, "2024/1260/EU"⟩⟩,
    ⟨"16/1 (§ 115i)", ⟨2024, 157⟩, ⟨.richtlinie, "2016/680/EU"⟩⟩,
    ⟨"16/2", ⟨2024, 157⟩, ⟨.richtlinie, "2012/29/EU"⟩⟩,
    ⟨"16/3", ⟨2024, 157⟩, ⟨.richtlinie, "2016/343/EU"⟩⟩
  ]

/-- Art. 1 (Solvabilität II), Art. 3 (Kinderpornografie, Menschenhandel), Art. 5 (Schutz der finanziellen Interessen), Art. 13 (Einziehung, Euro, Informationssysteme) und Art. 115 (Datenschutz): Welche Novelle welchen Rechtsakt umsetzt oder durchführt (Art. 115 Abs 1: Durchführung der Verordnung (EU) 2016/679). Art. 3 trägt die Bezeichnung des RIS (BGBl. I Nr. 116/2003).
    @key art1/t1, art3/abs1, art3/abs2, art5/t1, art13/abs1, art13/abs2, art13/abs3, art115/abs1, art115/abs2 -/
def umsetzungenArtikel : List Umsetzung :=
  [
    ⟨"Art 1", ⟨2015, 34⟩, ⟨.richtlinie, "2009/138/EG"⟩⟩,
    ⟨"Art 3 Abs 1", ⟨2003, 116⟩, ⟨.richtlinie, "2011/93/EU"⟩⟩,
    ⟨"Art 3 Abs 2", ⟨2003, 116⟩, ⟨.richtlinie, "2011/36/EU"⟩⟩,
    ⟨"Art 5", ⟨2019, 111⟩, ⟨.richtlinie, "2017/1371"⟩⟩,
    ⟨"Art 13 Abs 1", ⟨2015, 112⟩, ⟨.richtlinie, "2014/42/EU"⟩⟩,
    ⟨"Art 13 Abs 2", ⟨2015, 112⟩, ⟨.richtlinie, "2014/62/EU"⟩⟩,
    ⟨"Art 13 Abs 3", ⟨2015, 112⟩, ⟨.richtlinie, "Angriffe auf Informationssysteme (ABl. L 218 vom 14.08.2013)"⟩⟩,
    ⟨"Art 115 Abs 1", ⟨2018, 32⟩, ⟨.verordnung, "2016/679"⟩⟩,
    ⟨"Art 115 Abs 2", ⟨2018, 32⟩, ⟨.richtlinie, "2016/680"⟩⟩
  ]

/-- Alle Umsetzungen des Katalogs. -/
def alle : List Umsetzung := umsetzungen516a ++ umsetzungenArtikel

/-- Die Kennungen der Rechtsakte, die eine Novelle umsetzt (in der Reihenfolge des Katalogs). -/
def rechtsakteDerNovelle (n : Novelle) : List String :=
  (alle.filter (fun u => u.novelle == n)).map (fun u => u.rechtsakt.kennung)

/-- Die Novellen, die einen Rechtsakt umsetzen (in der Reihenfolge des Katalogs, ohne Wiederholung). -/
def novellenZuRechtsakt (kennung : String) : List Novelle :=
  ((alle.filter (fun u => u.rechtsakt.kennung == kennung)).map (fun u => u.novelle)).eraseDups

/-- Der frühere von zwei Tagen, wobei der erste fehlen kann (`none` zählt als noch kein Tag). -/
def frueherer (bisher : Option Datum) (neu : Datum) : Option Datum :=
  match bisher with
  | none => some neu
  | some a => if Datum.lt neu a then some neu else some a

/-- Beispiele zu `frueherer`: Ohne bisherigen Tag der neue; der frühere von zwei Tagen in beiden Reihenfolgen; bei gleichen Tagen derselbe. -/
theorem frueherer_beispiele :
    frueherer none ⟨2020, 1, 1⟩ = some ⟨2020, 1, 1⟩ ∧
    frueherer (some ⟨2020, 1, 1⟩) ⟨2019, 1, 1⟩ = some ⟨2019, 1, 1⟩ ∧
    frueherer (some ⟨2019, 1, 1⟩) ⟨2020, 1, 1⟩ = some ⟨2019, 1, 1⟩ ∧
    frueherer (some ⟨2019, 1, 1⟩) ⟨2019, 1, 1⟩ = some ⟨2019, 1, 1⟩ := by
  decide

/-- Der früheste angeordnete Beginn des Inkrafttretens einer Novelle unter den Einträgen einer Liste (`Zeit.ab`; Beginne, die vom Kundmachungstag abhängen, und Außerkrafttreten bleiben außer Betracht); `none`, wenn die Liste keinen solchen Beginn nennt. -/
def beginnIn (liste : List Eintrag) (n : Novelle) : Option Datum :=
  liste.foldl
    (fun acc e =>
      if e.wirkung == Wirkung.inKraft && e.novellen.contains n then
        match e.zeit with
        | .ab d => frueherer acc d
        | _ => acc
      else acc)
    none

/-- Der früheste angeordnete Beginn des Inkrafttretens einer Novelle in § 514 (alle Einträge aus `StPO.KraftTretenDaten`). -/
def beginnDerNovelle (n : Novelle) : Option Datum := beginnIn AustrianLawLean.StPO.KraftTretenDaten.alle n

/-- Seit wann ein Rechtsakt umgesetzt wird: der früheste Beginn unter den umsetzenden Novellen (`none`, wenn keine einen Beginn in § 514 hat). -/
def umsetzungSeit (kennung : String) : Option Datum :=
  (novellenZuRechtsakt kennung).foldl
    (fun acc n =>
      match beginnDerNovelle n with
      | some d => frueherer acc d
      | none => acc)
    none

/-- Beispiele: Die Novelle 157/2024 setzt vier Rechtsakte um, die Novelle 70/2018 einen, eine unbekannte Novelle keinen. -/
theorem rechtsakte_beispiele :
    rechtsakteDerNovelle ⟨2024, 157⟩ = ["2024/1260/EU", "2016/680/EU", "2012/29/EU", "2016/343/EU"] ∧
    rechtsakteDerNovelle ⟨2018, 70⟩ = ["2017/541"] ∧
    rechtsakteDerNovelle ⟨2016, 26⟩ = ["2012/29/EU", "2013/48/EU", "2014/42/EU"] ∧
    rechtsakteDerNovelle ⟨2019, 111⟩ = ["2017/1371"] ∧
    rechtsakteDerNovelle ⟨1999, 1⟩ = [] := by
  decide

/-- Beispiele: Die Novellen zur Richtlinie 2012/29/EU, zur Richtlinie 2013/48/EU und zu einem unbekannten Rechtsakt. -/
theorem novellen_beispiele :
    novellenZuRechtsakt "2012/29/EU" = [⟨2016, 26⟩, ⟨2020, 148⟩, ⟨2022, 223⟩, ⟨2024, 157⟩] ∧
    novellenZuRechtsakt "2013/48/EU" = [⟨2016, 26⟩, ⟨2016, 121⟩, ⟨2024, 34⟩] ∧
    novellenZuRechtsakt "2014/42/EU" = [⟨2015, 112⟩, ⟨2016, 26⟩] ∧
    novellenZuRechtsakt "2017/1371" = [⟨2019, 111⟩] ∧
    novellenZuRechtsakt "gibt es nicht" = [] := by
  decide

/-- Beispiele (die Kennungen ‚2016/680/EU‘ in § 516a und ‚2016/680‘ in Art. 115 gelten als verschieden, siehe Annahmen): Beginn der Umsetzung der Richtlinie 2016/343 (Novelle 27/2018: 1. Juni 2018), 2012/29/EU (Novelle 26/2016: 1. Juni 2016), 2014/42/EU (Novelle 112/2015: 1. Jänner 2016 als ‚ab‘-Beginn, 26/2016 später) und einer unbekannten Kennung; die Novelle 70/2018 hat in § 514 keinen Beginn. -/
theorem umsetzung_seit_beispiele :
    umsetzungSeit "2016/343" = some ⟨2018, 6, 1⟩ ∧
    umsetzungSeit "2012/29/EU" = some ⟨2016, 6, 1⟩ ∧
    umsetzungSeit "2014/42/EU" = some ⟨2016, 1, 1⟩ ∧
    umsetzungSeit "gibt es nicht" = none ∧
    umsetzungSeit "2016/680/EU" = some ⟨2025, 1, 1⟩ ∧
    umsetzungSeit "2016/680" = some ⟨2018, 5, 25⟩ ∧
    umsetzungSeit "2016/679" = some ⟨2018, 5, 25⟩ ∧
    umsetzungSeit "2017/1371" = some ⟨2019, 12, 28⟩ ∧
    beginnDerNovelle ⟨2018, 70⟩ = none ∧
    beginnDerNovelle ⟨2018, 27⟩ = some ⟨2018, 6, 1⟩ := by
  decide

/-- Beispiele zu `beginnIn`: Von mehreren Einträgen zählt der früheste ‚ab‘-Beginn, auch wenn er nicht zuerst steht; ein Außerkrafttreten, ein kundmachungsabhängiger Beginn und der Eintrag einer anderen Novelle zählen nicht; ohne Beginn `none`. -/
theorem beginn_in_beispiele :
    beginnIn [⟨"a", [⟨2020, 1⟩], .inKraft, .ab ⟨2020, 5, 1⟩⟩, ⟨"b", [⟨2020, 1⟩], .inKraft, .ab ⟨2019, 1, 1⟩⟩,
              ⟨"c", [⟨2020, 1⟩], .ausserKraft, .ab ⟨2018, 1, 1⟩⟩, ⟨"d", [⟨2020, 1⟩], .inKraft, .folgetagKundmachung⟩,
              ⟨"e", [⟨2021, 2⟩], .inKraft, .ab ⟨2017, 1, 1⟩⟩] ⟨2020, 1⟩ = some ⟨2019, 1, 1⟩ ∧
    beginnIn [⟨"d", [⟨2020, 1⟩], .inKraft, .folgetagKundmachung⟩] ⟨2020, 1⟩ = none ∧
    beginnIn [] ⟨2020, 1⟩ = none := by
  decide

/-- Kreuzprüfung: Jede in § 516a genannte Novelle hat in § 514 einen Eintrag, außer BGBl. I Nr. 70/2018. -/
theorem novellen_in_514 :
    (umsetzungen516a.filter (fun u => !(AustrianLawLean.StPO.KraftTretenDaten.alle.any (fun e => e.novellen.contains u.novelle)))).map (fun u => u.novelle)
      = [⟨2018, 70⟩] := by
  decide

/-- Zahlen: 20 Umsetzungen in § 516a, neun in den Artikeln. -/
theorem zahlen : umsetzungen516a.length = 20 ∧ umsetzungenArtikel.length = 9 ∧ alle.length = 29 := by
  decide

end AustrianLawLean.StPO.UmsetzungRichtlinien
