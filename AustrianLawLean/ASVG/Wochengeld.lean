import AustrianLawLean.MSchG.Schutzfristen
import AustrianLawLean.ASVG.Krankengeld
import AustrianLawLean.ASVG.BemessungKrankengeld
import AustrianLawLean.KBGG.Kinderbetreuungsgeld

/-!
# Wochengeld (§§ 120, 162, 163, 165, 166 ASVG)

Fassung: RIS, geltende Fassung am 6. Dezember 2026, CC BY 4.0. Allgemeines Sozialversicherungsgesetz (ASVG,
Gesetzesnummer 10008147) § 162 (`NOR40262585`), § 163 (`NOR40262586`), § 165 (`NOR40190890`), § 166
(`NOR40154278`), § 120 (`NOR40264344`), § 19a (`NOR40088140`), § 138 (`NOR40276435`, nur Abs 2). Der Betrag
nach § 162 Abs 3b Z 1 steht in der Kundmachung BGBl. II Nr. 263/2025; die Hundertsätze der Sonderzahlungen
(Abs 4) in der Satzung der Österreichischen Gesundheitskasse.

Zitate:
* **§ 162 Abs 1 Satz 1 und 2 ASVG:** „Weiblichen Versicherten gebührt für die letzten acht Wochen vor der
  voraussichtlichen Entbindung, für den Tag der Entbindung und für die ersten acht Wochen nach der
  Entbindung ein tägliches Wochengeld. Weibliche Versicherte nach Frühgeburten, Mehrlingsgeburten oder
  Kaiserschnittentbindungen erhalten das Wochengeld nach der Entbindung durch zwölf Wochen.“
* **§ 162 Abs 2 Satz 2 und 3 ASVG:** „Erfolgt die Entbindung zu einem anderen als dem vom Arzt
  angenommenen Zeitpunkt, so verkürzt oder verlängert sich die im Abs. 1 vorgesehene Frist vor der
  Entbindung entsprechend. Die Frist nach der Entbindung verlängert sich jedoch in jedem Falle bis zu dem
  Zeitpunkt, in dem das Beschäftigungsverbot nach den Vorschriften des Mutterschutzrechtes endet.“
* **§ 162 Abs 3 Satz 1 ASVG:** „Das Wochengeld gebührt in der Höhe des auf den Kalendertag entfallenden
  Teiles des durchschnittlichen in den letzten 13 Wochen (bei Versicherten, deren Arbeitsverdienst nach
  Kalendermonaten bemessen oder abgerechnet wird, in den letzten drei Kalendermonaten) vor dem Eintritt des
  Versicherungsfalles der Mutterschaft gebührenden Arbeitsverdienstes, vermindert um die gesetzlichen
  Abzüge; die auf diesen Zeitraum entfallenden Sonderzahlungen sind nach Maßgabe des Abs. 4 zu
  berücksichtigen.“
* **§ 162 Abs 3 (Auszug) ASVG:** „Fallen in den für die Ermittlung des durchschnittlichen
  Arbeitsverdienstes maßgebenden Zeitraum a) Zeiten der im § 11 Abs. 3 bezeichneten Art, b) Zeiten,
  während derer die Versicherte infolge Krankheit, eines mutterschutzrechtlichen Beschäftigungsverbotes
  oder Kurzarbeit nicht das volle Entgelt bezogen hat, c) Zeiten, während deren die versicherte Person nach
  §§ 14a bis 14e AVRAG oder einer gleichartigen Regelung nicht das volle oder kein Arbeitsentgelt bezogen
  hat oder d) Zeiten, in denen Wiedereingliederungsgeld bezogen wurde, so bleiben diese Zeiten bei der
  Ermittlung des durchschnittlichen Arbeitsverdienstes außer Betracht.“
* **§ 162 Abs 3a Satz 1 ASVG (Auszug):** „Wochengeld in Höhe des Sonderwochengeldes gebührt, sofern dies
  für die versicherte Person günstiger ist, wenn 1. nicht im gesamten Zeitraum der letzten 13 Wochen bzw.
  drei Kalendermonate vor dem Eintritt des Versicherungsfalles der Mutterschaft ein Arbeitsverdienst
  vorlag, da eine Karenz nach dem MSchG oder vergleichbaren österreichischen Rechtsvorschriften in
  Anspruch genommen wurde, oder 2. […]“
* **§ 162 Abs 3b ASVG (Auszug):** „Abweichend von Abs. 3 gebührt das Wochengeld 1. den nach § 19a Abs. 6
  als Pflichtversicherte geltenden Selbstversicherten in der Höhe von 6,83 € (Anm. 1) täglich; 2. den
  Bezieherinnen von Kinderbetreuungsgeld in der Höhe des gebührenden, täglichen Kinderbetreuungsgeldes;“
  und: „An die Stelle des in der Z 1 genannten Betrages tritt ab 1. Jänner eines jeden Jahres der unter
  Bedachtnahme auf § 108 Abs. 6 mit dem jeweiligen Anpassungsfaktor (§ 108f) vervielfachte Betrag.“
* **§ 162 Abs 4 ASVG:** „Die auf die letzten 13 Wochen bzw. auf die letzten drei Kalendermonate
  entfallenden Sonderzahlungen sind bei der Bemessung des Wochengeldes in der Weise zu berücksichtigen, daß
  der nach Abs. 3 ermittelte Netto-Arbeitsverdienst um einen durch die Satzung des Versicherungsträgers
  allgemein festzusetzenden Hundertsatz erhöht wird; der Hundertsatz kann einheitlich oder gesondert für
  bestimmte Gruppen von Versicherten unter Bedachtnahme auf den Durchschnittswert der Sonderzahlungen
  festgesetzt werden.“
* **§ 162 Abs 5 (Auszug) ASVG:** „Vom Anspruch auf Wochengeld sind ausgeschlossen: 1. Pflichtversicherte,
  die nach § 138 Abs. 2 lit. a bis e und h vom Anspruch auf Krankengeld ausgeschlossen sind, 2.
  Selbstversicherte (§ 16), […]“
* **§ 163 Abs 3 Satz 1 ASVG:** „Das Sonderwochengeld gebührt im Ausmaß des erhöhten Krankengeldes nach §
  141 Abs. 2, wobei die Bemessungsgrundlage nach § 125 anhand jenes Arbeitsverdienstes zu ermitteln ist,
  welcher dem Ende des letzten Entgeltanspruches vorangegangen ist.“
* **§ 165 ASVG:** „(1) Trifft ein Anspruch auf Wochengeld mit einem Anspruch auf Krankengeld oder einem
  Anspruch auf Wiedereingliederungsgeld zusammen, so gebührt nur das Wochengeld. (2) Die Dauer des
  Wochengeldanspruches wird auf die Höchstdauer des Krankengeldanspruches nicht angerechnet.“
