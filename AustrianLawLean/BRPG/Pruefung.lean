import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Berufsreifeprüfung: Teilprüfungen, Entfall, Anerkennung, Wiederholung und Gesamtbeurteilung (§§ 3, 6, 7, 8b, 9 BRPG)

Fassung: RIS, geltende Fassung am 13. Dezember 2026, Berufsreifeprüfungsgesetz, BGBl. I Nr. 68/1997, zuletzt
geändert durch BGBl. I Nr. 2/2026 (Gesetzesnummer `10010064`). § 3 (`NOR40192069`), § 6 (`NOR40197022`), § 7
(`NOR40192072`), § 8b (`NOR40275531`), § 9 (`NOR40192074`), § 4 Abs 3a (`NOR40192070`).

Zitate:
* **§ 3 Abs 1 BRPG (Auszug):** „Die Berufsreifeprüfung umfaßt folgende Teilprüfungen: 1. Deutsch: […] 2. Mathematik
  (bzw. Mathematik und angewandte Mathematik): eine viereinhalbstündige schriftliche Klausurarbeit mit den
  Anforderungen einer Reifeprüfung einer höheren Schule und eine allfällige mündliche Kompensationsprüfung; 3. Lebende
  Fremdsprache: nach Wahl des Prüfungskandidaten eine fünfstündige schriftliche Klausurarbeit oder eine mündliche
  Prüfung mit den Anforderungen einer Reifeprüfung einer höheren Schule; 4. Fachbereich: […]“
* **§ 3 Abs 2 BRPG:** „Die Prüfung gemäß Abs. 1 Z 3 bzw. Abs. 1 Z 4 und Abs. 3 Z 2 entfällt für Personen, die eine
  nach Inhalt, Prüfungsform, Prüfungsdauer und Niveau gleichwertige Prüfung erfolgreich abgelegt haben. Der zuständige
  Bundesminister hat durch Verordnung jene Meister-, Befähigungs- und sonstigen Prüfungen festzulegen, die diesen
  Anforderungen entsprechen.“
* **§ 4 Abs 3a BRPG:** „Bei negativer Beurteilung der schriftlichen Klausurarbeiten gemäß § 3 Abs. 1 Z 2 ist der
  Prüfungskandidat oder die Prüfungskandidatin auf Antrag im selben Prüfungstermin zu einer zusätzlichen mündlichen
  Kompensationsprüfung zuzulassen.“
* **§ 6 Abs 1a BRPG:** „Die Teilprüfungen der Berufsreifeprüfung sind – unbeschadet des § 3 Abs. 1 Z 2 in der Fassung
  des Bundesgesetzes BGBl. I Nr. 97/2015 und des § 6 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 32/2011 –
  innerhalb von fünf Jahren, gerechnet vom Zeitpunkt der Zulassung (§ 4 Abs. 4), nach den zu diesem Zeitpunkt
  geltenden Lehrplan- und Prüfungsvorschriften, danach nach den jeweils geltenden Vorschriften abzulegen.“
* **§ 7 Abs 1 Satz 2 BRPG:** „Die Beurteilungsstufen sind: „Sehr gut“, „Gut“, „Befriedigend“, „Genügend“ und „Nicht
  genügend“.“
* **§ 7 Abs 4 BRPG:** „Nicht bestandene Teilprüfungen oder Teilprüfungen, die gemäß Abs. 3 nicht beurteilt wurden,
  dürfen jeweils nach Ablauf von zwei Monaten höchstens dreimal wiederholt werden.“ (Abs 3: „Vorgetäuschte Leistungen
  sind nicht zu beurteilen.“)
* **§ 7 Abs 5 letzter Satz BRPG:** „Sofern im Rahmen der schriftlichen Klausurarbeiten gemäß § 3 Abs. 1 Z 2 eine
  negative Beurteilung der Klausurarbeit erfolgte und auf Antrag des Prüfungskandidaten eine mündliche
  Kompensationsprüfung abgelegt wurde, hat die Prüfungskommission auf Grund der Teilbeurteilung der Klausurarbeit mit
  „Nicht genügend“ und der Teilbeurteilung der mündlichen Kompensationsprüfung die Beurteilung der Leistungen des
  Prüfungskandidaten im betreffenden Prüfungsgebiet mit „Befriedigend“, „Genügend“ oder „Nicht genügend“
  festzusetzen.“
* **§ 8b BRPG (Auszug):** „(1) Gemäß § 8a erfolgreich abgelegte Abschlussprüfungen an anerkannten Lehrgängen (§ 8) sind
  als Teilprüfungen der Berufsreifeprüfung im entsprechenden Fach anzuerkennen. (2) Erfolgreich abgelegte Prüfungen
  (Teilprüfungen) im Rahmen einer abschließenden Prüfung an einer höheren Schule sowie im Rahmen eines Studiums […] sind
  als Teilprüfungen der Berufsreifeprüfung anzuerkennen, sofern sie im Inhalt und der Dauer zumindest den im § 3 Abs. 1
  Z 1 bis 4 vorgesehenen Erfordernissen entsprechen. Erfolgreich abgelegte Klausurprüfungen in den standardisierten
  Prüfungsgebieten „Deutsch“ und „(Angewandte) Mathematik“ im Rahmen der Reife- bzw. Reife- und Diplomprüfung an einer
  höheren Schule sind jedenfalls als Teilprüfung im entsprechenden Prüfungsgebiet der Berufsreifeprüfung anzuerkennen.
  (2a) Weiters sind erfolgreich abgelegte Teilprüfungen von Studienberechtigungsprüfungen in den Pflichtfächern
  „Mathematik 3“ und „Lebende Fremdsprache 2“ gemäß dem Studienberechtigungsgesetz, […] und dem
  Hochschul-Studienberechtigungsgesetz, […] als Teilprüfungen gemäß § 3 Abs. 1 Z 2 und 3 anzuerkennen, wie auch
  erfolgreich abgelegte Teilprüfungen in den Pflichtfächern „Mathematik“ und „Lebende Fremdsprache“ gemäß dem
  Universitätsgesetz 2002, […] sofern diese dem Anforderungsniveau der Reife- bzw. Reife- und Diplomprüfung
  entsprechen. […] (4) Die Anerkennung von Prüfungen gemäß Abs. 1, 2 und 2a ist nur in dem Maß zulässig, als zumindest
  eine Teilprüfung gemäß § 3 Abs. 1 vor der zuständigen Prüfungskommission (§ 5) abzulegen ist.“
* **§ 9 Satz 1 BRPG:** „Die Gesamtbeurteilung der Berufsreifeprüfung hat auf „Bestanden“ zu lauten, wenn -
  gegebenenfalls unter Einbeziehung von Anerkennungen gemäß § 8b - alle Teilprüfungen beurteilt wurden, und keine
  Beurteilung auf „Nicht genügend“ lautet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Gesucht am 13. Dezember 2026 wie in `BRPG/Zugang.lean` (OGH, VwGH: 0 Treffer; VfGH und Bundesverwaltungsgericht
siehe unten).

