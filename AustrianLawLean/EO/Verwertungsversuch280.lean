import AustrianLawLean.EO.Abbruch277b
import AustrianLawLean.EO.Aufschiebung153
import AustrianLawLean.EO.Pfaendung253
import AustrianLawLean.EO.Verwahrung258

/-!
# Freihandverkauf, weiterer Versuch, Abholung, Versendung, Einstellung und Aufschiebung im Verkaufsverfahren (§§ 280, 281, 281a, 281b, 282, 282a EO)

Was mit Gegenständen geschieht, für die das geringste Gebot nicht erzielt wurde: Freihandverkauf durch die Auktionshalle oder das Versteigerungshaus und weitere Versteigerungstermine (§ 280), Aufforderung des Verpflichteten zur Abholung, Verkauf unter dem geringsten Gebot und Verwahrung bei einem Dritten (§ 281); bei der Versteigerung im Internet Versandkosten, Bezahlung, Versendung und Abholung (§ 281a) und der säumige Ersteher (§ 281b); Abstehen und Einstellung des Verkaufsverfahrens (§ 282) und seine Aufschiebung samt Verlängerung der Frist des § 256 Abs 2 (§ 282a).

Den Ausgang der Versteigerung liest das Modul als `Abbruch277b.Ergebnis278`, den Ort als `Versteigerungsort274.Ort274`, die Gegenstände nach § 274 Abs 2 über `Verkaufsverwahrung274f.gegenstand275`, das geringste Gebot über `Versteigerung84a.erreicht85`, die Gegenstände nach § 259 Abs 1a über `Verwahrung258.erlag259`, die Fristen über `Saeumnis55a.fristEnde56`. § 281b rechnet über `Abbruch277b.zulassung278`, `Abbruch277b.ausfall278` und `Abbruch277b.hereinbringung278`, § 282 über `Einstellung148` (§ 148 Z 2 und 3, § 150), § 282a über `Aufschiebung153.aufschiebung158` und die Wortlaut-Sicht von `Pfaendung253.endeNach256Mit`.

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 280 (`NOR40233782`), § 281 (`NOR40233783`), § 281a (`NOR40187909`), § 281b (`NOR40233784`), § 282 (`NOR40233785`), § 282a (`NOR40233786`).

Zitierte Normen außerhalb der Fassung: EO § 56 (`NOR40237076`, in `Saeumnis55a`), § 85 (`NOR40233627`, in `Versteigerung84a`), § 148 und § 150 (`NOR40233730`, `NOR40233738`, in `Einstellung148`), § 158 (`NOR40233732`, in `Aufschiebung153`), § 206 (`NOR40233712`, in `Wiederversteigerung205`), § 256 (`NOR40237114`, in `Pfaendung253`), § 259 (`NOR40237117`, in `Verwahrung258`), § 274 (`NOR40233773`, in `Versteigerungsort274`), § 275 (`NOR40237122`, in `Verkaufsverwahrung274f`), § 278 (`NOR40233780`, in `Abbruch277b`); ZPO § 126 (`NOR40138482`, über `Bewilligung7.rahmen7`); nur genannt: EO § 285 (`NOR40237126`, Abs 3, nicht abgebildet).

Zitate:
* **§ 280 EO:**
  * § 280 Abs 1 Satz 1: „Die Auktionshalle und das Versteigerungshaus können von Amts wegen die Gegenstände, für die bei der Versteigerung das geringste Gebot nicht erzielt wurde, binnen einem Monat, bei Gegenständen nach § 274 Abs. 2 innerhalb von sechs Monaten nach dem Versteigerungstermin an Käufer, die sich in der Auktionshalle bzw. im Versteigerungshaus melden, ohne Verständigung der Parteien aus freier Hand verkaufen.“
  * § 280 Abs 1 Satz 2: „Die Bestimmungen über das geringste Gebot sind anzuwenden.“
  * § 280 Abs 2 Satz 1: „Für Gegenstände, für die bei der Versteigerung das geringste Gebot nicht erzielt wurde, ist auf Antrag des betreibenden Gläubigers ein weiterer Versteigerungstermin festzulegen.“
  * § 280 Abs 2 Satz 2: „Wird auch hiebei das geringste Gebot nicht erzielt, so ist von Amts wegen ein weiterer Versteigerungstermin festzulegen.“
  * § 280 Abs 3: „Meldet sich im Versteigerungstermin eine Person, die ein Interesse am Erwerb eines Gegenstands, für den bei der Versteigerung das geringste Gebot nicht erzielt wurde, hat, so ist der Gegenstand im selben Termin neuerlich auszubieten.“
* **§ 281 EO:**
  * § 281 Abs 1 Satz 1: „Wenn Gegenstände nach § 280 Abs. 1 nicht verkauft oder nach § 280 Abs. 2 nicht versteigert werden können oder das Exekutionsverfahren eingestellt wird, ist der Verpflichtete schriftlich aufzufordern, sie binnen 14 Tagen abzuholen.“
  * § 281 Abs 1 Satz 2: „Die Gegenstände sind ihm auszufolgen, wenn er der Auktionshalle oder dem Versteigerungshaus die entstandenen Kosten zahlt.“
  * § 281 Abs 2 Satz 1: „Wenn der Verpflichtete die Sachen nicht innerhalb der Frist des Abs. 1 abholt oder die Kosten nach Abs. 1 nicht zahlt, können die Gegenstände auch unter dem geringsten Gebot verkauft werden.“
  * § 281 Abs 2 Satz 2: „Darauf ist der Verpflichtete in der Aufforderung zur Abholung nach Abs. 1 hinzuweisen.“
  * § 281 Abs 3: „Können die Sachen nicht binnen vier Wochen verkauft werden, so kann das Exekutionsgericht anordnen, dass die Sachen auf Gefahr und Kosten des Verpflichteten einem Dritten in Verwahrung gegeben werden.“
* **§ 281a EO:**
  * § 281a Abs 1 Satz 1: „Die Versandkosten für die Versendung des im Internet versteigerten Gegenstandes hat der Ersteher zu tragen.“
  * § 281a Abs 1 Satz 2: „Dem Ersteher sind die Versandkosten bekannt zu geben; er hat binnen 14 Tagen das Meistbot samt den Versandkosten zu bezahlen.“
  * § 281a Abs 1 Satz 3: „Nach Zahlungseingang ist der Gegenstand auf Gefahr des Erstehers zu versenden.“
  * § 281a Abs 2 Satz 1: „Die Übersendung von Gegenständen an den Ersteher darf ausgeschlossen werden, wenn es sich nicht um Gegenstände nach § 259 Abs. 1a handelt und die Übersendung einen erheblichen Aufwand erfordert.“
  * § 281a Abs 2 Satz 2: „Der Ausschluss ist den Parteien möglichst bei Bekanntgabe des Versteigerungstermins bekannt zu geben.“
  * § 281a Abs 3: „Wird die Versendung ausgeschlossen oder begehrt der Ersteher die Selbstabholung, so hat dieser binnen 14 Tagen ab Verständigung von der Zuschlagserteilung den Gegenstand gegen Bezahlung des Meistbots abzuholen.“
* **§ 281b EO:**
  * § 281b Satz 1: „Ist der Ersteher bei einer Versteigerung im Internet mit der Abholung oder Bezahlung des Meistbots und der Transportkosten säumig, so ist der Gegenstand neuerlich auszubieten.“
  * § 281b Satz 2: „§ 278 Abs. 3 zweiter und dritter Satz sind anzuwenden.“
* **§ 282 EO:**
  * § 282 Abs 1 Satz 1: „In Ansehung des Abstehens von der Exekution sowie der Einstellung des Verkaufsverfahrens ist § 148 Z 2 und 3 sinngemäß anzuwenden.“
  * § 282 Abs 1 Satz 2: „Bei der Versteigerung im Internet kommt es nicht auf den Beginn der Versteigerung, sondern auf die Abgabe von Geboten an.“
  * § 282 Abs 2: „Im Falle der Fortsetzung des Verkaufsverfahrens gemäß § 150, sind die Gläubiger, wider welche der Einstellungs- oder Aufschiebungsgrund wirkt, nach Maßgabe des ihnen allenfalls zustehenden Pfandrechtes aus dem Verkaufserlöse zu befriedigen (§ 285 Abs. 3).“
  * § 282 Abs 3: „Von der Einstellung des Verkaufsverfahrens sind nur der Verpflichtete und die betreibenden Gläubiger zu verständigen.“
* **§ 282a EO:**
  * § 282a Abs 1: „Das Verkaufsverfahren ist aufzuschieben, wenn die Voraussetzungen des § 158 vorliegen.“
  * § 282a Abs 2: „Die Frist des § 256 Abs. 2 verlängert sich um die Dauer der Aufschiebung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026, Justiz, mit Text: § 280 (49 Treffer, gelesen nur die ersten zehn), § 281 (0 Treffer), § 281a (0 Treffer), § 281b (0 Treffer), § 282 (10 Treffer), § 282a (0 Treffer). 0 Treffer heißt nur, dass unter dieser Norm nichts verzeichnet ist. Nicht abgefragt: VwGH und VfGH. Dazu aus der Abfrage zu § 278 (`Abbruch277b`): OGH RS0003706. Rechtssätze im Wortlaut:
* § 280, OGH **RS0107697** (`ECLI:AT:OGH0002:1997:RS0107697`, 3Ob4/97b; 5Ob81/98t; 7Ob164/01w; 4Ob172/03b; 3Ob156/06x; 8Ob95/25s; 3Ob51/26k; 2026-04-29): »Auch eine befristete Bankgarantie ist als Sicherheitsleistung geeignet, wenn sie weder zusätzliche Bedingungen noch Effektivklauseln enthält.« Einordnung: Sicherheitsleistung; nicht einschlägig.
* § 280, OGH **RS0003703** (`ECLI:AT:OGH0002:1985:RS0003703`, 3Ob123/84; 1Ob8/87; 1Ob81/87; 3Ob22/16f; 2016-05-18): »Nur im Falle einer Versteigerung, die so mangelhaft und formlos erfolgt, dass auch für den in Frage kommenden Käufer erkennbar ist, es finde gar keine ordnungsgemäße Versteigerung statt, kann im nachhinein ein schon erteilter Zuschlag aufgehoben bzw ein durchgeführter Freihandverkauf für unwirksam erklärt werden.« Einordnung: gerechnet in `Versteigerungsort274.ungueltigNach274`, hier nicht wiederholt.
* § 280, OGH **RS0003769** (`ECLI:AT:OGH0002:1980:RS0003769`, 3Ob38/79; 3Ob123/84; 3Ob22/16f; 2016-05-18): »Ein Freihandverkauf kann nur bei einem krassen Verstoß gegen einschlägige Verfahrensvorschriften aufgehoben werden.« Einordnung: Spannung ‚Aufhebung des Freihandverkaufs‘ (`aufhebungNach280`).
* § 280, OGH **RS0002208** (`ECLI:AT:OGH0002:1952:RS0002208`, 3Ob451/51; 3Ob109/92 (3Ob1097/92); 10Ob78/00v; 2000-07-25): »Für den exekutiven Verkauf eines Geschäftsanteiles einer GesmbH ist die Errichtung eines Notariatsaktes nicht erforderlich.« Einordnung: Verkauf von Geschäftsanteilen; nicht einschlägig.
* § 280, OGH **RS0003786** (`ECLI:AT:OGH0002:1953:RS0003786`, 2Ob197/53; 8Ob179/63; 7Ob93/65 (7Ob94/65); 6Ob226/71; 1Ob309/71; 1Ob37/73; 7Ob141/74; 1Ob162/75; 3Ob52/81; 3Ob104/81; 7Ob621/88; 8Ob642/93; 10Ob2035/96d; 7Ob80/99m; 1999-05-28): »Dies geschieht aber bei einem Freihandverkauf schon durch die Intervention des Vollstreckers dabei und seine Erklärung, die am Ort des Freihandverkaufes befindliche Sache dem anwesenden Käufer zu übergeben.« Einordnung: Eigentumsübergang beim Freihandverkauf; nicht modelliert.
* § 280, OGH **RS0002982** (`ECLI:AT:OGH0002:1954:RS0002982`, 3Ob111/54 (3Ob112/54); 3Ob79/70; 3Ob136/73; 3Ob137/73; 3Ob166/93; 1993-10-20): »Der Ausspruch des Gerichtes, daß das Exekutionsverfahren gemäß §§ 200 Z 3, 282 EO eingestellt ist, hat nur deklarative Bedeutung und ist unanfechtbar.« Einordnung: Rechtssatz zu früheren Fassungen (§ 280 Abs 2 `NOR12021206` mit Einstellung bei fehlender Namhaftmachung eines Käufers; § 282 `NOR12021208` mit Verweis auf § 200 Z 3); Anfechtung nicht modelliert.
* § 280, OGH **RS0002305** (`ECLI:AT:OGH0002:1973:RS0002305`, 3Ob137/73; 3Ob135/84; 3Ob166/93; 1993-10-20): »Beschlüsse auf Einstellung des Verkaufsverfahrens sind nur dann anfechtbar, wenn sie bereits formell nicht durch § 280 Abs 2 EO gedeckt und daher vom Rechtsmittelausschluß des 6. Satzes dieser Gesetzesstelle nicht erfaßt sind« Einordnung: Rechtssatz zur früheren Fassung `NOR12021206` (Einstellungsbeschluss nach § 280 Abs 2 unanfechtbar); die geltende Fassung kennt diese Einstellung nicht; nicht einschlägig.
* § 280, OGH **RS0011642** (`ECLI:AT:OGH0002:1993:RS0011642`, 3Ob166/93; 1993-10-20): »Der in diesen Bestimmungen vorgesehene Auftrag an den betreibenden Gläubiger ist nämlich nur zweckmäßig, um zu klären, ob sein Pfandrecht gemäß § 256 Abs. 2 EO erloschen ist.« Einordnung: Rechtssatz zur früheren Fassung `NOR12021206`; nicht einschlägig (zu § 279a in `Abbruch277b`).
* § 280, OGH **RS0011640** (`ECLI:AT:OGH0002:1993:RS0011640`, 3Ob166/93; 1993-10-20): »Nur wenn der betreibende Gläubiger Aufträgen nach § 297a EO oder § 280 Abs 2 EO nicht nachkommt, ist der Einstellungsbeschluss unanfechtbar, nicht aber dann, wenn er fristgerecht Anträge stellt, die abgewiesen werden.« Einordnung: Rechtssatz zur früheren Fassung `NOR12021206`; nicht einschlägig.
* § 280, OGH **RS0003831** (`ECLI:AT:OGH0002:1953:RS0003831`, 3Ob343/53; 3Ob136/73; 3Ob137/73; 3Ob113/83; 3Ob166/93; 1993-10-20): »Der Einstellungsbeschluß nach § 280 Abs 2 EO ist auf jeden Fall unanfechtbar (vgl ZBl 1932/68).« Einordnung: Rechtssatz zur früheren Fassung `NOR12021206`; nicht einschlägig.
* § 278, OGH **RS0003706** (`ECLI:AT:OGH0002:1985:RS0003706`, 3Ob123/84; 1985-01-09): »Nur wenn sich gleichzeitig mehrere Freihandkäufer melden sollten, müßte festgestellt werden, wer von ihnen das höchste Anbot macht, ansonsten kann der Verkauf sofort nach Meldung des ersten Käufers stattfinden.« Einordnung: Spannung ‚Käufer beim Freihandverkauf‘ (`kaeuferNach280`), Analogie aus § 13 AuktHG.
* § 282, LG Eisenstadt (zweite Instanz) **RES0000026** (`ECLI:AT:LG00309:2004:RES0000026`, 13R34/04d; 2004-06-16): »In diesem Fall liegt nämlich nicht die Ursache der Verzögerung des exekutiven Verkaufs außerhalb des Willensbereichs des betreibenden Gläubigers.« Einordnung: Aufschiebung nach § 45a auf Antrag des Gläubigers hemmt die Frist des § 256 Abs 2 nicht (in `Pfaendung253.Lesart256`); Spannung ‚Welche Aufschiebung die Frist verlängert‘.
* § 282, OGH **RS0002982** und **RS0011642**: dieselben Rechtssätze wie zu § 280, ebenso eingeordnet.
* § 282, OGH **RS0003019** (`ECLI:AT:OGH0002:1973:RS0003019`, 3Ob136/73; 3Ob113/83; 8Ob5/89 (8Ob6/89 - 8Ob9/89); 1989-02-23): »Durch die Einstellung des Verkaufsverfahrens nach §§ 200 Z 3, 282 EO werden sämtliche im betreffenden Exekutionsverfahren zur Durchführung des Verwertungsverfahrens (Verkaufes) bereits bewilligten Anordnungen aufgehoben und alle noch unerledigten Verwertungsanträge gegenstandslos.« Einordnung: Wirkung der Einstellung (zu § 200 Z 3 in der Fassung `NOR12021208`, heute § 148 Z 2); nicht modelliert.
* § 282, OGH **RS0003742** (`ECLI:AT:OGH0002:1985:RS0003742`, 3Ob123/84; 1985-01-09): »Erfolgte das Anerbieten der verpflichteten Partei, die betriebene Forderung zur Gänze zu bezahlen, jedenfalls erst nach Durchführung des Freihandverkaufes und Ausfolgung des Bezugsscheines, der den Freihandkäufer zur Abholung des gekauften Gegenstandes ermächtigte, kann die Bestimmung der §§ 282 Abs 1 (200 Z 4) EO auch nicht mehr analog zum Tragen kommen.« Einordnung: gerechnet: nach dem Freihandverkauf hat die Versteigerung begonnen, `befriedigung282` sagt nichts (`einstellung282_beispiele`).
* § 282, OGH **RS0002978** (`ECLI:AT:OGH0002:1960:RS0002978`, 1Ob267/60; 8Ob591/78; 6Ob559/83; 1984-04-26): »Da die Wechselforderung nicht mit der Forderung aus dem Grundgeschäft ident ist, bedeutet die Einklagung des Wechsels keine Umgehung der Vorschrift der §§ 200 Z 3; 282 EO« Einordnung: was ‚dieselbe Forderung‘ ist, bleibt Eingabe der Sperre (`sperreNach282`); Wechsel- und Grundforderung sind nicht dieselbe.
* § 282, OGH **RS0002426** (`ECLI:AT:OGH0002:1973:RS0002426`, 3Ob136/73; 1973-08-28): »Kein Rechtsschutzinteresse des betreibenden Gläubigers an der Abweisung eines Verwertungsantrages, selbst wenn das Verkaufsverfahren erst nach der Einbringung des Rekurses eingestellt wurde.« Einordnung: Rechtsmittel; nicht modelliert.
* § 282, OGH **RS0003030** (`ECLI:AT:OGH0002:1962:RS0003030`, 3Ob47/62; 1962-04-10): »Wurde vor der Pfändung nach § 200 Z 3 EO eingestellt, so kann ohne Rücksicht auf die Sechsmonatsfrist ein (neuer) Vollzug beantragt werden.« Einordnung: Spannung ‚Sperre nach § 282 Abs 1‘ (`sperreNach282`).
* § 282, OGH **RS0003009** (`ECLI:AT:OGH0002:1961:RS0003009`, 3Ob368/61; 1961-10-10): »Die Einstellung des Verkaufsverfahrens nach §§ 200 Z 3; 282 EO kann nur durch Beschluß des Exekutionsgerichtes erfolgen, der im Exekutionsakt zu beurkunden und zu unterschreiben ist.« Einordnung: Form der Einstellung; nicht modelliert.
* § 282, OGH **RS0002990** (`ECLI:AT:OGH0002:1955:RS0002990`, 7Ob61/55; 1955-02-09): »Die Bestimmung des § 200 Z 3 EO (§ 282 EO) ist nur dahin zu verstehen, daß die neuerliche Versteigerung der bereits gepfändeten Objekte innerhalb von sechs Monaten, nicht aber ein neuerliches Verkaufsverfahren überhaupt ausgeschlossen ist.« Einordnung: Spannung ‚Sperre nach § 282 Abs 1‘ (`sperreNach282`, `sperre282_andere_gegenstaende`).

Frühere Fassungen (Fassung zum Datum abgefragt, Geltungszeitraum nicht ermittelt): § 280 zum 1. 1. 1995 `NOR12021206` (Abs 2: Freihandverkauf durch das Gericht, Namhaftmachung eines Käufers durch den Gläubiger, sonst Einstellung; § 200 Z 3 anzuwenden; Einstellungsbeschluss unanfechtbar), zum 1. 1. 2000 `NOR12038166` (Abs 2: neuer Termin), zum 1. 1. 2015 `NOR40096479` (Abs 1 ein Monat, bei Gegenständen nach § 274 Abs 2 drei Monate). § 282 zum 1. 1. 1995 `NOR12021208` (Verweis auf §§ 200 Z 3 und 4, 203 Abs 2 und 206 Abs 1; § 200 Z 3 und 4 entsprechen heute § 148 Z 2 und 3).

## Spannungen

### Käufer beim Freihandverkauf

**Art:** Analogie

**Wortlaut:** § 280 Abs 1 Satz 1 (`NOR40233782`): „… an Käufer, die sich in der Auktionshalle bzw. im Versteigerungshaus melden, ohne Verständigung der Parteien aus freier Hand verkaufen.“

**Rechtsprechung:** OGH RS0003706, 1985, zu § 13 AuktHG: »Nur wenn sich gleichzeitig mehrere Freihandkäufer melden sollten, müßte festgestellt werden, wer von ihnen das höchste Anbot macht, ansonsten kann der Verkauf sofort nach Meldung des ersten Käufers stattfinden.«

**Modell:** `kaeuferNach280` gibt nach dem Wortlaut ‚nicht geregelt‘ (der Text sagt nicht, an wen), nach der Rechtsprechung an den einzigen oder den höchstbietenden Käufer ‚besteht‘, an die anderen ‚ausgeschlossen‘ (Folgerung), bei gleich hohen Anboten ‚offen‘ (`kaeufer280_sichten`).

### Aufhebung des Freihandverkaufs

**Art:** Ergänzung

**Wortlaut:** § 280 Abs 1 Satz 1 (`NOR40233782`): „Die Auktionshalle und das Versteigerungshaus können von Amts wegen die Gegenstände … aus freier Hand verkaufen.“

**Rechtsprechung:** OGH RS0003769, zuletzt 2016: »Ein Freihandverkauf kann nur bei einem krassen Verstoß gegen einschlägige Verfahrensvorschriften aufgehoben werden.«

**Modell:** `aufhebungNach280` gibt nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung ohne krassen Verstoß ‚ausgeschlossen‘ (zusammen ‚offen‘).

### Sperre nach § 282 Abs 1

**Art:** Einschränkung

**Wortlaut:** § 282 Abs 1 Satz 1 (`NOR40233785`): „In Ansehung des Abstehens von der Exekution sowie der Einstellung des Verkaufsverfahrens ist § 148 Z 2 und 3 sinngemäß anzuwenden.“

**Rechtsprechung:** beide zu § 200 Z 3 in Verbindung mit einer früheren Fassung des § 282 (`NOR12021208`). OGH RS0002990, 1955: »Die Bestimmung des § 200 Z 3 EO (§ 282 EO) ist nur dahin zu verstehen, daß die neuerliche Versteigerung der bereits gepfändeten Objekte innerhalb von sechs Monaten, nicht aber ein neuerliches Verkaufsverfahren überhaupt ausgeschlossen ist.« OGH RS0003030, 1962: »Wurde vor der Pfändung nach § 200 Z 3 EO eingestellt, so kann ohne Rücksicht auf die Sechsmonatsfrist ein (neuer) Vollzug beantragt werden.«

**Modell:** `sperreNach282`: nach dem Wortlaut beide `Einstellung148.Lesart148` (dieselben Gegenstände oder jede neue Versteigerung); nach der Rechtsprechung nur dieselben Gegenstände und keine Sperre nach einer Einstellung vor der Pfändung (`sperre282_sichten`, `sperre282_andere_gegenstaende`).

### Welche Aufschiebung die Frist verlängert

**Art:** Gerichte

**Wortlaut:** § 282a Abs 2 (`NOR40233786`): „Die Frist des § 256 Abs. 2 verlängert sich um die Dauer der Aufschiebung.“

**Rechtsprechung:** LG Eisenstadt RES0000026, 2004, zur Aufschiebung nach § 45a auf Antrag des Gläubigers: »In diesem Fall liegt nämlich nicht die Ursache der Verzögerung des exekutiven Verkaufs außerhalb des Willensbereichs des betreibenden Gläubigers.« Das LG für ZRS Wien sieht es anders (RWZ0000091, in `Pfaendung253`).

**Modell:** `Lesart282a`: nur die Aufschiebung nach Abs 1 oder jede Aufschiebung; beide gerechnet, zusammen ‚offen‘ (`abgelaufen282a_feiertag`). Die Hemmung nach der Rechtsprechung zu § 256 Abs 2 rechnet `Pfaendung253.endeNach256`.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚binnen einem Monat, bei Gegenständen nach § 274 Abs. 2 innerhalb von sechs Monaten‘ (§ 280 Abs 1 Satz 1):** ab dem Versteigerungstermin; ob sich das Ende an einem freien Tag verschiebt, lässt der Text offen (offener Rahmen); die Gegenstände nach § 274 Abs 2 je `Verkaufsverwahrung274f.Lesart275`. Nach Ablauf sagt Satz 1 nichts (kein ‚nur‘).
* **‚Wird auch hiebei‘ (§ 280 Abs 2 Satz 2):** von Amts wegen ein weiterer Termin nach dem zweiten erfolglosen Versuch; ob auch nach jedem weiteren, lässt der Text offen (Satz 1 ist nicht auf den ersten Versuch beschränkt): `Lesart280`, beide gerechnet, zusammen ‚offen‘ (`weitererTermin280_beispiele`).
* **‚im Versteigerungstermin‘ (§ 280 Abs 3):** im Internet gibt es keinen Termin, in dem sich jemand meldet (Annahme).
* **‚binnen 14 Tagen‘ (§ 281 Abs 1 Satz 1) und ‚binnen vier Wochen‘ (Abs 3):** die 14 Tage ab der Zustellung der Aufforderung (Annahme); die vier Wochen ab der Aufforderung oder ab dem Ende der Abholfrist (`Lesart281`).
* **‚binnen 14 Tagen‘ (§ 281a Abs 1 Satz 2):** ab der Bekanntgabe der Versandkosten oder ab der Verständigung vom Zuschlag (`Lesart281a`).
* **‚Nach Zahlungseingang‘ (§ 281a Abs 1 Satz 3):** kein ‚erst‘; vor dem Eingang sagt Satz 3 nichts.
* **‚Gegenstände nach § 259 Abs. 1a‘ (§ 281a Abs 2 Satz 1):** je `Verwahrung258.Lesart259`.
* **‚sinngemäß‘ (§ 282 Abs 1 Satz 1):** an die Stelle der Liegenschaft des § 148 Z 2 treten die Gegenstände.
* **‚um die Dauer der Aufschiebung‘ (§ 282a Abs 2):** die Tage vom Beginn bis zum Ende der Aufschiebung; Tage vor der Pfändung zählen nicht (Annahme).

## Befunde

