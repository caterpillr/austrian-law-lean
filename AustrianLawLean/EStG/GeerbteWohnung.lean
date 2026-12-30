import AustrianLawLean.EStG.Immobilienertragsteuer
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Richtlinie

/-!
# Hauptwohnsitzbefreiung beim Verkauf einer geerbten Wohnung: zählt die Besitzzeit des Erblassers? (EStG 1988 § 30 Abs 1 und 2 Z 1, § 124b Z 215)

Fassung: RIS, Einkommensteuergesetz 1988 (Gesetzesnummer 10004570). § 30 bis 31. 3. 2012: `NOR40124303`
(abgefragt mit `--datum 2012-03-31`); § 30 seit 1. 4. 2012, geltende Fassung am 30. Dezember 2026:
`NOR40279891`; § 124b (Übergangsrecht): `NOR40282710`. Materialien: Regierungsvorlage 1680 der
Beilagen XXIV. GP (1. Stabilitätsgesetz 2012), Erläuterungen, im Original auf parlament.gv.at gelesen.
Zitate ohne Änderungsvermerk wurden am 6. Dezember 2026 gelesen, damals: § 124b `NOR40280839`.

Zitate (alle wörtlich):
* **§ 30 Abs 2 Z 1 EStG 1988 (bis 31. 3. 2012, `NOR40124303`):** „1. Eigenheimen oder Eigentumswohnungen samt Grund und
  Boden (§ 18 Abs. 1 Z 3 lit. b), wenn sie dem Veräußerer seit der Anschaffung (im Falle des unentgeltlichen
  Erwerbes unter Lebenden seit dem unentgeltlichen Erwerb) und mindestens seit zwei Jahren durchgehend als
  Hauptwohnsitz gedient haben. Im Falle eines Erwerbes von Todes wegen sind für die Fristenberechnung die
  Besitzzeiten zusammenzurechnen. Im Falle eines unentgeltlichen Erwerbes unter Lebenden gilt dies nur dann,
  wenn der Erwerber und der Rechtsvorgänger gemeinsam seit der Anschaffung ununterbrochen die Voraussetzung
  des Hauptwohnsitzes erfüllen.“
* **§ 30 Abs 1 Satz 3 EStG 1988 (seit 1. 4. 2012, `NOR40279891`):** „Bei unentgeltlich erworbenen Grundstücken ist
  auf den Anschaffungszeitpunkt des Rechtsvorgängers abzustellen.“
* **§ 30 Abs 2 Z 1 EStG 1988 (seit 1. 4. 2012):** „(2) Von der Besteuerung ausgenommen sind die Einkünfte: 1. Aus
  der Veräußerung von Eigenheimen oder Eigentumswohnungen samt Grund und Boden (§ 18 Abs. 1 Z 3 lit. b), wenn
  sie dem Veräußerer a) ab der Anschaffung oder Herstellung (Fertigstellung) bis zur Veräußerung für
  mindestens zwei Jahre durchgehend als Hauptwohnsitz gedient haben und der Hauptwohnsitz aufgegeben wird oder
  b) innerhalb der letzten zehn Jahre vor der Veräußerung mindestens fünf Jahre durchgehend als Hauptwohnsitz
  gedient haben und der Hauptwohnsitz aufgegeben wird.“
* **§ 124b Z 215 EStG 1988:** „§§ 3 Abs. 1 Z 33, 4 Abs. 3a, 20 Abs. 2, 29 Z 2, 30, 30a, 31 und § 98 Abs. 1 Z 7,
  jeweils in der Fassung des 1. Stabilitätsgesetzes 2012, BGBl. I Nr. 22/2012, treten mit 1. April 2012 in
  Kraft und sind erstmals für Veräußerungen nach dem 31. März 2012 anzuwenden“
* **ErläutRV 1680 BlgNR XXIV. GP (zu § 30 Abs 2):** „Von der Besteuerung ausgenommen sind wie bisher Eigenheime
  und Eigentumswohnungen samt Grund und Boden (§ 18 Abs. 1 Z 3 lit. b), die zwischen Anschaffung und
  Veräußerung durchgehend für mindestens zwei Jahre den Hauptwohnsitz des Veräußerers darstellen.“ Und:
  „Unentgeltliche Übertragungen stellen keine ertragsteuerlich relevanten Übertragungsvorgänge von
  Grundstücken dar und lösen daher keine Steuerpflicht aus. Im Falle des unentgeltlichen Erwerbes ist aber im
  Falle einer späteren Veräußerung auf den Anschaffungszeitpunkt und die Anschaffungs- bzw.
  Herstellungskosten des Rechtsvorgängers abzustellen.“ Die Erläuterungen sagen nichts ausdrücklich dazu, ob
  der Satz über die Zusammenrechnung der Besitzzeiten bei Erwerb von Todes wegen bewusst entfallen ist.

Quelle der Gesetzestexte: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Richtlinie (Verwaltungspraxis, bindet kein Gericht):** EStR 2000 Rz 6639, 6642 und 6644 (BMF-Findok, Fassung 24 ab 21. 4. 2026,
GZ 2026-0.265.879; Abschnitte 22.4.3.1.4, 22.4.3.1.5 und 22.4.3.1.7, Kapitelfassung ab 6. 5. 2021; abgerufen am 13. 12. 2026) und, am
14. 12. 2026 dazugekommen, Rz 6632 und 6633 (Abschnitt 22.4.3.1.1, Kapitelfassung ab 13. 3. 2024), Rz 6641 (22.4.3.1.4) und Rz 6643
(22.4.3.1.6, Kapitelfassung ab 6. 5. 2021). Register `quellen/richtlinien/bmf-findok.json`, Ids `bmf-findok/estr-2000/rz-6639`, `…/rz-6642`,
`…/rz-6644`, `…/rz-6632`, `…/rz-6633`, `…/rz-6641` und `…/rz-6643` (im Lean-Code `stelleRz6639`, `stelleRz6642`, `stelleRz6644`,
`stelleRz6632`, `stelleRz6633`, `stelleRz6641`, `stelleRz6643`). Quelle: Bundesministerium für Finanzen, Findok. Die wörtlichen Zitate zur
Richtlinie unten stehen so im Register.

## Rechtsprechung

Abgefragt: `ris.py judikatur "EStG 1988 §30 Abs2 Z1" --gericht Vwgh` (20 Treffer) und `"EStG 1988 §30"` (220
Treffer, 50 gezeigt). **Keine Rechtssätze des VwGH zur Frage, ob die Besitzzeit oder die
Hauptwohnsitzzeit des Erblassers dem Erben zugerechnet wird.** Die gefundenen Rechtssätze betreffen die Größe
des Grundstücks (Ro 2025/13/0024: „üblicherweise als Bauplatz erforderlich“, bis zu 1.000 m²; Ro 2022/15/0020)
und andere Fragen. Die Einkommensteuerrichtlinien (EStR 2000) sind unten aus Findok im Original zitiert (Erlass, bindet kein Gericht).
* **BFG RV/7105679/2015 vom 22. 8. 2017** (Mietkauf; Revision zugelassen, Ausgang beim VwGH nicht geprüft):
  Das BFG verlangt für lit b wirtschaftliches Eigentum während der fünf Jahre. Zur Rolle des Rechtsvorgängers
  sagt es obiter: „In § 30 Abs. 1 EStG wird einerseits der Grundtatbestand geregelt und andererseits
  normiert: „Bei unentgeltlich erworbenen Grundstücken ist auf den Anschaffungszeitpunkt des
  Rechtsvorgängers abzustellen.“ Diese Aussage ist aber für den Grundtatbestand bedeutungslos. Sie kann nur
  eine Bedeutung für die Befreiungstatbestände des § 30 Abs. 2 Z 1 EStG haben. Für den Befreiungstatbestand
  der lit. a, welcher ausdrücklich „ab der Anschaffung“ enthält, ist die ggstdl. Aussage in § 30 Abs. 1 EStG
  jedenfalls von Belang.“ Der Fall betraf keinen Erbfall; die Aussage trägt die Entscheidung nicht.