* **§ 166 Abs 1 Z 2 Satz 1, Z 3 und 4 ASVG:** „Der Anspruch auf Wochengeld ruht, […] 2. solange die
  Versicherte auf Grund gesetzlicher oder vertraglicher Bestimmungen Anspruch auf Fortbezug von mehr als 50
  v. H. der vollen Geld- und Sachbezüge (§ 49 Abs. 1) hat; besteht ein Anspruch auf Weiterleistung von 50
  v. H. dieser Bezüge, so ruht das Wochengeld zur Hälfte. […] 3. solange die Versicherte während des
  Anspruches auf Wochengeld eine Erwerbstätigkeit ausübt, in der Höhe des aus dieser Erwerbstätigkeit
  erzielten Einkommens; 4. solange der Versicherten Pflegekarenzgeld nach § 21c des
  Bundespflegegeldgesetzes gewährt wird, in der Höhe des Pflegekarenzgeldes nach § 21c des
  Bundespflegegeldgesetzes.“
* **§ 120 Z 3 Satz 1 ASVG:** „Der Versicherungsfall gilt als eingetreten: […] 3. im Versicherungsfall der
  Mutterschaft mit dem Beginn der achten Woche vor der voraussichtlichen Entbindung; wenn aber die
  Entbindung vor diesem Zeitpunkt erfolgt, mit der Entbindung;“
* **§ 19a Abs 6 Satz 1 ASVG:** „Bezüglich der Gewährung von Leistungen sowohl nach diesem Bundesgesetz als
  auch nach dem Mutterschutzgesetz 1979 hat die Selbstversicherung in der Krankenversicherung die gleichen
  Rechtswirkungen wie eine Pflichtversicherung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Beträge und Hundertsätze (an der Quelle gelesen):**
* **12,19 Euro täglich für 2026** nach § 162 Abs 3b Z 1: Kundmachung der Bundesministerin für Arbeit,
  Soziales, Gesundheit, Pflege und Konsumentenschutz über die Aufwertung und Anpassung nach dem ASVG für das
  Kalenderjahr 2026, BGBl. II Nr. 263/2025 (ausgegeben am 28. November 2025), Artikel 1 § 2: „Für das
  Kalenderjahr 2026 werden die festen Beträge nach dem ASVG auf Grund des § 108 Abs. 6 ASVG wie folgt
  festgestellt:“, Z 34: „im § 162 Abs. 3b Z 1 statt 11,87 € mit 12,19 €“. Der Betrag gilt, wie jeder
  feste Betrag des § 108 Abs 6, bis zur nächsten Kundmachung. Für 2027: **12,60 Euro**, BGBl. II Nr. 386/2026
  (kundgemacht am 23. Dezember 2026, abgerufen am 26. Dezember 2026,
  https://www.ris.bka.gv.at/Dokumente/BgblAuth/BGBLA_2026_II_386/BGBLA_2026_II_386.html),
  Art 1 § 2 ersetzt in § 162 Abs 3b Z 1 ASVG den
  Betrag von 12,19 Euro durch 12,60 Euro. Eine Ausnahme von der jährlichen Vervielfachung für diesen Betrag (wie bei
  § 5 Abs 2 oder der Rezeptgebühr nach § 810 Abs 3) gibt es nicht; § 810 ASVG nennt § 162 nicht.
* **14, 17 und 21 Prozent** für Sonderzahlungen (Abs 4): Satzung der Österreichischen Gesundheitskasse,
  Neufassung, Amtliche Verlautbarung der österreichischen Sozialversicherung Nr. 68/2025 (Freigabe zur
  Abfrage 19. Dezember 2025), § 45: „Die auf die letzten drei Kalendermonate bzw. die letzten 13 Wochen
  entfallenden Sonderzahlungen sind bei der Bemessung des Wochengeldes dadurch zu berücksichtigen, dass der
  nach § 162 Abs. 3 ASVG ermittelte Nettoarbeitsverdienst um einen entsprechenden Prozentsatz erhöht wird, und
  zwar 1. bei Sonderzahlungen bis zur Höhe eines Monatsbezuges bzw. von 4 1/3 Wochenbezügen um 14 %, 2. bei
  Sonderzahlungen a) von mehr als einem Monatsbezug bis zur Höhe von zwei Monatsbezügen bzw. b) von mehr als
  4 1/3 Wochenbezügen bis zur Höhe von 8 2/3 Wochenbezügen um 17 %, 3. bei Sonderzahlungen a) von mehr als
  zwei Monatsbezügen bzw. b) von mehr als 8 2/3 Wochenbezügen um 21 %“ (Z 4: § 471f ASVG um 17 %). Die
  Satzungen der anderen Träger (BVAEB, SVS) wurden nicht gelesen; das Modell rechnet mit der Satzung der
  ÖGK. Die 2. Änderung der Satzung (avsv Nr. 15/2026, Freigabe 27. Februar 2026, in Kraft seit 1. März 2026)
  ändert nur § 21 (Sonderzahlungszuschlag beim Krankengeld), § 29, § 33, § 47 und Anhänge, nicht § 45;
  eine spätere Änderung wurde nicht gesucht.

## Rechtsprechung

Abgefragt am 6. Dezember 2026: OGH (Justiz) zu ASVG § 162 (39 Treffer, Rechtssätze im Wortlaut gelesen;
der Entscheidungstext 10ObS98/18m im RIS). VwGH-Abfrage nicht nötig: Leistungssachen entscheidet der OGH
(10 ObS) als Revisionsgericht in Sozialrechtssachen.
* **OGH RS0117195** (10ObS287/02g u. a., zuletzt 10ObS105/25a): »Das Wochengeld soll einen Ersatz für den im
  Zusammenhang mit der Entbindung stehenden Verlust des Arbeitsverdienstes darstellen. Der Gesetzgeber
  entschied sich dabei aber für das Durchschnittsprinzip, das vergangene Werte berücksichtigt, und nicht für
  das Ausfallsprinzip, das die in Zukunft voraussichtlich zu erwartende Entwicklung in Rechnung stellt. Er
  nimmt daher in Kauf, dass die Versicherte trotz des Wochengeldes einen Verdienstausfall erleiden kann
  (SSV-NF 4/19, 4/131).« (Das Modell rechnet mit dem Durchschnitt der Vergangenheit.)
* **OGH RS0084099** (10ObS85/87 u. a., zuletzt 10ObS98/18m): »Unter "Kalendertag" im Sinne des Abs 3 ist
  jeder Tag zu verstehen, der in den für die Ermittlung des durchschnittlichen Arbeitsverdienstes
  maßgebenden Zeitraum fällt. Bei der Berechnung des Wochengeldes ist daher - von den im Gesetz
  ausdrücklich vorgesehenen Ausnahmsfällen abgesehen - der für diesen Zeitraum gebührende, um die
  gesetzlichen Abzüge verminderte Arbeitsverdienst durch die Gesamtanzahl dieser Tage ohne Rücksicht darauf
  zu teilen, inwieweit die Versicherte tatsächlich Arbeitsleistungen erbracht hat und damit Anspruch auf
  Entgelt hatte.« (Das Modell teilt durch alle Kalendertage ohne die neutralen Zeiten.)
