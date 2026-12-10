import AustrianLawLean.BDG.Ruhestand
import AustrianLawLean.AVG.Fristen

/-!
# Landeslehrer: Ruhestand, Korridorpension, Austritt und Wiederaufnahme (§§ 12, 13c, 14, 17, 121j LDG 1984)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Landeslehrer-Dienstrechtsgesetz (LDG 1984, Gesetzesnummer 10008549)
§ 12 (`NOR40205994`), § 13c (`NOR40269702`, in Kraft seit 1. Jänner 2026), § 14 (`NOR12111985`), § 17 (`NOR12111852`), § 121j (`NOR40269704`, Übergang zu § 13c Abs 1).
Alle fünf lauten in den Fassungen vom 2. Jänner 2027, 2. September 2027 und 2. September 2029 gleich (§ 12, § 13c, § 17 mit `--datum` geprüft); eine kundgemachte künftige Fassung gibt es nicht.
Eine Altersgrenze („Übertritt in den Ruhestand“ mit 65) kennt die RIS-Liste der geltenden Bestimmungen des LDG nicht (kein § 13); sie wird nicht modelliert.

Zum Rechtsrahmen (Art 14 Abs 2 B-VG: Gesetzgebung Bund, Vollziehung Länder; weit überwiegend unmittelbar anwendbar, einzelne Grundsatzbestimmungen) siehe `LDG.Ernennung`.

Zitate:
* **§ 12 Abs 1 LDG:** „Der Landeslehrer ist von Amts wegen oder auf seinen Antrag in den Ruhestand zu versetzen, wenn er dauernd dienstunfähig ist.“
* **§ 12 Abs 3 LDG:** „Der Landeslehrer ist dienstunfähig, wenn er infolge seiner gesundheitlichen Verfassung seine dienstlichen Aufgaben nicht erfüllen und ihm kein mindestens gleichwertiger
  Arbeitsplatz zugewiesen werden kann, dessen Aufgaben er nach seiner gesundheitlichen Verfassung zu erfüllen imstande ist und der ihm mit Rücksicht auf seine persönlichen, familiären und
  sozialen Verhältnisse billigerweise zugemutet werden kann.“
* **§ 12 Abs 6 und 7 LDG:** „Die Versetzung in den Ruhestand wird mit Ablauf jenes Monats wirksam, in dem sie rechtskräftig wird. (7) Solange über eine zulässige und rechtzeitige Beschwerde gegen eine
  Versetzung in den Ruhestand nicht entschieden ist, gilt der Landeslehrer als beurlaubt.“
* **§ 12 Abs 8 LDG:** „Eine Versetzung in den Ruhestand nach den Abs. 1 bis 7 ist während einer (vorläufigen) 1. Suspendierung gemäß § 80 oder 2. Dienstenthebung gemäß § 40 des Heeresdisziplinargesetzes
  1985, BGBl. Nr. 294, nicht zulässig.“
* **§ 13c Abs 1 LDG („Korridorpension“):** „Die Landeslehrperson kann durch schriftliche Erklärung, aus dem Dienststand ausscheiden zu wollen, ihre Versetzung in den Ruhestand frühestens mit Ablauf
  des Monats bewirken, in dem sie ihr 63. Lebensjahr vollendet hat, wenn sie zum Zeitpunkt der Wirksamkeit der Versetzung in den Ruhestand eine ruhegenussfähige Gesamtdienstzeit
  (pensionswirksame Zeit) von 504 Monaten aufweist.“
* **§ 13c Abs 2 LDG:** „Die Versetzung in den Ruhestand wird mit Ablauf des Monats wirksam, den die Landeslehrperson bestimmt, frühestens jedoch mit Ablauf des dritten Monats, der der Abgabe der
  Erklärung folgt. Hat die Landeslehrperson keinen oder einen früheren Zeitpunkt bestimmt, so wird die Versetzung in den Ruhestand ebenfalls mit Ablauf des dritten Monats wirksam, der der Abgabe der
  Erklärung folgt.“
* **§ 13c Abs 3 LDG:** „Während einer (vorläufigen) Suspendierung nach § 80 kann eine Erklärung nach Abs. 1 nicht wirksam werden. In diesem Fall wird die Erklärung frühestens mit Ablauf des Monats
  wirksam, in dem die (vorläufige) Suspendierung geendet hat.“
* **§ 13c Abs 4 Satz 1 und 2 LDG:** „Die Erklärung nach Abs. 1 kann frühestens zwölf Monate vor dem beabsichtigten Wirksamkeitstermin der Ruhestandsversetzung abgegeben und bis spätestens einen Monat
  vor ihrem Wirksamwerden widerrufen werden. Diese Frist erhöht sich auf drei Monate für Inhaber von Leiterstellen, die gemäß § 26 neu auszuschreiben sind.“
* **§ 13c Abs 5 LDG:** „Die nach Abs. 1 erforderliche ruhegenussfähige Gesamtdienstzeit verringert sich um die Zeiten der Kindererziehung gemäß § 25a Abs. 3 und 7 Pensionsgesetz 1965 – PG 1965,
  BGBl. Nr. 340/1965, die nicht ruhegenussfähig sind, jedoch um höchstens sechs Monate pro Kind. Sich überlagernde Zeiten der Kindererziehung zählen für jedes Kind gesondert.“
* **§ 121j LDG (Einleitung):** „§ 13c Abs. 1 in der Fassung des Budgetbegleitgesetzes 2025, BGBl. I Nr. 25/2025, ist auf Versetzungen in den Ruhestand durch Erklärung, die nach Ablauf des 31. Dezember
  2025 wirksam werden, so anzuwenden, dass 1. an die Stelle des vollendeten 63. Lebensjahres das in der rechten Spalte genannte Alter (in vollendeten Jahren und Monaten) tritt, wenn die Landeslehrperson
  in dem in der linken Spalte genannten Zeitraum geboren ist“. Die Tabelle ist die des § 243a BDG (Alter 62 Jahre bis 62 Jahre und 10 Monate für Geburten bis 31. 3. 1965; Dienstzeit 480 bis 502
  Monate für Geburten bis 30. 9. 1966), siehe `BDG.Ruhestand.korridorAlterMonate` und `BDG.Ruhestand.korridorDienstzeitMonate`.
