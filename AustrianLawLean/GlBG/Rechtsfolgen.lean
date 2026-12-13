import AustrianLawLean.GlBG.Tatbestaende
import AustrianLawLean.GlBG.Belaestigung
import AustrianLawLean.BEinstG.Diskriminierung

/-!
# Rechtsfolgen der Diskriminierung und Beweislast (§ 12 Abs 1 bis 6, 11 bis 14, § 26 Abs 1 bis 6, 11 bis 14 GlBG)

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. Gleichbehandlungsgesetz (GlBG, Gesetzesnummer 20003395): § 12 (`NOR40151376`, in Kraft seit 1. 8. 2013),
§ 26 (`NOR40151382`, seit 1. 8. 2013). Eine künftige Fassung ist nicht kundgemacht. Abs 7 (Beendigung) steht in `GlBG.Beendigung`.

Zitate (§ 12; § 26 hat denselben Aufbau, mit § 17 statt § 3, § 18 statt § 4 und § 21 statt §§ 6 und 7):
* **§ 12 Abs 1 GlBG:** „Ist das Arbeitsverhältnis wegen Verletzung des Gleichbehandlungsgebotes des § 3 Z 1 nicht begründet worden, so ist der/die Arbeitgeber/in gegenüber dem/der Stellenwerber/in zum Ersatz des Vermögensschadens und zu einer Entschädigung für die erlittene persönliche Beeinträchtigung verpflichtet. Der Ersatzanspruch beträgt 1. mindestens zwei Monatsentgelte, wenn der/die Stellenwerber/in bei diskriminierungsfreier Auswahl die Stelle erhalten hätte, oder 2. bis 500 Euro, wenn der/die Arbeitgeber/in nachweisen kann, dass der einem/einer Stellenwerber/in durch die Diskriminierung entstandene Schaden nur darin besteht, dass die Berücksichtigung seiner/ihrer Bewerbung verweigert wird.“
* **§ 12 Abs 2 GlBG:** „Erhält ein/e Arbeitnehmer/in wegen Verletzung des Gleichbehandlungsgebotes des § 3 Z 2 durch den/die Arbeitgeber/in für gleiche Arbeit oder für eine Arbeit, die als gleichwertig anerkannt wird, ein geringeres Entgelt als ein/e Arbeitnehmer/in des anderen Geschlechtes, so hat er/sie gegenüber dem/der Arbeitgeber/in Anspruch auf Bezahlung der Differenz und eine Entschädigung für die erlittene persönliche Beeinträchtigung.“
* **§ 12 Abs 3 und 4 GlBG:** „(3) Bei Verletzung des Gleichbehandlungsgebotes des § 3 Z 3 hat der/die Arbeitnehmer/in Anspruch auf Gewährung der betreffenden Sozialleistung oder Ersatz des Vermögensschadens und auf eine Entschädigung für die erlittene persönliche Beeinträchtigung. (4) Bei Verletzung des Gleichbehandlungsgebotes des § 3 Z 4 hat der/die Arbeitnehmer/in Anspruch auf Einbeziehung in die entsprechenden betrieblichen Aus- und Weiterbildungsmaßnahmen oder auf Ersatz des Vermögensschadens und auf eine Entschädigung für die erlittene persönliche Beeinträchtigung.“
* **§ 12 Abs 5 GlBG:** „Ist ein/e Arbeitnehmer/in wegen Verletzung des Gleichbehandlungsgebotes des § 3 Z 5 nicht beruflich aufgestiegen, so ist der/die Arbeitgeber/in gegenüber dem/der Arbeitnehmer/in zum Ersatz des Vermögensschadens und zu einer Entschädigung für die erlittene persönliche Beeinträchtigung verpflichtet. Der Ersatzanspruch beträgt, 1. die Entgeltdifferenz für mindestens drei Monate, wenn der/die Arbeitnehmer/in bei diskriminierungsfreier Auswahl beruflich aufgestiegen wäre, oder 2. bis 500 Euro, wenn der/die Arbeitgeber/in nachweisen kann, dass der einem/einer Arbeitnehmer/in durch die Diskriminierung entstandene Schaden nur darin besteht, dass die Berücksichtigung seiner/ihrer Bewerbung verweigert wird.“
* **§ 12 Abs 6 GlBG:** „Bei Verletzung des Gleichbehandlungsgebotes des § 3 Z 6 hat der/die Arbeitnehmer/in Anspruch auf Gewährung der gleichen Arbeitsbedingungen wie ein/e Arbeitnehmer/in des anderen Geschlechtes oder auf Ersatz des Vermögensschadens und auf eine Entschädigung für die erlittene persönliche Beeinträchtigung.“
* **§ 12 Abs 11 GlBG:** „Bei einer sexuellen Belästigung nach § 6 oder einer geschlechtsbezogenen Belästigung nach § 7 hat die betroffene Person gegenüber dem/der Belästiger/in und im Fall des § 6 Abs. 1 Z 2 oder § 7 Abs. 1 Z 2 auch gegenüber dem/der Arbeitgeber/in Anspruch auf Ersatz des erlittenen Schadens. Soweit der Nachteil nicht nur in einer Vermögenseinbuße besteht, hat die betroffene Person zum Ausgleich der erlittenen persönlichen Beeinträchtigung Anspruch auf angemessenen, mindestens jedoch auf 1 000 Euro Schadenersatz.“
* **§ 12 Abs 12 GlBG:** „Insoweit sich im Streitfall die betroffene Person auf einen Diskriminierungstatbestand im Sinne der §§ 3, 4, 6 oder 7 beruft, hat er/sie diesen glaubhaft zu machen. Dem/der Beklagten obliegt es bei Berufung auf §§ 3 oder 4 zu beweisen, dass es bei Abwägung aller Umstände wahrscheinlicher ist, dass ein anderes vom/von der Beklagten glaubhaft gemachtes Motiv für die unterschiedliche Behandlung ausschlaggebend war oder das andere Geschlecht unverzichtbare Voraussetzung für die auszuübende Tätigkeit ist oder ein Rechtfertigungsgrund im Sinne des § 5 Abs. 2 vorliegt. Bei Berufung auf §§ 6 oder 7 obliegt es dem/der Beklagten zu beweisen, dass es bei Abwägung aller Umstände wahrscheinlicher ist, dass die vom/von der Beklagten glaubhaft gemachten Tatsachen der Wahrheit entsprechen.“
* **§ 12 Abs 13 und 14 GlBG:** „(13) Liegt eine Mehrfachdiskriminierung vor, so ist darauf bei der Bemessung der Höhe der Entschädigung für die erlittene persönliche Beeinträchtigung Bedacht zu nehmen. (14) Die Höhe der Entschädigung für die erlittene persönliche Beeinträchtigung ist so zu bemessen, dass dadurch die Beeinträchtigung tatsächlich und wirksam ausgeglichen wird und die Entschädigung der erlittenen Beeinträchtigung angemessen ist sowie Diskriminierungen verhindert.“
* **§ 26 Abs 12 GlBG (II. Teil, Beweislast):** „Insoweit sich im Streitfall die betroffene Person auf einen Diskriminierungstatbestand im Sinne der §§ 17, 18, oder 21 beruft, hat er/sie diesen glaubhaft zu machen. Dem/der Beklagten obliegt es bei Berufung auf §§ 17 oder 18 zu beweisen, dass es bei Abwägung aller Umstände wahrscheinlicher ist, dass ein anderes vom/von der Beklagten glaubhaft gemachtes Motiv für die unterschiedliche Behandlung ausschlaggebend war oder ein Rechtfertigungsgrund im Sinne der §§ 19 Abs. 2 oder 20 vorliegt. Bei Berufung auf § 21 obliegt es dem/der Beklagten zu beweisen, dass es bei Abwägung aller Umstände wahrscheinlicher ist, dass die vom/von der Beklagten glaubhaft gemachten Tatsachen der Wahrheit entsprechen.“
* **§ 26 Abs 11 GlBG (II. Teil, Belästigung):** „Bei einer Belästigung nach § 21 hat die betroffene Person gegenüber dem/der Belästiger/in und im Fall des § 21 Abs. 1 Z 2 auch gegenüber dem/der Arbeitgeber/in Anspruch auf Ersatz des erlittenen Schadens. Soweit der Nachteil nicht nur in einer Vermögenseinbuße besteht, hat die betroffene Person zum Ausgleich der erlittenen persönlichen Beeinträchtigung Anspruch auf angemessenen, mindestens jedoch auf 1 000 Euro Schadenersatz.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Die Absätze 1 bis 6 und 8 bis 10 des § 26 lauten wie die des § 12 mit den entsprechenden Verweisen (am Wortlaut verglichen); nur Abs 2 und Abs 6 des § 26 vergleichen mit einer Person, „bei dem/der eine Diskriminierung wegen eines in § 17 genannten Grundes nicht erfolgt“, statt mit dem anderen Geschlecht.