* **Aufgabe des Hauptwohnsitzes, VwGH Ra 2022/13/0091 vom 22. 2. 2024** (Rechtssätze, Abfrage wie oben):
  »Voraussetzung für die Anwendbarkeit der Hauptwohnsitzbefreiung nach § 30 Abs. 2 Z 1 lit. a und lit. b EStG
  1988 ist die Aufgabe des Hauptwohnsitzes.« »dem Veräußerer für die Adaptierung bzw. Errichtung des neuen Hauptwohnsitzes eine angemessene Frist einzuräumen«, die „auch über ein Jahr hinausgehen“ kann (mit Verweis
  auf VwGH 1. 6. 2017, Ro 2015/15/0006); »jede Hauptwohnsitzaufgabe in der Zukunft (nach der Veräußerung)«
  erfüllt die Befreiung aber nicht schon. Das Modell kennt die Aufgabe nur als Wahrheitswert `aufgegeben`; die
  angemessene Frist ist Wertung des Einzelfalls und Eingabe.
* **Websuche (6. 12. 2026) zur Zurechnung der Erblasserzeit:** Auch in Entscheidungen des BFG (Findok) zu § 30
  Abs 2 Z 1 EStG, die nach „Erblasser“ und „Rechtsvorgänger“ durchsucht wurden (Mietkauf-Fälle, lit b: Eine
  Anschaffung ist nicht erforderlich), fand sich keine Entscheidung, die über die Zurechnung entscheidet.
* **EStR 2000 (Erlass des BMF, bindet kein Gericht), Issue 100, teilweise:** Im Original gelesen (Findok,
  EStR 2000, Richtlinie des BMF vom 6. 5. 2021, GZ 2021-0.103.726; Abschnitt 22.4.3.1.4 und 22.4.3.1.7, Abruf
  9. 12. 2026; am 13. 12. 2026 in Fassung 24 ab 21. 4. 2026 gegen das Register geprüft, siehe oben). Der Erlass nimmt zur Frage Stellung und folgt **Lesart B (`Lesart.nurErbe`), sogar enger**:
  * **Rz 6639:** „Da eine Anschaffung jedenfalls einen entgeltlichen Erwerb (siehe Rz 6623) erfordert, ergibt
    sich aus der Bezugnahme auf die Anschaffung auch, dass der 1. Tatbestand niemals bei einem unentgeltlichen
    Erwerb zur Anwendung kommen kann.“ Und: „Wurde das Eigenheim (die Eigentumswohnung) teilweise angeschafft
    bzw. hergestellt und teilweise unentgeltlich erworben, kann der 1. Tatbestand nur anteilig in Bezug auf den
    angeschafften bzw. hergestellten Teil zur Anwendung kommen.“ Abs 1 Satz 3 wird dort nicht erwähnt.
  * **Rz 6644:** „Das Hauptwohnsitzerfordernis muss für Veräußerungen ab 1.4.2012 vom Veräußerer selbst erfüllt
    worden sein. Die Hauptwohnsitzbefreiung ist damit nicht im Erb- oder Schenkungsweg übertragbar. Der 2.
    Tatbestand kann jedoch beim Rechtsnachfolger anwendbar sein, wenn er die Fünfjahresfrist unter Einrechnung
    der Zeiträume vor einem unentgeltlichen Erwerb (siehe Rz 6642) erfüllt.“ Beispiel dort: „K erbt die
    Eigentumswohnung der Eltern, aus der K bereits seit über fünf Jahren ausgezogen ist, und veräußert diese.
    Die Veräußerung ist nicht befreit. Wäre K innerhalb der letzten 10 Jahre mindestens fünf Jahre selbst
    Hauptwohnsitzer in dieser Wohnung (zB weil noch minderjährig), wäre die Befreiung anwendbar.“
  * **Rz 6642 (Fassung 2021):** zählt für lit b nur die eigene Hauptwohnsitznutzung des Veräußerers vor dem
    Eigentumserwerb (mit Verweis auf VwGH 24. 1. 2018, Ra 2017/13/0005); von einer Wohn- oder Besitzzeit des
    Erblassers ist nirgends die Rede.
  * **Rz 6643 (seit 14. 12. 2026):** „Der Hauptwohnsitz muss mit der Veräußerung oder grundsätzlich spätestens ein Jahr nach der
    Veräußerung (Toleranzfrist) aufgegeben werden.“ Die Randzahl gilt nach ihrer Überschrift für „beide Tatbestände“ und nennt als
    Beispiel: „Die Hauptwohnsitzbefreiung ist nicht anwendbar, weil der Hauptwohnsitz nicht aufgegeben wird.“ Beim 2. Tatbestand
    „kann der Hauptwohnsitz bereits früher aufgegeben worden sein, längstens aber fünf Jahre vor der Veräußerung“.
  * **Rz 6641 (seit 14. 12. 2026):** Die Toleranzfrist von einem Jahr („Für die Frage der Nutzung seit der Anschaffung ist es nicht
    befreiungsschädlich, wenn das Eigenheim (die Eigentumswohnung) erst nach einem Zeitraum von höchstens einem Jahr ab der Anschaffung als
    Hauptwohnsitz bezogen wird.“) betrifft die Nutzung seit der Anschaffung, also den 1. Tatbestand; beim unentgeltlichen Erwerb kommt
    er nach Rz 6639 nie zur Anwendung.
  * **Rz 6632 und 6633 (seit 14. 12. 2026):** Rz 6632 fasst die Befreiung für „Eigenheime und Eigentumswohnungen samt Grund und Boden“
    zusammen, Rz 6633 legt die Begriffe „nach der Legaldefinition des § 18 Abs. 1 Z 3 lit. b EStG 1988“ aus. Was folgt, wenn die
    Eigenschaft fehlt, sagen beide nicht ausdrücklich.
  Folge für das Modell: Nach dem Erlass zählt die Erblasserzeit nicht (das ist Lesart B), und die lit a kommt
  beim Erben gar nicht zur Anwendung; der Erbe kann nur nach lit b (fünf Jahre eigener Hauptwohnsitz) befreit
  sein. Das Modell lässt in Lesart B die lit a beim Erben noch zu (24 Monate seit dem Erbfall genügen); es
  befreit also auch bei 24 bis 59 Monaten eigener Wohnzeit, wo der Erlass nicht befreit. Das ist als
  `nachRichtlinie` neben den Lesarten modelliert (`beurteileMitPraxis`), aber nicht als Voreinstellung übernommen: Ein Erlass
  bindet die Gerichte nicht, und weder VwGH noch BFG haben die Frage entschieden (Abfragen Vwgh und Bfg
  „Hauptwohnsitzbefreiung Erblasser“ am 9. 12. 2026: keine Treffer). Das Issue bleibt deshalb offen.

## Spannungen

### Die EStR 2000 lassen die Befreiung nach lit a beim unentgeltlichen Erwerb nie zu, der Wortlaut stellt auf den Anschaffungszeitpunkt des Rechtsvorgängers ab
**Art:** Verwaltungspraxis