* **OGH RS0084105** (10ObS216/90 u. a.): »Der Zeitraum von dreizehn Wochen oder drei Kalendermonaten ist
  immer - entsprechend der Rechtslage vor der 11.ASVGNov - vom Beginn der Schutzfrist von nunmehr acht
  Wochen vor der (voraussichtlichen oder tatsächlichen) Entbindung an zu berechnen.«
* **OGH RS0135280** (10ObS98/24w): »Tritt der Versicherungsfall der Mutterschaft noch während des Bezugs
  von Kinderbetreuungsgeld ein, sind bei der Berechnung des Wochengeldanspruchs parallel zum
  Kinderbetreuungsgeld bezogene geringfügige Einkünfte (ohne Selbstversicherung nach § 19a ASVG) nicht zu
  berücksichtigen. § 162 Abs 3b Z 2 ASVG stellt insoweit eine abschließende Regelung der Höhe des
  Wochengeldes dar.«
* **OGH RS0070615** (10ObS181/89 u. a.) und **RS0106549** zur Länge der Schutzfrist nach der Entbindung,
  die über § 162 Abs 2 Satz 3 auch die Dauer des Wochengeldes bestimmt: siehe `MSchG/Schutzfristen`.
* **OGH RS0143801** (10ObS83/26t, 25. 8. 2026): »Der Günstigkeitsvergleich des § 162 Abs 3a Z1 ASVG ist
  nicht dadurch ausgeschlossen, dass der Versicherungsfall der Elternschaft während des Bezugs von
  Kinderbetreuungsgeld eintrat.«
* **OGH RS0131923** und **RS0132476**: siehe Spannungen.

## Spannungen

### Bezieherinnen von Rehabilitationsgeld sind vom Wochengeld ausgeschlossen, obwohl Abs 5 Z 1 lit f nicht nennt
**Art:** Analogie

**Wortlaut:** § 162 Abs 5 Z 1 ASVG: „Vom Anspruch auf Wochengeld sind ausgeschlossen: 1. Pflichtversicherte,
die nach § 138 Abs. 2 lit. a bis e und h vom Anspruch auf Krankengeld ausgeschlossen sind“ (`NOR40262585`);
§ 138 Abs 2 lit f ASVG nennt „die nach § 8 Abs. 1 Z 1 lit. d Teilversicherten“ (`NOR40276435`).

**Rechtsprechung:** OGH RS0131923 (10ObS110/17z, 20. 12. 2017): „Eine Bezieherin von Rehabilitationsgeld
ist infolge des analog mitzulesenden Verweises in § 162 Abs 5 Z 1 ASVG auf § 138 Abs 2 lit f ASVG vom
Anspruch auf Wochengeld ausgeschlossen.“

**Modell:** `ausgeschlossenWortlaut` kennt lit f nicht, `ausgeschlossenRechtsprechung` schließt sie mit
ein; `wochengeld` rechnet mit der Rechtsprechung. Der Unterschied: `rehageld_ne_wortlaut`.

### Auslandszeiten in der EU zählen nicht in den Beobachtungszeitraum
**Art:** Unionsrecht

**Wortlaut:** § 162 Abs 3 ASVG nennt als Zeiten, die „bei der Ermittlung des durchschnittlichen
Arbeitsverdienstes außer Betracht“ bleiben, nur die unter lit a bis d (`NOR40262585`); Beschäftigungszeiten
in einem anderen Mitgliedstaat nennt er nicht.

**Rechtsprechung:** OGH RS0132476 (10ObS98/18m, 22. 1. 2019): „Erzielen Versicherte während des
Beobachtungszeitraums des § 162 Abs 3 Satz 1 ASVG sowohl aus Beschäftigungen in Österreich als auch in
einem anderen Mitgliedstaat der Europäischen Union einen Arbeitsverdienst, so haben die ausländischen
Beschäftigungszeiten bei der Berechnung der Höhe des Wochengeldes als „neutrale“ Zeiten unberücksichtigt zu
bleiben (sind daher von der Gesamtanzahl der im Beobachtungszeitraum liegenden Kalendertage abzuziehen).
Dies gilt nicht für ausländische Zeiten einer Arbeitsunterbrechung infolge Urlaubs ohne Entgeltzahlung,
sofern dieser Urlaub die Dauer eines Monats überschreitet.“ Der Entscheidungstext (Rechtliche Beurteilung
2.1) stützt sich auf die VO 883/2004: „liegt ein grenzüberschreitender Sachverhalt im Sinn des Art 2 Abs 1
VO 883/2004 vor“.

**Modell:** `Beobachtung.auslandsTage` zählt als neutrale Zeit (`Wochengeld.neutraleTage`); der bloße Wortlaut würde sie
mitzählen (`neutraleTageWortlaut`). Der Unterschied: `ausland_ne_wortlaut`. Die Ausnahme (Urlaub ohne
Entgelt über einen Monat) ist nicht modelliert.

## Befunde

* **Wochengeld deckt das ganze Beschäftigungsverbot (`wochengeldTage`, `abs1_le_abs2`):** Abs 1 nennt acht
  Wochen davor, den Entbindungstag und acht (bei Früh-, Mehrlings- oder Kaiserschnittgeburt zwölf) Wochen
  danach; Abs 2 Satz 3 verlängert die Zeit danach bis zum Ende des Beschäftigungsverbots nach dem MSchG. Das
  Wochengeld ist daher nie kürzer als nach Abs 1 allein (`abs1_le_abs2`) und gleich lang, wenn sich die
  Achtwochenfrist nicht verkürzt hat (`abs1_gleich_abs2`). Bei normaler Geburt zum Termin: 113 Tage
  (`wochengeld_normal_113`).
* **Höhe aus dem Nettoverdienst der letzten drei Monate (`tagessatzDn`, `marlene_tagessatz`):** Netto durch
  alle Kalendertage des Zeitraums (ohne neutrale Zeiten), erhöht um den Satzungsprozentsatz für
  Sonderzahlungen. Mehr Netto oder mehr Sonderzahlungen ergeben nie ein niedrigeres Wochengeld
  (`tagessatz_monoton_netto`, `zuschlag_monoton`); der Zuschlag beträgt 0, 14, 17 oder 21 Prozent
  (`zuschlag_stufen`).
* **Geringfügig Beschäftigte (`geringfuegig_pauschal`):** Geringfügig Beschäftigte, die nach § 19a
  selbstversichert sind, bekommen unabhängig vom Verdienst 12,19 Euro (1 219 Cent) täglich (für Tage bis 31. Dezember 2026; ab 1. Jänner 2027
  gilt der neu kundgemachte Betrag, `tageBis2026`); ohne Selbstversicherung gar nichts (`geringfuegig_ohne_selbstversicherung`). Das einkommensabhängige
  Kinderbetreuungsgeld daraus erreicht nur die Untergrenze von 41,14 Euro
  (`selbstversichert_eae_untergrenze`).