## Rechtsprechung

Abgefragt am 11. 12. 2026: `ris.py judikatur "GlBG §12"` (18 Rechtssätze), `"GlBG §26"` (10), `"GlBG §15"` und `"GlBG §29"` (Justiz, alle gelesen). Wörtlich aus dem Rechtssatz:

* **OGH RS0124660** (ECLI:AT:OGH0002:2009:RS0124660, 8ObA11/09i; 9ObA87/15g): „In dem in § 12 Abs 1 Z 2 GlBG vorgesehenen Betrag von 500 EUR kann auch eine gewisse Orientierung für die Bewertung der Rechtsgutbeeinträchtigung in Fällen gesehen werden, in denen es „nur“ um die „persönliche Beeinträchtigung“ geht und diese nur in der Beeinträchtigung des Rechts liegt, sich diskriminierungsfrei zu bewerben.“
* **OGH RS0124659** (ECLI:AT:OGH0002:2009:RS0124659, 8ObA11/09i; 9ObA118/18w; 9ObA9/23y): Der Gesetzgeber habe bei dem ideellen Ersatzanspruch des § 12 Abs 1 „das insoweit damit anerkannte und auch pauschal bewertete Rechtsgut schützen wollte, sich „diskriminierungsfrei“ am Arbeitsmarkt zu bewerben“.
* **OGH RS0111216** (ECLI:AT:OGH0002:1998:RS0111216, 9ObA264/98h u. a., zuletzt 9ObA9/23y; zu § 12 Abs 12 und § 26 Abs 12): „Der Nachweis, der Bewerber hätte die zu besetzende Position auch ohne Diskriminierung nicht erhalten, obliegt dem Arbeitgeber […]. Dieser Grundsatz beruht auf der Überlegung, dass nur der Arbeitgeber Überblick über die individuellen Voraussetzungen sämtlicher Bewerber haben kann.“
* **OGH RS0123606** (ECLI:AT:OGH0002:2008:RS0123606, 8ObA27/08s u. a., zuletzt 8ObA42/25x; zu § 12 Abs 12): „Einen möglichen Diskriminierungstatbestand hat die Klägerin zu behaupten und glaubhaft zu machen.“
* **OGH RS0123960** (ECLI:AT:OGH0002:2008:RS0123960, 9ObA177/07f u. a., zuletzt 6Ob38/17g): „Die Glaubhaftmachung von nach dem GlBG verpönten Motiven ist nur dem durch die Herabminderung des Beweismaßes erleichterten Indizienbeweis, nicht aber dem Anscheinsbeweis (prima facie-Beweis) zugänglich.“
* **OGH RS0130287** (ECLI:AT:OGH0002:2015:RS0130287, 9ObA87/15g; 9ObA49/16w; zu § 3 Z 7 und § 12 Abs 14): „Erste Anhaltspunkte für die Festlegung der Höhe der Entschädigung bei einer Beendigungsdiskriminierung bieten die im Gesetz für die Fälle einer Einstellungs- oder Beförderungsdiskriminierung und einer Belästigung vorgesehenen Beträge. Im Fall einer Beendigungsdiskriminierung ist eine Beeinträchtigung jedoch schon deshalb typischerweise massiver, weil sie mit dem Verlust der Stelle einhergeht, die der diskriminierte Arbeitnehmer bereits innehat.“ Dazu die Spannung unten.
* **OGH RS0131200** (ECLI:AT:OGH0002:2016:RS0131200, 9ObA117/15v; zu §§ 12 und 26 Abs 13): Bei einer Mehrfachdiskriminierung gilt: „Damit ist klar gestellt, dass in diesem Fall die Ansprüche nicht kumulativ nebeneínander bestehen.“ (Schreibweise wie im RIS.) Das Modell rechnet die Mehrfachdiskriminierung nicht.
* **OGH RS0131201** (ECLI:AT:OGH0002:2016:RS0131201, 9ObA117/15v; zu § 26 Abs 6): „Auf ein Verschulden kommt es im Rechtsfolgensystem des GlBG, soweit nicht Gegenteiliges normiert ist (zB für die Belästigung durch Unterlassen der Abhilfe nach § 21 Abs 1 Z 2 GlBG) grundsätzlich nicht an.“
* **OGH RS0134725** (ECLI:AT:OGH0002:2024:RS0134725, 9ObA79/23t; zu § 6 Abs 1): Der Belästiger, der nach § 6 Abs 1 Z 3 iVm § 12 Abs 11 haftet, „haftet mit seinem Arbeitgeber, der aufgrund der Zurechnung der Belästigung seines Repräsentanten nach § 6 Abs 1 Z 1 GlBG für denselben Schaden einzustehen hat, solidarisch. Die belästigte Person kann ihren Schaden nur einmal ersetzt erhalten.“
* **OGH RS0123082** (ECLI:AT:OGH0002:2007:RS0123082, 8ObA24/07y; zu § 12 Abs 2): § 12 Abs 2 sei gemeinschaftsrechtskonform dahin zu interpretieren, dass der Arbeitnehmer „Anspruch auf Herstellung des diskriminierungsfreien Zustands hat, und zwar nicht nur für die Vergangenheit sondern auch für die Zukunft“.
* **OLG Linz RL0000098** (ECLI:AT:OLG0459:2010:RL0000098, 12Ra71/10p, 20. 10. 2010; Berufungsgericht, **kein Höchstgericht und nicht bindend**; zu § 6 und § 12 Abs 11): Über fünfeinhalb Monate fortgesetzte regelmäßige verbale Beschimpfungen einer Reinigungskraft rechtfertigen „einen globalen Schadenersatz von EUR 2.000,00“. Der Betrag liegt über dem Mindestbetrag von 1 000 Euro (`olg_linz_ueber_mindestbetrag`); das ist ein Plausibilitätstest des Modells, kein Praxisfall.