Das Modul `Verwertungsversuch280` bildet §§ 280, 281, 281a, 281b, 282 und 282a EO in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **§ 280 Abs 1 (`freihand280_feiertag`, `freihand280_nur_halle_haus`):** Termin am 8. 11. 2026: der Monat endet am 8. 12. (Feiertag); am 9. 12. ‚offen‘, danach sagt Satz 1 nichts. Am Ort der Gegenstände, an anderen Orten und im Internet gibt § 280 Abs 1 nie eine Befugnis zum Freihandverkauf.
* **§ 281 Abs 2 mit § 280 Abs 1 Satz 2 (`preis281_unter_geringstem`):** Nach versäumter Abholung darf in der Auktionshalle zu jedem Preis verkauft werden, auch unter dem geringsten Gebot.
* **§ 281 Abs 1, § 281a (`versaeumt281_feiertag`, `zahlung281a_feiertag`, `abholung281a_feiertag`):** 14 Tage ab dem 24. 11. 2026 fallen auf den 8. 12. (Feiertag) und enden am 9. 12.: ab 10. 12. säumig. Endet die Frist am Karfreitag, ist es bis zum nächsten Werktag offen (`fristen281_werktag_karfreitag`). Bezahlung und Abholung sind keine Handlungen gegenüber dem Gericht, die Fristen sind materiell gerechnet (`Fristart78`).
* **§ 281b (`neuausbieten281b_abholung`):** Für alle Plattformen: ist der Ersteher mit der Abholung säumig, ist neuerlich auszubieten.
* **§ 282 Abs 1 (`einstellung282_internet`, `sperre282_andere_gegenstaende`):** Im Internet entscheidet die Abgabe von Geboten; nach der Rechtsprechung sperrt das halbe Jahr nie den Verkauf anderer Gegenstände.
* **§ 282a Abs 2 (`fristEnde282a_wie_256`, `abgelaufen282a_feiertag`):** Die Frist rechnet über `Pfaendung253.endeNach256Mit`, ohne Dauer wie `Pfaendung253.endeNach256`; eine Aufschiebung von 61 Tagen schiebt das Ende vom 8. 10. auf den 8. 12. 2026 (Feiertag).

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht, Befugnis oder Rechtsfolge = `besteht`; ‚ohne Verständigung‘ und ‚nur der Verpflichtete und die betreibenden Gläubiger‘ = für die anderen `ausgeschlossen`; Schweigen des Textes = ‚nicht geregelt‘. Für `versaeumt281`, `zahlungNach281a` und `abholung281a` heißt `besteht`: säumig; für `abgelaufenNach282a`: die Frist ist abgelaufen.
* Beträge in Cent. Ort, Ausgang der Versteigerung, Zahl der Versuche, Antrag, Meldung, Tage, Zahlungen, Abholung, Versendung, Selbstabholung, Ausschluss, Pfandrecht und Art der Aufschiebung sind Tatsachen; Interesse am Erwerb, krasser Verstoß, erheblicher Aufwand und die Wertungen der §§ 150 und 158 sind Wertungen.
* Bei Einstellung kommt der Verkauf unter dem geringsten Gebot nicht zum Zug; der Hinweis nach § 281 Abs 2 Satz 2 (`hinweis281`, getrennt von der Aufforderung `aufforderung281`) ist dann ‚nicht geregelt‘.

## Mutationstest

Werkzeug `tools/mutiere.py` mit `-j 1`, Verzeichnis `~/scratch/mut/eo/Verwertungsversuch280`. Erster Lauf: 248 Mutanten, 183 gültig, 160 getötet, 23 überlebt, 65 ungültig (Fehler in einer Definition, meist `Option`-Ersetzungen). Danach neue Fälle in `freihand280_feiertag` (sechs Monate ab 8. 6. 2026, offener Wert), `verwahrung281_lesarten` (5. und 6. 1. 2027, Tag der Zustellung), `zahlung281a_feiertag` und `abholung281a_feiertag` (Tag der Verständigung) und `abgelaufen282a_feiertag` (Tag der Pfändung). Nachlauf `--def freihandNach280 --def verwahrungNach281 --def verwahrung281 --def zahlungNach281a --def abholung281a --def abgelaufenNach282a`: 71 Mutanten, 51 gültig, 49 getötet, 2 überlebt, 20 ungültig. Nach der Umstellung des § 282a Abs 2 auf `Pfaendung253.endeNach256Mit` Nachlauf `--def fristEndeNach282a --def abgelaufenNach282a --def abgelaufen282a`: 28 Mutanten, 19 gültig, 15 getötet, 4 überlebt, 9 ungültig. Nach dem Review (Lesart280; `aufforderung281` und `hinweis281` getrennt) Nachlauf `--def weitererTerminNach280 --def weitererTermin280 --def aufforderung281 --def hinweis281`: 25 Mutanten, 19 gültig, 18 getötet, 1 überlebt (vertauschte Argumente von `beide5b` in `weitererTermin280`, symmetrisch), 6 ungültig; für `aufforderung281` und `hinweis281` erzeugt das Werkzeug keinen gültigen Mutanten, `versaeumt281_feiertag` prüft alle vier Anlässe beider Funktionen. Die verbleibenden 14 Überlebenden sind gleichwertig:

* vertauschte Argumente von `beide5b` (symmetrisch) in `freihandNach280`, `freihand280`, `verwahrung281`, `zahlung281a`, `ausschluss281a`, `sperreNach282`, `sperre282` und `abgelaufen282a`, und von `Wertung.oder` in `neuausbieten281b`;
* zwei Verneinungen von Eingaben, die der Aufruf nicht liest: dieselben Gegenstände in der Lesart ‚jede Versteigerung‘ (`sperreNach282`) und die Einstellung vor der Pfändung in der Wortlaut-Sicht (`sperre282`).
* drei Änderungen in `fristEndeNach282a` an Eingaben, die die Wortlaut-Sicht von `Pfaendung253.endeNach256Mit` nicht liest: ein Tag Hemmung, ein Tag Aufschiebung nach der Lesart des § 256 und Sicherungspfandrecht statt keines.

## Nicht modelliert

* Die Rangfolge nach § 285 Abs 3, auf die § 282 Abs 2 verweist (Verteilung des Erlöses, nicht in diesem Modul).
* Gefahr und Kosten der Verwahrung bei einem Dritten (§ 281 Abs 3) und der Versendung (§ 281a Abs 1 Satz 3), der Zeitpunkt ‚möglichst bei Bekanntgabe des Versteigerungstermins‘ (§ 281a Abs 2 Satz 2).
* Wirkung, Form und Anfechtung der Einstellung (OGH RS0003019, RS0003009, RS0002426, RS0002982), Eigentumsübergang beim Freihandverkauf (OGH RS0003786).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 280, 281, 281a, 281b, 282, 282a EO, OGH RS0003706, RS0003769, RS0002990, RS0003030, LG Eisenstadt RES0000026 | `freihand280_nur_halle_haus`, `preis281_unter_geringstem`, `neuausbieten281b_abholung`, `einstellung282_internet`, `sperre282_andere_gegenstaende`, `fristEnde282a_wie_256`, `abgelaufen282a_feiertag`

namespace AustrianLawLean.EO.Verwertungsversuch280

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Verwahrung258 (Gegenstand259 Lesart259)
open AustrianLawLean.EO.Versteigerungsort274 (Ort274)
open AustrianLawLean.EO.Verkaufsverwahrung274f (Lesart275 gegenstand275)
open AustrianLawLean.EO.Versteigerung84a (Sache85 erreicht85)
open AustrianLawLean.EO.Lasten200 (Antragsteller202)
open AustrianLawLean.EO.Einstellung148 (Abstehen148 Grund150 Betroffen150)
open AustrianLawLean.EO.Aufschiebung153 (Katastrophe158)
open AustrianLawLean.EO.Pfaendung253 (Partei253)
open AustrianLawLean.EO.Abbruch277b (Ergebnis278)

/-! ## Freihandverkauf und weiterer Versuch (§ 280) -/

/-- **§ 280 Abs 1 Satz 1 (je Lesart):** Können die Auktionshalle oder das Versteigerungshaus den Gegenstand am Tag aus freier Hand verkaufen? Für Gegenstände, für die das geringste Gebot nicht erzielt wurde (`Ergebnis278.unverkauft`), ‚binnen einem Monat, bei Gegenständen nach § 274 Abs. 2 innerhalb von sechs Monaten nach dem Versteigerungstermin‘ (`Datum.plusMonate`; Gegenstände nach § 274 Abs 2 je `Lesart275` über `Verkaufsverwahrung274f.gegenstand275`; ist das offen, beide Fristen, zusammen über `beide5b`): Befugnis (`besteht`); ob sich das Ende an einem freien Tag verschiebt, sagt der Text nicht (Rahmen `Bewilligung7.rahmen7`, im Rahmen `offen`). Nach Ablauf sagt Satz 1 nichts (kein ‚nur‘). An anderen Orten und bei anderem Ausgang ‚nicht geregelt‘. Unmöglich (`none`): ein Tag vor dem Versteigerungstermin.
    * @key p280/abs1/satz1 -/
def freihandNach280 (l : Lesart275) (k : Fristkalender) (o : Ort274) (e : Ergebnis278) (g : Gegenstand259) (wertvoll : Wertung)
    (termin tag : KalenderTag) : Option Ausgang :=
  if tag.val.toTag < termin.val.toTag then none
  else match o with
    | .auktionshalle | .versteigerungshaus =>
      if e != .unverkauft then some .nichtGeregelt
      else
        let innerhalb (monate : Nat) : Ausgang :=
          folgeWenn ((Bewilligung7.rahmen7 .keine .zpo126 k (Datum.plusMonate termin.val monate).toTag).rechtzeitig tag.val.toTag)
        match gegenstand275 l g wertvoll with
        | .ja => some (innerhalb 6)
        | .nein => some (innerhalb 1)
        | .offen => some (beide5b (innerhalb 1) (innerhalb 6))
    | _ => some .nichtGeregelt

/-- **§ 280 Abs 1 Satz 1 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`; `none` wie dort.
    * @key p280/abs1/satz1 -/
def freihand280 (k : Fristkalender) (o : Ort274) (e : Ergebnis278) (g : Gegenstand259) (wertvoll : Wertung) (termin tag : KalenderTag) :
    Option Ausgang :=
  match freihandNach280 .nurZ2 k o e g wertvoll termin tag, freihandNach280 .z1UndZ2 k o e g wertvoll termin tag with
  | some a, some b => some (beide5b a b)
  | _, _ => none

/-- **§ 280 Abs 1 Satz 1 (‚ohne Verständigung der Parteien‘):** Sind die Parteien vom Freihandverkauf zu verständigen? Beim Freihandverkauf durch die Auktionshalle oder das Versteigerungshaus: für den betreibenden Gläubiger und den Verpflichteten ausdrücklich keine Pflicht (`ausgeschlossen`); über andere und andere Orte sagt Satz 1 nichts (die Behörden des § 274g verständigt `Verkaufsverwahrung274f.verstaendigung274g`).
    * @key p280/abs1/satz1 -/
def verstaendigung280 (o : Ort274) (p : Partei253) : Ausgang :=
  match o, p with
  | .auktionshalle, .glaeubiger | .auktionshalle, .verpflichteter
  | .versteigerungshaus, .glaeubiger | .versteigerungshaus, .verpflichteter => .ausgeschlossen
  | _, _ => .nichtGeregelt

/-- **§ 280 Abs 1 Satz 2 mit § 85 Abs 2:** Darf der Gegenstand zu diesem Preis (Cent) aus freier Hand verkauft werden? ‚Die Bestimmungen über das geringste Gebot sind anzuwenden‘: erreicht der Preis das geringste Gebot nicht (`Versteigerung84a.erreicht85`), `ausgeschlossen`; nicht geschätzt `offen`; sonst sagt Satz 2 nichts. Nur in der Auktionshalle und im Versteigerungshaus (sonst ‚nicht geregelt‘). Unmöglich (`none`): ein Preis von null Cent.
    * @key p280/abs1/satz2 -/
def preis280 (o : Ort274) (s : Sache85) (schaetzwert : Option Nat) (preis : Nat) : Option Ausgang :=
  if preis = 0 then none
  else match o with
    | .auktionshalle | .versteigerungshaus =>
      match erreicht85 s schaetzwert preis with
      | .nein => some .ausgeschlossen
      | .offen => some .offen
      | .ja => some .nichtGeregelt
    | _ => some .nichtGeregelt

/-- **OGH RS0003706 zu § 280 Abs 1 (je Sicht, Analogie):** Ist der Gegenstand diesem Käufer (Stelle in der Liste der gleichzeitig gemeldeten Käufer mit ihren Anboten in Cent) aus freier Hand zu verkaufen? Nach dem **Wortlaut** sagt § 280 nicht, an wen (‚nicht geregelt‘). Nach der **Rechtsprechung** (zu § 13 AuktHG, Analogie) kann an den ersten, der sich meldet, verkauft werden (ein Käufer: `besteht`); melden sich mehrere gleichzeitig, ist festzustellen, wer das höchste Anbot macht: an ihn `besteht`, an die anderen `ausgeschlossen` (Folgerung); bei gleich hohen höchsten Anboten `offen`. Unmöglich (`none`): keine Käufer, ein Käufer außerhalb der Liste oder ein Anbot von null Cent.
    * @key p280/abs1/satz1 -/
def kaeuferNach280 (s : Sicht5b) (anbote : List Nat) (kaeufer : Nat) : Option Ausgang :=
  if anbote = [] || anbote.any (· = 0) || anbote.length ≤ kaeufer then none
  else match s with
    | .wortlaut => some .nichtGeregelt
    | .rechtsprechung =>
      let h := Abbruch277b.hoechstes278a anbote
      if anbote[kaeufer]! != h then some .ausgeschlossen
      else if (anbote.filter (· = h)).length = 1 then some .besteht
      else some .offen

/-- **OGH RS0003769 zu § 280 Abs 1 (je Sicht):** Kann der Freihandverkauf aufgehoben werden? Nach dem **Wortlaut** sagt § 280 nichts (‚nicht geregelt‘). Nach der **Rechtsprechung** ‚nur bei einem krassen Verstoß gegen einschlägige Verfahrensvorschriften‘ (Wertung): notwendige Bedingung, erfüllt ‚nicht geregelt‘.
    * @key p280/abs1/satz1 -/
def aufhebungNach280 (s : Sicht5b) (krasserVerstoss : Wertung) : Ausgang :=
  match s with
  | .wortlaut => .nichtGeregelt
  | .rechtsprechung => notwendigeBedingung krasserVerstoss

/-- Wie weit ‚Wird auch hiebei das geringste Gebot nicht erzielt‘ (§ 280 Abs 2 Satz 2) reicht (Lesart, keine Voreinstellung): ‚hiebei‘ kann nur den Termin nach Satz 1 meinen oder jeden weiteren Termin, auch den nach Satz 2 selbst festgelegten. -/
inductive Lesart280 where
  /-- Nur der zweite Versuch (der Termin nach Satz 1): danach sagt Abs 2 nichts. -/
  | nurZweiter
  /-- Jeder weitere Versuch: nach jedem erfolglosen Termin von Amts wegen ein weiterer. -/
  | jederWeitere
  deriving DecidableEq, Repr

/-- **§ 280 Abs 2 (je Lesart):** Ist ein weiterer Versteigerungstermin festzulegen? Für Gegenstände, für die das geringste Gebot nicht erzielt wurde (`Ergebnis278.unverkauft`), nach der Zahl der erfolglosen Versuche: nach dem ersten ‚auf Antrag des betreibenden Gläubigers‘ (Tatsache) `besteht`, ohne Antrag sagt Satz 1 nichts (kein ‚nur‘, doch Satz 2 setzt erst danach an); nach dem zweiten (‚Wird auch hiebei … nicht erzielt‘) ‚von Amts wegen‘ `besteht`. Nach dem dritten und jedem weiteren je `Lesart280`: `nurZweiter` ‚nicht geregelt‘ (dann § 281 Abs 1), `jederWeitere` `besteht`; Satz 1 gilt ohnehin nach jedem erfolglosen Versuch, auf Antrag also `besteht` in beiden Lesarten. Bei anderem Ausgang ‚nicht geregelt‘. Unmöglich (`none`): null Versuche.
    * @key p280/abs2/satz1
    * @key p280/abs2/satz2 -/
def weitererTerminNach280 (l : Lesart280) (e : Ergebnis278) (versuche : Nat) (antrag : Bool) : Option Ausgang :=
  if versuche = 0 then none
  else if e != .unverkauft then some .nichtGeregelt
  else if antrag then some .besteht
  else if versuche = 1 then some .nichtGeregelt
  else if versuche = 2 then some .besteht
  else some (if l = .jederWeitere then .besteht else .nichtGeregelt)

/-- **§ 280 Abs 2 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`; `none` wie dort.
    * @key p280/abs2/satz1
    * @key p280/abs2/satz2 -/