* **Bezieherinnen von Kinderbetreuungsgeld (`kbg_bezieherin_gesamt`):** Das Wochengeld ist so hoch wie das
  tägliche Kinderbetreuungsgeld; weil dieses in Höhe des Wochengeldes ruht, ändert sich nichts am
  Gesamtbetrag.
* **Günstigkeit (`guenstigkeit_nie_weniger`):** Nach Karenz oder bei verkürzter Arbeitszeit gebührt das
  Wochengeld mindestens in Höhe des Sonderwochengeldes, wenn das günstiger ist: 60 Prozent der
  Bemessungsgrundlage des Krankengeldes (`sonderwochengeld_60_prozent`).
* **Ruhen (`ausgezahlt_le_tag`, `ausgezahlt_antiton`):** Fortzahlung von mehr als 50 Prozent der Bezüge lässt
  das Wochengeld ganz, bei genau 50 Prozent zur Hälfte ruhen; Einkommen aus Erwerbstätigkeit und
  Pflegekarenzgeld werden abgezogen. Nie wird mehr ausgezahlt als der Tagessatz.
* **Vorrang vor dem Krankengeld (`krankengeld_bei_wochengeld`):** Bei Zusammentreffen gebührt nur das
  Wochengeld; die Wochengeldzeit zählt nicht zur Höchstdauer des Krankengeldes (`wochengeld_zaehlt_nicht`).

**Annahmen:** (1) Geld in Cent; der Tagessatz wird auf ganze Cent abgerundet (das Gesetz sagt nichts zur
Rundung). (2) Das Nettoeinkommen im Beobachtungszeitraum (nach den gesetzlichen Abzügen) ist Eingabe; das
Modell rechnet Steuern und Sozialversicherungsbeiträge nicht aus. (3) „Monatsbezug“ für die Stufen der
Satzung ist der Monatsbezug (brutto, in Cent) als Eingabe; ohne Sonderzahlungen gibt es keinen Zuschlag.
(4) Der Beobachtungszeitraum ist 91 Tage (13 Wochen) oder die Zahl der Kalendertage der drei letzten
Kalendermonate (90 bis 92); beides gibt der Aufrufer als `tage` ein (OGH RS0084099). (5) Der Entbindungstag
und die Fristen sind wie in `MSchG/Schutzfristen` gezählt. (6) Die Satzung der ÖGK gilt für den Träger der
Versicherten; andere Träger können andere Hundertsätze haben.

## Nicht modelliert

* Was zum Arbeitsverdienst gehört (RS0084112, RS0126909), die Berechnung des Nettos (§ 21 Abs 3 AlVG bei
  freien Dienstnehmerinnen, Abs 3 Satz 2), die Verlängerung des Beobachtungszeitraums, wenn nur neutrale
  Zeiten vorliegen (Abs 3 Satz 7; das Modell gibt `nichtBestimmbar`), Lehrlinge (Satz 5), Zeiten des
  Bezugs von Arbeitslosengeld und Kinderbetreuungsgeld im Beobachtungszeitraum (Abs 3 Satz 4), der
  Fall des § 122 Abs 3 (Satz 8; Ende der Pflichtversicherung).
* Sonderwochengeld: hier nur der Betrag aus dem Verdienst vor der Karenz (60 Prozent der Bemessungsgrundlage);
  Anspruch, Dauer und Aufwertung (§ 163) in `ASVG/Mutterschaft157`, die Zuständigkeit (§ 163 Abs 4) nicht.
* Abs 5 Z 3 (Teilversicherte nach § 8 Abs 1 Z 1 lit f) und die lit g, i, j des § 138 Abs 2;
  Beschäftigungsverbot nach § 13a Tabakgesetz; Arbeitslose Bezieherinnen von Leistungen nach AlVG (§ 41
  AlVG, das Wochengeld folgt dort anderen Regeln). Die Anrechnung nach § 166 Abs 2 auf die Höchstdauer steht in
  `ASVG/Mutterschaft157`.
* Die Rechnung `wochengeld` verwendet den Betrag 2026 nach Abs 3b Z 1; der Betrag 2027 steht als
  `selbstversichertTag2027` daneben. Mehrfachversicherte, Hundertsätze anderer Träger als der ÖGK.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 120, 162, 163, 165, 166 ASVG, Kundmachung BGBl. II Nr. 263/2025, Satzung ÖGK § 45, OGH RS0117195, RS0084099, RS0131923, RS0132476 (Spannungen: Rehabilitationsgeld, Auslandszeiten) | `abs1_le_abs2`, `wochengeld_normal_113`, `zuschlag_monoton`, `geringfuegig_pauschal`, `kbg_bezieherin_gesamt`, `ausgezahlt_antiton`, `rehageld_ne_wortlaut`, `ausland_ne_wortlaut`

namespace AustrianLawLean.ASVG.Wochengeld

open AustrianLawLean.MSchG.Schutzfristen
open AustrianLawLean.Grundlagen

/-! ## Dauer des Wochengeldes (§ 162 Abs 1 und 2, § 120 Z 3) -/

/-- § 162 Abs 1: Tage des Wochengeldes nach dem Wortlaut des Abs 1 allein: die Tage vor der Entbindung, der
    Entbindungstag und die ersten acht Wochen (56 Tage) nach der Entbindung, bei Früh-, Mehrlings- oder
    Kaiserschnittgeburt zwölf Wochen (84 Tage). Eine Verlängerung nach Abs 2 Satz 3 ist hier nicht
    eingerechnet.
    @key 10008147/p162/abs1/satz1
    @key 10008147/p162/abs1/satz2 -/
def abs1Tage (g : Geburt) : Nat :=
  tageVorEntbindung g + 1 + (if g.besonders then 84 else 56)

/-- § 162 Abs 1 und 2 Satz 3: Tage des Wochengeldes: die Tage vor der Entbindung, der Entbindungstag und
    die Frist nach der Entbindung, die sich „in jedem Falle bis zu dem Zeitpunkt“ verlängert, „in dem das
    Beschäftigungsverbot nach den Vorschriften des Mutterschutzrechtes endet“ (`MSchG/Schutzfristen`).
    @key 10008147/p162/abs1/satz3
    @key 10008147/p162/abs2/satz3 -/
def wochengeldTage (g : Geburt) : Nat := verbotTage g

/-- Erster Tag des Wochengeldes: der Beginn der achten Woche vor der voraussichtlichen Entbindung, bei
    früherer Entbindung der Tag der Entbindung (§ 120 Z 3 Satz 1, der Tag, an dem der Versicherungsfall der
    Mutterschaft eintritt; § 162 Abs 2 Satz 2).
    @key 10008147/p162/abs2/satz2 -/
def wochengeldBeginn (g : Geburt) : Datum := ersterTagVerbot g

/-- Letzter Tag des Wochengeldes: das Ende der Schutzfrist nach der Entbindung (§ 162 Abs 2 Satz 3). -/
def wochengeldEnde (g : Geburt) : Datum := endeSchutzfristNach g