## Spannungen

### Für die Entschädigung bei diskriminierender Beendigung nennt der Wortlaut keinen Betrag, der OGH nimmt die Beträge anderer Absätze als Anhaltspunkt
**Art:** Analogie

**Wortlaut:** § 12 Abs 7 letzter Satz GlBG: „Lässt der/die Arbeitnehmer/in die Beendigung gegen sich gelten, so hat er/sie Anspruch auf Ersatz des Vermögensschadens und auf eine Entschädigung für die erlittene persönliche Beeinträchtigung.“ (`NOR40151376`); Beträge nennen nur Abs 1 (zwei Monatsentgelte, 500 Euro), Abs 5 (Entgeltdifferenz für drei Monate, 500 Euro) und Abs 11 (1 000 Euro).

**Rechtsprechung:** OGH RS0130287 (9ObA87/15g; 9ObA49/16w): „Erste Anhaltspunkte für die Festlegung der Höhe der Entschädigung bei einer Beendigungsdiskriminierung bieten die im Gesetz für die Fälle einer Einstellungs- oder Beförderungsdiskriminierung und einer Belästigung vorgesehenen Beträge.“

**Modell:** Der Wortlaut folgt: `beendigung_ohne_betrag` (der Bereich Beendigung hat keinen Rahmen, `Anspruch.anfechtungOderFeststellungOderErsatz`). Die Anhaltspunkte der Rechtsprechung stehen getrennt in `anhaltspunkteBeendigung` (nur die Zahlen der anderen Absätze, **als Orientierung, nicht als Rahmen**); `beendigung_anhaltspunkte_sind_kein_rahmen` zeigt, dass die Anhaltspunkte nicht dasselbe sind wie ein Rahmen.

## Befunde

