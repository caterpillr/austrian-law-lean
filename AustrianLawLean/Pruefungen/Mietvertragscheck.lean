import AustrianLawLean.Pruefungen.Mietvertrag
import AustrianLawLean.Pruefungen.Mietzins
import AustrianLawLean.MRG.Mietvertrag
import AustrianLawLean.MRG.Mietzins
import AustrianLawLean.MRG.Anwendungsbereich
import AustrianLawLean.MRG.Wertsicherung
import AustrianLawLean.MRG.Abloese
import AustrianLawLean.KSchG.Klauseln
import AustrianLawLean.ABGB.VerjaehrungHemmung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Prüfung 10: Der Mietvertrags-Check als Anwendung der Bibliothek

Die Prüfungen 2 (`Pruefungen.Mietvertrag`) und 9 (`Pruefungen.Mietzins`) prüfen je einen Ausschnitt eines
Wohnungsmietvertrags und nehmen vom Aufrufer fertig aufbereitete Eingaben. Diese Prüfung nimmt den
**Vertrag, wie er vorliegt**: Tatsachen zum Mietgegenstand (daraus folgt der Anwendungsbereich, § 1 MRG),
den Tag des Abschlusses (daraus folgt die Fassung, § 49k Abs 4 MRG) und die Klauseln mit ihren Zahlen
(Monate, Cent, Kostenposten). Sie leitet daraus die Eingaben der Prüfungen 2 und 9 ab, fügt zwei eigene
Prüfungen hinzu (die Mindestdauer der Befristung nach der Fassung des Abschlusses und die verbotene
Ablöse nach § 27 Abs 1 MRG, `MRG.Abloese`) und gibt eine Liste von **Befunden** aus: je Befund der Mangel,
die Klausel, die Norm (mit RIS-Dokumentnummer), die OGH-Rechtssätze, die Rechtsfolge und die gesetzliche
Frist (mit dem Ende der Frist als Datum). Das Ergebnis ist als Text lesbar (`bericht`).

## Dokument (erfundenes Formular)

Eine Hausverwaltung GmbH (Unternehmerin) vermietet am 1. März 2026 einer Verbraucherin eine Wohnung im
Gründerzeithaus in Wien (Baubewilligung 1890, Top 12, 60 m², Kategorie A, Vollanwendungsbereich). Das
Formular hat dreizehn Klauseln mit Feld im Wert (`formularText`; die Nummern 1 bis 12 und 14 folgen dem ursprünglichen
Formular mit fünfzehn Klauseln, die harmlosen Klauseln 13 und 15 haben kein Feld und stehen nicht im Text); vierzehn
Befunde ergeben sich aus zwölf der dreizehn Klauseln (`beispiel_maengel`): ein zu hoher Zins, eine Befristung von nur 48 Monaten mit 24 Monaten
Kündigungsverzicht der Mieterin, eine Kündigung der Vermieterin ohne Grund, eine unverzinste Kaution, eine
einseitige Wertsicherung, eine Reparaturrücklage unter den Betriebskosten, Therme, Ausmalen,
Vertragserrichtung, Zinsminderungsverzicht, eine Ablöse von 4500 Euro für Möbel mit 1800 Euro Zeitwert und
eine unklare Formblattklausel (Wertung des Prüfers). Daneben steht ein **Mustervertrag** (`musterVertrag`)
ohne Befund und derselbe Vertrag mit dem Abschlusstag 31. Dezember 2025 (alte Rechtslage).

## Was die Prüfung zeigt

* **Die Zuordnung ist total:** `norm` ist eine Funktion auf allen Mängeln (jeder hat genau eine Norm samt
  Dokumentnummer), die Nummer liegt im Bereich der NOR-Nummern von ABGB, KSchG, MRG und MieWeG
  (`norm_total`: nur dieser Bereich, nicht dass die Nummer im RIS die genannte Norm bezeichnet; das ist von
  Hand gegen das RIS geprüft), und die Befunde sind genau die Mängel (`befunde_mangel`,
  `Mangel.alle_vollstaendig`).
* **Abwärtsverträglichkeit:** Alles, was Prüfung 2 und Prüfung 9 für die abgeleitete Eingabe finden, findet
  auch diese Prüfung (`abwaerts_p2`, `abwaerts_p2_zu_kurz`, `abwaerts_p9`); ihre Beispiele (Muster, vier
  Jahre beim Unternehmer und beim privaten Vermieter, Therme, Ausmalen, Vertragserrichtung, einseitige
  Wertsicherung, zu hoher Zins, vergessener Abschlag) kommen hier mit denselben Mängeln heraus
  (`beispiele_pruefung2`, `beispiele_pruefung9`).
* **Monotonie:** Wer eine Klausel durch die in `ersetze` festgelegte Ersatzklausel ersetzt, bekommt nie einen
  Mangel dazu (`ersetze_monoton`, bewiesen strukturell für jede Klauselart, nicht durch Durchrechnen). Für
  den Zins ist die Ersatzklausel die Identität (es gibt keine Ersatzzahl), dort ist die Aussage leer; die
  Aussage betrifft die Menge der Mängel, nicht deren Zahlen.
* **Stichtag:** Eine Befristung von 36 bis 59 Monaten beim Unternehmer ist genau dann zu kurz, wenn der
  Vertrag am oder nach dem 1. Jänner 2026 geschlossen wurde (`stichtag_befristung`); die Fassung des § 29
  MRG (und damit die Dokumentnummer im Befund) folgt demselben Stichtag (`nor29`).
* **Der Befristungsabschlag hängt (Lesart des Prüfers) an der wirksamen Befristung:** Ist die Befristung zu
  kurz, gilt der Vertrag als unbefristet (§ 29 Abs 3 lit a MRG), und der Höchstzins ist der ohne Abschlag
  (`beispiel_zins`, `beispiel_alte_rechtslage`). Eine Entscheidung dazu wurde nicht gefunden; der Bericht
  nennt auch die Zahlen der anderen Lesart. **Anders die Fristen:** Die Verlängerung der Frist des § 16 Abs 8
  MRG gilt auch bei nicht durchsetzbarer Befristung (RS0134476), der Prüfer behandelt sie dort wie bei
  wirksamer (`zinsFristen`).

## Verwendete Normen (RIS, selbst gelesen, geltende Fassung am 6. Dezember 2026, CC BY 4.0)

* **§ 49k Abs 4 MRG** (`NOR40273697`): „§ 29 in der Fassung des 5. Mietrechtlichen
  Inflationslinderungsgesetzes, BGBl. I Nr. 114/2025, ist auf Mietverträge anzuwenden, die nach dem 31.
  Dezember 2025 geschlossen oder vertraglich oder gesetzlich erneuert werden; für vor dem 1. Jänner 2026
  vereinbarte Befristungen bleibt die bisherige Rechtslage weiter anwendbar.“
* **§ 29 MRG** in der Fassung ab 1. Jänner 2026 (`NOR40273695`), vorher `NOR40105102`; der Wortlaut von
  Abs 1 Z 3, Abs 2 und Abs 3 lit a steht in `MRG.Mietvertrag`.
* **§ 16 Abs 8 MRG** (`NOR40273694`): „Mietzinsvereinbarungen sind insoweit unwirksam, als der vereinbarte
  Hauptmietzins den nach Abs. 1 bis 7 zulässigen Höchstbetrag überschreitet. Die Unwirksamkeit ist binnen
  drei Jahren gerichtlich (bei der Gemeinde, § 39) geltend zu machen. Bei befristeten Hauptmietverhältnissen
  (§ 29 Abs. 1 Z 3) endet diese Frist frühestens sechs Monate nach Auflösung des Mietverhältnisses oder nach
  seiner Umwandlung in ein unbefristetes Mietverhältnis; die Verjährungsfrist beträgt in diesem Fall zehn
  Jahre.“ Der Beginn der Frist ist der Abschluss der Zinsvereinbarung (RS0112326). Der Wortlaut des Abs 7
  steht in `MRG.Mietzins`.
* **§ 27 Abs 3 MRG** (`NOR40021888`): „Was entgegen den Bestimmungen der §§ 15 bis 26 oder den
  Bestimmungen des Abs. 1 geleistet wird, kann samt gesetzlichen Zinsen zurückgefordert werden. Auf diesen
  Rückforderungsanspruch kann im voraus nicht rechtswirksam verzichtet werden.“ Satz 3: „Der Anspruch auf
  Rückforderung der entgegen den Bestimmungen der §§ 15 bis 26 vereinnahmten Leistungen verjährt in drei
  Jahren; der Anspruch auf Rückforderung der entgegen den Bestimmungen des Abs. 1 vereinnahmten Leistungen
  verjährt in zehn Jahren.“ Beginn mit der Zahlung (RS0034454). Dass die Überwälzung der Erhaltung (Therme)
  und der Vertragserrichtungskosten „entgegen Abs 1“ geleistet ist, folgt aus RS0069983 (Z 1) und RS0112440
  (Norm „MRG §27 Abs1 Z1“; in 5Ob224/99y, aus der RS0112440 stammt, sahen die Vorinstanzen den Rückzahlungsanspruch
  „gemäß § 27 Abs 1 Z 1 und Abs 3 MRG“; der OGH wies den Revisionsrekurs zurück). Satz 3 knüpft die zehn Jahre an alle „entgegen den Bestimmungen des Abs. 1 vereinnahmten
  Leistungen“, ohne nach der Ziffer zu unterscheiden; die Ziffer 1 ist damit erfasst. Issue #109 gelöst durch den
  Wortlaut: eine Entscheidung, die die zehn Jahre eigens für Vertragserrichtungs- oder überwälzte Erhaltungskosten nennt,
  wurde nicht gefunden (gelesen: 5Ob72/87, 5Ob224/99y, 5Ob287/06a, 3Ob268/09x; 6Ob193/23k Rz 21 nennt sie nur für
  Z 3, Vermittlungsentgelt). Die Zuordnung zu Abs 1 folgt aus dem Wortlaut und der Einordnung der Rechtssätze
  unter Z 1; die Anwendung von Satz 3 auf diese Posten ist deshalb Wortlaut, nicht Analogie. Der Anspruch
  nach § 27 Abs 3 „schließt in seinem Anwendungsbereich eine Leistungskondiktion nach § 1431 ABGB aus“
  (RS0033661); „andere Leistungen“ als die des § 27 Abs 3 richten sich nach den allgemeinen Kondiktionen
  (RS0114593 T3, 5Ob22/08h). Die
  Betriebskosten außerhalb des Katalogs fallen unter §§ 15 bis 26 (§ 21): drei Jahre (RS0034990, § 27 Abs 3
  gilt für Betriebskosten).
* **§ 4 Abs 3 MieWeG** (`NOR40274269`): „Ist bei einem vor dem 1. Jänner 2026 geschlossenen
  Wohnungsmietvertrag eine Wertsicherungsvereinbarung unwirksam, dann sind daraus resultierende
  Rückforderungsansprüche auf Zahlungen beschränkt, die in den letzten fünf Jahren vor Vertragsbeendigung
  geleistet wurden.“ Der Befund zur Wertsicherung trägt diese Beschränkung nur bei Abschluss vor 2026. Nach
  Satz 6 gilt sie nicht, wenn die Unwirksamkeit auf einer im Sinn der Klausel-Richtlinie missbräuchlichen
  Vereinbarung beruht (auch ErlRV 269 BlgNR 28. GP); die Frist im Bericht nennt das.
* Weitere Normen (Wortlaut in den importierten Modulen): §§ 1, 3 Abs 2 Z 2a, 16b, 21, 30 Abs 3 MRG
  (`NOR40105099`, `NOR40167127`, `NOR40118719`, `NOR40008322`, `NOR40026135`), § 1096 Abs 1 und § 879 Abs 3
  ABGB (`NOR12018825`, `NOR12018602`), § 6 Abs 1 Z 5 und Abs 3 KSchG (`NOR40274264`), § 1 Abs 4 MieWeG
  (`NOR40274266`).

## Rechtsprechung (OGH-Rechtssätze, im RIS gelesen)

* **RS0069983** (5Ob72/87; RS vom 17. 4. 2007): »Die Überwälzung der zur Erhaltung des Mietgegenstandes
  erforderlichen Kosten auf den Mieter fällt unter das Verbot des § 27 Abs 1 Z 1 MRG.«
* **RS0134671** (5Ob51/23w, 11. 1. 2024): Die Erhaltungspflicht nach § 3 Abs 2 Z 2a MRG ist weit auszulegen
  und erfasst alle der Wärme- und Warmwasserversorgung dienenden Einrichtungen (Therme).
* **RS0126571** (2Ob73/10i): generelle Überwälzung von Erhaltungspflichten in Formblättern ohne Äquivalent
  ist gröblich benachteiligend und nichtig.
* **RS0069690** (5Ob1/84): »Die Aufzählung der Betriebskosten in § 21 Abs 1 MRG ist taxativ.« **RS0117358**
  (5Ob49/02w, 3. 12. 2002): Eine „Reparaturrücklage“ findet im Betriebskostenkatalog keine Deckung.
* **RS0112440** (5Ob224/99y): Vertragserrichtungskosten, die der Vermieter auf den Mieter überwälzt, können
  zurückgefordert werden.
* **RS0020760** (1Ob152/70): der Mieter muss für die durch den vertragsmäßigen Gebrauch bewirkte Abnutzung nicht
  aufkommen, nur für übermäßige Abnützung und Missbrauch. **RS0127698** (2Ob215/10x, 27. 2. 2012): das Ausmalen
  fällt in keinem Anwendungsbereich in die Erhaltungspflicht des Vermieters; eine Übertragung von
  Endrenovierungspflichten auf den Mieter ist daher nicht schon deshalb unzulässig, eine solche Klausel in AGB
  unterliegt aber der Inhaltskontrolle nach § 879 Abs 3 ABGB. **RS0127701** (2Ob215/10x, 5Ob183/16x): eine Klausel
  in AGB oder Vertragsformblättern, das Mietobjekt bei Beendigung „ordnungsgemäß“ in weißer Farbe ausgemalt
  zurückzustellen, benachteiligt den Mieter gröblich (§ 879 Abs 3 ABGB). Ob das für die Ausmalpflichten des
  Modells (`Ausmalpflicht.pauschalBeiRueckgabe`, `regelmaessigWaehrendMiete`) die Wertung `ausmalenGroeblich`
  schon entscheidet, hat das Modell nicht entschieden.
* **RS0115215** (4Ob28/01y): Eine Kostenänderungsklausel in AGB für Verbrauchergirokonten ohne Verpflichtung
  zur Entgeltsenkung ist unzulässig (nicht zur Wertsicherung im Mietvertrag; die Zweiseitigkeit von
  Preisgleitklauseln verlangt allgemein **RS0121395**, 2Ob142/06f); **RS0132652** (6Ob226/18f): eine Wertsicherungsklausel im Mietvertrag
  ist durch das Bedürfnis, das Entgelt an die Geldentwertung anzupassen, grundsätzlich gerechtfertigt.
* **1 Ob 87/25p** (10. 3. 2026, Rz 36): Zur Zweiseitigkeit einer Wertsicherungsklausel in einem Wohnungsmietvertrag
  (Abschluss 2009, Verbrauchergeschäft): „Dieser Vorwurf der mangelnden Zweiseitigkeit der Entgeltänderungsklausel (vgl
  dazu RS0117365; RS0115215 [T1, T9]; […]) trifft indes nicht zu: Die vorliegende Vertragsbestimmung sieht nämlich
  ausdrücklich eine Anpassung des Mietzinses an den Verbraucherpreisindex 2005 „nach oben oder [nach] unten“ also in
  beide Richtungen und damit eine Pflicht der Vermieterin zur Entgeltsenkung vor“. Der OGH prüft die Zweiseitigkeit
  also auch im Mietvertrag am Maßstab des § 6 Abs 1 Z 5 KSchG; über eine Klausel nur nach oben und über das Verhältnis
  zu § 1 Abs 4 MieWeG sagt die Entscheidung nichts (sie betrifft einen Vertrag von 2009).
* **4Ob103/25p** (11. 9. 2025, Rz 12; ECLI:AT:OGH0002:2025:0040OB00103.25P.0911.000, RIS JJT_20250911_OGH0002_0040OB00103_25P0000_000):
  „Dass § 6 Abs 1 Z 5 KSchG (idF der Novelle BGBl I 1997/6) die Zweiseitigkeit (Symmetrie) von
  Preisänderungsklauseln und damit auch eine Pflicht des Unternehmers zur Entgeltsenkung vorsieht, entspricht
  der bisherigen Rechtsprechung“; nach der Klausel sei „lediglich der Vermieter zur Änderung
  berechtigt [...] und der Mieter gerade kein korrespondierendes Recht bzw einen Anspruch hat“. Rz 13: Die Revision
  gehe nicht auf das Argument des Berufungsgerichts ein, dass die Symmetrie „nicht durch einen bloß teilweisen
  Entfall bewirkt werden könne“. Die Entscheidung bestätigt die Unzulässigkeit, die die Vorinstanzen aus § 6 Abs 1
  Z 5 KSchG ableiteten, indem sie die Revision mangels erheblicher Rechtsfrage zurückweist; sie betrifft ein
  Feststellungsbegehren (Rz 7: keine Folgeansprüche); das MieWeG kommt nicht vor.
* **RS0117365** (5Ob266/02g): »§ 6 Abs 1 Z 5 KSchG idF der Novelle BGBl I 1997/6 sieht die Zweiseitigkeit von
  Preisgleitklauseln vor, sodass der Unternehmer gegebenenfalls auch den Preis herabzusetzen hat.«
* **RS0083814** (5Ob149/95), **RS0112180** (5Ob172/99a, 18. 12. 2025): Die Frist des § 16 Abs 8 MRG
  saniert teilnichtige Zinsvereinbarungen durch Fristablauf; auf sie kann nicht im voraus verzichtet werden.
* **RS0134476** (5Ob211/22y, 29. 8. 2023), **RS0134477**, **RS0112326** (5Ob187/99g), **RS0034454**
  (5Ob137/92), **RS0034990** (5Ob111/99f): Die Verlängerung der Frist des § 16 Abs 8 Satz 3 MRG gilt auch bei
  nicht durchsetzbarer Befristung, die Erklärung der Vermieterin, der Vertrag sei unbefristet, löst die
  Sechsmonatsfrist aus; die Frist beginnt mit dem Abschluss der Zinsvereinbarung; die Verjährung des § 27 Abs 3
  MRG beginnt mit der Zahlung und gilt für Betriebskosten.
* **RS0109759** (1Ob72/98i, 8Ob79/22h), **RS0134890** (6Ob68/24d), **RS0134093** (8Ob79/22h): Bei nicht
  durchsetzbarer Befristung bleiben beide Teile bis zum vereinbarten Endtermin an den Verzicht auf die
  ordentliche Kündigung gebunden; das Kündigungsrecht des § 29 Abs 2 MRG ist unverzichtbar und unbeschränkbar
  (Verschiebung, längere Frist, Sanktionen unwirksam); die Kündigung kann erst nach einem Jahr erklärt werden,
  die Auflösung tritt frühestens nach 16 Monaten ein.
* **RS0119040** (5Ob60/04s): zwingendes Zinsminderungsrecht des § 1096 ABGB; **RS0122168** (10Ob67/06k):
  unklare Klauseln sind nach § 6 Abs 3 KSchG unwirksam, keine geltungserhaltende Reduktion; **RS0070346**
  (8Ob636/92): Vereinbarung erweiterter Kündigungsgründe des Vermieters ist rechtsunwirksam (§ 30 Abs 3).
* **RS0133070** (6Ob234/19h, 23. 1. 2020): Anspruch auf Rechnungslegung über die fruchtbringende Anlage der
  Kaution und die Zinsen; **RS0112243** (7Ob179/99w): Befristung nur bei Schriftform.
* **RS0069778** (4Ob567/87 u. a.), **RS0067488** (6Ob502/85 u. a.): verboten ist die Ablöse ohne
  gleichwertige Gegenleistung; der Anspruch nach § 27 Abs 3 MRG ist ein Kondiktionenanspruch.

## Spannungen

* **Befristungsabschlag bei unwirksamer Befristung (Lesart):** § 16 Abs 7 MRG knüpft den Abschlag an den
  „befristeten Hauptmietvertrags (§ 29 Abs. 1 Z 3)“. Die Prüfung liest das so, dass nur eine wirksame
  (schriftliche und nach der Fassung des Abschlusses lange genug) Befristung den Abschlag auslöst; sonst
  gilt der Vertrag als unbefristet (§ 29 Abs 3 lit a). Eine Entscheidung dazu wurde nicht gefunden (RIS
  Volltextsuche „Befristungsabschlag“ in Justiz: 33 Entscheidungen, keine behandelt die Frage; 5Ob208/10i
  nennt das Argument nur als Vorbringen der Partei). Ein Anhaltspunkt für die Gegenmeinung: 5Ob211/22y
  reduziert den Verweis auf § 29 Abs 1 Z 3 im Satz 3 des Abs 8 teleologisch auf „Zeitmietvertrag“, im
  Interesse der Mieterin; für den Abschlag, der die Mieterin belastet, gilt das nicht ohne Weiteres. Läse man
  den Abschlag schon bei der bloßen Vereinbarung einer Befristung, wäre der Höchstzins im Beispiel 475,65
  statt 634,20 Euro. Der Bericht zeigt beide Zahlen.
  Issue #107, teilweise: Zweck des Abschlags nach OGH 5Ob29/11t vom 29. 3. 2011 (`JJT_20110329_OGH0002_0050OB00029_11T0000_000`,
  Entscheidungstext; der Gesetzgeber habe den Abschlag nach AB 1268 BlgNR XVIII. GP 12 damit begründet, dass): „ein befristetes Mietrecht für den Mieter von
  geringerem Wert ist, weil er erhöhte Aufwendungen für den Wohnungswechsel hat; beim Vermieter steht aber den
  verringerten Mietzinseinnahmen der Wert einer erhöhten Verfügbarkeit gegenüber“. Das stützt die Lesart (ein
  Vertrag, der nach § 29 Abs 3 lit a MRG als unbefristet gilt, gibt der Vermieterin keine erhöhte Verfügbarkeit),
  entscheidet die Frage aber nicht: Keine Entscheidung behandelt den Abschlag bei nicht durchsetzbarer
  Befristung (Volltextsuche „Befristungsabschlag“ in Justiz, 33 Entscheidungen, bis 5Ob46/26i vom 30. 7. 2026
  durchgesehen; dort nur Fristen und der Abschlag bei wirksamer Kettenbefristung). RS0131441 (5Ob18/17h) und
  RS0119038 (5Ob72/04f) betreffen § 46c MRG und die Vertragsverlängerung, nicht die Wirksamkeit der Befristung.
* **Fristen bei nicht durchsetzbarer Befristung:** Anders als beim Abschlag gilt die Verlängerung der Frist
  des § 16 Abs 8 MRG auch dann (OGH 5Ob211/22y, RS0134476; die ältere Linie, bei nicht durchsetzbarer Befristung gebe es keine Verlängerung, ist aufgegeben; RS0126514 gilt nur noch für den Beginn mit dem Abschluss).
  Die zehnjährige Verjährung („in diesem Fall“) wird als Lesart mitgezogen.
* **Therme:** Der Wortlaut von § 3 Abs 2 Z 2a MRG nennt die Therme als Erhaltungspflicht des Vermieters;
  RS0134671 legt weit aus; für den Teilanwendungsbereich RS0134743 (Art 4 § 1 WRN 2015). Ein Rechtssatz des
  Landesgerichts Eisenstadt (13R205/06d, 2006) hielt die Überwälzung der Instandhaltung einer Heiztherme
  dagegen für möglich; er ist älter als Z 2a (WRN 2015). Die Prüfung folgt dem OGH.