/-- Tage des Wochengeldes bis einschließlich 31. Dezember 2026. Der feste Betrag nach Abs 3b Z 1 tritt „ab
    1. Jänner eines jeden Jahres“ neu fest; für Tage ab 2027 gilt der Betrag 2027
    (`selbstversichertTag2027`). -/
def tageBis2026 (g : Geburt) : Nat :=
  (min (Datum.toTag (wochengeldEnde g)) (Datum.toTag ⟨2026, 12, 31⟩) + 1) - Datum.toTag (wochengeldBeginn g)

/-- Befund: Das Wochengeld ist nie kürzer, als Abs 1 allein ergäbe: Abs 2 Satz 3 verlängert nur. -/
theorem abs1_le_abs2 (g : Geburt) : abs1Tage g ≤ wochengeldTage g := by
  unfold abs1Tage wochengeldTage verbotTage nachTage schutzfristNachTage
  cases g.besonders <;> simp <;> omega

/-- Befund: Hat sich die Achtwochenfrist nicht verkürzt, sind beide gleich lang. -/
theorem abs1_gleich_abs2 (g : Geburt) (h : verkuerzungTage g = 0) : abs1Tage g = wochengeldTage g := by
  unfold abs1Tage wochengeldTage verbotTage nachTage schutzfristNachTage
  rw [h]
  cases g.besonders <;> simp

/-- Befund: Bei einer normalen Geburt höchstens zum Termin (ohne Freistellung) gebührt das Wochengeld 113
    Tage lang: 56 vor der Entbindung, der Entbindungstag und 56 danach. -/
theorem wochengeld_normal_113 (g : Geburt) (hb : g.besonders = false) (hf : g.freistellung = 0)
    (h56 : 56 ≤ Datum.toTag g.voraussichtlich) (hle : Datum.toTag g.tatsaechlich ≤ Datum.toTag g.voraussichtlich) :
    wochengeldTage g = 113 :=
  verbot_normal_113 g hb hf h56 hle

/-! ## Höhe des Wochengeldes für Dienstnehmerinnen (§ 162 Abs 3 und 4) -/

/-- Der Beobachtungszeitraum (Eingaben, § 162 Abs 3 und 4): Netto-Arbeitsverdienst in Cent im Zeitraum
    (ohne Sonderzahlungen), Zahl der Kalendertage, neutrale Zeiten (Abs 3 lit a bis d), Auslandszeiten in
    einem anderen Mitgliedstaat (OGH RS0132476), Sonderzahlungen und Monatsbezug (brutto, in Cent) für den
    Satzungsprozentsatz. -/
structure Beobachtung where
  /-- Gebührender Arbeitsverdienst im Zeitraum, vermindert um die gesetzlichen Abzüge (Cent). -/
  netto : Nat
  /-- Kalendertage des Zeitraums (13 Wochen: 91; drei Kalendermonate: 90 bis 92). -/
  tage : Nat
  /-- Tage nach § 162 Abs 3 lit a bis d, die außer Betracht bleiben. -/
  neutraleTage : Nat := 0
  /-- Tage einer Beschäftigung in einem anderen Mitgliedstaat der EU (OGH RS0132476). -/
  auslandsTage : Nat := 0
  /-- Auf den Zeitraum entfallende Sonderzahlungen, brutto (Cent). -/
  sonderzahlungen : Nat := 0
  /-- Monatsbezug, brutto (Cent), Maßstab der Stufen der Satzung. -/
  monatsbezug : Nat := 0
  deriving DecidableEq, Repr

/-- Neutrale Zeiten nach dem bloßen Wortlaut des Abs 3 (lit a bis d). -/
def neutraleTageWortlaut (b : Beobachtung) : Nat := b.neutraleTage

/-- Neutrale Zeiten mit OGH RS0132476: dazu die Auslandszeiten. -/
def neutraleTage (b : Beobachtung) : Nat := b.neutraleTage + b.auslandsTage

/-- Satzung ÖGK § 45 (zu § 162 Abs 4): Erhöhung des Netto-Arbeitsverdienstes in ganzen Prozent: 14 bei
    Sonderzahlungen bis zur Höhe eines Monatsbezuges, 17 bis zu zwei Monatsbezügen, 21 darüber; ohne
    Sonderzahlungen 0.
    @key 10008147/p162/abs4 -/
def zuschlag (sonderzahlungen monatsbezug : Nat) : Nat :=
  if sonderzahlungen = 0 then 0
  else if sonderzahlungen ≤ monatsbezug then 14
  else if sonderzahlungen ≤ 2 * monatsbezug then 17
  else 21

/-- Tagessatz des Wochengeldes einer Dienstnehmerin in Cent (§ 162 Abs 3 Satz 1 und Abs 4): das mit dem
    Satzungsprozentsatz erhöhte Netto durch die Kalendertage ohne die neutralen Zeiten, abgerundet.
    `none`, wenn alle Tage neutral sind (der Zeitraum verlängert sich nach Abs 3, nicht modelliert). -/
def tagessatzMit (neutral : Nat) (b : Beobachtung) : Option Nat :=
  if neutral < b.tage then
    some ((b.netto + b.netto * zuschlag b.sonderzahlungen b.monatsbezug / 100) / (b.tage - neutral))
  else none

/-- Tagessatz mit der Rechtsprechung (Auslandszeiten neutral).
    @key 10008147/p162/abs3/satz1 -/
def tagessatzDn (b : Beobachtung) : Option Nat := tagessatzMit (neutraleTage b) b

/-- Tagessatz nach dem bloßen Wortlaut (Auslandszeiten zählen mit). -/
def tagessatzDnWortlaut (b : Beobachtung) : Option Nat := tagessatzMit (neutraleTageWortlaut b) b

/-- Befund: Mehr Netto im selben Zeitraum ergibt nie einen niedrigeren Tagessatz (`getD 0`: 0, wenn der
    Tagessatz nicht bestimmbar ist; das ändert sich mit dem Netto nicht). -/