def weitererTermin280 (e : Ergebnis278) (versuche : Nat) (antrag : Bool) : Option Ausgang :=
  match weitererTerminNach280 .nurZweiter e versuche antrag, weitererTerminNach280 .jederWeitere e versuche antrag with
  | some x, some y => some (beide5b x y)
  | _, _ => none

/-- **§ 280 Abs 3:** Ist der Gegenstand im selben Termin neuerlich auszubieten? Wurde für ihn das geringste Gebot nicht erzielt (`Ergebnis278.unverkauft`) und meldet sich im Versteigerungstermin (Tatsache) eine Person mit einem Interesse am Erwerb (Wertung): `besteht`. Im Internet gibt es keinen Termin, in dem sich jemand meldet (‚nicht geregelt‘, Annahme; dort § 278a). Sonst sagt Abs 3 nichts.
    * @key p280/abs3 -/
def neuausbieten280 (o : Ort274) (e : Ergebnis278) (gemeldet : Bool) (interesse : Wertung) : Ausgang :=
  match o with
  | .internet _ => .nichtGeregelt
  | _ => if e = .unverkauft && gemeldet then folgeWenn interesse else .nichtGeregelt

/-! ## Unverkaufte Gegenstände (§ 281) -/

/-- Warum der Verpflichtete nach § 281 Abs 1 Satz 1 aufzufordern sein könnte. -/
inductive Anlass281 where
  /-- Der Gegenstand konnte nach § 280 Abs 1 nicht aus freier Hand verkauft werden. -/
  | nichtVerkauft
  /-- Der Gegenstand konnte nach § 280 Abs 2 nicht versteigert werden. -/
  | nichtVersteigert
  /-- Das Exekutionsverfahren wurde eingestellt. -/
  | eingestellt
  /-- Ein anderer Anlass. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 281 Abs 1 Satz 1:** Ist der Verpflichtete schriftlich aufzufordern, die Gegenstände binnen 14 Tagen abzuholen? Bei den drei Anlässen des Satzes 1 (nicht aus freier Hand verkauft, nicht versteigert, Verfahren eingestellt): `besteht`; bei einem anderen sagt Abs 1 nichts. Den Hinweis nach Abs 2 Satz 2 gibt `hinweis281`.
    * @key p281/abs1/satz1 -/
def aufforderung281 : Anlass281 → Ausgang
  | .anderer => .nichtGeregelt
  | _ => .besteht

/-- **§ 281 Abs 2 Satz 2:** Ist der Verpflichtete in der Aufforderung darauf hinzuweisen, dass die Gegenstände sonst auch unter dem geringsten Gebot verkauft werden können? Nach einem erfolglosen Freihandverkauf oder Versteigerungsversuch: `besteht`. Beim eingestellten Verfahren kommt Abs 2 nicht zum Zug (es wird nicht mehr verkauft): ‚nicht geregelt‘ (Annahme). Ohne Aufforderung (anderer Anlass) gibt es keinen Hinweis darin: ‚nicht geregelt‘.
    * @key p281/abs2/satz2 -/
def hinweis281 : Anlass281 → Ausgang
  | .nichtVerkauft | .nichtVersteigert => .besteht
  | .eingestellt | .anderer => .nichtGeregelt

/-- **§ 281 Abs 1 Satz 1 und Abs 2 Satz 1:** Hat der Verpflichtete am Tag die Abholung versäumt? ‚binnen 14 Tagen‘ ab der Zustellung der Aufforderung (Annahme; der Zustelltag zählt nicht, über `Saeumnis55a.fristEnde56`); materielle Frist (`Fristart78.Art78.materiell`): Ein Ende an einem Samstag, Sonntag oder Feiertag rückt auf den nächsten Werktag, am Karfreitag bleibt das offen; hat er bis zum Ende nicht abgeholt (Tatsache) oder die Kosten nicht gezahlt (Tatsache): `besteht` (versäumt), vorher ‚nicht geregelt‘. Unmöglich (`none`): ein Tag vor der Zustellung.
    * @key p281/abs1/satz1
    * @key p281/abs2/satz1 -/
def versaeumt281 (k : Fristkalender) (zustellung tag : KalenderTag) (abgeholt kostenGezahlt : Bool) : Option Ausgang :=
  if tag.val.toTag < zustellung.val.toTag then none
  else if abgeholt && kostenGezahlt then some .nichtGeregelt
  else some (folgeWenn (Bewilligung7.fristAbgelaufen7 (Saeumnis55a.fristEnde56 .materiell k zustellung 14) tag.val.toTag))

/-- **§ 281 Abs 1 Satz 2:** Sind die Gegenstände dem Verpflichteten auszufolgen? ‚wenn er der Auktionshalle oder dem Versteigerungshaus die entstandenen Kosten zahlt‘ (Kosten und Gezahltes in Cent): `besteht`; sonst sagt Satz 2 nichts (kein ‚nur‘). An anderen Orten ‚nicht geregelt‘. Unmöglich (`none`): mehr gezahlt als die Kosten.
    * @key p281/abs1/satz2 -/
def ausfolgung281 (o : Ort274) (kosten gezahlt : Nat) : Option Ausgang :=
  if kosten < gezahlt then none
  else match o with
    | .auktionshalle | .versteigerungshaus => some (if gezahlt = kosten then .besteht else .nichtGeregelt)
    | _ => some .nichtGeregelt

/-- **§ 281 Abs 2 Satz 1 mit § 280 Abs 1 Satz 2:** Darf der Gegenstand in der Auktionshalle oder im Versteigerungshaus zu diesem Preis verkauft werden? Hat der Verpflichtete die Abholung versäumt (`versaeumt281`): ‚auch unter dem geringsten Gebot‘ (`besteht`, jeder Preis); ist das offen, zusammen mit `preis280` über `beide5b`; sonst wie `preis280`.
    * @key p281/abs2/satz1 -/
def preis281 (o : Ort274) (s : Sache85) (schaetzwert : Option Nat) (preis : Nat) (versaeumt : Ausgang) : Option Ausgang :=
  match preis280 o s schaetzwert preis with
  | none => none
  | some a =>
    match o with
    | .auktionshalle | .versteigerungshaus =>
      match versaeumt with
      | .besteht => some .besteht
      | .offen => some (beide5b a .besteht)
      | _ => some a
    | _ => some a

/-- Ab wann die vier Wochen des § 281 Abs 3 laufen (Lesart, keine Voreinstellung): der Text nennt keinen Beginn. -/
inductive Lesart281 where
  /-- Ab der Zustellung der Aufforderung (28 Tage). -/
  | abAufforderung
  /-- Ab dem Ende der Abholfrist, wenn der Verkauf unter dem geringsten Gebot möglich ist (14 und 28 Tage ab der Zustellung). -/
  | abFristende
  deriving DecidableEq, Repr

/-- **§ 281 Abs 3 (je Lesart):** Kann das Exekutionsgericht anordnen, dass die Sachen auf Gefahr und Kosten des Verpflichteten einem Dritten in Verwahrung gegeben werden? ‚nicht binnen vier Wochen verkauft‘ (Tatsache): nach dem Ende der vier Wochen (Beginn je `Lesart281`, ab der Zustellung gezählt, offener Rahmen) Befugnis (`besteht`), im Rahmen `offen`; vorher und wenn verkauft ‚nicht geregelt‘. Unmöglich (`none`): ein Tag vor der Zustellung.
    * @key p281/abs3 -/
def verwahrungNach281 (l : Lesart281) (k : Fristkalender) (zustellung tag : KalenderTag) (verkauft : Bool) : Option Ausgang :=
  if tag.val.toTag < zustellung.val.toTag then none
  else if verkauft then some .nichtGeregelt
  else
    let tage := match l with
      | .abAufforderung => 28
      | .abFristende => 42
    some (folgeWenn (Bewilligung7.fristAbgelaufen7 (Saeumnis55a.fristEnde56 .ungeklaert k zustellung tage) tag.val.toTag))

/-- **§ 281 Abs 3 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`; `none` wie dort.
    * @key p281/abs3 -/
def verwahrung281 (k : Fristkalender) (zustellung tag : KalenderTag) (verkauft : Bool) : Option Ausgang :=
  match verwahrungNach281 .abAufforderung k zustellung tag verkauft, verwahrungNach281 .abFristende k zustellung tag verkauft with
  | some a, some b => some (beide5b a b)
  | _, _ => none

/-! ## Versendung bei der Versteigerung im Internet (§ 281a) -/

/-- **§ 281a Abs 1 Satz 1 und Satz 2 erster Halbsatz:** Hat der Ersteher die Versandkosten zu tragen, und sind sie ihm bekannt zu geben? Bei der Versteigerung im Internet, wenn der Gegenstand versendet wird (Tatsache): `besteht`; sonst sagt Abs 1 nichts.
    * @key p281a/abs1/satz1
    * @key p281a/abs1/satz2 -/
def versandkosten281a (o : Ort274) (versendung : Bool) : Ausgang :=
  match o with
  | .internet _ => if versendung then .besteht else .nichtGeregelt
  | _ => .nichtGeregelt

/-- Ab wann die 14 Tage des § 281a Abs 1 Satz 2 laufen (Lesart, keine Voreinstellung): der Satz nennt keinen Beginn. -/
inductive Lesart281a where
  /-- Ab der Bekanntgabe der Versandkosten (im selben Satz genannt). -/
  | abBekanntgabe
  /-- Ab der Verständigung von der Zuschlagserteilung (wie Abs 3). -/
  | abVerstaendigung
  deriving DecidableEq, Repr

/-- **§ 281a Abs 1 Satz 2 zweiter Halbsatz (je Lesart):** Ist der Ersteher am Tag mit der Bezahlung von Meistbot und Versandkosten säumig? ‚binnen 14 Tagen‘ (Beginn je `Lesart281a`, der Tag des Beginns zählt nicht, `Saeumnis55a.fristEnde56`; materielle Frist wie bei § 281): nicht bezahlt (Tatsache) und abgelaufen `besteht`, vorher und wenn bezahlt ‚nicht geregelt‘. Nur im Internet bei Versendung. Unmöglich (`none`): Bekanntgabe der Versandkosten oder Tag vor der Verständigung vom Zuschlag.
    * @key p281a/abs1/satz2 -/
def zahlungNach281a (l : Lesart281a) (k : Fristkalender) (o : Ort274) (versendung : Bool) (verstaendigung bekanntgabe tag : KalenderTag)
    (bezahlt : Bool) : Option Ausgang :=
  if bekanntgabe.val.toTag < verstaendigung.val.toTag || tag.val.toTag < verstaendigung.val.toTag then none
  else match o with
    | .internet _ =>
      if !versendung || bezahlt then some .nichtGeregelt
      else
        let beginn := match l with
          | .abBekanntgabe => bekanntgabe
          | .abVerstaendigung => verstaendigung
        some (folgeWenn (Bewilligung7.fristAbgelaufen7 (Saeumnis55a.fristEnde56 .materiell k beginn 14) tag.val.toTag))
    | _ => some .nichtGeregelt

/-- **§ 281a Abs 1 Satz 2 zweiter Halbsatz (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`; `none` wie dort.
    * @key p281a/abs1/satz2 -/
def zahlung281a (k : Fristkalender) (o : Ort274) (versendung : Bool) (verstaendigung bekanntgabe tag : KalenderTag) (bezahlt : Bool) :
    Option Ausgang :=
  match zahlungNach281a .abBekanntgabe k o versendung verstaendigung bekanntgabe tag bezahlt,
    zahlungNach281a .abVerstaendigung k o versendung verstaendigung bekanntgabe tag bezahlt with
  | some a, some b => some (beide5b a b)
  | _, _ => none

/-- **§ 281a Abs 1 Satz 3:** Ist der Gegenstand auf Gefahr des Erstehers zu versenden? Im Internet bei Versendung (nicht ausgeschlossen und keine Selbstabholung, Tatsachen): ‚Nach Zahlungseingang‘, also wenn Meistbot und Versandkosten (Cent) eingegangen sind: `besteht`; davor sagt Satz 3 nichts (kein ‚erst‘). Sonst ‚nicht geregelt‘. Unmöglich (`none`): ein Meistbot von null Cent oder mehr eingegangen als Meistbot und Versandkosten.
    * @key p281a/abs1/satz3 -/