* **Einstellung und Beförderung rechnen mit zwei Grenzen (`einstellung`, `aufstieg`):** Bei diskriminierungsfreier Auswahl wäre die Stelle zu erhalten gewesen: mindestens zwei Monatsentgelte (Abs 1 Z 1) bzw. die Entgeltdifferenz für mindestens drei Monate (Abs 5 Z 1). Sonst bis 500 Euro, wenn der Arbeitgeber nachweist, dass der Schaden nur in der verweigerten Berücksichtigung besteht (Z 2). Weder noch: das Gesetz beziffert den Anspruch nicht (`Rahmen.nichtBeziffert`, nicht „null“).
* **Grenzen beidseitig (`einstellung_grenzen`, `aufstieg_grenzen`):** Zwei Monatsentgelte von 2 000 Euro sind 4 000 Euro, 3 999,99 Euro reichen nicht; 500 Euro sind der letzte Betrag, den die Z 2 zulässt, 500,01 Euro nicht mehr.
* **Belästigung: mindestens 1 000 Euro (`belaestigung_mindestens_1000`, `belaestigung_grenzen`):** Soweit der Nachteil nicht nur in einer Vermögenseinbuße besteht, gebührt der angemessene Betrag, mindestens 1 000 Euro; die Rechnung stimmt mit `BEinstG.Diskriminierung.entschaedigungBelaestigungCent` überein (`belaestigung_wie_beinstg`).
* **Beide Teile haben dieselben Rechtsfolgen (`Bereich.anspruch` hat kein Merkmal als Argument):** Der Anspruch hängt nur vom Bereich ab, nicht vom Merkmal; die Beweislast gilt für beide Teile gleich, nur die zulässigen Gegenbeweise unterscheiden sich (`unverzichtbares_geschlecht_nur_teil_eins`).
* **Beweislast (`beweislast`):** Wird die Diskriminierung nicht glaubhaft gemacht, ist sie nicht festgestellt (`nichtFestgestellt`); wird sie glaubhaft gemacht, entscheidet der Gegenbeweis; ein gelungener Gegenbeweis schließt die Feststellung auch bei offener Glaubhaftmachung aus (Lesart des Modells, `GlBG.RahmenAllgemein`: das Gesetz prüft in Satz 1 zuerst die Glaubhaftmachung); sonst bleibt `offen` (nie „festgestellt“, außer bei glaubhaft gemacht und gescheitertem Gegenbeweis).
* **Das Modell stimmt mit dem des Moduls für Behinderung überein (`einstellung_wie_beinstg`):** Bei entschiedenen Wertungen liefert `einstellung` dasselbe wie `BEinstG.Diskriminierung.ersatzNichtbegruendung`.

**Annahmen:** Bei `beweislast` schließt ein gelungener Gegenbeweis die Feststellung auch bei offener Glaubhaftmachung aus (Lesart, siehe Befunde). „Monatsentgelt“ ist ein Betrag in Cent, den der Aufrufer angibt (der Begriff ist im Gesetz nicht definiert; Rechtsprechung nicht gelesen). Wer die Stelle erhalten hätte und zugleich beweist, dass der Schaden nur in der Nichtberücksichtigung besteht, ist ein Widerspruch; das Modell lässt Z 1 vorgehen (wie `BEinstG.Diskriminierung.ersatzNichtbegruendung`). Nach RS0111216 obliegt dem Arbeitgeber der Nachweis, dass der Bewerber die Stelle auch ohne Diskriminierung nicht erhalten hätte; `haetteStelleErhalten := .nein` setzt daher voraus, dass dieser Nachweis geführt ist (sonst ist die Wertung `.offen` oder `.ja`). Der Fall „Stelle nicht zu erhalten gewesen, Schaden nur in der Nichtberücksichtigung nicht bewiesen“ ergibt `Rahmen.nichtBeziffert`; das folgt dem Wortlaut (keine Z passt), ob er praktisch vorkommt, ist nicht geprüft. Die Entschädigung für die persönliche Beeinträchtigung selbst ist keine Rechenregel des Gesetzes (Abs 14 verlangt, dass sie die Beeinträchtigung tatsächlich und wirksam ausgleicht und Diskriminierungen verhindert); das Modell rechnet nur die Grenzen.

## Nicht modelliert

* Die Höhe der Entschädigung im Einzelnen (Abs 14), die Mehrfachdiskriminierung (Abs 13, RS0131200), Abs 8 bis 10 (sonstige Arbeitswelt, § 4 und § 18), die Anfechtung und Feststellungsklage bei Beendigung (Abs 7: `GlBG.Beendigung`), die Fristen (`GlBG.Fristen`).
* Der Anspruch auf Gewährung der Sozialleistung, die Einbeziehung in Ausbildung und die gleichen Arbeitsbedingungen (Abs 3, 4 und 6) in der Höhe; das Modell führt nur den Anspruchstyp (`Anspruch`).
* Der Anspruch gegen den Belästiger bei Z 3 und das Zusammentreffen mit dem Schadenersatz nach ABGB (RS0134725: Solidarhaftung, nur einmal ersetzen).
* Verjährung und Hemmung: `GlBG.Fristen`. Schlichtung bei Behinderung (§ 15 Abs 4): dort.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.GlBG.Rechtsfolgen

open Grundlagen.Wertung
open Tatbestaende (Bereich)
open Belaestigung (Tatform)

/-- Der gesetzlich bestimmte Rahmen des Ersatzanspruchs in Cent. `nichtBeziffert` heißt: Das Gesetz nennt hier keinen Betrag (nicht: null). `offen` heißt: Wertung nicht entschieden. -/
inductive Rahmen where
  /-- Mindestens dieser Betrag (§ 12 Abs 1 Z 1, Abs 5 Z 1, Abs 11 Satz 2). -/
  | mindestens (cent : Nat)
  /-- Höchstens dieser Betrag (§ 12 Abs 1 Z 2, Abs 5 Z 2). -/
  | hoechstens (cent : Nat)
  /-- Das Gesetz beziffert den Anspruch nicht. -/
  | nichtBeziffert
  /-- Eine Wertung ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- 500 Euro in Cent: Obergrenze der Z 2 des § 12 Abs 1 und 5 und des § 26 Abs 1 und 5. -/
def hoechstbetragNurBewerbungCent : Nat := 50000