**Wortlaut:** § 30 Abs 1 EStG 1988 „Bei unentgeltlich erworbenen Grundstücken ist auf den Anschaffungszeitpunkt des Rechtsvorgängers
abzustellen.“ und § 30 Abs 2 Z 1 lit a „a) ab der Anschaffung oder Herstellung (Fertigstellung) bis zur Veräußerung für mindestens zwei
Jahre durchgehend als Hauptwohnsitz gedient haben und der Hauptwohnsitz aufgegeben wird“ (NOR40279891). Ein Satz über den Erwerb von
Todes wegen steht seit 1. 4. 2012 in Z 1 nicht mehr.

**Richtlinie:** EStR 2000 Rz 6639 (Findok, Fassung ab 21. 4. 2026, abgerufen am 13. 12. 2026): „Da eine Anschaffung jedenfalls einen
entgeltlichen Erwerb (siehe Rz 6623) erfordert, ergibt sich aus der Bezugnahme auf die Anschaffung auch, dass der 1. Tatbestand niemals
bei einem unentgeltlichen Erwerb zur Anwendung kommen kann.“ Rz 6644 (ebenso): „Das Hauptwohnsitzerfordernis muss für Veräußerungen ab
1.4.2012 vom Veräußerer selbst erfüllt worden sein. Die Hauptwohnsitzbefreiung ist damit nicht im Erb- oder Schenkungsweg übertragbar.“
Abs 1 Satz 3 wird in Rz 6639 nicht erwähnt. Der Erlass bindet die Gerichte nicht (siehe „Rechtsprechung“ oben); weder VwGH noch BFG
haben die Frage entschieden.

**Modell:** Das Modell entscheidet nicht und lässt beide Lesarten stehen (`Lesart.erblasserZaehlt`, `Lesart.nurErbe`). Die Richtlinie steht
daneben (`nachRichtlinie`, `beurteileMitPraxis`) und folgt der Sache nach Lesart B (`folgtLesart`), ist aber enger, weil lit a beim Erben nie
greift. `richtlinie_nicht_weiter_als_lesart_b`: Sie befreit nie mehr als B. `richtlinie_enger_beispiel`: Bei 36 Monaten eigener Wohnzeit
befreit B nach lit a, die Richtlinie nicht.

## Befunde

* **Die Richtlinie steht neben den Lesarten, nicht in ihnen (`nachRichtlinie`, `beurteileMitPraxis`):** `beurteile` ist unverändert.
  `nachRichtlinie` gibt die Antwort der EStR 2000 (Rz 6639, 6642, 6643, 6644) für den Erben, der eine ganz von Todes wegen erworbene
  Wohnung verkauft, und `none`, wo die gelesenen Randzahlen den Fall nicht regeln (altes Recht; fehlende Eigenheimeigenschaft bei Aufgabe
  des Hauptwohnsitzes; genau das sagt `nachRichtlinie_none_iff`); `beurteileMitPraxis` stellt beide gegenüber, ohne Regelung ist das
  Verhältnis `offen` (`praxis_beispiele`).
* **Ohne Aufgabe des Hauptwohnsitzes sagt auch die Richtlinie „nicht befreit“ (`richtlinie_ohne_aufgabe_nicht_befreit`):** Rz 6643 verlangt
  die Aufgabe für beide Tatbestände; das Verhältnis zum Gesetz ist in jeder Lesart `deckt` (`neues_recht_verlangt_aufgabe`). Vorher war
  dieser Fall `none`.
* **Die Richtlinie befreit nie mehr als Lesart B und nie mehr als Lesart A (`richtlinie_nicht_weiter_als_lesart_b`,
  `richtlinie_nicht_weiter`):** Wo sie regelt, ist ihr Verhältnis zum Gesetz `deckt` oder `enger` (`praxis_deckt_oder_enger`).
* **Der Unterschied zu B ist allein lit a (`richtlinie_enger_nur_wegen_lit_a`, `richtlinie_enger_beispiel`):** B befreit auch nach 24 bis
  59 Monaten eigener Wohnzeit, die Richtlinie erst mit fünf Jahren Hauptwohnsitz in den letzten zehn Jahren. Die Zeit des Erblassers und
  die Zeit seit dem Erbfall gehen in die Richtlinie nicht ein (`richtlinie_ohne_erblasserzeit`); das Beispiel der Rz 6644 geht im Modell
  so aus wie im Erlass (`beispiel_rz_6644`).
* **Altes Recht: ausdrücklich ja (`altrecht_besitzzeit_zaehlt`):** Bis 31. 3. 2012 galt bei Erwerb von Todes
  wegen für die Frist von zwei Jahren die Zusammenrechnung der Besitzzeiten (Erblasser plus Erbe). Wer als Erbe
  einzog, nach einem Jahr verkaufte und zuvor der Erblasser die Wohnung lange besaß, war befreit, auch ohne
  Aufgabe des Hauptwohnsitzes.
* **Neues Recht: der Satz fehlt, die Frage ist offen (`lesarten_unterscheiden_sich`):** Seit 1. 4. 2012 steht kein
  Satz über Erbfälle in Z 1. Zwei Lesarten sind möglich: (A) Abs 1 Satz 3 verlegt die „Anschaffung“ in lit a
  auf den Erblasser; seine Besitzzeit zählt zu den zwei Jahren. (B) Nur der Hauptwohnsitz des Erben zählt; die
  zwei Jahre laufen ab seinem Erwerb. Der Erbe, der nach dem Erbfall zwölf Monate einzog und dann verkaufte,
  ist nach A befreit (lit a), nach B nicht (lit b braucht fünf Jahre). Entscheidung dazu: keine gefunden; die Finanzverwaltung ist enger als B: nach Rz 6639 der EStR 2000 greift lit a beim Erben nie, auch nicht mit eigener Wohnzeit (Rz 6639 und 6644, Erlass, nicht bindend; siehe Rechtsprechung).
* **Lesart A befreit mindestens so viele wie B (`lesart_b_impliziert_a`):** Wer nach B befreit ist, ist es auch nach A.
* **Mit B stimmt das Modell mit `EStG/Immobilienertragsteuer` überein (`lesart_b_wie_immobilienertragsteuer`).**
* **Aufgabe des Hauptwohnsitzes (`neues_recht_verlangt_aufgabe`):** Nach dem Wortlaut seit 1. 4. 2012 muss der
  Hauptwohnsitz aufgegeben werden; das altrechtliche Gesetz sagte das nicht (`altrecht_ohne_aufgabe`).
* **Stichtag der Veräußerung (§ 124b Z 215):** Maßgebend ist der Tag der Veräußerung, nicht der Erbfall oder der
  Kaufvertrag über die geerbte Wohnung an sich; das Modell nimmt den Tag der Veräußerung als Eingabe.

**Annahmen:** Zeiten in Monaten. Die Besitzzeit des Erblassers wird als Zahl eingegeben (von der Anschaffung bis zum
Erbfall). Der Hauptwohnsitz des Erblassers selbst wird nicht verlangt, nur sein Eigentum (alt: „Besitzzeiten“,
nach Lesart A: „Anschaffungszeitpunkt“); das ist Auslegung, nicht Wortlaut. Der Erbe muss in allen Fällen ab dem
Erbfall durchgehend dort wohnen (lit a). Bei lit b zählt nur seine eigene Wohnzeit. `aufgegeben` heißt bei der Richtlinie: rechtzeitig
aufgegeben im Sinn der Rz 6643 (Eingabe, siehe „Nicht modelliert“).

## Nicht modelliert

Eigenheim samt Größe des Grund und Bodens, wirtschaftliches Eigentum, Veräußerung durch den Erben zusammen mit
dem Erblasser als Miteigentümer, Anschaffungskosten und Immobilienertragsteuer (siehe
`EStG/Immobilienertragsteuer`), Altvermögen, Herstellerbefreiung (Z 2), Wohnrecht oder Fruchtgenuss des Erben,
Erwerb im Erbweg nach dem Veräußerungsstichtag, Aufteilung unter Ehegatten.