def versendung281a (o : Ort274) (ausgeschlossen selbstabholung : Bool) (meistbot versandkosten eingegangen : Nat) : Option Ausgang :=
  if meistbot = 0 || meistbot + versandkosten < eingegangen then none
  else match o with
    | .internet _ =>
      if ausgeschlossen || selbstabholung then some .nichtGeregelt
      else some (if eingegangen = meistbot + versandkosten then .besteht else .nichtGeregelt)
    | _ => some .nichtGeregelt

/-- **§ 281a Abs 2 Satz 1 mit § 259 Abs 1a (je Lesart):** Darf die Übersendung ausgeschlossen werden? Im Internet, ‚wenn es sich nicht um Gegenstände nach § 259 Abs. 1a handelt‘ (`Verwahrung258.erlag259` je `Lesart259`: eignet er sich zum Erlag, sagt Satz 1 nichts; offen `offen`) ‚und die Übersendung einen erheblichen Aufwand erfordert‘ (Wertung): Befugnis (`besteht`); sonst ‚nicht geregelt‘ (kein ‚nur‘). An anderen Orten ‚nicht geregelt‘.
    * @key p281a/abs2/satz1 -/
def ausschlussNach281a (l : Lesart259) (o : Ort274) (g : Gegenstand259) (klein aufwand : Wertung) : Ausgang :=
  match o with
  | .internet _ =>
    match Verwahrung258.erlag259 l klein g with
    | .besteht => .nichtGeregelt
    | .offen => beide5b .nichtGeregelt (folgeWenn aufwand)
    | _ => folgeWenn aufwand
  | _ => .nichtGeregelt

/-- **§ 281a Abs 2 Satz 1 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p281a/abs2/satz1 -/
def ausschluss281a (o : Ort274) (g : Gegenstand259) (klein aufwand : Wertung) : Ausgang :=
  beide5b (ausschlussNach281a .beispieleGenuegen o g klein aufwand) (ausschlussNach281a .kleinErforderlich o g klein aufwand)

/-- **§ 281a Abs 2 Satz 2:** Ist der Ausschluss der Partei bekannt zu geben? Im Internet bei ausgeschlossener Übersendung (Tatsache): den Parteien (betreibender Gläubiger und Verpflichteter) `besteht`, ‚möglichst bei Bekanntgabe des Versteigerungstermins‘ (der Zeitpunkt ist eine Wertung und nicht abgebildet); über andere sagt Satz 2 nichts.
    * @key p281a/abs2/satz2 -/
def bekanntgabe281a (o : Ort274) (ausgeschlossen : Bool) (p : Partei253) : Ausgang :=
  match o with
  | .internet _ => if ausgeschlossen && p != .sonstiger then .besteht else .nichtGeregelt
  | _ => .nichtGeregelt

/-- **§ 281a Abs 3:** Ist der Ersteher am Tag mit der Abholung säumig? Im Internet, wenn die Versendung ausgeschlossen ist oder er die Selbstabholung begehrt (Tatsachen): ‚binnen 14 Tagen ab Verständigung von der Zuschlagserteilung‘ (der Tag der Verständigung zählt nicht, `Saeumnis55a.fristEnde56`; materielle Frist wie bei § 281) gegen Bezahlung des Meistbots abzuholen; nicht abgeholt (Tatsache) und abgelaufen `besteht`, vorher und wenn abgeholt ‚nicht geregelt‘. Sonst sagt Abs 3 nichts. Unmöglich (`none`): ein Tag vor der Verständigung.
    * @key p281a/abs3 -/
def abholung281a (k : Fristkalender) (o : Ort274) (ausgeschlossen selbstabholung : Bool) (verstaendigung tag : KalenderTag)
    (abgeholt : Bool) : Option Ausgang :=
  if tag.val.toTag < verstaendigung.val.toTag then none
  else match o with
    | .internet _ =>
      if !(ausgeschlossen || selbstabholung) || abgeholt then some .nichtGeregelt
      else some (folgeWenn (Bewilligung7.fristAbgelaufen7 (Saeumnis55a.fristEnde56 .materiell k verstaendigung 14) tag.val.toTag))
    | _ => some .nichtGeregelt

/-! ## Säumiger Ersteher im Internet (§ 281b) -/

/-- Ein Ausgang der Säumnis als Wertung: säumig `ja`, offen `offen`, sonst `nein`. -/
def saeumnis281b : Ausgang → Wertung
  | .besteht => .ja
  | .offen => .offen
  | _ => .nein

/-- **§ 281b Satz 1:** Ist der Gegenstand neuerlich auszubieten? Bei der Versteigerung im Internet, wenn der Ersteher mit der Abholung (`abholung281a`) oder der Bezahlung (`zahlung281a`) säumig ist: `besteht`; offen `offen`; sonst sagt Satz 1 nichts. An anderen Orten gilt § 278 Abs 3 (‚nicht geregelt‘ nach § 281b).
    * @key p281b/t1/satz1 -/
def neuausbieten281b (o : Ort274) (abholung zahlung : Ausgang) : Ausgang :=
  match o with
  | .internet _ => folgeWenn (Wertung.oder (saeumnis281b abholung) (saeumnis281b zahlung))
  | _ => .nichtGeregelt

/-- **§ 281b Satz 2 mit § 278 Abs 3 Satz 2:** Wird der Bieter bei der neuerlichen Versteigerung im Internet zugelassen? Wie `Abbruch277b.zulassung278`: der säumige Ersteher nicht; den Ausfall rechnet `Abbruch277b.ausfall278`. An anderen Orten gilt § 278 Abs 3 unmittelbar (‚nicht geregelt‘ nach § 281b).
    * @key p281b/t1/satz2 -/
def zulassung281b (o : Ort274) (saeumigerErsteher : Bool) : Ausgang :=
  match o with
  | .internet _ => Abbruch277b.zulassung278 saeumigerErsteher
  | _ => .nichtGeregelt

/-- **§ 281b Satz 2 mit § 278 Abs 3 Satz 3 und § 206 Abs 2:** Kann der Antragsteller die Exekution zur Hereinbringung des Ausfalls (Cent) gegen den säumigen Ersteher im Internet beantragen? Wie `Abbruch277b.hereinbringung278`; an anderen Orten ‚nicht geregelt‘ nach § 281b.
    * @key p281b/t1/satz2 -/
def hereinbringung281b (o : Ort274) (rechtskraeftig : Bool) (ausfall erlegt : Nat) (p : Antragsteller202) : Ausgang :=
  match o with
  | .internet _ => Abbruch277b.hereinbringung278 rechtskraeftig ausfall erlegt p
  | _ => .nichtGeregelt

/-! ## Abstehen und Einstellung des Verkaufsverfahrens (§ 282) -/

/-- **§ 282 Abs 1 mit § 148 Z 2 erster Halbsatz:** Ist das Verkaufsverfahren wegen des Abstehens einzustellen? ‚§ 148 Z 2 und 3 sinngemäß‘: wie `Einstellung148.einstellung148z2` (beide Sichten), mit dem Beginn der Versteigerung (Tatsache); ‚Bei der Versteigerung im Internet kommt es nicht auf den Beginn der Versteigerung, sondern auf die Abgabe von Geboten an‘ (Tatsache, ob ein Gebot abgegeben wurde).
    * @key p282/abs1/satz1
    * @key p282/abs1/satz2 -/
def einstellung282 (o : Ort274) (a : Abstehen148) (begonnen gebotAbgegeben : Bool) : Ausgang :=
  match o with
  | .internet _ => Einstellung148.einstellung148z2 a gebotAbgegeben
  | _ => Einstellung148.einstellung148z2 a begonnen

/-- **§ 282 Abs 1 mit § 148 Z 3:** Ist das Verkaufsverfahren einzustellen, weil der Verpflichtete die volle Befriedigung anbietet? Wie `Einstellung148.befriedigung148`; ‚vor Beginn der Versteigerung‘ heißt im Internet: bevor ein Gebot abgegeben wurde (Abs 1 Satz 2). Nach einem Freihandverkauf hat die Versteigerung begonnen (OGH RS0003742: auch nicht analog).
    * @key p282/abs1/satz1
    * @key p282/abs1/satz2 -/
def befriedigung282 (o : Ort274) (forderungen : List Nat) (kostenBestimmt sicherstellung erlegt : Nat)
    (angebotenAllen begonnen gebotAbgegeben antrag : Bool) : Option Ausgang :=
  let vorBeginn := match o with
    | .internet _ => !gebotAbgegeben
    | _ => !begonnen
  Einstellung148.befriedigung148 forderungen kostenBestimmt sicherstellung erlegt angebotenAllen vorBeginn antrag

/-- **§ 282 Abs 1 mit § 148 Z 2 zweiter Halbsatz (je Sicht):** Ist der neue Verkauf wegen der Sperre ausgeschlossen? ‚sinngemäß‘ heißt nach dem **Wortlaut**: wie `Einstellung148.sperreNach148` (Wortlaut-Sicht, Tag des neuen Antrags), wobei an die Stelle der Liegenschaft die Gegenstände treten; beide `Einstellung148.Lesart148` (dieselben Gegenstände oder jede neue Versteigerung), zusammen über `beide5b`. Nach der **Rechtsprechung** sperrt die Frist nur die neuerliche Versteigerung derselben, bereits gepfändeten Gegenstände (OGH RS0002990, zu § 200 Z 3 in der früheren Fassung), mit dem Tag der Beschlussfassung (`Einstellung148.sperreNach148`, Rechtsprechung-Sicht), und gar nicht, wenn vor der Pfändung eingestellt wurde (OGH RS0003030, Tatsache). `none` wie dort.
    * @key p282/abs1/satz1 -/
def sperreNach282 (s : Sicht5b) (k : Fristkalender) (einstellungsantrag neuerAntrag beschluss : KalenderTag)
    (dieselbeForderung dieselbenGegenstaende vorPfaendungEingestellt : Bool) : Option Ausgang :=
  match s with
  | .wortlaut =>
    match Einstellung148.sperreNach148 .wortlaut .dieselbeLiegenschaft k einstellungsantrag neuerAntrag beschluss dieselbeForderung
        dieselbenGegenstaende,
      Einstellung148.sperreNach148 .wortlaut .jedeVersteigerung k einstellungsantrag neuerAntrag beschluss dieselbeForderung
        dieselbenGegenstaende with
    | some a, some b => some (beide5b a b)
    | _, _ => none
  | .rechtsprechung =>
    match Einstellung148.sperreNach148 .rechtsprechung .dieselbeLiegenschaft k einstellungsantrag neuerAntrag beschluss dieselbeForderung
        dieselbenGegenstaende with
    | none => none
    | some a => some (if vorPfaendungEingestellt then .nichtGeregelt else a)