/-- 1 000 Euro in Cent: Mindestbetrag bei Belästigung (§ 12 Abs 11 Satz 2, § 26 Abs 11 Satz 2). -/
def mindestbetragBelaestigungCent : Nat := 100000

/-- § 12 Abs 1 und § 26 Abs 1: Der Ersatzanspruch bei diskriminierender Nichtbegründung. Z 1 gilt, wenn die Stelle bei diskriminierungsfreier Auswahl zu erhalten gewesen wäre (`haetteStelleErhalten`):
    mindestens zwei Monatsentgelte. Z 2 gilt, wenn der Arbeitgeber nachweist, dass der Schaden nur in der Nichtberücksichtigung der Bewerbung besteht (`nurVerweigerungBewiesen`): bis 500 Euro. Z 1 geht
    vor. Weder Z 1 noch Z 2: `nichtBeziffert`. Offen, wenn die Wertung die Antwort bestimmt. -/
def einstellung (haetteStelleErhalten nurVerweigerungBewiesen : Wertung) (monatsentgeltCent : Nat) : Rahmen :=
  match haetteStelleErhalten, nurVerweigerungBewiesen with
  | .ja, _ => .mindestens (2 * monatsentgeltCent)
  | .nein, .ja => .hoechstens hoechstbetragNurBewerbungCent
  | .nein, .nein => .nichtBeziffert
  | _, _ => .offen

/-- § 12 Abs 5 und § 26 Abs 5: Der Ersatzanspruch bei diskriminierend unterbliebenem beruflichem Aufstieg: Z 1 die Entgeltdifferenz für mindestens drei Monate (`entgeltdifferenzMonatlichCent`
    je Monat), Z 2 bis 500 Euro. -/
def aufstieg (waereAufgestiegen nurVerweigerungBewiesen : Wertung) (entgeltdifferenzMonatlichCent : Nat) : Rahmen :=
  match waereAufgestiegen, nurVerweigerungBewiesen with
  | .ja, _ => .mindestens (3 * entgeltdifferenzMonatlichCent)
  | .nein, .ja => .hoechstens hoechstbetragNurBewerbungCent
  | .nein, .nein => .nichtBeziffert
  | _, _ => .offen

/-- Ist ein verlangter Betrag (in Cent) im Rahmen? `ja` oder `nein` nur bei Rahmen mit einer Zahl; `nichtBeziffert` und `offen` entscheiden nichts (`offen`). -/
def imRahmen (r : Rahmen) (betragCent : Nat) : Wertung :=
  match r with
  | .mindestens m => Wertung.ofBool (decide (m ≤ betragCent))
  | .hoechstens h => Wertung.ofBool (decide (betragCent ≤ h))
  | .nichtBeziffert => .offen
  | .offen => .offen

/-- § 12 Abs 11 Satz 2 und § 26 Abs 11 Satz 2: Soweit der Nachteil nicht nur in einer Vermögenseinbuße besteht, gebührt Schadenersatz in angemessener Höhe, mindestens 1 000 Euro. Rechnung:
    das Größere aus dem angemessenen Betrag und 1 000 Euro (Cent). -/
def entschaedigungBelaestigung (angemessenCent : Nat) : Nat := max angemessenCent mindestbetragBelaestigungCent

/-- Der Rahmen bei Belästigung: Besteht der Nachteil nicht nur in einer Vermögenseinbuße (`nichtNurVermoegen`), mindestens 1 000 Euro; besteht er nur darin, ersetzt der Anspruch den erlittenen Schaden
    ohne Mindestbetrag (`nichtBeziffert`). -/
def belaestigung (nichtNurVermoegen : Wertung) : Rahmen :=
  match nichtNurVermoegen with
  | .ja => .mindestens mindestbetragBelaestigungCent
  | .nein => .nichtBeziffert
  | .offen => .offen

/-- Die Art des Anspruchs nach dem Bereich (§ 12 Abs 1 bis 7, § 26 Abs 1 bis 7). -/
inductive Anspruch where
  /-- Abs 1 und Abs 5: Ersatz des Vermögensschadens und Entschädigung, mit Rahmen (`einstellung`, `aufstieg`). -/
  | ersatzMitRahmen
  /-- Abs 2: Bezahlung der Differenz und Entschädigung. -/
  | entgeltdifferenzUndEntschaedigung
  /-- Abs 3: Gewährung der Sozialleistung oder Ersatz und Entschädigung. -/
  | sozialleistungOderErsatz
  /-- Abs 4: Einbeziehung in die Aus- und Weiterbildung oder Ersatz und Entschädigung. -/
  | einbeziehungOderErsatz
  /-- Abs 6: gleiche Arbeitsbedingungen oder Ersatz und Entschädigung. -/
  | arbeitsbedingungenOderErsatz
  /-- Abs 7: Anfechtung, Feststellungsklage oder Ersatz und Entschädigung (siehe `GlBG.Beendigung.rechtsbehelf`). -/
  | anfechtungOderFeststellungOderErsatz
  /-- Außerhalb der Ziffern: Die Absätze 1 bis 7 nennen dafür keinen Anspruch. Das heißt nicht, dass die Diskriminierung folgenlos wäre (sie ist verboten); die Rechtsfolge ist im Gesetz nicht geregelt. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Der Anspruch je Bereich. -/
def _root_.AustrianLawLean.GlBG.Tatbestaende.Bereich.anspruch : Bereich → Anspruch
  | .begruendung | .aufstieg => .ersatzMitRahmen
  | .entgelt => .entgeltdifferenzUndEntschaedigung
  | .sozialleistung => .sozialleistungOderErsatz
  | .weiterbildung => .einbeziehungOderErsatz
  | .arbeitsbedingungen => .arbeitsbedingungenOderErsatz
  | .beendigung => .anfechtungOderFeststellungOderErsatz
  | .ausserhalbDerZiffern => .nichtGeregelt