theorem tagessatz_monoton_netto (b : Beobachtung) (n : Nat) (h : b.netto ≤ n) :
    (tagessatzDn b).getD 0 ≤ (tagessatzDn { b with netto := n }).getD 0 := by
  unfold tagessatzDn tagessatzMit
  by_cases hn : neutraleTage b < b.tage
  · have hn' : neutraleTage { b with netto := n } < ({ b with netto := n } : Beobachtung).tage := hn
    simp only [hn, hn', ite_true, Option.getD_some]
    apply Nat.div_le_div_right
    have h1 := Nat.mul_le_mul_right (zuschlag b.sonderzahlungen b.monatsbezug) h
    have h2 := Nat.div_le_div_right (c := 100) h1
    show b.netto + b.netto * zuschlag b.sonderzahlungen b.monatsbezug / 100 ≤
      n + n * zuschlag b.sonderzahlungen b.monatsbezug / 100
    omega
  · have hn' : ¬ neutraleTage { b with netto := n } < ({ b with netto := n } : Beobachtung).tage := hn
    simp [hn, hn']

/-- Befund: Mehr Sonderzahlungen (bei gleichem Monatsbezug) ergeben nie einen niedrigeren Prozentsatz. -/
theorem zuschlag_monoton (s s' m : Nat) (h : s ≤ s') : zuschlag s m ≤ zuschlag s' m := by
  unfold zuschlag
  (repeat' split) <;> omega

/-- Der Zuschlag ist 0, 14, 17 oder 21 Prozent. -/
theorem zuschlag_stufen (s m : Nat) :
    zuschlag s m = 0 ∨ zuschlag s m = 14 ∨ zuschlag s m = 17 ∨ zuschlag s m = 21 := by
  unfold zuschlag
  split <;> try omega
  split <;> try omega
  split <;> omega

/-- Befund: Der Zuschlag macht den Tagessatz nie niedriger als ohne Sonderzahlungen. -/
theorem zuschlag_nie_niedriger (b : Beobachtung) (n : Nat) :
    (b.netto) / (b.tage - n) ≤ (b.netto + b.netto * zuschlag b.sonderzahlungen b.monatsbezug / 100) / (b.tage - n) := by
  apply Nat.div_le_div_right
  omega

/-! ## Selbstversicherte, geringfügig Beschäftigte, Bezieherinnen von Kinderbetreuungsgeld (Abs 3b, 5) -/

/-- § 162 Abs 3b Z 1 für 2026 in Cent: 12,19 Euro täglich (Kundmachung BGBl. II Nr. 263/2025, Art 1 § 2
    Z 34: „im § 162 Abs. 3b Z 1 statt 11,87 € mit 12,19 €“).
    @key 10008147/p162/abs3b/z1 -/
def selbstversichertTag2026 : Nat := 1219

/-- § 162 Abs 3b Z 1 für 2027 in Cent: 12,60 Euro täglich (BGBl. II Nr. 386/2026, Art 1 § 2). -/
def selbstversichertTag2027 : Nat := 1260

/-- Wie die Versicherte versichert ist (Eingabe). -/
inductive Art where
  /-- Dienstnehmerin nach § 4 Abs 2 ASVG, pflichtversichert. -/
  | dienstnehmerin
  /-- Freie Dienstnehmerin (§ 4 Abs 4); Netto wie bei Dienstnehmerinnen als Eingabe. -/
  | freieDienstnehmerin
  /-- Geringfügig beschäftigt und nach § 19a ASVG selbstversichert (Abs 3b Z 1). -/
  | geringfuegigSelbstversichert
  /-- Geringfügig beschäftigt ohne Selbstversicherung: nicht krankenversichert (Annahme). -/
  | geringfuegigOhneSelbstversicherung
  /-- Selbstversichert nach § 16 ASVG (Abs 5 Z 2: ausgeschlossen). -/
  | selbstversichert16
  /-- Bezieherin von Kinderbetreuungsgeld (Abs 3b Z 2). -/
  | kbgBezieherin
  deriving DecidableEq, Repr

/-- Die Ausschlussgründe des § 138 Abs 2 lit a bis j (Krankengeld), auf die § 162 Abs 5 Z 1 verweist. -/
inductive Ausschluss where
  | litA | litB | litC | litD | litE | litF | litG | litH | litI | litJ
  deriving DecidableEq, Repr

/-- § 162 Abs 5 Z 1 nach dem Wortlaut: ausgeschlossen sind die nach § 138 Abs 2 lit a bis e und h vom
    Krankengeld Ausgeschlossenen.
    @key 10008147/p162/abs5/z1 -/
def ausgeschlossenWortlaut : Ausschluss → Bool
  | .litA | .litB | .litC | .litD | .litE | .litH => true
  | _ => false

/-- Mit OGH RS0131923: dazu lit f (analog mitzulesender Verweis; Bezieherinnen von Rehabilitationsgeld). -/
def ausgeschlossenRechtsprechung (a : Ausschluss) : Bool := ausgeschlossenWortlaut a || a == .litF

/-- Ergebnis der Prüfung des Wochengeldes für einen Tag. -/
inductive Ergebnis where
  /-- Tagessatz in Cent. -/
  | tagessatz (cent : Nat)
  /-- Kein Anspruch: ausgeschlossen (Abs 5), nicht versichert oder selbstversichert nach § 16. -/
  | keinAnspruch
  /-- Das Modell kann den Tagessatz nicht bestimmen (nur neutrale Zeiten im Zeitraum). -/
  | nichtBestimmbar
  deriving DecidableEq, Repr

/-- § 162 Abs 3, 3b und 5: Tagessatz des Wochengeldes nach `Art`. `ausschluss`: ein Ausschlussgrund nach
    § 138 Abs 2 trifft zu (mit der Rechtsprechung); `kbgTagCent`: tägliches Kinderbetreuungsgeld
    (Abs 3b Z 2). Die Prüfung der Dauer (nur während der Frist) macht `wochengeldTage`.
    @key 10008147/p162/abs3b/z2/satz1 -/
def wochengeld (a : Art) (ausschluss : Option Ausschluss) (b : Beobachtung) (kbgTagCent : Nat) : Ergebnis :=
  match ausschluss with
  | some x =>
    if ausgeschlossenRechtsprechung x then .keinAnspruch
    else match a with
      | .dienstnehmerin | .freieDienstnehmerin =>
        match tagessatzDn b with | some t => .tagessatz t | none => .nichtBestimmbar
      | .geringfuegigSelbstversichert => .tagessatz selbstversichertTag2026
      | .kbgBezieherin => .tagessatz kbgTagCent
      | .geringfuegigOhneSelbstversicherung | .selbstversichert16 => .keinAnspruch
  | none =>
    match a with
    | .dienstnehmerin | .freieDienstnehmerin =>
      match tagessatzDn b with | some t => .tagessatz t | none => .nichtBestimmbar
    | .geringfuegigSelbstversichert => .tagessatz selbstversichertTag2026
    | .kbgBezieherin => .tagessatz kbgTagCent
    | .geringfuegigOhneSelbstversicherung | .selbstversichert16 => .keinAnspruch

/-- Befund (Wortlaut gegen Rechtsprechung, OGH RS0131923): lit f schließt nach dem Wortlaut nicht aus,
    nach der Rechtsprechung schon; alle anderen Gründe stimmen überein. -/
theorem rehageld_ne_wortlaut :
    ausgeschlossenWortlaut .litF = false ∧ ausgeschlossenRechtsprechung .litF = true ∧
    ausgeschlossenWortlaut .litG = false ∧ ausgeschlossenRechtsprechung .litG = false := by
  decide

/-- Die Rechtsprechung schließt nie weniger aus als der Wortlaut. -/
theorem rsp_schliesst_mehr_aus (x : Ausschluss) (h : ausgeschlossenWortlaut x = true) :
    ausgeschlossenRechtsprechung x = true := by
  simp [ausgeschlossenRechtsprechung, h]

/-- Befund (Abs 3b Z 1): Geringfügig Beschäftigte mit Selbstversicherung nach § 19a bekommen 12,19 Euro
    täglich, gleich wie viel sie verdienen. -/
theorem geringfuegig_pauschal (b b' : Beobachtung) (k k' : Nat) :
    wochengeld .geringfuegigSelbstversichert none b k = wochengeld .geringfuegigSelbstversichert none b' k' := by
  rfl

/-- Befund: Geringfügig Beschäftigte ohne Selbstversicherung bekommen kein Wochengeld (Annahme: nicht
    krankenversichert); auch Selbstversicherte nach § 16 nicht (Abs 5 Z 2). -/
theorem geringfuegig_ohne_selbstversicherung (b : Beobachtung) (k : Nat) :
    wochengeld .geringfuegigOhneSelbstversicherung none b k = .keinAnspruch ∧
    wochengeld .selbstversichert16 none b k = .keinAnspruch := by
  constructor <;> rfl

/-- Befund (Abs 3b Z 1): Das einkommensabhängige Kinderbetreuungsgeld aus dem Wochengeld der
    Selbstversicherten (12,19 Euro) liegt unter der Untergrenze und beträgt daher 41,14 Euro täglich
    (`KBGG.Kinderbetreuungsgeld.eaeTagesbetragCent`). -/
theorem selbstversichert_eae_untergrenze :
    KBGG.Kinderbetreuungsgeld.eaeTagesbetragCent selbstversichertTag2026 = 4114 := by
  decide

/-- Befund (Abs 3b Z 2): Bezieherinnen von Kinderbetreuungsgeld bekommen als Wochengeld ihr
    Kinderbetreuungsgeld. Weil dieses in Höhe des Wochengeldes ruht, ändert sich der Gesamtbetrag nicht:
    Wochengeld plus ausgezahltes Kinderbetreuungsgeld ist wieder das Kinderbetreuungsgeld. -/
theorem kbg_bezieherin_gesamt (b : Beobachtung) (kbg : Nat) :
    ∃ w, wochengeld .kbgBezieherin none b kbg = .tagessatz w ∧
      w + KBGG.Kinderbetreuungsgeld.ausgezahltBeiWochengeld kbg w = kbg := by
  refine ⟨kbg, rfl, ?_⟩
  unfold KBGG.Kinderbetreuungsgeld.ausgezahltBeiWochengeld
  omega

/-! ## Sonderwochengeld und Günstigkeit (§ 162 Abs 3a, § 163) -/

/-- § 163 Abs 3: Tagessatz des Sonderwochengeldes: das erhöhte Krankengeld (60 Prozent, § 141 Abs 2) der
    Bemessungsgrundlage aus dem Monatsverdienst `monat` (Cent) vor dem Ende des letzten Entgeltanspruchs
    (`BemessungKrankengeld`, ohne Satzungszuschlag und Anpassungsfaktor).
    @key 10008147/p163/abs3/satz1 -/
def sonderwochengeldTag (hbgTag monat : Nat) : Nat :=
  BemessungKrankengeld.tagessatzAusVerdienst hbgTag monat 43

/-- § 162 Abs 3a: Wochengeld in Höhe des Sonderwochengeldes, wenn das günstiger ist und eine der
    Voraussetzungen (Karenz im Beobachtungszeitraum oder verkürzte Arbeitszeit) vorliegt.
    @key 10008147/p162/abs3a/satz1
    @key 10008147/p162/abs3a/z1 -/
def mitGuenstigkeit (abs3aAnwendbar : Bool) (normal sonder : Nat) : Nat :=
  if abs3aAnwendbar then max normal sonder else normal

/-- Befund: Die Günstigkeitsregel macht das Wochengeld nie niedriger. -/
theorem guenstigkeit_nie_weniger (a : Bool) (n s : Nat) : n ≤ mitGuenstigkeit a n s := by
  unfold mitGuenstigkeit
  split <;> omega

/-- Befund: Das Sonderwochengeld ist 60 Prozent der Bemessungsgrundlage des Krankengeldes; bei 2 400 Euro
    im Monat (80 Euro je Tag) sind es 48 Euro. -/
theorem sonderwochengeld_60_prozent :
    sonderwochengeldTag Beitragsgrundlage.hbgTag2026 240000 = 4800 := by
  decide

/-! ## Ruhen und Zusammentreffen (§§ 165, 166) -/

/-- § 166 Abs 1 Z 2: Das Wochengeld nach dem Ruhen wegen Fortbezugs der Bezüge (in Prozent): ruht ganz bei
    mehr als 50, zur Hälfte bei genau 50 Prozent (`Krankengeld.ruhen`, dieselbe Regel wie § 143 Abs 1 Z 3).
    @key 10008147/p166/abs1/z2/satz1 -/
def nachRuhen (tag fortbezugProzent : Nat) : Nat :=
  match Krankengeld.ruhen fortbezugProzent with
  | .ganz => 0
  | .zurHaelfte => tag / 2
  | .nein => tag

/-- § 166 Abs 1 Z 2 bis 4: ausgezahltes Wochengeld je Tag: nach dem Ruhen wegen Fortbezugs (Z 2) und
    abzüglich des täglichen Einkommens aus Erwerbstätigkeit (Z 3) und des Pflegekarenzgeldes (Z 4).
    @key 10008147/p166/abs1/satz1
    @key 10008147/p166/abs1/z3
    @key 10008147/p166/abs1/z4 -/
def ausgezahlt (tag fortbezugProzent einkommen pflegekarenzgeld : Nat) : Nat :=
  nachRuhen tag fortbezugProzent - einkommen - pflegekarenzgeld

/-- Befund: Nie wird mehr ausgezahlt als der Tagessatz. -/
theorem ausgezahlt_le_tag (t p e k : Nat) : ausgezahlt t p e k ≤ t := by
  unfold ausgezahlt nachRuhen
  split <;> omega

/-- Befund: Mehr Fortbezug der Bezüge bedeutet nie mehr ausgezahltes Wochengeld. -/
theorem ausgezahlt_antiton (t p p' e k : Nat) (h : p ≤ p') :
    ausgezahlt t p' e k ≤ ausgezahlt t p e k := by
  unfold ausgezahlt nachRuhen
  rcases Krankengeld.ruhen_stufen p p' h with h1 | ⟨h2, h3⟩ | ⟨h2, h3⟩
  · simp [h1]
  · rw [h2]
    cases hp : Krankengeld.ruhen p <;> simp [hp] at h3 ⊢ <;> omega
  · simp [h2, h3]

/-- Befund (§ 166 Abs 1 Z 2): Bei Fortbezug von 100 Prozent der Bezüge ruht das Wochengeld ganz. -/
theorem voller_fortbezug_ruht (t e k : Nat) : ausgezahlt t 100 e k = 0 := by
  simp [ausgezahlt, nachRuhen, Krankengeld.ruhen]

/-- Befund (§ 165 Abs 1): Trifft Wochengeld mit Krankengeld zusammen, gebührt nur das Wochengeld.
    @key 10008147/p165/abs1 -/
def krankengeldBeiWochengeld (wochengeldAnspruch : Bool) (krankengeld : Nat) : Nat :=
  if wochengeldAnspruch then 0 else krankengeld

theorem krankengeld_bei_wochengeld (k : Nat) : krankengeldBeiWochengeld true k = 0 ∧
    krankengeldBeiWochengeld false k = k := by
  simp [krankengeldBeiWochengeld]

/-- § 165 Abs 2: Wochen des Wochengeldanspruchs werden auf die Höchstdauer des Krankengeldes nicht
    angerechnet: Die verbrauchten Krankengeldwochen ändern sich durch Wochengeldwochen nicht.
    @key 10008147/p165/abs2 -/
def verbrauchteKrankengeldWochen (krankengeldWochen _wochengeldWochen : Nat) : Nat := krankengeldWochen

theorem wochengeld_zaehlt_nicht (k w : Nat) : verbrauchteKrankengeldWochen k w = k := rfl

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Marlene (Fall 1.13): Netto 7 200 Euro in den drei Kalendermonaten Mai bis Juli 2026 (92 Tage), eine
    Sonderzahlung (Urlaubszuschuss) von einem Monatsbezug (3 000 Euro brutto): Zuschlag 14 Prozent.
    Tagessatz (720 000 + 100 800) / 92 gleich 8 921 Cent (89,21 Euro, abgerundet). -/
theorem marlene_tagessatz :
    let b : Beobachtung := { netto := 720000, tage := 92, sonderzahlungen := 300000, monatsbezug := 300000 }
    zuschlag b.sonderzahlungen b.monatsbezug = 14 ∧ tagessatzDn b = some 8921 ∧
    wochengeld .dienstnehmerin none b 0 = .tagessatz 8921 ∧
    KBGG.Kinderbetreuungsgeld.eaeTagesbetragCent 8921 = 7136 := by
  decide

/-- Die Stufen des Zuschlags: keine Sonderzahlung 0; bis ein Monatsbezug 14; bis zwei 17; darüber 21. -/
theorem zuschlag_beispiele :
    zuschlag 0 300000 = 0 ∧ zuschlag 300000 300000 = 14 ∧ zuschlag 300001 300000 = 17 ∧
    zuschlag 600000 300000 = 17 ∧ zuschlag 600001 300000 = 21 := by
  decide

/-- Neutrale Zeiten erhöhen den Tagessatz: 30 Krankenstandstage mit halbem Entgelt (Abs 3 lit b) bleiben
    außer Betracht; Netto 4 000 Euro für die übrigen 61 Tage statt für 91: 6 557 gegen 4 395 Cent. -/
theorem neutrale_zeiten_beispiel :
    tagessatzDn { netto := 400000, tage := 91, neutraleTage := 30 } = some 6557 ∧
    tagessatzDn { netto := 400000, tage := 91 } = some 4395 ∧
    tagessatzDn { netto := 0, tage := 91, neutraleTage := 91 } = none ∧
    wochengeld .dienstnehmerin none { netto := 0, tage := 91, neutraleTage := 91 } 0 = .nichtBestimmbar := by
  decide

/-- Befund (Unionsrecht, OGH RS0132476): 3 000 Euro netto aus Österreich, 30 Tage davon in Deutschland
    beschäftigt. Nach dem Wortlaut durch alle 91 Tage geteilt (3 296 Cent), nach der Rechtsprechung ohne
    die Auslandstage durch 61 (4 918 Cent). -/
theorem ausland_ne_wortlaut :
    let b : Beobachtung := { netto := 300000, tage := 91, auslandsTage := 30 }
    tagessatzDnWortlaut b = some 3296 ∧ tagessatzDn b = some 4918 ∧ tagessatzDnWortlaut b ≠ tagessatzDn b := by
  decide

/-- Alle Arten von Versicherten und Ausschlüsse: jeder Ausgang kommt vor. -/
theorem arten_beispiele :
    let b : Beobachtung := { netto := 720000, tage := 92 }
    wochengeld .dienstnehmerin none b 0 = .tagessatz 7826 ∧
    wochengeld .freieDienstnehmerin none b 0 = .tagessatz 7826 ∧
    wochengeld .geringfuegigSelbstversichert none b 0 = .tagessatz 1219 ∧
    wochengeld .geringfuegigOhneSelbstversicherung none b 0 = .keinAnspruch ∧
    wochengeld .selbstversichert16 none b 0 = .keinAnspruch ∧
    wochengeld .kbgBezieherin none b 3300 = .tagessatz 3300 ∧
    wochengeld .dienstnehmerin (some .litF) b 0 = .keinAnspruch ∧
    wochengeld .dienstnehmerin (some .litG) b 0 = .tagessatz 7826 := by
  decide

/-- Beispiele zum Ruhen: Fortbezug 0, 50 und 100 Prozent, Erwerbseinkommen und Pflegekarenzgeld. -/
theorem ruhen_beispiele :
    ausgezahlt 8000 0 0 0 = 8000 ∧ ausgezahlt 8000 50 0 0 = 4000 ∧ ausgezahlt 8000 100 0 0 = 0 ∧
    ausgezahlt 8000 0 1500 0 = 6500 ∧ ausgezahlt 8000 0 0 2000 = 6000 ∧ ausgezahlt 8000 0 9000 0 = 0 := by
  decide

/-- Wochengeld für Marlene und Nina in Tagen und Cent (Fall 1.13): Marlene 141 Tage zu 8 921 Cent (der Satz
    hängt vom Verdienst ab, nicht vom Kalenderjahr). Nina (normale Geburt fünf Tage nach dem Termin) 118
    Tage, davon 114 bis zum 31. Dezember 2026 zu 1 219 Cent (138 966 Cent) und 4 Tage ab dem 1. Jänner 2027
    zum dann geltenden Betrag. -/
theorem marlene_nina_summen :
    wochengeldTage ⟨⟨2026, 10, 14⟩, ⟨2026, 10, 14⟩, true, 0⟩ * 8921 = 1257861 ∧
    wochengeldTage ⟨⟨2026, 11, 4⟩, ⟨2026, 11, 9⟩, false, 0⟩ = 118 ∧
    tageBis2026 ⟨⟨2026, 11, 4⟩, ⟨2026, 11, 9⟩, false, 0⟩ = 114 ∧
    tageBis2026 ⟨⟨2026, 11, 4⟩, ⟨2026, 11, 9⟩, false, 0⟩ * selbstversichertTag2026 = 138966 ∧
    wochengeldBeginn ⟨⟨2026, 10, 14⟩, ⟨2026, 10, 14⟩, true, 0⟩ = ⟨2026, 8, 19⟩ ∧
    wochengeldEnde ⟨⟨2026, 10, 14⟩, ⟨2026, 10, 14⟩, true, 0⟩ = ⟨2027, 1, 6⟩ := by
  decide +kernel

end AustrianLawLean.ASVG.Wochengeld