* **VfGH V 11/2018** (14. 6. 2018, `ECLI:AT:VFGH:2018:V11.2018`, Rechtssatz zu § 3 Abs 1 Z 4 und Abs 2 BRPG): »Jene
  Meister-, Befähigungs- und sonstigen Prüfungen, die diesen Anforderungen entsprechen, sind vom zuständigen
  Bundesminister durch Verordnung abschließend festzulegen. Nach diesem System scheidet eine Einzelfallprüfung aus.« Der
  VfGH hob § 2 Z 5 der Verordnung über den Ersatz von Prüfungsgebieten der Berufsreifeprüfung (BGBl. II Nr. 268/2000)
  auf, weil sie den Entfall der Fachbereichsprüfung auf Abschlussprüfungen von im Schulorganisationsgesetz geregelten
  Schulen beschränkte (Gleichheitssatz). **Rechtsprechungssatz** (geht über den Wortlaut hinaus: ob eine Prüfung zum
  Entfall führt, hängt an der Verordnung, nicht an einer Prüfung der Gleichwertigkeit im Einzelfall):
  `entfallBerechtigt`, `entfall_nur_nach_verordnung`. Dazu **BVwG W224 2143357-1** (16. 7. 2018,
  `ECLI:AT:BVWG:2018:W224.2143357.1.01`): Mangels Verordnung, die die Abschlussprüfung einer landwirtschaftlichen
  Fachschule nennt, »existiert keine Rechtsgrundlage dafür, mit welcher der Entfall der Teilprüfung „Fachbereich“ […]
  begründet werden könnte.« (Anwendung durch ein Verwaltungsgericht, kein Höchstgericht.)
* **VfGH V 68/2017** (1. 12. 2017, `ECLI:AT:VFGH:2017:V68.2017`): Antrag des Bundesverwaltungsgerichts wegen unrichtiger Abgrenzung des Anfechtungsumfangs zurückgewiesen; zur Begründung, was eine Aufhebung bewirkt hätte: »Weder wäre die geforderte Gleichwertigkeit der
  abgelegten Abschlussprüfungen Voraussetzung für den Entfall gemäß §3 Abs2 BRPG, noch wäre der Voraussetzung Genüge
  getan, dass jene Abschlussprüfungen, die zum Entfall führen, „festzulegen“ sind, dh „abschließend genannt“ werden
  sollen.« Quelle für die Verordnungslösung, keine zusätzliche Aussage.
* **BVwG W111 2294156-2** (17. 7. 2024, `ECLI:AT:BVWG:2024:W111.2294156.2.00`, Verwaltungsgericht, keine
  Höchstgerichtsentscheidung): Die Abschlussprüfung an einem anerkannten Lehrgang (§ 8a) »bereits begrifflich nicht
  um eine vor der Prüfungskommission abzulegende Teilprüfung der Berufsreifeprüfung«; der Widerspruch nach § 10 BRPG ist
  dagegen nicht zulässig (Beschwerde abgewiesen). **Anwendung** (Verwaltungsgericht); im Modell nur als Hinweis (siehe
  „Nicht modelliert“).
* **BVwG W203 2240626-1** (26. 1. 2022, `ECLI:AT:BVWG:2022:W203.2240626.1.00`, Verwaltungsgericht): Die Anerkennung
  einer 2014 abgelegten mündlichen Englischprüfung scheiterte an der Gleichwertigkeit: »Dabei wird Gleichwertigkeit nach
  der ständigen Rechtsprechung des Verwaltungsgerichtshofes angenommen, wenn Inhalt und Umfang der Anforderungen und
  die Art und Weise, wie die Kenntniskontrolle vorgenommen wird, einander annähernd entsprechen« (so das BVwG zum
  Universitätsgesetz, übertragen auf die Berufsreifeprüfung: **Analogie** des Gerichts). Im Modell ist die
  Gleichwertigkeit nach § 8b Abs 2 eine `Wertung` (Eingabe).

## Materialien

Gelesen am 23. und 24. Dezember 2026; von den Ausschussberichten nur 1580 BlgNR XXV. GP.