/-- § 12 Abs 2: Die Entgeltdifferenz je Monat, wenn das eigene Entgelt unter dem Vergleichsentgelt liegt (Cent); `0` sonst. -/
def entgeltdifferenz (vergleichCent eigenesCent : Nat) : Nat := vergleichCent - eigenesCent

/-- Wer haftet nach Abs 11 neben dem Belästiger (`Tatform`)? Abs 11 Satz 1: der Belästiger, und bei Abs 1 Z 2 auch der Arbeitgeber. Bei Z 1 ist der Arbeitgeber selbst der Belästiger. Bei Z 3 und Z 4 nennt Abs 11
    den Arbeitgeber nicht (`nein` heißt nur: nicht nach Abs 11; andere Anspruchsgrundlagen sind nicht geprüft). Bei Anweisung und Naheverhältnis ist es nicht geregelt (`offen`). -/
def anspruchGegenArbeitgeber : Tatform → Wertung
  | .durchArbeitgeber => .ja
  | .unterlassenAbhilfe => .ja
  | .durchDritteImArbeitsverhaeltnis => .nein
  | .durchDritteAusserhalb => .nein
  | .anweisung => .offen
  | .naheverhaeltnis => .offen

/-! ## Beweislast (§ 12 Abs 12, § 26 Abs 12) -/

/-- Ausgang der Beweislastregel. -/
inductive Ausgang where
  /-- Glaubhaft gemacht und nicht entkräftet: Die Diskriminierung steht fest. -/
  | festgestellt
  /-- Nicht glaubhaft gemacht oder entkräftet. Das heißt nicht, dass das Verhalten rechtmäßig wäre, nur dass kein Anspruch nach dem GlBG besteht. -/
  | nichtFestgestellt
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 12 Abs 12 Satz 1 und 2, § 26 Abs 12: Die betroffene Person macht die Diskriminierung glaubhaft (`glaubhaftGemacht`); dem Beklagten obliegt der Beweis, dass es bei Abwägung aller Umstände
    wahrscheinlicher ist, dass ein anderes glaubhaft gemachtes Motiv ausschlaggebend war oder eine Ausnahme vorliegt (`beklagterBeweist`). Ein gelungener Gegenbeweis (`.ja`) schließt die Feststellung
    aus, auch wenn die Glaubhaftmachung offen ist (Fehlen oder Entkräftung führen beide zu `nichtFestgestellt`; Reihenfolge der Fälle seit der Korrektur in `GlBG.RahmenAllgemein`). -/
def beweislast (glaubhaftGemacht beklagterBeweist : Wertung) : Ausgang :=
  match glaubhaftGemacht, beklagterBeweist with
  | .nein, _ => .nichtFestgestellt
  | _, .ja => .nichtFestgestellt
  | .ja, .nein => .festgestellt
  | _, _ => .offen

/-- Was der Beklagte beweisen kann. -/
inductive Gegenbeweis where
  /-- Ein anderes glaubhaft gemachtes Motiv war wahrscheinlicher ausschlaggebend. -/
  | anderesMotiv
  /-- Das andere Geschlecht ist unverzichtbare Voraussetzung für die Tätigkeit (§ 12 Abs 12 Satz 2). -/
  | unverzichtbaresGeschlecht
  /-- Ein Rechtfertigungsgrund liegt vor (§ 5 Abs 2 im I. Teil; §§ 19 Abs 2 und 20 im II. Teil). -/
  | rechtfertigungsgrund
  /-- Bei Belästigung: Die vom Beklagten glaubhaft gemachten Tatsachen sind wahrscheinlicher wahr (Satz 3). -/
  | tatsachenWahr
  deriving DecidableEq, Repr

/-- Welcher Art der Tatbestand ist, auf den sich die betroffene Person beruft: eine unterschiedliche Behandlung (§§ 3, 4 bzw. 17, 18) oder eine Belästigung (§§ 6, 7 bzw. 21). -/
inductive Tatbestandsart where
  | unterschiedlicheBehandlung
  | belaestigung
  deriving DecidableEq, Repr

/-- Welche Gegenbeweise das Gesetz in welchem Teil zulässt (§ 12 Abs 12 und § 26 Abs 12). -/
def Gegenbeweis.zulaessig (teil : Beendigung.Hauptstueck) (art : Tatbestandsart) : Gegenbeweis → Bool
  | .anderesMotiv => art = .unterschiedlicheBehandlung
  | .unverzichtbaresGeschlecht => teil = .geschlecht && art = .unterschiedlicheBehandlung
  | .rechtfertigungsgrund => art = .unterschiedlicheBehandlung
  | .tatsachenWahr => art = .belaestigung

/-- Die Obergrenze der Anhaltspunkte der Rechtsprechung für eine Beendigungsdiskriminierung: die im Gesetz für Einstellung, Beförderung und Belästigung vorgesehenen Beträge (RS0130287), und nur diese
    drei Rahmen. **Keine Rahmen des Gesetzes für die Beendigung** (siehe die Spannung im Kopf). -/
def anhaltspunkteBeendigung (monatsentgeltCent entgeltdifferenzMonatlichCent : Nat) : List Rahmen :=
  [einstellung .ja .nein monatsentgeltCent, aufstieg .ja .nein entgeltdifferenzMonatlichCent, belaestigung .ja]

/-! ## Sätze -/

/-- Die außerhalb der Ziffern liegende Diskriminierung hat im Gesetz keine Rechtsfolge; jede Ziffer hat eine. -/
theorem ausserhalb_nicht_geregelt (b : Bereich) : b.anspruch = .nichtGeregelt ↔ b = .ausserhalbDerZiffern := by
  cases b <;> simp [Bereich.anspruch]

