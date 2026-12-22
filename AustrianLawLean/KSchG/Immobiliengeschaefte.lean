import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.MaklerG.Allgemein

/-!
# Immobiliengeschäfte: Rücktritt, Aufklärung des Maklers, Alleinvermittlung, Schriftform (§§ 30a, 30b, 30c, 31 KSchG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Konsumentenschutzgesetz (KSchG, Gesetzesnummer `10002462`): § 30a (`NOR40162138`), § 30b (`NOR40045314`), § 30c (`NOR12038561`), § 31 (`NOR12039285`).
Verweise: § 3 Abs 4 KSchG (Form und Absendung des Rücktritts, `KSchG.Ruecktritt`), §§ 2, 3, 9, 10, 14, 15, 28 und 39 MaklerG (gerechnet in den Modulen unter `MaklerG`; die Mäßigung nach § 3 Abs 4 in `MaklerG.Allgemein`, die Provision in `MaklerG.Provision`).

Zitate:
* **§ 30a KSchG:**
  * § 30a Abs 1: „Gibt ein Verbraucher eine Vertragserklärung, die auf den Erwerb eines Bestandrechts, eines sonstigen Gebrauchs- oder Nutzungsrechts oder des Eigentums an einer Wohnung, an einem Einfamilienwohnhaus oder an einer Liegenschaft, die zum Bau eines Einfamilienwohnhauses geeignet ist, am selben Tag ab, an dem er das Vertragsobjekt das erste Mal besichtigt hat, so kann er von seiner Vertragserklärung zurücktreten, sofern der Erwerb der Deckung des dringenden Wohnbedürfnisses des Verbrauchers oder eines nahen Angehörigen dienen soll.“
  * § 30a Abs 2 Satz 1: „Der Rücktritt kann binnen einer Woche nach der Vertragserklärung des Verbrauchers erklärt werden.“
  * § 30a Abs 2 Satz 2: „Ist ein Makler eingeschritten und wird die Rücktrittserklärung an diesen gerichtet, so gilt der Rücktritt auch für einen im Zug der Vertragserklärung geschlossenen Maklervertrag.“
  * § 30a Abs 2 Satz 3: „Im übrigen gilt für die Rücktrittserklärung § 3 Abs. 4.“
  * § 30a Abs 3 Satz 1: „Die Frist des Abs. 2 beginnt erst zu laufen, sobald der Verbraucher eine Zweitschrift seiner Vertragserklärung und eine schriftliche Belehrung über das Rücktrittsrecht erhalten hat.“
  * § 30a Abs 3 Satz 2: „Das Rücktrittsrecht erlischt jedoch spätestens einen Monat nach dem Tag der erstmaligen Besichtigung.“
  * § 30a Abs 3 Satz 3: „Rücktrittsrechte, die dem Verbraucher nach anderen Bestimmungen – insbesondere nach §§ 11 ff. FAGG – zustehen, bleiben unberührt.“
  * § 30a Abs 4: „Die Zahlung eines Angelds, Reugelds oder einer Anzahlung vor Ablauf der Rücktrittsfrist kann nicht wirksam vereinbart werden.“
* **§ 30b KSchG:**
  * § 30b Abs 1 Satz 1: „Der Immobilienmakler hat vor Abschluß des Maklervertrags dem Auftraggeber, der Verbraucher ist, mit der Sorgfalt eines ordentlichen Immobilienmaklers eine schriftliche Übersicht zu geben, aus der hervorgeht, daß er als Makler einschreitet, und die sämtliche dem Verbraucher durch den Abschluß des zu vermittelnden Geschäfts voraussichtlich erwachsenden Kosten, einschließlich der Vermittlungsprovision, ausweist.“
  * § 30b Abs 1 Satz 2: „Die Höhe der Vermittlungsprovision ist gesondert anzuführen; auf ein allfälliges wirtschaftliches oder familiäres Naheverhältnis im Sinn des § 6 Abs. 4 dritter Satz MaklerG ist hinzuweisen.“
  * § 30b Abs 1 Satz 3: „Wenn der Immobilienmakler kraft Geschäftsgebrauchs als Doppelmakler tätig sein kann, hat diese Übersicht auch einen Hinweis darauf zu enthalten.“
  * § 30b Abs 1 Satz 4: „Bei erheblicher Änderung der Verhältnisse hat der Immobilienmakler die Übersicht entsprechend richtigzustellen.“
  * § 30b Abs 1 Satz 5: „Erfüllt der Makler diese Pflichten nicht spätestens vor einer Vertragserklärung des Auftraggebers zum vermittelten Geschäft, so gilt § 3 Abs. 4 MaklerG.“
  * § 30b Abs 2 Satz 1: „Der Immobilienmakler hat dem Auftraggeber die nach § 3 Abs. 3 MaklerG erforderlichen Nachrichten schriftlich mitzuteilen.“
  * § 30b Abs 2 Satz 2: „Zu diesen zählen jedenfalls auch sämtliche Umstände, die für die Beurteilung des zu vermittelnden Geschäfts wesentlich sind.“
* **§ 30c KSchG:**
  * § 30c Abs 1 Satz 1: „Die Dauer von Alleinvermittlungsaufträgen (§ 14 Abs. 2 MaklerG) von Verbrauchern darf höchstens vereinbart werden mit“
  * § 30c Abs 1 Z 1: „drei Monaten für die Vermittlung von Bestandverträgen über Wohnungen oder sonstigen den Gebrauch oder die Nutzung von Wohnungen betreffenden Verträgen;“
  * § 30c Abs 1 Z 2: „sechs Monaten für die Vermittlung von Verträgen zur Veräußerung oder zum Erwerb des Eigentums an Wohnungen, Einfamilienwohnhäusern und einzelnen Grundstücken, die zum Bau eines Einfamilienwohnhauses geeignet sind.“
  * § 30c Abs 2: „Wenn besondere Umstände vorliegen, die die Vermittlung wesentlich erschweren oder verzögern, darf auch eine entsprechend längere als die in Abs. 1 bestimmte Frist vereinbart werden.“
* **§ 31 KSchG:**
  * § 31 Abs 1 Satz 1: „Die folgenden Vereinbarungen sind nur rechtswirksam, wenn sie ausdrücklich und schriftlich erfolgen:“
  * § 31 Abs 1 Z 1: „Vereinbarung des Ersatzes von Aufwendungen auf Grund von zusätzlichen Aufträgen (§ 9 MaklerG);“
  * § 31 Abs 1 Z 2: „Abschluß und Verlängerung von Alleinvermittlungsaufträgen (§ 14 MaklerG);“
  * § 31 Abs 1 Z 3: „besondere Vereinbarungen für Fälle fehlenden Vermittlungserfolgs (§ 15 MaklerG).“
  * § 31 Abs 2: „Von den Bestimmungen der §§ 30a bis 31 Abs. 1 sowie von § 2 Abs. 2, § 3, § 9, § 10, § 28 Z 4 und Z 5 sowie § 39 MaklerG darf nicht zum Nachteil des Verbrauchers abgegangen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Das Modul prüft den Rücktritt bei Besichtigung und Vertragserklärung am selben Tag samt seinen Fristen (§ 30a), die schriftliche Übersicht des Immobilienmaklers samt Rechtsfolge (§ 30b),
die Höchstdauer von Alleinvermittlungsaufträgen (§ 30c) und die Schriftform und Unabdingbarkeit (§ 31). Unbestimmte Merkmale (dringendes Wohnbedürfnis, Vollständigkeit der Kostenübersicht, Ausdrücklichkeit,
besondere Umstände, Nachteil) sind Wertungen; fehlt ein Tatsachenmerkmal feststehend, ist das Ergebnis nein.

## Rechtsprechung

Abfragen am 15. 12. 2026 (`tools/paket_vorbereiten.py`, RIS Justiz, mit Text): § 30a (4 Treffer), § 30b (18 Treffer, zehn abgerufen), § 30c (0), § 31 (5). VwGH und VfGH: nicht abgefragt.
Zu § 30c: 0 Treffer heißt nur, dass das RIS unter „KSchG §30c“ nichts verzeichnet; ob die Bestimmung anders zitiert wird, ist nicht geprüft. Jeder abgerufene Rechtssatz wurde gelesen.

**Im Modell abgebildet:**
* **OGH RS0124951** (`ECLI:AT:OGH0002:2009:RS0124951`): »grundsätzlich der Kalendertag der erstmaligen persönlichen Besichtigung des Kaufobjekts und der Abgabe der Vertragserklärung zu verstehen ist«;
  ausnahmsweise besteht das Recht auch, wenn die Vertragserklärung am folgenden Kalendertag abgegeben wird und der Verbraucher »aufgrund besonderer Umstände keine Gelegenheit hatte, zwischen Besichtigung und Vertragserklärung die Vor- und Nachteile des Geschäfts abzuwägen«.
  Das Modell: `tagesBezug` (derselbe Tag: ja; Folgetag: Wertung `keineGelegenheitZumAbwaegen`; sonst nein).
* **OGH RS0116951** (`ECLI:AT:OGH0002:2002:RS0116951`): »Beim Rücktrittsrecht nach §30a Abs1 KSchG kommt es nur auf die erstmalige Besichtigung des Objekts durch den präsumptiven Erwerber an.« Eine frühere Besichtigung durch einen Dritten (hier: Ehegatten) wird nicht zugerechnet.
  Das Modell: `erstbesichtigung` ist die des Verbrauchers selbst.
* **OGH RS0111058** (`ECLI:AT:OGH0002:1998:RS0111058`): »Eine Mäßigung des Provisionsanspruches nach § 30b KSchG in Verbindung mit § 3 Abs 4 MaklerG hat nur dann zu erfolgen, wenn die Verdienstlichkeit des Maklers durch diesen Pflichtverstoß geringer als ohne diesen einzustufen ist«.
  Das Modell: `maessigungMoeglich`.