Zur Richtlinie (die gelesenen Randzahlen sagen es, das Modell bildet es nicht ab): der Verkauf aus der Verlassenschaft (nach Rz 6644 nicht
befreit, außer die Erben erfüllen selbst den zweiten Tatbestand), das Verpflichtungsgeschäft des Erblassers mit Tod vor dem Kaufpreiszufluss
(Rz 6644: Die Erben können die Befreiung in Anspruch nehmen, wenn der Erblasser die Voraussetzungen erfüllt hat), das Miteigentum von
Verlassenschaft und weiteren Erbberechtigten (Rz 6644), der teilweise entgeltliche Erwerb (Rz 6639: erster Tatbestand nur anteilig),
ein nach dem 31. 3. 2012 errichtetes Haus auf unentgeltlich erworbenem Grund und Boden (Rz 6639: Befreiung nur für das Gebäude),
Vermietung und betriebliche Nutzung (Rz 6639). Seit dem 14. 12. 2026 gelesen und im Register: Rz 6643 (Aufgabe des Hauptwohnsitzes, geht
in `nachRichtlinie` ein), Rz 6641 (Toleranzfrist beim 1. Tatbestand, ohne Wirkung auf `nachRichtlinie`, weil lit a beim Erben nie greift) sowie
Rz 6632 und 6633 (Eigenheim und Eigentumswohnung). Zur Eigenheimeigenschaft ist `nachRichtlinie` `none`: Die Randzahlen legen den Begriff
aus, sagen aber nicht ausdrücklich, was folgt, wenn er fehlt (Umkehrschluss, den das Modell nicht zieht); ob ein Eigenheim vorliegt,
bleibt Eingabe (`eigenheimOderWohnung`). Auch zur Frist der Aufgabe kennt das Modell nur den Wahrheitswert `aufgegeben`: Er steht für
„rechtzeitig aufgegeben“ im Sinn der Rz 6643 (mit der Veräußerung oder binnen der Toleranzfrist, im Einzelfall auch länger; beim
2. Tatbestand längstens fünf Jahre vor der Veräußerung). Die Sonderfälle der Rz 6643 (Verkauf eines Hälfteanteils eines Zweiwohnungshauses,
Wechsel in die bisher vermietete Wohnung, Abriss durch einen Bauträger) sind nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: EStG 1988 § 30 Abs 1 Satz 3 und Abs 2 Z 1 (Fassungen bis 31. 3. 2012 und seit 1. 4. 2012), § 124b Z 215, ErläutRV 1680 BlgNR XXIV. GP, BFG RV/7105679/2015 (Besitzzeit des Erblassers, zwei Lesarten); EStR 2000 Rz 6632, 6633, 6639, 6641, 6642, 6643, 6644 (Richtlinie, Findok, neben den Lesarten: nach Gesetz / nach Richtlinie) | `altrecht_besitzzeit_zaehlt`, `altrecht_ohne_aufgabe`, `neues_recht_verlangt_aufgabe`, `lesarten_unterscheiden_sich`, `lesart_b_impliziert_a`, `lesart_b_wie_immobilienertragsteuer`, `richtlinie_nicht_weiter_als_lesart_b`, `praxis_deckt_oder_enger`, `richtlinie_enger_nur_wegen_lit_a`, `richtlinie_ohne_aufgabe_nicht_befreit`, `nachRichtlinie_none_iff`, `richtlinie_enger_beispiel`

namespace AustrianLawLean.EStG.GeerbteWohnung

open Grundlagen

/-- Die zwei Lesarten für Veräußerungen ab 1. 4. 2012. -/
inductive Lesart where
  /-- A: Die Besitzzeit des Erblassers zählt zu den zwei Jahren der lit a (Abs 1 Satz 3: Anschaffung des
      Rechtsvorgängers). -/
  | erblasserZaehlt
  /-- B: Nur der Hauptwohnsitz des Erben ab seinem Erwerb zählt. -/
  | nurErbe
  deriving DecidableEq, Repr

/-- Eine geerbte Wohnung, die der Erbe verkauft (Zeiten in Monaten). -/
structure Sachverhalt where
  /-- Tag der Veräußerung (§ 124b Z 215). -/
  veraeusserung : Datum
  /-- Eigenheim oder Eigentumswohnung samt Grund und Boden (§ 18 Abs 1 Z 3 lit b). -/
  eigenheimOderWohnung : Bool := true
  /-- Monate Besitzzeit des Erblassers (Anschaffung bis Erbfall). -/
  erblasserBesitzMonate : Nat
  /-- Der Erbe hatte dort ab dem Erbfall bis zur Veräußerung durchgehend seinen Hauptwohnsitz. -/
  erbeDurchgehendSeitErbfall : Bool
  /-- Monate Hauptwohnsitz des Erben ab dem Erbfall. -/
  erbeMonateSeitErbfall : Nat
  /-- Längster durchgehender Hauptwohnsitz des Erben in den letzten zehn Jahren vor der Veräußerung (Monate). -/
  erbeLaengsterIn10Jahren : Nat
  /-- Der Hauptwohnsitz wird aufgegeben. -/
  aufgegeben : Bool
  deriving DecidableEq, Repr

/-- Auf welche Fassung der Rechtsgrundlage die Befreiung gestützt wird. -/
inductive Grundlage where
  /-- Bis 31. 3. 2012: Zusammenrechnung der Besitzzeiten. -/
  | altesRecht
  /-- Seit 1. 4. 2012, lit a. -/
  | litA
  /-- Seit 1. 4. 2012, lit b. -/
  | litB
  deriving DecidableEq, Repr

/-- Ergebnis. -/
inductive Ergebnis where
  /-- Die Einkünfte sind von der Besteuerung ausgenommen. -/
  | befreit (grundlage : Grundlage)
  /-- Keine Befreiung nach Z 1. -/
  | nichtBefreit
  deriving DecidableEq, Repr

/-- § 124b Z 215: Bis einschließlich 31. 3. 2012 gilt die alte Fassung, danach die neue. -/
def altesRecht (veraeusserung : Datum) : Bool := Datum.le veraeusserung ⟨2012, 3, 31⟩

/-- Die Eingabe für `Immobilienertragsteuer.hauptwohnsitzBefreit` nach Lesart `l`: A rechnet die Besitzzeit des
    Erblassers zu den Monaten der lit a dazu, B nicht. -/
def zuHauptwohnsitz (l : Lesart) (s : Sachverhalt) : Immobilienertragsteuer.Hauptwohnsitz where
  eigenheimOderWohnung := s.eigenheimOderWohnung
  durchgehendSeitAnschaffung := s.erbeDurchgehendSeitErbfall
  monateSeitAnschaffung :=
    match l with
    | .erblasserZaehlt => s.erblasserBesitzMonate + s.erbeMonateSeitErbfall
    | .nurErbe => s.erbeMonateSeitErbfall
  laengsterDurchgehenderInLetzten10Jahren := s.erbeLaengsterIn10Jahren
  aufgegeben := s.aufgegeben

/-- § 30 Abs 2 Z 1 in beiden Fassungen: bis 31. 3. 2012 Eigenheim, Hauptwohnsitz des Erben ab Erwerb durchgehend,
    Besitzzeiten zusammengerechnet mindestens 24 Monate, keine Aufgabe nötig (Satz 2 der alten Fassung); danach
    nach der Lesart `l` mit Aufgabe, lit a oder lit b. -/