/-- **Grenzen der Einstellung beidseitig:** Zwei Monatsentgelte von 2 000 Euro (200 000 Cent) sind 4 000 Euro; 4 000 Euro reichen (`ja`), 3 999,99 Euro nicht (`nein`). Die Obergrenze der Z 2: 500 Euro
    sind der letzte zulässige Betrag, 500,01 Euro nicht mehr. -/
theorem einstellung_grenzen :
    imRahmen (einstellung .ja .nein 200000) 400000 = .ja ∧ imRahmen (einstellung .ja .nein 200000) 399999 = .nein ∧
    imRahmen (einstellung .nein .ja 200000) 50000 = .ja ∧ imRahmen (einstellung .nein .ja 200000) 50001 = .nein := by
  decide

/-- **Grenzen des Aufstiegs beidseitig:** Eine Entgeltdifferenz von 300 Euro im Monat ergibt für drei Monate mindestens 900 Euro (90 000 Cent): 900 Euro reichen, 899,99 Euro nicht. Die Z 2 deckelt auf 500 Euro. -/
theorem aufstieg_grenzen :
    imRahmen (aufstieg .ja .nein 30000) 90000 = .ja ∧ imRahmen (aufstieg .ja .nein 30000) 89999 = .nein ∧
    imRahmen (aufstieg .nein .ja 30000) 50000 = .ja ∧ imRahmen (aufstieg .nein .ja 30000) 50001 = .nein := by
  decide

/-- **Alle Ausgänge von Einstellung und Aufstieg:** Z 1, Z 2, weder Z 1 noch Z 2 (`nichtBeziffert`), offen. -/
theorem rahmen_ausgaenge :
    einstellung .ja .nein 200000 = .mindestens 400000 ∧ einstellung .nein .ja 200000 = .hoechstens 50000 ∧ einstellung .nein .nein 200000 = .nichtBeziffert ∧
    einstellung .offen .ja 200000 = .offen ∧ einstellung .nein .offen 200000 = .offen ∧ einstellung .ja .ja 200000 = .mindestens 400000 ∧
    aufstieg .ja .nein 30000 = .mindestens 90000 ∧ aufstieg .nein .ja 30000 = .hoechstens 50000 ∧ aufstieg .nein .nein 30000 = .nichtBeziffert ∧
    aufstieg .offen .nein 30000 = .offen := by
  decide

/-- **Ohne Zahl entscheidet der Rahmen nichts:** Bei `nichtBeziffert` und `offen` ist jeder Betrag `offen`. -/
theorem ohne_zahl_offen (betrag : Nat) : imRahmen .nichtBeziffert betrag = .offen ∧ imRahmen .offen betrag = .offen := ⟨rfl, rfl⟩

/-- **Belästigung: mindestens 1 000 Euro:** Die Entschädigung ist nie niedriger als 1 000 Euro (100 000 Cent). -/
theorem belaestigung_mindestens_1000 (angemessen : Nat) : mindestbetragBelaestigungCent ≤ entschaedigungBelaestigung angemessen := by
  unfold entschaedigungBelaestigung
  omega

/-- Ist der angemessene Betrag höher, gebührt er. -/
theorem belaestigung_angemessen_hoeher (angemessen : Nat) (h : mindestbetragBelaestigungCent ≤ angemessen) :
    entschaedigungBelaestigung angemessen = angemessen := by
  unfold entschaedigungBelaestigung
  omega

/-- **Grenzen der Belästigung beidseitig:** 999,99 Euro angemessen ergibt 1 000 Euro; 1 000,00 und 1 000,01 Euro bleiben, wie sie sind. -/
theorem belaestigung_grenzen :
    entschaedigungBelaestigung 99999 = 100000 ∧ entschaedigungBelaestigung 100000 = 100000 ∧ entschaedigungBelaestigung 100001 = 100001 ∧
    imRahmen (belaestigung .ja) 100000 = .ja ∧ imRahmen (belaestigung .ja) 99999 = .nein := by
  decide

/-- Die Rechnung bei Belästigung stimmt mit der des Moduls für Behinderung überein (§ 7i BEinstG, gleiche Zahl 1 000 Euro). -/
theorem belaestigung_wie_beinstg (angemessen : Nat) :
    entschaedigungBelaestigung angemessen = BEinstG.Diskriminierung.entschaedigungBelaestigungCent angemessen := by
  rfl

/-- Der Rahmen der Einstellung stimmt bei entschiedenen Wertungen mit dem des Moduls für Behinderung überein (§ 7e BEinstG). -/
theorem einstellung_wie_beinstg (haette nur : Bool) (me : Nat) :
    einstellung (Wertung.ofBool haette) (Wertung.ofBool nur) me =
      match BEinstG.Diskriminierung.ersatzNichtbegruendung haette nur me with
      | .mindestens c => .mindestens c
      | .hoechstens c => .hoechstens c
      | .nichtBeziffert => .nichtBeziffert := by
  cases haette <;> cases nur <;> rfl

/-- Plausibilitätstest (kein Praxisfall): Der Betrag des OLG Linz (2 000 Euro, RL0000098, Instanzgericht, nicht bindend) liegt über dem Mindestbetrag von 1 000 Euro. -/
theorem olg_linz_ueber_mindestbetrag : imRahmen (belaestigung .ja) 200000 = .ja := by decide