* **§ 14 Abs 2 und 3 LDG:** „Die Wiederaufnahme ist nur zulässig, wenn der Landeslehrer das 60. Lebensjahr noch nicht vollendet hat und es wahrscheinlich ist, daß er noch durch mindestens fünf Jahre
  seine dienstlichen Aufgaben versehen kann. (3) Der Landeslehrer hat den Dienst spätestens zwei Wochen nach Rechtskraft des Bescheides, mit dem die Wiederaufnahme in den Dienststand verfügt wird, anzutreten.“
* **§ 17 Abs 1 bis 3 LDG:** „Der Landeslehrer kann schriftlich seinen Austritt aus dem Dienstverhältnis erklären. (2) Die Austrittserklärung wird mit Ablauf des Monates wirksam, den der Landeslehrer
  bestimmt, frühestens jedoch mit Ablauf des Monates, in dem sie abgegeben wurde. Hat der Landeslehrer keinen oder einen früheren Zeitpunkt der Wirksamkeit bestimmt, so wird die Austrittserklärung
  ebenfalls mit Ablauf des Monates wirksam, in dem sie abgegeben wurde. (3) Der Landeslehrer kann die Erklärung nach Abs. 1 bis spätestens einen Monat vor ihrem Wirksamwerden widerrufen. Ein späterer
  Widerruf wird nur wirksam, wenn die Dienstbehörde ausdrücklich zugestimmt hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "LDG 1984 §12" --gericht Vwgh --text` (117 Treffer, die ersten zehn gelesen); `"LDG 1984 §14"` (2 Treffer, alle gelesen): VwGH 86/12/0040: „Es besteht kein Rechtsanspruch des wegen Dienstunfähigkeit (§ 12 Abs 1 Landeslehrer-DienstrechtsG) in den Ruhestand versetzten Landeslehrers, durch Ernennung wieder in den Dienststand aufgenommen zu werden“ (Rechtslage 1986; das Modul prüft nur die Grenzen des Abs 2 und 3); `"LDG 1984 §17"` ergibt 0 Treffer.
Abgefragt (Issue #272, Stand 10. 12. 2026): VwGH-Volltextsuche (OGD-API) „dauernde Dienstunfähigkeit zwei Jahren Prognose“ (76 Treffer); Entscheidungstexte Ra 2016/12/0079, 2010/12/0035 und 2010/12/0004 ganz gelesen; Ra 2017/12/0121, Ra 2016/12/0071, Ra 2019/12/0007, Ra 2023/12/0057 und Ra 2026/12/0030 auf Fristangaben durchsucht. Eine Entscheidung zu einer Prognose von genau zwei Jahren fand sich nicht.
* **VwGH Ra 2016/12/0116 (ECLI:AT:VWGH:2017:RA2016120116.L01):** „Es folgt aus dem unzweideutigen Wortlaut der Bestimmung des § 12 Abs. 6 LDG 1984, dass eine rückwirkende Ruhestandsversetzung mit einem
  Wirksamkeitsbeginn vor der Rechtskraft des angefochtenen Bescheids nicht möglich ist.“ Das Modell kennt deshalb nur den Monatsletzten des Monats der Rechtskraft (`LDG.Ruhestand.versetzung`).
* **VwGH Ra 2016/12/0079 (ECLI:AT:VWGH:2017:RA2016120079.L02; Entscheidungstext JWT_2016120079_20170530L00):** Rechtssatz: „Die maßgebliche Grenze für eine "dauernde" Dienstunfähigkeit liegt bei zwei Jahren“. Das Modell setzt die Grenze bei einer Prognose von
  mindestens 24 Monaten (`LDG.Ruhestand.dauerndAbMonaten`). **Issue #272, teilweise (Stand 10. 12. 2026):** Im Entscheidungstext (Landeslehrerin, § 12 LDG) nannte das Gutachten, „dass innerhalb der nächsten zwei Jahre keine ausreichende
  Stabilität für die berufliche Tätigkeit als Lehrerin erreicht werden könne und eine Kontrolluntersuchung nach zwei Jahren angeregt werde“; die Mitbeteiligte leitete daraus ab, sie sei bis dahin im Krankenstand zu belassen. Der VwGH sah
  die Rechtsfrage als geklärt: „Danach liegt die maßgebliche Grenze für eine "dauernde" Dienstunfähigkeit bei zwei Jahren (siehe das Erkenntnis vom 22. Februar 2011, 2010/12/0004).“ Eine Prognose, dass binnen zwei Jahren
  keine Dienstfähigkeit zu erwarten ist, genügt danach für „dauernd“; das stützt die Lesart „ab 24 Monaten“. Ausdrücklich über „genau 24 Monate“ sagt der VwGH nichts, und er stellt auf die Wahrscheinlichkeit der Wiedererlangung
  innerhalb des Zeitraums ab, nicht auf eine Zahl von Monaten (siehe die beiden folgenden Einträge); das Modell (Prognose als eine Zahl) vereinfacht das.
* **VwGH 2010/12/0035 (22. 2. 2011, Entscheidungstext JWT_2010120035_20110222X00, Oö LBG, wortgleich mit § 14 Abs 1 BDG 1979; Analogie, nicht LDG):** Die Wiedererlangung der Dienstfähigkeit muss „innerhalb dieses Zeitraumes
  [etwa zwei Jahre] zumindest (schlicht) wahrscheinlich sein“; sonst ist die Dienstunfähigkeit „dauernd“. Der Zeitraum folgt aus den Materialien zu § 14 Abs 1 BDG 1979 idF BGBl. Nr. 820/1995 (AB 396 BlgNR 19. GP, 3).
* **VwGH 2010/12/0004 (22. 2. 2011, Rechtssatz JWR_2010120004_20110222X04, § 14 BDG 1979; Analogie, nicht LDG):** „Eine Dienstunfähigkeit, deren Wegfall innerhalb von 18 Monaten absehbar ist, stellt keine "dauernde" dar“; „Die maßgebliche Grenze wird bei zwei Jahren liegen“.
  Entschieden ist damit nur, dass ein Wegfall binnen 18 Monaten keine dauernde Dienstunfähigkeit ist; zwischen 18 und 24 Monaten sagt der Rechtssatz nichts Bestimmtes.
* **VwGH Ro 2019/12/0006 (ECLI:AT:VWGH:2020:RO2019120006.J01):** „Die dauernde Dienstunfähigkeit des Beamten ist in Bezug auf den konkret innegehabten, wirksam zugewiesenen Arbeitsplatz zu prüfen“; weiter:
  „Eine Herabsetzung der Jahresnorm bzw. Lehrverpflichtung aus beliebigem Anlass gemäß § 45 LDG 1984 kann nur über Antrag der Beamtin/des Beamten erfolgen.“ Ohne Antrag ist deshalb von einem Arbeitsplatz mit voller
  Lehrverpflichtung auszugehen (`LDG.Ruhestand.massstabLehrverpflichtung`).
* **VwGH Ra 2022/12/0061 (ECLI:AT:VWGH:2025:RA2022120061.L04):** „Die Beurteilung der Dienstbehörde, ob Dienstfähigkeit vorliegt, ist für das VwG nicht bindend, sondern unterliegt im Beschwerdeverfahren, in dem
  der Dienstbehörde Parteistellung zukommt, einer nachprüfenden Kontrolle durch das VwG.“ Ob dauernde Dienstunfähigkeit vorliegt, ist deshalb Parameter (Wertung auf Befund und Gutachten), nicht Ergebnis des Modells.

## Befunde

* **Ruhestandsversetzung wegen Dienstunfähigkeit (`kein_ruhestand_bei_suspendierung`, `versetzung_wirksam_monatsletzter`):** Sie setzt dauernde Dienstunfähigkeit voraus (Prognose mindestens zwei Jahre
  und kein zumutbarer gleichwertiger Arbeitsplatz), tritt nie während einer (vorläufigen) Suspendierung oder Dienstenthebung ein und wird mit Ablauf des Monats wirksam, in dem sie rechtskräftig wird; bis zur
  Entscheidung über eine zulässige und rechtzeitige Beschwerde gilt der Landeslehrer als beurlaubt.
* **Maßstab Lehrverpflichtung (`massstab_ohne_antrag_voll`):** Geprüft wird der Arbeitsplatz mit der tatsächlichen, nur auf Antrag herabgesetzten Lehrverpflichtung; ohne Antrag die volle.
* **Korridorpension (`korridor_wie_bdg`, `korridor_ldg_grenzen`):** Der LDG-Text und die Übergangstabelle sind die des BDG (§ 15c, § 243a): Wer am 31. 12. 1963 geboren ist, braucht 62 Jahre und 480 Monate, wer am
  1. 1. 1964 geboren ist 62 Jahre und 2 Monate und 482 Monate, wer am 1. 10. 1966 geboren ist 63 Jahre und 504 Monate. Das Modell hat sie vom BDG übernommen; dort stand bis AP 167 für alle Jahrgänge 63 und 504 (berichtigt).
* **Suspendierung (`korridor_nie_vor_suspendierungsende`):** Eine Erklärung wird während einer (vorläufigen) Suspendierung nicht wirksam, frühestens mit Ablauf des Monats, in dem die Suspendierung geendet hat.
* **Austritt (`austritt_nie_vor_abgabemonat`):** Der Austritt wird frühestens mit Ablauf des Monats der Abgabe wirksam; ein früher gewünschter Zeitpunkt ändert das nicht.
* **Wiederaufnahme (`wiederaufnahme_alter_grenze`):** Sie ist nur zulässig, solange das 60. Lebensjahr nicht vollendet ist und die Prognose mindestens fünf weitere Dienstjahre erwarten lässt; der Dienst ist
  spätestens vierzehn Tage nach der Rechtskraft anzutreten.

**Annahmen und Lesarten:**
* Der Widerruf der Erklärung (§ 13c Abs 4, § 17 Abs 3) rechnet nach Monaten (Monatsindex des Wirksamkeitsmonats minus einen beziehungsweise drei, `BDG.Ruhestand.widerrufBisMonat`): Wirksam mit Ablauf 30. 4.,
  Widerruf bis Ablauf März; nach dem Tag gerechnet (30. 4. minus ein Monat gleicher Benennung) wäre der 30. 3. der letzte Tag. Die Lesart ist nicht entschieden. **Issue #276, offen.**
  Abgefragt (Issue #276, Stand 10. 12. 2026): VwGH-Rechtssätze und Entscheidungstexte (Suchworte „Wirksamwerden“, „widerrufen“, „unwiderruflich“, „rückwärts“, „zurückgerechnet“; Normen BDG 1979 § 15 Abs 4, § 15c, LDG 1984 § 13c),
  Justiz und VfGH (Suchwort „rückwärts“), Websuche zu § 32 Abs 2 AVG und zu den Materialien der Novelle (Budgetbegleitgesetz 2025, 137 der Beilagen XXVIII. GP): keine Entscheidung und keine Materialstelle dazu, wie die Frist „bis spätestens einen Monat
  vor ihrem Wirksamwerden“ rückwärts zu zählen ist. Einziger Berührungspunkt ist die Parallelnorm § 15 Abs 4 BDG 1979 (Analogie, nicht bindend für das LDG): VwGH 27. 2. 2014, 2013/12/0213 (Rechtssatz JWR_2013120213_20140227X01, Entscheidungstext JWT_2013120213_20140227X00)
  sagt bei Wirksamkeit mit Ablauf des 31. 1. 2012, die Erklärung sei „nach dem 1. Dezember 2011 unwiderruflich“ geworden; es ging nur um die Schwelle der Übergangsbestimmung § 175 Abs 70 GehG („vor dem 1. Dezember 2011 unwiderruflich“), die Behörde hatte „am 31. Dezember 2011 unwiderruflich“ angenommen. Das passt zu beiden Lesarten, weil der 31. 1. und der 31. 12. zugleich Monatsletzte und Tage gleicher Benennung sind, und entscheidet den Fall eines Wirksamkeitstermins
  mit Ablauf eines kürzeren Monats nicht. § 32 Abs 2 AVG regelt nur vorwärts laufende Fristen.
* Die Zwölf-Monats-Grenze der Erklärung (§ 13c Abs 4 Satz 1) rechnet nach Monaten wie im BDG.
* Dienstunfähigkeit ist durch zwei Angaben des Aufrufers dargestellt (Prognose in Monaten, zumutbarer gleichwertiger Arbeitsplatz). Die Dienstbehörde kann das Ergebnis nicht durch eine Zuweisung auf Zeit abwenden
  (das kennt § 14 Abs 5 BDG, nicht § 12 LDG).
* „Noch nicht vollendet“ (§ 14 Abs 2) nach der Konvention des Repositories (`Grundlagen.Lebensalter`): am Geburtstag ist das Lebensjahr vollendet.
* „Zwei Wochen nach Rechtskraft“ (§ 14 Abs 3): `wiederaufnahme` liefert das rechnerische Fristende, vierzehn Tage nach dem Tag der Rechtskraft (`Grundlagen.Datum.plusTage`), ohne Verschiebung. Die Verschiebung auf den nächsten Werktag rechnet `dienstantrittMitKalender`;
  der Feiertagskalender ist Parameter des Aufrufers. **Issue #271, teilweise (Stand 10. 12. 2026):** Der Dienstantritt ist eine Handlung, die vor Ablauf der Frist vorzunehmen ist. Fällt das Fristende auf einen Samstag, Sonntag oder Feiertag, schließt die Frist nach beiden in Frage kommenden Regeln den nächsten Werktag ein:
  ist sie verfahrensrechtlich, nach § 33 Abs 2 AVG („Fällt das Ende einer Frist auf einen Samstag, Sonntag, gesetzlichen Feiertag, Karfreitag oder 24. Dezember, so ist der nächste Tag, der nicht einer der vorgenannten Tage ist, als letzter Tag der Frist anzusehen.“, NOR40254631); ist sie materiell-rechtlich, nach Art 5 des Europäischen Übereinkommens über die Berechnung von Fristen, BGBl. Nr. 254/1983 (NOR12010626):
  „Fällt jedoch der dies ad quem einer Frist, vor deren Ablauf eine Handlung vorzunehmen ist, auf einen Samstag, Sonntag, gesetzlichen Feiertag oder einen Tag, der wie ein gesetzlicher Feiertag behandelt wird, so wird die Frist dahin verlängert, daß sie den nächstfolgenden Werktag einschließt.“ Das Übereinkommen gilt nach Art 1 Abs 1 für „Fristen auf dem Gebiet des Zivil-, Handels- und Verwaltungsrechts einschließlich des diese Gebiete betreffenden Verfahrensrechts“;
  Österreichs Erklärung nach Art 1 Abs 2 schließt Art 5 nur für Wahlen und für Volksabstimmungen und Volksbegehren aus (NOR40232557). Entscheidungen: VwGH 18. 5. 1995, 95/18/0850 (Rechtssatz JWR_1995180850_19950518X01, Entscheidungstext JWT_1995180850_19950518X00; ebenso 14. 12. 1995, 95/18/0786, JWR_1995180786_19951214X01), zur Frist des § 6 Abs 3 Aufenthaltsgesetz 1992:
  „Da es sich bei der Frist des § 6 Abs. 3 erster Satz Aufenthaltsgesetz um eine materiell-rechtliche Frist handelt […], kommt zwar nicht die nur für verfahrensrechtliche Fristen geltende Bestimmung des § 33 Abs. 2 AVG, wohl aber Art. 5 des Europäischen Übereinkommens über die Berechnung von Fristen […] zur Anwendung“;
  VwGH 7. 4. 1995, 95/02/0014 (JWR_1995020014_19950407X01, JWT_1995020014_19950407X00), zur dreijährigen Frist des § 89a Abs 7 StVO für die Kostenvorschreibung: Das Übereinkommen sei „unmittelbar anwendbar“; endete die Frist an einem Samstag, war die am Montag erfolgte Zustellung rechtzeitig.
  Eine Entscheidung zu einer Frist des LDG gibt es nicht; die Anwendung auf § 14 Abs 3 LDG (Dienstrecht als Verwaltungsrecht, Dienstantritt als Handlung) ist deshalb Analogie zu diesen Entscheidungen und Auslegung des Übereinkommens (VwGH 2008/05/0075, JWR_2008050075_20110215X04, nennt das Übereinkommen „im Bereich des Verwaltungsrechts“ anwendbar). Der Unterschied zwischen beiden Wegen liegt nur im Kalender: Das Übereinkommen kennt die von Österreich notifizierten Feiertage (darunter Karfreitag, nicht der 24. Dezember), § 33 Abs 2 AVG auch den 24. Dezember. **Offen** bleibt, welche der beiden Regeln gilt.
  Abgefragt (Issue #271, Stand 10. 12. 2026): VwGH ris.py judikatur „LDG 1984 §14“ (zwei Treffer), Volltextsuche VwGH „§ 33 AVG materiellrechtliche Frist“ (8 Treffer), Norm „AVG §33“ mit „Beamte“, „Dienstrecht“, „Disziplinar“, Norm „FristberechnungsÜbk Eur“ (21 Treffer); Websuche (nur Wegweiser): keine Entscheidung zu Fristen des Dienstrechts der Landeslehrer.

## Nicht modelliert

* Die Altersgrenze (siehe oben), die Höhe von Ruhegenuss und Abschlägen (Pensionsgesetz 1965), die Zeiten, die zur ruhegenussfähigen Gesamtdienstzeit zählen (`PG 1965`), die Gutachten und die Beweiswürdigung zur Dienstunfähigkeit.
* Der Widerruf nach § 13c Abs 4 Satz 3 und 4 (später nur mit ausdrücklicher Zustimmung; bei Suspendierung jederzeit) und nach § 17 Abs 3 Satz 2, die Auflösung des Dienstverhältnisses nach § 16 und der Austritt während
  eines Disziplinarverfahrens.
* Die Beurlaubung nach § 12 Abs 7 ist nur als Ergebnis ausgewiesen, nicht ihre Dauer und die Bezüge (Gehaltsgesetz); Heeresdisziplinargesetz.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.LDG.Ruhestand

open Grundlagen
open Grundlagen.Datum
open BDG.Ruhestand

/-! ## Versetzung in den Ruhestand wegen Dienstunfähigkeit (§ 12 LDG) -/

/-- Die maßgebliche Grenze für „dauernde“ Dienstunfähigkeit: zwei Jahre (VwGH Ra 2016/12/0079). Lesart: Eine Prognose von mindestens 24 Monaten genügt
    (Issue #272, teilweise: in Ra 2016/12/0079 genügte die Prognose, dass binnen der nächsten zwei Jahre keine Dienstfähigkeit zu erwarten ist; „genau 24 Monate“ ist nicht ausdrücklich entschieden). -/
def dauerndAbMonaten : Nat := 24

/-- Ist die Prognose „dauernd“ im Sinn des § 12 Abs 1 (Prognose in Monaten, Lesart: ab 24 Monaten)? -/
def dauernd (prognoseMonate : Nat) : Bool := decide (dauerndAbMonaten ≤ prognoseMonate)

/-- § 12 Abs 3: Dienstunfähig ist, wer seine Aufgaben nach der Prognose dauernd nicht erfüllen kann und dem kein mindestens gleichwertiger zumutbarer Arbeitsplatz zugewiesen werden kann.
    Baut auf `BDG.Ruhestand.Dienstunfaehigkeit` auf (gleicher Wortlaut wie § 14 Abs 2 BDG). -/
def dienstunfaehigLdg (prognoseMonate : Nat) (gleichwertigerArbeitsplatzZumutbar : Bool) : Bool :=
  dienstunfaehig ⟨dauernd prognoseMonate, gleichwertigerArbeitsplatzZumutbar⟩

/-- Grenze der Dauer: Bei einer Prognose von 23 Monaten liegt keine dauernde Dienstunfähigkeit vor, bei 24 (Lesart) und 25 schon; ein zumutbarer Arbeitsplatz schließt sie immer aus. -/
theorem dauernd_grenze :
    dienstunfaehigLdg 23 false = false ∧ dienstunfaehigLdg 24 false = true ∧ dienstunfaehigLdg 25 false = true ∧
    dienstunfaehigLdg 120 true = false := by
  decide

/-- Das Beispiel aus Issue #272: Bei einer Prognose von genau 24 Monaten (Lesart) liegt „dauernd“ vor, bei 23 Monaten nicht, und auch bei 18 Monaten nicht
    (VwGH 2010/12/0004, Analogie zu § 14 BDG 1979: ein binnen 18 Monaten absehbarer Wegfall ist keine „dauernde“ Dienstunfähigkeit). Nach der Lesart „mehr als 24 Monate“ wäre genau 24 nicht dauernd; das Modell folgt ihr nicht. -/
theorem dauernd_beispiel_issue272 :
    dauernd 18 = false ∧ dauernd 23 = false ∧ dauernd 24 = true ∧ dauernd 25 = true := by
  decide

/-- Der Maßstab der Prüfung (VwGH Ro 2019/12/0006): die tatsächliche, nur auf Antrag herabgesetzte Lehrverpflichtung in Prozent der vollen; ohne Antrag 100. -/
def massstabLehrverpflichtung (herabsetzungBeantragt : Bool) (herabgesetztProzent : Nat) : Nat :=
  if herabsetzungBeantragt then herabgesetztProzent else 100

/-- Befund: Ohne Antrag auf Herabsetzung ist von der vollen Lehrverpflichtung auszugehen, gleich was eine Herabsetzung betragen hätte. -/
theorem massstab_ohne_antrag_voll (p : Nat) : massstabLehrverpflichtung false p = 100 := by
  simp [massstabLehrverpflichtung]

/-- Ergebnis der Prüfung einer Ruhestandsversetzung wegen Dienstunfähigkeit. -/
inductive Versetzung where
  /-- Nicht dienstunfähig im Sinn des § 12 Abs 3: keine Versetzung. -/
  | nichtDienstunfaehig
  /-- Während einer (vorläufigen) Suspendierung oder Dienstenthebung nicht zulässig (Abs 8). -/
  | nichtZulaessigSuspendiert
  /-- Beschwerde anhängig: der Landeslehrer gilt bis zur Entscheidung als beurlaubt, die Versetzung wird noch nicht wirksam (Abs 7). -/
  | beurlaubtBisEntscheidung
  /-- Die Versetzung wird mit Ablauf dieses Tages (Monatsletzter des Monats der Rechtskraft) wirksam (Abs 6). -/
  | wirksamMitAblauf (tag : Datum)
  deriving DecidableEq, Repr

/-- § 12 Abs 1, 6, 7 und 8: Prüfung der Versetzung bei Rechtskraft am `rechtskraft`. -/
def versetzung (prognoseMonate : Nat) (gleichwertigerArbeitsplatzZumutbar suspendiert beschwerdeAnhaengig : Bool) (rechtskraft : Datum) : Versetzung :=
  if !dienstunfaehigLdg prognoseMonate gleichwertigerArbeitsplatzZumutbar then .nichtDienstunfaehig
  else if suspendiert then .nichtZulaessigSuspendiert
  else if beschwerdeAnhaengig then .beurlaubtBisEntscheidung
  else .wirksamMitAblauf (monatsletzter rechtskraft)

/-- Befund: Während einer Suspendierung (oder Dienstenthebung nach dem Heeresdisziplinargesetz) tritt die Versetzung wegen Dienstunfähigkeit nie ein. -/
theorem kein_ruhestand_bei_suspendierung (p : Nat) (g b : Bool) (rk : Datum) (h : dienstunfaehigLdg p g = true) :
    versetzung p g true b rk = .nichtZulaessigSuspendiert := by
  simp [versetzung, h]

/-- Befund: Die Versetzung wirkt nie vor der Rechtskraft: Der Wirksamkeitstag ist der Monatsletzte des Monats der Rechtskraft, also nicht vor dem Tag der Rechtskraft. -/
theorem versetzung_wirksam_monatsletzter (rk : Datum) :
    versetzung 36 false false false rk = .wirksamMitAblauf (monatsletzter rk) := by
  simp [versetzung, dienstunfaehigLdg, dienstunfaehig, dauernd, dauerndAbMonaten]

/-- Beispiele (alle vier Ausgänge): Rechtskraft am 10. 3. 2027 führt zur Wirkung mit Ablauf des 31. 3. 2027; während einer Suspendierung nicht; mit anhängiger Beschwerde ist der Landeslehrer beurlaubt;
    bei Prognose von 12 Monaten (kein „dauernd“) keine Versetzung. -/
example :
    versetzung 36 false false false ⟨2027, 3, 10⟩ = .wirksamMitAblauf ⟨2027, 3, 31⟩ ∧
    versetzung 36 false true false ⟨2027, 3, 10⟩ = .nichtZulaessigSuspendiert ∧
    versetzung 36 false false true ⟨2027, 3, 10⟩ = .beurlaubtBisEntscheidung ∧
    versetzung 12 false false false ⟨2027, 3, 10⟩ = .nichtDienstunfaehig ∧
    versetzung 36 false false false ⟨2028, 2, 10⟩ = .wirksamMitAblauf ⟨2028, 2, 29⟩ := by
  decide

/-! ## Korridorpension (§ 13c LDG mit § 121j) -/

/-- § 13c Abs 1 bis 5 mit § 121j: Prüfung der Erklärung der Korridorpension. Wortlaut und Übergangstabelle sind die des BDG (§ 15c, § 243a); die Rechnung ist `BDG.Ruhestand.korridorpension`
    (Alter nach `BDG.Ruhestand.korridorAlterMonate`, Dienstzeit nach `BDG.Ruhestand.korridorDienstzeitMonate`). -/
def korridorpension (geb : Datum) (gesamtdienstzeit abgabe : Nat) (gewuenscht : Option Nat) (kindererziehungJeKind : List Nat) : Fruehpension :=
  BDG.Ruhestand.korridorpension geb gesamtdienstzeit abgabe gewuenscht kindererziehungJeKind

/-- § 13c Abs 3: Während einer (vorläufigen) Suspendierung kann die Erklärung nicht wirksam werden; sie wird frühestens mit Ablauf des Monats wirksam, in dem die Suspendierung geendet hat.
    `suspendierungEnde` ist der Monatsindex des Monats, in dem sie endet (`none`: keine Suspendierung). Ist die Erklärung noch nicht wirksam (Alter, Dienstzeit), bleibt das Ergebnis. -/
def korridorMitSuspendierung (geb : Datum) (gesamtdienstzeit abgabe : Nat) (gewuenscht : Option Nat) (kindererziehungJeKind : List Nat)
    (suspendierungEnde : Option Nat) : Fruehpension :=
  match korridorpension geb gesamtdienstzeit abgabe gewuenscht kindererziehungJeKind, suspendierungEnde with
  | .wirksam w, some e => .wirksam (max w e)
  | r, _ => r

/-- Befund: Die Korridorpension des LDG rechnet wie die des BDG (gleicher Wortlaut, gleiche Übergangstabelle); ausgewiesen (Definition). -/
theorem korridor_wie_bdg (geb : Datum) (z a : Nat) (g : Option Nat) (l : List Nat) :
    korridorpension geb z a g l = BDG.Ruhestand.korridorpension geb z a g l := rfl

/-- Befund: Die Übergangstabelle an ihren Grenzen im LDG: Geburt 31. 12. 1963 braucht 62 Jahre und 480 Monate, Geburt 1. 1. 1964 62 Jahre und 2 Monate und 482 Monate, Geburt 1. 10. 1966 63 Jahre und
    504 Monate. Der früheste Wirksamkeitsmonat von 31. 12. 1963 (Vollendung 30. 12. 2025) ist der Dezember 2025; also ist wegen § 121j nur noch eine Wirksamkeit ab Jänner 2026 modelliert. -/
theorem korridor_ldg_grenzen :
    korridorpension ⟨1963, 12, 31⟩ 480 (monatsindex ⟨2025, 10, 1⟩) none [] = .wirksam (monatsindex ⟨2026, 1, 1⟩) ∧
    korridorpension ⟨1963, 12, 31⟩ 479 (monatsindex ⟨2025, 10, 1⟩) none [] = .gesamtdienstzeitFehlt 1 ∧
    korridorpension ⟨1964, 1, 1⟩ 481 (monatsindex ⟨2026, 1, 1⟩) none [] = .gesamtdienstzeitFehlt 1 ∧
    korridorpension ⟨1964, 1, 1⟩ 482 (monatsindex ⟨2026, 1, 1⟩) none [] = .wirksam (monatsindex ⟨2026, 4, 1⟩) ∧
    korridorpension ⟨1966, 10, 1⟩ 503 (monatsindex ⟨2029, 6, 1⟩) none [] = .gesamtdienstzeitFehlt 1 ∧
    korridorpension ⟨1966, 10, 1⟩ 504 (monatsindex ⟨2029, 6, 1⟩) none [] = .wirksam (monatsindex ⟨2029, 9, 1⟩) ∧
    korridorpension ⟨1966, 10, 1⟩ 504 (monatsindex ⟨2029, 5, 1⟩) none [] = .alterNochNichtErreicht := by
  decide

/-- Befund: Mit einer Suspendierung wird die Erklärung nie vor dem Ende des Monats wirksam, in dem die Suspendierung geendet hat. -/
theorem korridor_nie_vor_suspendierungsende (geb : Datum) (z a : Nat) (g : Option Nat) (l : List Nat) (e w : Nat)
    (h : korridorMitSuspendierung geb z a g l (some e) = .wirksam w) : e ≤ w := by
  unfold korridorMitSuspendierung at h
  generalize korridorpension geb z a g l = r at h
  cases r <;> simp at h <;> omega

/-- Beispiele (Geburt 15. 5. 1964: 62 Jahre und 4 Monate, 484 Monate; Abgabe Juni 2026, Wirksamkeit September 2026): Eine Suspendierung bis Dezember 2026 verschiebt auf Dezember 2026; endete sie
    schon im August, bleibt es beim September; ohne Suspendierung bleibt es; fehlt die Dienstzeit, bleibt dieses Ergebnis. -/
example :
    korridorMitSuspendierung ⟨1964, 5, 15⟩ 484 (monatsindex ⟨2026, 6, 1⟩) none [] (some (monatsindex ⟨2026, 12, 1⟩)) = .wirksam (monatsindex ⟨2026, 12, 1⟩) ∧
    korridorMitSuspendierung ⟨1964, 5, 15⟩ 484 (monatsindex ⟨2026, 6, 1⟩) none [] (some (monatsindex ⟨2026, 8, 1⟩)) = .wirksam (monatsindex ⟨2026, 9, 1⟩) ∧
    korridorMitSuspendierung ⟨1964, 5, 15⟩ 484 (monatsindex ⟨2026, 6, 1⟩) none [] none = .wirksam (monatsindex ⟨2026, 9, 1⟩) ∧
    korridorMitSuspendierung ⟨1964, 5, 15⟩ 483 (monatsindex ⟨2026, 6, 1⟩) none [] (some (monatsindex ⟨2026, 12, 1⟩)) = .gesamtdienstzeitFehlt 1 := by
  decide

/-- § 13c Abs 4 Satz 1 und 2: Letzter Monat (Monatsindex), in dem die Erklärung ohne Zustimmung widerrufen werden kann: einen Monat vor dem Wirksamwerden, drei Monate bei einer nach § 26 neu auszuschreibenden Leiterstelle.
    Die Rechnung ist `BDG.Ruhestand.widerrufBisMonat`. -/
def widerrufBisMonat (wirksam : Nat) (leiterstelle : Bool) : Nat := BDG.Ruhestand.widerrufBisMonat wirksam leiterstelle

/-- Befund: Die Widerrufsfrist beträgt einen Monat, bei einer auszuschreibenden Leiterstelle drei: Wirksam mit Ablauf Juli 2027 (Monatsindex 7): Widerruf bis Juni, bei Leiterstelle bis April. -/
theorem widerruf_grenzen :
    widerrufBisMonat (monatsindex ⟨2027, 7, 1⟩) false = monatsindex ⟨2027, 6, 1⟩ ∧
    widerrufBisMonat (monatsindex ⟨2027, 7, 1⟩) true = monatsindex ⟨2027, 4, 1⟩ := by
  decide

/-- Beispiel aus Issue #276 in der Monatslesart des Modells: Wirksam mit Ablauf des 30. 4. 2027 (Monatsindex April): Widerruf ohne Zustimmung bis Ablauf März 2027 (nicht nur bis 30. 3.), bei Leiterstelle bis Ablauf Jänner 2027;
    ein Widerruf im April fällt nicht mehr darunter. Die Tageslesart (30. 4. minus ein Monat gleicher Benennung, also 30. 3.) hat das Modell nicht; sie ist ungeprüft. -/
example :
    let april := monatsindex ⟨2027, 4, 1⟩
    widerrufBisMonat april false = monatsindex ⟨2027, 3, 1⟩ ∧ widerrufBisMonat april true = monatsindex ⟨2027, 1, 1⟩ ∧
    ¬ april ≤ widerrufBisMonat april false := by
  decide

/-! ## Austritt (§ 17 LDG) -/

/-- § 17 Abs 2: Der Monat (Monatsindex), mit dessen Ablauf die Austrittserklärung wirksam wird: der bestimmte Monat, frühestens der Monat der Abgabe; ohne oder mit früherem Zeitpunkt der Monat der Abgabe. -/
def austrittWirksamMonat (abgabe : Nat) (bestimmt : Option Nat) : Nat :=
  match bestimmt with
  | none => abgabe
  | some b => max abgabe b

/-- Befund: Der Austritt wird nie vor Ablauf des Monats der Abgabe wirksam, auch wenn ein früherer Zeitpunkt bestimmt wurde; ein späterer bestimmter Monat gilt. -/
theorem austritt_nie_vor_abgabemonat (abgabe : Nat) (b : Option Nat) :
    abgabe ≤ austrittWirksamMonat abgabe b ∧ (∀ x, b = some x → abgabe ≤ x → austrittWirksamMonat abgabe b = x) := by
  cases b <;> simp [austrittWirksamMonat] <;> omega

/-- Beispiele: Abgabe im März 2027: ohne Zeitpunkt, mit früherem (Jänner) und mit dem Abgabemonat wird der Austritt mit Ablauf März wirksam; mit Juni mit Ablauf Juni. -/
example :
    let marz := monatsindex ⟨2027, 3, 1⟩
    austrittWirksamMonat marz none = marz ∧ austrittWirksamMonat marz (some (monatsindex ⟨2027, 1, 1⟩)) = marz ∧
    austrittWirksamMonat marz (some marz) = marz ∧ austrittWirksamMonat marz (some (monatsindex ⟨2027, 6, 1⟩)) = monatsindex ⟨2027, 6, 1⟩ := by
  decide

/-- § 17 Abs 3 Satz 1: Letzter Monat (Monatsindex), in dem der Austritt ohne Zustimmung widerrufen werden kann: einen Monat vor dem Wirksamwerden. -/
def austrittWiderrufBisMonat (wirksam : Nat) : Nat := wirksam - 1

/-- Grenze: Wirksam mit Ablauf März 2027: Widerruf bis Ablauf Februar 2027. -/
example : austrittWiderrufBisMonat (monatsindex ⟨2027, 3, 1⟩) = monatsindex ⟨2027, 2, 1⟩ := by decide

/-! ## Wiederaufnahme in den Dienststand (§ 14 LDG) -/

/-- Ergebnis der Prüfung einer Wiederaufnahme in den Dienststand. -/
inductive Wiederaufnahme where
  /-- Die Wiederaufnahme ist zulässig; der Dienst ist spätestens an diesem Tag anzutreten (Abs 3). -/
  | zulaessig (dienstantrittSpaetestens : Datum)
  /-- Das 60. Lebensjahr ist schon vollendet. -/
  | alterUeberschritten
  /-- Die Prognose lässt weniger als fünf Dienstjahre erwarten. -/
  | prognoseZuKurz
  /-- Die Dienstfähigkeit ist nicht wiedererlangt (Abs 1). -/
  | nichtDienstfaehig
  deriving DecidableEq, Repr

/-- § 14 Abs 1 bis 3: Prüfung der Wiederaufnahme am `stichtag` (Tag der Rechtskraft des Bescheides); `dienstjahreErwartet` die Prognose in vollen Jahren (Wertung, Parameter). -/
def wiederaufnahme (geb stichtag : Datum) (dienstfaehigWieder : Bool) (dienstjahreErwartet : Nat) : Wiederaufnahme :=
  if !dienstfaehigWieder then .nichtDienstfaehig
  else if vollendetAmAnfang geb stichtag 60 then .alterUeberschritten
  else if dienstjahreErwartet < 5 then .prognoseZuKurz
  else .zulaessig (plusTage stichtag 14)

set_option maxRecDepth 100000 in
/-- Grenze des Alters: Wer am Tag der Rechtskraft den 60. Geburtstag hat (geboren 10. 3. 1967, Rechtskraft 10. 3. 2027), hat das Lebensjahr nach der Konvention des Repositories schon vollendet;
    am Vortag (9. 3. 2027) nicht; bei fünf Jahren Prognose genügt, bei vier nicht. Dienstantritt: vierzehn Tage nach der Rechtskraft. -/
theorem wiederaufnahme_alter_grenze :
    wiederaufnahme ⟨1967, 3, 10⟩ ⟨2027, 3, 10⟩ true 5 = .alterUeberschritten ∧
    wiederaufnahme ⟨1967, 3, 10⟩ ⟨2027, 3, 9⟩ true 5 = .zulaessig ⟨2027, 3, 23⟩ ∧
    wiederaufnahme ⟨1967, 3, 10⟩ ⟨2027, 3, 9⟩ true 4 = .prognoseZuKurz ∧
    wiederaufnahme ⟨1967, 3, 10⟩ ⟨2027, 3, 9⟩ false 5 = .nichtDienstfaehig := by
  decide

/-- Das Datum, an dem eine Frist mit rechnerischem Fristende `ende` tatsächlich endet, wenn sie auf den nächsten Werktag verschoben wird: der nächste Tag, der nicht Samstag, Sonntag oder ein freier Tag des Kalenders `k` ist
    (`AVG.Fristen.verschiebe`; § 33 Abs 2 AVG, Art 5 des Europäischen Fristenberechnungsübereinkommens). Ist `ende` ein Werktag, bleibt es. -/
def fristendeNachKalender (k : AVG.Fristen.Kalender) (ende : Datum) : Datum :=
  Grundlagen.Datum.ofTag (AVG.Fristen.verschiebe k AVG.Fristen.maxVerschiebung ende.toTag)

/-- § 14 Abs 3 mit Verschiebung: Der Dienst ist spätestens zwei Wochen nach Rechtskraft anzutreten; fällt das rechnerische Ende (14 Tage nach dem Tag der Rechtskraft) auf einen Samstag, Sonntag oder Feiertag, ist der nächste Werktag der letzte Tag
    (Issue #271: § 33 Abs 2 AVG oder Art 5 des Übereinkommens, siehe Kopf; der Kalender ist Parameter). -/
def dienstantrittMitKalender (k : AVG.Fristen.Kalender) (stichtag : Datum) : Datum :=
  fristendeNachKalender k (plusTage stichtag 14)

set_option maxRecDepth 100000 in
/-- Beispiel aus Issue #271 (Kalender 2026 und 2027): Rechtskraft am Sonntag, 7. 3. 2027: rechnerisches Ende Sonntag, 21. 3. 2027, letzter Tag Montag, 22. 3. 2027. Rechtskraft Montag, 15. 3. 2027: rechnerisch der Ostermontag, 29. 3. 2027, letzter Tag Dienstag, 30. 3.
    Gegenproben: Rechtskraft Freitag, 5. 3. 2027: Ende Freitag, 19. 3. 2027, keine Verschiebung; das rechnerische Ende bleibt in `wiederaufnahme` unverschoben. -/
theorem dienstantritt_verschiebung :
    dienstantrittMitKalender AVG.Fristen.kalender2026 ⟨2027, 3, 7⟩ = ⟨2027, 3, 22⟩ ∧
    dienstantrittMitKalender AVG.Fristen.kalender2026 ⟨2027, 3, 15⟩ = ⟨2027, 3, 30⟩ ∧
    dienstantrittMitKalender AVG.Fristen.kalender2026 ⟨2027, 3, 5⟩ = ⟨2027, 3, 19⟩ ∧
    wiederaufnahme ⟨1980, 1, 1⟩ ⟨2027, 3, 7⟩ true 5 = .zulaessig ⟨2027, 3, 21⟩ := by
  decide

end AustrianLawLean.LDG.Ruhestand