/-- **§ 282 Abs 1 mit § 148 Z 2 zweiter Halbsatz (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`; `none` wie dort.
    * @key p282/abs1/satz1 -/
def sperre282 (k : Fristkalender) (einstellungsantrag neuerAntrag beschluss : KalenderTag)
    (dieselbeForderung dieselbenGegenstaende vorPfaendungEingestellt : Bool) : Option Ausgang :=
  match sperreNach282 .wortlaut k einstellungsantrag neuerAntrag beschluss dieselbeForderung dieselbenGegenstaende vorPfaendungEingestellt,
    sperreNach282 .rechtsprechung k einstellungsantrag neuerAntrag beschluss dieselbeForderung dieselbenGegenstaende vorPfaendungEingestellt
  with
  | some a, some b => some (beide5b a b)
  | _, _ => none

/-- **§ 282 Abs 2 mit § 150:** Ist der Gläubiger aus dem Verkaufserlös zu befriedigen? Wird das Verkaufsverfahren nach § 150 fortgesetzt (`Einstellung148.fortsetzung150`) und wirkt der Grund gegen diesen Gläubiger (Tatsache): ‚nach Maßgabe des ihnen allenfalls zustehenden Pfandrechtes‘: mit Pfandrecht (Tatsache) `besteht`, ohne Pfandrecht `ausgeschlossen`; ist die Fortsetzung offen, `offen`. Sonst sagt Abs 2 nichts. Die Rangfolge nach § 285 Abs 3 ist nicht abgebildet.
    * @key p282/abs2 -/
def befriedigung282abs2 (b : Betroffen150) (g : Grund150) (wirktGegenAlle : Wertung) (uebrige wirktGegenDiesen pfandrecht : Bool) :
    Ausgang :=
  if !wirktGegenDiesen then .nichtGeregelt
  else match Einstellung148.fortsetzung150 b g wirktGegenAlle uebrige with
    | .besteht => if pfandrecht then .besteht else .ausgeschlossen
    | .offen => .offen
    | _ => .nichtGeregelt

/-- **§ 282 Abs 3:** Ist die Person von der Einstellung des Verkaufsverfahrens zu verständigen? Ist es eingestellt (Tatsache): ‚nur der Verpflichtete und die betreibenden Gläubiger‘: diese `besteht`, jeder andere `ausgeschlossen`. Sonst sagt Abs 3 nichts.
    * @key p282/abs3 -/
def verstaendigung282 (eingestellt : Bool) (p : Partei253) : Ausgang :=
  if !eingestellt then .nichtGeregelt
  else match p with
    | .sonstiger => .ausgeschlossen
    | _ => .besteht

/-! ## Aufschiebung des Verkaufsverfahrens (§ 282a) -/

/-- **§ 282a Abs 1 mit § 158 (Verweisfunktion):** Ist das Verkaufsverfahren aufzuschieben? ‚wenn die Voraussetzungen des § 158 vorliegen‘: wie `Aufschiebung153.aufschiebung158` (Antrag des Verpflichteten, Naturkatastrophe und die Wertungen dort), wenn ein Verkaufsverfahren anhängig ist (Tatsache); sonst sagt Abs 1 nichts.
    * @key p282a/abs1 -/
def aufschiebung282a (verkaufsverfahren antragDesVerpflichteten : Bool) (k : Katastrophe158)
    (betroffen schwierigkeiten zurEinleitung existenzVernichtet schwereSchaedigung uneinbringlich : Wertung) : Ausgang :=
  if verkaufsverfahren then
    Aufschiebung153.aufschiebung158 antragDesVerpflichteten k betroffen schwierigkeiten zurEinleitung existenzVernichtet schwereSchaedigung
      uneinbringlich
  else .nichtGeregelt

/-- Welche Aufschiebung des Verkaufsverfahrens vorliegt (§ 282a). -/
inductive Art282a where
  /-- Eine Aufschiebung nach Abs 1 (§ 158). -/
  | abs1
  /-- Eine andere Aufschiebung (etwa nach § 42 oder § 45a). -/
  | andere
  deriving DecidableEq, Repr

/-- Welche Aufschiebung die Frist des § 256 Abs 2 nach § 282a Abs 2 verlängert (Lesart, keine Voreinstellung): ‚der Aufschiebung‘ kann die des Abs 1 oder jede meinen. -/
inductive Lesart282a where
  /-- Nur die Aufschiebung nach Abs 1. -/
  | nurAbs1
  /-- Jede Aufschiebung des Verkaufsverfahrens. -/
  | jedeAufschiebung
  deriving DecidableEq, Repr

/-- **§ 282a Abs 2 mit § 256 Abs 2 (Ende, je Lesart):** Wann enden die zwei Jahre des § 256 Abs 2? Zwei Jahre ab der Pfändung, verlängert ‚um die Dauer der Aufschiebung‘, gerechnet über die Wortlaut-Sicht von `Pfaendung253.endeNach256Mit` (Lesart, Sicherungspfandrecht, Vollstreckbarkeit und Hemmung liest diese Sicht nicht): die Tage vom Beginn bis zum Ende der Aufschiebung (Tage vor der Pfändung zählen nicht, Annahme), für die Aufschiebung nach `Lesart282a`; ob sich das Ende an einem freien Tag verschiebt, sagt der Text nicht (Rahmen `Bewilligung7.rahmen7`). Unmöglich (`none`): Ende der Aufschiebung vor ihrem Beginn.
    * @key p282a/abs2 -/
def fristEndeNach282a (l : Lesart282a) (k : Fristkalender) (pfaendung : KalenderTag) (a : Art282a) (beginn ende : KalenderTag) :
    Option Ende :=
  if ende.val.toTag < beginn.val.toTag then none
  else
    let dauer := if a = .abs1 || l = .jedeAufschiebung then ende.val.toTag - max beginn.val.toTag pfaendung.val.toTag else 0
    Pfaendung253.endeNach256Mit .wortlaut .hemmt k false pfaendung none 0 0 dauer

/-- **§ 282a Abs 2 (je Lesart):** Sind die zwei Jahre des § 256 Abs 2 am Tag abgelaufen? Nach dem Ende (`fristEndeNach282a`) `besteht`, im Rahmen `offen`, sonst ‚nicht geregelt‘. Ob das Pfandrecht dann erlischt, hängt nach § 256 Abs 2 noch davon ab, ob das Verkaufsverfahren gehörig fortgesetzt wurde (`Pfaendung253`). Unmöglich (`none`): wie dort, oder ein Tag vor der Pfändung.
    * @key p282a/abs2 -/
def abgelaufenNach282a (l : Lesart282a) (k : Fristkalender) (pfaendung : KalenderTag) (a : Art282a) (beginn ende tag : KalenderTag) :
    Option Ausgang :=
  if tag.val.toTag < pfaendung.val.toTag then none
  else (fristEndeNach282a l k pfaendung a beginn ende).map fun e => folgeWenn (Bewilligung7.fristAbgelaufen7 e tag.val.toTag)

/-- **§ 282a Abs 2 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`; `none` wie dort.
    * @key p282a/abs2 -/
def abgelaufen282a (k : Fristkalender) (pfaendung : KalenderTag) (a : Art282a) (beginn ende tag : KalenderTag) : Option Ausgang :=
  match abgelaufenNach282a .nurAbs1 k pfaendung a beginn ende tag, abgelaufenNach282a .jedeAufschiebung k pfaendung a beginn ende tag with
  | some x, some y => some (beide5b x y)
  | _, _ => none

/-! ## Sätze -/

/-- **§ 280 Abs 1 Satz 1 (Feiertag):** Versteigerungstermin Sonntag, 8. November 2026, Gegenstand ohne großen Wert (nicht nach § 274 Abs 2) in der Auktionshalle unverkauft: der Monat endet am 8. Dezember (Feiertag); am Termin und am 8. 12. darf verkauft werden, am 9. 12. `offen`, ab 10. 12. sagt Satz 1 nichts. Bei großem Wert sechs Monate: nach einem Termin am 8. Juni 2026 enden sie ebenfalls am 8. Dezember (am 9. 12. `offen`); ist der Wert offen, gelten beide Fristen. Zugeschlagen oder am Ort der Gegenstände: nichts; Tag vor dem Termin: unmöglich. -/
theorem freihand280_feiertag :
    freihand280 kalender2026 .auktionshalle .unverkauft .anderer .nein (kt 2026 11 8) (kt 2026 11 8) = some .besteht ∧
    freihand280 kalender2026 .auktionshalle .unverkauft .anderer .nein (kt 2026 11 8) (kt 2026 12 8) = some .besteht ∧
    freihand280 kalender2026 .auktionshalle .unverkauft .anderer .nein (kt 2026 11 8) (kt 2026 12 9) = some .offen ∧
    freihand280 kalender2026 .versteigerungshaus .unverkauft .anderer .nein (kt 2026 11 8) (kt 2026 12 10) = some .nichtGeregelt ∧
    freihand280 kalender2026 .versteigerungshaus .unverkauft .anderer .ja (kt 2026 11 8) (kt 2026 12 10) = some .besteht ∧
    freihand280 kalender2026 .auktionshalle .unverkauft .anderer .offen (kt 2026 11 8) (kt 2026 12 10) = some .offen ∧
    freihand280 kalender2026 .auktionshalle .unverkauft .anderer .offen (kt 2026 11 8) (kt 2026 12 8) = some .besteht ∧
    freihand280 kalender2026 .auktionshalle .unverkauft .anderer .ja (kt 2026 6 8) (kt 2026 12 8) = some .besteht ∧
    freihand280 kalender2026 .auktionshalle .unverkauft .anderer .ja (kt 2026 6 8) (kt 2026 12 9) = some .offen ∧
    freihand280 kalender2026 .auktionshalle .unverkauft .anderer .ja (kt 2026 6 8) (kt 2026 12 10) = some .nichtGeregelt ∧
    freihand280 kalender2026 .auktionshalle .unverkauft .anderer .offen (kt 2026 6 8) (kt 2026 12 8) = some .offen ∧
    freihand280 kalender2026 .auktionshalle .unverkauft .anderer .offen (kt 2026 6 8) (kt 2026 12 10) = some .nichtGeregelt ∧
    freihand280 kalender2026 .auktionshalle (.zugeschlagen 5000) .anderer .nein (kt 2026 11 8) (kt 2026 11 9) = some .nichtGeregelt ∧
    freihand280 kalender2026 .ortDerGegenstaende .unverkauft .anderer .nein (kt 2026 11 8) (kt 2026 11 9) = some .nichtGeregelt ∧
    freihand280 kalender2026 .auktionshalle .unverkauft .anderer .nein (kt 2026 11 8) (kt 2026 11 7) = none := by decide

/-- **§ 280 Abs 1 Satz 1 (Lesarten):** Ein technisches Gerät ohne großen Wert ist nur in der Lesart der Z 1 und 2 ein Gegenstand nach § 274 Abs 2: am 10. 12. nach einem Termin am 8. 11. nur dort noch zu verkaufen (zusammen `offen`). -/
theorem freihand280_lesarten :
    freihandNach280 .nurZ2 kalender2026 .auktionshalle .unverkauft .technischesGeraet .nein (kt 2026 11 8) (kt 2026 12 10) =
      some .nichtGeregelt ∧
    freihandNach280 .z1UndZ2 kalender2026 .auktionshalle .unverkauft .technischesGeraet .nein (kt 2026 11 8) (kt 2026 12 10) =
      some .besteht ∧
    freihand280 kalender2026 .auktionshalle .unverkauft .technischesGeraet .nein (kt 2026 11 8) (kt 2026 12 10) = some .offen := by
  decide

/-- **§ 280 Abs 1 Satz 1:** Für alle Ergebnisse, Gegenstände, Wertungen und Tage: am Ort der Gegenstände, an einem anderen Ort und im Internet gibt § 280 Abs 1 keine Befugnis zum Freihandverkauf. -/
theorem freihand280_nur_halle_haus (k : Fristkalender) (e : Ergebnis278) (g : Gegenstand259) (w : Wertung) (t1 t2 : KalenderTag)
    (p : Versteigerungsort274.Plattform274) :
    freihand280 k .ortDerGegenstaende e g w t1 t2 ≠ some .besteht ∧ freihand280 k .anderer e g w t1 t2 ≠ some .besteht ∧
    freihand280 k (.internet p) e g w t1 t2 ≠ some .besteht := by
  have h : ∀ (l : Lesart275) (o : Ort274), (o = .ortDerGegenstaende ∨ o = .anderer ∨ o = .internet p) →
      freihandNach280 l k o e g w t1 t2 = (if t2.val.toTag < t1.val.toTag then none else some .nichtGeregelt) := by
    intro l o ho
    rcases ho with rfl | rfl | rfl <;> simp [freihandNach280]
  refine ⟨?_, ?_, ?_⟩ <;> simp only [freihand280] <;> rw [h _ _ (by simp), h _ _ (by simp)] <;>
    by_cases hc : t2.val.toTag < t1.val.toTag <;> simp [hc, beide5b]

/-- **§ 280 Abs 1 (Beispiele):** Ohne Verständigung der Parteien; das geringste Gebot gilt: Schätzwert 100 Euro, 50 Euro genügen, 49,99 Euro nicht; nicht geschätzt `offen`; am Ort der Gegenstände sagt Satz 2 nichts; Preis null unmöglich. -/
theorem preis280_beispiele :
    verstaendigung280 .auktionshalle .verpflichteter = .ausgeschlossen ∧
    verstaendigung280 .versteigerungshaus .glaeubiger = .ausgeschlossen ∧
    verstaendigung280 .auktionshalle .sonstiger = .nichtGeregelt ∧
    verstaendigung280 .ortDerGegenstaende .verpflichteter = .nichtGeregelt ∧
    preis280 .auktionshalle .sonstige (some 10000) 5000 = some .nichtGeregelt ∧
    preis280 .auktionshalle .sonstige (some 10000) 4999 = some .ausgeschlossen ∧
    preis280 .versteigerungshaus .sonstige none 4999 = some .offen ∧
    preis280 .ortDerGegenstaende .sonstige (some 10000) 4999 = some .nichtGeregelt ∧
    preis280 .auktionshalle .sonstige (some 10000) 0 = none := by decide

/-- **OGH RS0003706 und RS0003769 zu § 280 (Sichten), Spannungen:** Ein Käufer: nach der Rechtsprechung an ihn, nach dem Wortlaut nichts (zusammen `offen`). Mehrere gleichzeitig mit 60 und 80 Euro: an den zweiten, nicht an den ersten; gleich hoch: `offen`. Aufhebung ohne krassen Verstoß nach der Rechtsprechung ausgeschlossen, mit ihm nicht; nach dem Wortlaut nichts. Keine Käufer: unmöglich. -/
theorem kaeufer280_sichten :
    kaeuferNach280 .rechtsprechung [6000] 0 = some .besteht ∧ kaeuferNach280 .wortlaut [6000] 0 = some .nichtGeregelt ∧
    kaeuferNach280 .rechtsprechung [6000, 8000] 1 = some .besteht ∧
    kaeuferNach280 .rechtsprechung [6000, 8000] 0 = some .ausgeschlossen ∧
    kaeuferNach280 .rechtsprechung [8000, 8000] 0 = some .offen ∧
    kaeuferNach280 .rechtsprechung [] 0 = none ∧ kaeuferNach280 .rechtsprechung [6000] 1 = none ∧
    kaeuferNach280 .wortlaut [0] 0 = none ∧
    beide5b (aufhebungNach280 .wortlaut .nein) (aufhebungNach280 .rechtsprechung .nein) = .offen ∧
    aufhebungNach280 .rechtsprechung .nein = .ausgeschlossen ∧ aufhebungNach280 .rechtsprechung .ja = .nichtGeregelt ∧
    aufhebungNach280 .wortlaut .ja = .nichtGeregelt := by decide

/-- **§ 280 Abs 2 und 3 (Beispiele):** Nach dem ersten erfolglosen Versuch ein weiterer Termin auf Antrag, ohne Antrag sagt Abs 2 nichts; nach dem zweiten von Amts wegen; nach dem dritten ohne Antrag je Lesart (nur der zweite Versuch: nichts; jeder weitere: von Amts wegen), zusammen `offen`; auf Antrag nach jedem Versuch; verkauft: nichts; null Versuche: unmöglich. Meldet sich im Termin ein Interessent, ist neuerlich auszubieten; im Internet nicht. -/
theorem weitererTermin280_beispiele :
    weitererTermin280 .unverkauft 1 true = some .besteht ∧ weitererTermin280 .unverkauft 1 false = some .nichtGeregelt ∧
    weitererTermin280 .unverkauft 2 false = some .besteht ∧ weitererTermin280 .unverkauft 3 true = some .besteht ∧
    weitererTerminNach280 .nurZweiter .unverkauft 3 false = some .nichtGeregelt ∧
    weitererTerminNach280 .jederWeitere .unverkauft 3 false = some .besteht ∧
    weitererTerminNach280 .jederWeitere .unverkauft 1 false = some .nichtGeregelt ∧
    weitererTermin280 .unverkauft 3 false = some .offen ∧ weitererTermin280 .unverkauft 4 false = some .offen ∧
    weitererTermin280 (.zugeschlagen 5000) 1 true = some .nichtGeregelt ∧ weitererTermin280 .unverkauft 0 true = none ∧
    neuausbieten280 .auktionshalle .unverkauft true .ja = .besteht ∧
    neuausbieten280 .ortDerGegenstaende .unverkauft true .offen = .offen ∧
    neuausbieten280 .ortDerGegenstaende .unverkauft false .ja = .nichtGeregelt ∧
    neuausbieten280 .ortDerGegenstaende (.zugeschlagen 5000) true .ja = .nichtGeregelt ∧
    neuausbieten280 (.internet .justizAuktion) .unverkauft true .ja = .nichtGeregelt := by decide

/-- **§ 281 Abs 1 und 2 (Feiertag):** Aufforderung zugestellt am Dienstag, 24. November 2026: die 14 Tage fallen auf den 8. Dezember (Feiertag) und enden am 9.; am 8. und 9. 12. nicht versäumt, ab 10. 12. versäumt. Abgeholt und gezahlt: nichts; abgeholt, aber Kosten nicht gezahlt: versäumt. Tag vor der Zustellung: unmöglich. Die Aufforderung bei allen drei Anlässen, der Hinweis nur nach erfolglosem Verkauf oder Versuch, nicht bei Einstellung. -/
theorem versaeumt281_feiertag :
    versaeumt281 kalender2026 (kt 2026 11 24) (kt 2026 12 8) false false = some .nichtGeregelt ∧
    versaeumt281 kalender2026 (kt 2026 11 24) (kt 2026 12 9) false false = some .nichtGeregelt ∧
    versaeumt281 kalender2026 (kt 2026 11 24) (kt 2026 12 10) false false = some .besteht ∧
    versaeumt281 kalender2026 (kt 2026 11 24) (kt 2026 12 10) true true = some .nichtGeregelt ∧
    versaeumt281 kalender2026 (kt 2026 11 24) (kt 2026 12 10) true false = some .besteht ∧
    versaeumt281 kalender2026 (kt 2026 11 24) (kt 2026 11 24) false false = some .nichtGeregelt ∧
    versaeumt281 kalender2026 (kt 2026 11 24) (kt 2026 11 23) false false = none ∧
    aufforderung281 .nichtVerkauft = .besteht ∧ aufforderung281 .nichtVersteigert = .besteht ∧
    aufforderung281 .eingestellt = .besteht ∧ aufforderung281 .anderer = .nichtGeregelt ∧
    hinweis281 .nichtVerkauft = .besteht ∧ hinweis281 .nichtVersteigert = .besteht ∧
    hinweis281 .eingestellt = .nichtGeregelt ∧ hinweis281 .anderer = .nichtGeregelt := by decide

/-- **§ 281 Abs 1 Satz 2 und Abs 2 Satz 1 (Beispiele):** Kosten 30 Euro gezahlt: auszufolgen; 29,99 Euro: Satz 2 sagt nichts; mehr gezahlt: unmöglich; am Ort der Gegenstände nichts. Nach versäumter Abholung darf der Gegenstand auch um 10 Euro bei einem geringsten Gebot von 50 Euro verkauft werden; ist die Versäumnis offen, `offen`; sonst nicht. -/
theorem preis281_beispiele :
    ausfolgung281 .auktionshalle 3000 3000 = some .besteht ∧ ausfolgung281 .versteigerungshaus 3000 2999 = some .nichtGeregelt ∧
    ausfolgung281 .auktionshalle 3000 3001 = none ∧ ausfolgung281 .ortDerGegenstaende 3000 3000 = some .nichtGeregelt ∧
    preis281 .auktionshalle .sonstige (some 10000) 1000 .besteht = some .besteht ∧
    preis281 .auktionshalle .sonstige (some 10000) 1000 .offen = some .offen ∧
    preis281 .auktionshalle .sonstige (some 10000) 1000 .nichtGeregelt = some .ausgeschlossen ∧
    preis281 .versteigerungshaus .sonstige (some 10000) 6000 .offen = some .offen ∧
    preis281 .ortDerGegenstaende .sonstige (some 10000) 1000 .besteht = some .nichtGeregelt ∧
    preis281 .auktionshalle .sonstige (some 10000) 0 .besteht = none := by decide

/-- **§ 281 Abs 2 Satz 1 mit § 280 Abs 1 Satz 2:** Für alle Sachen, Schätzwerte und Preise über null: nach versäumter Abholung darf in der Auktionshalle verkauft werden, auch wo das geringste Gebot den Preis nach § 280 ausschließt. -/
theorem preis281_unter_geringstem (s : Sache85) (w : Option Nat) (preis : Nat) (h : preis ≠ 0) :
    preis281 .auktionshalle s w preis .besteht = some .besteht := by
  unfold preis281 preis280
  simp only [h]
  cases erreicht85 s w preis <;> simp

/-- **§ 281 Abs 3 (Lesarten):** Zustellung am 24. November 2026. Ab der Aufforderung enden die vier Wochen am 22. Dezember, ab dem Ende der Abholfrist am 5. Jänner 2027. Am 22. 12. nichts; am 23. 12. nur in der ersten Lesart (zusammen `offen`); am 6. 1. 2027 in beiden. Verkauft oder am Tag der Zustellung: nichts; Tag vor der Zustellung: unmöglich. -/
theorem verwahrung281_lesarten :
    verwahrung281 kalender2026 (kt 2026 11 24) (kt 2026 12 22) false = some .nichtGeregelt ∧
    verwahrungNach281 .abAufforderung kalender2026 (kt 2026 11 24) (kt 2026 12 23) false = some .besteht ∧
    verwahrungNach281 .abFristende kalender2026 (kt 2026 11 24) (kt 2026 12 23) false = some .nichtGeregelt ∧
    verwahrung281 kalender2026 (kt 2026 11 24) (kt 2026 12 23) false = some .offen ∧
    verwahrung281 kalender2026 (kt 2026 11 24) (kt 2026 12 23) true = some .nichtGeregelt ∧
    verwahrung281 kalender2026 (kt 2026 11 24) (kt 2026 11 24) false = some .nichtGeregelt ∧
    verwahrungNach281 .abFristende kalender2026 (kt 2026 11 24) (kt 2027 1 5) false = some .nichtGeregelt ∧
    verwahrung281 kalender2026 (kt 2026 11 24) (kt 2027 1 6) false = some .besteht ∧
    verwahrung281 kalender2026 (kt 2026 11 24) (kt 2026 11 23) false = none := by decide

/-- **§ 281a Abs 1 (Feiertag und Lesarten):** Verständigung vom Zuschlag am Dienstag, 24. November 2026, Versandkosten am selben Tag bekannt gegeben: die 14 Tage fallen auf den 8. Dezember (Feiertag) und enden am 9.; am 8. und 9. 12. nicht säumig, ab 10. 12. säumig. Versandkosten erst am 26. 11. bekannt gegeben: am 10. 12. nur ab der Verständigung säumig (zusammen `offen`). Bezahlt, keine Versendung oder in der Auktionshalle: nichts. Am Tag der Verständigung: nicht säumig; Bekanntgabe vor der Verständigung: unmöglich. -/
theorem zahlung281a_feiertag :
    zahlung281a kalender2026 (.internet .justizAuktion) true (kt 2026 11 24) (kt 2026 11 24) (kt 2026 12 8) false = some .nichtGeregelt ∧
    zahlung281a kalender2026 (.internet .justizAuktion) true (kt 2026 11 24) (kt 2026 11 24) (kt 2026 12 9) false = some .nichtGeregelt ∧
    zahlung281a kalender2026 (.internet .justizAuktion) true (kt 2026 11 24) (kt 2026 11 24) (kt 2026 12 10) false = some .besteht ∧
    zahlungNach281a .abBekanntgabe kalender2026 (.internet .andere) true (kt 2026 11 24) (kt 2026 11 26) (kt 2026 12 10) false =
      some .nichtGeregelt ∧
    zahlung281a kalender2026 (.internet .andere) true (kt 2026 11 24) (kt 2026 11 26) (kt 2026 12 10) false = some .offen ∧
    zahlung281a kalender2026 (.internet .andere) true (kt 2026 11 24) (kt 2026 11 24) (kt 2026 12 10) true = some .nichtGeregelt ∧
    zahlung281a kalender2026 (.internet .andere) false (kt 2026 11 24) (kt 2026 11 24) (kt 2026 12 10) false = some .nichtGeregelt ∧
    zahlung281a kalender2026 .auktionshalle true (kt 2026 11 24) (kt 2026 11 24) (kt 2026 12 10) false = some .nichtGeregelt ∧
    zahlung281a kalender2026 (.internet .andere) true (kt 2026 11 24) (kt 2026 11 23) (kt 2026 12 10) false = none ∧
    zahlung281a kalender2026 (.internet .andere) true (kt 2026 11 24) (kt 2026 11 24) (kt 2026 11 24) false = some .nichtGeregelt ∧
    versandkosten281a (.internet .andere) true = .besteht ∧ versandkosten281a (.internet .andere) false = .nichtGeregelt ∧
    versandkosten281a .auktionshalle true = .nichtGeregelt := by decide

/-- **§ 281a Abs 1 Satz 3 und Abs 2 (Beispiele):** Meistbot 100 Euro, Versand 10 Euro: 110 Euro eingegangen, zu versenden; 109,99 Euro: Satz 3 sagt nichts; ausgeschlossen oder Selbstabholung: nichts; mehr eingegangen oder Meistbot null: unmöglich. Ausschluss bei einem großen Gegenstand mit erheblichem Aufwand: darf; bei einem kleinen nicht nach Abs 2; ein großer Bild- oder Tonträger von großem Wert nur in einer Lesart des § 259 Abs 1a (`offen`). Bekanntgabe an die Parteien. -/
theorem versendung281a_beispiele :
    versendung281a (.internet .andere) false false 10000 1000 11000 = some .besteht ∧
    versendung281a (.internet .andere) false false 10000 1000 10999 = some .nichtGeregelt ∧
    versendung281a (.internet .andere) true false 10000 1000 11000 = some .nichtGeregelt ∧
    versendung281a (.internet .andere) false true 10000 1000 11000 = some .nichtGeregelt ∧
    versendung281a .auktionshalle false false 10000 1000 11000 = some .nichtGeregelt ∧
    versendung281a (.internet .andere) false false 10000 1000 11001 = none ∧
    versendung281a (.internet .andere) false false 0 1000 0 = none ∧
    ausschluss281a (.internet .justizAuktion) .anderer .nein .ja = .besteht ∧
    ausschluss281a (.internet .justizAuktion) .anderer .ja .ja = .nichtGeregelt ∧
    ausschluss281a (.internet .justizAuktion) .anderer .nein .nein = .nichtGeregelt ∧
    ausschluss281a (.internet .justizAuktion) (.bildTontraeger .ja) .nein .ja = .offen ∧
    ausschluss281a (.internet .justizAuktion) .anderer .offen .ja = .offen ∧
    ausschluss281a .auktionshalle .anderer .nein .ja = .nichtGeregelt ∧
    bekanntgabe281a (.internet .andere) true .verpflichteter = .besteht ∧
    bekanntgabe281a (.internet .andere) true .sonstiger = .nichtGeregelt ∧
    bekanntgabe281a (.internet .andere) false .glaeubiger = .nichtGeregelt ∧
    bekanntgabe281a .auktionshalle true .glaeubiger = .nichtGeregelt := by decide

/-- **§ 281a Abs 3 und § 281b (Feiertag):** Selbstabholung, Verständigung am 24. November 2026: am 8. und 9. 12. nicht säumig, ab 10. 12. säumig, dann ist neuerlich auszubieten; der säumige Ersteher wird nicht zugelassen, für einen Ausfall von 20 Euro ist nach Rechtskraft Exekution zu führen. Am Tag der Verständigung nicht säumig. Bei Versendung ohne Ausschluss sagt Abs 3 nichts; in der Auktionshalle gilt § 278 Abs 3. -/
theorem abholung281a_feiertag :
    abholung281a kalender2026 (.internet .andere) false true (kt 2026 11 24) (kt 2026 12 8) false = some .nichtGeregelt ∧
    abholung281a kalender2026 (.internet .andere) true false (kt 2026 11 24) (kt 2026 12 9) false = some .nichtGeregelt ∧
    abholung281a kalender2026 (.internet .andere) false true (kt 2026 11 24) (kt 2026 12 10) false = some .besteht ∧
    abholung281a kalender2026 (.internet .andere) false true (kt 2026 11 24) (kt 2026 12 10) true = some .nichtGeregelt ∧
    abholung281a kalender2026 (.internet .andere) false false (kt 2026 11 24) (kt 2026 12 10) false = some .nichtGeregelt ∧
    abholung281a kalender2026 .auktionshalle false true (kt 2026 11 24) (kt 2026 12 10) false = some .nichtGeregelt ∧
    abholung281a kalender2026 (.internet .andere) false true (kt 2026 11 24) (kt 2026 11 23) false = none ∧
    abholung281a kalender2026 (.internet .andere) false true (kt 2026 11 24) (kt 2026 11 24) false = some .nichtGeregelt ∧
    neuausbieten281b (.internet .andere) .besteht .nichtGeregelt = .besteht ∧
    neuausbieten281b (.internet .andere) .nichtGeregelt .offen = .offen ∧
    neuausbieten281b (.internet .andere) .nichtGeregelt .nichtGeregelt = .nichtGeregelt ∧
    neuausbieten281b .auktionshalle .besteht .besteht = .nichtGeregelt ∧
    zulassung281b (.internet .andere) true = .ausgeschlossen ∧ zulassung281b .auktionshalle true = .nichtGeregelt ∧
    Abbruch277b.ausfall278 10000 8000 = some 2000 ∧
    hereinbringung281b (.internet .andere) true 2000 0 .betreibenderGlaeubiger = .besteht ∧
    hereinbringung281b .auktionshalle true 2000 0 .betreibenderGlaeubiger = .nichtGeregelt := by decide

/-- **§§ 281 und 281a, Fristende am Werktag und am Karfreitag:** Beginn am 1. 12. 2026: die 14 Tage enden am Dienstag, 15. 12., ab 16. 12. versäumt oder säumig. Beginn am 20. 3. 2026: rechnerisches Ende am Karfreitag, 3. 4.; am 7. 4. `offen`, ab 8. 4. versäumt oder säumig. -/
theorem fristen281_werktag_karfreitag :
    (∀ f ∈ [fun b t => versaeumt281 kalender2026 b t false false,
        fun b t => zahlung281a kalender2026 (.internet .andere) true b b t false,
        fun b t => abholung281a kalender2026 (.internet .andere) false true b t false],
      f (kt 2026 12 1) (kt 2026 12 15) = some .nichtGeregelt ∧ f (kt 2026 12 1) (kt 2026 12 16) = some .besteht ∧
      f (kt 2026 3 20) (kt 2026 4 3) = some .nichtGeregelt ∧ f (kt 2026 3 20) (kt 2026 4 7) = some .offen ∧
      f (kt 2026 3 20) (kt 2026 4 8) = some .besteht) := by decide

/-- **§ 281b Satz 1 mit § 281a:** Für alle Plattformen: ist der Ersteher mit der Abholung säumig, ist im Internet neuerlich auszubieten, wie immer es um die Bezahlung steht. -/
theorem neuausbieten281b_abholung (p : Versteigerungsort274.Plattform274) (z : Ausgang) :
    neuausbieten281b (.internet p) .besteht z = .besteht := by
  cases z <;> rfl

/-- **§ 282 Abs 1 Satz 2:** Für alle Erklärungen und Stände der Versteigerung: im Internet entscheidet die Abgabe von Geboten, nicht der Beginn. -/
theorem einstellung282_internet (p : Versteigerungsort274.Plattform274) (a : Abstehen148) (begonnen gebot : Bool) :
    einstellung282 (.internet p) a begonnen gebot = Einstellung148.einstellung148z2 a gebot ∧
    einstellung282 .auktionshalle a begonnen gebot = Einstellung148.einstellung148z2 a begonnen := by
  constructor <;> rfl

/-- **§ 282 Abs 1 (Beispiele):** Abstehen im Internet, Versteigerung begonnen, aber kein Gebot: einzustellen; nach einem Gebot sagt § 282 nichts; in der Auktionshalle entscheidet der Beginn. Volle Befriedigung von 500 Euro samt Kosten 50 Euro erlegt, im Internet vor dem ersten Gebot: einzustellen; nach einem Freihandverkauf (begonnen) nicht nach Z 3. -/
theorem einstellung282_beispiele :
    einstellung282 (.internet .justizAuktion) (.erklaerung .abgestanden) true false = .besteht ∧
    einstellung282 (.internet .justizAuktion) (.erklaerung .abgestanden) false true = .nichtGeregelt ∧
    einstellung282 .auktionshalle (.erklaerung .abgestanden) true false = .nichtGeregelt ∧
    befriedigung282 (.internet .andere) [50000] 5000 0 55000 true true false true = some .besteht ∧
    befriedigung282 (.internet .andere) [50000] 5000 0 55000 true false true true = some .nichtGeregelt ∧
    befriedigung282 .auktionshalle [50000] 5000 0 55000 true true false true = some .nichtGeregelt ∧
    befriedigung282 .auktionshalle [50000] 5000 0 55000 true false false true = some .besteht ∧
    befriedigung282 .auktionshalle [] 5000 0 55000 true false false true = none := by decide

/-- **§ 282 Abs 1 mit § 148 Z 2 (Sperre, Sichten und Feiertag):** Antrag auf Einstellung am 8. Juni 2026: das halbe Jahr endet am 8. Dezember (Feiertag) und rückt nicht. Neuer Antrag auf dieselben Gegenstände am 1. 12.: gesperrt. Neuer Antrag am 8. 12., Beschluss am 9. 12.: nach der Rechtsprechung (Beschluss) frei, nach dem Wortlaut (Antrag) gesperrt, zusammen `offen`. Neuer Antrag am 9. 12.: nach beiden frei. Andere Gegenstände: nach der Rechtsprechung frei, nach dem Wortlaut je Lesart (`offen`). Vor der Pfändung eingestellt: nach der Rechtsprechung frei. -/
theorem sperre282_sichten :
    sperre282 kalender2026 (kt 2026 6 8) (kt 2026 12 1) (kt 2026 12 1) true true false = some .ausgeschlossen ∧
    sperreNach282 .rechtsprechung kalender2026 (kt 2026 6 8) (kt 2026 12 8) (kt 2026 12 9) true true false = some .nichtGeregelt ∧
    sperreNach282 .wortlaut kalender2026 (kt 2026 6 8) (kt 2026 12 8) (kt 2026 12 9) true true false = some .ausgeschlossen ∧
    sperre282 kalender2026 (kt 2026 6 8) (kt 2026 12 8) (kt 2026 12 9) true true false = some .offen ∧
    sperre282 kalender2026 (kt 2026 6 8) (kt 2026 12 9) (kt 2026 12 9) true true false = some .nichtGeregelt ∧
    sperreNach282 .rechtsprechung kalender2026 (kt 2026 6 8) (kt 2026 12 1) (kt 2026 12 1) true false false = some .nichtGeregelt ∧
    sperreNach282 .wortlaut kalender2026 (kt 2026 6 8) (kt 2026 12 1) (kt 2026 12 1) true false false = some .offen ∧
    sperre282 kalender2026 (kt 2026 6 8) (kt 2026 12 1) (kt 2026 12 1) true false false = some .offen ∧
    sperreNach282 .rechtsprechung kalender2026 (kt 2026 6 8) (kt 2026 12 1) (kt 2026 12 1) true true true = some .nichtGeregelt ∧
    sperreNach282 .wortlaut kalender2026 (kt 2026 6 8) (kt 2026 12 1) (kt 2026 12 1) true true true = some .ausgeschlossen ∧
    sperre282 kalender2026 (kt 2026 6 8) (kt 2026 12 1) (kt 2026 12 1) false true false = some .nichtGeregelt ∧
    sperre282 kalender2026 (kt 2026 6 8) (kt 2026 12 2) (kt 2026 12 1) true true false = none := by decide

/-- **§ 282 Abs 1 (OGH RS0002990):** Für alle Kalender, Tage und Umstände: nach der Rechtsprechung sperrt das halbe Jahr nie den Verkauf anderer Gegenstände. -/
theorem sperre282_andere_gegenstaende (k : Fristkalender) (e n b : KalenderTag) (forderung vorPfaendung : Bool) :
    sperreNach282 .rechtsprechung k e n b forderung false vorPfaendung ≠ some .ausgeschlossen := by
  cases h : Einstellung148.sperreNach148 .rechtsprechung .dieselbeLiegenschaft k e n b forderung false with
  | none => simp [sperreNach282, h]
  | some a =>
    have ha : a = .nichtGeregelt := by
      simp only [Einstellung148.sperreNach148] at h
      split at h <;> simp_all <;> split at h <;> simp_all <;> split at h <;> simp_all
    subst ha
    simp only [sperreNach282, h]
    split <;> simp

/-- **§ 282 Abs 2 und 3 (Beispiele):** Ein Gläubiger, gegen den die Einstellung aus § 39 Abs 1 Z 6 nicht wirkt, setzt fort: der Gläubiger, gegen den sie wirkt, wird mit Pfandrecht aus dem Erlös befriedigt, ohne Pfandrecht nicht; ohne übrige Gläubiger sagt Abs 2 nichts. Von der Einstellung sind nur der Verpflichtete und die betreibenden Gläubiger zu verständigen. -/
theorem befriedigung282abs2_beispiele :
    befriedigung282abs2 .glaeubiger (.p39 .z6) .nein true true true = .besteht ∧
    befriedigung282abs2 .glaeubiger (.p39 .z6) .nein true true false = .ausgeschlossen ∧
    befriedigung282abs2 .glaeubiger (.p39 .z6) .nein false true true = .nichtGeregelt ∧
    befriedigung282abs2 .glaeubiger (.p39 .z6) .nein true false true = .nichtGeregelt ∧
    befriedigung282abs2 .glaeubiger (.p39 .z6) .offen true true true = .offen ∧
    verstaendigung282 true .verpflichteter = .besteht ∧ verstaendigung282 true .glaeubiger = .besteht ∧
    verstaendigung282 true .sonstiger = .ausgeschlossen ∧ verstaendigung282 false .verpflichteter = .nichtGeregelt := by decide

/-- **§ 282a Abs 1 mit § 158 (Umfangssatz der Verweisfunktion):** Für alle Eingaben: im Verkaufsverfahren gilt § 158 Abs 1 Satz 1 unverändert; ohne Verkaufsverfahren sagt Abs 1 nichts. -/
theorem aufschiebung282a_umfang (antrag : Bool) (k : Katastrophe158) (w1 w2 w3 w4 w5 w6 : Wertung) :
    aufschiebung282a true antrag k w1 w2 w3 w4 w5 w6 = Aufschiebung153.aufschiebung158 antrag k w1 w2 w3 w4 w5 w6 ∧
    aufschiebung282a false antrag k w1 w2 w3 w4 w5 w6 = .nichtGeregelt := by
  constructor <;> rfl

/-- **§ 282a Abs 2 mit § 256 Abs 2 (Brückensatz):** Für alle Eingaben: die Frist endet wie in der Wortlaut-Sicht von `Pfaendung253.endeNach256Mit` mit der Dauer der Aufschiebung nach der Pfändung (für jede Aufschiebung in der Lesart ‚jede Aufschiebung‘); ohne Dauer (Beginn gleich Ende) wie `Pfaendung253.endeNach256`. -/
theorem fristEnde282a_wie_256 (k : Fristkalender) (pfaendung b e t : KalenderTag) (a : Art282a) (l : Lesart282a)
    (l256 : Pfaendung253.Lesart256) (sicherung : Bool) (v : Option KalenderTag) (h1 h2 : Nat) (hbe : b.val.toTag ≤ e.val.toTag) :
    fristEndeNach282a .jedeAufschiebung k pfaendung a b e =
      Pfaendung253.endeNach256Mit .wortlaut l256 k sicherung pfaendung v h1 h2 (e.val.toTag - max b.val.toTag pfaendung.val.toTag) ∧
    fristEndeNach282a l k pfaendung a t t = Pfaendung253.endeNach256 .wortlaut l256 k sicherung pfaendung v h1 h2 := by
  have h0 : t.val.toTag - max t.val.toTag pfaendung.val.toTag = 0 := by omega
  have hn : ¬ e.val.toTag < b.val.toTag := by omega
  constructor
  · simp [fristEndeNach282a, Pfaendung253.endeNach256Mit, hn]
  · simp [fristEndeNach282a, Pfaendung253.endeNach256, Pfaendung253.endeNach256Mit, h0]

/-- **§ 282a Abs 2 (Feiertag und Lesarten):** Pfändung am 8. Oktober 2024; Aufschiebung nach Abs 1 vom 1. März bis 1. Mai 2025 (61 Tage): die zwei Jahre enden statt am 8. Oktober 2026 am 8. Dezember 2026 (Feiertag); am 8. 12. nicht abgelaufen, am 9. 12. `offen`, ab 10. 12. abgelaufen. Eine andere Aufschiebung verlängert nur in der Lesart ‚jede Aufschiebung‘: am 10. 10. 2026 zusammen `offen`. Ende der Aufschiebung vor ihrem Beginn oder Tag vor der Pfändung: unmöglich; am Tag der Pfändung nicht abgelaufen. -/
theorem abgelaufen282a_feiertag :
    abgelaufen282a kalender2026 (kt 2024 10 8) .abs1 (kt 2025 3 1) (kt 2025 5 1) (kt 2026 12 8) = some .nichtGeregelt ∧
    abgelaufen282a kalender2026 (kt 2024 10 8) .abs1 (kt 2025 3 1) (kt 2025 5 1) (kt 2026 12 9) = some .offen ∧
    abgelaufen282a kalender2026 (kt 2024 10 8) .abs1 (kt 2025 3 1) (kt 2025 5 1) (kt 2026 12 10) = some .besteht ∧
    abgelaufenNach282a .nurAbs1 kalender2026 (kt 2024 10 8) .andere (kt 2025 3 1) (kt 2025 5 1) (kt 2026 10 10) = some .besteht ∧
    abgelaufenNach282a .jedeAufschiebung kalender2026 (kt 2024 10 8) .andere (kt 2025 3 1) (kt 2025 5 1) (kt 2026 10 10) =
      some .nichtGeregelt ∧
    abgelaufen282a kalender2026 (kt 2024 10 8) .andere (kt 2025 3 1) (kt 2025 5 1) (kt 2026 10 10) = some .offen ∧
    abgelaufen282a kalender2026 (kt 2024 10 8) .abs1 (kt 2025 5 1) (kt 2025 3 1) (kt 2026 12 10) = none ∧
    abgelaufen282a kalender2026 (kt 2024 10 8) .abs1 (kt 2025 3 1) (kt 2025 5 1) (kt 2024 10 7) = none ∧
    abgelaufen282a kalender2026 (kt 2024 10 8) .abs1 (kt 2025 3 1) (kt 2025 5 1) (kt 2024 10 8) = some .nichtGeregelt := by decide

/-- **§ 282a Abs 2:** Aufschiebung vor der Pfändung, 1. bis 31. August 2024, Pfändung am 8. Oktober 2024: verlängert nichts (Annahme); vom 1. Oktober bis 18. Oktober 2024 nur um die zehn Tage nach der Pfändung: Ende 18. Oktober 2026. -/
theorem abgelaufen282a_vor_pfaendung :
    abgelaufen282a kalender2026 (kt 2024 10 8) .abs1 (kt 2024 8 1) (kt 2024 8 31) (kt 2026 10 9) = some .besteht ∧
    abgelaufen282a kalender2026 (kt 2024 10 8) .abs1 (kt 2024 10 1) (kt 2024 10 18) (kt 2026 10 19) = some .offen ∧
    abgelaufen282a kalender2026 (kt 2024 10 8) .abs1 (kt 2024 10 1) (kt 2024 10 18) (kt 2026 10 17) = some .nichtGeregelt := by
  decide

end AustrianLawLean.EO.Verwertungsversuch280