/-- **Die Beweislast in allen Ausgängen:** nicht glaubhaft gemacht: `nichtFestgestellt`; glaubhaft gemacht und Gegenbeweis misslungen: `festgestellt`; Gegenbeweis gelungen (auch bei offener Glaubhaftmachung): `nichtFestgestellt`; sonst `offen`. -/
theorem beweislast_ausgaenge :
    beweislast .nein .nein = .nichtFestgestellt ∧ beweislast .nein .ja = .nichtFestgestellt ∧ beweislast .nein .offen = .nichtFestgestellt ∧
    beweislast .ja .nein = .festgestellt ∧ beweislast .ja .ja = .nichtFestgestellt ∧ beweislast .ja .offen = .offen ∧
    beweislast .offen .nein = .offen ∧ beweislast .offen .ja = .nichtFestgestellt ∧ beweislast .offen .offen = .offen := by
  decide

/-- Die Beweislastregel stimmt bei entschiedenen Wertungen mit `GlBG.Beendigung.diskriminierungFestgestellt` überein. -/
theorem beweislast_wie_beendigung (a b : Bool) :
    (beweislast (Wertung.ofBool a) (Wertung.ofBool b) = .festgestellt ↔ Beendigung.diskriminierungFestgestellt a b = true) := by
  cases a <;> cases b <;> simp [beweislast, Wertung.ofBool, Beendigung.diskriminierungFestgestellt]

/-- **Offen heißt nie „festgestellt“:** Ist eine der beiden Wertungen offen, ist der Ausgang nie `festgestellt`. -/
theorem offen_nie_festgestellt (a b : Wertung) (h : a = .offen ∨ b = .offen) : beweislast a b ≠ .festgestellt := by
  cases a <;> cases b <;> simp_all [beweislast]

/-- **Das unverzichtbare Geschlecht gibt es nur im I. Teil:** Als Gegenbeweis ist es nur im I. Teil bei einer unterschiedlichen Behandlung zugelassen; bei Belästigung nur der Beweis der Wahrheit der
    Tatsachen. -/
theorem unverzichtbares_geschlecht_nur_teil_eins :
    Gegenbeweis.zulaessig .geschlecht .unterschiedlicheBehandlung .unverzichtbaresGeschlecht = true ∧
    Gegenbeweis.zulaessig .andereGruende .unterschiedlicheBehandlung .unverzichtbaresGeschlecht = false ∧
    Gegenbeweis.zulaessig .geschlecht .belaestigung .unverzichtbaresGeschlecht = false ∧
    Gegenbeweis.zulaessig .geschlecht .belaestigung .tatsachenWahr = true ∧
    Gegenbeweis.zulaessig .andereGruende .belaestigung .anderesMotiv = false ∧
    Gegenbeweis.zulaessig .andereGruende .unterschiedlicheBehandlung .rechtfertigungsgrund = true := by
  decide

/-- Haftung des Arbeitgebers bei Belästigung nach Abs 11: Bei Z 1 und Z 2 ja, bei Z 3 und Z 4 nein (nicht nach Abs 11), bei Anweisung und Naheverhältnis offen. -/
theorem haftung_arbeitgeber :
    anspruchGegenArbeitgeber .durchArbeitgeber = .ja ∧ anspruchGegenArbeitgeber .unterlassenAbhilfe = .ja ∧
    anspruchGegenArbeitgeber .durchDritteImArbeitsverhaeltnis = .nein ∧ anspruchGegenArbeitgeber .durchDritteAusserhalb = .nein ∧
    anspruchGegenArbeitgeber .anweisung = .offen ∧ anspruchGegenArbeitgeber .naheverhaeltnis = .offen := by
  decide

/-- **Der Wortlaut nennt für die Beendigung keinen Betrag:** Der Bereich hat den Anspruch `anfechtungOderFeststellungOderErsatz`, und die Ersatzbeträge anderer Absätze sind kein Rahmen
    dieses Bereichs. -/
theorem beendigung_ohne_betrag :
    Bereich.beendigung.anspruch = .anfechtungOderFeststellungOderErsatz ∧ Bereich.beendigung.anspruch ≠ .ersatzMitRahmen := by
  decide

/-- Die Anhaltspunkte der Rechtsprechung für die Beendigung sind drei Rahmen der anderen Absätze, und **nicht** ein Rahmen der Beendigung. -/
theorem beendigung_anhaltspunkte_sind_kein_rahmen :
    anhaltspunkteBeendigung 200000 30000 = [.mindestens 400000, .mindestens 90000, .mindestens 100000] ∧
    Bereich.beendigung.anspruch ≠ Bereich.begruendung.anspruch := by
  decide

/-- Die Entgeltdifferenz (Abs 2) ist null, wenn das eigene Entgelt nicht niedriger ist; sonst der Unterschied. -/
theorem entgeltdifferenz_beispiele :
    entgeltdifferenz 300000 280000 = 20000 ∧ entgeltdifferenz 280000 300000 = 0 ∧ entgeltdifferenz 300000 300000 = 0 := by
  decide

/-- Die Ansprüche je Bereich: alle sieben Ziffern haben je einen Anspruch, `ausserhalbDerZiffern` hat keinen geregelten. -/
theorem ansprueche_je_bereich :
    Bereich.begruendung.anspruch = .ersatzMitRahmen ∧ Bereich.entgelt.anspruch = .entgeltdifferenzUndEntschaedigung ∧
    Bereich.sozialleistung.anspruch = .sozialleistungOderErsatz ∧ Bereich.weiterbildung.anspruch = .einbeziehungOderErsatz ∧
    Bereich.aufstieg.anspruch = .ersatzMitRahmen ∧ Bereich.arbeitsbedingungen.anspruch = .arbeitsbedingungenOderErsatz ∧
    Bereich.beendigung.anspruch = .anfechtungOderFeststellungOderErsatz ∧ Bereich.ausserhalbDerZiffern.anspruch = .nichtGeregelt := by
  decide

end AustrianLawLean.GlBG.Rechtsfolgen