def beurteile (l : Lesart) (s : Sachverhalt) : Ergebnis :=
  if altesRecht s.veraeusserung then
    if s.eigenheimOderWohnung && s.erbeDurchgehendSeitErbfall &&
        decide (24 ≤ s.erblasserBesitzMonate + s.erbeMonateSeitErbfall) then .befreit .altesRecht
    else .nichtBefreit
  else
    let h := zuHauptwohnsitz l s
    if h.eigenheimOderWohnung && h.aufgegeben && h.durchgehendSeitAnschaffung &&
        decide (24 ≤ h.monateSeitAnschaffung) then .befreit .litA
    else if h.eigenheimOderWohnung && h.aufgegeben &&
        decide (60 ≤ h.laengsterDurchgehenderInLetzten10Jahren) then .befreit .litB
    else .nichtBefreit

/-! ## Sätze -/

/-- Befund (§ 30 Abs 2 Z 1 alt, Satz 2): Altes Recht, Veräußerung am 31. 3. 2012: Der Erbe, der ab dem Erbfall
    durchgehend dort wohnt und nach zwölf Monaten verkauft, ist befreit, wenn die Besitzzeiten (hier 240 Monate
    des Erblassers) zusammen mindestens 24 Monate ergeben; die Lesart ist gleichgültig. -/
theorem altrecht_besitzzeit_zaehlt (l : Lesart) :
    beurteile l { veraeusserung := ⟨2012, 3, 31⟩, erblasserBesitzMonate := 240,
                  erbeDurchgehendSeitErbfall := true, erbeMonateSeitErbfall := 12,
                  erbeLaengsterIn10Jahren := 12, aufgegeben := true } = .befreit .altesRecht := by
  cases l <;> decide

/-- Befund (alte Fassung ohne Aufgabe): Die alte Fassung verlangte nicht, dass der Hauptwohnsitz aufgegeben
    wird; die neue verlangt es. -/
theorem altrecht_ohne_aufgabe (l : Lesart) :
    beurteile l { veraeusserung := ⟨2011, 6, 1⟩, erblasserBesitzMonate := 240,
                  erbeDurchgehendSeitErbfall := true, erbeMonateSeitErbfall := 12,
                  erbeLaengsterIn10Jahren := 12, aufgegeben := false } = .befreit .altesRecht := by
  cases l <;> decide

/-- Befund (§ 30 Abs 2 Z 1 neu): Ab 1. 4. 2012 gibt es ohne Aufgabe des Hauptwohnsitzes keine Befreiung nach
    Z 1, in jeder Lesart. -/
theorem neues_recht_verlangt_aufgabe (l : Lesart) (s : Sachverhalt)
    (h : altesRecht s.veraeusserung = false) (h2 : s.aufgegeben = false) :
    beurteile l s = .nichtBefreit := by
  simp [beurteile, h, h2, zuHauptwohnsitz]

/-- Befund (offene Frage): Der Erbe zieht nach dem Erbfall ein, wohnt zwölf Monate dort, zieht aus und
    verkauft am 1. 6. 2023. Der Erblasser besaß die Wohnung 20 Jahre. Lesart A: befreit nach lit a; Lesart B:
    nicht befreit. -/
theorem lesarten_unterscheiden_sich :
    let s : Sachverhalt := { veraeusserung := ⟨2023, 6, 1⟩, erblasserBesitzMonate := 240,
                             erbeDurchgehendSeitErbfall := true, erbeMonateSeitErbfall := 12,
                             erbeLaengsterIn10Jahren := 12, aufgegeben := true }
    beurteile .erblasserZaehlt s = .befreit .litA ∧ beurteile .nurErbe s = .nichtBefreit := by
  decide

