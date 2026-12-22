import AustrianLawLean.EO.Durchfuehrung276
import AustrianLawLean.EO.Verkaufsverwahrung274f
import AustrianLawLean.EO.Versteigerung84a
import AustrianLawLean.EO.Wiederversteigerung205
import AustrianLawLean.EO.Protokoll193
import AustrianLawLean.EO.Vermoegensverzeichnis47
import AustrianLawLean.EO.Einstellung148

/-!
# Abbruch, Meistbot, Zuschlag im Internet, Schluss der Versteigerung und Unauffindbarkeit (§§ 277b, 278, 278a, 279, 279a EO)

Der Abbruch der Versteigerung im Internet bei Einstellung oder Aufschiebung (§ 277b), was der Meistbietende zu zahlen und wegzubringen hat und was gilt, wenn er säumig ist (§ 278), der Zuschlag nach Ablauf der Versteigerungsfrist im Internet (§ 278a), der Schluss der Versteigerung und das Protokoll (§ 279) und die Angabe des Verpflichteten, wenn die gepfändeten Gegenstände nicht vorgefunden werden (§ 279a).

Das Modul legt den gemeinsamen Typ `Ergebnis278` für den Ausgang der Versteigerung eines Gegenstands an (zugeschlagen mit Meistbot, unverkauft, nicht vorgefunden, abgebrochen); `Verwertungsversuch280` und die Module über die Verwendung des Erlöses verwenden ihn. Den Versteigerungsort liest es als `Versteigerungsort274.Ort274`, die Gegenstände nach § 274 Abs 2 über `Verkaufsverwahrung274f.gegenstand275`, das geringste Gebot über `Versteigerung84a.erreicht85`, den Ausfall über `Wiederversteigerung205`, das Protokoll über `Protokoll193` und Belehrung, Vorführung und Haft über `Vermoegensverzeichnis47`. Was dem Vollstreckungsorgan aufgetragen ist, gilt über `Fahrnis249.regel249b` für den, der vollzieht.

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 277b (`NOR40233779`), § 278 (`NOR40233780`), § 278a (`NOR40233781`), § 279 (`NOR40237123`), § 279a (`NOR40066146`).

Zitierte Normen außerhalb der Fassung: EO § 27a (`NOR40233564`, in `Mitwirkung27a`), § 37 und § 39 (`NOR40237068`, `NOR40237069`, als Gründe in `Einstellung148.Grund150`), § 47 und § 48 (`NOR40233559`, `NOR40233560`, in `Vermoegensverzeichnis47`), § 85 (`NOR40233627`, in `Versteigerung84a`), § 150 (`NOR40233738`, in `Einstellung148`), § 194 (`NOR40237095`, in `Protokoll193`), § 206 (`NOR40233712`, in `Wiederversteigerung205`), § 249b (`NOR40233809`, in `Fahrnis249`), § 274 (`NOR40233773`, in `Versteigerungsort274`), § 275 (`NOR40237122`, in `Verkaufsverwahrung274f`), § 276 und § 277 (`NOR40233775`, `NOR40233777`, in `Durchfuehrung276`), § 281a und § 281b (in `Verwertungsversuch280`); ABGB § 903 (`NOR12018627`, über `Fristart78.ende78`); nur zitiert: EO § 346a (`NOR40066155`, Abs 2, nach § 279a Satz 3 anzuwenden).

Zitate:
* **§ 277b EO:**
  * § 277b Satz 1: „Bei Einstellung oder Aufschiebung der Exekution ist die Versteigerung im Internet abzubrechen, solange kein Gebot abgegeben wurde; danach nur bei einer Einstellung oder Aufschiebung aufgrund eines Widerspruchs Dritter.“
  * § 277b Satz 2: „Der Versteigerer hat in diesen Fällen einem Ersuchen des Gerichts oder Vollstreckungsorgans auf Abbruch der Versteigerung zu entsprechen.“
* **§ 278 EO:**
  * § 278 Abs 1 Satz 1: „Dem Meistbietenden kann bei Gegenständen nach § 274 Abs. 2, die im Versteigerungshaus oder in der Auktionshalle verkauft werden, eine Zahlungsfrist von acht Tagen eingeräumt werden.“
  * § 278 Abs 1 Satz 2: „Sonstige Gegenstände werden nur gegen Barzahlung verkauft.“
  * § 278 Abs 1 Satz 3: „Dem Ersteher ist auf sein Verlangen eine Bestätigung über den Kauf auszustellen.“
  * § 278 Abs 2 Satz 1: „Dem Meistbietenden sind die Gegenstände erst nach Bezahlung zu übergeben.“
  * § 278 Abs 2 Satz 2: „Er hat sie sofort danach oder bei der Versteigerung in der Auktionshalle oder einem Versteigerungshaus spätestens am folgenden Tag zu übernehmen und wegzubringen.“
  * § 278 Abs 2 Satz 3: „Hat der Ersteher oder Käufer die Sachen nicht binnen drei Monaten weggebracht, so sind sie auf Beschluss des Gerichts, bei dem die Auktionshalle eingerichtet ist, zu verwerten.“
  * § 278 Abs 2 Satz 4: „Mit dem dabei erzielten Erlös sind die Gerichtskosten und der Lagerzins zu decken.“
  * § 278 Abs 2 Satz 5: „Ein Mehrerlös ist gerichtlich zu erlegen.“
  * § 278 Abs 3 Satz 1: „Hat der Meistbietende den in bar zu zahlenden Kaufpreis nicht über Aufforderung unverzüglich, sonst bis zum Schluss der Versteigerung erlegt, so kann die Versteigerung ausgehend von dem dem Bietgebot des Meistbietenden vorangehenden Bietgebot weitergeführt werden, wenn dies nach den Umständen tunlich ist; sonst ist die ihm zugeschlagene Sache bei einem neuen Termin neuerlich auszubieten.“
  * § 278 Abs 3 Satz 2: „Der Meistbietende wird bei der neuerlichen Versteigerung zu einem Anbot nicht zugelassen; er haftet für einen etwaigen Ausfall, ohne den Mehrerlös beanspruchen zu können.“
  * § 278 Abs 3 Satz 3: „In bezug auf die Hereinbringung des Ausfalls vom Kaufpreis gilt § 206 Abs. 2.“
* **§ 278a EO:**
  * § 278a Satz 1: „Nach Ablauf der Versteigerungsfrist ist der Zuschlag demjenigen zu erteilen, der bei Ablauf dieser Frist das höchste Anbot abgegeben hat.“
  * § 278a Satz 2: „Der Ersteher ist von der Zuschlagserteilung zu verständigen.“
* **§ 279 EO:**
  * § 279 Abs 1: „Die Versteigerung wird geschlossen, sobald der erzielte Erlös zur Befriedigung der vollstreckbaren Forderungen sämtlicher mittels Verkaufes Exekution führender Gläubiger und zur Deckung aller Nebengebühren dieser Forderungen sowie der Kosten der Exekution hinreicht.“
  * § 279 Abs 2 Satz 1: „Für das im Versteigerungstermin aufzunehmende Protokoll haben die Bestimmungen des § 194 Abs. 1 Z 1 und 2 sinngemäß Anwendung zu finden.“
  * § 279 Abs 2 Satz 2: „Außerdem sind im Protokolle nebst den Ausrufspreisen die erzielten Meistbote und die Käufer anzugeben.“
* **§ 279a EO:**
  * § 279a Satz 1: „Werden die gepfändeten Gegenstände bei der Überstellung oder der Versteigerung an Ort und Stelle nicht vorgefunden, so hat der Verpflichtete vor Gericht oder vor dem Vollstreckungsorgan anzugeben, wo sich diese Sachen befinden.“
  * § 279a Satz 2: „Das Vollstreckungsorgan hat den Verpflichteten hiezu aufzufordern.“
  * § 279a Satz 3: „§ 47 Abs. 2 über die Belehrung, die Protokolleinsicht und die Bestätigung durch den Verpflichteten sowie § 48 und § 346a Abs. 2 sind anzuwenden.“
  * § 279a Satz 4: „Kann dadurch nicht festgestellt werden, wo sich die Sachen befinden, oder ist der Verpflichtete unter Mitnahme der Sachen verzogen und kann das Vollstreckungsorgan durch zumutbare Erhebungen nicht in Erfahrung bringen, wo sich der Verpflichtete aufhält, so wird die Exekution hinsichtlich der nicht vorgefundenen Sachen erst fortgesetzt, sobald der Gläubiger bekannt gibt, wo sich diese Gegenstände befinden.“
  * § 279a Satz 5: „Dies hat das Vollstreckungsorgan dem betreibenden Gläubiger mitzuteilen.“
* **§ 346a EO** (nur zitiert):
  * § 346a Abs 2: „Der Verpflichtete kann nach einer Vermögensangabe nach Abs. 1 auf Antrag desselben betreibenden Gläubigers und wegen desselben Anspruchs zur nochmaligen Vermögensangabe vor Gericht nur dann verhalten werden, wenn der betreibende Gläubiger glaubhaft macht, dass sich seither die Sachlage in Bezug auf die Innehabung der Sachen oder das Wissen des Verpflichteten geändert hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026, Justiz, mit Text: § 277b (0 Treffer), § 278 (19 Treffer, gelesen nur die ersten zehn), § 278a (0 Treffer), § 279 (3 Treffer), § 279a (2 Treffer). 0 Treffer heißt nur, dass unter dieser Norm nichts verzeichnet ist. Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 278, LG für ZRS Wien (zweite Instanz) **RWZ0000211** (`ECLI:AT:LG00003:2019:RWZ0000211`, 64R13/19p; 2019-05-17): »Der Ersteher eines Mobiltelefons (hier: iPhone) erwirbt durch Zuschlag Eigentum an einer versteigerten Sache in dem Zustand oder Umfang, wie diese im Versteigerungsedikt beschrieben ist.« Einordnung: Inhalt des erworbenen Eigentums, Anspruch gegen den Hersteller; nicht modelliert (wie in `Verwertung269`).