* **OGH RS0115514** (`ECLI:AT:OGH0002:2001:RS0115514`): »Die Provisionsminderung wegen eines Verstoßes gegen § 30b Abs 1 KSchG kann nicht deshalb abgelehnt werden, weil das Geschäft nicht anders abgewickelt worden wäre, hätte der Auftraggeber ein Hinweisblatt ausgefolgt erhalten.«
  Das Modell kennt dieses Merkmal nicht; die Minderung hängt nur von der Verdienstlichkeit ab.
* **OGH RS0131958** (`ECLI:AT:OGH0002:2018:RS0131958`): »Eine Unterfertigung der schriftlichen Übersicht durch den Verbraucher ist somit nicht erforderlich.« Das Modell: `unterfertigung_unerheblich`.
* **OGH RS0129488** (`ECLI:AT:OGH0002:2014:RS0129488`): Schriftform nach § 31 Abs 1 verlangt »einen geschriebenen Text und die Unterschriften der Parteien«; die Ausdrücklichkeit ist dahin zu verstehen, »dass die schriftliche Vereinbarung eine dem Verbraucher deutlich erkennbare und eindeutige Regelung enthalten muss«;
  die Vereinbarung ist sonst »rechtsunwirksam«. Das Modell: `wirksamAbs1`.
* **OGH RS0130739** (`ECLI:AT:OGH0002:2016:RS0130739`): »Das Abgehen der Parteien von einer von ihnen vereinbarten aufschiebenden Bedingung ist mangels Einhaltung der in § 31 Abs 1 KSchG normierten Form nicht wirksam.« Das Modell führt es als zusätzliche Vereinbarungsart (`wegfallAufschiebenderBedingung`), die der Wortlaut der Z 1 bis 3 nicht nennt.
* **OGH RS0111055** (`ECLI:AT:OGH0002:1998:RS0111055`): »§ 30b KSchG ist insoweit zwingendes Recht, als von dieser Bestimmung nicht zu Lasten des Verbrauchers abgewichen werden darf.« und **OGH RS0114076** (`ECLI:AT:OGH0002:2000:RS0114076`): »Diese Regelung stellt gemäß § 31 Abs 2 KSchG zwingendes Recht dar«. Bestätigt den Wortlaut des § 31 Abs 2; Modell `abweichungWirksam`.

**Gelesen, im Modell nicht abgebildet (Einordnung):**
* **OGH RS0128134** (`ECLI:AT:OGH0002:2012:RS0128134`): »Das Rücktrittsrecht nach § 30a KSchG steht dem Verbraucher im Gegensatz zu jenem nach § 3 KSchG unabhängig davon zu, ob er den geschäftlichen Kontakt selbst angebahnt hat«. Das Modell hat kein Merkmal der Anbahnung.
* **OGH RS0128133** (`ECLI:AT:OGH0002:2012:RS0128133`): »Auch die Bestimmung des § 30a KSchG bezweckt den Schutz des Verbrauchers vor einer unüberlegten Vertragsentscheidung«. Zweck, nicht modelliert.
* **OGH RS0115515** (`ECLI:AT:OGH0002:2001:RS0115515`): »§ 30b KSchG ist nur anzuwenden, wenn der Käufer die Liegenschaft gekauft hat, um dort seinen Hauptwohnsitz und nicht auch die Betriebsstätte seines Unternehmens zu begründen.« Das gemischte Geschäft steht in `KSchG.GemischterZweck`; hier ist `auftraggeberVerbraucher` Eingabe.
* **OGH RS0109995** (`ECLI:AT:OGH0002:1998:RS0109995`): »Ähnlich der Vertragsstrafe gemäß § 1336 ABGB ist der Provisionsanspruch des Maklers bei schuldhafter Pflichtverletzung auch dann zu mäßigen, wenn kein Schade eingetreten ist.« Ergänzt die Mäßigung; die Höhe bleibt Ermessen.
* **OGH RS0109996** (`ECLI:AT:OGH0002:1998:RS0109996`): »Der Immobilienmakler ist Sachverständiger im Sinne des § 1299 ABGB.« und **OGH RS0116465** (`ECLI:AT:OGH0002:2002:RS0116465`): Aufklärung (zumindest) von Verbrauchern, »ob der Nutzung der Gebäude zu Wohnzwecken keine rechtlichen, möglicherweise gar nicht behebbare Hindernisse entgegenstehen«.
  Inhalt der Aufklärungspflicht nach § 3 Abs 3 MaklerG, nicht modelliert.
* **OGH RS0112587** (`ECLI:AT:OGH0002:1999:RS0112587`): »Aus der Lehre und der Judikatur ist eine besondere Nachforschungspflicht des Maklers nicht ableitbar.« Inhalt der Aufklärungspflicht, nicht modelliert.

**Gelesen und gestrichen:** RS0118179 (beachtenswerter Grund nach § 15 Abs 1 Z 1 MaklerG, betrifft nicht § 30b) und RWH0000025 (Pauschalreise, Abflugverspätung; nicht einschlägig).
Bei § 30b (18 Treffer) sind nur zehn Rechtssätze abgerufen; die übrigen sind nicht gelesen.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung festgestellt, die ein Auseinandergehen belegt.

**Wortlautfragen** (nicht als Spannung geführt):
* § 30a Abs 3 Satz 2 nennt das Erlöschen „einen Monat nach dem Tag der erstmaligen Besichtigung“. Das Modell nimmt als letzten Tag den gleichnamigen Tag des Folgemonats (Klemmregel am Monatsende, wie `Grundlagen.Datum.plusMonate`), Annahme 2.
* § 30a Abs 3 Satz 1 lässt die Frist des Abs 2 erst laufen, „sobald“ der Verbraucher Zweitschrift und Belehrung erhalten hat; die Frist läuft nach Abs 2 „nach der Vertragserklärung“. Das Modell beginnt sie mit dem späteren der beiden Tage und
  lässt sie ohne Erhalt von Zweitschrift und Belehrung gar nicht laufen (dann gilt nur die Monatsfrist).
* § 31 Abs 1 verlangt „ausdrücklich und schriftlich“, nennt aber keine Unterschrift. Nach RS0129488 gehören die Unterschriften der Parteien zur Schriftform; bei der Übersicht nach § 30b verlangt RS0131958 keine Unterfertigung. Das Modell trennt beides:
  die Vereinbarung nach § 31 Abs 1 braucht die Unterschriften (Rechtsprechung), die Übersicht nach § 30b nicht (`unterfertigung_unerheblich`).
* § 30b Abs 1 Satz 5 sagt nur, es gelte § 3 Abs 4 MaklerG, wenn der Makler die Pflichten „nicht spätestens vor einer Vertragserklärung des Auftraggebers zum vermittelten Geschäft“ erfüllt. Dessen Rechtsfolge rechnet `MaklerG.Allgemein.maessigung`;
  dieses Modul führt, dass die Bestimmung gilt (`folgeParagraph3Abs4MaklerG`), und ruft die Mäßigung mit der Verdienstlichkeit nach RS0111058 auf (Annahme: die Pflichten des § 30b sind wesentlich). Die Rechtsfolge hängt nur an der Lage gegenüber der Vertragserklärung: Eine Übersicht
  nach dem Abschluss des Maklervertrags, aber vor der Vertragserklärung verletzt Satz 1 („vor Abschluß des Maklervertrags“), löst aber nach dem Wortlaut des Satzes 5 die Rechtsfolge nicht aus; ob sie aus Satz 1 allein folgt,
  sagt der Text nicht (`offen`, `uebersicht_zwischen_maklervertrag_und_vertragserklaerung`).
* § 30a Abs 4 spricht vom „Ablauf der Rücktrittsfrist“. Läuft die Wochenfrist des Abs 2 (noch) nicht, weil Zweitschrift und Belehrung fehlen, bleibt offen, welche Frist gemeint ist. Das Modell nimmt den früheren
  der beiden Tage, Wochenfrist und Erlöschen (`ruecktrittsfristEnde`).
* § 30a Abs 4 verbietet, die „Zahlung“ vor Ablauf der Rücktrittsfrist zu vereinbaren. Maßgeblich ist nach dem Wortlaut der vereinbarte Zahlungstermin, nicht der Tag der Vereinbarung: Ein Termin bis zum Fristende ist unwirksam
  (`nein`); ein Termin danach fällt nicht unter den Wortlaut (`offen`, nie `ja`), auch wenn die Vereinbarung innerhalb der Frist getroffen wurde (`zahlungsvereinbarung_zahlung_nach_fristablauf_offen`).