* **§ 3 Abs 2, Verweis ‚Abs. 3 Z 2‘** (Issue #1052, zweite Stelle): Bis 1. April 2017 (`NOR40173182`)
  stand dort „Abs. 1 Z 3 bzw. Z 4“. Der Initiativantrag 2017/A XXV. GP (zur Novelle BGBl. I Nr. 47/2017), Begründung ‚Zu Z 2 (§ 3 Abs. 2)‘
  (https://www.parlament.gv.at/dokument/XXV/A/2017/fnameorig_619243.html), beschreibt § 3 Abs 3 Z 2 (Projektarbeit
  statt Klausurarbeit im Fachbereich) und sagt, eine Anrechnung gleichwertiger Projektarbeiten sei bisher nicht
  vorgesehen ‚und soll durch eine Ausweitung des Zitats in § 3 Abs. 2 auch auf die Bestimmung des Abs. 3 Z 2
  ermöglicht werden.‘ Der Bericht des Unterrichtsausschusses (AB 1580 BlgNR XXV. GP,
  https://www.parlament.gv.at/dokument/XXV/I/1580/fnameorig_624392.html) übernimmt diese Begründung wörtlich. Die neue Fassung gilt seit
  2. April 2017 (§ 12 Abs 13). Danach ist der Verweis gewollt, kein Redaktionsfehler. Im Modell ohne Folge: Der Fachbereich ist
  eine Teilprüfung, gleich in welcher Form (`entfallBerechtigt`).
* **§ 7 Abs 4, zwei Monate und drei Wiederholungen** (Issue #1053): ErläutRV 682 BlgNR XXV. GP (zur Novelle BGBl. I Nr. 97/2015), ‚Zu Z 6 und 7 (§ 7
  Abs. 4 und § 8a Abs. 5)‘ (https://www.parlament.gv.at/dokument/XXV/I/682/fnameorig_423801.html): ‚Im
  Wiederholungsfall kann bereits nach zwei Monaten angetreten werden (vgl. die analoge Bestimmung des § 16 Abs. 1 der
  Externistenprüfungsverordnung). Es bestehen drei Wiederholungsmöglichkeiten (vgl. § 16 Abs. 1 und 2 der
  Externistenprüfungsverordnung und § 40 Abs. 1 SchUG).‘ § 16 der Externistenprüfungsverordnung (`NOR40253240`,
  Fassung vom 23. Dezember 2026; Abs 1 Satz 1 und Abs 2 Satz 1 lauteten im September 2015 gleich, `NOR40102353`) nennt für die Wiederholung einen Termin, der „nicht weniger als
  zwei Monate und nicht mehr als vier Monate später liegt“, und nach nicht bestandener Wiederholung „höchstens zwei
  weiteren Wiederholungen“. Das stützt die Zahl drei (vier Antritte). Ob je Teilprüfung gezählt wird, sagen die
  Erläuterungen nicht ausdrücklich (Annahme 2 stützt sich auf „jeweils“). Der dort genannte § 40 Abs 1 SchUG (`NOR40169436`, Fassung vom
  2. September 2015) zählt so: „höchstens drei Mal zur Wiederholung dieser Teilprüfungen“. Aber ab welchem Tag die zwei Monate laufen,
  sagen weder die Erläuterungen noch § 16 (Annahme 1 bleibt Lesart).
* **Frühere Fassung des § 7 Abs 4** (`NOR40100905`, in Kraft bis 31. August 2015): „nach Ablauf von drei Monaten höchstens
  zweimal“. Seit 1. September 2015 (`NOR40173183`) sind es zwei Monate und drei Wiederholungen. Das Modell rechnet
  die alte Regel nicht. Übergangsrecht, § 12 Abs 11 (`NOR40275532`): „§ 7 Abs. 4 und § 8a Abs. 5 gelten für Prüfungen, die ab diesem Zeitpunkt abgelegt
  wurden“, also ab 1. September 2015. Ob Fehlversuche davor auf die drei Wiederholungen zählen, sagt der Satz nicht (offen).

## Befunde

* **Entfall nur über die Verordnung, nur Fremdsprache und Fachbereich (`entfall_nur_nach_verordnung`,
  `deutsch_mathematik_entfallen_nie`):** Die Teilprüfung entfällt nicht, weil eine Prüfung im Einzelfall gleichwertig
  wäre (VfGH V 11/2018), und Deutsch und Mathematik entfallen nie; für sie bleibt die Anerkennung (§ 8b).
* **Anerkennung nur im „entsprechenden Fach“ (`anerkennung_nur_gleiches_fach`):** Gleichgültig, welche Quelle, ein
  anderes Fach als das der Quelle kann nie anerkannt werden (immer `nein`); standardisierte Klausurprüfungen der
  Reife- und Diplomprüfung in Deutsch und Mathematik sind „jedenfalls“ anzuerkennen (`ja`, für jede Wertung `standardisierte_klausur_jedenfalls`, Beispiele `reife_klausur_ja`), bei den
  übrigen Fächern der Reifeprüfung entscheidet die Gleichwertigkeit (Beispiele `reife_fremdsprache_offen`).
* **Nach der Kompensation nie besser als „Befriedigend“ (`kompensation_nie_besser_als_befriedigend`):** Eine
  nachträglich kompensierte Mathematikklausur kann nie „Sehr gut“ oder „Gut“ ergeben; die Kompensationsprüfung gibt es
  nur für die Mathematikklausur (`kompensation_nur_mathematik`). Wie die Kommission aus beiden Teilbeurteilungen
  die Note setzt, sagt das Gesetz nicht (nicht modelliert).
* **Drei Wiederholungen, nach zwei Monaten (`wiederholung_grenzen`, `wiederholung_zulaessig_grenze`):** Nach drei
  nicht bestandenen Antritten gibt es noch einen (die dritte Wiederholung), nach vier keinen mehr. Das
  frühestmögliche Datum ist der Tag nach dem Ende der Zwei-Monats-Frist, also 60 bis 63 Tage nach der negativen
  Beurteilung (`wiederholung_abstand`, scharf: `wiederholung_abstand_grenzen`).
* **Fünf Jahre nach der Zulassung (`vorschriften_grenzen`, `vorschriften_monoton`):** Am Tag des fünften Jahrestags der
  Zulassung gelten noch die Vorschriften der Zulassung, am Tag danach die jeweils geltenden; ein späterer Prüfungstag
  führt nie zu den alten Vorschriften zurück. Das ist keine Ausschlussfrist: Die Teilprüfungen können auch danach
  abgelegt werden.
* **„Bestanden“ braucht eine wirklich abgelegte Teilprüfung (`bestanden_hat_beurteilte`):** Sind alle vier
  Teilprüfungen entfallen oder anerkannt, ist die Anerkennung nach § 8b Abs 4 unzulässig
  (`alle_anerkannt_unzulaessig`); „Bestanden“ setzt voraus, dass mindestens eine Teilprüfung vor der Kommission
  positiv beurteilt wurde, und keine mit „Nicht genügend“ (`bestanden_kein_nicht_genuegend`).

**Annahmen (Lesarten):** (1) Das Gesetz nennt den Ausgangstag der Zwei-Monats-Frist des § 7 Abs 4 nicht; das Modell
nimmt den Tag der negativen Beurteilung, rechnet das Fristende nach § 902 Abs 2 ABGB (`plusMonate`, Klemmregel) und
„nach Ablauf“ als Tag danach. (2) „Jeweils … höchstens dreimal“ gilt je Teilprüfung; die Folge nach der vierten
negativen Beurteilung (keine weitere Teilprüfung, daher nicht mehr zu bestehen) ist das Modell, nicht ausdrücklicher
Wortlaut. (3) Bei § 8b Abs 4 zählen entfallene Teilprüfungen (§ 3 Abs 2) nicht zu den Teilprüfungen, die „vor der zuständigen
Prüfungskommission (§ 5) abzulegen“ sind; der Wortlaut nennt nur die Anerkennung. (4) Fünfjahresfrist des § 6 Abs 1a: Das Ende
fällt auf den Tag desselben Datums fünf Jahre nach der Zulassung (`plusJahre`, § 902 Abs 2 ABGB); der Vorbehalt der
Ausnahmen für die Mathematikklausur und § 6 Abs 1 ist nicht modelliert. (5) Die Quelle `studienberechtigung` ist nur zu
wählen, wenn die Prüfung in den Pflichtfächern „Mathematik 3“ bzw. „Lebende Fremdsprache 2“ abgelegt wurde (Eingabe);
niedrigere Stufen sind nach § 8b Abs 2a keine Quelle. (6) Der Nachsatz des § 8b Abs 2a „sofern diese dem
Anforderungsniveau der Reife- bzw. Reife- und Diplomprüfung entsprechen“ wird nur auf die zweite Gruppe (Pflichtfächer
nach UG, HG 2005, FHG, SchOG) bezogen; die Prüfungen „Mathematik 3“ und „Lebende Fremdsprache 2“ der
Studienberechtigungsprüfung sind ohne diese Bedingung anzuerkennen (`ja`). Bezieht man „diese“ auf beide Gruppen, wäre
auch dort das Niveau eine Wertung (Lesart).

## Spannungen

### Entfall der Teilprüfung: Wortlaut spricht von „gleichwertiger“ Prüfung, der VfGH verlangt die Verordnung
**Art:** Höchstgericht

**Wortlaut:** § 3 Abs 2 BRPG: „Die Prüfung gemäß Abs. 1 Z 3 bzw. Abs. 1 Z 4 und Abs. 3 Z 2 entfällt für Personen, die
eine nach Inhalt, Prüfungsform, Prüfungsdauer und Niveau gleichwertige Prüfung erfolgreich abgelegt haben. Der
zuständige Bundesminister hat durch Verordnung jene Meister-, Befähigungs- und sonstigen Prüfungen festzulegen, die
diesen Anforderungen entsprechen.“ (`NOR40192069`)

**Rechtsprechung:** VfGH V 11/2018, 14. 6. 2018 (Rechtssatz, `ECLI:AT:VFGH:2018:V11.2018`,
https://ogd.ris.bka.gv.at/Dokument.wxe?Abfrage=Vfgh&Dokumentnummer=JFR_20180614_18V00011_01): »Jene Meister-,
Befähigungs- und sonstigen Prüfungen, die diesen Anforderungen entsprechen, sind vom zuständigen Bundesminister durch
Verordnung abschließend festzulegen. Nach diesem System scheidet eine Einzelfallprüfung aus.« Zugleich: »Aus §3 Abs2
BRPG folgt, dass die Einbeziehung von Abschlussprüfungen, die an anderen als nach dem SchOG geregelten Schulen
abgelegt werden, in §2 Z5 BRP-Ersatz-V nicht nur zulässig, sondern im Fall der Gleichwertigkeit verpflichtend ist.«

**Modell:** folgt dem VfGH: Der Entfall hängt an der Eigenschaft „in der Verordnung genannt“ (`entfallBerechtigt`); eine
Einzelfall-Gleichwertigkeit gibt es im Modell nicht. Die Verordnung selbst (welche Prüfungen sie nennt) ist nicht
modelliert. Der Wortlaut allein würde auch die Lesart zulassen, dass jede gleichwertige Prüfung genügt; die Verordnung
legt nach dem Wortlaut nur fest, welche Prüfungen das sind.

## Nicht modelliert

* Inhalt, Dauer und Form der Teilprüfungen (fünf Stunden, viereinhalb Stunden, mündlich und schriftlich), die Wahlfreiheit
  der Fremdsprache, Projektarbeit (§ 3 Abs 3; der Entfall nach § 3 Abs 2 erfasst sie mit dem Fachbereich, siehe
  „Materialien“), die Verordnung über den Ersatz von Prüfungsgebieten (BGBl. II Nr. 268/2000; nicht geprüft).
* Welche weiteren Regeln des § 16 der Externistenprüfungsverordnung über § 1 Abs 3 neben § 7 Abs 4 gelten (etwa Abs 3:
  keine Wiederholung einer positiv beurteilten Klausurarbeit; die Höchstfrist von vier Monaten).
* Die frühere Fassung des § 7 Abs 4 (siehe „Materialien“).
* Prüfungskommission, Vorsitz, Termine (§§ 5, 6 Abs 1 bis 4), Lehrgänge und ihre Anerkennung (§§ 8, 8a), Zeugnisse
  (§ 9a), Prüfungsgebühren und Abgeltung (§ 11), Übergangsbestimmungen (§§ 11b, 11c).
* Widerspruch (§ 10 mit §§ 70, 71 SchUG; zwei Wochen, begründeter Antrag beim Vorsitzenden; nicht gegen die
  Abschlussprüfung eines Lehrgangs, BVwG W111 2294156-2).
* Wie die Kommission die Note nach der Kompensationsprüfung setzt (§ 7 Abs 5), die Beurteilungsgrundlagen (§ 7 Abs 1),
  die Leistungsbeurteilungsverordnung (§ 8a Abs 4b).
* § 1 Abs 2 und 3 (die Berechtigungen; Externistenprüfung nach § 42 SchUG), § 2 (personenbezogene Bezeichnungen), § 7
  Abs 2 (kein Rücktritt nach Entgegennahme der Aufgabenstellung; die Teilprüfung ist zu beurteilen), § 8b Abs 3
  (Aufbewahrung der Unterlagen), § 11a (Verweise in der jeweils geltenden Fassung), § 12 (Inkrafttreten), § 13
  (Vollziehung) und die Anlagen (Formulare).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 4 Abs 3a, 6 Abs 1a, 7, 8b, 9 BRPG; VfGH V 11/2018 (Entfall nur über die Verordnung, Spannung), V 68/2017; BVwG W224 2143357-1, W111 2294156-2, W203 2240626-1 | `entfall_nur_nach_verordnung`, `anerkennung_nur_gleiches_fach`, `wiederholung_abstand`, `vorschriften_monoton`, `bestanden_hat_beurteilte`, `bestanden_kein_nicht_genuegend`

namespace AustrianLawLean.BRPG.Pruefung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## Teilprüfungen und Noten -/

/-- § 3 Abs 1 Z 1 bis 4 BRPG: die vier Teilprüfungen. -/
inductive Teilpruefung where
  | deutsch
  | mathematik
  | fremdsprache
  | fachbereich
  deriving DecidableEq, Repr

/-- § 7 Abs 1 Satz 2 BRPG: die fünf Beurteilungsstufen. -/
inductive Note where
  | sehrGut
  | gut
  | befriedigend
  | genuegend
  | nichtGenuegend
  deriving DecidableEq, Repr

/-- Eine Beurteilung ist positiv, wenn sie nicht auf „Nicht genügend“ lautet (§ 9). -/
def Note.positiv : Note → Bool
  | .nichtGenuegend => false
  | _ => true

/-! ## Entfall (§ 3 Abs 2) -/

/-- § 3 Abs 2 BRPG, nach VfGH V 11/2018: Entfällt die Teilprüfung? Nur die Fremdsprache (Abs 1 Z 3) und der
    Fachbereich (Abs 1 Z 4) können entfallen, und nur, wenn die abgelegte Prüfung in der Verordnung des Bundesministers
    genannt ist (`inVerordnung`; keine Einzelfallprüfung der Gleichwertigkeit). -/
def entfallBerechtigt (t : Teilpruefung) (inVerordnung : Bool) : Bool :=
  (t == .fremdsprache || t == .fachbereich) && inVerordnung

/-- **Rechtsprechungssatz (VfGH V 11/2018; ausgewiesen als Umsetzung):** Ohne Nennung in der Verordnung entfällt keine
    Teilprüfung, gleich wie gleichwertig die abgelegte Prüfung im Einzelfall ist. -/
theorem entfall_nur_nach_verordnung (t : Teilpruefung) : entfallBerechtigt t false = false := by
  simp [entfallBerechtigt]

/-- Deutsch und Mathematik entfallen nie (§ 3 Abs 2 nennt nur Z 3 und Z 4; ausgewiesen: entfaltet `entfallBerechtigt`). -/
theorem deutsch_mathematik_entfallen_nie (v : Bool) :
    entfallBerechtigt .deutsch v = false ∧ entfallBerechtigt .mathematik v = false := by
  cases v <;> simp [entfallBerechtigt]

/-- Jeder Ausgang von `entfallBerechtigt`. -/
example : entfallBerechtigt .fachbereich true = true ∧ entfallBerechtigt .fremdsprache false = false := by decide

/-! ## Kompensation (§ 3 Abs 1 Z 2, § 4 Abs 3a, § 7 Abs 5) -/

/-- § 4 Abs 3a, § 3 Abs 1 Z 2: Eine mündliche Kompensationsprüfung gibt es nur für die schriftliche Klausurarbeit
    in Mathematik, und nur bei negativer Beurteilung. -/
def kompensationMoeglich (t : Teilpruefung) (schriftlich : Note) : Bool :=
  t == .mathematik && !schriftlich.positiv

/-- Die Kompensationsprüfung gibt es nur für Mathematik (ausgewiesen: entfaltet `kompensationMoeglich`). -/
theorem kompensation_nur_mathematik (t : Teilpruefung) (n : Note)
    (h : kompensationMoeglich t n = true) : t = .mathematik := by
  cases t <;> simp [kompensationMoeglich] at h ⊢

/-- § 7 Abs 5 letzter Satz: Die Gesamtnote nach der Kompensation darf „Befriedigend“, „Genügend“ oder „Nicht
    genügend“ lauten (nicht besser). -/
def kompensationNoteZulaessig : Note → Bool
  | .befriedigend => true
  | .genuegend => true
  | .nichtGenuegend => true
  | _ => false

/-- Nach der Kompensation nie besser als „Befriedigend“ (ausgewiesen: setzt § 7 Abs 5 letzter Satz um). -/
theorem kompensation_nie_besser_als_befriedigend (n : Note) (h : kompensationNoteZulaessig n = true) :
    n ≠ .sehrGut ∧ n ≠ .gut := by
  cases n <;> simp [kompensationNoteZulaessig] at h ⊢

/-- Beispiele: ein negativ beurteilter Mathematik-Klausurteil kann kompensiert werden, Deutsch und ein positiver
    Teil nicht; „Befriedigend“ ist nach der Kompensation möglich, „Gut“ nicht. -/
example : kompensationMoeglich .mathematik .nichtGenuegend = true ∧
    kompensationMoeglich .deutsch .nichtGenuegend = false ∧
    kompensationMoeglich .mathematik .genuegend = false ∧
    kompensationNoteZulaessig .befriedigend = true ∧ kompensationNoteZulaessig .gut = false := by decide

/-! ## Anerkennung (§ 8b) -/

/-- Woher eine Teilprüfung anerkannt werden soll (§ 8b Abs 1, 2, 2a). -/
inductive Quelle where
  /-- Abs 1: Abschlussprüfung an einem anerkannten Lehrgang (§ 8a) im angegebenen Fach. -/
  | lehrgang (fach : Teilpruefung)
  /-- Abs 2: Prüfung im Rahmen einer abschließenden Prüfung an einer höheren Schule oder im Studium; ob die Klausur
      eine standardisierte der Reife- und Diplomprüfung ist (Abs 2 Satz 2), und ob Inhalt und Dauer den Erfordernissen
      des § 3 Abs 1 entsprechen (Wertung). -/
  | abschliessendePruefung (fach : Teilpruefung) (standardisiert : Bool) (inhaltUndDauer : Wertung)
  /-- Abs 2a: Studienberechtigungsprüfung in „Mathematik 3“ (Fach Mathematik) oder „Lebende Fremdsprache 2“ (Fach
      Fremdsprache); niedrigere Stufen sind keine Quelle (Eingabe). Ohne Niveau-Bedingung (Lesart, Kopf, Annahme 6). -/
  | studienberechtigung (fach : Teilpruefung)
  /-- Abs 2a: Pflichtfach „Mathematik“ oder „Lebende Fremdsprache“ nach UG, HG 2005, FHG oder SchOG, sofern das
      Anforderungsniveau der Reifeprüfung entspricht (Wertung). -/
  | pflichtfach (fach : Teilpruefung) (niveau : Wertung)

/-- Das Fach der Quelle. -/
def Quelle.fach : Quelle → Teilpruefung
  | .lehrgang f => f
  | .abschliessendePruefung f _ _ => f
  | .studienberechtigung f => f
  | .pflichtfach f _ => f

/-- § 8b Abs 1, 2, 2a: Ist die Quelle als die Teilprüfung `t` anzuerkennen? Nur im entsprechenden Fach; Lehrgang
    (Abs 1): `ja`; standardisierte Klausur in Deutsch und Mathematik (Abs 2 Satz 2): „jedenfalls“, `ja`; sonst
    entscheidet die Gleichwertigkeit (Wertung); Studienberechtigungsprüfung nur in Mathematik und Fremdsprache (Abs 2a
    erster Teil). -/
def anerkennung (q : Quelle) (t : Teilpruefung) : Wertung :=
  if q.fach ≠ t then .nein else
  match q with
  | .lehrgang _ => .ja
  | .abschliessendePruefung f st w =>
      if st && (f == .deutsch || f == .mathematik) then .ja else w
  | .studienberechtigung f => Wertung.ofBool (f == .mathematik || f == .fremdsprache)
  | .pflichtfach f n => if f == .mathematik || f == .fremdsprache then n else .nein

/-- **Nie ein anderes Fach:** Ist das Fach der Quelle nicht die Teilprüfung `t`, wird nicht anerkannt (§ 8b Abs 1:
    „im entsprechenden Fach“; ausgewiesen: entfaltet `anerkennung`). -/
theorem anerkennung_nur_gleiches_fach (q : Quelle) (t : Teilpruefung) (h : q.fach ≠ t) :
    anerkennung q t = .nein := by
  simp [anerkennung, h]

/-- Beispiele: Lehrgang Deutsch `ja`; standardisierte Klausur der Reifeprüfung in Deutsch und in Mathematik `ja`
    („jedenfalls“, auch bei offener Gleichwertigkeit); Studienberechtigung „Mathematik 3“ für Mathematik `ja`, für
    Deutsch `nein`. -/
theorem reife_klausur_ja :
    anerkennung (.lehrgang .deutsch) .deutsch = .ja ∧
    anerkennung (.abschliessendePruefung .deutsch true .offen) .deutsch = .ja ∧
    anerkennung (.abschliessendePruefung .mathematik true .offen) .mathematik = .ja ∧
    anerkennung (.studienberechtigung .mathematik) .mathematik = .ja ∧
    anerkennung (.studienberechtigung .mathematik) .deutsch = .nein := by decide

/-- **Studienberechtigungsprüfung je Fach (§ 8b Abs 2a, Nachtrag zu Issue #1056):** „Lebende Fremdsprache 2“ erkennt die
    Fremdsprache an (`ja`); bei einem Studienberechtigungsprüfungsfach Deutsch oder Fachbereich ist das Ergebnis des Modells `nein`, obwohl
    es das gleiche Fach wie die Teilprüfung ist; das ist keine Aussage des Gesetzes, denn Abs 2a nennt solche Quellen nicht
    (Beispiele; die Quelle `studienberechtigung` nennt nur Mathematik und
    Fremdsprache, siehe Kopf, Annahme 5). -/
theorem studienberechtigung_je_fach :
    anerkennung (.studienberechtigung .fremdsprache) .fremdsprache = .ja ∧
    anerkennung (.studienberechtigung .fremdsprache) .mathematik = .nein ∧
    anerkennung (.studienberechtigung .deutsch) .deutsch = .nein ∧
    anerkennung (.studienberechtigung .fachbereich) .fachbereich = .nein := by decide

/-- **„Jedenfalls“ (§ 8b Abs 2 Satz 2) für jede Wertung der Gleichwertigkeit:** Eine standardisierte Klausur der
    Reife- bzw. Reife- und Diplomprüfung in Deutsch oder Mathematik ist im entsprechenden Fach `ja`, auch wenn
    `inhaltUndDauer` `offen` oder `nein` ist (ausgewiesen: entfaltet `anerkennung`). -/
theorem standardisierte_klausur_jedenfalls (f : Teilpruefung) (w : Wertung) (h : f = .deutsch ∨ f = .mathematik) :
    anerkennung (.abschliessendePruefung f true w) f = .ja := by
  rcases h with rfl | rfl <;> cases w <;> decide

/-- Beispiele: Fremdsprache der Reifeprüfung `offen`, wenn die Gleichwertigkeit offen ist (auch bei standardisierter
    Klausur: „jedenfalls“ gilt nur für Deutsch und Mathematik); `nein`, wenn sie fehlt; nicht standardisierte
    Mathematikklausur `offen`; ein Pflichtfach im Fachbereich ist nicht anerkennbar; Pflichtfach Mathematik mit
    passendem Niveau `ja`. -/
theorem reife_fremdsprache_offen :
    anerkennung (.abschliessendePruefung .fremdsprache true .offen) .fremdsprache = .offen ∧
    anerkennung (.abschliessendePruefung .fremdsprache false .nein) .fremdsprache = .nein ∧
    anerkennung (.abschliessendePruefung .mathematik false .offen) .mathematik = .offen ∧
    anerkennung (.pflichtfach .fachbereich .ja) .fachbereich = .nein ∧
    anerkennung (.pflichtfach .mathematik .ja) .mathematik = .ja := by decide

/-! ## Wiederholung (§ 7 Abs 3, 4) -/

/-- § 7 Abs 4: höchstens drei Wiederholungen. -/
def hoechstWiederholungen : Nat := 3

/-- § 7 Abs 4: Ist nach `fehlversuche` nicht bestandenen oder nicht beurteilten (§ 7 Abs 3) Antritten zur selben
    Teilprüfung noch ein weiterer Antritt möglich? Nach dem ersten Fehlversuch die erste Wiederholung, nach dem dritten
    die dritte, nach dem vierten keine mehr (Lesart, Kopf, Annahme 2). -/
def weitererAntritt (fehlversuche : Nat) : Bool := decide (fehlversuche ≤ hoechstWiederholungen)

theorem wiederholung_grenzen : weitererAntritt 3 = true ∧ weitererAntritt 4 = false ∧ weitererAntritt 0 = true := by
  decide

/-- § 7 Abs 4: der früheste Tag der Wiederholung „nach Ablauf von zwei Monaten“ ab dem Tag der negativen
    Beurteilung: der Tag nach dem Ende der Zwei-Monats-Frist (§ 902 Abs 2 ABGB; Lesart, Kopf, Annahme 1). -/
def fruehesteWiederholung (negativAm : Datum) : Datum :=
  Datum.folgetag (Datum.plusMonate negativAm 2)

/-- Darf die Teilprüfung am Tag `neu` wiederholt werden, nachdem sie am Tag `negativAm` negativ beurteilt wurde? -/
def wiederholungZulaessig (negativAm neu : Datum) : Bool :=
  Datum.le (fruehesteWiederholung negativAm) neu

/-- Beidseitig an der Grenze (negative Beurteilung am 15. Jänner 2027: Zwei-Monats-Frist endet am 15. März, die
    Wiederholung ist ab 16. März möglich) und mit Klemmregel (negative Beurteilung am 31. Dezember 2026: Frist endet am
    28. Februar 2027, Wiederholung ab 1. März). -/
theorem wiederholung_zulaessig_grenze :
    wiederholungZulaessig ⟨2027, 1, 15⟩ ⟨2027, 3, 16⟩ = true ∧
    wiederholungZulaessig ⟨2027, 1, 15⟩ ⟨2027, 3, 15⟩ = false ∧
    wiederholungZulaessig ⟨2026, 12, 31⟩ ⟨2027, 3, 1⟩ = true ∧
    wiederholungZulaessig ⟨2026, 12, 31⟩ ⟨2027, 2, 28⟩ = false := by decide

/-- **Der früheste Wiederholungstag liegt 60 bis 63 Tage nach der negativen Beurteilung.** Für jedes gültige Datum
    ab 2000 (die Zwei-Monats-Frist ist 59 bis 62 Tage lang, `Datum.monate_laenge`; dazu der Tag nach Fristende). -/
theorem wiederholung_abstand (d : Datum) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr) :
    Datum.toTag d + 60 ≤ Datum.toTag (fruehesteWiederholung d) ∧
    Datum.toTag (fruehesteWiederholung d) ≤ Datum.toTag d + 63 := by
  have hl := Datum.monate_laenge d 2 hd h2000
  have hk := Datum.plusMonate_klemmt d 2 hd
  have hj : 2000 ≤ (Datum.plusMonate d 2).jahr := by
    simp only [Datum.plusMonate]
    omega
  have hf := Datum.toTag_folgetag (Datum.plusMonate d 2) hk.1 hj
  simp only [fruehesteWiederholung, hf]
  simp only [Datum.monateUntergrenze, Datum.monateObergrenze, Datum.monateUntergrenzeRest,
    Datum.monateObergrenzeRest] at hl
  omega

/-- Beide Abstände werden erreicht: 1. Jänner 2027 → Wiederholung am 2. März (60 Tage), 1. Juli 2026 → Wiederholung am
    2. September (63 Tage). -/
theorem wiederholung_abstand_grenzen :
    Datum.toTag (fruehesteWiederholung ⟨2027, 1, 1⟩) = Datum.toTag ⟨2027, 1, 1⟩ + 60 ∧
    Datum.toTag (fruehesteWiederholung ⟨2026, 7, 1⟩) = Datum.toTag ⟨2026, 7, 1⟩ + 63 := by decide

/-! ## Fünf Jahre nach der Zulassung (§ 6 Abs 1a) -/

/-- Welche Lehrplan- und Prüfungsvorschriften gelten für eine Teilprüfung (§ 6 Abs 1a)? -/
inductive Vorschriften where
  /-- die zum Zeitpunkt der Zulassung geltenden -/
  | beiZulassung
  /-- die jeweils geltenden (nach fünf Jahren) -/
  | jeweilsGeltende
  deriving DecidableEq, Repr

/-- § 6 Abs 1a: Innerhalb von fünf Jahren ab der Zulassung (Fristende nach § 902 Abs 2 ABGB am Tag desselben Datums
    fünf Jahre danach, `plusJahre`) gelten die Vorschriften der Zulassung, danach die jeweils geltenden. Vorbehalte
    des Satzanfangs („unbeschadet“) sind nicht modelliert. -/
def anzuwendendeVorschriften (zulassung pruefungstag : Datum) : Vorschriften :=
  if Datum.le pruefungstag (Datum.plusJahre zulassung 5) then .beiZulassung else .jeweilsGeltende

theorem vorschriften_grenzen :
    anzuwendendeVorschriften ⟨2026, 3, 10⟩ ⟨2031, 3, 10⟩ = .beiZulassung ∧
    anzuwendendeVorschriften ⟨2026, 3, 10⟩ ⟨2031, 3, 11⟩ = .jeweilsGeltende ∧
    anzuwendendeVorschriften ⟨2024, 2, 29⟩ ⟨2029, 2, 28⟩ = .beiZulassung ∧
    anzuwendendeVorschriften ⟨2024, 2, 29⟩ ⟨2029, 3, 1⟩ = .jeweilsGeltende := by decide

/-- `Datum.le` ist transitiv (für beliebige Werte; Hilfssatz). -/
theorem le_trans' (a b c : Datum) (h1 : Datum.le a b = true) (h2 : Datum.le b c = true) :
    Datum.le a c = true := by
  simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at *
  omega

/-- **Ein späterer Prüfungstag führt nie zu den alten Vorschriften zurück:** Gelten für den Tag `p'` noch die
    Vorschriften der Zulassung, dann auch für jeden früheren Tag `p`. -/
theorem vorschriften_monoton (z p p' : Datum) (h : Datum.le p p' = true)
    (hg : anzuwendendeVorschriften z p' = .beiZulassung) : anzuwendendeVorschriften z p = .beiZulassung := by
  unfold anzuwendendeVorschriften at hg ⊢
  by_cases h' : Datum.le p' (Datum.plusJahre z 5) = true
  · simp [le_trans' p p' _ h h']
  · simp [h'] at hg

/-! ## Gesamtbeurteilung (§ 9) und Anerkennungsgrenze (§ 8b Abs 4) -/

/-- Stand einer Teilprüfung. -/
inductive Stand where
  /-- noch nicht abgelegt oder nicht beurteilt (§ 7 Abs 3) -/
  | abzulegen
  /-- entfallen nach § 3 Abs 2 -/
  | entfallen
  /-- anerkannt nach § 8b -/
  | anerkannt
  /-- beurteilt mit einer Note -/
  | beurteilt (n : Note)
  deriving DecidableEq, Repr

/-- Eine Teilprüfung mit ihrem Stand und der Zahl der bisherigen nicht bestandenen oder nicht beurteilten Antritte
    (Pflichtfelder, keine Voreinstellung). -/
structure Teilstand where
  stand : Stand
  fehlversuche : Nat
  deriving DecidableEq, Repr

/-- Die vier Teilprüfungen. -/
structure Pruefungsstand where
  deutsch : Teilstand
  mathematik : Teilstand
  fremdsprache : Teilstand
  fachbereich : Teilstand
  deriving DecidableEq, Repr

/-- Die vier Teilstände als Liste. -/
def Pruefungsstand.liste (s : Pruefungsstand) : List Teilstand :=
  [s.deutsch, s.mathematik, s.fremdsprache, s.fachbereich]

/-- Ergebnis einer Teilprüfung für die Gesamtbeurteilung. -/
inductive Teilergebnis where
  /-- entfallen, anerkannt oder positiv beurteilt -/
  | erledigt
  /-- noch abzulegen -/
  | ausstehend
  /-- negativ beurteilt, aber noch ein Antritt möglich -/
  | wiederholbar
  /-- kein weiterer Antritt mehr möglich (Lesart, Kopf, Annahme 2) -/
  | gescheitert
  deriving DecidableEq, Repr

/-- Ergebnis der Teilprüfung aus Stand und Fehlversuchen. -/
def teilergebnis (t : Teilstand) : Teilergebnis :=
  match t.stand with
  | .entfallen => .erledigt
  | .anerkannt => .erledigt
  | .beurteilt n =>
      if n.positiv then .erledigt
      else if weitererAntritt t.fehlversuche then .wiederholbar else .gescheitert
  | .abzulegen => if weitererAntritt t.fehlversuche then .ausstehend else .gescheitert

/-- Ob die Teilprüfung vor der Prüfungskommission abzulegen ist bzw. abgelegt wurde (nicht entfallen, nicht
    anerkannt; Lesart, Kopf, Annahme 3). -/
def vorKommission (t : Teilstand) : Bool :=
  match t.stand with
  | .abzulegen => true
  | .beurteilt _ => true
  | _ => false

/-- Gesamtbeurteilung. -/
inductive Gesamt where
  /-- § 9: „Bestanden“ -/
  | bestanden
  /-- noch Teilprüfungen abzulegen oder zu wiederholen -/
  | laeuft
  /-- eine Teilprüfung ist endgültig nicht bestanden -/
  | gescheitert
  /-- alle Teilprüfungen sind entfallen oder anerkannt: § 8b Abs 4 lässt das nicht zu -/
  | anerkennungUnzulaessig
  deriving DecidableEq, Repr

/-- § 9 mit § 8b Abs 4: „Bestanden“, wenn alle Teilprüfungen erledigt sind und zumindest eine vor der Kommission
    abgelegt wurde; `gescheitert` geht vor (Feststehendes vor Offenem). -/
def gesamt (s : Pruefungsstand) : Gesamt :=
  if s.liste.any (fun t => teilergebnis t == .gescheitert) then .gescheitert
  else if !(s.liste.any vorKommission) then .anerkennungUnzulaessig
  else if s.liste.all (fun t => teilergebnis t == .erledigt) then .bestanden
  else .laeuft

/-- Hilfssatz: Eine erledigte, vor der Kommission abgelegte Teilprüfung ist positiv beurteilt. -/
theorem erledigt_vor_kommission (t : Teilstand) (h1 : teilergebnis t = .erledigt) (h2 : vorKommission t = true) :
    ∃ n, t.stand = .beurteilt n ∧ n.positiv = true := by
  obtain ⟨st, f⟩ := t
  cases st with
  | abzulegen =>
    simp only [teilergebnis] at h1
    split at h1 <;> simp at h1
  | entfallen => simp [vorKommission] at h2
  | anerkannt => simp [vorKommission] at h2
  | beurteilt n =>
    refine ⟨n, rfl, ?_⟩
    cases n <;> simp [teilergebnis, Note.positiv] at h1 ⊢
    split at h1 <;> simp at h1

/-- **„Bestanden“ braucht eine wirklich abgelegte, positiv beurteilte Teilprüfung:** Ist die Gesamtbeurteilung
    „Bestanden“, ist mindestens eine der vier Teilprüfungen vor der Kommission positiv beurteilt worden (§ 8b Abs 4). -/
theorem bestanden_hat_beurteilte (s : Pruefungsstand) (h : gesamt s = .bestanden) :
    ∃ t ∈ s.liste, ∃ n, t.stand = .beurteilt n ∧ n.positiv = true := by
  unfold gesamt at h
  split at h
  · simp at h
  · split at h
    · simp at h
    · rename_i h1 h2
      split at h
      · rename_i h3
        have hv : s.liste.any vorKommission = true := by simpa using h2
        have hall : ∀ t ∈ s.liste, teilergebnis t = .erledigt := by
          intro t ht
          have := List.all_eq_true.mp h3 t ht
          simpa using this
        obtain ⟨t, ht, hvt⟩ := List.any_eq_true.mp hv
        obtain ⟨n, hn, hp⟩ := erledigt_vor_kommission t (hall t ht) hvt
        exact ⟨t, ht, n, hn, hp⟩
      · simp at h

/-- **Bei „Bestanden“ lautet keine Teilprüfung auf „Nicht genügend“** (§ 9). -/
theorem bestanden_kein_nicht_genuegend (s : Pruefungsstand) (h : gesamt s = .bestanden) :
    ∀ t ∈ s.liste, t.stand ≠ .beurteilt .nichtGenuegend := by
  intro t ht hs
  unfold gesamt at h
  split at h
  · simp at h
  · split at h
    · simp at h
    · split at h
      · rename_i h3
        have := List.all_eq_true.mp h3 t ht
        simp [teilergebnis, hs, Note.positiv] at this
        split at this <;> simp at this
      · simp at h

/-- Hilfsdefinition für Beispiele: eine Teilprüfung mit der Note `n` ohne Fehlversuch. -/
def beurteiltPositiv (n : Note) : Teilstand := { stand := .beurteilt n, fehlversuche := 0 }

def alleBeurteilt : Pruefungsstand :=
  { deutsch := beurteiltPositiv .gut, mathematik := beurteiltPositiv .genuegend,
    fremdsprache := beurteiltPositiv .sehrGut, fachbereich := beurteiltPositiv .befriedigend }

/-- Beispiele: jeder Ausgang von `gesamt`. Alle vier positiv beurteilt: bestanden. Mathematik „Nicht genügend“ nach
    einem Antritt oder noch abzulegen: läuft. Mathematik „Nicht genügend“ nach vier Fehlversuchen: gescheitert. Alles
    anerkannt oder entfallen: anerkennungUnzulaessig. Fremdsprache und Fachbereich entfallen, Deutsch anerkannt,
    Mathematik „Genügend“: bestanden. -/
theorem gesamt_ausgaenge :
    gesamt alleBeurteilt = .bestanden ∧
    gesamt { alleBeurteilt with mathematik := { stand := .beurteilt .nichtGenuegend, fehlversuche := 1 } } = .laeuft ∧
    gesamt { alleBeurteilt with mathematik := { stand := .abzulegen, fehlversuche := 0 } } = .laeuft ∧
    gesamt { alleBeurteilt with mathematik := { stand := .beurteilt .nichtGenuegend, fehlversuche := 4 } } = .gescheitert ∧
    gesamt { deutsch := { stand := .anerkannt, fehlversuche := 0 }, mathematik := { stand := .anerkannt, fehlversuche := 0 },
             fremdsprache := { stand := .entfallen, fehlversuche := 0 },
             fachbereich := { stand := .entfallen, fehlversuche := 0 } } = .anerkennungUnzulaessig ∧
    gesamt { deutsch := { stand := .anerkannt, fehlversuche := 0 }, mathematik := beurteiltPositiv .genuegend,
             fremdsprache := { stand := .entfallen, fehlversuche := 0 },
             fachbereich := { stand := .entfallen, fehlversuche := 0 } } = .bestanden := by decide

/-- Die Grenze der Wiederholungen am Beispiel: Nach drei Fehlversuchen noch „läuft“, nach vier „gescheitert“. -/
theorem gescheitert_grenze :
    gesamt { alleBeurteilt with mathematik := { stand := .beurteilt .nichtGenuegend, fehlversuche := 3 } } = .laeuft ∧
    gesamt { alleBeurteilt with mathematik := { stand := .beurteilt .nichtGenuegend, fehlversuche := 4 } } = .gescheitert := by
  decide

/-- Hilfssatz: Entfallene oder anerkannte Teilprüfungen sind erledigt und nicht vor der Kommission abzulegen. -/
theorem entfallen_oder_anerkannt (t : Teilstand) (h : t.stand = .anerkannt ∨ t.stand = .entfallen) :
    teilergebnis t = .erledigt ∧ vorKommission t = false := by
  rcases h with h | h <;> simp [teilergebnis, vorKommission, h]

/-- **Sind alle vier Teilprüfungen entfallen oder anerkannt, ist die Anerkennung unzulässig** (§ 8b Abs 4, Lesart des
    Kopfes, Annahme 3), gleich wie viele Fehlversuche eingetragen sind. -/
theorem alle_anerkannt_unzulaessig (s : Pruefungsstand)
    (h : ∀ t ∈ s.liste, t.stand = .anerkannt ∨ t.stand = .entfallen) : gesamt s = .anerkennungUnzulaessig := by
  have hg : ¬ (s.liste.any (fun t => teilergebnis t == .gescheitert) = true) := by
    intro hh
    obtain ⟨t, ht, hx⟩ := List.any_eq_true.mp hh
    have := (entfallen_oder_anerkannt t (h t ht)).1
    simp [this] at hx
  have hv : ¬ (s.liste.any vorKommission = true) := by
    intro hh
    obtain ⟨t, ht, hx⟩ := List.any_eq_true.mp hh
    have := (entfallen_oder_anerkannt t (h t ht)).2
    simp [this] at hx
  have hv' : (!(s.liste.any vorKommission)) = true := by simpa using hv
  unfold gesamt
  simp [hg, hv']

/-- Beispiel für `alle_anerkannt_unzulaessig`: zwei anerkannt, zwei entfallen. -/
theorem alle_anerkannt_beispiel :
    gesamt ⟨⟨.anerkannt, 0⟩, ⟨.anerkannt, 0⟩, ⟨.entfallen, 0⟩, ⟨.entfallen, 2⟩⟩ = .anerkennungUnzulaessig ∧
    gesamt ⟨⟨.anerkannt, 0⟩, ⟨.anerkannt, 0⟩, ⟨.anerkannt, 0⟩, ⟨.anerkannt, 0⟩⟩ = .anerkennungUnzulaessig := by decide

end AustrianLawLean.BRPG.Pruefung