* § 278, OGH **RS0003769** (`ECLI:AT:OGH0002:1980:RS0003769`, 3Ob38/79; 3Ob123/84; 3Ob22/16f; 2016-05-18): »Ein Freihandverkauf kann nur bei einem krassen Verstoß gegen einschlägige Verfahrensvorschriften aufgehoben werden.« Einordnung: Freihandverkauf nach § 280 Abs 1; in `Verwertungsversuch280` abgebildet.
* § 278, OGH **RS0002125** (`ECLI:AT:OGH0002:1968:RS0002125`, 3Ob70/68 (3Ob71/68); 3Ob38/79; 3Ob123/84; 1Ob8/87; 3Ob81/87; 3Ob236/98x; 3Ob22/16f; 2016-05-18): »Die Erteilung des Zuschlages bei einer Mobiliarversteigerung kann nicht mit Rekurs angefochten werden (so schon SZ 27/92).« Einordnung: Anfechtung des Zuschlags; gerechnet in `Rekurs65` (Vollzugsbeschwerde, Vorgang Zuschlag) und `Verkaufsverwahrung274f`, hier nicht wiederholt.
* § 278, OGH **RS0110460** (`ECLI:AT:OGH0002:1998:RS0110460`, 4Ob197/98v; 1998-08-12): »Bieten bei einer Fahrnisversteigerung ist kein vertretungsfeindliches Rechtsgeschäft.« Einordnung: Vertretung beim Bieten; nicht modelliert.
* § 278, OGH **RS0003678** (`ECLI:AT:OGH0002:1974:RS0003678`, 1Ob51/74; 3Ob535/93; 1993-09-29): »Aus dem Erwerb eines Personenkraftwagens im Zuge einer Zwangsversteigerung (exekutiver Fahrnisverkauf) kann kein privatrechtlicher Anspruch auf Ausfolgung des Typenscheines abgeleitet werden.« Einordnung: Ansprüche des Erstehers auf Papiere; nicht modelliert (wie in `Verwertung269`).
* § 278, OGH **RS0003740** (`ECLI:AT:OGH0002:1953:RS0003740`, 1Ob829/53; 3Ob23/87; 3Ob81/87; 1987-07-01): »Der Ersteher von Fahrnissen erwirbt mit dem Zuschlag Eigentum. Eines besonderen Übergabsaktes bedarf es nicht.« Einordnung: Eigentumserwerb; nicht modelliert (die Übergabe nach § 278 Abs 2 Satz 1 bleibt eine Pflicht des Vollziehenden).
* § 278, OGH **RS0003751** (`ECLI:AT:OGH0002:1987:RS0003751`, 1Ob8/87; 1987-05-26): »Der in einem Fahrnisexekutionsverfahren erteilte Zuschlag ist wirkungslos, wenn ein Widerspruch zwischen dem zur Versteigerung Ausgebotenen (hier: Schlauchstücke aus Plastik) und dem im Versteigerungstermin als Gegenstand der Versteigerung Vorgezeigten (Explosionsschutzsicherungen aus Messing) besteht.« Einordnung: Wirkung des Zuschlags; nicht modelliert.
* § 278, OGH **RS0003706** (`ECLI:AT:OGH0002:1985:RS0003706`, 3Ob123/84; 1985-01-09): »Die 14-tägige Frist des § 13 Abs 1 Z 5 AuktHG beginnt sofort mit Schluß der Versteigerung.« Einordnung: Freihandverkauf nach dem aufgehobenen Auktionshallengesetz; als Analogie zu § 280 Abs 1 in `Verwertungsversuch280`.
* § 278, OGH **RS0003744** (`ECLI:AT:OGH0002:1985:RS0003744`, 3Ob123/84; 1985-01-09): »Der Schluß der Versteigerung ist nicht erst zu verkünden, wenn alle für den bezüglichen Vormittag angesetzten anderen Versteigerungen beendet sind, sondern wenn ungeachtet einer zweimaligen, an die Bieter gerichteten Aufforderung ein Anbot abzugeben, in der einzelnen Versteigerung kein Anbot erfolgt.« Einordnung: Spannung ‚Schluss der einzelnen Versteigerung‘ (`schlussAusbietung279`).
* § 278, OGH **RS0002075** (`ECLI:AT:OGH0002:1984:RS0002075`, 2Ob510/84; 1984-02-29): »Wird das Versteigerungsverfahren durch das Exekutionsgericht rechtskräftig aufgehoben und ein neues Schätzungs- und Versteigerungsverfahren angeordnet, so ist zwangsläufig auch der Zuschlag beseitigt.« Einordnung: Wirkung der Aufhebung auf den Zuschlag; nicht modelliert.
* § 279, OGH **RS0003703** (`ECLI:AT:OGH0002:1985:RS0003703`, 3Ob123/84; 1Ob8/87; 1Ob81/87; 3Ob22/16f; 2016-05-18): »Nur im Falle einer Versteigerung, die so mangelhaft und formlos erfolgt, dass auch für den in Frage kommenden Käufer erkennbar ist, es finde gar keine ordnungsgemäße Versteigerung statt, kann im nachhinein ein schon erteilter Zuschlag aufgehoben bzw ein durchgeführter Freihandverkauf für unwirksam erklärt werden.« Einordnung: gerechnet in `Versteigerungsort274.ungueltigNach274`, hier nicht wiederholt.
* § 279, OGH **RS0003706** und **RS0003744**: dieselben Rechtssätze wie zu § 278, ebenso eingeordnet.
* § 279a, OGH **RS0011642** (`ECLI:AT:OGH0002:1993:RS0011642`, 3Ob166/93; 1993-10-20): »Der in diesen Bestimmungen vorgesehene Auftrag an den betreibenden Gläubiger ist nämlich nur zweckmäßig, um zu klären, ob sein Pfandrecht gemäß § 256 Abs. 2 EO erloschen ist.« Einordnung: Rechtssatz zu einer früheren Fassung des § 279a (`NOR12021205`, Fassung zum 1. 1. 1995 abgefragt: Auftrag an den Gläubiger, sonst Einstellung); die geltende Fassung kennt keinen Auftrag; Spannung ‚Fortsetzung ohne Auftrag an den Gläubiger‘.
* § 279a, OGH **RS0003779** (`ECLI:AT:OGH0002:1953:RS0003779`, 2Ob837/53; 3Ob173/62; 1963-01-04): »Die Aufforderung iS dieser Gesetzesstellen muß als an die Gesamtheit der Gläubiger gerichtet, angesehen werden.« Einordnung: Rechtssatz zu einer früheren Fassung (`NOR12021205`, Namhaftmachen eines Käufers); nicht einschlägig, nicht modelliert.

Frühere Fassungen des § 279a (Fassung zum Datum abgefragt, Geltungszeitraum nicht ermittelt): zum 1. 1. 1995 `NOR12021205`, zum 1. 1. 2000 `NOR12038165`; zum 1. 1. 2015 schon die geltende (`NOR40066146`).

## Spannungen

### Schluss der einzelnen Versteigerung

**Art:** Ergänzung

**Wortlaut:** § 279 Abs 1 (`NOR40237123`): „Die Versteigerung wird geschlossen, sobald der erzielte Erlös zur Befriedigung der vollstreckbaren Forderungen sämtlicher mittels Verkaufes Exekution führender Gläubiger und zur Deckung aller Nebengebühren dieser Forderungen sowie der Kosten der Exekution hinreicht.“

**Rechtsprechung:** OGH RS0003744, 1985: »Der Schluß der Versteigerung ist nicht erst zu verkünden, wenn alle für den bezüglichen Vormittag angesetzten anderen Versteigerungen beendet sind, sondern wenn ungeachtet einer zweimaligen, an die Bieter gerichteten Aufforderung ein Anbot abzugeben, in der einzelnen Versteigerung kein Anbot erfolgt.«

**Modell:** `schlussAusbietung279` gibt nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung nach zwei Aufforderungen ohne Anbot ‚besteht‘; zusammen ‚offen‘ (`schlussAusbietung279_sichten`). Der Schluss der ganzen Versteigerung bleibt `schluss279`.

### Fortsetzung ohne Auftrag an den Gläubiger

**Art:** Novelle

**Wortlaut:** § 279a Satz 4 (`NOR40066146`): „… so wird die Exekution hinsichtlich der nicht vorgefundenen Sachen erst fortgesetzt, sobald der Gläubiger bekannt gibt, wo sich diese Gegenstände befinden.“

**Rechtsprechung:** OGH RS0011642, 1993, zur Fassung `NOR12021205`: »Der in diesen Bestimmungen vorgesehene Auftrag an den betreibenden Gläubiger ist nämlich nur zweckmäßig, um zu klären, ob sein Pfandrecht gemäß § 256 Abs. 2 EO erloschen ist.«