/-- Befund: Wer nach Lesart B befreit ist, ist es auch nach Lesart A (A rechnet nur mehr Monate an). -/
theorem lesart_b_impliziert_a (s : Sachverhalt) (h : beurteile .nurErbe s ≠ .nichtBefreit) :
    beurteile .erblasserZaehlt s ≠ .nichtBefreit := by
  obtain ⟨v, e, b, d, m, l, a⟩ := s
  by_cases hv : altesRecht v = true
  · simpa [beurteile, zuHauptwohnsitz, hv] using h
  · have hv' : altesRecht v = false := by simpa using hv
    simp only [beurteile, zuHauptwohnsitz, hv'] at *
    cases e <;> cases a <;> cases d <;> simp at * <;>
      by_cases h1 : 24 ≤ m <;> by_cases h2 : 60 ≤ l <;> by_cases h3 : 24 ≤ b + m <;> (try simp_all) <;> (try (split <;> simp_all <;> omega)) <;> (try omega)

/-- Anschluss (`EStG/Immobilienertragsteuer`): Nach Lesart B und neuem Recht ist der Erbe genau dann befreit,
    wenn das vorhandene Modell `hauptwohnsitzBefreit` für seine Daten wahr ist. -/
theorem lesart_b_wie_immobilienertragsteuer (s : Sachverhalt) (h : altesRecht s.veraeusserung = false) :
    (beurteile .nurErbe s ≠ .nichtBefreit) ↔
      Immobilienertragsteuer.hauptwohnsitzBefreit (zuHauptwohnsitz .nurErbe s) = true := by
  obtain ⟨v, e, b, d, m, l, a⟩ := s
  simp only [altesRecht] at h
  simp only [beurteile, zuHauptwohnsitz, Immobilienertragsteuer.hauptwohnsitzBefreit, altesRecht, h]
  cases e <;> cases a <;> cases d <;> simp <;> by_cases h1 : 24 ≤ m <;> by_cases h2 : 60 ≤ l <;> (try simp_all) <;> (try (split <;> simp_all <;> omega)) <;> (try omega)

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Nicht-Leerheit: Die Mutter besaß die Wohnung 20 Jahre. Der Sohn zieht nach dem Erbfall ein. Er verkauft
    nach 72 Monaten (sechs Jahre) bei Aufgabe: befreit in beiden Lesarten (das Modell prüft lit a zuerst; auch lit b wäre erfüllt).
    Ohne Aufgabe: nicht. Er
    zog nie ein: nicht befreit, auch altes Recht (Veräußerung 2011). Eine Wohnung, die nie Eigenheim war (kein
    Wohnungseigentum und keine Eigentumswohnung): nicht befreit. -/
theorem erbe_beispiele :
    let s : Sachverhalt := { veraeusserung := ⟨2023, 6, 1⟩, erblasserBesitzMonate := 240,
                             erbeDurchgehendSeitErbfall := true, erbeMonateSeitErbfall := 72,
                             erbeLaengsterIn10Jahren := 72, aufgegeben := true }
    beurteile .nurErbe s = .befreit .litA ∧ beurteile .erblasserZaehlt s = .befreit .litA ∧
    beurteile .nurErbe { s with aufgegeben := false } = .nichtBefreit ∧
    beurteile .erblasserZaehlt { s with erbeDurchgehendSeitErbfall := false, erbeMonateSeitErbfall := 0,
                                        erbeLaengsterIn10Jahren := 0, veraeusserung := ⟨2011, 6, 1⟩ }
      = .nichtBefreit ∧
    beurteile .erblasserZaehlt { s with eigenheimOderWohnung := false } = .nichtBefreit := by
  decide

/-! ## Verwaltungspraxis: EStR 2000 Rz 6639, 6642, 6644 (Richtlinie, bindet kein Gericht)

Die Richtlinie steht neben den beiden Lesarten, nicht in ihnen: `beurteile` bleibt unverändert, `nachRichtlinie` gibt die Antwort der
Richtlinie, und `beurteileMitPraxis` stellt beide gegenüber (`Grundlagen.Richtlinie`). -/

/-- Die Fundstelle EStR 2000 Rz 6639 (Findok, Fassung 24 ab 21. 4. 2026, abgerufen 13. 12. 2026; Register
    `bmf-findok/estr-2000/rz-6639`). Der erste Tatbestand kommt „niemals bei einem unentgeltlichen Erwerb zur Anwendung“. -/
def stelleRz6639 : Richtlinie.Stelle where
  id := "bmf-findok/estr-2000/rz-6639"
  richtlinie := "EStR 2000"
  rz := "6639"
  fassung := ⟨2026, 4, 21⟩
  abgerufen := ⟨2026, 12, 13⟩

/-- Die Fundstelle EStR 2000 Rz 6642 (Findok, Fassung 24 ab 21. 4. 2026, abgerufen 13. 12. 2026; Register
    `bmf-findok/estr-2000/rz-6642`). Für den zweiten Tatbestand zählen auch Hauptwohnsitzzeiten des Veräußerers vor seinem
    Eigentumserwerb. -/
def stelleRz6642 : Richtlinie.Stelle where
  id := "bmf-findok/estr-2000/rz-6642"
  richtlinie := "EStR 2000"
  rz := "6642"
  fassung := ⟨2026, 4, 21⟩
  abgerufen := ⟨2026, 12, 13⟩

/-- Die Fundstelle EStR 2000 Rz 6644 (Findok, Fassung 24 ab 21. 4. 2026, abgerufen 13. 12. 2026; Register
    `bmf-findok/estr-2000/rz-6644`). Das Hauptwohnsitzerfordernis muss „vom Veräußerer selbst erfüllt worden sein“. -/
def stelleRz6644 : Richtlinie.Stelle where
  id := "bmf-findok/estr-2000/rz-6644"
  richtlinie := "EStR 2000"
  rz := "6644"
  fassung := ⟨2026, 4, 21⟩
  abgerufen := ⟨2026, 12, 13⟩

/-- Die Fundstelle EStR 2000 Rz 6643 (Findok, Fassung 24 ab 21. 4. 2026, abgerufen 14. 12. 2026; Register
    `bmf-findok/estr-2000/rz-6643`). Der Hauptwohnsitz muss „mit der Veräußerung oder grundsätzlich spätestens ein Jahr nach der
    Veräußerung (Toleranzfrist) aufgegeben werden“, bei beiden Tatbeständen. -/
def stelleRz6643 : Richtlinie.Stelle where
  id := "bmf-findok/estr-2000/rz-6643"
  richtlinie := "EStR 2000"
  rz := "6643"
  fassung := ⟨2026, 4, 21⟩
  abgerufen := ⟨2026, 12, 14⟩

/-- Die Fundstelle EStR 2000 Rz 6641 (Findok, Fassung 24 ab 21. 4. 2026, abgerufen 14. 12. 2026; Register
    `bmf-findok/estr-2000/rz-6641`): die Toleranzfrist von einem Jahr beim ersten Tatbestand. Sie betrifft nur lit a, die beim
    unentgeltlichen Erwerb nach Rz 6639 nie zur Anwendung kommt, und geht deshalb nicht in `nachRichtlinie` ein. -/
def stelleRz6641 : Richtlinie.Stelle where
  id := "bmf-findok/estr-2000/rz-6641"
  richtlinie := "EStR 2000"
  rz := "6641"
  fassung := ⟨2026, 4, 21⟩
  abgerufen := ⟨2026, 12, 14⟩

/-- Die Fundstelle EStR 2000 Rz 6632 (Findok, Fassung 24 ab 21. 4. 2026, abgerufen 14. 12. 2026; Register
    `bmf-findok/estr-2000/rz-6632`): Überblick über die Hauptwohnsitzbefreiung für Eigenheime und Eigentumswohnungen. Geht nicht in
    `nachRichtlinie` ein (Eigenheimeigenschaft: Eingabe). -/
def stelleRz6632 : Richtlinie.Stelle where
  id := "bmf-findok/estr-2000/rz-6632"
  richtlinie := "EStR 2000"
  rz := "6632"
  fassung := ⟨2026, 4, 21⟩
  abgerufen := ⟨2026, 12, 14⟩

/-- Die Fundstelle EStR 2000 Rz 6633 (Findok, Fassung 24 ab 21. 4. 2026, abgerufen 14. 12. 2026; Register
    `bmf-findok/estr-2000/rz-6633`): Auslegung der Begriffe Eigenheim und Eigentumswohnung nach § 18 Abs 1 Z 3 lit b. Geht nicht in
    `nachRichtlinie` ein (Eigenheimeigenschaft: Eingabe). -/
def stelleRz6633 : Richtlinie.Stelle where
  id := "bmf-findok/estr-2000/rz-6633"
  richtlinie := "EStR 2000"
  rz := "6633"
  fassung := ⟨2026, 4, 21⟩
  abgerufen := ⟨2026, 12, 14⟩

/-- Wirkungsordnung der Befreiung: `a` gewährt mindestens so viel wie `b`, wenn aus „`b` ist befreit“ folgt „`a` ist befreit“
    (gleichgültig, auf welcher Grundlage; `.befreit .litA` und `.befreit .litB` gewähren gleich viel). -/
def Ergebnis.gewaehrtMindestens (a b : Ergebnis) : Prop := b ≠ .nichtBefreit → a ≠ .nichtBefreit

instance : DecidableRel Ergebnis.gewaehrtMindestens := fun a b =>
  inferInstanceAs (Decidable (b ≠ .nichtBefreit → a ≠ .nichtBefreit))

/-- Was die EStR 2000 für den Erben sagen, der die ganz von Todes wegen erworbene Wohnung veräußert (Rz 6639, 6642, 6643, 6644; Richtlinie,
    kein Gesetz, bindet kein Gericht):

    * Veräußerungen bis 31. 3. 2012 (altes Recht): `none`; Rz 6644 spricht von „Veräußerungen ab 1.4.2012“, zum alten Recht trägt das
      Register nichts.
    * Ohne Aufgabe des Hauptwohnsitzes: `some .nichtBefreit`. Rz 6643 verlangt für beide Tatbestände, dass der Hauptwohnsitz „mit der
      Veräußerung oder grundsätzlich spätestens ein Jahr nach der Veräußerung (Toleranzfrist) aufgegeben werden“ muss, und nennt den Fall, dass
      er nicht aufgegeben wird, als Beispiel für „nicht anwendbar“. `aufgegeben` heißt hier rechtzeitig aufgegeben (die Frist im Einzelfall,
      auch über ein Jahr, ist eine Wertung des Einzelfalls und Eingabe).
    * Ohne Eigenheim oder Eigentumswohnung bei Aufgabe des Hauptwohnsitzes: `none`. Rz 6632 und 6633 legen den Begriff nach der
      Legaldefinition aus, sagen aber nicht ausdrücklich, was folgt, wenn er nicht erfüllt ist; ob ein Eigenheim vorliegt, ist Eingabe.
    * Sonst (neues Recht, Eigenheim, Aufgabe): Der erste Tatbestand (lit a) kommt bei unentgeltlichem Erwerb „niemals“ zur Anwendung
      (Rz 6639), die Zeit des Erblassers zählt nicht (Rz 6644: Das Hauptwohnsitzerfordernis muss „vom Veräußerer selbst erfüllt worden
      sein“). Der zweite Tatbestand (lit b) kann beim Rechtsnachfolger anwendbar sein, wenn er die Fünfjahresfrist erfüllt, auch unter
      Einrechnung der Zeit vor dem Erwerb (Rz 6644, 6642): bei mindestens 60 Monaten Hauptwohnsitz in den letzten zehn Jahren
      `some (.befreit .litB)`, sonst `some .nichtBefreit`.

    Die Erblasserzeit und die Zeit seit dem Erbfall (lit a) gehen nicht ein (`richtlinie_ohne_erblasserzeit`). Nicht abgebildet sind die
    Sonderfälle der Rz 6644 (Verkauf aus der Verlassenschaft, Verpflichtungsgeschäft vor dem Tod, Miteigentum, siehe „Nicht modelliert“)
    und die Toleranzfrist der Rz 6641 (nur lit a). -/
def nachRichtlinie (s : Sachverhalt) : Option Ergebnis :=
  if altesRecht s.veraeusserung then none
  else if !s.aufgegeben then some .nichtBefreit
  else if s.eigenheimOderWohnung then
    if 60 ≤ s.erbeLaengsterIn10Jahren then some (.befreit .litB) else some .nichtBefreit
  else none

/-- Die Lesart, der die Richtlinie der Sache nach folgt: B (`nurErbe`), denn nach Rz 6644 zählt nur der Hauptwohnsitz des Veräußerers
    selbst, nicht der des Erblassers. Sie ist **enger** als B, weil lit a beim Erben nie greift (Rz 6639; Satz
    `richtlinie_enger_nur_wegen_lit_a`). Das Modell übernimmt das nicht als Voreinstellung (Dateikopf, „Rechtsprechung“). -/
def folgtLesart : Lesart := .nurErbe

/-- Die Beurteilung nach Lesart `l` und nach der Richtlinie nebeneinander: Das Ergebnis nach dem Gesetz ist `beurteile l s`, das nach
    der Richtlinie `nachRichtlinie s` (`none`, wenn sie den Fall nicht regelt), das Verhältnis wird in der Wirkungsordnung
    `Ergebnis.gewaehrtMindestens` berechnet (`Richtlinie.Beurteilung.aus`); ohne Regelung ist es `offen`. -/
def beurteileMitPraxis (l : Lesart) (s : Sachverhalt) : Richtlinie.Beurteilung Ergebnis :=
  Richtlinie.Beurteilung.aus Ergebnis.gewaehrtMindestens (beurteile l s) (nachRichtlinie s)

/-- **Satz (Die Richtlinie befreit nie mehr als Lesart B):** Ist der Erbe nach der Richtlinie befreit, ist er es auch nach Lesart B. -/
theorem richtlinie_nicht_weiter_als_lesart_b (s : Sachverhalt) (r : Ergebnis)
    (h : nachRichtlinie s = some r) (hr : r ≠ .nichtBefreit) : beurteile .nurErbe s ≠ .nichtBefreit := by
  obtain ⟨v, e, b, d, m, l, a⟩ := s
  by_cases hv : altesRecht v = true
  · simp [nachRichtlinie, hv] at h
  · have hv' : altesRecht v = false := by simpa using hv
    cases a with
    | false =>
      simp [nachRichtlinie, hv'] at h
      subst h
      exact absurd rfl hr
    | true =>
      cases e with
      | false => simp [nachRichtlinie, hv'] at h
      | true =>
        by_cases h60 : 60 ≤ l
        · simp [beurteile, zuHauptwohnsitz, hv', h60]
          split <;> simp
        · simp [nachRichtlinie, hv', h60] at h
          subst h
          exact absurd rfl hr

/-- **Satz (nicht weiter als jede Lesart):** Die Richtlinie befreit nie mehr als Lesart A und nie mehr als Lesart B: Wo sie befreit,
    befreit auch das Gesetz in der Lesart `l` (`Ergebnis.gewaehrtMindestens`). -/
theorem richtlinie_nicht_weiter (l : Lesart) (s : Sachverhalt) (r : Ergebnis) (h : nachRichtlinie s = some r) :
    Ergebnis.gewaehrtMindestens (beurteile l s) r := by
  intro hr
  have hb := richtlinie_nicht_weiter_als_lesart_b s r h hr
  cases l
  · exact lesart_b_impliziert_a s hb
  · exact hb

/-- **Satz (Verhältnis):** Regelt die Richtlinie den Fall (`nachRichtlinie s ≠ none`), ist ihr Verhältnis zum Gesetz in jeder Lesart
    `deckt` oder `enger`, nie `weiter` und nie `weichtAb`. Regelt sie ihn nicht, ist es `offen` (`Richtlinie.aus_ohne_regelung`). -/
theorem praxis_deckt_oder_enger (l : Lesart) (s : Sachverhalt) (h : nachRichtlinie s ≠ none) :
    (beurteileMitPraxis l s).verhaeltnis = .deckt ∨ (beurteileMitPraxis l s).verhaeltnis = .enger := by
  obtain ⟨r, hr⟩ := Option.ne_none_iff_exists'.mp h
  exact (Richtlinie.aus_nicht_weiter_iff Ergebnis.gewaehrtMindestens (beurteile l s) (nachRichtlinie s)).mpr
    ⟨r, hr, richtlinie_nicht_weiter l s r hr⟩

/-- **Satz (Erblasserzeit und lit a):** Die Antwort der Richtlinie hängt weder von der Besitzzeit des Erblassers ab (wie bei Lesart B, nicht
    wie bei A, `lesarten_unterscheiden_sich`) noch von der Zeit seit dem Erbfall und dem durchgehenden Wohnen seit dem Erbfall, also
    nicht von lit a (anders als bei B; `richtlinie_enger_nur_wegen_lit_a`). Sie hängt nur vom Veräußerungstag, von Eigenheim und
    Aufgabe und von den zehn Jahren vor der Veräußerung ab (Rz 6644, 6642). -/
theorem richtlinie_ohne_erblasserzeit (s : Sachverhalt) (n k : Nat) (d : Bool) :
    nachRichtlinie { s with erblasserBesitzMonate := n, erbeMonateSeitErbfall := k, erbeDurchgehendSeitErbfall := d } =
      nachRichtlinie s := rfl

/-- **Satz (der Unterschied zu B ist lit a):** Befreit Lesart B den Erben, die Richtlinie aber nicht (`some .nichtBefreit`), dann nur
    nach lit a: Der Erbe wohnt seit dem Erbfall durchgehend dort, mindestens 24 Monate, hat aber keine fünf Jahre Hauptwohnsitz in den
    letzten zehn Jahren (Rz 6639: lit a kommt beim unentgeltlichen Erwerb nie zur Anwendung). -/
theorem richtlinie_enger_nur_wegen_lit_a (s : Sachverhalt) (h : nachRichtlinie s = some .nichtBefreit)
    (hb : beurteile .nurErbe s ≠ .nichtBefreit) : beurteile .nurErbe s = .befreit .litA := by
  obtain ⟨v, e, b, d, m, l, a⟩ := s
  by_cases hv : altesRecht v = true
  · simp [nachRichtlinie, hv] at h
  · have hv' : altesRecht v = false := by simpa using hv
    cases a with
    | false =>
      exact absurd (neues_recht_verlangt_aufgabe .nurErbe
        { veraeusserung := v, eigenheimOderWohnung := e, erblasserBesitzMonate := b, erbeDurchgehendSeitErbfall := d,
          erbeMonateSeitErbfall := m, erbeLaengsterIn10Jahren := l, aufgegeben := false } hv' rfl) hb
    | true =>
      cases e with
      | false => simp [nachRichtlinie, hv'] at h
      | true =>
        by_cases h60 : 60 ≤ l
        · simp [nachRichtlinie, hv', h60] at h
        · simp only [beurteile, zuHauptwohnsitz, hv', h60] at hb ⊢
          simp at hb ⊢
          exact hb

/-- Nicht-Leerheit: Das Gesetz (B) befreit, die Richtlinie nicht. Die Mutter besaß die Wohnung 20 Jahre. Der Sohn zieht nach dem
    Erbfall ein, wohnt 36 Monate dort, gibt den Hauptwohnsitz auf und verkauft am 1. 6. 2023. Lesart B (und A) befreit nach lit a, die
    Richtlinie befreit nicht (keine fünf Jahre Hauptwohnsitz): Verhältnis `enger`. Annahme: Wohnung ganz von Todes wegen erworben. -/
theorem richtlinie_enger_beispiel :
    let s : Sachverhalt := { veraeusserung := ⟨2023, 6, 1⟩, erblasserBesitzMonate := 240,
                             erbeDurchgehendSeitErbfall := true, erbeMonateSeitErbfall := 36,
                             erbeLaengsterIn10Jahren := 36, aufgegeben := true }
    beurteile .nurErbe s = .befreit .litA ∧ nachRichtlinie s = some .nichtBefreit ∧
    (beurteileMitPraxis .nurErbe s).verhaeltnis = .enger ∧
    (beurteileMitPraxis .erblasserZaehlt s).verhaeltnis = .enger := by
  decide

/-- Nicht-Leerheit: Die übrigen Ausgänge von `beurteileMitPraxis`.
    * Zwölf Monate Wohnzeit (der Fall von `lesarten_unterscheiden_sich`): Richtlinie und Lesart B befreien nicht (`deckt`), Lesart A
      befreit (`enger`).
    * 72 Monate Wohnzeit: Richtlinie (lit b) und Lesart B (lit a) befreien beide, auf verschiedener Grundlage (`deckt`: gleiche
      Wirkung).
    * Ohne Aufgabe des Hauptwohnsitzes: Die Richtlinie sagt nach Rz 6643 „nicht befreit“ (`some .nichtBefreit`), wie das Gesetz in jeder
      Lesart (`deckt`, `richtlinie_ohne_aufgabe_nicht_befreit`).
    * Veräußerung nach altem Recht und kein Eigenheim bei Aufgabe des Hauptwohnsitzes: Die Richtlinie regelt den Fall in den gelesenen
      Randzahlen nicht (`nachRichtlinie = none`), das Verhältnis ist `offen`, nie `deckt`, auch wo Lesart B „nicht befreit“ sagt. -/
theorem praxis_beispiele :
    let s : Sachverhalt := { veraeusserung := ⟨2023, 6, 1⟩, erblasserBesitzMonate := 240,
                             erbeDurchgehendSeitErbfall := true, erbeMonateSeitErbfall := 12,
                             erbeLaengsterIn10Jahren := 12, aufgegeben := true }
    let lang : Sachverhalt := { s with erbeMonateSeitErbfall := 72, erbeLaengsterIn10Jahren := 72 }
    (beurteileMitPraxis .nurErbe s).verhaeltnis = .deckt ∧
    (beurteileMitPraxis .erblasserZaehlt s).verhaeltnis = .enger ∧
    beurteile .nurErbe lang = .befreit .litA ∧ nachRichtlinie lang = some (.befreit .litB) ∧
    (beurteileMitPraxis .nurErbe lang).verhaeltnis = .deckt ∧
    (beurteileMitPraxis .nurErbe { lang with aufgegeben := false }).nachRichtlinie = some .nichtBefreit ∧
    (beurteileMitPraxis .nurErbe { lang with aufgegeben := false }).verhaeltnis = .deckt ∧
    (beurteileMitPraxis .nurErbe { lang with eigenheimOderWohnung := false }).nachRichtlinie = none ∧
    (beurteileMitPraxis .nurErbe { lang with eigenheimOderWohnung := false }).verhaeltnis = .offen ∧
    (beurteileMitPraxis .nurErbe { lang with veraeusserung := ⟨2011, 6, 1⟩ }).nachRichtlinie = none ∧
    (beurteileMitPraxis .nurErbe { lang with veraeusserung := ⟨2011, 6, 1⟩ }).verhaeltnis = .offen := by
  decide

/-- **Satz (ohne Aufgabe des Hauptwohnsitzes, Rz 6643):** Bei einer Veräußerung nach neuem Recht ohne Aufgabe des Hauptwohnsitzes sagt die
    Richtlinie „nicht befreit“, und ihr Verhältnis zum Gesetz ist in jeder Lesart `deckt` (das Gesetz verlangt die Aufgabe ebenfalls,
    `neues_recht_verlangt_aufgabe`). -/
theorem richtlinie_ohne_aufgabe_nicht_befreit (l : Lesart) (s : Sachverhalt) (h : altesRecht s.veraeusserung = false)
    (ha : s.aufgegeben = false) :
    nachRichtlinie s = some .nichtBefreit ∧ (beurteileMitPraxis l s).verhaeltnis = .deckt := by
  have h1 : nachRichtlinie s = some .nichtBefreit := by simp [nachRichtlinie, h, ha]
  refine ⟨h1, ?_⟩
  have h2 := neues_recht_verlangt_aufgabe l s h ha
  unfold beurteileMitPraxis
  rw [Richtlinie.aus_deckt_iff]
  refine ⟨.nichtBefreit, h1, ?_, ?_⟩
  · intro hx
    exact absurd h2 hx
  · intro hx
    exact absurd rfl hx

/-- **Satz (wo die Richtlinie schweigt):** `nachRichtlinie` ist genau dann `none`, wenn nach altem Recht veräußert wird oder wenn der
    Hauptwohnsitz aufgegeben wird, die Sache aber kein Eigenheim oder keine Eigentumswohnung ist. Für alles andere antwortet die Richtlinie
    (Rz 6639, 6642, 6643, 6644). -/
theorem nachRichtlinie_none_iff (s : Sachverhalt) :
    nachRichtlinie s = none ↔
      altesRecht s.veraeusserung = true ∨ (s.aufgegeben = true ∧ s.eigenheimOderWohnung = false) := by
  unfold nachRichtlinie
  cases hv : altesRecht s.veraeusserung <;> cases ha : s.aufgegeben <;> cases he : s.eigenheimOderWohnung <;> simp <;>
    (try split) <;> simp

/-- Nicht-Leerheit am Beispiel der Rz 6644: K erbt die Eigentumswohnung der Eltern, aus der K seit über fünf Jahren ausgezogen ist, und
    veräußert sie. Ohne fünf Jahre eigenen Hauptwohnsitz in den letzten zehn Jahren ist die Veräußerung nicht befreit; mit fünf Jahren
    (etwa als Minderjähriger) wäre „die Befreiung anwendbar“ (Annahme: Wohnung ganz von Todes wegen erworben, Hauptwohnsitz
    aufgegeben). Lesart B stimmt in beiden Fällen überein (`deckt`). -/
theorem beispiel_rz_6644 :
    let k : Sachverhalt := { veraeusserung := ⟨2023, 6, 1⟩, erblasserBesitzMonate := 240,
                             erbeDurchgehendSeitErbfall := false, erbeMonateSeitErbfall := 0,
                             erbeLaengsterIn10Jahren := 0, aufgegeben := true }
    nachRichtlinie k = some .nichtBefreit ∧ (beurteileMitPraxis .nurErbe k).verhaeltnis = .deckt ∧
    nachRichtlinie { k with erbeLaengsterIn10Jahren := 60 } = some (.befreit .litB) ∧
    (beurteileMitPraxis .nurErbe { k with erbeLaengsterIn10Jahren := 60 }).verhaeltnis = .deckt := by
  decide

end AustrianLawLean.EStG.GeerbteWohnung