* **Fristende an einem Samstag, Sonntag oder Feiertag** (§ 30a Abs 2 und 3): Das Modell rechnet mit `Grundlagen.Fristende` (`Regel.zivilrecht`, Art 5 EuFrÜb, Voreinstellung des Zivilrechts nach Haralds Entscheidung 12./13. 12. 2026): Die Frist
  schließt den nächsten Werktag ein. Das gilt für die Erklärungsfrist des Abs 2 und, als Annahme, auch für das Erlöschen nach Abs 3 Satz 2 (Erklärung bis zum letzten Tag). Der Karfreitag ist offen (Notifikation, Issue #832), die Ergebnisse
  sind dann `offen` (`karfreitag_ende_offen`). Den Wortlaut der Spannung zwischen § 903 Satz 3 ABGB und Art 5 EuFrÜb führt `Grundlagen.Fristende`.
* § 30c Abs 1 spricht von „Monaten“, ohne Beginn und Berechnung zu nennen; das Modell rechnet in ganzen Monaten (Annahme 4).

## Befunde

* **Rücktritt (§ 30a): Dasselbe Datum von Besichtigung und Vertragserklärung begründet das Recht, der Folgetag nur bei fehlender Gelegenheit zum Abwägen, später nie (`tagesBezug_selber_tag`, `tagesBezug_spaeter_nein`, `tagesBezug_folgetag`).**
  Ohne Verbraucher, ohne einen Erwerb der genannten Art oder ohne Wohnung, Einfamilienwohnhaus oder geeignetes Grundstück gibt es das Recht nicht (`kein_verbraucher_kein_recht`).
* **Frist (§ 30a Abs 2 und 3): eine Woche ab dem späteren von Vertragserklärung und Erhalt der Belehrung, nie über einen Monat nach der Besichtigung; ein Fristende auf einem freien Tag rückt auf den nächsten Werktag (`nach_erloeschen_kein_ruecktritt`, `ohne_belehrung_nur_monatsfrist`, `frist_grenzfaelle`, `frist_ende_samstag`, `erloeschen_monatsende`).**
  **Zahlung (Abs 4): Maßgeblich ist der Zahlungstermin; bis zum Fristende `nein`, danach `offen` (`zahlungsvereinbarung_grenzfall`, `zahlungsvereinbarung_zahlung_nach_fristablauf_offen`).**
* **Übersicht (§ 30b): Ohne Schriftlichkeit oder Zeitpunkt vor Vertragserklärung ist die Pflicht nicht erfüllt (`nicht_schriftlich_nicht_erfuellt`); die Unterschrift des Verbrauchers ist unerheblich (`unterfertigung_unerheblich`);
  die Rechtsfolge des Satzes 5 tritt bei Übergabe nicht spätestens vor der Vertragserklärung ein, was sonst der Inhalt sagt (`verspaetet_folge_ja`); eine Übergabe zwischen Maklervertrag und Vertragserklärung verletzt Satz 1, die Rechtsfolge bleibt `offen` (`uebersicht_zwischen_maklervertrag_und_vertragserklaerung`).** Der Abs 2 Satz 2 sagt „jedenfalls“: wesentliche Umstände gehören zu den Nachrichten, unwesentliche sind offen, nicht nein (`unwesentlich_nicht_nein`).
* **Alleinvermittlung (§ 30c): drei Monate für Bestand an Wohnungen, sechs für Veräußerung und Erwerb; länger nur bei besonderen Umständen, und dann bleibt das Maß offen (`dauer_grenzfaelle`, `laenger_ohne_umstaende_nein`, `laenger_mit_umstaenden_offen`).**
* **Schriftform (§ 31): ohne Schriftform oder Unterschriften sind die Vereinbarungen unwirksam (`ohne_schriftform_unwirksam`); sonstige Vereinbarungen regelt § 31 nicht (`sonstige_offen`).**
  Nachteilige Abweichung von den zwingenden Bestimmungen ist unwirksam (`nachteil_unwirksam`); über günstige Abweichungen sagt § 31 Abs 2 nichts (`offen`, `vorteil_offen`).
* **Nicht-Leerheit:** `beispiele_ruecktritt`, `beispiele_dauer`, `beispiele_form` erreichen alle drei Ausgänge.

**Annahmen:** (1) Die Rücktrittserklärung ist an keine Form gebunden und die Frist gewahrt, wenn die Erklärung bis zum letzten Tag abgesendet wird (§ 30a Abs 2 Satz 3 mit § 3 Abs 4, `kannErklaeren`); fällt der letzte Tag auf einen freien Tag, gilt der nächste Werktag (`Grundlagen.Fristende`).
(2) Der letzte Tag der Monatsfrist ist der gleichnamige Tag des Folgemonats (`Grundlagen.Datum.plusMonate`); der letzte Tag der Wochenfrist ist der siebte Tag nach dem Beginn (der Tag des Beginns zählt nicht mit). Daten ab dem Jahr 2000 (Tageszählung `Datum.toTag`).
(3) Zeitpunkte des § 30b sind natürliche Zahlen in beliebiger Einheit, kleiner heißt früher; gleichzeitig ist nicht „vor“. (4) Die Dauer eines Alleinvermittlungsauftrags wird in ganzen Monaten angegeben.
(5) Ob die Voraussetzungen des Abs 1 des § 30a durch den Verbraucher oder einen nahen Angehörigen erfüllt sind (dringendes Wohnbedürfnis), ist Wertung.

## Nicht modelliert

* @nicht-modelliert p30a/abs3/satz3: Rücktrittsrechte nach anderen Bestimmungen (§§ 11 ff FAGG) bleiben unberührt; das FAGG-Recht steht in `FAGG.Verbraucherkauf`, die Vorschrift enthält keine eigene Rechenregel.
* Die Aufklärungspflicht des Maklers nach § 3 Abs 3 MaklerG selbst (Inhalt der „erforderlichen Nachrichten“) (die Mäßigung nach § 3 Abs 4 und die Alleinvermittlung nach § 14 MaklerG stehen in den Modulen unter `MaklerG`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 30a, 30b, 30c, 31 KSchG (Rücktritt bei Besichtigung am selben Tag, Übersicht des Immobilienmaklers, Höchstdauer der Alleinvermittlung, Schriftform), OGH RS0124951, RS0116951, RS0111058, RS0131958, RS0129488, RS0130739 | `tagesBezug_selber_tag`, `nach_erloeschen_kein_ruecktritt`, `frist_grenzfaelle`, `unterfertigung_unerheblich`, `verspaetet_folge_ja`, `dauer_grenzfaelle`, `ohne_schriftform_unwirksam`, `nachteil_unwirksam`

namespace AustrianLawLean.KSchG.Immobiliengeschaefte

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Hilfssatz: Ein `nein` rechts macht jedes „und“ zu `nein` (Kleene). -/
theorem und_nein_rechts (a : Wertung) : und a .nein = .nein := by cases a <;> rfl

/-! ## Rücktritt bei Besichtigung und Vertragserklärung am selben Tag (§ 30a) -/

/-- @key p30a/abs1

    Das Objekt des Erwerbs nach § 30a Abs 1: Wohnung, Einfamilienwohnhaus oder eine zum Bau eines Einfamilienwohnhauses geeignete Liegenschaft; `sonstiges` für alles andere. -/
inductive Objekt where
  | wohnung
  | einfamilienwohnhaus
  | liegenschaftGeeignetFuerEinfamilienwohnhaus
  | sonstiges
  deriving DecidableEq, Repr

/-- @key p30a/abs1

    Sachverhalt des Rücktrittsrechts nach § 30a Abs 1. Alle Felder sind Pflichtfelder. -/
structure Lage30a where
  /-- Der Erklärende ist Verbraucher. -/
  verbraucher : Bool
  /-- Die Vertragserklärung ist auf den Erwerb eines Bestandrechts, eines sonstigen Gebrauchs- oder Nutzungsrechts oder des Eigentums gerichtet. -/
  erwerbVonRecht : Bool
  /-- Das Objekt. -/
  objekt : Objekt
  /-- Der Tag der erstmaligen Besichtigung durch den Verbraucher selbst (RS0116951). -/
  erstbesichtigung : Datum
  /-- Der Tag der Vertragserklärung des Verbrauchers. -/
  vertragserklaerung : Datum
  /-- Der Verbraucher hatte wegen besonderer Umstände keine Gelegenheit, zwischen Besichtigung und Vertragserklärung abzuwägen (RS0124951; nur beim Folgetag erheblich). -/
  keineGelegenheitZumAbwaegen : Wertung
  /-- Der Erwerb soll der Deckung des dringenden Wohnbedürfnisses des Verbrauchers oder eines nahen Angehörigen dienen. -/
  dringendesWohnbeduerfnis : Wertung

/-- @key p30a/abs1

    § 30a Abs 1 mit RS0124951: „am selben Tag“ ist der Kalendertag; ausnahmsweise der Folgetag, wenn der Verbraucher wegen besonderer Umstände keine Gelegenheit zum Abwägen hatte (Wertung); sonst `nein`. -/
def tagesBezug (l : Lage30a) : Wertung :=
  if l.vertragserklaerung = l.erstbesichtigung then .ja
  else if l.vertragserklaerung = Datum.folgetag l.erstbesichtigung then l.keineGelegenheitZumAbwaegen
  else .nein

/-- @key p30a/abs1

    § 30a Abs 1: Besteht das Rücktrittsrecht dem Grunde nach? Verbraucher, Erwerb der genannten Art, geeignetes Objekt, Tagesbezug und dringendes Wohnbedürfnis. -/
def hatRuecktrittsrecht (l : Lage30a) : Wertung :=
  und (ofBool (l.verbraucher && l.erwerbVonRecht && decide (l.objekt ≠ .sonstiges))) (und (tagesBezug l) l.dringendesWohnbeduerfnis)

/-- Rechtsprechungssatz (RS0124951): Am selben Kalendertag wie die Besichtigung begründet die Vertragserklärung das Tagesmerkmal. -/
theorem tagesBezug_selber_tag (l : Lage30a) (h : l.vertragserklaerung = l.erstbesichtigung) : tagesBezug l = .ja := by
  simp [tagesBezug, h]

/-- Rechtsprechungssatz (RS0124951): Am Folgetag hängt das Merkmal an den besonderen Umständen, nicht am Datum allein. -/
theorem tagesBezug_folgetag (l : Lage30a) (h : l.vertragserklaerung = Datum.folgetag l.erstbesichtigung)
    (h2 : Datum.folgetag l.erstbesichtigung ≠ l.erstbesichtigung) : tagesBezug l = l.keineGelegenheitZumAbwaegen := by
  simp [tagesBezug, h, h2]

/-- Beispiele (§ 30a Abs 1, Folgetag, auch über das Monatsende): Am Folgetag der Besichtigung (31. 10. 2026, Folgetag 1. 11.) gibt das Merkmal die Wertung der besonderen Umstände weiter: `ja`, `nein`, `offen`.
    Zwei Tage danach: `nein`. Das ergänzt den Satz `tagesBezug_folgetag`, den eine Mutation der Definition nicht prüfen kann (keine Konstante im Satz). -/
theorem beispiele_folgetag :
    tagesBezug ⟨true, true, .wohnung, ⟨2026, 10, 31⟩, ⟨2026, 11, 1⟩, .ja, .ja⟩ = .ja ∧
    tagesBezug ⟨true, true, .wohnung, ⟨2026, 10, 31⟩, ⟨2026, 11, 1⟩, .nein, .ja⟩ = .nein ∧
    tagesBezug ⟨true, true, .wohnung, ⟨2026, 10, 31⟩, ⟨2026, 11, 1⟩, .offen, .ja⟩ = .offen ∧
    tagesBezug ⟨true, true, .wohnung, ⟨2026, 10, 31⟩, ⟨2026, 11, 2⟩, .ja, .ja⟩ = .nein := by
  decide +kernel

/-- Befund (§ 30a Abs 1): Mehr als einen Tag danach gibt es das Recht nicht (sofern die Vertragserklärung weder am Tag noch am Folgetag liegt). -/
theorem tagesBezug_spaeter_nein (l : Lage30a) (h1 : l.vertragserklaerung ≠ l.erstbesichtigung)
    (h2 : l.vertragserklaerung ≠ Datum.folgetag l.erstbesichtigung) : tagesBezug l = .nein := by
  simp [tagesBezug, h1, h2]

/-- Befund (§ 30a Abs 1): Wer nicht Verbraucher ist, hat kein Rücktrittsrecht. -/
theorem kein_verbraucher_kein_recht (l : Lage30a) (h : l.verbraucher = false) : hatRuecktrittsrecht l = .nein := by
  simp [hatRuecktrittsrecht, h, ofBool, und]

/-- @key p30a/abs2/satz1, p30a/abs2/satz3, p30a/abs3/satz1, p30a/abs3/satz2

    Die zeitliche Lage nach § 30a Abs 2 und 3. -/
structure Frist30a where
  /-- Der Tag der erstmaligen Besichtigung. -/
  erstbesichtigung : Datum
  /-- Der Tag der Vertragserklärung des Verbrauchers. -/
  vertragserklaerung : Datum
  /-- Der Tag, an dem der Verbraucher Zweitschrift und schriftliche Belehrung erhalten hat (`none`: noch nicht). -/
  zweitschriftUndBelehrung : Option Datum

/-- Der spätere von zwei Tagen. -/
def spaeter (a b : Datum) : Datum := if Datum.le a b then b else a

/-- § 30a Abs 2 Satz 1 und Abs 3 Satz 1: Letzter Tag der Wochenfrist: sieben Tage nach dem späteren von Vertragserklärung und Erhalt von Zweitschrift und Belehrung; `none`, solange beides nicht erhalten ist (die Frist läuft nicht). -/
def wochenfristEnde (f : Frist30a) : Option Datum :=
  f.zweitschriftUndBelehrung.map fun b => Datum.plusTage (spaeter f.vertragserklaerung b) 7

/-- § 30a Abs 3 Satz 2: Letzter Tag des Rücktrittsrechts (rechnerisch): einen Monat nach dem Tag der erstmaligen Besichtigung (Annahme 2); fehlt der Tag im Folgemonat, der letzte Tag des Monats. -/
def erloeschenEnde (f : Frist30a) : Datum := Datum.plusMonate f.erstbesichtigung 1

open AustrianLawLean.Grundlagen.Fristende (Regel argKalender Ende) in
/-- Das Fristende nach der Verschiebung auf den nächsten Werktag (`Grundlagen.Fristende`, `Regel.zivilrecht`): `karfreitag` ist die Wertung, ob der notifizierte Karfreitag noch ein Tag ist, der wie ein
    gesetzlicher Feiertag behandelt wird (Voreinstellung `offen`, Issue #832). -/
def verschobenesEnde (karfreitag : Wertung) (rechnerisch : Datum) : Ende :=
  Regel.zivilrecht.ende (argKalender karfreitag) (Datum.toTag rechnerisch)

open AustrianLawLean.Grundlagen.Fristende (Ende) in
/-- Ist ein Absenden am `tag` bis zum verschobenen Fristende rechtzeitig? `ja` bis zum frühesten möglichen, `nein` nach dem spätesten, dazwischen `offen`. -/
def bisZumEnde (karfreitag : Wertung) (rechnerisch tag : Datum) : Wertung :=
  (verschobenesEnde karfreitag rechnerisch).rechtzeitig (Datum.toTag tag)

/-- @key p30a/abs2/satz3

    § 30a Abs 2 Satz 3 mit § 3 Abs 4: Ist die Rücktrittserklärung am Absendetag noch rechtzeitig? Formfrei; die Frist ist gewahrt, wenn bis zum letzten Tag abgesendet wird; fällt dieser auf einen Samstag, Sonntag oder
    Feiertag, gilt der nächste Werktag (Annahme 1). `offen`, wenn das Ergebnis nur an der Notifikation des Karfreitags hängt. -/
def kannErklaeren (f : Frist30a) (absendetag : Datum) (karfreitag : Wertung := .offen) : Wertung :=
  und (match wochenfristEnde f with
    | none => .ja
    | some e => bisZumEnde karfreitag e absendetag)
    (bisZumEnde karfreitag (erloeschenEnde f) absendetag)

/-- Befund (§ 30a Abs 3 Satz 2): Nach dem Erlöschen ist der Rücktritt nie rechtzeitig, auch wenn die Belehrung fehlt oder spät kam. -/
theorem nach_erloeschen_kein_ruecktritt (f : Frist30a) (t : Datum) (k : Wertung) (h : bisZumEnde k (erloeschenEnde f) t = .nein) :
    kannErklaeren f t k = .nein := by
  simp [kannErklaeren, h, und_nein_rechts]

/-- Befund (§ 30a Abs 3 Satz 1 und 2): Ohne Zweitschrift und Belehrung läuft die Wochenfrist nicht; es gilt nur die Monatsfrist. -/
theorem ohne_belehrung_nur_monatsfrist (f : Frist30a) (h : f.zweitschriftUndBelehrung = none) (t : Datum) (k : Wertung) :
    kannErklaeren f t k = bisZumEnde k (erloeschenEnde f) t := by
  simp [kannErklaeren, wochenfristEnde, h, und]
  cases bisZumEnde k (erloeschenEnde f) t <;> rfl

/-- § 30a Abs 4: Letzter Tag der Rücktrittsfrist (rechnerisch), die für das Verbot der Zahlungsvereinbarung maßgeblich ist: der frühere von Ende der Wochenfrist und Erlöschen; läuft die Wochenfrist nicht, das Erlöschen (Wortlautfrage). -/
def ruecktrittsfristEnde (f : Frist30a) : Datum :=
  match wochenfristEnde f with
  | none => erloeschenEnde f
  | some e => if Datum.le e (erloeschenEnde f) then e else erloeschenEnde f

/-- @key p30a/abs4

    § 30a Abs 4: Die Zahlung eines Angelds, Reugelds oder einer Anzahlung „vor Ablauf der Rücktrittsfrist“ kann nicht wirksam vereinbart werden. Maßgeblich ist der vereinbarte **Zahlungstermin** (bei sofortiger Fälligkeit der Tag der Vereinbarung),
    nicht der Tag, an dem die Vereinbarung getroffen wird: Liegt der Termin bis zum letzten Tag der Rücktrittsfrist (bei einem freien Tag am Fristende: bis zum nächsten Werktag), ist die Vereinbarung unwirksam (`nein`).
    Danach sagt die Bestimmung nichts (`offen`, nie `ja`); ebenso, wenn nur die Notifikation des Karfreitags über die Lage des Termins entscheidet.
    **Voraussetzung:** Ein Rücktrittsrecht nach Abs 1 bis 3 besteht; das prüft der Aufrufer mit `hatRuecktrittsrecht` (diese Funktion rechnet nur die Frist). -/
def zahlungsvereinbarungWirksam (f : Frist30a) (zahlungstermin : Datum) (karfreitag : Wertung := .offen) : Wertung :=
  match bisZumEnde karfreitag (ruecktrittsfristEnde f) zahlungstermin with
  | .ja => .nein
  | _ => .offen

/-- Befund (§ 30a Abs 4, beidseitig): Besichtigung, Vertragserklärung und Belehrung am 1. 10. 2026: Ein Zahlungstermin bis zum 8. 10. ist unwirksam, am 9. 10. bleibt die Wirksamkeit offen. -/
theorem zahlungsvereinbarung_grenzfall :
    zahlungsvereinbarungWirksam ⟨⟨2026, 10, 1⟩, ⟨2026, 10, 1⟩, some ⟨2026, 10, 1⟩⟩ ⟨2026, 10, 8⟩ = .nein ∧
    zahlungsvereinbarungWirksam ⟨⟨2026, 10, 1⟩, ⟨2026, 10, 1⟩, some ⟨2026, 10, 1⟩⟩ ⟨2026, 10, 9⟩ = .offen := by
  decide +kernel

/-- Befund (§ 30a Abs 4): Maßgeblich ist der Zahlungstermin, nicht der Tag der Vereinbarung: Eine am dritten Tag der Frist getroffene Vereinbarung über eine Zahlung am 20. 10. 2026 (nach Fristablauf)
    ist vom Wortlaut nicht erfasst (`offen`), eine Zahlung am 3. 10. 2026 (innerhalb der Frist) ist unwirksam (`nein`). -/
theorem zahlungsvereinbarung_zahlung_nach_fristablauf_offen :
    zahlungsvereinbarungWirksam ⟨⟨2026, 10, 1⟩, ⟨2026, 10, 1⟩, some ⟨2026, 10, 1⟩⟩ ⟨2026, 10, 20⟩ = .offen ∧
    zahlungsvereinbarungWirksam ⟨⟨2026, 10, 1⟩, ⟨2026, 10, 1⟩, some ⟨2026, 10, 1⟩⟩ ⟨2026, 10, 3⟩ = .nein := by
  decide +kernel

/-- Befund (§ 30a Abs 4): Liegt das Fristende auf einem Wochenende, reicht das Verbot bis zum nächsten Werktag: Besichtigung, Vertragserklärung und Belehrung am Samstag, 3. 10. 2026: Wochenfrist rechnerisch bis Samstag, 10. 10.,
    verschoben auf Montag, 12. 10.; ein Zahlungstermin am 12. 10. ist unwirksam, am 13. 10. offen. -/
theorem zahlungsvereinbarung_fristende_samstag :
    zahlungsvereinbarungWirksam ⟨⟨2026, 10, 3⟩, ⟨2026, 10, 3⟩, some ⟨2026, 10, 3⟩⟩ ⟨2026, 10, 12⟩ = .nein ∧
    zahlungsvereinbarungWirksam ⟨⟨2026, 10, 3⟩, ⟨2026, 10, 3⟩, some ⟨2026, 10, 3⟩⟩ ⟨2026, 10, 13⟩ = .offen := by
  decide +kernel

/-- Befund (§ 30a Abs 4, Karfreitag): Besichtigung, Vertragserklärung und Belehrung am 27. 3. 2026: Die Wochenfrist endet rechnerisch am Karfreitag, 3. 4. 2026. Ein Zahlungstermin am 3. 4. ist unwirksam (`nein`); am 7. 4. (nach Ostermontag)
    nur dann, wenn der Karfreitag noch als notifiziert gilt (`ja` für die Notifikation: `nein`), sonst und bei offener Notifikation `offen`. -/
theorem zahlungsvereinbarung_karfreitag :
    zahlungsvereinbarungWirksam ⟨⟨2026, 3, 27⟩, ⟨2026, 3, 27⟩, some ⟨2026, 3, 27⟩⟩ ⟨2026, 4, 3⟩ = .nein ∧
    zahlungsvereinbarungWirksam ⟨⟨2026, 3, 27⟩, ⟨2026, 3, 27⟩, some ⟨2026, 3, 27⟩⟩ ⟨2026, 4, 7⟩ = .offen ∧
    zahlungsvereinbarungWirksam ⟨⟨2026, 3, 27⟩, ⟨2026, 3, 27⟩, some ⟨2026, 3, 27⟩⟩ ⟨2026, 4, 7⟩ .ja = .nein ∧
    zahlungsvereinbarungWirksam ⟨⟨2026, 3, 27⟩, ⟨2026, 3, 27⟩, some ⟨2026, 3, 27⟩⟩ ⟨2026, 4, 7⟩ .nein = .offen := by
  decide +kernel

/-- Grenzfälle (§ 30a Abs 2 und 3, beidseitig): Besichtigung, Vertragserklärung und Belehrung am 1. 10. 2026 (Donnerstag): am 8. 10. rechtzeitig, am 9. 10. nicht. Belehrung erst am 20. 10.: Wochenfrist bis 27. 10.,
    Ende der Monatsfrist 1. 11. 2026 (Sonntag, verschoben auf Montag, 2. 11.): am 27. 10. rechtzeitig, am 28. 10. nicht. Belehrung erst am 30. 10.: die Wochenfrist reicht über das Ende der Monatsfrist hinaus; am 2. 11. rechtzeitig,
    am 3. 11. nicht. -/
theorem frist_grenzfaelle :
    kannErklaeren ⟨⟨2026, 10, 1⟩, ⟨2026, 10, 1⟩, some ⟨2026, 10, 1⟩⟩ ⟨2026, 10, 8⟩ = .ja ∧
    kannErklaeren ⟨⟨2026, 10, 1⟩, ⟨2026, 10, 1⟩, some ⟨2026, 10, 1⟩⟩ ⟨2026, 10, 9⟩ = .nein ∧
    kannErklaeren ⟨⟨2026, 10, 1⟩, ⟨2026, 10, 1⟩, some ⟨2026, 10, 20⟩⟩ ⟨2026, 10, 27⟩ = .ja ∧
    kannErklaeren ⟨⟨2026, 10, 1⟩, ⟨2026, 10, 1⟩, some ⟨2026, 10, 20⟩⟩ ⟨2026, 10, 28⟩ = .nein ∧
    kannErklaeren ⟨⟨2026, 10, 1⟩, ⟨2026, 10, 1⟩, some ⟨2026, 10, 30⟩⟩ ⟨2026, 11, 2⟩ = .ja ∧
    kannErklaeren ⟨⟨2026, 10, 1⟩, ⟨2026, 10, 1⟩, some ⟨2026, 10, 30⟩⟩ ⟨2026, 11, 3⟩ = .nein := by
  decide +kernel

/-- Befund (§ 30a Abs 2, Fristende an einem freien Tag): Besichtigung, Vertragserklärung und Belehrung am Samstag, 3. 10. 2026: Die Wochenfrist endet rechnerisch am Samstag, 10. 10.; sie schließt den Montag, 12. 10. ein
    (Sonntag, 11. 10. ist frei). Am 12. 10. rechtzeitig, am 13. 10. nicht. Am Freitag, dem 9. 10., und am 10. 10. ebenfalls rechtzeitig. -/
theorem frist_ende_samstag :
    kannErklaeren ⟨⟨2026, 10, 3⟩, ⟨2026, 10, 3⟩, some ⟨2026, 10, 3⟩⟩ ⟨2026, 10, 10⟩ = .ja ∧
    kannErklaeren ⟨⟨2026, 10, 3⟩, ⟨2026, 10, 3⟩, some ⟨2026, 10, 3⟩⟩ ⟨2026, 10, 12⟩ = .ja ∧
    kannErklaeren ⟨⟨2026, 10, 3⟩, ⟨2026, 10, 3⟩, some ⟨2026, 10, 3⟩⟩ ⟨2026, 10, 13⟩ = .nein := by
  decide +kernel

/-- Befund (§ 30a Abs 3 Satz 2, Fristende am Monatsende): Die Klemmregel von `Datum.plusMonate`: Besichtigung am 31. 10. 2026 gibt als Ende der Monatsfrist den 30. 11. 2026, am 31. 1. 2027 den 28. 2. 2027 und
    am 31. 1. 2028 (Schaltjahr) den 29. 2. 2028; bei Besichtigung am 15. 10. 2026 den 15. 11. 2026. -/
theorem erloeschen_monatsende :
    erloeschenEnde ⟨⟨2026, 10, 31⟩, ⟨2026, 10, 31⟩, none⟩ = ⟨2026, 11, 30⟩ ∧
    erloeschenEnde ⟨⟨2027, 1, 31⟩, ⟨2027, 1, 31⟩, none⟩ = ⟨2027, 2, 28⟩ ∧
    erloeschenEnde ⟨⟨2028, 1, 31⟩, ⟨2028, 1, 31⟩, none⟩ = ⟨2028, 2, 29⟩ ∧
    erloeschenEnde ⟨⟨2026, 10, 15⟩, ⟨2026, 10, 15⟩, none⟩ = ⟨2026, 11, 15⟩ := by
  decide +kernel

/-- Befund (§ 30a Abs 3 Satz 2, Karfreitag): Endet das Erlöschen rechnerisch am Karfreitag, 3. 4. 2026, hängt das Ergebnis von der offenen Notifikation ab: Besichtigung am 3. 3. 2026, ohne Belehrung (nur Monatsfrist):
    ein Absenden am 3. 4. 2026 ist rechtzeitig (`ja`, das rechnerische Ende ist noch nicht überschritten), am 7. 4. 2026 (Dienstag nach Ostern) bei offener Notifikation `offen`, wenn sie gilt, `ja`, und wenn nicht, `nein`. -/
theorem karfreitag_ende_offen :
    kannErklaeren ⟨⟨2026, 3, 3⟩, ⟨2026, 3, 3⟩, none⟩ ⟨2026, 4, 3⟩ = .ja ∧
    kannErklaeren ⟨⟨2026, 3, 3⟩, ⟨2026, 3, 3⟩, none⟩ ⟨2026, 4, 7⟩ = .offen ∧
    kannErklaeren ⟨⟨2026, 3, 3⟩, ⟨2026, 3, 3⟩, none⟩ ⟨2026, 4, 7⟩ .ja = .ja ∧
    kannErklaeren ⟨⟨2026, 3, 3⟩, ⟨2026, 3, 3⟩, none⟩ ⟨2026, 4, 7⟩ .nein = .nein := by
  decide +kernel

/-- @key p30a/abs2/satz2

    § 30a Abs 2 Satz 2: Ist ein Makler eingeschritten und wird die Rücktrittserklärung an ihn gerichtet, gilt der Rücktritt auch für den im Zug der Vertragserklärung geschlossenen Maklervertrag (`ja`);
    sonst sagt der Text nichts (`offen`). -/
def erstrecktAufMaklervertrag (maklerEingeschritten erklaerungAnMakler maklervertragImZugDerVertragserklaerung : Bool) : Wertung :=
  if maklerEingeschritten && erklaerungAnMakler && maklervertragImZugDerVertragserklaerung then .ja else .offen

/-- Befund (§ 30a Abs 2 Satz 2): Ohne Erklärung an den Makler folgt aus der Bestimmung nichts, auch nicht das Gegenteil. -/
theorem ohne_erklaerung_an_makler_offen (a c : Bool) : erstrecktAufMaklervertrag a false c = .offen := by
  simp [erstrecktAufMaklervertrag]

/-- Befund (§ 30a Abs 2 Satz 2): Nur wenn alle drei Voraussetzungen vorliegen, erstreckt sich der Rücktritt auf den Maklervertrag (`ja`), fehlt eine, ist es offen. -/
theorem erstreckt_beispiele :
    erstrecktAufMaklervertrag true true true = .ja ∧ erstrecktAufMaklervertrag false true true = .offen ∧
    erstrecktAufMaklervertrag true true false = .offen ∧ erstrecktAufMaklervertrag true false true = .offen := by
  decide

/-- Beispiele (alle Ausgänge des Rücktrittsrechts): Besichtigung und Erklärung am selben Tag, Verbraucher, Wohnung, dringendes Bedürfnis: ja. Am Folgetag ohne besondere Umstände: nein. Wohnbedürfnis offen: offen. -/
theorem beispiele_ruecktritt :
    hatRuecktrittsrecht ⟨true, true, .wohnung, ⟨2026, 10, 1⟩, ⟨2026, 10, 1⟩, .nein, .ja⟩ = .ja ∧
    hatRuecktrittsrecht ⟨true, true, .wohnung, ⟨2026, 10, 1⟩, ⟨2026, 10, 2⟩, .nein, .ja⟩ = .nein ∧
    hatRuecktrittsrecht ⟨true, true, .wohnung, ⟨2026, 10, 1⟩, ⟨2026, 10, 2⟩, .ja, .ja⟩ = .ja ∧
    hatRuecktrittsrecht ⟨true, true, .einfamilienwohnhaus, ⟨2026, 10, 1⟩, ⟨2026, 10, 1⟩, .nein, .offen⟩ = .offen := by
  decide +kernel

/-! ## Aufklärung des Immobilienmaklers (§ 30b) -/

/-- @key p30b/abs1/satz1, p30b/abs1/satz2, p30b/abs1/satz3, p30b/abs1/satz4

    Die schriftliche Übersicht des Immobilienmaklers und ihre Lage in der Zeit (§ 30b Abs 1). Alle Felder sind Pflichtfelder. -/
structure Uebersicht where
  /-- Der Auftraggeber ist Verbraucher (RS0115515). -/
  auftraggeberVerbraucher : Bool
  /-- Die Übersicht ist schriftlich (RS0131958: ohne Unterschrift des Verbrauchers). -/
  schriftlich : Bool
  /-- Zeitpunkt der Übergabe (`none`: nicht übergeben). -/
  uebergabe : Option Nat
  /-- Zeitpunkt des Abschlusses des Maklervertrags. -/
  maklervertrag : Nat
  /-- Zeitpunkt der Vertragserklärung des Auftraggebers zum vermittelten Geschäft. -/
  vertragserklaerungZumGeschaeft : Nat
  /-- Die Übersicht sagt, dass der Makler als Makler einschreitet. -/
  einschreitenAusgewiesen : Bool
  /-- Die Übersicht weist sämtliche voraussichtlich erwachsenden Kosten einschließlich der Provision aus (mit der Sorgfalt eines ordentlichen Immobilienmaklers). -/
  kostenVollstaendig : Wertung
  /-- Die Höhe der Vermittlungsprovision ist gesondert angeführt. -/
  provisionGesondert : Bool
  /-- Es besteht ein wirtschaftliches oder familiäres Naheverhältnis im Sinn des § 6 Abs 4 dritter Satz MaklerG, und die Übersicht weist darauf hin. -/
  naheverhaeltnisBestehtUndHinweis : Option Bool
  /-- Der Makler kann kraft Geschäftsgebrauchs als Doppelmakler tätig sein, und die Übersicht weist darauf hin. -/
  doppelmaklerMoeglichUndHinweis : Option Bool
  /-- Die Verhältnisse haben sich erheblich geändert, und die Übersicht wurde richtiggestellt. -/
  erheblicheAenderungUndRichtigstellung : Option Bool
  /-- Der Verbraucher hat die Übersicht unterfertigt (unerheblich, RS0131958). -/
  vomVerbraucherUnterfertigt : Bool

/-- Das Merkmal „Hinweis nötig und gegeben“: `none`, wenn der Hinweis nicht nötig ist; `some b`, wenn er nötig ist und (nicht) gegeben wurde. Nicht nötig heißt erfüllt. -/
def hinweisErfuellt : Option Bool → Bool
  | none => true
  | some b => b

/-- @key p30b/abs1/satz1, p30b/abs1/satz2, p30b/abs1/satz3, p30b/abs1/satz4

    § 30b Abs 1 Satz 1 bis 4 (Inhalt): schriftlich, Einschreiten als Makler, Kosten samt Provision, Provision gesondert, Hinweise auf Naheverhältnis und Doppelmakler, Richtigstellung. -/
def inhaltErfuellt (u : Uebersicht) : Wertung :=
  und (ofBool (u.schriftlich && u.einschreitenAusgewiesen && u.provisionGesondert && hinweisErfuellt u.naheverhaeltnisBestehtUndHinweis &&
      hinweisErfuellt u.doppelmaklerMoeglichUndHinweis && hinweisErfuellt u.erheblicheAenderungUndRichtigstellung))
    u.kostenVollstaendig

/-- § 30b Abs 1 Satz 5: Die Übersicht liegt „spätestens vor einer Vertragserklärung des Auftraggebers zum vermittelten Geschäft“ vor (spätestens vor, nicht gleichzeitig; Annahme 3). -/
def zeitVorVertragserklaerung (u : Uebersicht) : Bool :=
  match u.uebergabe with
  | none => false
  | some t => decide (t < u.vertragserklaerungZumGeschaeft)

/-- § 30b Abs 1 Satz 1: Die Übersicht liegt „vor Abschluß des Maklervertrags“ vor. -/
def zeitVorMaklervertrag (u : Uebersicht) : Bool :=
  match u.uebergabe with
  | none => false
  | some t => decide (t < u.maklervertrag)

/-- § 30b Abs 1 Satz 1 und Satz 5: Die Übersicht liegt vor Abschluss des Maklervertrags und vor der Vertragserklärung vor. -/
def zeitErfuellt (u : Uebersicht) : Bool := zeitVorMaklervertrag u && zeitVorVertragserklaerung u

/-- @key p30b/abs1/satz1, p30b/abs1/satz5

    § 30b Abs 1: Hat der Makler die Pflichten erfüllt (Inhalt und Zeit)? Für einen Auftraggeber, der nicht Verbraucher ist, gilt § 30b nicht (`offen`). -/
def pflichtErfuellt (u : Uebersicht) : Wertung :=
  if u.auftraggeberVerbraucher then und (ofBool (zeitErfuellt u)) (inhaltErfuellt u) else .offen

/-- § 30b Abs 1 Satz 5: Hat der Makler die Pflichten „spätestens vor einer Vertragserklärung“ erfüllt (Inhalt und Übergabe vor der Vertragserklärung)? Ohne Verbraucher `offen`. -/
def pflichtVorVertragserklaerung (u : Uebersicht) : Wertung :=
  if u.auftraggeberVerbraucher then und (ofBool (zeitVorVertragserklaerung u)) (inhaltErfuellt u) else .offen

/-- @key p30b/abs1/satz5

    § 30b Abs 1 Satz 5: Erfüllt der Makler die Pflichten nicht spätestens vor einer Vertragserklärung, gilt § 3 Abs 4 MaklerG. `ja`: die Rechtsfolge tritt ein; `nein`: die Pflichten sind rechtzeitig erfüllt.
    Die Rechtsfolge hängt nur an der Lage gegenüber der Vertragserklärung. Wurde die Übersicht rechtzeitig, aber nicht vor Abschluss des Maklervertrags übergeben, ist Satz 1 verletzt; ob daraus die Rechtsfolge folgt,
    sagt der Text nicht (`offen`). -/
def folgeParagraph3Abs4MaklerG (u : Uebersicht) : Wertung :=
  match pflichtVorVertragserklaerung u with
  | .ja => if zeitVorMaklervertrag u then .nein else .offen
  | w => nicht w

/-- Rechtsprechungssatz (RS0111058): Mäßigung des Provisionsanspruchs nur, wenn die Verdienstlichkeit durch den Pflichtverstoß geringer ist als ohne ihn (Wertung). -/
def maessigungMoeglich (u : Uebersicht) (verdienstlichkeitGeringer : Wertung) : Wertung :=
  MaklerG.Allgemein.maessigung .ja (folgeParagraph3Abs4MaklerG u) verdienstlichkeitGeringer

/-- Befund (§ 30b Abs 1 Satz 1): Ohne Schriftlichkeit ist die Pflicht nicht erfüllt. -/
theorem nicht_schriftlich_nicht_erfuellt (u : Uebersicht) (h1 : u.auftraggeberVerbraucher = true) (h : u.schriftlich = false) :
    pflichtErfuellt u = .nein := by
  simp [pflichtErfuellt, inhaltErfuellt, h1, h, und, ofBool]
  cases zeitErfuellt u <;> cases u.kostenVollstaendig <;> rfl

/-- Befund (§ 30b Abs 1 Satz 5): Wurde die Übersicht nicht spätestens vor der Vertragserklärung übergeben (oder gar nicht), tritt die Rechtsfolge ein, was der Inhalt sagt. -/
theorem verspaetet_folge_ja (u : Uebersicht) (h1 : u.auftraggeberVerbraucher = true) (h : zeitVorVertragserklaerung u = false) :
    folgeParagraph3Abs4MaklerG u = .ja := by
  simp [folgeParagraph3Abs4MaklerG, pflichtVorVertragserklaerung, h1, h, und, ofBool, nicht]

/-- Rechtsprechungssatz (RS0131958): Die Unterschrift des Verbrauchers ist für die Pflicht nicht erforderlich. Das ist eine **Dokumentation der Rechtsprechung, kein Test**: Das Feld `vomVerbraucherUnterfertigt`
    kommt im Code nicht vor, der Satz gilt per Konstruktion (`rfl`) und kann von keiner Mutation gebrochen werden. -/
theorem unterfertigung_unerheblich (u : Uebersicht) :
    pflichtErfuellt { u with vomVerbraucherUnterfertigt := true } = pflichtErfuellt { u with vomVerbraucherUnterfertigt := false } := rfl

/-- Befund (§ 30b Abs 1 Satz 5): Gleichzeitig mit der Vertragserklärung genügt nicht („spätestens vor“). -/
theorem gleichzeitig_nicht_rechtzeitig (u : Uebersicht) (t : Nat) (h : u.uebergabe = some t)
    (h2 : t = u.vertragserklaerungZumGeschaeft) : zeitVorVertragserklaerung u = false := by
  simp [zeitVorVertragserklaerung, h, h2]

/-- Muster einer vollständigen Übersicht (Beispiel, nicht mutiert): Verbraucher, schriftlich, Übergabe zum Zeitpunkt 1 vor Maklervertrag (5) und Vertragserklärung (10), Kosten vollständig, Provision gesondert,
    Naheverhältnis und Doppelmakler nicht gegeben, keine erhebliche Änderung. -/
def musterUebersicht : Uebersicht :=
  { auftraggeberVerbraucher := true, schriftlich := true, uebergabe := some 1, maklervertrag := 5, vertragserklaerungZumGeschaeft := 10,
    einschreitenAusgewiesen := true, kostenVollstaendig := .ja, provisionGesondert := true, naheverhaeltnisBestehtUndHinweis := none,
    doppelmaklerMoeglichUndHinweis := none, erheblicheAenderungUndRichtigstellung := none, vomVerbraucherUnterfertigt := false }

/-- Beispiele (§ 30b Abs 1, alle Ausgänge): Die vollständige Übersicht erfüllt die Pflicht (`ja`), die Rechtsfolge des Satzes 5 tritt nicht ein (`nein`) und eine Mäßigung ist ausgeschlossen. Fehlt der Hinweis auf das Naheverhältnis: nicht erfüllt.
    Ohne Übergabe: nicht erfüllt, Rechtsfolge `ja`, Mäßigung hängt an der Verdienstlichkeit. Gleichzeitig mit dem Maklervertrag oder der Vertragserklärung: nicht rechtzeitig. Kosten offen: offen. Kein Verbraucher: offen. -/
theorem beispiele_uebersicht :
    pflichtErfuellt musterUebersicht = .ja ∧ folgeParagraph3Abs4MaklerG musterUebersicht = .nein ∧
    maessigungMoeglich musterUebersicht .ja = .nein ∧
    pflichtErfuellt { musterUebersicht with naheverhaeltnisBestehtUndHinweis := some false } = .nein ∧
    pflichtErfuellt { musterUebersicht with naheverhaeltnisBestehtUndHinweis := some true } = .ja ∧
    pflichtErfuellt { musterUebersicht with doppelmaklerMoeglichUndHinweis := some false } = .nein ∧
    pflichtErfuellt { musterUebersicht with erheblicheAenderungUndRichtigstellung := some false } = .nein ∧
    pflichtErfuellt { musterUebersicht with uebergabe := none } = .nein ∧
    folgeParagraph3Abs4MaklerG { musterUebersicht with uebergabe := none } = .ja ∧
    maessigungMoeglich { musterUebersicht with uebergabe := none } .ja = .ja ∧
    maessigungMoeglich { musterUebersicht with uebergabe := none } .nein = .nein ∧
    pflichtErfuellt { musterUebersicht with uebergabe := some 5 } = .nein ∧
    pflichtErfuellt { musterUebersicht with uebergabe := some 4 } = .ja ∧
    pflichtErfuellt { musterUebersicht with uebergabe := some 10, maklervertrag := 20 } = .nein ∧
    folgeParagraph3Abs4MaklerG { musterUebersicht with uebergabe := some 10, maklervertrag := 20 } = .ja ∧
    pflichtErfuellt { musterUebersicht with kostenVollstaendig := .offen } = .offen ∧
    pflichtErfuellt { musterUebersicht with auftraggeberVerbraucher := false } = .offen := by
  decide

/-- Befund (§ 30b Abs 1 Satz 1 und 5): Eine Übersicht zwischen Abschluss des Maklervertrags und Vertragserklärung (hier Maklervertrag 5, Übergabe 5 oder 7, Vertragserklärung 10) verletzt Satz 1 (die Pflicht ist
    nicht erfüllt, `nein`), löst aber die Rechtsfolge des Satzes 5 nicht aus; ob sie aus Satz 1 allein folgt, sagt der Text nicht (`offen`, nie `ja`). Die Rechtsfolge nach der Vertragserklärung (Übergabe 10 oder 11) ist `ja`. -/
theorem uebersicht_zwischen_maklervertrag_und_vertragserklaerung :
    pflichtErfuellt { musterUebersicht with uebergabe := some 5 } = .nein ∧
    folgeParagraph3Abs4MaklerG { musterUebersicht with uebergabe := some 5 } = .offen ∧
    pflichtErfuellt { musterUebersicht with uebergabe := some 7 } = .nein ∧
    folgeParagraph3Abs4MaklerG { musterUebersicht with uebergabe := some 7 } = .offen ∧
    folgeParagraph3Abs4MaklerG { musterUebersicht with uebergabe := some 4 } = .nein ∧
    folgeParagraph3Abs4MaklerG { musterUebersicht with uebergabe := some 10 } = .ja ∧
    folgeParagraph3Abs4MaklerG { musterUebersicht with uebergabe := some 11 } = .ja := by
  decide

/-- Befund (§ 30b Abs 1 Satz 5): Für einen Auftraggeber, der nicht Verbraucher ist, gilt § 30b nicht: die Rechtsfolge ist `offen`, auch bei verspäteter Übergabe. -/
theorem folge_kein_verbraucher_offen :
    folgeParagraph3Abs4MaklerG { musterUebersicht with auftraggeberVerbraucher := false } = .offen ∧
    folgeParagraph3Abs4MaklerG { musterUebersicht with auftraggeberVerbraucher := false, uebergabe := none } = .offen := by
  decide

/-- Befund (§ 30b Abs 1 Satz 2 bis 4): Ein Hinweis, der nicht nötig ist, fehlt nicht; ein nötiger, aber nicht gegebener, fehlt. -/
theorem hinweis_nicht_noetig_erfuellt :
    hinweisErfuellt none = true ∧ hinweisErfuellt (some true) = true ∧ hinweisErfuellt (some false) = false := by
  decide

/-- @key p30b/abs2/satz1

    § 30b Abs 2 Satz 1: Die nach § 3 Abs 3 MaklerG erforderlichen Nachrichten sind dem Auftraggeber schriftlich mitzuteilen. `ja`, wenn sie schriftlich mitgeteilt wurden, `nein`, wenn nicht; für einen Auftraggeber,
    der nicht Verbraucher ist, gilt § 30b nicht (`offen`). -/
def nachrichtenPflichtErfuellt (auftraggeberVerbraucher schriftlichMitgeteilt : Bool) : Wertung :=
  if auftraggeberVerbraucher then ofBool schriftlichMitgeteilt else .offen

/-- Befund (§ 30b Abs 2 Satz 1): Mündlich mitgeteilte Nachrichten genügen beim Verbraucher nicht. -/
theorem muendliche_nachrichten_nicht_erfuellt : nachrichtenPflichtErfuellt true false = .nein ∧ nachrichtenPflichtErfuellt true true = .ja ∧
    nachrichtenPflichtErfuellt false true = .offen := by
  decide

/-- @key p30b/abs2/satz2

    § 30b Abs 2 Satz 2: Zu den Nachrichten zählen jedenfalls die für die Beurteilung des Geschäfts wesentlichen Umstände (`ja`); sonst sagt der Text nichts (`offen`, nie `nein`). -/
def gehoertZuNachrichten (wesentlich : Wertung) : Wertung :=
  match wesentlich with
  | .ja => .ja
  | _ => .offen

/-- Befund (§ 30b Abs 2 Satz 2): Ein nicht wesentlicher Umstand gehört nicht „nicht“ dazu, es bleibt offen. -/
theorem unwesentlich_nicht_nein : gehoertZuNachrichten .nein = .offen ∧ gehoertZuNachrichten .ja = .ja ∧ gehoertZuNachrichten .offen = .offen := by
  decide

/-! ## Höchstdauer von Alleinvermittlungsaufträgen (§ 30c) -/

/-- @key p30c/abs1/satz1, p30c/abs1/z1, p30c/abs1/z2

    Die Art der vermittelten Verträge (§ 30c Abs 1): `sonstige` für alles, was Abs 1 nicht nennt. -/
inductive Vermittlung where
  /-- Z 1: Bestandverträge über Wohnungen oder sonstige den Gebrauch oder die Nutzung von Wohnungen betreffende Verträge. -/
  | bestandWohnung
  /-- Z 2: Veräußerung oder Erwerb des Eigentums an Wohnungen, Einfamilienwohnhäusern und einzelnen Grundstücken, die zum Bau eines Einfamilienwohnhauses geeignet sind. -/
  | eigentumWohnungEinfamilienhausGrundstueck
  | sonstige
  deriving DecidableEq, Repr

/-- @key p30c/abs1/satz1, p30c/abs1/z1, p30c/abs1/z2

    § 30c Abs 1: Die Höchstdauer in Monaten; `none`, wenn § 30c die Vermittlung nicht nennt. -/
def hoechstdauerMonate : Vermittlung → Option Nat
  | .bestandWohnung => some 3
  | .eigentumWohnungEinfamilienhausGrundstueck => some 6
  | .sonstige => none

/-- @key p30c/abs1/satz1, p30c/abs2

    § 30c Abs 1 und 2: Darf diese Dauer (in ganzen Monaten) mit einem Verbraucher vereinbart werden? `ja` bis zur Höchstdauer; darüber `nein`, außer es liegen besondere Umstände vor, die die Vermittlung wesentlich erschweren
    oder verzögern: dann ist eine „entsprechend längere“ Frist erlaubt, deren Maß der Text nicht bestimmt (`offen`). Gilt nicht für Nicht-Verbraucher und nicht für andere Vermittlungen (`offen`). -/
def dauerZulaessig (verbraucher : Bool) (v : Vermittlung) (monate : Nat) (besondereUmstaende : Wertung) : Wertung :=
  if !verbraucher then .offen
  else match hoechstdauerMonate v with
    | none => .offen
    | some m =>
      if monate ≤ m then .ja
      else match besondereUmstaende with
        | .nein => .nein
        | _ => .offen

/-- Befund (§ 30c Abs 1, beidseitig): Bestand an Wohnungen: drei Monate ja, vier nein. Eigentum: sechs Monate ja, sieben nein (ohne besondere Umstände). -/
theorem dauer_grenzfaelle :
    dauerZulaessig true .bestandWohnung 3 .nein = .ja ∧ dauerZulaessig true .bestandWohnung 4 .nein = .nein ∧
    dauerZulaessig true .eigentumWohnungEinfamilienhausGrundstueck 6 .nein = .ja ∧
    dauerZulaessig true .eigentumWohnungEinfamilienhausGrundstueck 7 .nein = .nein := by
  decide

/-- Befund (§ 30c Abs 2): Ohne besondere Umstände ist eine längere Dauer nicht zulässig. -/
theorem laenger_ohne_umstaende_nein (v : Vermittlung) (m h : Nat) (hm : hoechstdauerMonate v = some h) (hl : h < m) :
    dauerZulaessig true v m .nein = .nein := by
  simp [dauerZulaessig, hm]
  omega

/-- Befund (§ 30c Abs 2): Bei besonderen Umständen ist die längere Dauer nicht verboten, ihr Maß bleibt offen. -/
theorem laenger_mit_umstaenden_offen (v : Vermittlung) (m h : Nat) (hm : hoechstdauerMonate v = some h) (hl : h < m) :
    dauerZulaessig true v m .ja = .offen := by
  simp [dauerZulaessig, hm]
  omega

/-- Befund (§ 30c): Für Nicht-Verbraucher und für Vermittlungen, die § 30c nicht nennt, sagt die Bestimmung nichts (`offen`, nie `ja` oder `nein`). -/
theorem dauer_nicht_geregelt (m : Nat) (w : Wertung) :
    dauerZulaessig false .bestandWohnung m w = .offen ∧ dauerZulaessig true .sonstige m w = .offen := by
  simp [dauerZulaessig, hoechstdauerMonate]

/-- Beispiele (alle Ausgänge): zwei Monate Bestand: ja; fünf Monate Bestand ohne Umstände: nein; fünf Monate mit Umständen: offen. -/
theorem beispiele_dauer :
    dauerZulaessig true .bestandWohnung 2 .nein = .ja ∧ dauerZulaessig true .bestandWohnung 5 .nein = .nein ∧
    dauerZulaessig true .bestandWohnung 5 .ja = .offen := by
  decide

/-! ## Schriftform und Unabdingbarkeit (§ 31) -/

/-- @key p31/abs1/satz1, p31/abs1/z1, p31/abs1/z2, p31/abs1/z3

    Die Vereinbarungen des § 31 Abs 1; `wegfallAufschiebenderBedingung` kommt aus RS0130739 (vom Formzweck erfasst), `sonstige` ist alles andere. -/
inductive Vereinbarung where
  /-- Z 1: Ersatz von Aufwendungen auf Grund zusätzlicher Aufträge (§ 9 MaklerG). -/
  | aufwendungsersatzZusaetzlicheAuftraege
  /-- Z 2: Abschluss und Verlängerung von Alleinvermittlungsaufträgen (§ 14 MaklerG). -/
  | alleinvermittlungsauftrag
  /-- Z 3: besondere Vereinbarungen für Fälle fehlenden Vermittlungserfolgs (§ 15 MaklerG). -/
  | fehlenderVermittlungserfolg
  /-- RS0130739: Abgehen von einer vereinbarten aufschiebenden Bedingung. -/
  | wegfallAufschiebenderBedingung
  | sonstige
  deriving DecidableEq, Repr

/-- @key p31/abs1/satz1

    Die Form der Vereinbarung (§ 31 Abs 1; RS0129488). Alle Felder sind Pflichtfelder. -/
structure Form where
  /-- Ein geschriebener Text. -/
  geschriebenerText : Bool
  /-- Die Unterschriften der Parteien (RS0129488). -/
  unterschriftenDerParteien : Bool
  /-- Die Regelung ist dem Verbraucher deutlich erkennbar und eindeutig (Ausdrücklichkeit nach RS0129488). -/
  ausdruecklich : Wertung

/-- @key p31/abs1/satz1, p31/abs1/z1, p31/abs1/z2, p31/abs1/z3

    § 31 Abs 1: Die Vereinbarung ist nur rechtswirksam, wenn sie ausdrücklich und schriftlich erfolgt; Schriftform nach RS0129488 mit Unterschriften der Parteien. Andere Vereinbarungen regelt § 31 Abs 1 nicht (`offen`). -/
def wirksamAbs1 (v : Vereinbarung) (f : Form) : Wertung :=
  match v with
  | .sonstige => .offen
  | _ => und (ofBool (f.geschriebenerText && f.unterschriftenDerParteien)) f.ausdruecklich

/-- Befund (§ 31 Abs 1): Ohne geschriebenen Text ist die Vereinbarung unwirksam. -/
theorem ohne_schriftform_unwirksam (v : Vereinbarung) (f : Form) (hv : v ≠ .sonstige) (h : f.geschriebenerText = false) :
    wirksamAbs1 v f = .nein := by
  cases v <;> simp_all [wirksamAbs1, ofBool, und]

/-- Befund (§ 31 Abs 1): Sonstige Vereinbarungen regelt die Bestimmung nicht. -/
theorem sonstige_offen (f : Form) : wirksamAbs1 .sonstige f = .offen := rfl

/-- Die Bestimmungen, von denen § 31 Abs 2 nicht zum Nachteil des Verbrauchers abgegangen werden darf. -/
inductive Vorschrift where
  /-- §§ 30a bis 31 Abs 1 KSchG. -/
  | kschgParagraph30aBis31Abs1
  /-- § 2 Abs 2 MaklerG. -/
  | maklerGParagraph2Abs2
  /-- § 3 MaklerG. -/
  | maklerGParagraph3
  /-- § 9 MaklerG. -/
  | maklerGParagraph9
  /-- § 10 MaklerG. -/
  | maklerGParagraph10
  /-- § 28 Z 4 und Z 5 MaklerG. -/
  | maklerGParagraph28Z4Z5
  /-- § 39 MaklerG. -/
  | maklerGParagraph39
  /-- Jede andere Vorschrift. -/
  | andere
  deriving DecidableEq, Repr

/-- @key p31/abs2

    § 31 Abs 2: Ist die Abweichung von der Vorschrift wirksam, wenn sie (`nachteil`) für den Verbraucher nachteilig ist? Bei den genannten Vorschriften: nachteilig `nein` (darf nicht abgegangen werden). Über die Wirksamkeit einer
    Abweichung, die nicht nachteilig ist, sagt § 31 Abs 2 nichts (`offen`; ein Umkehrschluss auf `ja` wäre keine Aussage des Textes); ebenso, wenn der Nachteil offen ist. Sonst regelt § 31 Abs 2 nichts (`offen`). -/
def abweichungWirksam (verbrauchervertrag : Bool) (v : Vorschrift) (nachteil : Wertung) : Wertung :=
  if !verbrauchervertrag then .offen
  else match v with
    | .andere => .offen
    | _ => match nachteil with
      | .ja => .nein
      | _ => .offen

/-- Befund (§ 31 Abs 2): Eine nachteilige Abweichung von einer zwingenden Bestimmung ist unwirksam. -/
theorem nachteil_unwirksam (v : Vorschrift) (h : v ≠ .andere) : abweichungWirksam true v .ja = .nein := by
  cases v <;> simp_all [abweichungWirksam]

/-- Befund (§ 31 Abs 2): Über eine Abweichung, die den Verbraucher nicht benachteiligt, sagt der Text nichts: `offen`, nicht `ja` (kein Umkehrschluss) und nicht `nein`. -/
theorem vorteil_offen (v : Vorschrift) (h : v ≠ .andere) : abweichungWirksam true v .nein = .offen := by
  cases v <;> simp_all [abweichungWirksam]

/-- Befund (§ 31 Abs 2): Außerhalb des Verbrauchervertrags und für andere Vorschriften sagt die Bestimmung nichts (`offen`). -/
theorem abweichung_nicht_geregelt (v : Vorschrift) (n : Wertung) :
    abweichungWirksam false v n = .offen ∧ abweichungWirksam true .andere n = .offen := by
  simp [abweichungWirksam]

/-- Beispiele (alle Ausgänge): schriftlich, unterschrieben, ausdrücklich: ja. Nicht geschrieben: nein. Ausdrücklichkeit offen: offen. -/
theorem beispiele_form :
    wirksamAbs1 .alleinvermittlungsauftrag ⟨true, true, .ja⟩ = .ja ∧ wirksamAbs1 .alleinvermittlungsauftrag ⟨false, true, .ja⟩ = .nein ∧
    wirksamAbs1 .alleinvermittlungsauftrag ⟨true, true, .offen⟩ = .offen ∧ wirksamAbs1 .sonstige ⟨true, true, .ja⟩ = .offen := by
  decide

end AustrianLawLean.KSchG.Immobiliengeschaefte