* **Wertsicherung, zwei Befunde (Issue #108, teilweise):** Die einseitige Klausel (nur Erhöhung) wird zweimal
  gemeldet: als nicht verbindlich nach § 6 Abs 1 Z 5 KSchG (im Verbrauchergeschäft) und als Abweichung vom
  Modell des § 1 Abs 2 MieWeG, die nach Abs 4 auf das Modell begrenzt wird (Parallelrechnung wie § 16 Abs 9
  MRG, ErlRV 269 BlgNR 28. GP). **Entschieden** ist die Rechtsfolge nach dem KSchG: In OGH 4Ob103/25p
  (11. 9. 2025, Rz 12, 13) hielten die Vorinstanzen eine Wertsicherungsklausel in einem Mietvertrag zwischen
  Konsumenten und einer Unternehmerin (Teilanwendungsbereich des MRG, Abschluss 2013), nach der „lediglich der
  Vermieter zur Änderung berechtigt ist und der Mieter gerade kein korrespondierendes Recht bzw einen Anspruch
  hat“, nach § 6 Abs 1 Z 5 KSchG für unzulässig; der OGH wies die Revision mangels erheblicher Rechtsfrage zurück
  (Feststellungsbegehren; zu Folgeansprüchen sagt die Entscheidung nichts, Rz 7). Das Argument des
  Berufungsgerichts, die Symmetrie „im Sinne eines Anspruchs auf Entgeltsenkung“ könne „nicht durch einen bloß
  teilweisen Entfall bewirkt werden“, griff die Revision nicht an (Rz 13). Die Zweiseitigkeit ist ständige Rechtsprechung
  (RS0117365). **Nicht entschieden** ist das Verhältnis zu § 1 Abs 4 MieWeG und die Frage, ob eine solche
  Klausel „missbräuchlich“ im Sinn der Klausel-Richtlinie ist und damit § 4 Abs 3 MieWeG (Beschränkung der
  Rückforderung) nicht gilt. Nach dem Wortlaut sagt § 1 Abs 5 MieWeG nur, dass § 16 Abs 9 MRG und die
  förderungsrechtlichen Mietzinsvorschriften unberührt bleiben; das KSchG nennt das MieWeG nicht, und
  § 4 Abs 3 Satz 1 MieWeG setzt eine „unwirksame Wertsicherungsvereinbarung“ voraus (dass sie auch nach
  anderen Normen unwirksam sein kann, ist eine Lesart des Prüfers, kein Satz der Materialien). Die
  Erläuterungen (269 BlgNR 28. GP, zu § 4 Abs 3) sagen: „Voraussetzung für die Anwendung des Abs. 3 ist ein vor
  dem 1. Jänner 2026 geschlossener Vertrag über eine Wohnungsmiete, bei dem eine vereinbarte
  Wertsicherungsklausel unwirksam ist, wobei die Unwirksamkeit nicht auf einer im Sinn der Klausel-Richtlinie
  missbräuchlichen Wertsicherungsvereinbarung beruhen darf.“ Zu § 1 Abs 4 sagen sie nur, abweichende
  Vereinbarungen würden „auf das zulässige Maß reduziert“; zur Zweiseitigkeit und zum KSchG schweigen sie.
  Gelesen (Volltext Justiz bis 4. 11. 2026): Keine Entscheidung wendet § 1 Abs 4 oder § 4 Abs 3 MieWeG auf eine
  Wertsicherungsklausel an (fünf Entscheidungen von 2026, 9Ob123/25s, 10Ob17/26m, 1Ob37/26m, 3Ob20/26a und
  10Ob14/26w, nennen § 4 Abs 3 MieWeG nur im Vergleich zur Übergangsbestimmung des § 879a ABGB); auch
  1 Ob 87/25p (Rz 36) und 1 Ob 145/26v behandeln keine einseitige Klausel im Sinn des MieWeG. RS0132652
  rechtfertigt Wertsicherungsklauseln grundsätzlich; RS0115215 ist an einer Kostenklausel einer Bank gebildet,
  RS0121395 nennt die Zweiseitigkeit als „weiteres Erfordernis“; im Mietvertrag prüft 1 Ob 87/25p (Rz 36) die
  Zweiseitigkeit am selben Maßstab. Das Modell meldet daher beide Befunde nebeneinander (die Reihenfolge
  KSchG vor MieWeG ist eine Lesart) und nennt die Frist des § 4 Abs 3 MieWeG mit dem Vorbehalt der
  Missbräuchlichkeit.
* **§ 29 Abs 2 MRG bei nicht durchsetzbarer Befristung:** Ob das Kündigungsrecht der Mieterin auch dann
  gilt (und ein längerer Verzicht daher unwirksam ist), wenn die Befristung selbst nicht wirkt, ist nicht
  entschieden; die Parteien bleiben an die vereinbarte Dauer gebunden (RS0109759). Der Prüfer meldet beide
  Mängel.
  Issue #110, teilweise: **Wortlaut:** § 29 Abs 2 MRG gilt „[i]m Fall eines nach Abs. 1 Z 3 befristeten Haupt-
  oder Untermietvertrags über eine Wohnung“ (NOR40273695); § 29 Abs 3 lit a: Verträge auf bestimmte Zeit,
  „deren Ablauf wegen eines Verstoßes gegen die Regelungen des Abs. 1 Z 3 oder des Abs. 4 nicht durchgesetzt
  werden kann, gelten als auf unbestimmte Zeit abgeschlossen oder erneuert“. Ob der Vertrag mit nicht
  durchsetzbarer Befristung ein „nach Abs. 1 Z 3 befristeter“ ist, sagt der Wortlaut nicht.
  **Rechtsprechung:** In OGH 8Ob79/22h vom 30. 8. 2022 (ECLI:AT:OGH0002:2022:0080OB00079.22H.0830.000,
  `JJT_20220830_OGH0002_0080OB00079_22H0000_000`) war die Befristung (18 Monate) nicht durchsetzbar; der
  Vertrag enthielt die Klausel „Dem Mieter kommt – entsprechend dem Gesetz – das Recht zur schriftlichen
  Aufkündigung des Mietverhältnisses nach Ablauf eines Jahres unter Einhaltung einer dreimonatigen
  Kündigungsfrist zum Monatsletzten zu.“ Der OGH (Rz 11) hält fest, dass beide Parteien „trotzdem für die
  gesamte vereinbarte Vertragsdauer gebunden“ bleiben (RS0109759), und (Rz 13): „Wohl aber haben die
  Parteien vereinbart, dass die Beklagte ‚entsprechend dem Gesetz (…) nach Ablauf eines Jahres unter
  Einhaltung einer dreimonatigen Kündigungsfrist zum Monatsletzten‘ zur Aufkündigung des Mietverhältnisses
  berechtigt ist. Diese Vereinbarung entspricht § 29 Abs 2 MRG“. Der OGH stützt das Kündigungsrecht also auf
  die Vereinbarung; ob § 29 Abs 2 MRG ohne eine solche Klausel bei nicht durchsetzbarer Befristung unmittelbar
  gilt (und ein 24 Monate langer Verzicht daher unwirksam wäre), sagt er nicht (Wortlaut der Gründe gelesen,
  Rz 10 bis 17). Die Rechtssätze RS0134890 (6Ob68/24d vom 18. 6. 2024: § 29 Abs 2 sei „weder verzichtbar noch
  zu Lasten des Mieters beschränkbar“; Vertrag dort mit wirksamer dreijähriger Befristung, das Recht sei
  „hier unstrittig anzuwenden“, Rz 23) und RS0134093 (8Ob79/22h: verfrühte Kündigung wirkt zum frühestmöglichen
  Zeitpunkt, § 33 Abs 1 MRG analog) setzen einen nach Abs 1 Z 3 befristeten Vertrag voraus. Gegen eine
  Ausdehnung auf Verträge ohne wirksame Befristung spricht der Rechtssatz RS0121742 (9Ob141/06k vom 1. 2. 2007;
  2Ob85/07z; 4Ob9/13x, Vgl): „Keine analoge Anwendung der Kündigungsmöglichkeit befristeter Mietverträge des
  § 29 Abs 2 MRG auf einen unbefristeten Bestandvertrag mit 5-jährigem Kündigungsverzicht des Mieters.“ (Dort
  war der Vertrag von vornherein unbefristet und der Verzicht eigens vereinbart, nicht Folge einer
  unwirksamen Befristung; Analogie zu unserem Fall, keine Entscheidung.) Für die Bindung des Mieters an die
  kürzere, nicht durchsetzbare Befristung RS0110327 (6Ob160/98t vom 25. 6. 1998, Ausbildungsmietvertrag, vor
  dem heutigen Abs 2): „An die Unkündbarkeit während der kürzeren Befristung ist aber mangels gegenteiliger
  Vereinbarung auch der Mieter gebunden“. Keine Entscheidung zu § 6 Abs 1 Z 1 KSchG oder § 879 ABGB bei langem
  Kündigungsverzicht im Verbrauchermietvertrag gefunden (Justiz, Suchen „Kündigungsverzicht“ und „Befristung“ mit
  MRG § 29 Abs 2, Abs 3 und Abs 1 Z 3, Entscheidungen bis 2026 durchgesehen). Das Modell meldet den Verzicht
  von 24 Monaten bei nicht durchsetzbarer Befristung als Mangel, mit dem Hinweis „nicht entschieden“
  (`detail`); die Lesart, dass Abs 2 auch hier die Bindung auf ein Jahr begrenzt, ist eine **eigene Lesart (Analogie)**,
  kein Rechtssatz.

## Nicht modelliert

* Verlängerung und Erneuerung der Befristung (§ 49k Abs 4 MRG: § 29 nF gilt auch für nach dem 31. Dezember
  2025 vertraglich oder gesetzlich erneuerte Verträge; auch eine vor 2026 vereinbarte Dreijahresbefristung
  braucht dann bei Unternehmern fünf Jahre Verlängerung, ErlRV 269 BlgNR 28. GP). Es zählt nur der
  Abschlusstag; bei Verträgen vor 2026 weist der Bericht darauf hin (`Hinweis.erneuerungNichtGeprueft`).
* Verträge des Teilanwendungsbereichs und der Vollausnahme außerhalb der Mängel der Prüfungen 2 und 9;
  Betriebskostenabrechnung, Umsatzsteuer, Heizkosten, Untermiete.
* Die Wertungen (Transparenz nach § 6 Abs 3 KSchG, Gröblichkeit nach § 879 Abs 3 ABGB in `Wertungen` sowie
  bei Ablösen nach § 27 Abs 1 Z 3 und Z 5 MRG `offenbarUebermaessig` und `gegenDieGutenSitten` in
  `MRG.Abloese.Vereinbarung`) sind Parameter des Prüfers, nicht Ergebnis der Prüfung. Alle diese Felder
  (`intransparent`, `ausmalenGroeblich`, `offenbarUebermaessig`, `gegenDieGutenSitten`) sind
  `Grundlagen.Wertung.Wertung` (`ja`, `nein`, `offen`) mit Voreinstellung `offen`: Ohne Entscheidung des Prüfers
  meldet die Prüfung weder `ausmalpflichtNichtig`, `klauselIntransparent` noch `abloeseVerboten` (bei Z 3/Z 5),
  gibt aber die einschlägigen Hinweise (`Hinweis.ausmalenGroeblichOffen` bei starrer Ausmalpflicht im Formblatt,
  `Hinweis.transparenzOffen` beim Verbrauchermietvertrag im Formblatt, `Hinweis.abloeseOffen` bei offener
  Ablöse-Wertung über `Mietvertragscheck.abloeseOffen`), und `zulaessigWertung` ist nicht `ja` (ebenso meldet `bericht` nicht
  „kein Mangel gefunden“ ohne Offen-Vorbehalt). Die Rechtssätze sind eine Auswahl, keine vollständige
  Rechtsprechungsübersicht; wo keiner gelesen wurde, steht „keiner gelesen“.
* Die Zahl der Monatsmieten der Kaution wird aus Betrag und Zins gerundet (ganzzahlig).
* Der Beginn der Fristen ist für das Fristende der Abschlusstag (Zinsvereinbarung) beziehungsweise eine Zahlung
  am Abschlusstag; spätere Zahlungen verschieben das Ende der Verjährung, Hemmung ist nicht berücksichtigt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Prüfung 10: strukturierter Wohnungsmietvertrag (Objektfakten, Abschlusstag, Klauseln mit Zahlen) mit Befunden samt Norm, OGH-Rechtssatz, Rechtsfolge und Frist; § 29, § 16, § 27 MRG, § 49k Abs 4 MRG, MieWeG § 4 Abs 3, OGH RS0112440, RS0134671, RS0126571, RS0115215, RS0083814 u. a. | `abwaerts_p2`, `abwaerts_p9`, `ersetze_monoton`, `stichtag_befristung`, `norm_total`, `beispiel_maengel`, `muster_zulaessig`, `zulaessigWertung_bestimmt_bleibt`, `beispiel_intransparent_offen`, `beispiel_abloese_offen`

namespace AustrianLawLean.Pruefungen.Mietvertragscheck

open Grundlagen

/-! ## Eingabe -/

/-- Eine Kostenart, die der Vertrag auf die Mieterin überwälzt. Die Ziffern sind die des
    Betriebskostenkatalogs in § 21 Abs 1 MRG; `reparaturruecklage`, `instandhaltungHaus` und `sonstige`
    stehen nicht im Katalog (OGH RS0069690: taxativ). -/
inductive Kostenposten
  | wasser
  | messgeraete
  | rauchfangKanalUnrat
  | beleuchtung
  | feuerversicherung
  | haftpflichtLeitungswasser
  | andereVersicherung
  | verwaltung
  | hausbetreuung
  | oeffentlicheAbgaben
  | reparaturruecklage
  | instandhaltungHaus
  | sonstige (bezeichnung : String)
  deriving DecidableEq, Repr

/-- § 21 Abs 1 und 2 MRG: die Stelle des Katalogs, an der die Kostenart steht (`none`: nicht im Katalog). -/
def Kostenposten.katalogstelle : Kostenposten → Option String
  | .wasser => some "§ 21 Abs 1 Z 1 MRG"
  | .messgeraete => some "§ 21 Abs 1 Z 1a MRG"
  | .rauchfangKanalUnrat => some "§ 21 Abs 1 Z 2 MRG"
  | .beleuchtung => some "§ 21 Abs 1 Z 3 MRG"
  | .feuerversicherung => some "§ 21 Abs 1 Z 4 MRG"
  | .haftpflichtLeitungswasser => some "§ 21 Abs 1 Z 5 MRG"
  | .andereVersicherung => some "§ 21 Abs 1 Z 6 MRG"
  | .verwaltung => some "§ 21 Abs 1 Z 7 MRG"
  | .hausbetreuung => some "§ 21 Abs 1 Z 8 MRG"
  | .oeffentlicheAbgaben => some "§ 21 Abs 2 MRG"
  | .reparaturruecklage => none
  | .instandhaltungHaus => none
  | .sonstige _ => none

/-- Steht die Kostenart im Betriebskostenkatalog des § 21 MRG? -/
def Kostenposten.imKatalog (p : Kostenposten) : Bool := p.katalogstelle.isSome

/-- Wie die Kaution angelegt wird (§ 16b Abs 1 und 2 MRG). -/
inductive Veranlagung
  /-- Sparbuch, fruchtbringend; Rückstellung samt Zinsen. -/
  | fruchtbringendMitZinsen
  /-- Nicht fruchtbringend (etwa unverzinst auf dem Girokonto) oder ohne Zinsrückstellung. -/
  | unverzinst
  deriving DecidableEq, Repr

/-- Die Kautionsklausel mit Betrag in Cent. -/
structure Kaution where
  betragCent : Nat
  veranlagung : Veranlagung
  deriving DecidableEq, Repr

/-- Ausmal- oder Endrenovierungspflicht der Mieterin mit ihrem Umfang. -/
inductive Ausmalpflicht
  /-- Keine Klausel. -/
  | keine
  /-- Nur für übermäßige Abnutzung und Missbrauch (OGH RS0020760), im Rahmen der gesetzlichen Haftung. -/
  | uebermaessigeAbnutzung
  /-- Ausmalen oder Endrenovierung bei Rückgabe, unabhängig vom Zustand. -/
  | pauschalBeiRueckgabe
  /-- Starre Ausmalintervalle während des Mietverhältnisses (Monate). -/
  | regelmaessigWaehrendMiete (intervallMonate : Nat)
  deriving DecidableEq, Repr

/-- Eine starre Pflicht (unabhängig vom Zustand der Wände)? -/
def Ausmalpflicht.starr : Ausmalpflicht → Bool
  | .pauschalBeiRueckgabe => true
  | .regelmaessigWaehrendMiete _ => true
  | _ => false

/-- **Wertungen des Prüfers.** Hier endet das, was das Gesetz in Zahlen und Tatsachen sagt: Ob eine Klausel
    unklar ist oder eine Ausmalpflicht gröblich benachteiligt, entscheidet am Ende das Gericht. Die
    Vorgaben sind deshalb ausdrücklich Parameter. Beide Felder (`intransparent` und `ausmalenGroeblich`) sind
    `Wertung` mit der Voreinstellung `offen` (früher `Bool := false` bzw. `Bool := true`); die Voreinstellung
    bleibt, weil `{}` an vielen Stellen steht, sie entscheidet aber nichts: Bei `offen` gilt weder ein Mangel als
    festgestellt noch die jeweilige Klausel als zulässig (siehe `Hinweis.ausmalenGroeblichOffen` und
    `Hinweis.transparenzOffen`). -/
structure Wertungen where
  /-- § 6 Abs 3 KSchG: Eine Formblattklausel ist unklar oder unverständlich (Wertung; Voreinstellung: offen, nicht
      entschieden; früher `Bool := false`). -/
  intransparent : Wertung.Wertung := .offen
  /-- § 879 Abs 3 ABGB: Eine starre Ausmalpflicht benachteiligt gröblich (Wertung; Voreinstellung: offen, nicht
      entschieden; früher `Bool := true`). -/
  ausmalenGroeblich : Wertung.Wertung := .offen
  deriving DecidableEq, Repr

/-- Die Klauselarten des Formulars (für Zuordnung und Bericht). -/
inductive Klauselart
  | mietobjekt | mietzins | dauer | kuendigung | kaution | erhaltung | betriebskosten
  | abloese | vertragserrichtung | zinsminderung | ausmalen | wertsicherung | transparenz
  deriving DecidableEq, Repr

/-- Die Angaben zur Mietzinshöhe (siehe `Pruefungen.Mietzins.Klausel`): Ausstattung, Zu- und Abschläge,
    Richtwert und vereinbarter Zins. -/
structure Zinsangaben where
  ausstattung : MRG.Mietzins.Ausstattung := { nutzflaecheM2 := 60 }
  abs1 : MRG.Mietzins.Abs1Lage := {}
  richtwertCent : Option Nat := none
  zuschlaege : MRG.Mietzins.Zuschlaege := {}
  katD : MRG.Mietzins.KategorieD := {}
  mietzinsCent : Option Nat := none
  unbefristeterZinsAusgewiesenCent : Option Nat := none

/-- Ein Wohnungsmietvertrag in strukturierter Form: Tatsachen zum Objekt (daraus folgt der
    Anwendungsbereich), der Tag des Abschlusses (daraus folgt die Fassung) und die Klauseln mit Zahlen. -/
structure Vertrag where
  /-- Tag des Vertragsabschlusses (§ 49k Abs 4 MRG, § 4 Abs 1 MieWeG). -/
  abschluss : Datum
  /-- Tatsachen zum Mietgegenstand (§ 1 MRG). -/
  objekt : MRG.Anwendungsbereich.Objekt := {}
  vermieterUnternehmer : Bool
  mieterVerbraucher : Bool
  /-- Vertragsformblatt oder AGB (§ 879 Abs 3 ABGB, § 6 Abs 3 KSchG). -/
  formblatt : Bool := true
  mietobjekt : Option String := none
  zins : Zinsangaben := {}
  dauer : Option MRG.Mietvertrag.Vertragsdauer := none
  /-- Der Vermieter darf ohne wichtigen Grund kündigen (§ 30 Abs 3 MRG). -/
  vermieterKuendigtOhneGrund : Bool := false
  kaution : Option Kaution := none
  wertsicherung : Pruefungen.Mietzins.Wertsicherungsklausel := .keine
  betriebskosten : List Kostenposten := []
  /-- Erhaltung einer mitvermieteten Therme oder eines Boilers liegt bei der Mieterin (§ 3 Abs 2 Z 2a). -/
  thermeAufMieter : Bool := false
  ausmalen : Ausmalpflicht := .keine
  /-- Vertragserrichtungskosten, die der Vertrag der Mieterin auferlegt (Cent). -/
  vertragserrichtungCent : Nat := 0
  verzichtZinsminderung : Bool := false
  /-- Leistungen der Mieterin an Vormieter, Vermieter oder Dritte (§ 27 Abs 1 MRG). -/
  abloesen : List MRG.Abloese.Vereinbarung := []
  wertungen : Wertungen := {}
  /-- Klauselnummern des Formulars, nur für den Bericht. -/
  nummern : List (Klauselart × Nat) := []

/-! ## Fassung und Anwendungsbereich aus den Tatsachen -/

/-- Der 1. Jänner 2026: § 49k Abs 4 MRG (neue Fassung des § 29), § 4 Abs 1 MieWeG. -/
def stichtag2026 : Datum := ⟨2026, 1, 1⟩

/-- Wurde der Vertrag am oder nach dem 1. Jänner 2026 geschlossen? -/
def ab2026 (d : Datum) : Bool := Datum.le stichtag2026 d

/-- § 29 Abs 1 Z 3 lit b MRG: Mindestdauer einer Wohnungsbefristung in Monaten nach der Fassung, die für den
    Abschluss gilt: ab 1. 1. 2026 fünf Jahre (Unternehmer) oder drei Jahre (sonst), davor immer drei Jahre
    (§ 49k Abs 4 MRG). -/
def mindestMonate (abschluss : Datum) (unternehmer : Bool) : Nat :=
  if ab2026 abschluss then MRG.Mietvertrag.mindestbefristungMonate unternehmer else 36

/-- Der Abschlusstag entscheidet wie § 49k Abs 4 MRG (`MRG.Uebergang5Milg.neueFassung29`). -/
theorem abschluss_wie_uebergangsrecht49k (d : Datum) : MRG.Uebergang5Milg.neueFassung29 d none = ab2026 d := by
  simp [MRG.Uebergang5Milg.neueFassung29, MRG.Uebergang5Milg.stichtag, ab2026, stichtag2026]

/-- Dieselbe Mindestdauer wie in Prüfung 2. -/
theorem mindestMonate_wie_pruefung2 (d : Datum) (u : Bool) :
    mindestMonate d u = MRG.Mietvertrag.mindestbefristungAm d u := by
  simp [mindestMonate, MRG.Mietvertrag.mindestbefristungAm, abschluss_wie_uebergangsrecht49k]

/-- § 1 MRG: der Anwendungsbereich aus den Tatsachen. Maßgeblich für § 49d Abs 2 MRG ist der Abschlusstag des Vertrags. -/
def bereich (v : Vertrag) : MRG.Anwendungsbereich.Bereich :=
  MRG.Anwendungsbereich.bereich { v.objekt with vertragsschluss := v.abschluss }

/-- Gelten §§ 29 bis 36 MRG für den Vertrag? -/
def mrgSchutz (v : Vertrag) : Bool :=
  MRG.Anwendungsbereich.gilt (bereich v) .befristungKuendigung29bis36 == some true

/-- Ist die vereinbarte Befristung wirksam (schriftlich und lang genug nach der Fassung des Abschlusses)?
    Nur dann gilt der Abschlag nach § 16 Abs 7 MRG („befristeten Hauptmietvertrags (§ 29 Abs. 1 Z 3)“); sonst
    gilt der Vertrag als unbefristet (§ 29 Abs 3 lit a MRG). -/
def befristungWirksam (v : Vertrag) : Bool :=
  match v.dauer with
  | some (.befristet monate schriftlich _ _) =>
      schriftlich && decide (mindestMonate v.abschluss v.vermieterUnternehmer ≤ monate)
  | _ => false

/-- Ist überhaupt eine Befristung vereinbart (gleich, ob sie wirkt)? Für die Fristen des § 16 Abs 8 MRG
    zählt auch die nicht durchsetzbare Befristung (OGH RS0134476, 5Ob211/22y). -/
def befristungVereinbart (v : Vertrag) : Bool :=
  match v.dauer with
  | some (.befristet ..) => true
  | _ => false

/-- Liegt der Mietgegenstand im Vollanwendungsbereich (§ 1 Abs 1 MRG)? Nur dort gelten §§ 21 und 27 MRG. -/
def istVoll (v : Vertrag) : Bool :=
  match bereich v with
  | .voll => true
  | _ => false

/-! ## Die Übersetzung in die Eingaben der Prüfungen 2 und 9 -/

/-- Die Kaution als Eingabe der Prüfung 2: Monatsmieten aus dem Betrag (mindestens eine, wenn der Betrag
    positiv ist). -/
def Vertrag.kautionP2 (v : Vertrag) : Option MRG.Mietvertrag.Kautionsregelung :=
  v.kaution.map fun k =>
    { monatsmieten :=
        if k.betragCent = 0 then 0 else max 1 (k.betragCent / (v.zins.mietzinsCent.getD 1))
      fruchtbringendMitZinsen := decide (k.veranlagung = .fruchtbringendMitZinsen) }

/-- Die Wertsicherung als Eingabe der Prüfung 2 (zweiseitig, wenn eine Senkung vorgesehen ist). -/
def Vertrag.wertsicherungP2 (v : Vertrag) : MRG.Mietvertrag.Wertsicherung :=
  match v.wertsicherung with
  | .keine => .keine
  | .nurNachOben => .nurNachOben
  | .gesetzlichesModell => .zweiseitig
  | .vertraglichAbweichend => .zweiseitig

/-- Der Wohnungsmietvertrag der Prüfung 2, abgeleitet aus den strukturierten Klauseln, für den
    Anwendungsbereich `b` (Zuordnung des § 1 MRG in die Einteilung der Prüfung 2); `intransparenteKlausel` und
    `pauschaleAusmalpflicht` sind ‚festgestellt‘ (`true` nur bei `ja`). -/
def p2Von (v : Vertrag) (b : MRG.Mietvertrag.Anwendungsbereich) : MRG.Mietvertrag.Wohnungsmietvertrag :=
  { bereich := b
    abschluss := v.abschluss
    vermieterUnternehmer := v.vermieterUnternehmer
    mieterVerbraucher := v.mieterVerbraucher
    formblatt := v.formblatt
    mietobjekt := v.mietobjekt
    mietzinsCent := v.zins.mietzinsCent
    dauer := v.dauer
    kaution := v.kautionP2
    wertsicherung := v.wertsicherungP2
    vermieterKuendigungUnbeschraenkt := v.vermieterKuendigtOhneGrund
    thermeErhaltungAufMieter := v.thermeAufMieter
    fremdeBetriebskostenUeberwaelzt := v.betriebskosten.any fun p => !p.imKatalog
    vertragserrichtungskostenAufMieter := decide (0 < v.vertragserrichtungCent)
    verzichtAufZinsminderung := v.verzichtZinsminderung
    pauschaleAusmalpflicht := v.ausmalen.starr && decide (v.wertungen.ausmalenGroeblich = .ja)
    intransparenteKlausel := decide (v.wertungen.intransparent = .ja) }

/-- Der Wohnungsmietvertrag der Prüfung 2 für den Vertrag. `none`, wenn der Mietgegenstand keine Wohnung
    ist oder das Modell den Anwendungsbereich nicht kennt (§ 1 Abs 3 und 5 MRG). -/
def zuP2 (v : Vertrag) : Option MRG.Mietvertrag.Wohnungsmietvertrag :=
  if v.objekt.wohnung then (MRG.Anwendungsbereich.fuerMietvertragPruefung (bereich v)).map (p2Von v)
  else none

/-- Die Mietzinsklausel der Prüfung 9, abgeleitet aus Objekt, Dauer und Zinsangaben. -/
def zuP9 (v : Vertrag) : Pruefungen.Mietzins.Klausel :=
  { bereich := bereich v
    ausstattung := v.zins.ausstattung
    abs1 := v.zins.abs1
    richtwertCent := v.zins.richtwertCent
    zuschlaege := v.zins.zuschlaege
    katD := v.zins.katD
    befristet := befristungWirksam v
    mietzinsCent := v.zins.mietzinsCent
    unbefristeterZinsAusgewiesenCent := v.zins.unbefristeterZinsAusgewiesenCent
    wertsicherung := v.wertsicherung
    verbrauchergeschaeft := v.vermieterUnternehmer && v.mieterVerbraucher }

/-! ## Ausgabe: Mängel, Normen, Rechtssätze, Rechtsfolgen, Fristen -/

/-- Ein Mangel des Mietvertrags. Er vereinigt die Mängel der Prüfungen 2 und 9 (ohne Doppelungen) und fügt
    die verbotene Leistung nach § 27 Abs 1 MRG hinzu. -/
inductive Mangel
  | fehltMietobjekt
  | fehltMietzins
  | fehltDauer
  | befristungNichtSchriftlich
  | befristungZuKurz
  | mieterKuendigungsrechtEingeschraenkt
  | vermieterKuendigungUnzulaessig
  | kautionNichtFruchtbringend
  | thermeUeberwaelzung
  | betriebskostenAusserhalbKatalog
  | vertragserrichtungskosten
  | zinsminderungsverzicht
  | ausmalpflichtNichtig
  | einseitigeWertsicherung
  | klauselIntransparent
  | fehltRichtwert
  | pruefungNichtMoeglich
  | lagezuschlagUnzulaessig
  | lagezuschlagUeberGrenze
  | hauptmietzinsUeberHoechstzins
  | befristungsabschlagNichtBeachtet
  | wertsicherungWeichtAb
  | abloeseVerboten
  deriving DecidableEq, Repr

/-- Alle Mängel (für die Totalität der Zuordnung). -/
def Mangel.alle : List Mangel :=
  [.fehltMietobjekt, .fehltMietzins, .fehltDauer, .befristungNichtSchriftlich, .befristungZuKurz,
   .mieterKuendigungsrechtEingeschraenkt, .vermieterKuendigungUnzulaessig, .kautionNichtFruchtbringend,
   .thermeUeberwaelzung, .betriebskostenAusserhalbKatalog, .vertragserrichtungskosten,
   .zinsminderungsverzicht, .ausmalpflichtNichtig, .einseitigeWertsicherung, .klauselIntransparent,
   .fehltRichtwert, .pruefungNichtMoeglich, .lagezuschlagUnzulaessig, .lagezuschlagUeberGrenze,
   .hauptmietzinsUeberHoechstzins, .befristungsabschlagNichtBeachtet, .wertsicherungWeichtAb,
   .abloeseVerboten]

theorem Mangel.alle_vollstaendig (m : Mangel) : m ∈ Mangel.alle := by
  cases m <;> simp [Mangel.alle]

/-- Abbildung der Mängel der Prüfung 2. -/
def ausP2 : MRG.Mietvertrag.Mangel → Mangel
  | .fehltMietobjekt => .fehltMietobjekt
  | .fehltMietzins => .fehltMietzins
  | .fehltDauer => .fehltDauer
  | .befristungNichtSchriftlich => .befristungNichtSchriftlich
  | .befristungZuKurz => .befristungZuKurz
  | .mieterKuendigungsrechtEingeschraenkt => .mieterKuendigungsrechtEingeschraenkt
  | .vermieterKuendigungUnzulaessig => .vermieterKuendigungUnzulaessig
  | .kautionNichtFruchtbringend => .kautionNichtFruchtbringend
  | .thermeUeberwaelzungUnzulaessig => .thermeUeberwaelzung
  | .betriebskostenAusserhalbKatalog => .betriebskostenAusserhalbKatalog
  | .vertragserrichtungskostenUnzulaessig => .vertragserrichtungskosten
  | .zinsminderungsverzichtUnwirksam => .zinsminderungsverzicht
  | .pauschaleAusmalpflichtNichtig => .ausmalpflichtNichtig
  | .einseitigeWertsicherungUnwirksam => .einseitigeWertsicherung
  | .klauselIntransparent => .klauselIntransparent

/-- Abbildung der Mängel der Prüfung 9. -/
def ausP9 : Pruefungen.Mietzins.Mangel → Mangel
  | .fehltMietzins => .fehltMietzins
  | .fehltRichtwert => .fehltRichtwert
  | .pruefungNichtMoeglich => .pruefungNichtMoeglich
  | .lagezuschlagUnzulaessig => .lagezuschlagUnzulaessig
  | .lagezuschlagUeberGrenze => .lagezuschlagUeberGrenze
  | .hauptmietzinsUeberHoechstzins => .hauptmietzinsUeberHoechstzins
  | .befristungsabschlagNichtBeachtet => .befristungsabschlagNichtBeachtet
  | .einseitigeWertsicherungUnwirksam => .einseitigeWertsicherung
  | .wertsicherungWeichtAb => .wertsicherungWeichtAb

theorem ausP2_injektiv (a b : MRG.Mietvertrag.Mangel) (h : ausP2 a = ausP2 b) : a = b := by
  cases a <;> cases b <;> simp_all [ausP2]

theorem ausP9_injektiv (a b : Pruefungen.Mietzins.Mangel) (h : ausP9 a = ausP9 b) : a = b := by
  cases a <;> cases b <;> simp_all [ausP9]

/-- Die Mängel der Prüfung 2 für den abgeleiteten Vertrag. Die Mindestdauer der Befristung bestimmt dieses
    Modul selbst, denn sie hängt vom Tag des Abschlusses ab (`mindestMonate`). -/
def maengelP2 (v : Vertrag) : List Mangel :=
  match zuP2 v with
  | some w => ((MRG.Mietvertrag.pruefe w).filter fun m => m ≠ .befristungZuKurz).map ausP2
  | none => []

/-- Die Mängel der Prüfung 9 für den abgeleiteten Vertrag (nur Wohnungen). -/
def maengelP9 (v : Vertrag) : List Mangel :=
  if v.objekt.wohnung then (Pruefungen.Mietzins.pruefe (zuP9 v)).map ausP9 else []

/-- § 29 Abs 1 Z 3 lit b MRG in der Fassung des Abschlusses: die Befristung ist zu kurz. -/
def befristungZuKurzMangel (v : Vertrag) : List Mangel :=
  match v.dauer with
  | some (.befristet monate _ _ _) =>
      if mrgSchutz v && v.objekt.wohnung &&
          decide (monate < mindestMonate v.abschluss v.vermieterUnternehmer)
      then [.befristungZuKurz] else []
  | _ => []

/-- § 27 Abs 1 MRG: Gibt es eine feststehend verbotene Leistung (`MRG.Abloese.verboten a == .ja`), und
    gilt § 27 für den Vertrag? Offene Ablösewertungen (Z 3 oder Z 5 mit `offen`) werden nicht als Mangel,
    sondern als `Hinweis.abloeseOffen` gemeldet und halten `zulaessigWertung` auf `offen`. -/
def abloeseMangel (v : Vertrag) : List Mangel :=
  if v.objekt.wohnung && MRG.Anwendungsbereich.gilt (bereich v) .verboteneAbloese27 == some true &&
      v.abloesen.any (fun a => MRG.Abloese.verboten a == .ja)
  then [.abloeseVerboten] else []

/-- Die Mängel, die nur dieses Modul feststellt. -/
def eigeneMaengel (v : Vertrag) : List Mangel := befristungZuKurzMangel v ++ abloeseMangel v

/-- Ohne Doppelungen (die letzte Fundstelle bleibt). -/
def dedup : List Mangel → List Mangel
  | [] => []
  | m :: l => if m ∈ l then dedup l else m :: dedup l

theorem mem_dedup (m : Mangel) (l : List Mangel) : m ∈ dedup l ↔ m ∈ l := by
  induction l with
  | nil => simp [dedup]
  | cons a l ih =>
    unfold dedup
    split
    · rename_i h
      constructor
      · intro hm; exact List.mem_cons_of_mem _ (ih.mp hm)
      · intro hm
        rcases List.mem_cons.mp hm with rfl | hm
        · exact ih.mpr h
        · exact ih.mpr hm
    · simp [ih]

/-- **Die Gesamtprüfung:** alle Mängel des Vertrags. -/
def maengel (v : Vertrag) : List Mangel := dedup (maengelP2 v ++ maengelP9 v ++ eigeneMaengel v)

theorem mem_maengel (v : Vertrag) (m : Mangel) :
    m ∈ maengel v ↔ m ∈ maengelP2 v ∨ m ∈ maengelP9 v ∨ m ∈ eigeneMaengel v := by
  simp [maengel, mem_dedup]

/-! Eine Bool-Funktion „zulässig, wenn kein Mangel gefunden“ gibt es hier nicht mehr (AP 177): Bei einer offenen Wertung
(`Wertung.offen`, siehe `Hinweis.ausmalenGroeblichOffen`, `Hinweis.transparenzOffen` und `Hinweis.abloeseOffen` über
`Mietvertragscheck.abloeseOffen`) findet die Prüfung keinen Mangel, weil sie nichts entscheidet; der Vertrag wäre dann „zulässig“, obwohl
nichts geprüft ist. Die Antwort auf „zulässig?“ gibt allein `zulaessigWertung`. -/

/-! ## Befunde: Norm, Rechtssatz, Rechtsfolge, Frist -/

/-- Eine Norm mit der Dokumentnummer des RIS (`NOR` und die Ziffern in `nor`). -/
structure Norm where
  kurz : String
  nor : Nat
  deriving DecidableEq, Repr

/-- Die Dokumentnummer als Text. -/
def Norm.dokumentnummer (n : Norm) : String := s!"NOR{n.nor}"

/-- Ein OGH-Rechtssatz: die Nummer (`RS` und die Ziffern) und die erste Geschäftszahl. -/
structure Rechtssatz where
  nr : Nat
  geschaeftszahl : String
  deriving DecidableEq, Repr

/-- Wie die Rechtsfolge des Mangels lautet. -/
inductive Rechtsfolge
  /-- § 29 Abs 3 lit a MRG: Der Vertrag gilt als auf unbestimmte Zeit abgeschlossen. -/
  | giltAlsUnbefristet
  /-- Die Klausel ist unwirksam oder nichtig, der Vertrag bleibt. -/
  | klauselUnwirksam
  /-- § 6 Abs 1 KSchG: Die Klausel ist für die Verbraucherin „nicht verbindlich“. -/
  | nichtVerbindlich
  /-- § 16 Abs 8 MRG: Die Vereinbarung ist nur insoweit unwirksam, als sie den Höchstbetrag übersteigt. -/
  | teilunwirksamUeberschuss
  /-- § 27 Abs 3 MRG: Das Geleistete ist samt gesetzlichen Zinsen rückforderbar. -/
  | rueckforderbar
  /-- § 1 Abs 4 MieWeG: Die Klausel wird auf das gesetzliche Modell begrenzt. -/
  | aufGesetzlichesModellBegrenzt
  /-- § 16b Abs 1 und 2 MRG: Fruchtbringende Veranlagung und Rückstellung samt Zinsen sind geschuldet. -/
  | veranlagungGeschuldet
  /-- Eine Angabe fehlt; die Prüfung ist unvollständig oder nicht möglich. -/
  | angabeFehlt
  deriving DecidableEq, Repr

/-- Was die Rechtsfolge bedeutet, in einem Satz. -/
def Rechtsfolge.text : Rechtsfolge → String
  | .giltAlsUnbefristet => "Die Befristung wirkt nicht: Das Mietverhältnis endet nicht durch Zeitablauf und gilt als auf unbestimmte Zeit abgeschlossen; bis zum vereinbarten Endtermin bleiben beide Teile an den Verzicht auf die ordentliche Kündigung gebunden (OGH RS0109759)."
  | .klauselUnwirksam => "Die Klausel ist unwirksam beziehungsweise nichtig; der übrige Vertrag bleibt."
  | .nichtVerbindlich => "Die Klausel ist für die Verbraucherin nicht verbindlich (§ 6 Abs 1 KSchG); der übrige Vertrag bleibt."
  | .teilunwirksamUeberschuss => "Die Zinsvereinbarung ist nur insoweit unwirksam, als sie den zulässigen Höchstbetrag übersteigt."
  | .rueckforderbar => "Was auf Grund der Klausel geleistet wurde, ist samt gesetzlichen Zinsen rückforderbar; auf die Rückforderung kann nicht im Voraus verzichtet werden."
  | .aufGesetzlichesModellBegrenzt => "Die Erhöhung wird auf das Modell des Mieten-Wertsicherungsgesetzes begrenzt."
  | .veranlagungGeschuldet => "Die Kaution ist fruchtbringend zu veranlagen und samt Zinsen zurückzustellen."
  | .angabeFehlt => "Der Vertrag oder die Eingabe ist unvollständig; die Prüfung ist insoweit nicht möglich."

/-- § 29 MRG: die Dokumentnummer der Fassung, die für den Abschluss gilt (neu seit 1. 1. 2026, davor
    `NOR40105102`). -/
def nor29 (abschluss : Datum) : Nat := if ab2026 abschluss then 40273695 else 40105102

/-- Die Hauptnorm des Mangels. Die Zuordnung ist total: jeder Mangel hat genau eine. -/
def norm (abschluss : Datum) : Mangel → Norm
  | .fehltMietobjekt => ⟨"§ 1090 ABGB", 12018819⟩
  | .fehltMietzins => ⟨"§ 1090 ABGB", 12018819⟩
  | .fehltDauer => ⟨"§ 1090 ABGB", 12018819⟩
  | .befristungNichtSchriftlich => ⟨"§ 29 Abs 1 Z 3 lit a MRG", nor29 abschluss⟩
  | .befristungZuKurz => ⟨"§ 29 Abs 1 Z 3 lit b MRG", nor29 abschluss⟩
  | .mieterKuendigungsrechtEingeschraenkt => ⟨"§ 29 Abs 2 MRG", nor29 abschluss⟩
  | .vermieterKuendigungUnzulaessig => ⟨"§ 30 Abs 3 MRG", 40026135⟩
  | .kautionNichtFruchtbringend => ⟨"§ 16b Abs 1 und 2 MRG", 40118719⟩
  | .thermeUeberwaelzung => ⟨"§ 3 Abs 2 Z 2a MRG", 40167127⟩
  | .betriebskostenAusserhalbKatalog => ⟨"§ 21 Abs 1 MRG", 40008322⟩
  | .vertragserrichtungskosten => ⟨"§ 27 Abs 1 Z 1 MRG", 40021888⟩
  | .zinsminderungsverzicht => ⟨"§ 1096 Abs 1 Satz 3 ABGB", 12018825⟩
  | .ausmalpflichtNichtig => ⟨"§ 879 Abs 3 ABGB", 12018602⟩
  | .einseitigeWertsicherung => ⟨"§ 6 Abs 1 Z 5 KSchG", 40274264⟩
  | .klauselIntransparent => ⟨"§ 6 Abs 3 KSchG", 40274264⟩
  | .fehltRichtwert => ⟨"§ 16 Abs 2 MRG", 40273694⟩
  | .pruefungNichtMoeglich => ⟨"§ 15a Abs 1 MRG", 40268862⟩
  | .lagezuschlagUnzulaessig => ⟨"§ 16 Abs 4 MRG", 40273694⟩
  | .lagezuschlagUeberGrenze => ⟨"§ 16 Abs 3 MRG", 40273694⟩
  | .hauptmietzinsUeberHoechstzins => ⟨"§ 16 Abs 2, 5 und 8 MRG", 40273694⟩
  | .befristungsabschlagNichtBeachtet => ⟨"§ 16 Abs 7 MRG", 40273694⟩
  | .wertsicherungWeichtAb => ⟨"§ 1 Abs 4 MieWeG", 40274266⟩
  | .abloeseVerboten => ⟨"§ 27 Abs 1 MRG", 40021888⟩

/-- Die Norm, die die Rechtsfolge anordnet, wo sie eine andere ist als die Hauptnorm. -/
def rechtsfolgeNorm (abschluss : Datum) : Mangel → Option Norm
  | .befristungNichtSchriftlich => some ⟨"§ 29 Abs 3 lit a MRG", nor29 abschluss⟩
  | .befristungZuKurz => some ⟨"§ 29 Abs 3 lit a MRG", nor29 abschluss⟩
  | .lagezuschlagUnzulaessig => some ⟨"§ 16 Abs 8 MRG", 40273694⟩
  | .lagezuschlagUeberGrenze => some ⟨"§ 16 Abs 8 MRG", 40273694⟩
  | .hauptmietzinsUeberHoechstzins => some ⟨"§ 16 Abs 8 MRG", 40273694⟩
  | .befristungsabschlagNichtBeachtet => some ⟨"§ 16 Abs 8 MRG", 40273694⟩
  | .thermeUeberwaelzung => some ⟨"§ 27 Abs 1 Z 1 und Abs 3 MRG", 40021888⟩
  | .betriebskostenAusserhalbKatalog => some ⟨"§ 27 Abs 3 MRG", 40021888⟩
  | .vertragserrichtungskosten => some ⟨"§ 27 Abs 3 MRG", 40021888⟩
  | .abloeseVerboten => some ⟨"§ 27 Abs 3 MRG", 40021888⟩
  | .einseitigeWertsicherung =>
      if ab2026 abschluss then none else some ⟨"§ 4 Abs 3 MieWeG", 40274269⟩
  | .wertsicherungWeichtAb =>
      if ab2026 abschluss then none else some ⟨"§ 4 Abs 3 MieWeG", 40274269⟩
  | _ => none

/-- Die OGH-Rechtssätze zum Mangel (gelesen im RIS, siehe Dateikopf). Wo es keinen gibt, steht die Liste
    leer; das heißt nicht, dass es keine Rechtsprechung gibt, nur dass keiner gelesen wurde. -/
def rechtssaetze : Mangel → List Rechtssatz
  | .befristungNichtSchriftlich => [⟨112243, "7Ob179/99w"⟩, ⟨109759, "1Ob72/98i"⟩]
  | .befristungZuKurz => [⟨109759, "1Ob72/98i"⟩]
  | .mieterKuendigungsrechtEingeschraenkt => [⟨134890, "6Ob68/24d"⟩, ⟨134093, "8Ob79/22h"⟩]
  | .vermieterKuendigungUnzulaessig => [⟨70346, "8Ob636/92"⟩]
  | .zinsminderungsverzicht => [⟨119040, "5Ob60/04s"⟩]
  | .klauselIntransparent => [⟨122168, "10Ob67/06k"⟩]
  | .kautionNichtFruchtbringend => [⟨133070, "6Ob234/19h"⟩]
  | .thermeUeberwaelzung => [⟨69983, "5Ob72/87"⟩, ⟨134671, "5Ob51/23w"⟩, ⟨126571, "2Ob73/10i"⟩]
  | .betriebskostenAusserhalbKatalog => [⟨69690, "5Ob1/84"⟩, ⟨117358, "5Ob49/02w"⟩, ⟨34990, "5Ob111/99f"⟩]
  | .vertragserrichtungskosten => [⟨112440, "5Ob224/99y"⟩]
  | .ausmalpflichtNichtig => [⟨20760, "1Ob152/70"⟩, ⟨127698, "2Ob215/10x"⟩]
  | .einseitigeWertsicherung => [⟨117365, "5Ob266/02g"⟩, ⟨121395, "2Ob142/06f"⟩, ⟨115215, "4Ob28/01y"⟩, ⟨132652, "6Ob226/18f"⟩]
  | .lagezuschlagUnzulaessig => [⟨112326, "5Ob187/99g"⟩, ⟨83814, "5Ob149/95"⟩, ⟨112180, "5Ob172/99a"⟩]
  | .lagezuschlagUeberGrenze => [⟨112326, "5Ob187/99g"⟩, ⟨83814, "5Ob149/95"⟩, ⟨112180, "5Ob172/99a"⟩]
  | .hauptmietzinsUeberHoechstzins => [⟨112326, "5Ob187/99g"⟩, ⟨83814, "5Ob149/95"⟩, ⟨112180, "5Ob172/99a"⟩]
  | .befristungsabschlagNichtBeachtet => [⟨112326, "5Ob187/99g"⟩, ⟨83814, "5Ob149/95"⟩, ⟨112180, "5Ob172/99a"⟩]
  | .abloeseVerboten => [⟨69778, "4Ob567/87"⟩, ⟨67488, "6Ob502/85"⟩]
  | _ => []

/-- Die Rechtsfolge des Mangels. -/
def rechtsfolge : Mangel → Rechtsfolge
  | .fehltMietobjekt => .angabeFehlt
  | .fehltMietzins => .angabeFehlt
  | .fehltDauer => .angabeFehlt
  | .befristungNichtSchriftlich => .giltAlsUnbefristet
  | .befristungZuKurz => .giltAlsUnbefristet
  | .mieterKuendigungsrechtEingeschraenkt => .klauselUnwirksam
  | .vermieterKuendigungUnzulaessig => .klauselUnwirksam
  | .kautionNichtFruchtbringend => .veranlagungGeschuldet
  | .thermeUeberwaelzung => .rueckforderbar
  | .betriebskostenAusserhalbKatalog => .rueckforderbar
  | .vertragserrichtungskosten => .rueckforderbar
  | .zinsminderungsverzicht => .klauselUnwirksam
  | .ausmalpflichtNichtig => .klauselUnwirksam
  | .einseitigeWertsicherung => .nichtVerbindlich
  | .klauselIntransparent => .klauselUnwirksam
  | .fehltRichtwert => .angabeFehlt
  | .pruefungNichtMoeglich => .angabeFehlt
  | .lagezuschlagUnzulaessig => .teilunwirksamUeberschuss
  | .lagezuschlagUeberGrenze => .teilunwirksamUeberschuss
  | .hauptmietzinsUeberHoechstzins => .teilunwirksamUeberschuss
  | .befristungsabschlagNichtBeachtet => .teilunwirksamUeberschuss
  | .wertsicherungWeichtAb => .aufGesetzlichesModellBegrenzt
  | .abloeseVerboten => .rueckforderbar

/-- Die Klauselart, an der der Mangel hängt. -/
def klauselart : Mangel → Klauselart
  | .fehltMietobjekt => .mietobjekt
  | .fehltMietzins => .mietzins
  | .fehltDauer => .dauer
  | .befristungNichtSchriftlich => .dauer
  | .befristungZuKurz => .dauer
  | .mieterKuendigungsrechtEingeschraenkt => .dauer
  | .vermieterKuendigungUnzulaessig => .kuendigung
  | .kautionNichtFruchtbringend => .kaution
  | .thermeUeberwaelzung => .erhaltung
  | .betriebskostenAusserhalbKatalog => .betriebskosten
  | .vertragserrichtungskosten => .vertragserrichtung
  | .zinsminderungsverzicht => .zinsminderung
  | .ausmalpflichtNichtig => .ausmalen
  | .einseitigeWertsicherung => .wertsicherung
  | .klauselIntransparent => .transparenz
  | .fehltRichtwert => .mietzins
  | .pruefungNichtMoeglich => .mietzins
  | .lagezuschlagUnzulaessig => .mietzins
  | .lagezuschlagUeberGrenze => .mietzins
  | .hauptmietzinsUeberHoechstzins => .mietzins
  | .befristungsabschlagNichtBeachtet => .mietzins
  | .wertsicherungWeichtAb => .wertsicherung
  | .abloeseVerboten => .abloese

/-- Welche Art von Frist es ist. -/
inductive Fristart
  /-- Die Unwirksamkeit ist binnen der Frist geltend zu machen (§ 16 Abs 8 Satz 2 MRG). -/
  | geltendmachung
  /-- Verjährung des Rückforderungsanspruchs. -/
  | verjaehrung
  /-- Beschränkung des Rückforderungszeitraums (§ 4 Abs 3 MieWeG). -/
  | rueckwirkung
  deriving DecidableEq, Repr

/-- Eine Frist, die das Gesetz an den Mangel knüpft. -/
structure Frist where
  art : Fristart
  stelle : String
  jahre : Nat
  beginn : String
  /-- Das Fristende, wo es sich aus den Angaben berechnen lässt (§ 902 Abs 2 ABGB, Modul
      `ABGB.VerjaehrungHemmung`, hier ohne Hemmung). -/
  ende : Option Datum := none
  deriving DecidableEq, Repr

/-- Ende einer Frist von `jahre` Jahren ab `beginn` ohne Hemmung. -/
def fristEnde (jahre : Nat) (beginn : Datum) : Datum :=
  Datum.ofTag (ABGB.VerjaehrungHemmung.hemmungsEnde jahre beginn [])

/-- § 902 Abs 2 ABGB: Ohne Hemmung ist das Ende nur die Frist ab Beginn. -/
theorem fristEnde_ohne_hemmung (jahre : Nat) (beginn : Datum) :
    ABGB.VerjaehrungHemmung.hemmungsEnde jahre beginn [] = ABGB.Verjaehrung.endeNach jahre beginn := by
  rfl

/-- Zehn Jahre nach § 27 Abs 3 Satz 3 MRG. -/
def zehnJahre (v : Vertrag) (stelle : String) : Frist :=
  { art := .verjaehrung, stelle := stelle, jahre := MRG.Abloese.verjaehrungJahre true
    beginn := "ab der jeweiligen Zahlung"
    ende := some (fristEnde (MRG.Abloese.verjaehrungJahre true) v.abschluss) }

/-- Fristen bei Überschreitung des Höchstzinses (§ 16 Abs 8 MRG). Die Präklusivfrist beginnt mit dem Abschluss
    der Zinsvereinbarung (OGH RS0112326), nicht mit der ersten Zahlung. Bei vereinbarter Befristung endet sie
    frühestens sechs Monate nach Auflösung oder Umwandlung (§ 16 Abs 8 Satz 3 MRG); das gilt auch, wenn die
    Befristung nicht durchsetzbar ist (RS0134476), und dann genügt die Erklärung der Vermieterin, das
    Mietverhältnis sei unbefristet (RS0134477). Dass dann auch die zehnjährige Verjährung gilt („in diesem
    Fall“), ist eine Lesart des Prüfers: die Entscheidung 5Ob211/22y behandelt die Präklusivfrist. -/
def zinsFristen (v : Vertrag) : List Frist :=
  let befr := befristungVereinbart v
  [{ art := .geltendmachung, stelle := "§ 16 Abs 8 Satz 2 und 3 MRG", jahre := 3
     beginn :=
       if befristungWirksam v then
         "ab Abschluss der Zinsvereinbarung (RS0112326); bei wirksamer Befristung endet die Frist frühestens sechs Monate nach Auflösung oder Umwandlung in einen unbefristeten Vertrag"
       else if befr then
         "ab Abschluss der Zinsvereinbarung (RS0112326); die Befristung wirkt nicht, die Frist endet dennoch frühestens sechs Monate nach Auflösung oder nach der Erklärung der Vermieterin, der Vertrag sei unbefristet (RS0134476, RS0134477), jedenfalls frühestens drei Jahre nach der Zinsvereinbarung"
       else "ab Abschluss der Zinsvereinbarung (RS0112326)"
     ende := if befr then none else some (fristEnde 3 v.abschluss) },
   { art := .verjaehrung
     stelle :=
       if befr && !befristungWirksam v
       then "§ 16 Abs 8 Satz 3 MRG, § 27 Abs 3 MRG (zehn Jahre bei nicht durchsetzbarer Befristung: Lesart, Entscheidung nur zur Präklusivfrist)"
       else "§ 16 Abs 8 Satz 3 MRG, § 27 Abs 3 MRG"
     jahre := MRG.Mietzins.verjaehrungJahre befr
     beginn := "ab der jeweiligen Zahlung des Mehrbetrags (RS0034454)"
     ende := some (fristEnde (MRG.Mietzins.verjaehrungJahre befr) v.abschluss) }]

/-- § 4 Abs 3 MieWeG: Rückforderung unwirksamer Wertsicherung bei Verträgen vor dem 1. 1. 2026. -/
def wertsicherungFristen (v : Vertrag) : List Frist :=
  if ab2026 v.abschluss then []
  else
    [{ art := .rueckwirkung, stelle := "§ 4 Abs 3 MieWeG", jahre := 5
       beginn := "nur Zahlungen der letzten fünf Jahre vor Vertragsende oder vor Kenntnis der Unwirksamkeit; gilt nicht, wenn die Klausel im Sinn der Klausel-Richtlinie 93/13/EWG missbräuchlich ist (§ 4 Abs 3 letzter Satz MieWeG; bei einer einseitigen Klausel im Verbrauchergeschäft liegt das nahe, entschieden ist es nicht; Issue #108, teilweise)" },
     { art := .verjaehrung, stelle := "§ 4 Abs 3 Satz 3 MieWeG", jahre := 3
       beginn := "ab Kenntnis der Unwirksamkeit und des Rückforderungsanspruchs, längstens dreißig Jahre ab Zahlung" }]

/-- Die Fristen des Mangels. Der Beginn ist der Abschluss, wo das Gesetz keinen anderen nennt und die
    Leistung bei Abschluss anfällt (Annahme des Modells; die Verjährung läuft ab der jeweiligen Leistung). -/
def fristen (v : Vertrag) : Mangel → List Frist
  | .lagezuschlagUnzulaessig => zinsFristen v
  | .lagezuschlagUeberGrenze => zinsFristen v
  | .hauptmietzinsUeberHoechstzins => zinsFristen v
  | .befristungsabschlagNichtBeachtet => zinsFristen v
  | .thermeUeberwaelzung =>
      if istVoll v
      then [zehnJahre v "§ 27 Abs 3 Satz 3 MRG für Leistungen nach Abs 1 (Z 1: RS0069983; zehn Jahre nach dem Wortlaut von Satz 3, Issue #109)"]
      else []
  | .vertragserrichtungskosten =>
      [zehnJahre v "§ 27 Abs 3 Satz 3 MRG für Leistungen nach Abs 1 (Z 1: RS0112440; zehn Jahre nach dem Wortlaut von Satz 3, Issue #109)"]
  | .abloeseVerboten => [zehnJahre v "§ 27 Abs 3 Satz 3 MRG (Leistungen nach Abs 1)"]
  | .betriebskostenAusserhalbKatalog =>
      [{ art := .verjaehrung, stelle := "§ 27 Abs 3 Satz 3 MRG (§§ 15 bis 26; für Betriebskosten RS0034990)"
         jahre := MRG.Abloese.verjaehrungJahre false, beginn := "ab der jeweiligen Zahlung"
         ende := some (fristEnde (MRG.Abloese.verjaehrungJahre false) v.abschluss) }]
  | .einseitigeWertsicherung => wertsicherungFristen v
  | .wertsicherungWeichtAb => wertsicherungFristen v
  | _ => []

/-- Rechtssätze, die nur in bestimmten Lagen einschlägig sind: Therme im Teilanwendungsbereich
    (RS0134743), nicht durchsetzbare Befristung beim Zins (RS0134476, RS0134477). -/
def zusatzRechtssaetze (v : Vertrag) (m : Mangel) : List Rechtssatz :=
  match m with
  | .thermeUeberwaelzung => if istVoll v then [] else [⟨134743, "9Ob4/23p"⟩]
  | .lagezuschlagUnzulaessig | .lagezuschlagUeberGrenze | .hauptmietzinsUeberHoechstzins
  | .befristungsabschlagNichtBeachtet =>
      if befristungVereinbart v && !befristungWirksam v then [⟨134476, "5Ob211/22y"⟩, ⟨134477, "5Ob211/22y"⟩]
      else []
  | _ => []

/-- Ein Befund der Gesamtprüfung. -/
structure Befund where
  mangel : Mangel
  klausel : Klauselart
  nummer : Option Nat
  norm : Norm
  rechtsfolgeNorm : Option Norm
  rechtssaetze : List Rechtssatz
  rechtsfolge : Rechtsfolge
  fristen : List Frist
  deriving DecidableEq, Repr

/-- Die Klauselnummer des Formulars für die Klauselart. -/
def Vertrag.nummerVon (v : Vertrag) (k : Klauselart) : Option Nat :=
  (v.nummern.find? fun p => p.1 == k).map (·.2)

/-- Der Befund zu einem Mangel (die Zuordnung ist total: `mkBefund` ist für jeden Mangel definiert). -/
def mkBefund (v : Vertrag) (m : Mangel) : Befund :=
  { mangel := m
    klausel := klauselart m
    nummer := v.nummerVon (klauselart m)
    norm := norm v.abschluss m
    rechtsfolgeNorm :=
      if m = .thermeUeberwaelzung && !istVoll v then none else rechtsfolgeNorm v.abschluss m
    rechtssaetze := rechtssaetze m ++ zusatzRechtssaetze v m
    rechtsfolge := if m = .thermeUeberwaelzung && !istVoll v then .klauselUnwirksam else rechtsfolge m
    fristen := fristen v m }

/-- Die Befunde der Gesamtprüfung. -/
def befunde (v : Vertrag) : List Befund := (maengel v).map (mkBefund v)

/-! ## Hilfssätze zur Monotonie -/

theorem sub_app {α : Type} {a a' b b' : List α} (h1 : ∀ x ∈ a, x ∈ a') (h2 : ∀ x ∈ b, x ∈ b') :
    ∀ x ∈ a ++ b, x ∈ a' ++ b' := by
  intro x hx
  rcases List.mem_append.mp hx with h | h
  · exact List.mem_append_left _ (h1 x h)
  · exact List.mem_append_right _ (h2 x h)

section P2
open MRG.Mietvertrag

theorem wenn_sub {b b' : Bool} {m : MRG.Mietvertrag.Mangel} (h : b' = true → b = true) :
    ∀ x ∈ wenn b' m, x ∈ wenn b m := by
  intro x hx
  unfold wenn at hx ⊢
  by_cases hb' : b' = true
  · simp [hb', h hb'] at hx ⊢; exact hx
  · simp [hb'] at hx

/-- Weniger Mängel in der Prüfung 2 -/
def P2Sub (w' w : Wohnungsmietvertrag) : Prop := ∀ m ∈ pruefe w', m ∈ pruefe w

theorem p2_kuend (w : Wohnungsmietvertrag) : P2Sub { w with vermieterKuendigungUnbeschraenkt := false } w := by
  unfold P2Sub pruefe vollstaendigkeitsMaengel klauselMaengel
  repeat (first | exact fun _ h => h | apply sub_app | (apply wenn_sub; simp_all))

theorem p2_therme (w : Wohnungsmietvertrag) : P2Sub { w with thermeErhaltungAufMieter := false } w := by
  unfold P2Sub pruefe vollstaendigkeitsMaengel klauselMaengel
  repeat (first | exact fun _ h => h | apply sub_app | (apply wenn_sub; simp_all))

theorem p2_bk (w : Wohnungsmietvertrag) : P2Sub { w with fremdeBetriebskostenUeberwaelzt := false } w := by
  unfold P2Sub pruefe vollstaendigkeitsMaengel klauselMaengel
  repeat (first | exact fun _ h => h | apply sub_app | (apply wenn_sub; simp_all))

theorem p2_err (w : Wohnungsmietvertrag) : P2Sub { w with vertragserrichtungskostenAufMieter := false } w := by
  unfold P2Sub pruefe vollstaendigkeitsMaengel klauselMaengel
  repeat (first | exact fun _ h => h | apply sub_app | (apply wenn_sub; simp_all))

theorem p2_zm (w : Wohnungsmietvertrag) : P2Sub { w with verzichtAufZinsminderung := false } w := by
  unfold P2Sub pruefe vollstaendigkeitsMaengel klauselMaengel
  repeat (first | exact fun _ h => h | apply sub_app | (apply wenn_sub; simp_all))

theorem p2_ausmal (w : Wohnungsmietvertrag) : P2Sub { w with pauschaleAusmalpflicht := false } w := by
  unfold P2Sub pruefe vollstaendigkeitsMaengel klauselMaengel
  repeat (first | exact fun _ h => h | apply sub_app | (apply wenn_sub; simp_all))

theorem p2_intr (w : Wohnungsmietvertrag) : P2Sub { w with intransparenteKlausel := false } w := by
  unfold P2Sub pruefe vollstaendigkeitsMaengel klauselMaengel
  repeat (first | exact fun _ h => h | apply sub_app | (apply wenn_sub; simp_all))

theorem p2_ws (w : Wohnungsmietvertrag) : P2Sub { w with wertsicherung := .zweiseitig } w := by
  unfold P2Sub pruefe vollstaendigkeitsMaengel klauselMaengel
  repeat (first | exact fun _ h => h | apply sub_app | (apply wenn_sub; simp_all))

theorem p2_obj (w : Wohnungsmietvertrag) (s : String) : P2Sub { w with mietobjekt := some s } w := by
  unfold P2Sub pruefe vollstaendigkeitsMaengel klauselMaengel
  repeat (first | exact fun _ h => h | apply sub_app | (apply wenn_sub; simp_all))

theorem p2_dauer (w : Wohnungsmietvertrag) : P2Sub { w with dauer := some .unbefristet } w := by
  unfold P2Sub pruefe vollstaendigkeitsMaengel klauselMaengel
  repeat (first | exact fun _ h => h | apply sub_app | (apply wenn_sub; simp_all) | (intro x hx; simp at hx))

theorem p2_kaution (w : Wohnungsmietvertrag) (k' : Option Kautionsregelung)
    (h : ∀ k, k' = some k → k.fruchtbringendMitZinsen = true) : P2Sub { w with kaution := k' } w := by
  unfold P2Sub pruefe vollstaendigkeitsMaengel klauselMaengel
  repeat (first | exact fun _ h => h | apply sub_app | (apply wenn_sub; simp_all) |
    (intro x hx
     cases hk : k' with
     | none => simp [hk] at hx
     | some k => have := h k hk; simp [hk, this, wenn] at hx))
end P2

section P9
open Pruefungen.Mietzins

/-- Weniger Mängel in der Prüfung 9 -/
def P9Sub (k' k : Klausel) : Prop := ∀ m ∈ pruefe k', m ∈ pruefe k

theorem p9_ws (k : Klausel) : P9Sub { k with wertsicherung := .gesetzlichesModell } k := by
  unfold P9Sub pruefe klauselMaengel
  apply sub_app (fun _ h => h)
  apply sub_app (fun _ h => h)
  intro x hx
  simp [wertsicherungsMaengel] at hx

theorem hoechst_befristet (k : Klausel) (b : Nat) (hb : hoechst k false = some b) :
    ∃ a, hoechst k true = some a ∧ a ≤ b := by
  unfold hoechst at hb ⊢
  cases hk : MRG.Mietzins.kategorie k.ausstattung with
  | none => simp [hk] at hb
  | some kat =>
    cases kat
    case d =>
      simp [hk] at hb ⊢
      rw [← hb]; exact MRG.Mietzins.befristeter_hoechstzins_nie_hoeher _ _ _ _ _ _
    all_goals
      cases hr : k.richtwertCent <;> simp [hk, hr] at hb ⊢ <;>
        (rw [← hb]; exact MRG.Mietzins.befristeter_hoechstzins_nie_hoeher _ _ _ _ _ _)

theorem zins_unbefristet_sub (m hb hu : Nat) (b : Bool) (h : hb ≤ hu) :
    ∀ x ∈ zinsMangel m hu hu false, x ∈ zinsMangel m hb hu b := by
  intro x hx
  unfold zinsMangel at hx ⊢
  by_cases h1 : m ≤ hu
  · simp [h1] at hx
  · by_cases h2 : m ≤ hb
    · omega
    · simp [h1, h2] at hx ⊢
      cases b <;> simp_all

theorem p9_befr_hoehen (k : Klausel) :
    ∀ x ∈ hoehenMaengel { k with befristet := false }, x ∈ hoehenMaengel k := by
  intro x hx
  have e1 : hoeheWirdGeprueft { k with befristet := false } = hoeheWirdGeprueft k := rfl
  have e2 : ∀ b, hoechst { k with befristet := false } b = hoechst k b := fun _ => rfl
  have e3 : lagezuschlagMaengel { k with befristet := false } = lagezuschlagMaengel k := rfl
  unfold hoehenMaengel at hx ⊢
  simp only [e1, e2, e3] at hx
  cases hw : hoeheWirdGeprueft k <;> simp only [hw] at hx ⊢
  · simp at hx
  cases hm : k.mietzinsCent <;> simp only [hm] at hx ⊢
  · simp at hx
  cases hu : hoechst k false <;> simp only [hu] at hx ⊢
  · simp at hx
  rename_i u
  cases hbf : k.befristet
  · simp only [hu]; exact hx
  · obtain ⟨a, ha, hle⟩ := hoechst_befristet k u hu
    simp only [ha]
    simp only [List.mem_append] at hx ⊢
    rcases hx with h | h
    · exact Or.inl h
    · exact Or.inr (zins_unbefristet_sub _ _ _ _ hle _ h)

theorem p9_befr (k : Klausel) : P9Sub { k with befristet := false } k := by
  unfold P9Sub pruefe klauselMaengel
  apply sub_app (fun _ h => h)
  apply sub_app (p9_befr_hoehen k) (fun _ h => h)
end P9

theorem maengelP2_sub (v v' : Vertrag) (hb : bereich v' = bereich v)
    (hw : v'.objekt.wohnung = v.objekt.wohnung)
    (h : ∀ b, P2Sub (p2Von v' b) (p2Von v b)) : ∀ m ∈ maengelP2 v', m ∈ maengelP2 v := by
  intro m hm
  unfold maengelP2 zuP2 at hm ⊢
  simp only [hb, hw] at hm
  by_cases hwv : v.objekt.wohnung = true
  · simp only [hwv, ↓reduceIte] at hm ⊢
    cases hf : MRG.Anwendungsbereich.fuerMietvertragPruefung (bereich v) with
    | none => simp [hf] at hm
    | some b =>
      simp only [hf, Option.map] at hm ⊢
      simp only [List.mem_map, List.mem_filter] at hm ⊢
      obtain ⟨a, ⟨ha, hne⟩, rfl⟩ := hm
      exact ⟨a, ⟨h b a ha, hne⟩, rfl⟩
  · simp [hwv] at hm

theorem maengelP9_sub (v v' : Vertrag) (hw : v'.objekt.wohnung = v.objekt.wohnung)
    (h : P9Sub (zuP9 v') (zuP9 v)) : ∀ m ∈ maengelP9 v', m ∈ maengelP9 v := by
  intro m hm
  unfold maengelP9 at hm ⊢
  rw [hw] at hm
  by_cases hwv : v.objekt.wohnung = true
  · simp only [hwv, ↓reduceIte] at hm ⊢
    simp only [List.mem_map] at hm ⊢
    obtain ⟨a, ha, rfl⟩ := hm
    exact ⟨a, h a ha, rfl⟩
  · simp [hwv] at hm

/-- Zulässige Ersatzklausel (oder Streichung) für eine Klauselart. -/
def ersetze (k : Klauselart) (v : Vertrag) : Vertrag :=
  match k with
  | .mietobjekt => { v with mietobjekt := some (v.mietobjekt.getD "Mietgegenstand") }
  | .mietzins => v
  | .dauer => { v with dauer := some .unbefristet }
  | .kuendigung => { v with vermieterKuendigtOhneGrund := false }
  | .kaution => { v with kaution := v.kaution.map fun k => { k with veranlagung := .fruchtbringendMitZinsen } }
  | .erhaltung => { v with thermeAufMieter := false }
  | .betriebskosten => { v with betriebskosten := v.betriebskosten.filter Kostenposten.imKatalog }
  | .abloese => { v with abloesen := [] }
  | .vertragserrichtung => { v with vertragserrichtungCent := 0 }
  | .zinsminderung => { v with verzichtZinsminderung := false }
  | .ausmalen => { v with ausmalen := .uebermaessigeAbnutzung }
  | .wertsicherung => { v with wertsicherung := .gesetzlichesModell }
  | .transparenz => { v with wertungen := { v.wertungen with intransparent := .nein } }

theorem any_filter_imKatalog (l : List Kostenposten) :
    (l.filter Kostenposten.imKatalog).any (fun p => !p.imKatalog) = false := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    by_cases h : a.imKatalog = true
    · simp [h, ih]
    · simp [h, ih]

theorem ersetze_bereich (k : Klauselart) (v : Vertrag) : bereich (ersetze k v) = bereich v := by
  cases k <;> rfl

theorem ersetze_wohnung (k : Klauselart) (v : Vertrag) :
    (ersetze k v).objekt.wohnung = v.objekt.wohnung := by
  cases k <;> rfl

theorem ersetze_p2 (k : Klauselart) (v : Vertrag) (b : MRG.Mietvertrag.Anwendungsbereich) :
    P2Sub (p2Von (ersetze k v) b) (p2Von v b) := by
  cases k with
  | mietobjekt =>
    exact p2_obj (p2Von v b) (v.mietobjekt.getD "Mietgegenstand")
  | mietzins => exact fun _ h => h
  | dauer => exact p2_dauer (p2Von v b)
  | kuendigung => exact p2_kuend (p2Von v b)
  | kaution =>
    exact p2_kaution (p2Von v b) (p2Von (ersetze .kaution v) b).kaution (by
      intro k hk
      simp [p2Von, Vertrag.kautionP2, ersetze] at hk
      obtain ⟨a, _, rfl⟩ := hk
      simp)
  | erhaltung => exact p2_therme (p2Von v b)
  | betriebskosten =>
    have e : p2Von (ersetze .betriebskosten v) b =
        { p2Von v b with fremdeBetriebskostenUeberwaelzt := false } := by
      simp only [p2Von, ersetze, any_filter_imKatalog]; rfl
    rw [e]; exact p2_bk _
  | abloese => exact fun _ h => h
  | vertragserrichtung => exact p2_err (p2Von v b)
  | zinsminderung => exact p2_zm (p2Von v b)
  | ausmalen =>
    have e : p2Von (ersetze .ausmalen v) b = { p2Von v b with pauschaleAusmalpflicht := false } := by
      rfl
    rw [e]; exact p2_ausmal _
  | wertsicherung =>
    have e : p2Von (ersetze .wertsicherung v) b = { p2Von v b with wertsicherung := .zweiseitig } := by
      simp only [p2Von, ersetze, Vertrag.wertsicherungP2]; rfl
    rw [e]; exact p2_ws _
  | transparenz =>
    have e : p2Von (ersetze .transparenz v) b = { p2Von v b with intransparenteKlausel := false } := by
      rfl
    rw [e]; exact p2_intr _

theorem ersetze_p9 (k : Klauselart) (v : Vertrag) : P9Sub (zuP9 (ersetze k v)) (zuP9 v) := by
  cases k with
  | dauer =>
    have e : zuP9 (ersetze .dauer v) = { zuP9 v with befristet := false } := rfl
    rw [e]; exact p9_befr _
  | wertsicherung =>
    have e : zuP9 (ersetze .wertsicherung v) = { zuP9 v with wertsicherung := .gesetzlichesModell } := rfl
    rw [e]; exact p9_ws _
  | _ => exact fun _ h => h

theorem ersetze_eigene (k : Klauselart) (v : Vertrag) :
    ∀ m ∈ eigeneMaengel (ersetze k v), m ∈ eigeneMaengel v := by
  cases k with
  | dauer =>
    unfold eigeneMaengel
    apply sub_app _ (fun _ h => h)
    intro x hx
    exact absurd hx (by simp [ersetze, befristungZuKurzMangel])
  | abloese =>
    unfold eigeneMaengel
    apply sub_app (fun _ h => h)
    intro x hx
    exact absurd hx (by simp [ersetze, abloeseMangel])
  | _ => exact fun _ h => h

/-- **Monotonie:** Ersetzt man eine Klausel durch die Ersatzklausel von `ersetze` (die zulässige Fassung, bei
    der Dauer die unbefristete, bei Ablöse die Streichung), so kommt in der Gesamtprüfung kein Mangel dazu, der
    vorher nicht schon da war. Für `.mietzins` ist `ersetze` die Identität (es gibt keine zulässige
    Ersatzzahl); dort ist die Aussage leer. Sie sagt nichts über die Zahlen in den Befunden (Höchstzins,
    Mehrbetrag), nur über die Menge der Mängel. -/
theorem ersetze_monoton (k : Klauselart) (v : Vertrag) :
    ∀ m ∈ maengel (ersetze k v), m ∈ maengel v := by
  intro m hm
  rw [mem_maengel] at hm ⊢
  rcases hm with h | h | h
  · exact Or.inl (maengelP2_sub v (ersetze k v) (ersetze_bereich k v) (ersetze_wohnung k v)
      (fun b => ersetze_p2 k v b) m h)
  · exact Or.inr (Or.inl (maengelP9_sub v (ersetze k v) (ersetze_wohnung k v) (ersetze_p9 k v) m h))
  · exact Or.inr (Or.inr (ersetze_eigene k v m h))

theorem mem_wenn' {b : Bool} {m m' : MRG.Mietvertrag.Mangel} :
    m ∈ MRG.Mietvertrag.wenn b m' ↔ b = true ∧ m = m' := by
  unfold MRG.Mietvertrag.wenn; split <;> simp_all

/-- **Totalität der Zuordnung, schwache Fassung:** Die Dokumentnummer jeder Norm (für jeden Mangel und jeden
    Abschlusstag) liegt im Bereich der NOR-Nummern der hier zitierten Gesetze (12 000 000 bis 40 999 999).
    Das beweist nicht, dass die Nummer im RIS die genannte Norm bezeichnet; das ist von Hand und mit
    `tools/ris.py` gegen das RIS geprüft. Dass jeder Mangel überhaupt eine Norm hat, folgt schon daraus, dass
    `norm` eine Funktion auf allen Mängeln ist. -/
theorem norm_total (d : Datum) (m : Mangel) : 12000000 ≤ (norm d m).nor ∧ (norm d m).nor < 41000000 := by
  cases m <;> simp only [norm, nor29] <;> (try split) <;> omega

theorem befunde_mangel (v : Vertrag) : (befunde v).map (·.mangel) = maengel v := by
  simp [befunde, List.map_map, Function.comp_def, mkBefund]

/-- **Abwärtsverträglichkeit mit Prüfung 2:** Jeder Mangel, den Prüfung 2 für die abgeleitete Eingabe
    (`zuP2 v = some w`) findet, kommt auch in der Gesamtprüfung vor (als der zugeordnete Mangel, `ausP2`; die
    Mindestdauer der Befristung ausgenommen, siehe `abwaerts_p2_zu_kurz`, denn die Gesamtprüfung rechnet sie
    selbst, `befristungZuKurzMangel`). -/
theorem abwaerts_p2 (v : Vertrag) (w : MRG.Mietvertrag.Wohnungsmietvertrag) (h : zuP2 v = some w)
    (a : MRG.Mietvertrag.Mangel) (ha : a ∈ MRG.Mietvertrag.pruefe w) (hk : a ≠ .befristungZuKurz) :
    ausP2 a ∈ maengel v := by
  rw [mem_maengel]; left
  unfold maengelP2; rw [h]
  simp only [List.mem_map, List.mem_filter]
  exact ⟨a, ⟨ha, by simpa using hk⟩, rfl⟩

theorem mrgSchutz_iff (v : Vertrag) (b : MRG.Mietvertrag.Anwendungsbereich)
    (hf : MRG.Anwendungsbereich.fuerMietvertragPruefung (bereich v) = some b) :
    b.hatMrgSchutz = mrgSchutz v := by
  unfold mrgSchutz
  cases hb : bereich v <;> rw [hb] at hf <;>
    simp [MRG.Anwendungsbereich.fuerMietvertragPruefung] at hf <;>
    (subst hf; simp [MRG.Anwendungsbereich.gilt, MRG.Mietvertrag.Anwendungsbereich.hatMrgSchutz])

/-- **Abwärtsverträglichkeit, Befristung:** Auch die Mindestdauer ist dieselbe wie in Prüfung 2
    (`mindestMonate_wie_pruefung2`). -/
theorem abwaerts_p2_zu_kurz (v : Vertrag) (w : MRG.Mietvertrag.Wohnungsmietvertrag) (h : zuP2 v = some w)
    (ha : MRG.Mietvertrag.Mangel.befristungZuKurz ∈ MRG.Mietvertrag.pruefe w) :
    Mangel.befristungZuKurz ∈ maengel v := by
  rw [mem_maengel]; right; right
  unfold zuP2 at h
  by_cases hw : v.objekt.wohnung = true
  · simp only [hw, ↓reduceIte] at h
    cases hf : MRG.Anwendungsbereich.fuerMietvertragPruefung (bereich v) with
    | none => simp [hf] at h
    | some b =>
      simp only [hf, Option.map, Option.some.injEq] at h
      subst h
      have hs := mrgSchutz_iff v b hf
      simp only [MRG.Mietvertrag.pruefe, MRG.Mietvertrag.vollstaendigkeitsMaengel,
        MRG.Mietvertrag.klauselMaengel, List.mem_append, mem_wenn', p2Von] at ha
      unfold eigeneMaengel befristungZuKurzMangel
      cases hd : v.dauer with
      | none => cases hk : v.kautionP2 <;> simp [hd, hk, mem_wenn'] at ha
      | some d =>
        cases d with
        | unbefristet => cases hk : v.kautionP2 <;> simp [hd, hk, mem_wenn'] at ha
        | befristet monate sch verz fr =>
          cases hk : v.kautionP2 <;> simp [hd, hk, mem_wenn'] at ha <;>
            simp [mindestMonate_wie_pruefung2, hw, ← hs, ha] <;>
            exact Or.inl (of_decide_eq_true ha.2)
  · simp [hw] at h

/-- **Abwärtsverträglichkeit mit Prüfung 9:** Ist der Mietgegenstand eine Wohnung (`hw`; nur dann leitet
    diese Prüfung eine Klausel ab), so kommt jeder Mangel der Mietzinsprüfung für die abgeleitete Klausel in
    der Gesamtprüfung vor (als der zugeordnete Mangel, `ausP9`). -/
theorem abwaerts_p9 (v : Vertrag) (hw : v.objekt.wohnung = true)
    (a : Pruefungen.Mietzins.Mangel) (ha : a ∈ Pruefungen.Mietzins.pruefe (zuP9 v)) :
    ausP9 a ∈ maengel v := by
  rw [mem_maengel]; right; left
  unfold maengelP9
  simp only [hw, ↓reduceIte, List.mem_map]
  exact ⟨a, ha, rfl⟩

/-- **Stichtag 1. Jänner 2026:** Ein Unternehmer-Vermieter, ein Wohnungsvertrag im MRG-Schutz und eine
    Befristung von mindestens drei, aber weniger als fünf Jahren (36 bis 59 Monate): Die Befristung ist
    genau dann zu kurz, wenn der Vertrag am oder nach dem 1. Jänner 2026 geschlossen wurde. -/
theorem stichtag_befristung (v : Vertrag) (monate : Nat) (s : Bool) (verz fr : Nat)
    (hd : v.dauer = some (.befristet monate s verz fr)) (hw : v.objekt.wohnung = true)
    (hm : mrgSchutz v = true) (hu : v.vermieterUnternehmer = true) (h1 : 36 ≤ monate) (h2 : monate < 60) :
    Mangel.befristungZuKurz ∈ maengel v ↔ ab2026 v.abschluss = true := by
  rw [mem_maengel]
  constructor
  · rintro (h | h | h)
    · unfold maengelP2 at h
      cases hz : zuP2 v with
      | none => simp [hz] at h
      | some w =>
        simp only [hz, List.mem_map, List.mem_filter] at h
        obtain ⟨a, ⟨_, ha⟩, he⟩ := h
        cases a <;> simp [ausP2] at he ha
    · unfold maengelP9 at h
      simp only [hw, ↓reduceIte, List.mem_map] at h
      obtain ⟨a, _, he⟩ := h
      cases a <;> simp [ausP9] at he
    · unfold eigeneMaengel befristungZuKurzMangel abloeseMangel at h
      simp only [hd, hm, hw, hu, Bool.true_and, List.mem_append] at h
      by_cases hc : ab2026 v.abschluss = true
      · exact hc
      · exfalso
        have hc' : ab2026 v.abschluss = false := by simpa using hc
        simp [mindestMonate, hc'] at h
        omega
  · intro h
    refine Or.inr (Or.inr ?_)
    unfold eigeneMaengel befristungZuKurzMangel
    simp [hd, hm, hw, hu, mindestMonate, h, MRG.Mietvertrag.mindestbefristungMonate, h2]

open KSchG.Klauseln in
/-- **Anbindung an `KSchG.Klauseln`:** Eine Entgeltänderungsklausel (hier die Wertsicherung) ohne Senkung
    ist im Verbrauchergeschäft nach § 6 Abs 1 Z 5 KSchG nicht verbindlich; eine mit Senkung nicht
    (Voraussetzung wie in `KSchG.Klauseln`: umschrieben, vom Willen des Unternehmers unabhängig). -/
theorem kschg_wertsicherung :
    befund (.entgeltaenderung false true true) { verbrauchergeschaeft := true, agbOderFormblatt := true } =
      .unverbindlichAbs1 ∧
    befund (.entgeltaenderung true true true) { verbrauchergeschaeft := true, agbOderFormblatt := true } =
      .keinTatbestandKSchG6 := by
  decide

/-! ## Hinweise -/

/-- Ein Hinweis, der keinen Mangel darstellt, aber zeigt, was die Prüfung nicht prüft. -/
inductive Hinweis
  /-- Der Mietgegenstand ist keine Wohnung: Die Prüfung betrifft Wohnungsmietverträge. -/
  | keineWohnung
  /-- Das Modell kennt den Anwendungsbereich nicht (gemeinnützige Bauvereinigung, Wirtschaftspark). -/
  | anwendungsbereichOffen
  | mietzinsgrenzeGiltNicht
  | mietzinsgrenzeUnbekannt
  | angemessenerBetragNichtGeprueft
  | abschlagWegfallNichtAusgewiesen
  /-- Befristeter Vertrag aus der Zeit vor 2026: Für spätere Verlängerungen und Erneuerungen gilt die neue Fassung. -/
  | erneuerungNichtGeprueft
  /-- Der Vertrag hat eine starre Ausmalpflicht im Formblatt, und der Prüfer hat ihre Gröblichkeit (§ 879 Abs 3 ABGB)
      nicht entschieden (`Wertung.offen`): Die Klausel ist weder als nichtig gemeldet noch als zulässig geprüft. -/
  | ausmalenGroeblichOffen
  /-- Der Vertrag ist ein Verbrauchermietvertrag im Formblatt, und der Prüfer hat die Transparenz der Klauseln
      (§ 6 Abs 3 KSchG) nicht entschieden (`Wertung.offen`): Es ist weder ein Transparenzmangel gemeldet noch die
      Verständlichkeit der Klauseln als zulässig geprüft. -/
  | transparenzOffen
  /-- Eine vereinbarte Ablöse nach § 27 Abs 1 Z 3 oder Z 5 MRG enthält eine nicht entschiedene Wertung
      (`offenbarUebermaessig` oder `gegenDieGutenSitten` ist `Wertung.offen`): Sie ist weder als verboten
      gemeldet noch als zulässig geprüft (AP 177). -/
  | abloeseOffen
  deriving DecidableEq, Repr

/-- Abbildung der Hinweise der Prüfung 9. -/
def ausH : Pruefungen.Mietzins.Hinweis → Hinweis
  | .angemessenerBetragNichtGeprueft => .angemessenerBetragNichtGeprueft
  | .mietzinsgrenzeGiltNicht => .mietzinsgrenzeGiltNicht
  | .mietzinsgrenzeUnbekannt => .mietzinsgrenzeUnbekannt
  | .abschlagWegfallNichtAusgewiesen => .abschlagWegfallNichtAusgewiesen

/-- Eine starre Ausmalpflicht im Formblatt in einem Wohnungsmietvertrag (§ 879 Abs 3 ABGB), deren Gröblichkeit nicht
    entschieden ist (`offen`): Hier hängt ein möglicher Mangel (`ausmalpflichtNichtig`) an der Wertung des Prüfers. -/
def ausmalenOffen (v : Vertrag) : Bool :=
  v.objekt.wohnung && (zuP2 v).isSome && v.formblatt && v.ausmalen.starr &&
    decide (v.wertungen.ausmalenGroeblich = .offen)

/-- Ein Verbrauchermietvertrag im Formblatt, bei dem die Transparenz der Formblattklauseln (§ 6 Abs 3 KSchG) nicht
    entschieden ist (`offen`): Hier hängt ein möglicher Mangel (`klauselIntransparent`) an der Wertung des Prüfers. -/
def transparenzOffen (v : Vertrag) : Bool :=
  v.objekt.wohnung && (zuP2 v).isSome && v.vermieterUnternehmer && v.mieterVerbraucher &&
    v.formblatt && decide (v.wertungen.intransparent = .offen)

/-- Eine Ablösevereinbarung nach § 27 Abs 1 MRG in einem Wohnungsmietvertrag mit Geltung des § 27, deren
    Wertung nach Z 3 oder Z 5 offen ist (`MRG.Abloese.verboten a == .offen`): Hier hängt ein möglicher Mangel
    (`abloeseVerboten`) an einer offenen Wertung (AP 177). -/
def abloeseOffen (v : Vertrag) : Bool :=
  v.objekt.wohnung && MRG.Anwendungsbereich.gilt (bereich v) .verboteneAbloese27 == some true &&
    v.abloesen.any (fun a => MRG.Abloese.verboten a == .offen)

/-- Die Hinweise zum Vertrag. -/
def hinweise (v : Vertrag) : List Hinweis :=
  if v.objekt.wohnung then
    (match MRG.Anwendungsbereich.fuerMietvertragPruefung (bereich v) with
      | none => [Hinweis.anwendungsbereichOffen]
      | some _ => []) ++ (Pruefungen.Mietzins.hinweise (zuP9 v)).map ausH ++
    (if !ab2026 v.abschluss && befristungVereinbart v then [Hinweis.erneuerungNichtGeprueft] else []) ++
    (if ausmalenOffen v then [Hinweis.ausmalenGroeblichOffen] else []) ++
    (if transparenzOffen v then [Hinweis.transparenzOffen] else []) ++
    (if abloeseOffen v then [Hinweis.abloeseOffen] else [])
  else [.keineWohnung]

/-- **Ehrliches Ergebnis der Gesamtprüfung (AP 177):** `nein`, wenn die Prüfung einen Mangel findet; `offen`, wenn sie keinen findet,
    aber mindestens eine einschlägige Wertung nicht entschieden ist (`ausmalenOffen`, `transparenzOffen` oder `Mietvertragscheck.abloeseOffen`); sonst `ja`.
    Eine offene Wertung wird nie zur Zulässigkeit: `ja` heißt „kein Mangel und keine offene Wertung“. -/
def zulaessigWertung (v : Vertrag) : Wertung.Wertung :=
  if (maengel v).isEmpty then
    (if ausmalenOffen v || transparenzOffen v || abloeseOffen v then .offen else .ja)
  else .nein

/-- Der Vertrag mit der Entscheidung `w` der Wertung „gröblich“ (AP 177). -/
def Vertrag.mitGroeblich (v : Vertrag) (w : Wertung.Wertung) : Vertrag :=
  { v with wertungen := { v.wertungen with ausmalenGroeblich := w } }

/-- Der Vertrag mit der Entscheidung `w` der Wertung „intransparent“ (AP 177). -/
def Vertrag.mitIntransparent (v : Vertrag) (w : Wertung.Wertung) : Vertrag :=
  { v with wertungen := { v.wertungen with intransparent := w } }

/-- Informationsordnung auf `Wertungen`: `w'` verfeinert `w`, wenn beide Wertungen verfeinert werden. -/
def Wertungen.Verfeinert (w w' : Wertungen) : Prop :=
  Wertung.Wertung.Verfeinert w.intransparent w'.intransparent ∧
  Wertung.Wertung.Verfeinert w.ausmalenGroeblich w'.ausmalenGroeblich

/-- **Satz (offene Wertung, Mängel bleiben):** Ist die Gröblichkeit der Ausmalpflicht offen, so findet die Prüfung bei jeder Entscheidung
    der Wertung (`ja` oder `nein`) mindestens die Mängel, die sie bei offener Wertung schon findet. Eine Entscheidung nimmt keinen
    Mangel weg; sie kann (bei `ja`) den Mangel `ausmalpflichtNichtig` hinzufügen. -/
theorem maengel_offen_sub (v : Vertrag) (w : Wertung.Wertung) (h : v.wertungen.ausmalenGroeblich = .offen) :
    ∀ m ∈ maengel v, m ∈ maengel (v.mitGroeblich w) := by
  intro m hm
  rw [mem_maengel] at hm ⊢
  rcases hm with hm | hm | hm
  · refine Or.inl (maengelP2_sub (v.mitGroeblich w) v rfl rfl (fun b => ?_) m hm)
    have e : p2Von v b = { p2Von (v.mitGroeblich w) b with pauschaleAusmalpflicht := false } := by
      have hd : decide (Wertung.Wertung.offen = Wertung.Wertung.ja) = false := by decide
      simp only [p2Von, Vertrag.mitGroeblich, h, hd, Bool.and_false]; rfl
    rw [e]; exact p2_ausmal _
  · exact Or.inr (Or.inl hm)
  · exact Or.inr (Or.inr hm)

/-- **Satz (offene Wertung `intransparent`, Mängel bleiben, AP 177):** Ist die Transparenz offen, so findet die Prüfung
    bei jeder Entscheidung der Wertung (`ja` oder `nein`) mindestens die Mängel, die sie bei offener Wertung schon
    findet. Eine Entscheidung nimmt keinen Mangel weg; sie kann (bei `ja` im Verbrauchermietvertrag im Formblatt) den
    Mangel `klauselIntransparent` hinzufügen. -/
theorem maengel_intransparent_offen_sub (v : Vertrag) (w : Wertung.Wertung) (h : v.wertungen.intransparent = .offen) :
    ∀ m ∈ maengel v, m ∈ maengel (v.mitIntransparent w) := by
  intro m hm
  rw [mem_maengel] at hm ⊢
  rcases hm with hm | hm | hm
  · refine Or.inl (maengelP2_sub (v.mitIntransparent w) v rfl rfl (fun b => ?_) m hm)
    have e : p2Von v b = { p2Von (v.mitIntransparent w) b with intransparenteKlausel := false } := by
      have hd : decide (Wertung.Wertung.offen = Wertung.Wertung.ja) = false := by decide
      simp only [p2Von, Vertrag.mitIntransparent, h, hd]; rfl
    rw [e]; exact p2_intr _
  · exact Or.inr (Or.inl hm)
  · exact Or.inr (Or.inr hm)

/-- **Satz (bestimmt bleibt bestimmt, Ausmalen, `nein`-Seite):** Ist der Vertrag bei offener Gröblichkeit schon als nicht zulässig erkannt
    (`zulaessigWertung = nein`, mindestens ein anderer oder schon fest stehender Mangel), so bleibt es bei jeder Entscheidung der
    Wertung dabei. Die Wertung muss dann nicht entschieden werden. -/
theorem zulaessigWertung_nein_bleibt (v : Vertrag) (w : Wertung.Wertung)
    (h : v.wertungen.ausmalenGroeblich = .offen) (hn : zulaessigWertung v = .nein) :
    zulaessigWertung (v.mitGroeblich w) = .nein := by
  unfold zulaessigWertung at hn ⊢
  by_cases hm : (maengel v).isEmpty = true
  · simp [hm] at hn
    split at hn <;> simp at hn
  · have hne : ∃ m, m ∈ maengel v := by
      cases hl : maengel v with
      | nil => simp [hl] at hm
      | cons a l => exact ⟨a, by simp⟩
    obtain ⟨m, hm'⟩ := hne
    have : m ∈ maengel (v.mitGroeblich w) := maengel_offen_sub v w h m hm'
    have hne' : (maengel (v.mitGroeblich w)).isEmpty = false := by
      cases hl : maengel (v.mitGroeblich w) with
      | nil => simp [hl] at this
      | cons a l => rfl
    simp [hne']

/-- Hilfssatz: `mitGroeblich` ändert nicht, ob `zuP2` definiert ist. -/
private theorem zuP2_isSome_mitGroeblich (v : Vertrag) (w : Wertung.Wertung) :
    (zuP2 (v.mitGroeblich w)).isSome = (zuP2 v).isSome := by
  have hb : bereich (v.mitGroeblich w) = bereich v := rfl
  have hobj : (v.mitGroeblich w).objekt.wohnung = v.objekt.wohnung := rfl
  unfold zuP2
  rw [hb, hobj]
  by_cases hw : v.objekt.wohnung = true
  · simp only [hw, ↓reduceIte]
    cases MRG.Anwendungsbereich.fuerMietvertragPruefung (bereich v) <;> rfl
  · simp [hw]

/-- Hilfssatz: `mitIntransparent` ändert nicht, ob `zuP2` definiert ist. -/
private theorem zuP2_isSome_mitIntransparent (v : Vertrag) (w : Wertung.Wertung) :
    (zuP2 (v.mitIntransparent w)).isSome = (zuP2 v).isSome := by
  have hb : bereich (v.mitIntransparent w) = bereich v := rfl
  have hobj : (v.mitIntransparent w).objekt.wohnung = v.objekt.wohnung := rfl
  unfold zuP2
  rw [hb, hobj]
  by_cases hw : v.objekt.wohnung = true
  · simp only [hw, ↓reduceIte]
    cases MRG.Anwendungsbereich.fuerMietvertragPruefung (bereich v) <;> rfl
  · simp [hw]

/-- Hilfssatz: Ohne starre Ausmalpflicht im Formblatt oder außerhalb von `zuP2` ändert `mitGroeblich` die Mängel nicht. -/
private theorem maengel_mitGroeblich_eq (v : Vertrag) (w : Wertung.Wertung)
    (h : v.objekt.wohnung = false ∨ (zuP2 v).isSome = false ∨ v.formblatt = false ∨ v.ausmalen.starr = false) :
    maengel (v.mitGroeblich w) = maengel v := by
  have h1 : maengelP9 (v.mitGroeblich w) = maengelP9 v := rfl
  have h2 : eigeneMaengel (v.mitGroeblich w) = eigeneMaengel v := rfl
  have hb : bereich (v.mitGroeblich w) = bereich v := rfl
  have hobj : (v.mitGroeblich w).objekt.wohnung = v.objekt.wohnung := rfl
  have h3 : maengelP2 (v.mitGroeblich w) = maengelP2 v := by
    unfold maengelP2 zuP2
    rw [hb, hobj]
    rcases h with hw | hzp | hfb | hst
    · simp [hw]
    · unfold zuP2 at hzp
      by_cases hw : v.objekt.wohnung = true
      · simp only [hw, ↓reduceIte] at hzp ⊢
        cases hf : MRG.Anwendungsbereich.fuerMietvertragPruefung (bereich v) with
        | none => rfl
        | some b => simp [hf] at hzp
      · simp [hw]
    · by_cases hw : v.objekt.wohnung = true
      · simp only [hw, ↓reduceIte]
        cases hf : MRG.Anwendungsbereich.fuerMietvertragPruefung (bereich v) with
        | none => rfl
        | some b =>
          have hpr : MRG.Mietvertrag.pruefe (p2Von (v.mitGroeblich w) b) =
              MRG.Mietvertrag.pruefe (p2Von v b) := by
            unfold MRG.Mietvertrag.pruefe MRG.Mietvertrag.vollstaendigkeitsMaengel MRG.Mietvertrag.klauselMaengel
              p2Von Vertrag.mitGroeblich
            simp only [hfb, Bool.false_and]
            rfl
          simp [hpr]
      · simp [hw]
    · have e : ∀ b, p2Von (v.mitGroeblich w) b = p2Von v b := fun b => by
        unfold p2Von Vertrag.mitGroeblich
        simp only [hst, Bool.false_and]
        rfl
      by_cases hw : v.objekt.wohnung = true
      · simp only [hw, ↓reduceIte]
        cases hf : MRG.Anwendungsbereich.fuerMietvertragPruefung (bereich v) with
        | none => rfl
        | some b => simp [e b]
      · simp [hw]
  simp [maengel, h1, h2, h3]

/-- Hilfssatz: Ohne Verbrauchermietvertrag im Formblatt oder außerhalb von `zuP2` ändert `mitIntransparent` die
    Mängel nicht. -/
private theorem maengel_mitIntransparent_eq (v : Vertrag) (w : Wertung.Wertung)
    (h : v.objekt.wohnung = false ∨ (zuP2 v).isSome = false ∨
         (v.vermieterUnternehmer && v.mieterVerbraucher && v.formblatt) = false) :
    maengel (v.mitIntransparent w) = maengel v := by
  have h1 : maengelP9 (v.mitIntransparent w) = maengelP9 v := rfl
  have h2 : eigeneMaengel (v.mitIntransparent w) = eigeneMaengel v := rfl
  have hb : bereich (v.mitIntransparent w) = bereich v := rfl
  have hobj : (v.mitIntransparent w).objekt.wohnung = v.objekt.wohnung := rfl
  have h3 : maengelP2 (v.mitIntransparent w) = maengelP2 v := by
    unfold maengelP2 zuP2
    rw [hb, hobj]
    rcases h with hw | hzp | hkf
    · simp [hw]
    · unfold zuP2 at hzp
      by_cases hw : v.objekt.wohnung = true
      · simp only [hw, ↓reduceIte] at hzp ⊢
        cases hf : MRG.Anwendungsbereich.fuerMietvertragPruefung (bereich v) with
        | none => rfl
        | some b => simp [hf] at hzp
      · simp [hw]
    · by_cases hw : v.objekt.wohnung = true
      · simp only [hw, ↓reduceIte]
        cases hf : MRG.Anwendungsbereich.fuerMietvertragPruefung (bereich v) with
        | none => rfl
        | some b =>
          have hpr : MRG.Mietvertrag.pruefe (p2Von (v.mitIntransparent w) b) =
              MRG.Mietvertrag.pruefe (p2Von v b) := by
            unfold MRG.Mietvertrag.pruefe MRG.Mietvertrag.vollstaendigkeitsMaengel MRG.Mietvertrag.klauselMaengel
              MRG.Mietvertrag.Wohnungsmietvertrag.verbrauchergeschaeft p2Von Vertrag.mitIntransparent
            simp only [hkf, Bool.false_and]
            rfl
          simp [hpr]
      · simp [hw]
  simp [maengel, h1, h2, h3]

/-- **Satz (bestimmt bleibt bestimmt, `ausmalenGroeblich`, AP 177):** Ist `ausmalenGroeblich` offen und steht
    `zulaessigWertung v` schon fest (`ja` oder `nein`), bleibt es bei jeder Entscheidung der Wertung gleich. -/
theorem ausmalenGroeblich_bestimmt_bleibt (v : Vertrag) (w : Wertung.Wertung)
    (h : v.wertungen.ausmalenGroeblich = .offen) (hb : zulaessigWertung v ≠ .offen) :
    zulaessigWertung (v.mitGroeblich w) = zulaessigWertung v := by
  cases hz : zulaessigWertung v with
  | offen => exact absurd hz hb
  | nein => exact zulaessigWertung_nein_bleibt v w h hz
  | ja =>
    unfold zulaessigWertung at hz ⊢
    by_cases hm : (maengel v).isEmpty = true
    · simp only [hm, ↓reduceIte] at hz
      have hao : ausmalenOffen v = false := by
        cases h1 : ausmalenOffen v <;> simp [h1] at hz ⊢
      have hto : transparenzOffen v = false := by
        cases h2 : transparenzOffen v <;> simp [hao, h2] at hz ⊢
      have hab : abloeseOffen v = false := by
        cases h3 : abloeseOffen v <;> simp [hao, hto, h3] at hz ⊢
      have hcond : v.objekt.wohnung = false ∨ (zuP2 v).isSome = false ∨ v.formblatt = false ∨
          v.ausmalen.starr = false := by
        unfold ausmalenOffen at hao
        have hd : decide (v.wertungen.ausmalenGroeblich = .offen) = true := by simp [h]
        simp only [hd, Bool.and_true] at hao
        cases hw : v.objekt.wohnung <;> cases hzp : (zuP2 v).isSome <;> cases hfb : v.formblatt <;>
          cases hst : v.ausmalen.starr <;> simp_all
      have hmeq : maengel (v.mitGroeblich w) = maengel v := maengel_mitGroeblich_eq v w hcond
      have hzps : (zuP2 (v.mitGroeblich w)).isSome = (zuP2 v).isSome := zuP2_isSome_mitGroeblich v w
      have hao' : ausmalenOffen (v.mitGroeblich w) = false := by
        unfold ausmalenOffen
        rw [hzps]
        rcases hcond with hw | hzpf | hfb | hst
        · simp [Vertrag.mitGroeblich, hw]
        · simp [Vertrag.mitGroeblich, hzpf]
        · simp [Vertrag.mitGroeblich, hfb]
        · simp [Vertrag.mitGroeblich, hst]
      have hto' : transparenzOffen (v.mitGroeblich w) = false := by
        unfold transparenzOffen at hto ⊢
        rw [hzps]
        exact hto
      have hab' : abloeseOffen (v.mitGroeblich w) = false := hab
      simp [hmeq, hm, hao', hto', hab']
    · simp [hm] at hz

/-- **Satz (bestimmt bleibt bestimmt, `intransparent`, AP 177):** Ist `intransparent` offen und steht `zulaessigWertung v`
    schon fest (`ja` oder `nein`), bleibt es bei jeder Entscheidung der Wertung gleich: bei `nein` bleibt mindestens ein
    Mangel bestehen; bei `ja` ist der Vertrag kein Verbrauchermietvertrag im Formblatt (oder außerhalb von `zuP2`), sodass
    die Transparenzwertung keinen Mangel auslöst. -/
theorem intransparent_bestimmt_bleibt (v : Vertrag) (w : Wertung.Wertung)
    (h : v.wertungen.intransparent = .offen) (hb : zulaessigWertung v ≠ .offen) :
    zulaessigWertung (v.mitIntransparent w) = zulaessigWertung v := by
  cases hz : zulaessigWertung v with
  | offen => exact absurd hz hb
  | nein =>
    unfold zulaessigWertung at hz ⊢
    by_cases hm : (maengel v).isEmpty = true
    · simp [hm] at hz
      split at hz <;> simp at hz
    · have hne : ∃ m, m ∈ maengel v := by
        cases hl : maengel v with
        | nil => simp [hl] at hm
        | cons a l => exact ⟨a, by simp⟩
      obtain ⟨m, hm'⟩ := hne
      have : m ∈ maengel (v.mitIntransparent w) := maengel_intransparent_offen_sub v w h m hm'
      have hne' : (maengel (v.mitIntransparent w)).isEmpty = false := by
        cases hl : maengel (v.mitIntransparent w) with
        | nil => simp [hl] at this
        | cons a l => rfl
      simp [hne']
  | ja =>
    unfold zulaessigWertung at hz ⊢
    by_cases hm : (maengel v).isEmpty = true
    · simp only [hm, ↓reduceIte] at hz
      have hao : ausmalenOffen v = false := by
        cases h1 : ausmalenOffen v <;> simp [h1] at hz ⊢
      have hto : transparenzOffen v = false := by
        cases h2 : transparenzOffen v <;> simp [hao, h2] at hz ⊢
      have hab : abloeseOffen v = false := by
        cases h3 : abloeseOffen v <;> simp [hao, hto, h3] at hz ⊢
      have hcond : v.objekt.wohnung = false ∨ (zuP2 v).isSome = false ∨
          (v.vermieterUnternehmer && v.mieterVerbraucher && v.formblatt) = false := by
        unfold transparenzOffen at hto
        have hd : decide (v.wertungen.intransparent = .offen) = true := by simp [h]
        simp only [hd, Bool.and_true] at hto
        cases hw : v.objekt.wohnung <;> cases hzp : (zuP2 v).isSome <;>
          cases hu : v.vermieterUnternehmer <;> cases hm' : v.mieterVerbraucher <;>
          cases hf : v.formblatt <;> simp_all
      have hmeq : maengel (v.mitIntransparent w) = maengel v := maengel_mitIntransparent_eq v w hcond
      have hzps : (zuP2 (v.mitIntransparent w)).isSome = (zuP2 v).isSome := zuP2_isSome_mitIntransparent v w
      have hao' : ausmalenOffen (v.mitIntransparent w) = false := by
        unfold ausmalenOffen at hao ⊢
        rw [hzps]
        exact hao
      have hto' : transparenzOffen (v.mitIntransparent w) = false := by
        unfold transparenzOffen
        rw [hzps]
        rcases hcond with hw | hzpf | hkf
        · simp [Vertrag.mitIntransparent, hw]
        · simp [Vertrag.mitIntransparent, hzpf]
        · cases hu : v.vermieterUnternehmer <;> cases hm' : v.mieterVerbraucher <;>
            cases hf : v.formblatt <;> simp_all [Vertrag.mitIntransparent]
      have hab' : abloeseOffen (v.mitIntransparent w) = false := hab
      simp [hmeq, hm, hao', hto', hab']
    · simp [hm] at hz

/-- **Satz (bestimmt bleibt bestimmt, `wertungen`, AP 177):** Steht `zulaessigWertung v` schon fest (`ja` oder
    `nein`), so bleibt es bei jeder Verfeinerung der beiden Felder in `v.wertungen` (`intransparent` und
    `ausmalenGroeblich`) gleich. Die Verfeinerung der Ablöse-Wertungen (`offenbarUebermaessig`,
    `gegenDieGutenSitten`) deckt `MRG.Abloese.verboten_bestimmt_bleibt` ab. -/
theorem zulaessigWertung_bestimmt_bleibt (v : Vertrag) (w' : Wertungen)
    (hv : v.wertungen.Verfeinert w') (hb : zulaessigWertung v ≠ .offen) :
    zulaessigWertung { v with wertungen := w' } = zulaessigWertung v := by
  obtain ⟨hi, ha⟩ := hv
  let v1 := v.mitIntransparent w'.intransparent
  have h1 : zulaessigWertung v1 = zulaessigWertung v := by
    cases hi with
    | inl ho => exact intransparent_bestimmt_bleibt v w'.intransparent ho hb
    | inr heq =>
      have : v1 = v := by simp only [v1, Vertrag.mitIntransparent, ← heq]
      rw [this]
  have hb1 : zulaessigWertung v1 ≠ .offen := by rw [h1]; exact hb
  have h2 : zulaessigWertung (v1.mitGroeblich w'.ausmalenGroeblich) = zulaessigWertung v1 := by
    cases ha with
    | inl ho => exact ausmalenGroeblich_bestimmt_bleibt v1 w'.ausmalenGroeblich ho hb1
    | inr heq =>
      have : v1.mitGroeblich w'.ausmalenGroeblich = v1 := by
        simp only [Vertrag.mitGroeblich, v1, Vertrag.mitIntransparent, ← heq]
      rw [this]
  have hEq : v1.mitGroeblich w'.ausmalenGroeblich = { v with wertungen := w' } := by
    cases v; cases w'; rfl
  rw [← hEq, h2, h1]

/-! ## Der Prüfbericht als Text -/

/-- Zwei Ziffern. -/
def zweistellig (n : Nat) : String := if n < 10 then s!"0{n}" else s!"{n}"

/-- Ein Betrag in Cent als Euro-Text. -/
def euro (c : Nat) : String := s!"{c / 100},{zweistellig (c % 100)} Euro"

/-- Ein Datum als Text. -/
def datumText (d : Datum) : String := s!"{d.tag}. {d.monat}. {d.jahr}"

/-- Die Rechtssatznummer im Format des RIS. -/
def Rechtssatz.text (r : Rechtssatz) : String :=
  let z := toString r.nr
  s!"OGH RS{String.ofList (List.replicate (7 - z.length) '0')}{z} ({r.geschaeftszahl})"

/-- Der Anwendungsbereich in Worten. -/
def bereichText : MRG.Anwendungsbereich.Bereich → String
  | .voll => "Vollanwendungsbereich des MRG (§ 1 Abs 1 MRG)"
  | .teil => "Teilanwendungsbereich des MRG (§ 1 Abs 4 MRG: §§ 14, 16b, 29 bis 36, 45, 46, 49)"
  | .vollausnahme => "Vollausnahme (§ 1 Abs 2 MRG: ABGB und KSchG, nicht das MRG)"
  | .gemeinnuetzig => "gemeinnützige Bauvereinigung (§ 1 Abs 3 MRG, § 20 WGG; vom Modell nicht entschieden)"
  | .wirtschaftspark => "Wirtschaftspark (§ 1 Abs 5 MRG)"
  | .nichtImMRG => "außerhalb des MRG (keine Raummiete, § 1 Abs 1 MRG)"

/-- Der Name der Klauselart. -/
def Klauselart.name : Klauselart → String
  | .mietobjekt => "Mietgegenstand"
  | .mietzins => "Hauptmietzins"
  | .dauer => "Vertragsdauer und Befristung"
  | .kuendigung => "Kündigung durch die Vermieterin"
  | .kaution => "Kaution"
  | .erhaltung => "Erhaltung der Therme"
  | .betriebskosten => "Betriebskosten"
  | .abloese => "Leistungen an Vormieterin oder Vermieterin"
  | .vertragserrichtung => "Vertragserrichtungskosten"
  | .zinsminderung => "Zinsminderung"
  | .ausmalen => "Ausmalen und Endrenovierung"
  | .wertsicherung => "Wertsicherung"
  | .transparenz => "Verständlichkeit der Formblattklauseln"

/-- Der Mangel in einem Satz. -/
def Mangel.titel : Mangel → String
  | .fehltMietobjekt => "Der Mietgegenstand ist nicht bezeichnet."
  | .fehltMietzins => "Der Mietzins ist nicht bestimmt."
  | .fehltDauer => "Die Vertragsdauer ist nicht geregelt."
  | .befristungNichtSchriftlich => "Die Befristung ist nicht schriftlich vereinbart."
  | .befristungZuKurz => "Die Befristung ist kürzer als die gesetzliche Mindestdauer."
  | .mieterKuendigungsrechtEingeschraenkt => "Das Kündigungsrecht der Mieterin ist über das zulässige Maß eingeschränkt."
  | .vermieterKuendigungUnzulaessig => "Die Vermieterin behält sich ein Kündigungsrecht ohne wichtigen Grund vor."
  | .kautionNichtFruchtbringend => "Die Kaution wird nicht fruchtbringend veranlagt."
  | .thermeUeberwaelzung => "Die Erhaltung der mitvermieteten Therme ist auf die Mieterin überwälzt."
  | .betriebskostenAusserhalbKatalog => "Es werden Kosten als Betriebskosten verrechnet, die nicht im Katalog des § 21 MRG stehen."
  | .vertragserrichtungskosten => "Die Mieterin soll die Kosten der Vertragserrichtung tragen."
  | .zinsminderungsverzicht => "Die Mieterin verzichtet im Voraus auf die Zinsminderung."
  | .ausmalpflichtNichtig => "Die Mieterin muss unabhängig vom Zustand ausmalen."
  | .einseitigeWertsicherung => "Die Wertsicherung erhöht, senkt aber nicht."
  | .klauselIntransparent => "Eine Formblattklausel ist unklar oder unverständlich (Wertung)."
  | .fehltRichtwert => "Für die Berechnung des Höchstzinses fehlt der Richtwert."
  | .pruefungNichtMoeglich => "Die Ausstattungskategorie lässt sich nicht bestimmen; die Zinshöhe ist nicht prüfbar."
  | .lagezuschlagUnzulaessig => "Der Lagezuschlag ist unzulässig (keine bessere Lage oder nicht rechtzeitig schriftlich bekanntgegeben)."
  | .lagezuschlagUeberGrenze => "Der Lagezuschlag übersteigt die gesetzliche Grenze."
  | .hauptmietzinsUeberHoechstzins => "Der Hauptmietzins übersteigt den zulässigen Höchstbetrag."
  | .befristungsabschlagNichtBeachtet => "Der Abschlag von 25 vH für die Befristung wurde nicht beachtet."
  | .wertsicherungWeichtAb => "Die Wertsicherung weicht zum Nachteil der Mieterin vom gesetzlichen Modell ab."
  | .abloeseVerboten => "Die Mieterin soll eine verbotene Leistung erbringen."

/-- Summe der feststehend verbotenen Ablösebeträge in Cent (offene Wertungen nach § 27 Abs 1 Z 3 oder Z 5
    zählen hier nicht mit und werden über `Mietvertragscheck.abloeseOffen` bzw. `Hinweis.abloeseOffen` gemeldet). -/
def verbotenerAbloeseBetrag (v : Vertrag) : Nat :=
  (v.abloesen.map (fun a => (MRG.Abloese.verbotenerBetrag a).getD 0)).foldl (· + ·) 0

/-- Die Zahlen zum Mangel (leer, wo es keine gibt). -/
def detail (v : Vertrag) : Mangel → String
  | .befristungZuKurz =>
      match v.dauer with
      | some (.befristet monate _ _ _) =>
          s!"Vereinbart sind {monate} Monate; für diesen Vertrag (Abschluss {datumText v.abschluss}) verlangt das Gesetz mindestens {mindestMonate v.abschluss v.vermieterUnternehmer} Monate."
      | _ => ""
  | .mieterKuendigungsrechtEingeschraenkt =>
      match v.dauer with
      | some (.befristet _ _ verz fr) =>
          s!"Vereinbart sind ein Kündigungsverzicht von {verz} Monaten und eine Frist von {fr} Monaten; zulässig sind höchstens 12 Monate Verzicht (die Mieterin kann nach Ablauf eines Jahres kündigen, § 29 Abs 2 MRG; die Auflösung tritt dann frühestens nach 16 Monaten ein, 8Ob79/22h) und eine Frist von höchstens 3 Monaten. Das Recht ist unverzichtbar und unbeschränkbar; eine Verschiebung des Termins, eine längere Frist oder Sanktionen sind unwirksam (RS0134890)." ++
          (if befristungWirksam v then ""
           else " Ob § 29 Abs 2 MRG auch bei nicht durchsetzbarer Befristung gilt, ist nicht entschieden (8Ob79/22h betraf eine Klausel, die dem Gesetz entsprach).")
      | _ => ""
  | .kautionNichtFruchtbringend =>
      match v.kaution with
      | some k => s!"Die Kaution beträgt {euro k.betragCent}."
      | none => ""
  | .betriebskostenAusserhalbKatalog =>
      let namen := v.betriebskosten.filterMap fun p =>
        match p with
        | .reparaturruecklage => some "Reparaturrücklage"
        | .instandhaltungHaus => some "Instandhaltung des Hauses"
        | .sonstige s => some s
        | _ => none
      s!"Nicht im Katalog: {String.intercalate ", " namen}."
  | .thermeUeberwaelzung =>
      if istVoll v then ""
      else "Teilanwendungsbereich: Die Überwälzung ist nach Art 4 § 1 WRN 2015 (BGBl. I Nr. 100/2014) nichtig (OGH 9Ob4/23p); § 27 MRG gilt dort nicht."
  | .vertragserrichtungskosten => s!"Verlangt werden {euro v.vertragserrichtungCent}."
  | .ausmalpflichtNichtig =>
      match v.ausmalen with
      | .pauschalBeiRueckgabe => "Die Pflicht trifft die Mieterin bei Rückgabe, gleich in welchem Zustand die Wände sind."
      | .regelmaessigWaehrendMiete n => s!"Die Pflicht trifft die Mieterin alle {n} Monate, gleich in welchem Zustand die Wände sind."
      | _ => ""
  | .hauptmietzinsUeberHoechstzins =>
      match v.zins.mietzinsCent, Pruefungen.Mietzins.hoechst (zuP9 v) (befristungWirksam v) with
      | some m, some h =>
          s!"Vereinbart sind {euro m} im Monat, zulässig sind höchstens {euro h}; unwirksam ist der Mehrbetrag von {euro (m - h)} im Monat." ++
          (if befristungWirksam v then ""
           else if befristungVereinbart v then
             " Der Abschlag von 25 vH für die Befristung (§ 16 Abs 7 MRG) ist nicht angesetzt, weil die Befristung nicht wirkt und der Vertrag als unbefristet gilt (§ 29 Abs 3 lit a MRG). Das ist eine Lesart des Prüfers: Eine Entscheidung dazu wurde nicht gefunden, der Wortlaut des § 16 Abs 7 MRG nennt den „befristeten Hauptmietvertrags (§ 29 Abs. 1 Z 3)“." ++
             (match v.zins.mietzinsCent, Pruefungen.Mietzins.hoechst (zuP9 v) true with
              | some m, some h2 => s!" Mit Abschlag wäre der Höchstzins {euro h2} und der Mehrbetrag {euro (m - h2)} im Monat."
              | _, _ => "")
           else "")
      | _, _ => ""
  | .befristungsabschlagNichtBeachtet =>
      match v.zins.mietzinsCent, Pruefungen.Mietzins.hoechst (zuP9 v) true with
      | some m, some h =>
          s!"Vereinbart sind {euro m} im Monat, zulässig sind bei Befristung höchstens {euro h}; unwirksam ist der Mehrbetrag von {euro (m - h)} im Monat."
      | _, _ => ""
  | .abloeseVerboten =>
      s!"Verboten ist eine Leistung von {euro (verbotenerAbloeseBetrag v)} (der Teil ohne gleichwertige Gegenleistung); er ist samt gesetzlichen Zinsen rückforderbar."
  | .einseitigeWertsicherung =>
      "Eine Klausel, die nur Erhöhungen vorsieht, ist im Verbrauchergeschäft nach dem Wortlaut des § 6 Abs 1 Z 5 KSchG nicht verbindlich (ein Rechtssatz zur Wertsicherung im Mietvertrag wurde nicht gefunden; Lesart). Daneben steht der Befund zum Mieten-Wertsicherungsgesetz: Ob dieses die Klausel auf das gesetzliche Modell begrenzt oder § 6 Abs 1 Z 5 KSchG sie ganz verdrängt, ist nicht entschieden."
  | .wertsicherungWeichtAb =>
      "Erhöhungen können nur am 1. April und nur im Umfang des § 1 Abs 2 und 3 MieWeG eintreten (§ 1 Abs 4 MieWeG; nach den Erläuterungen, 269 BlgNR 28. GP, wird eine Vergleichsrechnung angestellt wie bei § 16 Abs 9 MRG)."
  | _ => ""

/-- Eine Frist als Text. -/
def Frist.text (f : Frist) : String :=
  let art := match f.art with
    | .geltendmachung => "Geltendmachung"
    | .verjaehrung => "Verjährung"
    | .rueckwirkung => "Rückwirkung"
  let ende := match f.ende with
    | some d =>
        if f.art = Fristart.verjaehrung
        then s!"; Ende (ohne Hemmung) am {datumText d}, gerechnet für eine Zahlung am Abschlusstag"
        else s!"; Ende (ohne Hemmung) am {datumText d}"
    | none => ""
  s!"{art} {f.stelle}: {f.jahre} Jahre, {f.beginn}{ende}"

/-- Der Befund als Text für Juristinnen und Juristen. -/
def Befund.text (v : Vertrag) (nr : Nat) (b : Befund) : String :=
  let kl := match b.nummer with
    | some n => s!"Klausel {n} ({b.klausel.name})"
    | none => s!"{b.klausel.name}"
  let rs := if b.rechtssaetze.isEmpty then "keiner gelesen"
    else String.intercalate "; " (b.rechtssaetze.map Rechtssatz.text)
  let folgeNorm := match b.rechtsfolgeNorm with
    | some n => s!" ({n.kurz}, {n.dokumentnummer})"
    | none => ""
  let fr := if b.fristen.isEmpty then "keine im Gesetz genannt"
    else String.intercalate " | " (b.fristen.map Frist.text)
  let d := detail v b.mangel
  String.intercalate "\n" <|
    [s!"[{nr}] {kl}: {b.mangel.titel}"] ++
    (if d = "" then [] else [s!"    Zahlen:       {d}"]) ++
    [s!"    Norm:         {b.norm.kurz} ({b.norm.dokumentnummer})",
     s!"    Rechtssatz:   {rs}",
     s!"    Rechtsfolge:  {b.rechtsfolge.text}{folgeNorm}",
     s!"    Frist:        {fr}"]

/-- Der Text eines Hinweises. -/
def Hinweis.text : Hinweis → String
  | .keineWohnung => "Der Mietgegenstand ist keine Wohnung; diese Prüfung betrifft Wohnungsmietverträge und prüft nichts."
  | .anwendungsbereichOffen => "Der Anwendungsbereich ist im Modell nicht entschieden; die Klauseln des MRG sind nicht geprüft."
  | .mietzinsgrenzeGiltNicht => "§ 16 MRG gilt für diesen Vertrag nicht; die Zinshöhe ist nicht geprüft."
  | .mietzinsgrenzeUnbekannt => "Ob § 16 MRG gilt, sagt das Modell nicht; die Zinshöhe ist nicht geprüft."
  | .angemessenerBetragNichtGeprueft => "Der Zins ist frei bis zum angemessenen Betrag (§ 16 Abs 1 MRG); er wird nicht berechnet."
  | .erneuerungNichtGeprueft => "Der Vertrag wurde vor dem 1. 1. 2026 geschlossen: Für eine Verlängerung oder gesetzliche Erneuerung nach dem 31. 12. 2025 gilt § 29 MRG in der neuen Fassung (§ 49k Abs 4 MRG, Erläuterungen 269 BlgNR 28. GP); das ist hier nicht geprüft."
  | .abschlagWegfallNichtAusgewiesen => "Der unbefristete Zins ist im Vertrag nicht ziffernmäßig ausgewiesen; der Abschlag entfällt bei Umwandlung nicht (§ 16 Abs 7 Satz 2 MRG)."
  | .ausmalenGroeblichOffen => "Der Vertrag enthält eine starre Ausmalpflicht im Formblatt; ob sie gröblich benachteiligt (§ 879 Abs 3 ABGB), ist nicht entschieden. Die Klausel ist weder als nichtig gemeldet noch als zulässig geprüft. Zum Mangel `ausmalpflichtNichtig` führt das Modul die Rechtssätze RS0020760 (keine Haftung für vertragsmäßige Abnutzung), RS0127698 (Endrenovierungsklauseln in AGB unterliegen der Inhaltskontrolle nach § 879 Abs 3 ABGB) und RS0127701 (Klausel, das Mietobjekt „ordnungsgemäß“ in weißer Farbe ausgemalt zurückzustellen: gröblich benachteiligend); ob sie die Gröblichkeit für diese Klausel schon entscheiden, hat das Modell nicht entschieden."
  | .transparenzOffen => "Der Vertrag ist ein Verbrauchermietvertrag im Formblatt; ob eine Formblattklausel unklar oder unverständlich ist (§ 6 Abs 3 KSchG, OGH RS0122168), ist nicht entschieden. Es ist weder ein Transparenzmangel gemeldet noch die Verständlichkeit der Klauseln als zulässig geprüft."
  | .abloeseOffen => "Eine Ablösevereinbarung nach § 27 Abs 1 Z 3 oder Z 5 MRG enthält eine offene Wertung (offenbar übermäßiges Vermittlungsentgelt oder Sittenwidrigkeit). Die Vereinbarung ist weder als verboten gemeldet noch als zulässig geprüft."

/-- **Der Prüfbericht.** `titel` nennt den Vertrag. -/
def bericht (titel : String) (v : Vertrag) : String :=
  let bs := befunde v
  let ergebnisText :=
    if !bs.isEmpty then s!"{bs.length} Befunde"
    else match ausmalenOffen v, transparenzOffen v, abloeseOffen v with
      | true, true, false =>
          "kein Mangel gefunden; die Zulässigkeit ist nicht entschieden, weil die Gröblichkeit der Ausmalpflicht und die Transparenz der Formblattklauseln offen sind (siehe Hinweise)"
      | true, false, false =>
          "kein Mangel gefunden; die Zulässigkeit ist nicht entschieden, weil die Gröblichkeit der Ausmalpflicht offen ist (siehe Hinweis)"
      | false, true, false =>
          "kein Mangel gefunden; die Zulässigkeit ist nicht entschieden, weil die Transparenz der Formblattklauseln offen ist (siehe Hinweis)"
      | false, false, false =>
          "kein Mangel gefunden"
      | false, false, true =>
          "kein Mangel gefunden; die Zulässigkeit ist nicht entschieden, weil die Wertung einer Ablöse nach § 27 MRG offen ist (siehe Hinweis)"
      | true, false, true =>
          "kein Mangel gefunden; die Zulässigkeit ist nicht entschieden, weil die Gröblichkeit der Ausmalpflicht und die Wertung einer Ablöse nach § 27 MRG offen sind (siehe Hinweise)"
      | false, true, true =>
          "kein Mangel gefunden; die Zulässigkeit ist nicht entschieden, weil die Transparenz der Formblattklauseln und die Wertung einer Ablöse nach § 27 MRG offen sind (siehe Hinweise)"
      | true, true, true =>
          "kein Mangel gefunden; die Zulässigkeit ist nicht entschieden, weil die Gröblichkeit der Ausmalpflicht, die Transparenz der Formblattklauseln und die Wertung einer Ablöse nach § 27 MRG offen sind (siehe Hinweise)"
  let kopf :=
    [s!"PRÜFBERICHT: {titel}",
     s!"Abschluss: {datumText v.abschluss}. § 29 MRG in der Fassung {if ab2026 v.abschluss then "des 5. MILG (ab 1. 1. 2026, § 49k Abs 4 MRG)" else "vor dem 5. MILG (§ 49k Abs 4 MRG: alte Rechtslage)"}.",
     s!"Anwendungsbereich: {bereichText (bereich v)}.",
     s!"Parteien: Vermieterin {if v.vermieterUnternehmer then "Unternehmerin" else "keine Unternehmerin"}, Mieterin {if v.mieterVerbraucher then "Verbraucherin" else "keine Verbraucherin"} (KSchG {if v.vermieterUnternehmer && v.mieterVerbraucher then "anwendbar" else "nicht anwendbar"}).",
     s!"Ergebnis: {ergebnisText}."]
  let koerper := (bs.zipIdx).map fun (b, i) => Befund.text v (i + 1) b
  let hs := (hinweise v).map fun h => s!"Hinweis: {h.text}"
  String.intercalate "\n" (kopf ++ [""] ++ (koerper.map (· ++ "\n")) ++ hs ++
    ["Keine Rechtsauskunft. Die Wertungen (Transparenz, Gröblichkeit) sind Parameter des Prüfers."])

/-! ## Das erfundene Vertragsformular -/

/-- Die Zinsangaben des Beispiels: Gründerzeithaus in Wien, 60 m², Kategorie A, Richtwert 6,67 Euro
    (Parameter wie in Prüfung 9), Lagezuschlag 3,00 Euro mit schriftlicher Bekanntgabe. Höchstbeträge der Kategorie D
    wie vor dem 1. April 2026 (alle Beispielverträge sind davor geschlossen). -/
def zinsAltbauWien (mietzinsCent : Nat) : Zinsangaben :=
  { ausstattung := { nutzflaecheM2 := 60 }
    richtwertCent := some 667
    katD := MRG.Mietzins.kategorieDAb2023
    zuschlaege :=
      { sonstigeZuschlaege := 150, sonstigeAbschlaege := 60, lagezuschlagBegehrt := 300
        lageBesserAlsDurchschnitt := true, lageSchriftlichBekanntgegeben := true
        grundkostenDifferenz := 100000 }
    mietzinsCent := some mietzinsCent
    unbefristeterZinsAusgewiesenCent := some 63420 }

/-- Die Klauselnummern des Formulars. -/
def formularNummern : List (Klauselart × Nat) :=
  [(.mietobjekt, 1), (.mietzins, 2), (.dauer, 3), (.kuendigung, 4), (.kaution, 5), (.wertsicherung, 6),
   (.betriebskosten, 7), (.erhaltung, 8), (.ausmalen, 9), (.vertragserrichtung, 10),
   (.zinsminderung, 11), (.abloese, 12), (.transparenz, 14)]

/-- **Das Formular mit Mängeln:** Eine Hausverwaltung GmbH (Unternehmerin) vermietet einer Verbraucherin
    eine Altbauwohnung in Wien am 1. März 2026; ein Formular mit dreizehn Klauseln (Nummern 1 bis 12 und 14; die
    harmlosen Klauseln 13 und 15 des ursprünglichen Formulars haben kein Feld im Wert), vierzehn Mängeln.
    Angenommen (Wertungen des Prüfers, mit `ja` entschieden): Klausel 14 ist intransparent (§ 6 Abs 3 KSchG,
    `intransparent := .ja`) und die starre Ausmalpflicht in Klausel 9 benachteiligt gröblich (§ 879 Abs 3 ABGB,
    `ausmalenGroeblich := .ja`). -/
def beispielVertrag : Vertrag :=
  { abschluss := ⟨2026, 3, 1⟩
    vermieterUnternehmer := true
    mieterVerbraucher := true
    mietobjekt := some "Wien, Top 12, 60 m² (Gründerzeithaus, Baubewilligung 1890)"
    zins := zinsAltbauWien 68000
    dauer := some (.befristet 48 true 24 3)
    vermieterKuendigtOhneGrund := true
    kaution := some ⟨204000, .unverzinst⟩
    wertsicherung := .nurNachOben
    betriebskosten := [.wasser, .rauchfangKanalUnrat, .beleuchtung, .feuerversicherung, .hausbetreuung,
      .oeffentlicheAbgaben, .reparaturruecklage]
    thermeAufMieter := true
    ausmalen := .pauschalBeiRueckgabe
    vertragserrichtungCent := 48000
    verzichtZinsminderung := true
    abloesen := [{ art := .uebernahmeAbloese, leistung := 450000, gegenleistung := 180000
                   uebersiedlungskosten := 30000 }]
    wertungen := { intransparent := .ja, ausmalenGroeblich := .ja }
    nummern := formularNummern }

/-- Ein Datum mit ausgeschriebenem Monat (österreichisch „1. Jänner 2026“, „1. März 2026“). -/
def datumTextLang (d : Datum) : String :=
  let monate := ["Jänner", "Februar", "März", "April", "Mai", "Juni", "Juli", "August", "September", "Oktober",
    "November", "Dezember"]
  let monat := if 1 ≤ d.monat then (monate[d.monat - 1]?).getD (toString d.monat) else toString d.monat
  s!"{d.tag}. {monat} {d.jahr}"

/-- Eine Wertung als Text (`ja`, `nein`, `offen`). -/
def wertungText : Wertung.Wertung → String
  | .ja => "ja"
  | .nein => "nein"
  | .offen => "offen"

/-- Einordnung der Ausmalpflicht samt Wertung, so wie `ausmalenOffen` und der Prüfer sie unterscheiden. -/
inductive AusmalenStatus where
  /-- Mietgegenstand nicht von der Prüfung erfasst (keine Wohnung oder Anwendungsbereich offen). -/
  | nichtGeprueft
  /-- Keine Ausmalpflicht oder nur Haftung für übermäßige Abnutzung. -/
  | nichtStarr
  /-- Starre Ausmalpflicht, aber kein Vertragsformblatt (§ 879 Abs 3 ABGB nicht anwendbar). -/
  | keinFormblatt
  /-- Starre Ausmalpflicht im Formblatt, als gröblich benachteiligend gewertet. -/
  | groeblichJa
  /-- Starre Ausmalpflicht im Formblatt, als nicht gröblich benachteiligend gewertet. -/
  | groeblichNein
  /-- Starre Ausmalpflicht im Formblatt, Gröblichkeit offen. -/
  | groeblichOffen
  deriving DecidableEq, Repr

/-- Die Einordnung der Ausmalpflicht aus denselben Feldern wie `ausmalenOffen`. -/
def ausmalenStatus (v : Vertrag) : AusmalenStatus :=
  if !(v.objekt.wohnung && (zuP2 v).isSome) then .nichtGeprueft
  else if !v.ausmalen.starr then .nichtStarr
  else if !v.formblatt then .keinFormblatt
  else match v.wertungen.ausmalenGroeblich with
    | .ja => .groeblichJa
    | .nein => .groeblichNein
    | .offen => .groeblichOffen

/-- Text und Prüfer ordnen die offene Gröblichkeitswertung der Ausmalpflicht für jeden Vertrag gleich ein. -/
theorem ausmalenStatus_offen (v : Vertrag) :
    (ausmalenStatus v == .groeblichOffen) = ausmalenOffen v := by
  unfold ausmalenStatus ausmalenOffen
  cases v.objekt.wohnung <;> cases (zuP2 v).isSome <;>
    cases v.ausmalen.starr <;> cases v.formblatt <;>
    cases v.wertungen.ausmalenGroeblich <;> simp

/-- Ein Kostenposten als lesbarer Name. -/
def Kostenposten.text : Kostenposten → String
  | .wasser => "Wasser"
  | .messgeraete => "Messgeräte"
  | .rauchfangKanalUnrat => "Rauchfangkehrung/Kanal/Müll"
  | .beleuchtung => "Beleuchtung"
  | .feuerversicherung => "Feuerversicherung"
  | .haftpflichtLeitungswasser => "Haftpflicht- und Leitungswasserversicherung"
  | .andereVersicherung => "andere Versicherung"
  | .verwaltung => "Verwaltung"
  | .hausbetreuung => "Hausbetreuung"
  | .oeffentlicheAbgaben => "öffentliche Abgaben"
  | .reparaturruecklage => "Reparaturrücklage"
  | .instandhaltungHaus => "Instandhaltung des Hauses"
  | .sonstige s => s

/-- Ja oder nein als Text. -/
def jaNein (b : Bool) : String := if b then "ja" else "nein"

/-- Eine Monatszahl mit richtiger Einzahl oder Mehrzahl („1 Monat“, „24 Monate“). -/
def monateText (n : Nat) : String := s!"{n} {if n == 1 then "Monat" else "Monate"}"

/-- Wie der Mietgegenstand entstanden ist (§ 1 Abs 4 Z 2, 2a MRG), in Worten. -/
def entstehungText : MRG.Anwendungsbereich.Entstehung → String
  | .imGebaeude => "im Gebäude selbst"
  | .dachbodenausbauOderAufbau => "durch Dachbodenausbau oder Aufbau"
  | .dachbodenMitAusbauabrede => "unausgebauter Dachboden mit Ausbauabrede"
  | .zubau => "durch Zubau"

/-- Die Tatsachen zum Mietgegenstand, alle Felder von `MRG.Anwendungsbereich.Objekt` (die `bereich` liest) außer `vertragsschluss`, das `bereich` durch den Abschlusstag ersetzt. -/
def objektText (o : MRG.Anwendungsbereich.Objekt) : String :=
  let befristet := match o.befristetMonate with
    | some m => s!"Befristung nach Abs 2 Z 3: {monateText m}"
    | none => "keine Befristung nach Abs 2 Z 3"
  s!"Mietgegenstand (§ 1 MRG): Raummiete {jaNein o.raummiete}; Wohnung {jaNein o.wohnung}; " ++
  s!"im Betrieb eines Beherbergungs-, Garagierungs- oder ähnlichen Unternehmens vermietet {jaNein o.betriebsRaum} (Abs 2 Z 1); " ++
  s!"sozialpädagogisch betreutes Wohnen {jaNein o.karitativ} (Z 1a); Dienstwohnung {jaNein o.dienstwohnung} (Z 2); " ++
  s!"{befristet}; Kategorie A oder B {jaNein o.kategorieAB}; berufsbedingte Zweitwohnung {jaNein o.berufszweitwohnung}; " ++
  s!"Freizeit-Zweitwohnung {jaNein o.freizeitzweitwohnung} (Z 4); gewöhnlicher Aufenthalt anderswo {jaNein o.gewoehnlicherAufenthaltAnderswo}; " ++
  s!"{o.selbstaendigeObjekte} selbständige Objekte im Gebäude (Z 5), davon Geschäftsräume: {o.geschaeftsraeume}; gemeinnützige Bauvereinigung {jaNein o.gemeinnuetzigeBauvereinigung} (Abs 3); " ++
  s!"Baubewilligung des Gebäudes {datumTextLang o.baubewilligungGebaeude}; öffentliche Mittel {jaNein o.oeffentlicheMittel}; " ++
  s!"entstanden {entstehungText o.entstehung}; Baubewilligung des Ausbaus {datumTextLang o.baubewilligungAusbau}; " ++
  s!"Wohnungseigentum {jaNein o.wohnungseigentum}; Wirtschaftspark {jaNein o.wirtschaftspark} (Abs 5)."

/-- Die Angaben zur Ausstattung (§ 15a MRG), alle Felder von `MRG.Mietzins.Ausstattung`. -/
def ausstattungText (a : MRG.Mietzins.Ausstattung) : String :=
  s!"Ausstattung (§ 15a MRG): Nutzfläche {a.nutzflaecheM2} m²; brauchbar {jaNein a.brauchbar}; Standardräume {jaNein a.standardRaeume}; " ++
  s!"Heizung {jaNein a.heizung}; Warmwasser {jaNein a.warmwasser}; Wasser im Inneren {jaNein a.wasserImInneren}; " ++
  s!"Klosett im Inneren {jaNein a.wcImInneren}; Wasser und Klosett brauchbar {jaNein a.wasserWcBrauchbar}."

/-- Die Fälle der freien Zinsvereinbarung (§ 16 Abs 1 MRG), alle Felder von `MRG.Mietzins.Abs1Lage`. -/
def abs1Text (l : MRG.Mietzins.Abs1Lage) : String :=
  s!"Freie Zinsvereinbarung (§ 16 Abs 1 MRG): nicht zu Wohnzwecken {jaNein l.nichtWohnzweck} (Z 1); Neubau nach 1945 {jaNein l.neubauNach1945} (Z 2); " ++
  s!"Denkmalschutz mit Eigenmitteln {jaNein l.denkmalMitEigenmitteln} (Z 3); binnen sechs Monaten neu vermietet {jaNein l.neuvermietet6Monate} (Z 4); " ++
  s!"spätere schriftliche Vereinbarung {jaNein l.spaetereSchriftlicheVereinbarung} (Z 5)."

/-- Die Zu- und Abschläge (§ 16 Abs 2 bis 4 MRG, je Quadratmeter und Monat), alle Felder von `MRG.Mietzins.Zuschlaege`. -/
def zuschlaegeText (z : MRG.Mietzins.Zuschlaege) : String :=
  s!"Zu- und Abschläge je m² (§ 16 Abs 2 bis 4 MRG): sonstige Zuschläge {euro z.sonstigeZuschlaege}; sonstige Abschläge {euro z.sonstigeAbschlaege}; " ++
  s!"Lagezuschlag begehrt {euro z.lagezuschlagBegehrt}; Lageabstrich {euro z.lageabstrich}; " ++
  s!"Lage besser als durchschnittlich {jaNein z.lageBesserAlsDurchschnitt}; Umstände schriftlich bekanntgegeben {jaNein z.lageSchriftlichBekanntgegeben}; " ++
  s!"Differenz der Grundkostenanteile {euro z.grundkostenDifferenz}."

/-- Die Höchstbeträge der Kategorie D (§ 16 Abs 5 MRG), beide Felder von `MRG.Mietzins.KategorieD`. -/
def katDText (d : MRG.Mietzins.KategorieD) : String :=
  s!"Kategorie D (§ 16 Abs 5 MRG), Höchstbetrag je m²: unbrauchbar {euro d.grundbetrag}, brauchbar {euro d.brauchbarBetrag}."

/-- Eine Ablösevereinbarung als Text (alle relevanten Felder samt Wertungen). -/
def abloeseText (a : MRG.Abloese.Vereinbarung) : String :=
  match a.art with
  | .uebernahmeAbloese =>
      s!"Übernahmeablöse {euro a.leistung} (Gegenleistung {euro a.gegenleistung}, Übersiedlungskosten {euro a.uebersiedlungskosten}, § 10-Ersatz {euro a.ersatzNachParagraph10})"
  | .kuendigungsgrundVerzicht =>
      s!"Entgelt für Kündigungsgrundverzicht {euro a.leistung} (bei Abschluss für Z 4/6: {if a.beiAbschlussFuerZ4oderZ6 then "ja" else "nein"}, Umstände nachgewiesen: {if a.umstaendeNachgewiesen then "ja" else "nein"}, Monatsmietzins {euro a.hauptmietzinsMonat})"
  | .vermittlungsentgelt =>
      s!"Vermittlungsentgelt {euro a.leistung} (offenbar übermäßig: {wertungText a.offenbarUebermaessig})"
  | .auftragsvermittlung =>
      s!"Auftragsvermittlungsentgelt {euro a.leistung}"
  | .sittenwidrigeLeistung =>
      s!"sonstige Leistung {euro a.leistung} (gegen die guten Sitten: {wertungText a.gegenDieGutenSitten})"

/-- Das Formular als Text, erzeugt direkt aus den Feldern von `Vertrag` (Issue #903). Jedes Feld, das die Prüfung
    liest, kommt im Text vor; die Ausmalpflicht verwendet dieselbe Einordnung wie `ausmalenOffen`
    (`ausmalenStatus_offen`). -/
def formularText (titel : String) (v : Vertrag) : String :=
  let mietobjektText :=
    match v.mietobjekt with
    | some s => s!"{s}"
    | none => "nicht angegeben"
  let zinsText :=
    let miete := match v.zins.mietzinsCent with | some c => s!"{euro c} monatlich netto" | none => "nicht angegeben"
    let rw := match v.zins.richtwertCent with | some c => s!"Richtwert {euro c}/m²" | none => "ohne Richtwertangabe"
    let lage :=
      if v.zins.zuschlaege.lagezuschlagBegehrt == 0 then "ohne Lagezuschlag"
      else s!"Lagezuschlag {euro v.zins.zuschlaege.lagezuschlagBegehrt}/m² (" ++
           (if v.zins.zuschlaege.lageSchriftlichBekanntgegeben then "schriftlich bekanntgegeben" else "nicht schriftlich bekanntgegeben") ++ ")"
    let unbefr :=
      match v.zins.unbefristeterZinsAusgewiesenCent with
      | some c => s!"unbefristeter Zins ausgewiesen: {euro c}"
      | none => "unbefristeter Zins nicht ausgewiesen"
    s!"{miete} ({v.zins.ausstattung.nutzflaecheM2} m², {rw}, {lage}, {unbefr})."
  let dauerText :=
    match v.dauer with
    | none => "nicht angegeben."
    | some .unbefristet => "unbefristet."
    | some (.befristet m schr verz frist) =>
        s!"befristet auf {monateText m} ({if schr then "schriftlich" else "nicht schriftlich"}); Kündigungsverzicht der Mieterin {monateText verz}, Kündigungsfrist {monateText frist}."
  let kuendText :=
    if v.vermieterKuendigtOhneGrund then "Die Vermieterin kann den Vertrag jederzeit ohne Angabe von Gründen kündigen."
    else "Die Vermieterin kündigt nur aus wichtigen Gründen (§ 30 MRG)."
  let kautionText :=
    match v.kaution with
    | none => "keine Kaution vereinbart."
    | some k =>
        let anl := match k.veranlagung with
          | .fruchtbringendMitZinsen => "fruchtbringend veranlagt mit Zinsen"
          | .unverzinst => "unverzinst"
        s!"{euro k.betragCent}, {anl}."
  let wsText :=
    match v.wertsicherung with
    | .keine => "keine Wertsicherung vereinbart."
    | .gesetzlichesModell => "Wertsicherung nach dem gesetzlichen Modell (§ 1 Abs 2 MieWeG)."
    | .vertraglichAbweichend => "vertraglich abweichende Wertsicherung."
    | .nurNachOben => "Der Zins erhöht sich mit dem Verbraucherpreisindex, er sinkt nie."
  let bkText :=
    if v.betriebskosten.isEmpty then "keine Betriebskosten aufgelistet."
    else s!"{v.betriebskosten.length} Posten: " ++ String.intercalate ", " (v.betriebskosten.map Kostenposten.text) ++ "."
  let thermeText :=
    if v.thermeAufMieter then "Die Erhaltung der mitvermieteten Gastherme trägt die Mieterin."
    else "Die Erhaltung einer mitvermieteten Therme trägt die Vermieterin (§ 3 Abs 2 Z 2a MRG)."
  let ausmalenText :=
    let klausel := match v.ausmalen with
      | .keine => "Keine Ausmalpflicht vereinbart"
      | .uebermaessigeAbnutzung => "Haftung nur für übermäßige Abnutzung"
      | .pauschalBeiRueckgabe => "Die Mieterin hat bei Rückgabe die Wände pauschal auszumalen"
      | .regelmaessigWaehrendMiete m => s!"Die Mieterin hat die Wände alle {monateText m} auszumalen"
    let status := match ausmalenStatus v with
      | .nichtGeprueft => " (nicht im Prüfbereich)"
      | .nichtStarr => ""
      | .keinFormblatt => " (kein Formblatt)"
      | .groeblichJa => " (Wertung gröblich benachteiligend: ja)"
      | .groeblichNein => " (Wertung gröblich benachteiligend: nein)"
      | .groeblichOffen => " (Wertung gröblich benachteiligend: offen)"
    klausel ++ status ++ "."
  let errichtungText :=
    if v.vertragserrichtungCent == 0 then "Die Mieterin trägt keine Kosten der Vertragserrichtung."
    else s!"Die Mieterin trägt die Kosten der Vertragserrichtung ({euro v.vertragserrichtungCent})."
  let zmText :=
    if v.verzichtZinsminderung then "Die Mieterin verzichtet auf Zinsminderung bei Unbrauchbarkeit."
    else "Das Recht auf Zinsminderung (§ 1096 ABGB) bleibt unberührt."
  let abloesenText :=
    if v.abloesen.isEmpty then "Keine Ablösevereinbarung."
    else s!"{v.abloesen.length} {if v.abloesen.length == 1 then "Vereinbarung" else "Vereinbarungen"}: " ++
         String.intercalate "; " (v.abloesen.map abloeseText) ++ "."
  let transpText :=
    s!"Formblattklauseln: {if v.formblatt then "Vertragsformblatt/AGB" else "Einzelvertrag"}; Transparenz-Wertung (intransparent): {wertungText v.wertungen.intransparent}."
  String.intercalate "\n"
    [s!"MIETVERTRAG ({titel}, am {datumTextLang v.abschluss})",
     s!"Parteien: Vermieterin {if v.vermieterUnternehmer then "Unternehmerin" else "keine Unternehmerin"}, Mieterin {if v.mieterVerbraucher then "Verbraucherin" else "keine Verbraucherin"}. Anwendungsbereich: {bereichText (bereich v)} ({if v.objekt.wohnung then "Wohnung" else "keine Wohnung"}).",
     objektText v.objekt,
     s!"1. Mietgegenstand: {mietobjektText}.",
     s!"2. Hauptmietzins: {zinsText}",
     ausstattungText v.zins.ausstattung,
     abs1Text v.zins.abs1,
     zuschlaegeText v.zins.zuschlaege,
     katDText v.zins.katD,
     s!"3. Dauer: {dauerText}",
     s!"4. Kündigung: {kuendText}",
     s!"5. Kaution: {kautionText}",
     s!"6. Wertsicherung: {wsText}",
     s!"7. Betriebskosten: {bkText}",
     s!"8. Erhaltung: {thermeText}",
     s!"9. Ausmalen: {ausmalenText}",
     s!"10. Vertragserrichtung: {errichtungText}",
     s!"11. Zinsminderung: {zmText}",
     s!"12. Ablöse: {abloesenText}",
     s!"14. Transparenz: {transpText}"]

/-- Ein Dokumenttext mit Überschrift für die Ausgabe, die nur der Schnappschuss prüft (nicht die Webseite). -/
def zusatzText (titel : String) (v : Vertrag) : String :=
  s!"ZUSATZ-SCHNAPPSCHUSS: {titel}\n{formularText titel v}"

/-- **Der zulässige Mustervertrag:** gleicher Sachverhalt, aber fünf Jahre befristet, zulässige Klauseln.
    Angenommen (Wertung des Prüfers, mit `nein` entschieden): Die Formblattklauseln sind transparent (§ 6 Abs 3 KSchG,
    `intransparent := .nein`); die Gröblichkeit einer starren Ausmalpflicht bleibt `offen`, weil der Vertrag keine
    starre Ausmalpflicht enthält. -/
def musterVertrag : Vertrag :=
  { abschluss := ⟨2026, 3, 1⟩
    vermieterUnternehmer := true
    mieterVerbraucher := true
    mietobjekt := some "Wien, Top 12, 60 m² (Gründerzeithaus, Baubewilligung 1890)"
    zins := zinsAltbauWien 47500
    dauer := some (.befristet 60 true 12 3)
    kaution := some ⟨142500, .fruchtbringendMitZinsen⟩
    wertsicherung := .gesetzlichesModell
    betriebskosten := [.wasser, .rauchfangKanalUnrat, .beleuchtung, .feuerversicherung, .hausbetreuung,
      .oeffentlicheAbgaben]
    ausmalen := .uebermaessigeAbnutzung
    abloesen := [{ art := .uebernahmeAbloese, leistung := 150000, gegenleistung := 150000 }]
    wertungen := { intransparent := .nein }
    nummern := formularNummern }

#eval IO.println (formularText "erfundenes Formular, Wien" beispielVertrag)
#eval IO.println (bericht "Mietvertrag Top 12 mit Mängeln (Beispielvertrag)" beispielVertrag)
#eval IO.println (bericht "Mustervertrag Top 12 (zulässig)" musterVertrag)
#eval IO.println (bericht "Beispielvertrag, Abschluss am 31. 12. 2025 (alte Rechtslage)"
  { beispielVertrag with abschluss := ⟨2025, 12, 31⟩ })

-- NUR SCHNAPPSCHUSS: Ab hier steht die Ausgabe nicht auf der Webseite (site/build.py schneidet sie ab), sie hält nur
-- die Zweige von `formularText` im Schnappschuss fest.
#eval IO.println (zusatzText "Mustervertrag (zulässig)" musterVertrag)
#eval IO.println (zusatzText "Einzelvertrag, starre Ausmalintervalle, Kündigungsgrundverzicht, Zweitwohnung"
  { musterVertrag with
      formblatt := false, ausmalen := .regelmaessigWaehrendMiete 1,
      dauer := some (.befristet 36 true 1 1),
      objekt := { befristetMonate := some 6, kategorieAB := true, entstehung := .zubau, wirtschaftspark := true },
      abloesen := [{ art := .kuendigungsgrundVerzicht, leistung := 200000, beiAbschlussFuerZ4oderZ6 := true,
                     hauptmietzinsMonat := 47500 }] })
#eval IO.println (zusatzText "Unbefristet, ohne Kaution/Ablöse, offene Wertungen"
  { musterVertrag with
      abschluss := ⟨2026, 1, 15⟩, vermieterUnternehmer := false, dauer := some .unbefristet,
      kaution := none, wertsicherung := .keine, betriebskosten := [], ausmalen := .pauschalBeiRueckgabe,
      abloesen := [], wertungen := {} })
#eval IO.println (zusatzText "Fehlende Pflichtangaben und offene Vermittlungsablöse"
  { musterVertrag with
      mietobjekt := none, dauer := none,
      zins := { musterVertrag.zins with mietzinsCent := none, richtwertCent := none, unbefristeterZinsAusgewiesenCent := none },
      abloesen := [{ art := .vermittlungsentgelt, leistung := 100000, offenbarUebermaessig := .offen }] })

/-! ## Die Beispiele als Theoreme -/

/-- **Frage und Antwort zum Mustervertrag:** Der zulässige Mustervertrag hat keinen Mangel, also einen
    leeren Bericht, und keine offene Wertung (`zulaessigWertung` ist `ja`). Angenommen (im Mustervertrag):
    die Formblattklauseln sind transparent (`intransparent := .nein`). -/
theorem muster_zulaessig : maengel musterVertrag = [] ∧ befunde musterVertrag = [] ∧
    zulaessigWertung musterVertrag = .ja := by
  decide

/-- Das Formular mit Mängeln hat vierzehn Mängel, darunter die unten genannten. -/
theorem beispiel_vierzehn_befunde : (befunde beispielVertrag).length = 14 := by
  decide

set_option maxRecDepth 20000 in
/-- Issue #109, beide Richtungen: Vertragserrichtungskosten (480 Euro, gezahlt am 1. 3. 2026, § 27 Abs 1 Z 1
    MRG) verjähren nach § 27 Abs 3 Satz 3 MRG in zehn Jahren, der letzte Tag ist der 1. 3. 2036; Betriebskosten
    außerhalb des Katalogs (§§ 15 bis 26) verjähren dagegen in drei Jahren, der letzte Tag ist der 1. 3. 2029. -/
example :
    (fristen { beispielVertrag with abschluss := ⟨2026, 3, 1⟩, vertragserrichtungCent := 48000 }
        .vertragserrichtungskosten).map (fun f => (f.jahre, f.ende)) = [(10, some ⟨2036, 3, 1⟩)] ∧
    (fristen { beispielVertrag with abschluss := ⟨2026, 3, 1⟩ }
        .betriebskostenAusserhalbKatalog).map (fun f => (f.jahre, f.ende)) = [(3, some ⟨2029, 3, 1⟩)] := by
  decide

/-- Die Mängel des Formulars im Einzelnen (in der Reihenfolge des Berichts). -/
theorem beispiel_maengel :
    maengel beispielVertrag =
      [.mieterKuendigungsrechtEingeschraenkt, .vermieterKuendigungUnzulaessig, .kautionNichtFruchtbringend,
       .thermeUeberwaelzung, .betriebskostenAusserhalbKatalog, .vertragserrichtungskosten,
       .zinsminderungsverzicht, .ausmalpflichtNichtig, .klauselIntransparent,
       .hauptmietzinsUeberHoechstzins, .einseitigeWertsicherung, .wertsicherungWeichtAb,
       .befristungZuKurz, .abloeseVerboten] := by
  decide

/-- **Der Zins im Beispiel:** Die Befristung von 48 Monaten wirkt nicht (zu kurz, § 29 Abs 1 Z 3 lit b
    MRG), daher gibt es (nach der Lesart des Prüfers, siehe Spannungen) keinen Abschlag; der Höchstzins ist
    634,20 Euro, und die Mehrzahlung beträgt 45,80 Euro im Monat. Nach der anderen Lesart (Abschlag schon bei
    vereinbarter Befristung) wären es 475,65 Euro Höchstzins und 204,35 Euro Mehrzahlung. -/
theorem beispiel_zins :
    befristungWirksam beispielVertrag = false ∧
    Pruefungen.Mietzins.hoechst (zuP9 beispielVertrag) false = some 63420 ∧
    Pruefungen.Mietzins.hoechst (zuP9 beispielVertrag) true = some 47565 := by
  decide

/-- **Gleicher Vertrag nach altem Recht:** Am 31. Dezember 2025 geschlossen, ist die Befristung von
    48 Monaten lang genug (drei Jahre), es gibt also keinen Mangel zur Dauer; der Abschlag nach § 16 Abs 7
    MRG wird nun angesetzt (Höchstzins 475,65 Euro) und der Mehrbetrag steigt auf 204,35 Euro. -/
theorem beispiel_alte_rechtslage :
    befristungWirksam { beispielVertrag with abschluss := ⟨2025, 12, 31⟩ } = true ∧
    Mangel.befristungZuKurz ∉ maengel { beispielVertrag with abschluss := ⟨2025, 12, 31⟩ } ∧
    Pruefungen.Mietzins.hoechst (zuP9 { beispielVertrag with abschluss := ⟨2025, 12, 31⟩ }) true
      = some 47565 := by
  decide

/-- **Die Beispiele der Prüfung 2:** (a) Der Muster-Mietvertrag der Prüfung 2 (fünf Jahre, zweiseitige
    Wertsicherung) ist als strukturierter Vertrag mängelfrei, (b) die vier Jahre beim Unternehmer sind zu
    kurz, beim privaten Vermieter nicht, (c) der Klassiker aus Ausmalen, Therme und Vertragserrichtung
    findet alle drei Mängel (§ 3 Abs 2 Z 2a, RS0112440, RS0020760), (d) die einseitige Wertsicherung mit
    24 Monaten Verzicht findet beide Mängel der Prüfung 2 und dazu die Abweichung vom Modell des
    Mieten-Wertsicherungsgesetzes aus Prüfung 9. Angenommen (Wertung des Prüfers, mit `ja` entschieden): Die starre
    Ausmalpflicht in (c) benachteiligt gröblich (§ 879 Abs 3 ABGB); ohne diese Entscheidung bliebe die Gröblichkeit `offen` und der Mangel
    `ausmalpflichtNichtig` würde nicht gemeldet. -/
theorem beispiele_pruefung2 :
    maengel musterVertrag = [] ∧
    maengel { musterVertrag with dauer := some (.befristet 48 true 12 3) } = [.befristungZuKurz] ∧
    maengel { musterVertrag with vermieterUnternehmer := false, dauer := some (.befristet 48 true 12 3) }
      = [] ∧
    maengel { musterVertrag with thermeAufMieter := true, vertragserrichtungCent := 30000,
                                 ausmalen := .pauschalBeiRueckgabe,
                                 wertungen := { musterVertrag.wertungen with ausmalenGroeblich := .ja } } =
      [.thermeUeberwaelzung, .vertragserrichtungskosten, .ausmalpflichtNichtig] ∧
    maengel { musterVertrag with dauer := some (.befristet 60 true 24 3), wertsicherung := .nurNachOben } =
      [.mieterKuendigungsrechtEingeschraenkt, .einseitigeWertsicherung, .wertsicherungWeichtAb] := by
  decide

/-- **Beispiel (offene Gröblichkeit, AP 177):** Der Mustervertrag (mit angenommener Transparenz `intransparent := .nein`)
    samt pauschaler Ausmalpflicht bei Rückgabe. Entscheidet der Prüfer die Gröblichkeit mit `ja`, ist die Klausel nichtig
    (ein Mangel, nicht zulässig); mit `nein`, ist der Vertrag mängelfrei und zulässig; bleibt sie `offen`, meldet die Prüfung
    keinen Mangel, aber den Hinweis `Hinweis.ausmalenGroeblichOffen`, und `zulaessigWertung` ist `offen` (nicht `ja`:
    „kein Mangel gefunden“ ist hier nicht „zulässig“). -/
theorem beispiel_ausmalen_offen :
    let v : Vertrag := { musterVertrag with ausmalen := .pauschalBeiRueckgabe }
    maengel (v.mitGroeblich .ja) = [.ausmalpflichtNichtig] ∧ zulaessigWertung (v.mitGroeblich .ja) = .nein ∧
    maengel (v.mitGroeblich .nein) = [] ∧ zulaessigWertung (v.mitGroeblich .nein) = .ja ∧
    maengel v = [] ∧ zulaessigWertung v = .offen ∧
    Hinweis.ausmalenGroeblichOffen ∈ hinweise v ∧ Hinweis.ausmalenGroeblichOffen ∉ hinweise (v.mitGroeblich .nein) := by
  decide

/-- **Beispiel (offene Transparenz, AP 177):** Der Mustervertrag (Verbrauchermietvertrag im Formblatt) mit offener
    Transparenzwertung (`intransparent := .offen`). Mit `ja` meldet die Prüfung `klauselIntransparent` (`nein`); mit
    `nein` ist der Vertrag mängelfrei und zulässig (`ja`); bei `offen` meldet sie keinen Mangel, aber den Hinweis
    `Hinweis.transparenzOffen`, und `zulaessigWertung` ist `offen` (nie `ja`). -/
theorem beispiel_intransparent_offen :
    let v : Vertrag := musterVertrag.mitIntransparent .offen
    maengel (v.mitIntransparent .ja) = [.klauselIntransparent] ∧ zulaessigWertung (v.mitIntransparent .ja) = .nein ∧
    maengel (v.mitIntransparent .nein) = [] ∧ zulaessigWertung (v.mitIntransparent .nein) = .ja ∧
    maengel v = [] ∧ zulaessigWertung v = .offen ∧
    Hinweis.transparenzOffen ∈ hinweise v ∧ Hinweis.transparenzOffen ∉ hinweise (v.mitIntransparent .nein) := by
  decide

/-- **Beispiel (offene Ablösewertung, AP 177):** Der Mustervertrag mit einer Vereinbarung nach § 27 Abs 1 Z 3
    (Vermittlungsentgelt mit offener Wertung `offenbarUebermaessig := .offen`): Die Prüfung meldet keinen Mangel,
    aber den Hinweis `Hinweis.abloeseOffen`, und `zulaessigWertung` ist `offen` (nie `ja`). Mit `.ja` wird
    `abloeseVerboten` gemeldet (`nein`), mit `.nein` ist der Vertrag mängelfrei und zulässig (`ja`). -/
theorem beispiel_abloese_offen :
    let vOffen : Vertrag :=
      { musterVertrag with abloesen := [{ art := .vermittlungsentgelt, leistung := 100000 }] }
    let vJa : Vertrag :=
      { musterVertrag with abloesen :=
          [{ art := .vermittlungsentgelt, leistung := 100000, offenbarUebermaessig := .ja }] }
    let vNein : Vertrag :=
      { musterVertrag with abloesen :=
          [{ art := .vermittlungsentgelt, leistung := 100000, offenbarUebermaessig := .nein }] }
    maengel vOffen = [] ∧ zulaessigWertung vOffen = .offen ∧ Hinweis.abloeseOffen ∈ hinweise vOffen ∧
    maengel vJa = [.abloeseVerboten] ∧ zulaessigWertung vJa = .nein ∧
    maengel vNein = [] ∧ zulaessigWertung vNein = .ja ∧ Hinweis.abloeseOffen ∉ hinweise vNein := by
  decide

/-- **Beispiel (was bei offener Wertung feststeht, AP 177):** Das Formular mit seinen Mängeln, aber ohne Entscheidung zur Gröblichkeit
    des Ausmalens: Die Prüfung findet dreizehn Mängel (alle bis auf `ausmalpflichtNichtig`) und das Ergebnis ist schon `nein`; es bleibt
    bei jeder Entscheidung der Wertung `nein` (`zulaessigWertung_nein_bleibt`). Damit sind die Annahmen des Satzes erfüllt. -/
theorem beispiel_formular_nein_trotz_offen :
    let v : Vertrag := beispielVertrag.mitGroeblich .offen
    (maengel v).length = 13 ∧ zulaessigWertung v = .nein ∧ zulaessigWertung (v.mitGroeblich .ja) = .nein ∧
    zulaessigWertung (v.mitGroeblich .nein) = .nein := by
  decide

/-- **Beispiel (was bei offener Transparenz feststeht, `nein`-Seite, AP 177):** Das Formular mit seinen Mängeln, aber
    offener Transparenzwertung: Die Prüfung findet dreizehn Mängel (alle bis auf `klauselIntransparent`), `zulaessigWertung`
    ist schon `nein` und bleibt es bei jeder Entscheidung (`intransparent_bestimmt_bleibt`). -/
theorem beispiel_formular_intransparent_offen :
    let v : Vertrag := beispielVertrag.mitIntransparent .offen
    (maengel v).length = 13 ∧ zulaessigWertung v = .nein ∧ zulaessigWertung (v.mitIntransparent .ja) = .nein ∧
    zulaessigWertung (v.mitIntransparent .nein) = .nein := by
  decide

/-- **Beispiel (`ja`-Seite, Ausmalen, AP 177):** Ohne starre Ausmalpflicht kommt die Wertung nicht ins Spiel: Der
    Mustervertrag (mit angenommener Transparenz `intransparent := .nein`) ist bei offener, bei bejahter und bei verneinter
    Gröblichkeit gleich `ja` (zulässig, keine offene Wertung). -/
theorem beispiel_muster_ja_bleibt :
    zulaessigWertung (musterVertrag.mitGroeblich .offen) = .ja ∧ zulaessigWertung (musterVertrag.mitGroeblich .ja) = .ja ∧
    zulaessigWertung (musterVertrag.mitGroeblich .nein) = .ja := by
  decide

/-- **Beispiel (kein Formblatt, § 879 Abs 3 ABGB nicht anwendbar, AP 177):** Ohne Vertragsformblatt
    (`formblatt := false`) greift § 879 Abs 3 ABGB nicht: Eine pauschale Ausmalpflicht mit
    `ausmalenGroeblich := .offen` löst keinen Hinweis `Hinweis.ausmalenGroeblichOffen` aus, ergibt
    `zulaessigWertung = .ja` und bleibt bei jeder Entscheidung von `ausmalenGroeblich` `ja`. -/
theorem beispiel_kein_formblatt_ausmalen_offen :
    let v : Vertrag :=
      { musterVertrag with formblatt := false, ausmalen := .pauschalBeiRueckgabe,
                           wertungen := { intransparent := .nein, ausmalenGroeblich := .offen } }
    maengel v = [] ∧ zulaessigWertung v = .ja ∧
    Hinweis.ausmalenGroeblichOffen ∉ hinweise v ∧
    zulaessigWertung (v.mitGroeblich .ja) = .ja ∧ zulaessigWertung (v.mitGroeblich .nein) = .ja := by
  decide

/-- **Beispiel (`ja`-Seite, Transparenz, AP 177):** Bei einem privaten Vermieter (kein Verbrauchergeschäft, § 6 Abs 3
    KSchG nicht anwendbar) kommt die Transparenzwertung nicht ins Spiel: Selbst mit `wertungen := {}` (beide Wertungen
    `offen`) ist `zulaessigWertung` bereits `ja` und bleibt es bei jeder Entscheidung von `intransparent`. -/
theorem beispiel_privat_intransparent_ja_bleibt :
    let v : Vertrag := { musterVertrag with vermieterUnternehmer := false, wertungen := {} }
    zulaessigWertung v = .ja ∧ zulaessigWertung (v.mitIntransparent .ja) = .ja ∧
    zulaessigWertung (v.mitIntransparent .nein) = .ja := by
  decide

/-- Der Satz `zulaessigWertung_nein_bleibt` auf das Formular angewendet (Nicht-Leerheit der Annahmen). -/
example : zulaessigWertung ((beispielVertrag.mitGroeblich .offen).mitGroeblich .ja) = .nein :=
  zulaessigWertung_nein_bleibt _ _ rfl (by decide)

/-- `ausmalenGroeblich_bestimmt_bleibt` angewendet (`ja`-Zweig: Mustervertrag ohne starre Ausmalpflicht). -/
example : zulaessigWertung (musterVertrag.mitGroeblich .ja) = zulaessigWertung musterVertrag :=
  ausmalenGroeblich_bestimmt_bleibt musterVertrag .ja rfl (by decide)

/-- `intransparent_bestimmt_bleibt` angewendet (`nein`-Zweig: Beispielformular mit übrigen Mängeln). -/
example : zulaessigWertung ((beispielVertrag.mitIntransparent .offen).mitIntransparent .ja) =
    zulaessigWertung (beispielVertrag.mitIntransparent .offen) :=
  intransparent_bestimmt_bleibt (beispielVertrag.mitIntransparent .offen) .ja rfl (by decide)

/-- `intransparent_bestimmt_bleibt` angewendet (`ja`-Zweig: privater Vermieter, kein Verbrauchergeschäft). -/
example : zulaessigWertung (({ musterVertrag with vermieterUnternehmer := false, wertungen := {} } : Vertrag).mitIntransparent .ja) =
    zulaessigWertung { musterVertrag with vermieterUnternehmer := false, wertungen := {} } :=
  intransparent_bestimmt_bleibt { musterVertrag with vermieterUnternehmer := false, wertungen := {} } .ja rfl (by decide)

/-- `zulaessigWertung_bestimmt_bleibt` angewendet (`nein`-Zweig: beide Wertungen offen im Beispielformular). -/
example : zulaessigWertung { { beispielVertrag with wertungen := {} } with
      wertungen := { intransparent := .ja, ausmalenGroeblich := .ja } } =
    zulaessigWertung { beispielVertrag with wertungen := {} } :=
  zulaessigWertung_bestimmt_bleibt { beispielVertrag with wertungen := {} }
    { intransparent := .ja, ausmalenGroeblich := .ja }
    ⟨Wertung.Wertung.offen_verfeinert _, Wertung.Wertung.offen_verfeinert _⟩ (by decide)

/-- `zulaessigWertung_bestimmt_bleibt` angewendet (`ja`-Zweig: privater Vermieter ohne starre Ausmalpflicht, beide offen). -/
example : zulaessigWertung { { musterVertrag with vermieterUnternehmer := false, wertungen := {} } with
      wertungen := { intransparent := .ja, ausmalenGroeblich := .ja } } =
    zulaessigWertung { musterVertrag with vermieterUnternehmer := false, wertungen := {} } :=
  zulaessigWertung_bestimmt_bleibt { musterVertrag with vermieterUnternehmer := false, wertungen := {} }
    { intransparent := .ja, ausmalenGroeblich := .ja }
    ⟨Wertung.Wertung.offen_verfeinert _, Wertung.Wertung.offen_verfeinert _⟩ (by decide)

/-- **Die Beispiele der Prüfung 9:** der Muster-Mietzins ist zulässig, 650 Euro sind zu hoch, 600 Euro
    vergessen bei Befristung den Abschlag (beim unbefristeten Vertrag wären sie in Ordnung). -/
theorem beispiele_pruefung9 :
    maengel { musterVertrag with zins := zinsAltbauWien 65000 } = [.hauptmietzinsUeberHoechstzins] ∧
    maengel { musterVertrag with zins := zinsAltbauWien 60000 } = [.befristungsabschlagNichtBeachtet] ∧
    maengel { musterVertrag with zins := zinsAltbauWien 60000, dauer := some .unbefristet } = [] := by
  decide

/-- **Jede Klausel lässt sich ersetzen:** Im Beispiel beseitigt die Ersatzklausel genau den Mangel der
    Klauselart; sonst bleibt alles, wie es ist (Beispiel für `ersetze_monoton`). -/
theorem beispiel_ersetzen :
    maengel (ersetze .vertragserrichtung beispielVertrag) =
      (maengel beispielVertrag).filter (· ≠ .vertragserrichtungskosten) ∧
    maengel (ersetze .abloese beispielVertrag) =
      (maengel beispielVertrag).filter (· ≠ .abloeseVerboten) := by
  decide

/-- **Alle Klauseln ersetzt:** Wer jede Klauselart des Formulars (alle dreizehn in `formularNummern`, auch
    die Dauer, die dann unbefristet ist) der Reihe nach durch ihre Ersatzklausel ersetzt, behält als Mangel nur
    noch den Zins (für den es keine Ersatzklausel gibt; als unbefristeter Vertrag ist der Höchstzins
    634,20 Euro, die 680 Euro bleiben darüber). -/
theorem beispiel_alle_ersetzt :
    maengel (formularNummern.foldl (fun v p => ersetze p.1 v) beispielVertrag) =
      [.hauptmietzinsUeberHoechstzins] := by
  decide

end AustrianLawLean.Pruefungen.Mietvertragscheck