**Modell:** nur die geltende Fassung: kein Auftrag und keine Einstellung; ohne Bekanntgabe wird nicht fortgesetzt (`fortsetzung279a`, `fortsetzung279a_gesperrt`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚danach nur bei einer Einstellung oder Aufschiebung aufgrund eines Widerspruchs Dritter‘ (§ 277b Satz 1):** Die Pflicht steht im selben Satz; nach dem ersten Gebot ist bei einem Widerspruch Dritter (§ 37) abzubrechen, bei jedem anderen Grund nicht (`abbruch277b_internet`).
* **‚Gegenstände nach § 274 Abs. 2‘ (§ 278 Abs 1 Satz 1):** wie in § 275 Abs 5: nur die Gegenstände der Z 2 oder auch die der Z 1 (`Verkaufsverwahrung274f.Lesart275`, zusammen ‚offen‘).
* **‚spätestens am folgenden Tag‘ (§ 278 Abs 2 Satz 2) und ‚binnen drei Monaten‘ (Satz 3):** Beides sind Fristen für das Wegbringen, materiell gerechnet (`Fristart78`): Ein Ende an einem Samstag, Sonntag oder Feiertag rückt auf den nächsten Werktag, am Karfreitag bleibt das offen. Die drei Monate laufen ab dem Zuschlag oder ab der Bezahlung (`LesartBeginn278`), und Satz 3 gilt nur für die Auktionshalle oder für jeden Ort (`LesartOrt278`).
* **‚die Gerichtskosten und der Lagerzins zu decken‘ (§ 278 Abs 2 Satz 4):** Reicht der Erlös nicht für beide, nennt der Text keine Reihenfolge (`LesartDeckung278`); der Mehrerlös ist in beiden Lesarten gleich (`verwendung278_summe`).
* **Versteigerung im Internet (§ 278):** Zahlung, Versendung und Säumnis regeln §§ 281a und 281b; § 278 gibt dort ‚nicht geregelt‘ (Annahme).
* **‚das höchste Anbot‘ (§ 278a Satz 1):** Bei gleich hohen höchsten Anboten sagt der Text nicht, wem zuzuschlagen ist (‚offen‘); erreicht das höchste Anbot das geringste Gebot nicht, gilt § 85 Abs 2 Satz 4 vorrangig.
* **‚sinngemäß‘ (§ 279 Abs 2 Satz 1):** nur die Angaben der Z 1 und 2 des § 194 Abs 1 (`angabe279_z1_z2`).
* **‚dadurch‘ (§ 279a Satz 4):** die Angabe nach Satz 1 bis 3; ob sie erzwungen wurde, ist keine Eingabe.

## Befunde

Das Modul `Abbruch277b` bildet §§ 277b, 278, 278a, 279 und 279a EO in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **§ 277b Satz 1 (`abbruch277b_internet`):** Für alle Plattformen und Gründe: vor dem ersten Gebot ist abzubrechen; danach ist die Frage stets entschieden.
* **§ 277b Satz 2 mit Satz 1 (`ersuchen277b_nur_bei_abbruch`):** Hat der Versteigerer dem Ersuchen zu entsprechen, so ist nach Satz 1 abzubrechen.
* **§ 278 Abs 1 Satz 2 (`zahlungsfrist278_bar`):** Am Ort der Gegenstände und an anderen Orten wird für alle Gegenstände nur gegen Barzahlung verkauft.
* **§ 278 Abs 2 Satz 2 und 3 (`saeumig278_feiertag`, `verwertung278_feiertag`):** Bezahlung am 7. 12. 2026 in der Auktionshalle: der folgende Tag ist der 8. 12. (Feiertag), das Ende rückt auf den 9. 12., ab 10. 12. säumig. Zuschlag am 8. 9., Bezahlung am 9. 9.: ab 10. 12. zu verwerten.
* **§ 278 Abs 2 Satz 4 und 5 (`verwendung278_summe`):** In beiden Lesarten wird genau der Erlös verteilt, und der Mehrerlös ist gleich.
* **§ 278 Abs 3 (`folge278_nie_beide`, `ausfall278_hoechstens`):** Weiterführen und neuer Termin bestehen nie zugleich; der Ausfall übersteigt nie das erste Meistbot.
* **§ 278a mit § 85 Abs 2 (`ergebnis278a_geringstes`, `zuschlag278a_beispiele`):** Wird zugeschlagen, erreicht das Meistbot das geringste Gebot; bei 49,99 Euro statt 50 Euro unverkauft.
* **§ 279 Abs 1 mit § 277 Abs 2 (`schluss279_internet`, `schluss279_grenze`):** Im Internet wird nie nach § 279 Abs 1 geschlossen; ein Cent weniger Erlös und Abs 1 sagt nichts.
* **§ 279a Satz 4 (`fortsetzung279a_gesperrt`):** Kann nicht festgestellt werden, wo die Sachen sind, wird ohne Bekanntgabe des Gläubigers nicht fortgesetzt.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht, Befugnis oder Rechtsfolge = `besteht`; ‚nur‘ und ‚erst‘ = notwendige Bedingung (fehlt sie, `ausgeschlossen`, sonst ‚nicht geregelt‘); ‚nicht zugelassen‘ = `ausgeschlossen`; Schweigen des Textes = ‚nicht geregelt‘. Für `saeumig278` heißt `besteht`: säumig.
* Beträge in Cent. Ort, Gebote, Anbote, Zahlungen, Tage, Ersuchen, Aufforderungen, Bekanntgabe und Umzug sind Tatsachen; ‚sofort‘, ‚unverzüglich‘, ‚tunlich‘, ‚zumutbare Erhebungen‘ und ‚genügend entschuldigt‘ sind Wertungen.
* Der Widerspruch Dritter ist die Einstellung oder Aufschiebung aus § 37 (`Einstellung148.Grund150.p37`).
* Die Bieter erlegen bei Fahrnissen kein Vadium (§ 276 Abs 3); beim Ausfall nach § 278 Abs 3 Satz 3 ist es null.

## Mutationstest

Werkzeug `tools/mutiere.py` mit `-j 1`, Verzeichnis `~/scratch/mut/eo/Abbruch277b`. Erster Lauf: 182 Mutanten, 147 gültig, 128 getötet, 19 überlebt, 35 ungültig (Fehler in einer Definition). Danach neue Fälle in `verwertung278_feiertag` (Versteigerungshaus am 9. 12., alles am Tag des Zuschlags), `ausfall278_beispiele` (ein Cent nicht erlegt) und `ergebnis278a_grenze` (Anbot null). Nachlauf `--def verwertung278 --def verwertungNach278 --def hereinbringung278 --def ergebnis278a`: 48 Mutanten, 36 gültig, 28 getötet, 8 überlebt, 12 ungültig. Die verbleibenden 13 Überlebenden sind gleichwertig:

* vertauschte Argumente von `beide5b` (symmetrisch) in `zahlungsfrist278` und `verwertung278`, von `Wiederversteigerung205.deckung206` (Vadium und Erlag werden addiert) in `hereinbringung278` und von `Durchfuehrung276.reicht277` (Nebengebühren und Kosten werden addiert) in `schluss279`;
* sechs Lesart-Tausche in `verwertung278` für die Lesarten ab dem Zuschlag nur für die Auktionshalle und ab der Bezahlung (beide Orte): in der Auktionshalle gleichen sich die beiden Orts-Lesarten, an anderen Orten ist ‚nur Auktionshalle‘ stets ‚nicht geregelt‘ und die drei Monate ab der Bezahlung laufen nie vor denen ab dem Zuschlag ab, sodass ein Tausch das Zusammenfassen nicht ändert;
* `hoechstes278a` mit 1 für die leere Liste (leere Listen und Anbote null sind vorher abgefangen), `angabe279` mit Widerspruch (wirkt nur auf § 194 Abs 1 Z 6, nicht auf Z 1 und 2) und `schritt279a` mit `offen` für unpfändbare oder wertlose Sachen (wirkt nur auf Protokoll und Formular).

## Nicht modelliert

* @nicht-modelliert p279/abs2/satz3: § 279 Abs 3 ist aufgehoben (Art. VIII Z 36, RGBl. Nr. 118/1914); kein Normtext.
* Eigentumserwerb und Wirkung des Zuschlags, Vertretung beim Bieten, Ansprüche des Erstehers auf Papiere oder gegen Hersteller (OGH RS0003740, RS0003751, RS0002075, RS0110460, RS0003678, LG für ZRS Wien RWZ0000211).
* Wie die Aufforderung und die Mitteilung nach § 279a Satz 2 und 5 zu erfolgen haben, und der Inhalt der Bestätigung nach § 278 Abs 1 Satz 3.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 277b, 278, 278a, 279, 279a EO, OGH RS0003744, RS0011642 | `abbruch277b_internet`, `ersuchen277b_nur_bei_abbruch`, `verwertung278_feiertag`, `verwendung278_summe`, `ergebnis278a_geringstes`, `schluss279_internet`, `fortsetzung279a_gesperrt`

namespace AustrianLawLean.EO.Abbruch277b

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn ausschlussWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Fahrnis249 (Vollzieher249b regel249b)
open AustrianLawLean.EO.Verwahrung258 (Gegenstand259)
open AustrianLawLean.EO.Versteigerungsort274 (Ort274 versteigerer274)
open AustrianLawLean.EO.Verkaufsverwahrung274f (Lesart275 gegenstand275)
open AustrianLawLean.EO.Versteigerung84a (Sache85 erreicht85)
open AustrianLawLean.EO.Lasten200 (Antragsteller202)
open AustrianLawLean.EO.Protokoll193 (Angabe194)
open AustrianLawLean.EO.Vermoegensverzeichnis47 (Aufnehmender47 Aufnahmeschritt47)
open AustrianLawLean.EO.Einstellung148 (Grund150)

/-! ## Gemeinsamer Typ: Ergebnis der Versteigerung -/

/-- Wie die Versteigerung eines gepfändeten Gegenstands ausgeht. Gemeinsamer Typ der §§ 277b bis 288 (auch für die Verwendung des Erlöses); Beträge in Cent. -/
inductive Ergebnis278 where
  /-- Zugeschlagen, mit dem Meistbot (§ 278 Abs 1, § 278a Satz 1). -/
  | zugeschlagen (meistbot : Nat)
  /-- Das geringste Gebot wurde nicht erzielt (§ 280). -/
  | unverkauft
  /-- Der Gegenstand wurde bei der Überstellung oder Versteigerung nicht vorgefunden (§ 279a Satz 1). -/
  | nichtVorgefunden
  /-- Die Versteigerung im Internet wurde abgebrochen (§ 277b Satz 1). -/
  | abgebrochen
  deriving DecidableEq, Repr

/-- **§ 279 Abs 1 (Erlös):** Der erzielte Erlös in Cent: die Summe der Meistbote der zugeschlagenen Gegenstände; unverkaufte, nicht vorgefundene und abgebrochene tragen nichts bei.
    * @key p279/abs1 -/
def erloes279 : List Ergebnis278 → Nat
  | [] => 0
  | .zugeschlagen m :: rest => m + erloes279 rest
  | _ :: rest => erloes279 rest

/-! ## Abbruch der Versteigerung im Internet (§ 277b) -/

/-- **§ 277b Satz 1:** Ist die Versteigerung abzubrechen? Nur bei der Versteigerung im Internet und nur, wenn die Exekution eingestellt oder aufgeschoben wird (der Grund als `Einstellung148.Grund150`; kein Grund: keine Einstellung oder Aufschiebung, ‚nicht geregelt‘). Solange kein Gebot abgegeben wurde (Tatsache): Pflicht (`besteht`). ‚danach nur bei einer Einstellung oder Aufschiebung aufgrund eines Widerspruchs Dritter‘: aus § 37 (`Grund150.p37`, auch die Aufschiebung nach § 42 Abs 1 Z 5 wegen einer Klage nach § 37) `besteht`, weil die Pflicht im selben Satz steht und ‚nur‘ sie auf diesen Grund beschränkt; jeder andere Grund `ausgeschlossen`. An anderen Orten sagt § 277b nichts.
    * @key p277b/t1/satz1 -/
def abbruch277b (o : Ort274) (grund : Option Grund150) (gebotAbgegeben : Bool) : Ausgang :=
  match o, grund with
  | .internet _, some g =>
    if !gebotAbgegeben then .besteht
    else match g with
      | .p37 => .besteht
      | _ => .ausgeschlossen
  | _, _ => .nichtGeregelt

/-- Wer den Versteigerer um den Abbruch ersucht (§ 277b Satz 2). -/
inductive Ersuchender277b where
  /-- Das Gericht. -/
  | gericht
  /-- Das Vollstreckungsorgan. -/
  | vollstreckungsorgan
  /-- Jemand anderer. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 277b Satz 2:** Hat der Versteigerer dem Ersuchen auf Abbruch zu entsprechen? Nur wo ein Versteigerer bestellt sein kann (`Versteigerungsort274.versteigerer274`: auf einer anderen Plattform), wenn das Gericht oder das Vollstreckungsorgan ersucht hat (Tatsache), und ‚in diesen Fällen‘, also wenn nach Satz 1 abzubrechen ist (`abbruch277b`): `besteht`, offen `offen`; sonst sagt Satz 2 nichts.
    * @key p277b/t1/satz2 -/
def ersuchen277b (o : Ort274) (grund : Option Grund150) (gebotAbgegeben : Bool) (e : Ersuchender277b) (ersucht : Bool) : Ausgang :=
  if versteigerer274 o = .besteht && ersucht && e != .sonstiger then
    match abbruch277b o grund gebotAbgegeben with
    | .besteht => .besteht
    | .offen => .offen
    | _ => .nichtGeregelt
  else .nichtGeregelt

/-! ## Erfüllung des Meistbots (§ 278) -/

/-- **§ 278 Abs 1 Satz 1 und 2 (je Lesart):** Kann dem Meistbietenden eine Zahlungsfrist von acht Tagen eingeräumt werden? Bei Gegenständen nach § 274 Abs 2 (`Verkaufsverwahrung274f.gegenstand275`, gleicher Verweis wie § 275 Abs 5 Satz 1), die im Versteigerungshaus oder in der Auktionshalle verkauft werden: Befugnis (`besteht`). ‚Sonstige Gegenstände werden nur gegen Barzahlung verkauft‘: dort `ausgeschlossen`, auch am Ort der Gegenstände und an anderen Orten; ist offen, ob der Gegenstand einer nach § 274 Abs 2 ist, `offen`. Bei der Versteigerung im Internet regelt § 281a Abs 1 Satz 2 die Zahlung (‚nicht geregelt‘ nach § 278).
    * @key p278/abs1/satz1
    * @key p278/abs1/satz2 -/
def zahlungsfristNach278 (l : Lesart275) (o : Ort274) (g : Gegenstand259) (wertvoll : Wertung) : Ausgang :=
  match o with
  | .internet _ => .nichtGeregelt
  | .versteigerungshaus | .auktionshalle =>
    match gegenstand275 l g wertvoll with
    | .ja => .besteht
    | .nein => .ausgeschlossen
    | .offen => .offen
  | _ => .ausgeschlossen

/-- **§ 278 Abs 1 Satz 1 und 2 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p278/abs1/satz1
    * @key p278/abs1/satz2 -/
def zahlungsfrist278 (o : Ort274) (g : Gegenstand259) (wertvoll : Wertung) : Ausgang :=
  beide5b (zahlungsfristNach278 .nurZ2 o g wertvoll) (zahlungsfristNach278 .z1UndZ2 o g wertvoll)

/-- **§ 278 Abs 1 Satz 3:** Ist dem Ersteher eine Bestätigung über den Kauf auszustellen? ‚auf sein Verlangen‘ (Tatsache): `besteht`; ohne Verlangen sagt Satz 3 nichts.
    * @key p278/abs1/satz3 -/
def bestaetigung278 (verlangt : Bool) : Ausgang :=
  if verlangt then .besteht else .nichtGeregelt

/-- **§ 278 Abs 2 Satz 1:** Dürfen dem Meistbietenden die Gegenstände übergeben werden? ‚erst nach Bezahlung‘: notwendige Bedingung (gezahlt in Cent gleich dem Meistbot in Cent); fehlt sie, `ausgeschlossen`, sonst ‚nicht geregelt‘. Unmöglich (`none`): ein Meistbot von null Cent oder mehr gezahlt als das Meistbot.
    * @key p278/abs2/satz1 -/
def uebergabe278 (meistbot gezahlt : Nat) : Option Ausgang :=
  if meistbot = 0 || meistbot < gezahlt then none
  else some (notwendigeBedingung (Wertung.ofBool (gezahlt = meistbot)))

/-- **§ 278 Abs 2 Satz 2:** Ist der Meistbietende am Tag mit dem Übernehmen und Wegbringen säumig? Ausgang `besteht` heißt: säumig. Bei der Versteigerung in der Auktionshalle oder einem Versteigerungshaus ‚spätestens am folgenden Tag‘ nach der Bezahlung (die Gegenstände werden erst nach Bezahlung übergeben, Satz 1); materielle Frist (`Fristart78.Art78.materiell`): Ein Ende an einem Samstag, Sonntag oder Feiertag rückt auf den nächsten Werktag, am Karfreitag bleibt das offen. Sonst ‚sofort danach‘: am Tag der Bezahlung nach der Wertung, ob noch ‚sofort‘; danach säumig. Hat er sie weggebracht (Tatsache): ‚nicht geregelt‘. Im Internet gilt § 281a (‚nicht geregelt‘). Ein Tag vor der Bezahlung ist unmöglich (`none`).
    * @key p278/abs2/satz2 -/
def saeumig278 (k : Fristkalender) (o : Ort274) (bezahlung tag : KalenderTag) (weggebracht : Bool) (sofort : Wertung) : Option Ausgang :=
  if tag.val.toTag < bezahlung.val.toTag then none
  else if weggebracht then some .nichtGeregelt
  else match o with
    | .internet _ => some .nichtGeregelt
    | .versteigerungshaus | .auktionshalle =>
      some (folgeWenn (Bewilligung7.fristAbgelaufen7 (Fristart78.ende78 .materiell k (bezahlung.val.toTag + 1)) tag.val.toTag))
    | _ => some (if tag.val.toTag = bezahlung.val.toTag then folgeWenn (Wertung.nicht sofort) else .besteht)

/-- Ab welchem Tag die drei Monate des § 278 Abs 2 Satz 3 laufen (Lesart, keine Voreinstellung): der Text nennt keinen Beginn. -/
inductive LesartBeginn278 where
  /-- Ab dem Zuschlag (dem Kauf). -/
  | abZuschlag
  /-- Ab der Bezahlung (erst dann darf übergeben werden, Satz 1). -/
  | abBezahlung
  deriving DecidableEq, Repr

/-- Für welche Versteigerungsorte § 278 Abs 2 Satz 3 gilt (Lesart, keine Voreinstellung): der Satz nennt nur das ‚Gericht, bei dem die Auktionshalle eingerichtet ist‘. -/
inductive LesartOrt278 where
  /-- Nur für Sachen aus der Auktionshalle. -/
  | nurAuktionshalle
  /-- Für jeden Ort außer dem Internet. -/
  | jederOrt
  deriving DecidableEq, Repr

/-- **§ 278 Abs 2 Satz 3 (je Lesart):** Sind die Sachen am Tag auf Beschluss des Gerichts zu verwerten? Hat der Ersteher oder Käufer sie ‚nicht binnen drei Monaten weggebracht‘ (Tatsache): drei Monate (`Datum.plusMonate`, gleicher Monatstag, sonst Monatsende) ab dem Tag nach `LesartBeginn278`; materielle Frist (`Fristart78.Art78.materiell`): Ein Ende an einem Samstag, Sonntag oder Feiertag rückt auf den nächsten Werktag, am Karfreitag bleibt das offen. Danach Pflicht (`besteht`), davor ‚nicht geregelt‘. Weggebracht: ‚nicht geregelt‘. Ort nach `LesartOrt278`; im Internet gilt § 281b (‚nicht geregelt‘). Unmöglich (`none`): Bezahlung oder Tag vor dem Zuschlag.
    * @key p278/abs2/satz3 -/
def verwertungNach278 (lb : LesartBeginn278) (lo : LesartOrt278) (k : Fristkalender) (o : Ort274)
    (zuschlag bezahlung tag : KalenderTag) (weggebracht : Bool) : Option Ausgang :=
  if bezahlung.val.toTag < zuschlag.val.toTag || tag.val.toTag < zuschlag.val.toTag then none
  else if weggebracht then some .nichtGeregelt
  else match o with
    | .internet _ => some .nichtGeregelt
    | _ =>
      if lo = .nurAuktionshalle && o != .auktionshalle then some .nichtGeregelt
      else
        let beginn := match lb with
          | .abZuschlag => zuschlag
          | .abBezahlung => bezahlung
        let ende := Fristart78.ende78 .materiell k (Datum.plusMonate beginn.val 3).toTag
        some (folgeWenn (Bewilligung7.fristAbgelaufen7 ende tag.val.toTag))

/-- **§ 278 Abs 2 Satz 3 (alle Lesarten):** gleich, dann dieser Ausgang; sonst `offen`; `none` wie dort.
    * @key p278/abs2/satz3 -/
def verwertung278 (k : Fristkalender) (o : Ort274) (zuschlag bezahlung tag : KalenderTag) (weggebracht : Bool) : Option Ausgang :=
  match verwertungNach278 .abZuschlag .nurAuktionshalle k o zuschlag bezahlung tag weggebracht,
    verwertungNach278 .abBezahlung .nurAuktionshalle k o zuschlag bezahlung tag weggebracht,
    verwertungNach278 .abZuschlag .jederOrt k o zuschlag bezahlung tag weggebracht,
    verwertungNach278 .abBezahlung .jederOrt k o zuschlag bezahlung tag weggebracht with
  | some a, some b, some c, some d => some (beide5b (beide5b a b) (beide5b c d))
  | _, _, _, _ => none

/-- Wie der Erlös reicht, wenn er Gerichtskosten und Lagerzins nicht ganz deckt (Lesart, keine Voreinstellung): § 278 Abs 2 Satz 4 nennt keine Reihenfolge. -/
inductive LesartDeckung278 where
  /-- Zuerst die Gerichtskosten. -/
  | gerichtskostenZuerst
  /-- Zuerst der Lagerzins. -/
  | lagerzinsZuerst
  deriving DecidableEq, Repr

/-- Die Verwendung des Erlöses nach § 278 Abs 2 Satz 4 und 5 (Cent). -/
structure Verwendung278 where
  /-- Für die Gerichtskosten. -/
  gerichtskosten : Nat
  /-- Für den Lagerzins. -/
  lagerzins : Nat
  /-- Der gerichtlich zu erlegende Mehrerlös. -/
  mehrerloes : Nat
  deriving DecidableEq, Repr

/-- **§ 278 Abs 2 Satz 4 und 5 (je Lesart):** Wie wird der erzielte Erlös (Cent) verwendet? ‚Mit dem dabei erzielten Erlös sind die Gerichtskosten und der Lagerzins zu decken‘ (Beträge in Cent), höchstens bis zu ihrer Höhe, in der Reihenfolge nach `LesartDeckung278`; ‚Ein Mehrerlös ist gerichtlich zu erlegen‘: der Rest.
    * @key p278/abs2/satz4
    * @key p278/abs2/satz5 -/
def verwendung278 (l : LesartDeckung278) (erloes gerichtskosten lagerzins : Nat) : Verwendung278 :=
  match l with
  | .gerichtskostenZuerst =>
    let g := min erloes gerichtskosten
    let z := min (erloes - g) lagerzins
    ⟨g, z, erloes - g - z⟩
  | .lagerzinsZuerst =>
    let z := min erloes lagerzins
    let g := min (erloes - z) gerichtskosten
    ⟨g, z, erloes - z - g⟩

/-- **§ 278 Abs 3 Satz 1 (Säumnis):** Hat der Meistbietende den in bar zu zahlenden Kaufpreis nicht erlegt? Wurde er aufgefordert (Tatsache): wenn nicht ‚unverzüglich‘ (Wertung, ob unverzüglich erlegt); ‚sonst‘ wenn nicht bis zum Schluss der Versteigerung erlegt (Tatsache).
    * @key p278/abs3/satz1 -/
def nichtErlegt278 (aufgefordert : Bool) (unverzueglichErlegt : Wertung) (erlegtBisSchluss : Bool) : Wertung :=
  if aufgefordert then Wertung.nicht unverzueglichErlegt else Wertung.ofBool !erlegtBisSchluss

/-- Was nach § 278 Abs 3 Satz 1 mit der zugeschlagenen Sache geschieht. -/
inductive Folge278 where
  /-- Die Versteigerung wird ausgehend vom vorangehenden Bietgebot weitergeführt. -/
  | weiterfuehren
  /-- Die Sache wird bei einem neuen Termin neuerlich ausgeboten. -/
  | neuerTermin
  deriving DecidableEq, Repr

/-- **§ 278 Abs 3 Satz 1:** Tritt die Folge ein? Nur für den ‚in bar zu zahlenden Kaufpreis‘ (keine Zahlungsfrist eingeräumt, Tatsache) und wenn er nicht erlegt ist (`nichtErlegt278`): Weiterführen ‚kann‘, ‚wenn dies nach den Umständen tunlich ist‘ (Wertung): Befugnis (`besteht`); ‚sonst‘, also wenn nicht tunlich, ist die Sache bei einem neuen Termin neuerlich auszubieten: Pflicht (`besteht`). Ist der Preis erlegt oder eine Zahlungsfrist eingeräumt, sagt Satz 1 nichts. Im Internet gilt § 281b (‚nicht geregelt‘).
    * @key p278/abs3/satz1 -/
def folge278 (o : Ort274) (fristEingeraeumt : Bool) (nichtErlegt tunlich : Wertung) : Folge278 → Ausgang
  | f =>
    match o with
    | .internet _ => .nichtGeregelt
    | _ =>
      if fristEingeraeumt then .nichtGeregelt
      else match f with
        | .weiterfuehren => folgeWenn (nichtErlegt.und tunlich)
        | .neuerTermin => folgeWenn (nichtErlegt.und (Wertung.nicht tunlich))

/-- **§ 278 Abs 3 Satz 2 erster Halbsatz:** Wird der Bieter bei der neuerlichen Versteigerung zu einem Anbot zugelassen? Der säumige Meistbietende (Tatsache) ‚wird … nicht zugelassen‘ (`ausgeschlossen`); über andere Bieter sagt Satz 2 nichts.
    * @key p278/abs3/satz2 -/
def zulassung278 (saeumigerMeistbietender : Bool) : Ausgang :=
  if saeumigerMeistbietender then .ausgeschlossen else .nichtGeregelt

/-- **§ 278 Abs 3 Satz 2 zweiter Halbsatz:** Der Ausfall in Cent, für den der säumige Meistbietende haftet: der Unterschied zwischen seinem Meistbot und dem Meistbot der neuerlichen Versteigerung (Cent), über `Wiederversteigerung205.ausfall206` (gleiche Rechnung wie § 206 Abs 1); ist das neue Meistbot höher, null, und den Mehrerlös kann er nicht beanspruchen (wie `Wiederversteigerung205.mehrbetrag206`). Ein Meistbot von null Cent: `none`. Eine erfolglose neuerliche Versteigerung nennt Satz 2 nicht (§ 206 Abs 4 ist nicht angewendet).
    * @key p278/abs3/satz2 -/
def ausfall278 (erstes neues : Nat) : Option Nat :=
  Wiederversteigerung205.ausfall206 erstes (.meistbot neues)

/-- **§ 278 Abs 3 Satz 3 mit § 206 Abs 2:** Kann der Antragsteller die Exekution zur Hereinbringung des Ausfalls (Cent) beantragen? ‚gilt § 206 Abs. 2‘: festzustellen von Amts wegen (`Wiederversteigerung205.feststellung206` für den Ausfall), verzinst mit 4 % (`Wiederversteigerung205.zinsen206`); was nicht aus dem erlegten Betrag des Kaufpreises (Cent) berichtigt werden kann (`Wiederversteigerung205.deckung206`, Vadium null, weil die Bieter bei Fahrnissen keines erlegen, § 276 Abs 3), ist nach Rechtskraft im Weg der Exekution hereinzubringen (`Wiederversteigerung205.exekution206`).
    * @key p278/abs3/satz3 -/
def hereinbringung278 (rechtskraeftig : Bool) (ausfall erlegt : Nat) (p : Antragsteller202) : Ausgang :=
  Wiederversteigerung205.exekution206 rechtskraeftig (Wiederversteigerung205.deckung206 ausfall 0 erlegt).2 p

/-! ## Zuschlag bei der Versteigerung im Internet (§ 278a) -/

/-- Das höchste Anbot einer Liste (Cent; leere Liste null). -/
def hoechstes278a : List Nat → Nat
  | [] => 0
  | g :: rest => max g (hoechstes278a rest)

/-- **§ 278a Satz 1 mit § 85 Abs 2:** Ist der Zuschlag dem Bieter zu erteilen? Bei der Versteigerung im Internet ‚nach Ablauf der Versteigerungsfrist‘ (Tatsache) demjenigen, der bei Ablauf das höchste Anbot abgegeben hat (Anbote je Bieter in Cent, der Bieter als Stelle in der Liste): `besteht`; haben mehrere dasselbe höchste Anbot abgegeben, sagt Satz 1 nicht, wem (`offen`). Vorrangig gilt § 85 Abs 2 Satz 4 (`Versteigerung84a.erreicht85`): erreicht das höchste Anbot das geringste Gebot nicht, `ausgeschlossen`. Vor Ablauf, für andere Bieter und an anderen Orten sagt Satz 1 nichts. Unmöglich (`none`): keine Bieter, ein Bieter außerhalb der Liste oder ein Anbot von null Cent.
    * @key p278a/t1/satz1 -/
def zuschlag278a (o : Ort274) (abgelaufen : Bool) (s : Sache85) (schaetzwert : Option Nat) (anbote : List Nat) (bieter : Nat) :
    Option Ausgang :=
  if anbote = [] || anbote.any (· = 0) || anbote.length ≤ bieter then none
  else
    let h := hoechstes278a anbote
    match o with
    | .internet _ =>
      if !abgelaufen || anbote[bieter]! != h then some .nichtGeregelt
      else match erreicht85 s schaetzwert h with
        | .nein => some .ausgeschlossen
        | .offen => some .offen
        | .ja => some (if (anbote.filter (· = h)).length = 1 then .besteht else .offen)
    | _ => some .nichtGeregelt

/-- **§ 278a Satz 1 mit § 85 Abs 2 (Ergebnis):** Wie geht die Versteigerung im Internet nach Ablauf der Frist aus? Ohne Anbot oder wenn das höchste Anbot das geringste Gebot nicht erreicht (`Versteigerung84a.geringstesHoechstens85`, Schätzwert in Cent): unverkauft; sonst zugeschlagen mit dem höchsten Anbot. Unmöglich (`none`): Schätzwert null oder ein Anbot von null Cent.
    * @key p278a/t1/satz1 -/
def ergebnis278a (s : Sache85) (schaetzwert : Nat) (anbote : List Nat) : Option Ergebnis278 :=
  if schaetzwert = 0 || anbote.any (· = 0) then none
  else
    let h := hoechstes278a anbote
    if anbote ≠ [] && Versteigerung84a.geringstesHoechstens85 s schaetzwert h then some (.zugeschlagen h)
    else some .unverkauft

/-- **§ 278a Satz 2:** Ist der Ersteher von der Zuschlagserteilung zu verständigen? Ist der Zuschlag erteilt (Tatsache): `besteht`; sonst gibt es keinen Ersteher (‚nicht geregelt‘).
    * @key p278a/t1/satz2 -/
def verstaendigung278a (zuschlagErteilt : Bool) : Ausgang :=
  if zuschlagErteilt then .besteht else .nichtGeregelt

/-! ## Schluss der Versteigerung und Protokoll (§ 279) -/

/-- **§ 279 Abs 1 mit § 277 Abs 2:** Ist die Versteigerung zu schließen? ‚sobald der erzielte Erlös‘ (`erloes279`) für die vollstreckbaren Forderungen aller betreibenden Gläubiger (Liste in Cent), die Nebengebühren und die Kosten (Cent) ‚hinreicht‘, gleich lautend mit § 277 Abs 2 (`Durchfuehrung276.reicht277`): `besteht`; sonst sagt Abs 1 nichts. Im Internet ist Abs 1 nicht anzuwenden (`Durchfuehrung276.anwendung279_277`: `ausgeschlossen`). Unmöglich (`none`): kein betreibender Gläubiger oder eine Forderung von null Cent.
    * @key p279/abs1 -/
def schluss279 (o : Ort274) (ergebnisse : List Ergebnis278) (forderungen : List Nat) (nebengebuehren kosten : Nat) : Option Ausgang :=
  if forderungen = [] || forderungen.any (· = 0) then none
  else if Durchfuehrung276.anwendung279_277 o = .ausgeschlossen then some .ausgeschlossen
  else if Durchfuehrung276.reicht277 (erloes279 ergebnisse) forderungen nebengebuehren kosten then some .besteht
  else some .nichtGeregelt

/-- **OGH RS0003744 zu § 279 (je Sicht):** Ist der Schluss der einzelnen Versteigerung (eines Gegenstands) zu verkünden? Nach dem **Wortlaut** sagt § 279 Abs 1 nur, wann die ganze Versteigerung geschlossen wird (‚nicht geregelt‘). Nach der **Rechtsprechung** ist der Schluss zu verkünden, wenn ungeachtet einer zweimaligen Aufforderung (Zahl der Aufforderungen) kein Anbot erfolgt (Tatsache): `besteht`; nicht erst, wenn die anderen Versteigerungen des Vormittags beendet sind. Sonst ‚nicht geregelt‘.
    * @key p279/abs1 -/
def schlussAusbietung279 (s : Sicht5b) (aufforderungen : Nat) (anbotErfolgt : Bool) : Ausgang :=
  match s with
  | .wortlaut => .nichtGeregelt
  | .rechtsprechung => if 2 ≤ aufforderungen && !anbotErfolgt then .besteht else .nichtGeregelt

/-- Eine Angabe im Protokoll über den Versteigerungstermin (§ 279 Abs 2). -/
inductive Angabe279 where
  /-- Eine Angabe nach § 194 Abs 1 (`Protokoll193.Angabe194`). -/
  | protokoll194 (a : Angabe194)
  /-- Die Ausrufspreise. -/
  | ausrufspreise
  /-- Die erzielten Meistbote. -/
  | meistbote
  /-- Die Käufer. -/
  | kaeufer
  /-- Eine andere Angabe. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 279 Abs 2 Satz 1 und 2:** Hat das Protokoll die Angabe zu enthalten? § 194 Abs 1 Z 1 und 2 ‚sinngemäß‘ (Namen sowie Zeiten des Beginns, der Aufforderung und des Schlusses, über `Protokoll193.angabe194`); die übrigen Ziffern des § 194 Abs 1 nennt Satz 1 nicht (‚nicht geregelt‘). ‚Außerdem‘ die Ausrufspreise, die erzielten Meistbote und die Käufer: `besteht`. Über andere Angaben sagt Abs 2 nichts.
    * @key p279/abs2/satz1
    * @key p279/abs2/satz2 -/
def angabe279 : Angabe279 → Ausgang
  | .protokoll194 a => if a = .namen || a = .zeiten then Protokoll193.angabe194 false a else .nichtGeregelt
  | .andere => .nichtGeregelt
  | _ => .besteht

/-- **§ 279 Abs 2:** Welche gebotenen Angaben fehlen im Protokoll? Die Angaben mit Pflicht (`angabe279`), die nicht unter den gemachten sind.
    * @key p279/abs2/satz1
    * @key p279/abs2/satz2 -/
def fehlend279 (gemacht : List Angabe279) : List Angabe279 :=
  [Angabe279.protokoll194 .namen, .protokoll194 .zeiten, .ausrufspreise, .meistbote, .kaeufer].filter
    (fun a => angabe279 a = .besteht && !gemacht.contains a)

/-! ## Unauffindbarkeit der Pfandsachen (§ 279a) -/

/-- Wann die gepfändeten Gegenstände nicht vorgefunden werden (§ 279a Satz 1). -/
inductive Anlass279a where
  /-- Bei der Überstellung. -/
  | ueberstellung
  /-- Bei der Versteigerung an Ort und Stelle. -/
  | versteigerung
  /-- Zu einem anderen Zeitpunkt. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 279a Satz 1 (Voraussetzung):** Wurden die gepfändeten Gegenstände bei der Überstellung oder der Versteigerung an Ort und Stelle nicht vorgefunden (Tatsache)? -/
def nichtVorgefunden279a (a : Anlass279a) (vorgefunden : Bool) : Bool :=
  a != .anderer && !vorgefunden

/-- **§ 279a Satz 1:** Hat der Verpflichtete vor dem Aufnehmenden anzugeben, wo sich die Sachen befinden? Unter der Voraussetzung (`nichtVorgefunden279a`) ‚vor Gericht oder vor dem Vollstreckungsorgan‘: vor Gericht `besteht`; vor einer Person, soweit sie als Vollstreckungsorgan einschreitet (`Mitwirkung27a.alsOrgan27a`). Sonst sagt Satz 1 nichts.
    * @key p279a/t1/satz1 -/
def angabe279a (a : Aufnehmender47) (anlass : Anlass279a) (vorgefunden : Bool) : Ausgang :=
  if !nichtVorgefunden279a anlass vorgefunden then .nichtGeregelt
  else match a with
    | .gericht => .besteht
    | .organ b f g => Mitwirkung27a.alsOrgan27a b f g .besteht

/-- **§ 279a Satz 2 mit § 249b Abs 1:** Hat der, der vollzieht, den Verpflichteten zur Angabe aufzufordern? Unter der Voraussetzung des Satzes 1: das Vollstreckungsorgan `besteht`, für den Verwalter und die Person nach § 24 Abs 1 über `Fahrnis249.regel249b`; sonst sagt Satz 2 nichts.
    * @key p279a/t1/satz2 -/
def aufforderung279a (v : Vollzieher249b) (anlass : Anlass279a) (vorgefunden : Bool) : Ausgang :=
  if nichtVorgefunden279a anlass vorgefunden then regel249b v .besteht else .nichtGeregelt

/-- **§ 279a Satz 3 mit § 47 Abs 2:** Trifft den Aufnehmenden der Schritt? ‚§ 47 Abs. 2 über die Belehrung, die Protokolleinsicht und die Bestätigung‘: Belehrung und Einsicht über `Vermoegensverzeichnis47.aufnahmePflicht47`; Protokoll und Formular des § 47 Abs 2 nennt Satz 3 nicht (‚nicht geregelt‘). Ohne die Voraussetzung des Satzes 1 sagt Satz 3 nichts.
    * @key p279a/t1/satz3 -/
def schritt279a (a : Aufnehmender47) (anlass : Anlass279a) (vorgefunden : Bool) (s : Aufnahmeschritt47) : Ausgang :=
  if !nichtVorgefunden279a anlass vorgefunden then .nichtGeregelt
  else match s with
    | .belehrung | .einsicht => Vermoegensverzeichnis47.aufnahmePflicht47 a .nein s
    | _ => .nichtGeregelt

/-- **§ 279a Satz 3 mit § 48 Abs 1 Satz 1:** Hat das Gericht die zwangsweise Vorführung anzuordnen, damit der Verpflichtete die Angabe macht? Unter der Voraussetzung des Satzes 1 wie `Vermoegensverzeichnis47.vorfuehrung48` (ordnungsgemäß geladen und nicht erschienen, Tatsachen; nicht genügend entschuldigt, Wertung); sonst sagt Satz 3 nichts.
    * @key p279a/t1/satz3 -/
def vorfuehrung279a (anlass : Anlass279a) (vorgefunden ordnungsgemaessGeladen erschienen : Bool) (genuegendEntschuldigt : Wertung) :
    Ausgang :=
  if nichtVorgefunden279a anlass vorgefunden then Vermoegensverzeichnis47.vorfuehrung48 ordnungsgemaessGeladen erschienen genuegendEntschuldigt
  else .nichtGeregelt

/-- **§ 279a Satz 3 mit § 48 Abs 2 Satz 1:** Hat das Exekutionsgericht die Haft zu verhängen? Unter der Voraussetzung des Satzes 1, wenn der Verpflichtete vor Gericht ist und die Angabe verweigert (Tatsachen) und das ungerechtfertigt ist (Wertung): wie `Vermoegensverzeichnis47.haftWegenVerweigerung48`; sonst sagt Satz 3 nichts.
    * @key p279a/t1/satz3 -/
def haft279a (anlass : Anlass279a) (vorgefunden vorGericht verweigert : Bool) (ungerechtfertigt : Wertung) : Ausgang :=
  if nichtVorgefunden279a anlass vorgefunden then Vermoegensverzeichnis47.haftWegenVerweigerung48 vorGericht verweigert ungerechtfertigt
  else .nichtGeregelt

/-- **§ 279a Satz 3 mit § 346a Abs 2:** Kann der Verpflichtete nach einer Angabe auf Antrag desselben betreibenden Gläubigers wegen desselben Anspruchs (Tatsache) zur nochmaligen Angabe vor Gericht verhalten werden? ‚nur dann …, wenn der betreibende Gläubiger glaubhaft macht, dass sich seither die Sachlage … geändert hat‘ (Wertung): notwendige Bedingung, erfüllt ‚nicht geregelt‘. Bei einem anderen Gläubiger oder Anspruch sagt Abs 2 nichts.
    * @key p279a/t1/satz3 -/
def nochmals279a (derselbe : Bool) (geaendertGlaubhaft : Wertung) : Ausgang :=
  if derselbe then notwendigeBedingung geaendertGlaubhaft else .nichtGeregelt

/-- **§ 279a Satz 4 (Voraussetzung):** Steht die Exekution hinsichtlich der nicht vorgefundenen Sachen still? Wenn ‚dadurch‘ nicht festgestellt werden kann, wo sich die Sachen befinden (Tatsache), oder der Verpflichtete unter Mitnahme der Sachen verzogen ist (Tatsache) und das Vollstreckungsorgan durch zumutbare Erhebungen seinen Aufenthalt nicht in Erfahrung bringen kann (Wertung, ob es ihn in Erfahrung bringen kann).
    * @key p279a/t1/satz4 -/
def stillstand279a (festgestellt verzogen : Bool) (aufenthaltErmittelbar : Wertung) : Wertung :=
  (Wertung.ofBool !festgestellt).oder ((Wertung.ofBool verzogen).und (Wertung.nicht aufenthaltErmittelbar))

/-- **§ 279a Satz 4:** Darf die Exekution hinsichtlich der nicht vorgefundenen Sachen fortgesetzt werden? ‚erst …, sobald der Gläubiger bekannt gibt, wo sich diese Gegenstände befinden‘ (Tatsache): notwendige Bedingung, solange der Stillstand (`stillstand279a`) besteht; ohne Bekanntgabe `ausgeschlossen`, mit ihr ‚nicht geregelt‘ (ob dann fortzusetzen ist, sagen andere Bestimmungen). Ohne Stillstand oder ohne die Voraussetzung des Satzes 1 sagt Satz 4 nichts.
    * @key p279a/t1/satz4 -/
def fortsetzung279a (anlass : Anlass279a) (vorgefunden festgestellt verzogen : Bool) (aufenthaltErmittelbar : Wertung)
    (bekanntgegeben : Bool) : Ausgang :=
  if !nichtVorgefunden279a anlass vorgefunden || bekanntgegeben then .nichtGeregelt
  else ausschlussWenn (stillstand279a festgestellt verzogen aufenthaltErmittelbar)

/-- **§ 279a Satz 5 mit § 249b Abs 1:** Hat der, der vollzieht, dem betreibenden Gläubiger den Stillstand nach Satz 4 mitzuteilen? Unter der Voraussetzung des Satzes 1 und beim Stillstand (`stillstand279a`): das Vollstreckungsorgan `besteht` (offen `offen`), für die anderen über `Fahrnis249.regel249b`; sonst sagt Satz 5 nichts.
    * @key p279a/t1/satz5 -/
def mitteilung279a (v : Vollzieher249b) (anlass : Anlass279a) (vorgefunden festgestellt verzogen : Bool) (aufenthaltErmittelbar : Wertung) :
    Ausgang :=
  if nichtVorgefunden279a anlass vorgefunden then regel249b v (folgeWenn (stillstand279a festgestellt verzogen aufenthaltErmittelbar))
  else .nichtGeregelt

/-! ## Sätze -/

/-- Der Gerichtsvollzieher als Vollstreckungsorgan. -/
def musterGv277b : Vollzieher249b := .organ .gerichtsvollzieher .nein .nein

/-- **§ 279 Abs 1 (Erlös, Beispiel):** Zugeschlagen um 300 und 200 Euro, dazu ein unverkaufter, ein nicht vorgefundener und ein abgebrochener Gegenstand: Erlös 500 Euro. -/
theorem erloes279_beispiel :
    erloes279 [.zugeschlagen 30000, .unverkauft, .nichtVorgefunden, .abgebrochen, .zugeschlagen 20000] = 50000 := by decide

/-- **§ 277b Satz 1 (Beispiele):** Im Internet vor dem ersten Gebot bei jeder Einstellung abzubrechen; danach nur bei einem Widerspruch Dritter (§ 37), beim Abstehen nach § 39 Abs 1 Z 6 nicht mehr. Ohne Einstellung oder Aufschiebung und am Ort der Gegenstände sagt § 277b nichts. -/
theorem abbruch277b_beispiele :
    abbruch277b (.internet .justizAuktion) (some (.p39 .z6)) false = .besteht ∧
    abbruch277b (.internet .justizAuktion) (some (.p39 .z6)) true = .ausgeschlossen ∧
    abbruch277b (.internet .andere) (some .p37) true = .besteht ∧
    abbruch277b (.internet .andere) (some .p157) true = .ausgeschlossen ∧
    abbruch277b (.internet .andere) none false = .nichtGeregelt ∧
    abbruch277b .ortDerGegenstaende (some .p37) false = .nichtGeregelt := by decide

/-- **§ 277b Satz 1:** Für alle Plattformen und Gründe: vor dem ersten Gebot ist abzubrechen, und danach ist die Frage stets entschieden (nie ‚nicht geregelt‘). -/
theorem abbruch277b_internet (p : Versteigerungsort274.Plattform274) (g : Grund150) :
    abbruch277b (.internet p) (some g) false = .besteht ∧ abbruch277b (.internet p) (some g) true ≠ .nichtGeregelt := by
  constructor
  · rfl
  · cases g <;> simp [abbruch277b]

/-- **§ 277b Satz 2 (Beispiele):** Auf einer anderen Plattform hat der Versteigerer dem Ersuchen des Gerichts zu entsprechen, solange abzubrechen ist; nach dem ersten Gebot ohne Widerspruch Dritter nicht; auf Justiz-Auktion.at gibt es keinen Versteigerer; ein sonstiger Ersuchender bindet ihn nicht. -/
theorem ersuchen277b_beispiele :
    ersuchen277b (.internet .andere) (some (.p39 .z6)) false .gericht true = .besteht ∧
    ersuchen277b (.internet .andere) (some .p37) true .vollstreckungsorgan true = .besteht ∧
    ersuchen277b (.internet .andere) (some (.p39 .z6)) true .gericht true = .nichtGeregelt ∧
    ersuchen277b (.internet .justizAuktion) (some .p37) false .gericht true = .nichtGeregelt ∧
    ersuchen277b (.internet .andere) (some .p37) false .sonstiger true = .nichtGeregelt ∧
    ersuchen277b (.internet .andere) (some .p37) false .gericht false = .nichtGeregelt := by decide

/-- **§ 277b Satz 2 mit Satz 1:** Für alle Eingaben: hat der Versteigerer dem Ersuchen zu entsprechen, so ist die Versteigerung nach Satz 1 abzubrechen. -/
theorem ersuchen277b_nur_bei_abbruch (o : Ort274) (grund : Option Grund150) (gebot : Bool) (e : Ersuchender277b) (ersucht : Bool) :
    ersuchen277b o grund gebot e ersucht = .besteht → abbruch277b o grund gebot = .besteht := by
  unfold ersuchen277b
  split
  · cases h : abbruch277b o grund gebot <;> simp
  · simp

/-- **§ 278 Abs 1 (Beispiele):** Im Versteigerungshaus bei einem Gegenstand von großem Wert eine Zahlungsfrist; bei einem anderen Gegenstand nur Barzahlung; ein technisches Gerät ohne großen Wert ist nur in der Lesart der Z 1 und 2 einer nach § 274 Abs 2 (zusammen `offen`); am Ort der Gegenstände nur Barzahlung; im Internet gilt § 281a. Bestätigung auf Verlangen. -/
theorem zahlungsfrist278_beispiele :
    zahlungsfrist278 .versteigerungshaus .anderer .ja = .besteht ∧
    zahlungsfrist278 .auktionshalle .anderer .nein = .ausgeschlossen ∧
    zahlungsfristNach278 .nurZ2 .auktionshalle .technischesGeraet .nein = .ausgeschlossen ∧
    zahlungsfristNach278 .z1UndZ2 .auktionshalle .technischesGeraet .nein = .besteht ∧
    zahlungsfrist278 .auktionshalle .technischesGeraet .nein = .offen ∧
    zahlungsfrist278 .versteigerungshaus .anderer .offen = .offen ∧
    zahlungsfrist278 .ortDerGegenstaende .anderer .ja = .ausgeschlossen ∧
    zahlungsfrist278 (.internet .justizAuktion) .anderer .ja = .nichtGeregelt ∧
    bestaetigung278 true = .besteht ∧ bestaetigung278 false = .nichtGeregelt := by decide

/-- **§ 278 Abs 1 Satz 2:** Für alle Gegenstände und Wertungen: am Ort der Gegenstände und an anderen Orten wird nur gegen Barzahlung verkauft. -/
theorem zahlungsfrist278_bar (g : Gegenstand259) (w : Wertung) :
    zahlungsfrist278 .ortDerGegenstaende g w = .ausgeschlossen ∧ zahlungsfrist278 .anderer g w = .ausgeschlossen := by
  constructor <;> rfl

/-- **§ 278 Abs 2 Satz 1 (Grenze):** Meistbot 100 Euro: gezahlt 100 Euro, die Übergabe ist nicht ausgeschlossen; 99,99 Euro: ausgeschlossen; 100,01 Euro oder Meistbot null: unmöglich. -/
theorem uebergabe278_grenze :
    uebergabe278 10000 10000 = some .nichtGeregelt ∧ uebergabe278 10000 9999 = some .ausgeschlossen ∧
    uebergabe278 10000 10001 = none ∧ uebergabe278 0 0 = none := by decide

/-- **§ 278 Abs 2 Satz 2 (Feiertag):** Bezahlung in der Auktionshalle am Montag, 7. Dezember 2026: der folgende Tag ist der 8. Dezember (Feiertag); das Ende rückt auf den 9. 12.: am 8. und 9. 12. nicht säumig, ab 10. 12. säumig. Am Ort der Gegenstände am Tag der Bezahlung nach der Wertung ‚sofort‘, am Tag danach säumig. Weggebracht oder im Internet: ‚nicht geregelt‘; Tag vor der Bezahlung: unmöglich. -/
theorem saeumig278_feiertag :
    saeumig278 kalender2026 .auktionshalle (kt 2026 12 7) (kt 2026 12 7) false .nein = some .nichtGeregelt ∧
    saeumig278 kalender2026 .auktionshalle (kt 2026 12 7) (kt 2026 12 8) false .nein = some .nichtGeregelt ∧
    saeumig278 kalender2026 .auktionshalle (kt 2026 12 7) (kt 2026 12 9) false .nein = some .nichtGeregelt ∧
    saeumig278 kalender2026 .versteigerungshaus (kt 2026 12 7) (kt 2026 12 10) false .nein = some .besteht ∧
    saeumig278 kalender2026 .ortDerGegenstaende (kt 2026 12 7) (kt 2026 12 7) false .ja = some .nichtGeregelt ∧
    saeumig278 kalender2026 .ortDerGegenstaende (kt 2026 12 7) (kt 2026 12 7) false .nein = some .besteht ∧
    saeumig278 kalender2026 .ortDerGegenstaende (kt 2026 12 7) (kt 2026 12 8) false .ja = some .besteht ∧
    saeumig278 kalender2026 .auktionshalle (kt 2026 12 7) (kt 2026 12 10) true .nein = some .nichtGeregelt ∧
    saeumig278 kalender2026 (.internet .andere) (kt 2026 12 7) (kt 2026 12 10) false .nein = some .nichtGeregelt ∧
    saeumig278 kalender2026 .auktionshalle (kt 2026 12 7) (kt 2026 12 6) false .nein = none := by decide

/-- **§ 278 Abs 2 Satz 2 (Werktag, Samstag, Karfreitag):** Bezahlung am Montag, 14. 12. 2026: am 15. 12. nicht säumig, am 16. 12. säumig. Bezahlung am Freitag, 11. 12.: der folgende Tag ist ein Samstag, das Ende rückt auf Montag, 14. 12.; am 15. 12. säumig. Bezahlung am Donnerstag, 2. 4. 2026: der folgende Tag ist der Karfreitag; am Dienstag nach Ostern, 7. 4., `offen`, am 8. 4. säumig. -/
theorem saeumig278_werktag_karfreitag :
    saeumig278 kalender2026 .auktionshalle (kt 2026 12 14) (kt 2026 12 15) false .nein = some .nichtGeregelt ∧
    saeumig278 kalender2026 .auktionshalle (kt 2026 12 14) (kt 2026 12 16) false .nein = some .besteht ∧
    saeumig278 kalender2026 .auktionshalle (kt 2026 12 11) (kt 2026 12 14) false .nein = some .nichtGeregelt ∧
    saeumig278 kalender2026 .auktionshalle (kt 2026 12 11) (kt 2026 12 15) false .nein = some .besteht ∧
    saeumig278 kalender2026 .auktionshalle (kt 2026 4 2) (kt 2026 4 7) false .nein = some .offen ∧
    saeumig278 kalender2026 .auktionshalle (kt 2026 4 2) (kt 2026 4 8) false .nein = some .besteht := by decide

/-- **§ 278 Abs 2 Satz 3 (Feiertag und Lesarten):** Zuschlag in der Auktionshalle am Dienstag, 8. September 2026, Bezahlung am 9. September. Ab dem Zuschlag fallen die drei Monate auf den 8. Dezember (Feiertag) und enden am 9., ab der Bezahlung enden sie ebenfalls am 9. Dezember. Am 8. und 9. 12. noch nicht zu verwerten; am 10. 12. zu verwerten. Im Versteigerungshaus am 10. 12. nur in der Lesart ‚jeder Ort‘ (zusammen `offen`). Bezahlung und Tag am Tag des Zuschlags: noch nichts. Weggebracht: ‚nicht geregelt‘; Bezahlung vor dem Zuschlag: unmöglich. -/
theorem verwertung278_feiertag :
    verwertung278 kalender2026 .auktionshalle (kt 2026 9 8) (kt 2026 9 9) (kt 2026 12 8) false = some .nichtGeregelt ∧
    verwertungNach278 .abZuschlag .nurAuktionshalle kalender2026 .auktionshalle (kt 2026 9 8) (kt 2026 9 9) (kt 2026 12 9) false =
      some .nichtGeregelt ∧
    verwertungNach278 .abBezahlung .nurAuktionshalle kalender2026 .auktionshalle (kt 2026 9 8) (kt 2026 9 9) (kt 2026 12 9) false =
      some .nichtGeregelt ∧
    verwertung278 kalender2026 .auktionshalle (kt 2026 9 8) (kt 2026 9 9) (kt 2026 12 9) false = some .nichtGeregelt ∧
    verwertung278 kalender2026 .auktionshalle (kt 2026 9 8) (kt 2026 9 9) (kt 2026 12 10) false = some .besteht ∧
    verwertungNach278 .abBezahlung .jederOrt kalender2026 .versteigerungshaus (kt 2026 9 8) (kt 2026 9 9) (kt 2026 12 10) false =
      some .besteht ∧
    verwertung278 kalender2026 .versteigerungshaus (kt 2026 9 8) (kt 2026 9 9) (kt 2026 12 10) false = some .offen ∧
    verwertung278 kalender2026 .versteigerungshaus (kt 2026 9 8) (kt 2026 9 9) (kt 2026 12 9) false = some .nichtGeregelt ∧
    verwertung278 kalender2026 .auktionshalle (kt 2026 9 8) (kt 2026 9 8) (kt 2026 9 8) false = some .nichtGeregelt ∧
    verwertung278 kalender2026 .auktionshalle (kt 2026 9 8) (kt 2026 9 9) (kt 2026 12 10) true = some .nichtGeregelt ∧
    verwertung278 kalender2026 (.internet .andere) (kt 2026 9 8) (kt 2026 9 9) (kt 2026 12 10) false = some .nichtGeregelt ∧
    verwertung278 kalender2026 .auktionshalle (kt 2026 9 8) (kt 2026 9 7) (kt 2026 12 10) false = none := by decide

/-- **§ 278 Abs 2 Satz 3 (Karfreitag):** Zuschlag und Bezahlung in der Auktionshalle am 3. Jänner 2026: die drei Monate enden am Karfreitag, 3. 4. 2026; am 3. 4. noch nicht zu verwerten, am 7. 4. `offen`, am 8. 4. zu verwerten. -/
theorem verwertung278_karfreitag :
    verwertung278 kalender2026 .auktionshalle (kt 2026 1 3) (kt 2026 1 3) (kt 2026 4 3) false = some .nichtGeregelt ∧
    verwertung278 kalender2026 .auktionshalle (kt 2026 1 3) (kt 2026 1 3) (kt 2026 4 7) false = some .offen ∧
    verwertung278 kalender2026 .auktionshalle (kt 2026 1 3) (kt 2026 1 3) (kt 2026 4 8) false = some .besteht := by decide

/-- **§ 278 Abs 2 Satz 4 und 5:** Für alle Lesarten und Beträge: die Verwendung verteilt genau den Erlös, deckt Gerichtskosten und Lagerzins höchstens bis zu ihrer Höhe, und der Mehrerlös ist in beiden Lesarten gleich. -/
theorem verwendung278_summe (l : LesartDeckung278) (erloes gk lz : Nat) :
    (verwendung278 l erloes gk lz).gerichtskosten + (verwendung278 l erloes gk lz).lagerzins +
      (verwendung278 l erloes gk lz).mehrerloes = erloes ∧
    (verwendung278 l erloes gk lz).gerichtskosten ≤ gk ∧ (verwendung278 l erloes gk lz).lagerzins ≤ lz ∧
    (verwendung278 l erloes gk lz).mehrerloes = (verwendung278 .gerichtskostenZuerst erloes gk lz).mehrerloes := by
  by_cases h1 : erloes ≤ gk <;> by_cases h2 : erloes - gk ≤ lz <;> by_cases h3 : erloes ≤ lz <;>
    by_cases h4 : erloes - lz ≤ gk <;> cases l <;> simp [verwendung278, Nat.min_def, h1, h2, h3, h4] <;> omega

/-- **§ 278 Abs 2 Satz 4 und 5 (Beispiele):** Erlös 100 Euro, Gerichtskosten 30, Lagerzins 50 Euro: Mehrerlös 20 Euro. Erlös 60 Euro: je nach Lesart 30 und 30 oder 10 und 50 Euro, kein Mehrerlös. -/
theorem verwendung278_beispiele :
    verwendung278 .gerichtskostenZuerst 10000 3000 5000 = ⟨3000, 5000, 2000⟩ ∧
    verwendung278 .lagerzinsZuerst 10000 3000 5000 = ⟨3000, 5000, 2000⟩ ∧
    verwendung278 .gerichtskostenZuerst 6000 3000 5000 = ⟨3000, 3000, 0⟩ ∧
    verwendung278 .lagerzinsZuerst 6000 3000 5000 = ⟨1000, 5000, 0⟩ := by decide

/-- **§ 278 Abs 3 Satz 1 (Beispiele):** Aufgefordert und nicht unverzüglich erlegt: säumig; nicht aufgefordert und bis zum Schluss erlegt: nicht. Säumig und tunlich: Weiterführen möglich, kein neuer Termin; nicht tunlich: neuer Termin; mit Zahlungsfrist oder im Internet sagt Satz 1 nichts. -/
theorem folge278_beispiele :
    nichtErlegt278 true .nein true = .ja ∧ nichtErlegt278 false .nein true = .nein ∧ nichtErlegt278 false .ja false = .ja ∧
    folge278 .auktionshalle false .ja .ja .weiterfuehren = .besteht ∧
    folge278 .auktionshalle false .ja .ja .neuerTermin = .nichtGeregelt ∧
    folge278 .ortDerGegenstaende false .ja .nein .neuerTermin = .besteht ∧
    folge278 .ortDerGegenstaende false .ja .offen .neuerTermin = .offen ∧
    folge278 .ortDerGegenstaende false .nein .nein .neuerTermin = .nichtGeregelt ∧
    folge278 .versteigerungshaus true .ja .nein .neuerTermin = .nichtGeregelt ∧
    folge278 (.internet .justizAuktion) false .ja .nein .neuerTermin = .nichtGeregelt := by decide

/-- **§ 278 Abs 3 Satz 1 (‚sonst‘):** Für alle Orte und Wertungen: Weiterführen und neuer Termin bestehen nie zugleich. -/
theorem folge278_nie_beide (o : Ort274) (frist : Bool) (n t : Wertung) :
    ¬ (folge278 o frist n t .weiterfuehren = .besteht ∧ folge278 o frist n t .neuerTermin = .besteht) := by
  cases o <;> cases frist <;> cases n <;> cases t <;> simp [folge278, folgeWenn, Wertung.und, Wertung.nicht]

/-- **§ 278 Abs 3 Satz 2 und 3 (Beispiele):** Der säumige Meistbietende wird nicht zugelassen. Meistbot 500 Euro, neu 400 Euro: Ausfall 100 Euro; neu 600 Euro: kein Ausfall, kein Anspruch auf den Mehrerlös; neu null: unmöglich. Ausfall 100 Euro, erlegt 40 Euro: nach Rechtskraft Exekution; alles erlegt: nichts hereinzubringen; ein Cent fehlt: Exekution. -/
theorem ausfall278_beispiele :
    zulassung278 true = .ausgeschlossen ∧ zulassung278 false = .nichtGeregelt ∧
    ausfall278 50000 40000 = some 10000 ∧ ausfall278 50000 60000 = some 0 ∧
    Wiederversteigerung205.mehrbetrag206 50000 60000 = .ausgeschlossen ∧ ausfall278 50000 0 = none ∧
    hereinbringung278 true 10000 4000 .betreibenderGlaeubiger = .besteht ∧
    hereinbringung278 false 10000 4000 .betreibenderGlaeubiger = .nichtGeregelt ∧
    hereinbringung278 true 10000 10000 .gewiesen = .nichtGeregelt ∧
    hereinbringung278 true 10000 9999 .gewiesen = .besteht := by decide

/-- **§ 278 Abs 3 Satz 2:** Für alle Meistbote: der Ausfall übersteigt nie das erste Meistbot. -/
theorem ausfall278_hoechstens (erstes neues x : Nat) : ausfall278 erstes neues = some x → x ≤ erstes := by
  intro h
  simp [ausfall278, Wiederversteigerung205.ausfall206] at h
  omega

/-- **§ 278a Satz 1 mit § 85 Abs 2 (Beispiele):** Schätzwert 100 Euro, geringstes Gebot 50 Euro. Anbote 60, 80 und 70 Euro: der zweite Bieter erhält den Zuschlag, der erste nicht; vor Ablauf nichts. Höchstes Anbot 49,99 Euro: ausgeschlossen; genau 50 Euro: Zuschlag. Gleich hohe höchste Anbote: `offen`. Nicht geschätzt: `offen`. In der Auktionshalle nichts. Keine Bieter, Bieter außerhalb, Anbot null: unmöglich. -/
theorem zuschlag278a_beispiele :
    zuschlag278a (.internet .justizAuktion) true .sonstige (some 10000) [6000, 8000, 7000] 1 = some .besteht ∧
    zuschlag278a (.internet .justizAuktion) true .sonstige (some 10000) [6000, 8000, 7000] 0 = some .nichtGeregelt ∧
    zuschlag278a (.internet .justizAuktion) false .sonstige (some 10000) [6000, 8000, 7000] 1 = some .nichtGeregelt ∧
    zuschlag278a (.internet .andere) true .sonstige (some 10000) [4000, 4999] 1 = some .ausgeschlossen ∧
    zuschlag278a (.internet .andere) true .sonstige (some 10000) [5000] 0 = some .besteht ∧
    zuschlag278a (.internet .andere) true .sonstige (some 10000) [8000, 8000] 0 = some .offen ∧
    zuschlag278a (.internet .andere) true .sonstige none [8000] 0 = some .offen ∧
    zuschlag278a .auktionshalle true .sonstige (some 10000) [8000] 0 = some .nichtGeregelt ∧
    zuschlag278a (.internet .andere) true .sonstige (some 10000) [] 0 = none ∧
    zuschlag278a (.internet .andere) true .sonstige (some 10000) [8000] 1 = none ∧
    zuschlag278a (.internet .andere) true .sonstige (some 10000) [0, 8000] 1 = none := by decide

/-- **§ 278a Satz 1 und 2 (Ergebnis, Grenze):** Schätzwert 100 Euro: ein höchstes Anbot von 50 Euro wird zugeschlagen, 49,99 Euro bleibt unverkauft, ohne Anbot unverkauft; Goldsache mit Metallwert 70 Euro: 60 Euro bleibt unverkauft. Schätzwert null oder Anbot null: unmöglich. Verständigung nur des Erstehers. -/
theorem ergebnis278a_grenze :
    ergebnis278a .sonstige 10000 [3000, 5000] = some (.zugeschlagen 5000) ∧
    ergebnis278a .sonstige 10000 [4999] = some .unverkauft ∧
    ergebnis278a .sonstige 10000 [] = some .unverkauft ∧
    ergebnis278a (.goldSilber 7000) 10000 [6000] = some .unverkauft ∧
    ergebnis278a .sonstige 0 [5000] = none ∧ ergebnis278a .sonstige 10000 [0] = none ∧
    verstaendigung278a true = .besteht ∧ verstaendigung278a false = .nichtGeregelt := by decide

/-- **§ 278a Satz 1 mit § 85 Abs 2:** Für alle Sachen, Schätzwerte und Anbote: wird zugeschlagen, so erreicht das Meistbot das geringste Gebot. -/
theorem ergebnis278a_geringstes (s : Sache85) (w : Nat) (anbote : List Nat) (m : Nat) :
    ergebnis278a s w anbote = some (.zugeschlagen m) → Versteigerung84a.geringstesHoechstens85 s w m = true := by
  intro h
  simp only [ergebnis278a] at h
  split at h
  · simp at h
  · split at h
    · rename_i h2
      simp only [Option.some.injEq, Ergebnis278.zugeschlagen.injEq] at h
      subst h
      simp only [Bool.and_eq_true] at h2
      exact h2.2
    · simp at h

/-- **§ 279 Abs 1 (Grenze):** Forderungen 600 und 300 Euro, Nebengebühren und Kosten je 50 Euro: zugeschlagen um 700 und 300 Euro (ein Gegenstand unverkauft): zu schließen; 700 und 299,99 Euro: Abs 1 sagt nichts. Im Internet nicht anzuwenden. Kein Gläubiger oder Forderung null: unmöglich. -/
theorem schluss279_grenze :
    schluss279 .auktionshalle [.zugeschlagen 70000, .unverkauft, .zugeschlagen 30000] [60000, 30000] 5000 5000 = some .besteht ∧
    schluss279 .ortDerGegenstaende [.zugeschlagen 70000, .zugeschlagen 29999] [60000, 30000] 5000 5000 = some .nichtGeregelt ∧
    schluss279 (.internet .justizAuktion) [.zugeschlagen 70000, .zugeschlagen 30000] [60000, 30000] 5000 5000 = some .ausgeschlossen ∧
    schluss279 .auktionshalle [.zugeschlagen 70000] [] 5000 5000 = none ∧
    schluss279 .auktionshalle [.zugeschlagen 70000] [60000, 0] 5000 5000 = none := by decide

/-- **§ 279 Abs 1 mit § 277 Abs 2:** Für alle Plattformen und Eingaben: im Internet wird die Versteigerung nie nach § 279 Abs 1 geschlossen. -/
theorem schluss279_internet (p : Versteigerungsort274.Plattform274) (e : List Ergebnis278) (f : List Nat) (n k : Nat) :
    schluss279 (.internet p) e f n k ≠ some .besteht := by
  unfold schluss279
  split <;> simp [Durchfuehrung276.anwendung279_277]

/-- **OGH RS0003744 zu § 279 (Sichten), Spannung:** Nach zwei Aufforderungen ohne Anbot ist der Schluss nach der Rechtsprechung zu verkünden, nach dem Wortlaut sagt § 279 nichts (zusammen `offen`); nach einer Aufforderung oder mit Anbot sagen beide nichts. -/
theorem schlussAusbietung279_sichten :
    schlussAusbietung279 .rechtsprechung 2 false = .besteht ∧ schlussAusbietung279 .wortlaut 2 false = .nichtGeregelt ∧
    beide5b (schlussAusbietung279 .wortlaut 2 false) (schlussAusbietung279 .rechtsprechung 2 false) = .offen ∧
    schlussAusbietung279 .rechtsprechung 1 false = .nichtGeregelt ∧
    schlussAusbietung279 .rechtsprechung 3 true = .nichtGeregelt := by decide

/-- **§ 279 Abs 2 mit § 194 Abs 1:** Für alle Angaben des § 194 Abs 1: in das Protokoll nach § 279 gehören genau die der Z 1 und 2. -/
theorem angabe279_z1_z2 (a : Angabe194) : angabe279 (.protokoll194 a) = .besteht ↔ (a = .namen ∨ a = .zeiten) := by
  cases a <;> decide

/-- **§ 279 Abs 2 (Beispiele):** Ohne Angaben fehlen Namen, Zeiten, Ausrufspreise, Meistbote und Käufer; die Bieter (§ 194 Abs 1 Z 3) verlangt § 279 nicht, § 194 schon. -/
theorem fehlend279_beispiele :
    fehlend279 [] = [.protokoll194 .namen, .protokoll194 .zeiten, .ausrufspreise, .meistbote, .kaeufer] ∧
    fehlend279 [.protokoll194 .namen, .protokoll194 .zeiten, .ausrufspreise, .meistbote] = [.kaeufer] ∧
    angabe279 (.protokoll194 .bieter) = .nichtGeregelt ∧ Protokoll193.angabe194 false .bieter = .besteht ∧
    angabe279 .andere = .nichtGeregelt := by decide

/-- **§ 279a Satz 1 bis 3 (Beispiele):** Bei der Versteigerung nicht vorgefunden: Angabe vor Gericht und vor dem Gerichtsvollzieher, nicht vor einem Nicht-Bediensteten; vorgefunden oder anderer Anlass: nichts. Aufforderung durch den Gerichtsvollzieher. Belehrung und Einsicht, kein Formular. Vorführung und Haft wie § 48; nochmalige Angabe nur bei glaubhafter Änderung. -/
theorem angabe279a_beispiele :
    angabe279a .gericht .versteigerung false = .besteht ∧
    angabe279a (.organ .gerichtsvollzieher .nein .nein) .ueberstellung false = .besteht ∧
    angabe279a (.organ .keinGerichtsbediensteter .ja .ja) .ueberstellung false = .nichtGeregelt ∧
    angabe279a .gericht .versteigerung true = .nichtGeregelt ∧
    angabe279a .gericht .anderer false = .nichtGeregelt ∧
    aufforderung279a musterGv277b .versteigerung false = .besteht ∧
    aufforderung279a (.verwalter .ja) .versteigerung false = .nichtGeregelt ∧
    aufforderung279a musterGv277b .versteigerung true = .nichtGeregelt ∧
    schritt279a .gericht .versteigerung false .belehrung = .besteht ∧
    schritt279a .gericht .versteigerung false .einsicht = .besteht ∧
    schritt279a .gericht .versteigerung false .formular = .nichtGeregelt ∧
    schritt279a .gericht .versteigerung true .belehrung = .nichtGeregelt ∧
    vorfuehrung279a .versteigerung false true false .nein = .besteht ∧
    vorfuehrung279a .anderer false true false .nein = .nichtGeregelt ∧
    haft279a .ueberstellung false true true .ja = .besteht ∧
    haft279a .ueberstellung true true true .ja = .nichtGeregelt ∧
    nochmals279a true .nein = .ausgeschlossen ∧ nochmals279a true .ja = .nichtGeregelt ∧
    nochmals279a false .nein = .nichtGeregelt := by decide

/-- **§ 279a Satz 4 und 5 (Beispiele):** Nicht festgestellt und nicht bekannt gegeben: keine Fortsetzung; bekannt gegeben: ‚nicht geregelt‘. Festgestellt, aber verzogen und der Aufenthalt nicht ermittelbar: keine Fortsetzung; ermittelbar: nichts; offen: `offen`. Mitteilung an den Gläubiger beim Stillstand. -/
theorem fortsetzung279a_beispiele :
    fortsetzung279a .versteigerung false false false .ja false = .ausgeschlossen ∧
    fortsetzung279a .versteigerung false false false .ja true = .nichtGeregelt ∧
    fortsetzung279a .ueberstellung false true true .nein false = .ausgeschlossen ∧
    fortsetzung279a .ueberstellung false true true .ja false = .nichtGeregelt ∧
    fortsetzung279a .ueberstellung false true true .offen false = .offen ∧
    fortsetzung279a .ueberstellung false true false .nein false = .nichtGeregelt ∧
    fortsetzung279a .anderer false false false .ja false = .nichtGeregelt ∧
    mitteilung279a musterGv277b .versteigerung false false false .ja = .besteht ∧
    mitteilung279a musterGv277b .versteigerung false true false .nein = .nichtGeregelt ∧
    mitteilung279a musterGv277b .versteigerung true false false .ja = .nichtGeregelt := by decide

/-- **§ 279a Satz 4:** Für alle Umstände des Umzugs: kann nicht festgestellt werden, wo die Sachen sind, und hat der Gläubiger nichts bekannt gegeben, wird nicht fortgesetzt. -/
theorem fortsetzung279a_gesperrt (a : Anlass279a) (verzogen : Bool) (w : Wertung) (h : a ≠ .anderer) :
    fortsetzung279a a false false verzogen w false = .ausgeschlossen := by
  cases a <;> cases verzogen <;> cases w <;> simp_all [fortsetzung279a, nichtVorgefunden279a, stillstand279a, ausschlussWenn,
    Wertung.oder, Wertung.ofBool]

end AustrianLawLean.EO.Abbruch277b
