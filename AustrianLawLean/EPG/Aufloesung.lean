import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.EheG.Scheidung

/-!
# Auflösung der eingetragenen Partnerschaft (§§ 13 bis 17 EPG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026. EPG § 13 (`NOR40192577`), § 14 (`NOR40192578`), § 15
(`NOR40192579`), jeweils in Kraft seit 1. Juli 2018, § 16 (`NOR40112717`), § 17 (`NOR40112718`). Eine zum
1. Jänner 2027 oder später kundgemachte Fassung gibt es im RIS nicht.

Zitate:
* **§ 13 Abs 1 EPG:** „Die eingetragene Partnerschaft wird durch den Tod oder die Todeserklärung eines
  eingetragenen Partners oder durch eine gerichtliche Auflösungsentscheidung aufgelöst.“
* **§ 13 Abs 2 EPG:** „Die Auflösung kann ein eingetragener Partner nur selbst begehren, wenn er dafür
  entscheidungsfähig ist. Fehlt ihm diese Fähigkeit, so kann ihn ein gesetzlicher Vertreter dabei nur
  vertreten, wenn die Vertretungshandlung zur Wahrung seines Wohles erforderlich ist. Gibt der eingetragene
  Partner aber zu erkennen, dass er die vom gesetzlichen Vertreter geplante Vertretungshandlung ablehnt, so hat
  diese zu unterbleiben, es sei denn, sein Wohl wäre sonst erheblich gefährdet.“
* **§ 14 Abs 2 Z 1 und 3 EPG:** „Die Auflösung ist ausgeschlossen, wenn 1. der eingetragene Partner nach Wegfall
  des Irrtums oder der Zwangslage oder nach der Entdeckung der Täuschung oder nach Erlangung der
  Partnerschaftsfähigkeit zu erkennen gegeben hat, dass er die eingetragene Partnerschaft dennoch fortsetzen
  will; […] 3. im Fall des Abs. 1 Z 4 das Verlangen mit Rücksicht auf die Gestaltung der bisherigen
  Lebensgemeinschaft sittlich nicht gerechtfertigt erscheint.“
* **§ 14 Abs 4 EPG:** „Die Auflösungsklage nach Abs. 1 kann nur binnen eines Jahres erhoben werden. Die Frist
  beginnt in den Fällen des Abs. 1 Z 1 mit dem Zeitpunkt, in dem die Begründung oder die Bestätigung der
  eingetragenen Partnerschaft dem gesetzlichen Vertreter bekannt wird oder der eingetragene Partner die
  Partnerschaftsfähigkeit erlangt, in den Fällen des Abs. 1 Z 2 bis 5 mit dem Zeitpunkt, in dem er den Irrtum
  oder die Täuschung entdeckt, im Fall des Abs. 1 Z 6 mit dem Zeitpunkt, in dem die Zwangslage aufhört.“
* **§ 15 Abs 1 EPG:** „Ein eingetragener Partner kann mit Klage die Auflösung der eingetragenen Partnerschaft
  begehren, wenn der andere Teil durch eine schwere Verfehlung die eingetragene Partnerschaft schuldhaft so
  tief zerrüttet hat, dass die Wiederherstellung einer ihrem Wesen entsprechenden Lebensgemeinschaft nicht
  erwartet werden kann. Eine schwere Verfehlung liegt insbesondere vor, wenn ein eingetragener Partner dem
  anderen körperliche Gewalt oder schweres seelisches Leid zugefügt hat. Wer selbst eine Verfehlung begangen
  hat, kann die Auflösung der eingetragenen Partnerschaft nicht begehren, wenn nach der Art der Verfehlung,
  insbesondere wegen des Zusammenhangs der Verfehlung des anderen Teils mit dem eigenen Verschulden, das
  Auflösungsbegehren bei richtiger Würdigung des Wesens der eingetragenen Partnerschaft sittlich nicht
  gerechtfertigt ist.“
* **§ 15 Abs 3 EPG:** „Ist die häusliche Gemeinschaft der eingetragenen Partner seit drei Jahren aufgehoben, so
  kann jeder Teil wegen tiefgreifender unheilbarer Zerrüttung der eingetragenen Partnerschaft deren Auflösung
  mit Klage begehren. Dem Begehren ist jedenfalls stattzugeben.“
* **§ 15 Abs 4 Satz 1 EPG:** „In den Fällen des Abs. 2 darf die eingetragene Partnerschaft nicht aufgelöst werden,
  wenn das Auflösungsbegehren sittlich nicht gerechtfertigt ist.“
* **§ 15 Abs 5 EPG:** „Ist die Lebensgemeinschaft der eingetragenen Partner seit mindestens einem halben Jahr
  aufgehoben, gestehen beide die unheilbare Zerrüttung des partnerschaftlichen Verhältnisses zu und besteht
  zwischen ihnen Einvernehmen über die Auflösung der eingetragenen Partnerschaft, so können sie die Auflösung
  gemeinsam beantragen. Die eingetragene Partnerschaft darf nur aufgelöst werden, wenn beide eine schriftliche
  Vereinbarung über ihre unterhaltsrechtlichen Beziehungen und die gesetzlichen vermögensrechtlichen Ansprüche
  im Verhältnis zueinander für den Fall der Auflösung dem Gericht unterbreiten oder vor Gericht schließen.“
* **§ 16 Abs 1 EPG:** „Das Recht auf Auflösung der eingetragenen Partnerschaft wegen Verschuldens (§ 15 Abs. 1)
  besteht nicht, wenn sich aus dem Verhalten des verletzten eingetragenen Partners ergibt, dass er die
  Verfehlung des anderen verziehen oder sie nicht als die eingetragene Partnerschaft zerstörend empfunden hat.“
* **§ 16 Abs 2 EPG (Auszug):** „Das Recht auf Auflösung der eingetragenen Partnerschaft wegen Verschuldens
  erlischt, wenn die Klage nicht binnen sechs Monaten erhoben wird. Die Frist beginnt mit der Kenntnis des
  Auflösungsgrundes. Sie läuft nicht, solange die häusliche Gemeinschaft der eingetragenen Partner aufgehoben
  ist. Fordert der schuldige eingetragene Partner den anderen auf, die Gemeinschaft herzustellen oder die Klage
  auf Auflösung der eingetragenen Partnerschaft zu erheben, so läuft die Frist vom Empfang der Aufforderung an.
  Die Auflösung ist nicht mehr zulässig, wenn seit dem Eintritt des Auflösungsgrundes zehn Jahre verstrichen
  sind.“
* **§ 17 Abs 1 und 2 EPG:** „(1) Wird die eingetragene Partnerschaft wegen Verschuldens der beklagten Partei
  aufgelöst, so ist dies im Urteil auszusprechen. (2) Hat die beklagte Partei Widerklage erhoben und wird die
  eingetragene Partnerschaft wegen Verschuldens beider Teile aufgelöst, so sind beide für schuldig zu erklären.
  Ist das Verschulden des einen Teiles erheblich schwerer als das des anderen, so ist zugleich auszusprechen,
  dass seine Schuld überwiegt.“
* **§ 17 Abs 3 EPG:** „Auch ohne Erhebung einer Widerklage ist auf Antrag der beklagten Partei die Mitschuld der
  klagenden Partei auszusprechen, wenn die eingetragene Partnerschaft wegen einer Verfehlung der beklagten
  Partei aufgelöst wird und diese zur Zeit der Erhebung der Klage oder später auf Auflösung wegen Verschuldens
  hätte klagen können. Hatte die beklagte Partei bei der Klageerhebung das Recht, die Auflösung wegen
  Verschuldens der klagenden Partei zu begehren, bereits verloren, so ist dem Antrag gleichwohl stattzugeben,
  wenn dies der Billigkeit entspricht. Abs. 2 Satz 2 gilt entsprechend.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Materialien

**ErläutRV 485 BlgNR XXIV. GP (Regierungsvorlage zum EPG), zu § 15 EPG** (www.parlament.gv.at, Dokument fnameorig_172332.html),
gelesen am 9. Dezember 2026, zu Abs 3: ‚Nach Abs. 3 soll jeder Teil wegen tiefgreifender unheilbarer Zerrüttung der
Lebensgemeinschaft deren Auflösung begehren können, wenn die häusliche Gemeinschaft seit drei Jahren aufgehoben ist.
Um sowohl den Forderungen jener Interessenvertretungen, die ein liberales Auflösungsrecht befürworten, als auch jenen
Stimmen, die dem Element der Dauer mehr Gewicht beimessen wollen, entgegenzukommen, wird vorgeschlagen, dass einem
solchen Begehren anders als im Eherecht bereits nach dreijähriger Auflösung der häuslichen Gemeinschaft jedenfalls
stattzugeben ist. § 55 Abs. 3 EheG soll also nicht übernommen werden.‘ Zu Abs 4 sagen die Materialien nur: ‚Abs. 4
sieht im Sinne des Gleichheitsgrundsatzes ein Korrektiv vor.‘ Der Wortlaut des Abs 4 Satz 1 beschränkt die
Härteklausel auf „die Fälle des Abs. 2“. § 43 Abs 1 EPG (`NOR40233249`, „Sinngemäß anwendbares Bundesrecht“) nennt § 55 EheG
nicht (Z 27 erfasst nur „die gemeinsamen Kinder betreffenden ehe- und kindschaftsrechtlichen Bestimmungen“; § 55a EheG
kommt nur in einer Aufzählung von Verfahren vor). Issue #168 gelöst: Wortlaut und Materialien
entscheiden die Frage gleichlautend; Rechtsprechung des OGH zu § 15 Abs 3 EPG gibt es im RIS nicht (Abfragen:
Norm „EPG § 15“, Volltext „eingetragene Partnerschaft“ mit „Zerrüttung“ bzw. „drei Jahren“; einziger Treffer
RS0133880 zu Abs 1).

## Rechtsprechung

Abgefragt: `ris.py judikatur "EPG §15"` (Justiz), ebenso zu §§ 14 und 16 (keine Treffer). **OGH RS0133880**
(6Ob212/21a; 4Ob173/25g, `ECLI:AT:OGH0002:2021:RS0133880`, Norm EPG § 15 Abs 1), im Wortlaut: »§ 15 Abs 1 EPG
entspricht grundsätzlich § 49 EheG. Zwar nennt § 15 Abs 1 EPG als Beispiel für eine schwere Eheverfehlung den
Tatbestand des Ehebruchs nicht ausdrücklich. Geschlechtsverkehr mit einer anderen (gleich- oder verschieden
geschlechtlichen) Person kann jedoch einen Auflösungsgrund im Sinne des § 15 EPG darstellen, weil es sich in § 15
Abs 1 EPG nur um eine demonstrative (arg: „insbesondere“) Aufzählung handelt und eine umfassende
Vertrauensbeziehung im Sinne des § 8 Abs 2 EPG wohl auch die Treue gegenüber dem Vertragspartner beinhaltet.«
Rechtsprechung zu den Fristen der §§ 14 und 16 wurde im RIS nicht gefunden (auch nicht im Volltext der Entscheidungen, Suche
22. 12. 2026). Das Modell zieht darum zwei Folgerungen:
* **§ 16 Abs 2** entspricht im Wortlaut § 57 EheG. Das Modell überträgt die Rechtsprechung dazu (materiellrechtliche Ausschlussfrist, OGH
  RS0057228, 7 Ob 21/19t, siehe `EheG.Scheidung`).
* **§ 14 Abs 4** entspricht nicht § 57, sondern § 40 Abs 1 und 2 EheG, der die Aufhebungsklage ebenso auf ein Jahr befristet; nach den
  Materialien fasst § 14 ‚die Regelungen über die Aufhebung wegen Mängeln bei der Begründung‘ zusammen (ErläutRV 485 BlgNR XXIV. GP, zu § 14).
  Die Frist des § 40 EheG nennt OGH RS0056328 eine »Ausschlußfrist«. Sie begrenzt das Recht selbst, die Auflösung zu verlangen, und nicht
  einen Schritt in einem Verfahren; das Modell behandelt sie darum als materiellrechtlich. Eine Entscheidung zu einem freien Endtag fand sich
  auch zu § 40 EheG nicht (Suche 22. 12. 2026, Justiz, Volltext ‚§ 40 EheG‘ mit Werktag, Sonntag, Samstag).

## Befunde

* **Nach drei Jahren immer, nicht erst nach sechs (`abs3_drei_jahre_immer`, `anders_als_eheg`):** § 15 Abs 3
  EPG verlangt eine seit drei Jahren aufgehobene häusliche Gemeinschaft und ordnet dann an, dem Begehren
  „jedenfalls“ stattzugeben. Das EheG gibt erst nach sechs Jahren („jedenfalls“, § 55 Abs 3 EheG) und kennt
  dazwischen die Abweisung bei erwarteter Wiederherstellung und die Härteklausel. Im Modell zeigt das
  `anders_als_eheg`: Nach vierzig Monaten weist das EheG-Modell das Begehren bei erwarteter Wiederherstellung
  ab, das EPG-Modell gibt statt. Der Wortlaut des § 15 Abs 3 EPG kennt keine Abweisungsgründe; die Härteklausel des Abs 4 gilt nur für „die Fälle des Abs. 2“,
  und die Materialien (ErläutRV 485 BlgNR XXIV. GP, siehe Materialien) sagen ausdrücklich, dass § 55 Abs. 3 EheG ‚nicht übernommen‘ werden soll und
  dem Begehren ‚anders als im Eherecht bereits nach dreijähriger Auflösung der häuslichen Gemeinschaft jedenfalls
  stattzugeben ist‘ (Issue #168 gelöst; Rechtsprechung zu Abs 3 gibt es nicht).
* **Einvernehmen wie bei der Ehe, ohne Kinderteil (`einvernehmlich_iff`, `aufloesung_iff_eheg_ohne_kinder`):**
  Die einvernehmliche Auflösung braucht ein halbes Jahr aufgehobene Lebensgemeinschaft, Zugeständnis und
  Einvernehmen und die schriftliche Vereinbarung über Unterhalt und vermögensrechtliche Ansprüche. Im
  Wortlaut des § 15 Abs 5 steht (anders als in § 55a Abs 2 EheG) keine Vereinbarung über gemeinsame Kinder; das
  Modell stimmt mit dem EheG-Modell ohne gemeinsame Kinder überein. Ob § 43 Abs 1 Z 27 (sinngemäße Anwendung der
  kindschaftsrechtlichen Bestimmungen) eine solche Vereinbarung verlangt, ist nicht modelliert.
* **Vertretung bei Verlust der Entscheidungsfähigkeit (`vertretung_nur_wenn_erforderlich`,
  `ablehnung_sperrt_vertretung`):** Fehlt dem Partner die Entscheidungsfähigkeit, kann der gesetzliche Vertreter
  die Auflösung nur begehren, wenn es zur Wahrung seines Wohles erforderlich ist, und nicht gegen die erkennbare
  Ablehnung des Partners, außer sein Wohl wäre sonst erheblich gefährdet.
* **Zehn Jahre sind die absolute Grenze (`verschuldensklage_nach_zehn_jahren_nie`):** Auch wenn die Frist ruht,
  weil die häusliche Gemeinschaft aufgehoben ist, ist die Verschuldensklage zehn Jahre nach Eintritt des
  Auflösungsgrundes nicht mehr zulässig (§ 16 Abs 2).
* **Willensmangel mit Jahresfrist (`willensmangel_beispiele`, `willensmangel_freie_tage`):** Die Klage nach § 14 ist nur binnen eines Jahres
  ab dem im Gesetz bezeichneten Zeitpunkt möglich; die Fortsetzung der Partnerschaft nach Wegfall des Mangels
  schließt die Auflösung aus (`fortsetzung_schliesst_aus`), das Verlangen wegen Irrtums über Umstände (Z 4) auch,
  wenn es sittlich nicht gerechtfertigt ist (`sittlich_nur_bei_umstandsirrtum`).
* **Untreue als schwere Verfehlung (`untreue_nur_nach_rechtsprechung`):** Der Wortlaut des § 15 Abs 1 Satz 2
  nennt Gewalt und schweres seelisches Leid; Untreue nennt er nicht, nach OGH RS0133880 kann sie ein
  Auflösungsgrund sein (siehe Spannungen).

**Annahmen:** (1) Monate des aufgehobenen Zusammenlebens sind vollendete Monate; „seit drei Jahren“ heißt
`36 ≤ Monate`, „seit mindestens einem halben Jahr“ `6 ≤ Monate` (genau, siehe `EheG.Scheidung`). (2) Die Fristen
der §§ 14 und 16 enden nach **Lesart** mit dem Tag des letzten Monats (Jahres), der dem Tag des Fristbeginns
entspricht (wie § 902 Abs 2 ABGB, `Grundlagen.Datum.plusMonate` und `plusJahre`, Klemmung am Monatsende); das EPG
ordnet das nicht an, Rechtsprechung dazu wurde nicht gefunden. Fällt dieser Tag auf einen Samstag, Sonntag oder Feiertag, genügt die
Klage am nächsten Werktag (§ 903 Satz 3 ABGB, Art 5 EuFrÜb, `Grundlagen.MaterielleFrist`), am Karfreitag ist das `offen`. Bei der Zehnjahresgrenze („verstrichen“) ist
ebenfalls der Tag gleicher Benennung noch zulässig (Lesart). (3) Der Stillstand der Sechsmonatsfrist nach § 16
Abs 2 Satz 3 verschiebt das Fristende um die Tage der aufgehobenen häuslichen Gemeinschaft (Lesart); die
Aufforderung nach Satz 4 lässt die Frist vom Empfang an ohne Stillstand laufen (Lesart). (4) Schwere
Verfehlung, Zerrüttung, Verzeihung, Verschulden und die sittliche Rechtfertigung sind Wertungen und daher
Parameter.

## Spannungen

### Untreue ist im Wortlaut des § 15 Abs 1 EPG nicht genannt, kann aber nach dem OGH ein Auflösungsgrund sein
**Art:** Ergänzung

**Wortlaut:** § 15 Abs 1 Satz 2 EPG: „Eine schwere Verfehlung liegt insbesondere vor, wenn ein eingetragener
Partner dem anderen körperliche Gewalt oder schweres seelisches Leid zugefügt hat.“ (`NOR40192579`)

**Rechtsprechung:** OGH RS0133880 (6Ob212/21a; 4Ob173/25g): „Geschlechtsverkehr mit einer anderen (gleich- oder
verschieden geschlechtlichen) Person kann jedoch einen Auflösungsgrund im Sinne des § 15 EPG darstellen, weil es
sich in § 15 Abs 1 EPG nur um eine demonstrative (arg: „insbesondere“) Aufzählung handelt“.

**Modell:** `einordnung .untreue = .kannNachRechtsprechung` gegenüber `einordnung .koerperlicheGewalt =
.imWortlautGenannt` (Satz `untreue_nur_nach_rechtsprechung`). Das Modell sagt nur „kann“, nicht „ist“: ob die
Untreue im Einzelfall eine schwere Verfehlung und die Zerrüttung schuldhaft ist, bleibt eine Wertung.

## Nicht modelliert

* Die Auflösung nach § 15 Abs 2 (psychische Krankheit, ansteckende Krankheit) und Abs 4 (sittliche
  Rechtfertigung bei außergewöhnlicher Härte), das Nachschieben von Gründen nach Fristablauf (§ 16 Abs 3), die
  Dauer einer Hemmung bei unabwendbarem Zufall und fehlender Vertretung (§ 14 Abs 5, § 16 Abs 2 Satz 6; nur als Behauptung
  geführt, `hemmungBehauptet`), Verzeihung
  (§ 16 Abs 1) als Wertung, das gerichtliche Verfahren.
* Der Schuldausspruch bei Willensmängeln und Zerrüttung (§ 18) und die Folgen des Schuldausspruchs im Einzelnen
  (Unterhalt: `EPG.Unterhalt`).
* Der Tod und die Todeserklärung als Auflösungsgründe (§ 13 Abs 1) als Rechtsfolge im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13 bis 17 EPG, OGH RS0133880 (Vertretung, Willensmängel mit Jahresfrist, Zerrüttung nach drei Jahren, einvernehmliche Auflösung, Verschuldensklage mit Fristen, Schuldausspruch; Spannung: Untreue) | `abs3_drei_jahre_immer`, `anders_als_eheg`, `einvernehmlich_iff`, `aufloesung_iff_eheg_ohne_kinder`, `verschuldensklage_nach_zehn_jahren_nie`, `untreue_nur_nach_rechtsprechung`, `verlorenes_recht_nur_bei_billigkeit`

namespace AustrianLawLean.EPG.Aufloesung

open Grundlagen
open Grundlagen.Wertung (Wertung)
open Grundlagen.Fristende (Fristkalender Regel argKalender)

/-! ## Wer die Auflösung begehren kann (§ 13 Abs 2) -/

/-- Wer die Auflösung begehrt. -/
inductive Begehren where
  /-- Der Partner begehrt die Auflösung selbst. -/
  | selbst
  /-- Der gesetzliche Vertreter begehrt sie für den nicht entscheidungsfähigen Partner. -/
  | durchVertreter
  /-- Ein Begehren ist nicht zulässig. -/
  | unzulaessig
  deriving DecidableEq, Repr

/-- § 13 Abs 2 EPG. `entscheidungsfaehig`: der Partner ist für das Begehren entscheidungsfähig;
    `erforderlichFuerWohl`: die Vertretungshandlung ist zur Wahrung seines Wohles erforderlich;
    `partnerLehntAb`: er gibt zu erkennen, dass er die geplante Vertretungshandlung ablehnt;
    `wohlErheblichGefaehrdet`: sein Wohl wäre ohne sie erheblich gefährdet. -/
def begehren (entscheidungsfaehig erforderlichFuerWohl partnerLehntAb wohlErheblichGefaehrdet : Bool) :
    Begehren :=
  if entscheidungsfaehig then .selbst
  else if !erforderlichFuerWohl then .unzulaessig
  else if partnerLehntAb && !wohlErheblichGefaehrdet then .unzulaessig
  else .durchVertreter

/-- Befund: Ein nicht entscheidungsfähiger Partner wird nie vertreten, wenn die Vertretungshandlung nicht zur
    Wahrung seines Wohles erforderlich ist (ausgewiesen: entfaltet `begehren`). -/
theorem vertretung_nur_wenn_erforderlich (l w : Bool) :
    begehren false false l w ≠ .durchVertreter := by
  simp [begehren]

/-- Befund: Lehnt der Partner die geplante Vertretungshandlung erkennbar ab, unterbleibt sie, außer sein Wohl
    wäre sonst erheblich gefährdet. -/
theorem ablehnung_sperrt_vertretung :
    begehren false true true false = .unzulaessig ∧ begehren false true true true = .durchVertreter := by
  decide

/-- Beispiele: jeder Ausgang kommt vor. -/
example :
    begehren true false false false = .selbst ∧ begehren false true false false = .durchVertreter ∧
    begehren false false false false = .unzulaessig := by
  decide

/-! ## Auflösung wegen Willensmängeln (§ 14) -/

/-- Die Gründe des § 14 Abs 1 EPG. -/
inductive Willensmangel where
  /-- Z 1: bei der Begründung (oder Bestätigung) in der Partnerschaftsfähigkeit beschränkt. -/
  | beschraenktePartnerschaftsfaehigkeit
  /-- Z 2: wusste nicht, dass es eine eingetragene Partnerschaft ist, oder gab die Erklärung nicht ab. -/
  | erklaerungsmangel
  /-- Z 3: Irrtum in der Person des anderen. -/
  | personIrrtum
  /-- Z 4: Irrtum über Umstände, die die Person des anderen betreffen. -/
  | umstandsIrrtum
  /-- Z 5: arglistige Täuschung mit Wissen des anderen. -/
  | taeuschung
  /-- Z 6: widerrechtliche Drohung. -/
  | drohung
  deriving DecidableEq, Repr

/-- Der Ausgang einer Klage nach § 14. -/
inductive Erfolg where
  /-- Weder ein Ausschluss noch eine Verfristung: die Auflösung ist möglich (der Grund selbst ist als
      gegeben angenommen). -/
  | moeglich
  /-- Ausgeschlossen, weil der Partner die Fortsetzung zu erkennen gegeben hat (Abs 2 Z 1). -/
  | ausgeschlossenFortsetzung
  /-- Ausgeschlossen, weil das Verlangen im Fall der Z 4 sittlich nicht gerechtfertigt erscheint
      (Abs 2 Z 3). -/
  | ausgeschlossenSittlich
  /-- Ob die Klage noch in der Jahresfrist liegt, ist nicht geklärt (Ende am Karfreitag, behauptete Hemmung nach Abs 5). -/
  | offen
  /-- Die Klage ist nicht binnen eines Jahres erhoben worden (Abs 4). -/
  | verfristet
  deriving DecidableEq, Repr

/-- § 14 Abs 4 EPG (Lesart für das Fristende, siehe Annahmen): Rechnerisches Ende der Jahresfrist, die mit dem
    Zeitpunkt `beginn` beginnt (Z 1: Bekanntwerden der Begründung beim gesetzlichen Vertreter oder Erlangen
    der Partnerschaftsfähigkeit; Z 2 bis 5: Entdeckung des Irrtums oder der Täuschung; Z 6: Ende der
    Zwangslage). -/
def klagefristEnde (beginn : Datum) : Datum := beginn.plusMonate 12

/-- § 14 Abs 2 Z 1 und 3, Abs 4 EPG. Die Prüfreihenfolge (Ausschluss vor Verfristung) legt das Modell fest.
    `fortsetzungGezeigt`: der Partner hat nach Wegfall des Mangels zu erkennen gegeben, dass er die
    Partnerschaft dennoch fortsetzen will; `sittlichNichtGerechtfertigt`: im Fall der Z 4 erscheint das
    Verlangen sittlich nicht gerechtfertigt; `beginn`: Fristbeginn; `klage`: Tag, an dem die Klage bei
    Gericht einlangt. Fällt das Ende auf einen Samstag, Sonntag oder Feiertag, genügt der nächste Werktag, am Karfreitag ist das
    offen (`Grundlagen.MaterielleFrist`). `hemmungBehauptet`: Wird behauptet, dass ein unabwendbarer Zufall die Frist gehemmt hat
    oder dass sie mangels gesetzlichen Vertreters später endet (Abs 5)? Dann ist nach dem Jahr `offen` statt `verfristet`. -/
def willensmangel (k : Fristkalender) (g : Willensmangel) (fortsetzungGezeigt sittlichNichtGerechtfertigt : Bool)
    (beginn klage : Datum) (hemmungBehauptet : Bool) : Erfolg :=
  if fortsetzungGezeigt then .ausgeschlossenFortsetzung
  else if g == .umstandsIrrtum && sittlichNichtGerechtfertigt then .ausgeschlossenSittlich
  else match MaterielleFrist.inFristMitHemmung k (klagefristEnde beginn) klage hemmungBehauptet with
    | .ja => .moeglich
    | .offen => .offen
    | .nein => .verfristet

/-- Befund: Hat der Partner die Fortsetzung zu erkennen gegeben, ist die Auflösung ausgeschlossen, wann
    immer die Klage erhoben wird (ausgewiesen: entfaltet `willensmangel`). -/
theorem fortsetzung_schliesst_aus (k : Fristkalender) (g : Willensmangel) (s : Bool) (b t : Datum) (h : Bool) :
    willensmangel k g true s b t h = .ausgeschlossenFortsetzung := by
  simp [willensmangel]

/-- Befund: Die sittliche Rechtfertigung (Abs 2 Z 3) spielt nur beim Irrtum über Umstände (Z 4) eine Rolle. -/
theorem sittlich_nur_bei_umstandsirrtum (k : Fristkalender) (g : Willensmangel) (f : Bool) (b t : Datum) (m : Bool)
    (h : g ≠ .umstandsIrrtum) :
    willensmangel k g f true b t m = willensmangel k g f false b t m := by
  cases g <;> simp_all [willensmangel]

/-- Beispiele: Entdeckung der Täuschung am 15. März 2027; Klage am Mittwoch, 15. März 2028, noch rechtzeitig, am 16. März
    verfristet, mit behaupteter Hemmung offen; Ausschluss durch Fortsetzung und durch Sittenwidrigkeit bei Z 4. -/
theorem willensmangel_beispiele :
    willensmangel (argKalender .offen) .taeuschung false false ⟨2027, 3, 15⟩ ⟨2028, 3, 15⟩ false = .moeglich ∧
    willensmangel (argKalender .offen) .taeuschung false false ⟨2027, 3, 15⟩ ⟨2028, 3, 16⟩ false = .verfristet ∧
    willensmangel (argKalender .offen) .taeuschung false false ⟨2027, 3, 15⟩ ⟨2028, 3, 16⟩ true = .offen ∧
    willensmangel (argKalender .offen) .drohung true false ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ false = .ausgeschlossenFortsetzung ∧
    willensmangel (argKalender .offen) .umstandsIrrtum false true ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ false = .ausgeschlossenSittlich ∧
    willensmangel (argKalender .offen) .personIrrtum false true ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ false = .moeglich := by
  decide +kernel

/-- Beispiele zum freien Endtag: Entdeckung am 18. März 2027, Ende am Samstag, 18. März 2028: am Montag, 20. März, noch möglich, am
    21. verfristet. Entdeckung am 14. April 2027, Ende am Karfreitag, 14. April 2028: am Dienstag nach Ostern offen, am Mittwoch
    verfristet. -/
theorem willensmangel_freie_tage :
    willensmangel (argKalender .offen) .taeuschung false false ⟨2027, 3, 18⟩ ⟨2028, 3, 20⟩ false = .moeglich ∧
    willensmangel (argKalender .offen) .taeuschung false false ⟨2027, 3, 18⟩ ⟨2028, 3, 21⟩ false = .verfristet ∧
    willensmangel (argKalender .offen) .taeuschung false false ⟨2027, 4, 14⟩ ⟨2028, 4, 18⟩ false = .offen ∧
    willensmangel (argKalender .offen) .taeuschung false false ⟨2027, 4, 14⟩ ⟨2028, 4, 19⟩ false = .verfristet := by
  decide +kernel

/-! ## Auflösung wegen Verschuldens oder Zerrüttung (§ 15) -/

/-- Eine Verfehlung im Sinn des § 15 Abs 1 EPG. -/
inductive Verfehlung where
  /-- Körperliche Gewalt gegen den Partner. -/
  | koerperlicheGewalt
  /-- Schweres seelisches Leid, das dem Partner zugefügt wird. -/
  | schweresSeelischesLeid
  /-- Geschlechtsverkehr mit einer anderen Person (Untreue). -/
  | untreue
  /-- Eine andere Verfehlung. -/
  | andere
  deriving DecidableEq, Repr

/-- Wie das Gesetz oder die Rechtsprechung die Verfehlung einordnet. -/
inductive Einordnung where
  /-- Im Wortlaut des § 15 Abs 1 Satz 2 als Beispiel einer schweren Verfehlung genannt. -/
  | imWortlautGenannt
  /-- Nicht im Wortlaut genannt, nach OGH RS0133880 aber ein möglicher Auflösungsgrund. -/
  | kannNachRechtsprechung
  /-- Das Modell weiß es nicht (Wertung im Einzelfall). -/
  | nichtEntschieden
  deriving DecidableEq, Repr

/-- § 15 Abs 1 Satz 2 EPG und OGH RS0133880: Einordnung der Verfehlung. -/
def einordnung : Verfehlung → Einordnung
  | .koerperlicheGewalt => .imWortlautGenannt
  | .schweresSeelischesLeid => .imWortlautGenannt
  | .untreue => .kannNachRechtsprechung
  | .andere => .nichtEntschieden

/-- Befund (Spannung): Untreue steht nicht im Wortlaut, nach der Rechtsprechung kann sie ein Auflösungsgrund
    sein; Gewalt und seelisches Leid sind im Wortlaut genannt. -/
theorem untreue_nur_nach_rechtsprechung :
    einordnung .untreue = .kannNachRechtsprechung ∧ einordnung .koerperlicheGewalt = .imWortlautGenannt ∧
    einordnung .schweresSeelischesLeid = .imWortlautGenannt ∧ einordnung .andere = .nichtEntschieden := by
  decide

/-- § 15 Abs 1 EPG: Kann der Partner die Auflösung wegen Verschuldens begehren? `schuldhafteZerruettung`:
    der andere hat durch eine schwere Verfehlung die Partnerschaft schuldhaft so tief zerrüttet, dass die
    Wiederherstellung nicht erwartet werden kann; `klaegerSittlichGerechtfertigt`: das Begehren eines
    Klägers, der selbst eine Verfehlung begangen hat, ist sittlich gerechtfertigt (sonst `true`). -/
def verschuldensgrund (schuldhafteZerruettung klaegerSittlichGerechtfertigt : Bool) : Bool :=
  schuldhafteZerruettung && klaegerSittlichGerechtfertigt

/-- Ausgang einer Klage nach § 15 Abs 3 EPG. -/
inductive Zerruettung where
  /-- Dem Begehren ist jedenfalls stattzugeben. -/
  | stattgeben
  /-- Die häusliche Gemeinschaft ist noch keine drei Jahre aufgehoben: Abs 3 gibt kein Klagerecht (andere
      Gründe bleiben unberührt). -/
  | zuFrueh
  deriving DecidableEq, Repr

/-- § 15 Abs 3 EPG: `monate`: vollendete Monate, seit denen die häusliche Gemeinschaft aufgehoben ist. -/
def abs3 (monate : Nat) : Zerruettung :=
  if 36 ≤ monate then .stattgeben else .zuFrueh

/-- Befund: Ist die häusliche Gemeinschaft seit drei Jahren aufgehoben, ist dem Begehren jedenfalls
    stattzugeben (ausgewiesen: entfaltet `abs3`). -/
theorem abs3_drei_jahre_immer (m : Nat) (h : 36 ≤ m) : abs3 m = .stattgeben := by
  simp [abs3, h]

/-- Befund (Vergleich mit dem EheG): Nach vierzig Monaten weist das Modell des § 55 EheG das Begehren
    bei erwarteter Wiederherstellung ab, § 15 Abs 3 EPG gibt statt; nach 20 Monaten ist es in beiden zu früh. -/
theorem anders_als_eheg :
    EheG.Scheidung.zerruettung 40 true false false false = .abweisen ∧ abs3 40 = .stattgeben ∧
    EheG.Scheidung.zerruettung 20 false false false false = .zuFrueh ∧ abs3 20 = .zuFrueh := by
  decide

/-- Ergebnis der gemeinsamen Auflösung nach § 15 Abs 5 EPG. -/
inductive Einvernehmen where
  /-- Die eingetragene Partnerschaft darf aufgelöst werden. -/
  | aufloesung
  /-- Die Lebensgemeinschaft ist noch kein halbes Jahr aufgehoben. -/
  | zuFrueh
  /-- Zerrüttung wird nicht von beiden zugestanden oder es fehlt das Einvernehmen. -/
  | keinEinvernehmen
  /-- Die Vereinbarung fehlt oder ist unvollständig. -/
  | vereinbarungFehlt
  deriving DecidableEq, Repr

/-- § 15 Abs 5 EPG: `monate`: vollendete Monate der aufgehobenen Lebensgemeinschaft; `zugestanden`: beide
    gestehen die unheilbare Zerrüttung zu; `einig`: Einvernehmen über die Auflösung; `unterhalt`, `vermoegen`:
    die schriftliche Vereinbarung über die unterhaltsrechtlichen Beziehungen bzw. die gesetzlichen
    vermögensrechtlichen Ansprüche liegt dem Gericht vor oder wird vor Gericht geschlossen. Prüfreihenfolge:
    Frist, Einvernehmen, Vereinbarung (Festlegung des Modells). -/
def einvernehmlicheAufloesung (monate : Nat) (zugestanden einig unterhalt vermoegen : Bool) : Einvernehmen :=
  if monate < 6 then .zuFrueh
  else if !(zugestanden && einig) then .keinEinvernehmen
  else if unterhalt && vermoegen then .aufloesung
  else .vereinbarungFehlt

/-- Befund: Die gemeinsame Auflösung ist nur möglich, wenn alle drei Voraussetzungen zusammenkommen. -/
theorem einvernehmlich_iff (m : Nat) (z e u v : Bool) :
    einvernehmlicheAufloesung m z e u v = .aufloesung ↔
      (6 ≤ m ∧ z = true ∧ e = true ∧ u = true ∧ v = true) := by
  unfold einvernehmlicheAufloesung
  by_cases h1 : m < 6
  · have : ¬ 6 ≤ m := by omega
    simp [h1, this]
  · have h1' : 6 ≤ m := by omega
    cases z <;> cases e <;> cases u <;> cases v <;> simp [h1, h1']

/-- Befund (Vergleich mit dem EheG): Die gemeinsame Auflösung ist genau dann möglich, wenn die einvernehmliche
    Scheidung nach § 55a EheG ohne gemeinsame Kinder möglich wäre (gleiche Frist, gleiche Zugeständnisse,
    Vereinbarung über Unterhalt und Vermögen). -/
theorem aufloesung_iff_eheg_ohne_kinder (m : Nat) (z e u v : Bool) :
    einvernehmlicheAufloesung m z e u v = .aufloesung ↔
      EheG.Scheidung.einvernehmlicheScheidung m z e false ⟨false, u, v⟩ = .scheidung := by
  rw [einvernehmlich_iff, EheG.Scheidung.einvernehmlich_braucht_beides]
  simp [EheG.Scheidung.regelungVollstaendig]

/-- Beispiele: jeder Ausgang kommt vor. -/
example :
    einvernehmlicheAufloesung 6 true true true true = .aufloesung ∧
    einvernehmlicheAufloesung 5 true true true true = .zuFrueh ∧
    einvernehmlicheAufloesung 12 true false true true = .keinEinvernehmen ∧
    einvernehmlicheAufloesung 12 true true true false = .vereinbarungFehlt ∧
    verschuldensgrund true true = true ∧ verschuldensgrund true false = false := by
  decide

/-! ## Fristen der Verschuldensklage (§ 16 Abs 2) -/

/-- **§ 16 Abs 2 EPG:** Ist die Verschuldensklage, am Tag `klage` bei Gericht eingelangt, noch rechtzeitig? Der Text entspricht
    § 57 Abs 1 und 2 EheG, darum rechnet hier dieselbe Definition (`EheG.Scheidung.verschuldensklageZulaessig`, Folgerung): sechs Monate
    ab `kenntnis`, verlängert um die Tage der aufgehobenen häuslichen Gemeinschaft (`stillstandTage`) oder ab dem Empfang der
    `aufforderung`, und höchstens zehn Jahre ab dem `eintritt` des Auflösungsgrundes. Ein Ende an einem freien Tag rückt auf den
    nächsten Werktag, am Karfreitag ist das `offen`. `hemmungBehauptet`: Hemmung der Sechsmonatsfrist nach § 14 Abs 5 (letzter Satz des
    § 16 Abs 2). -/
def verschuldensklageRechtzeitig (k : Fristkalender) (kenntnis : Datum) (stillstandTage : Nat) (aufforderung : Option Datum)
    (eintritt klage : Datum) (hemmungBehauptet : Bool) : Wertung :=
  EheG.Scheidung.verschuldensklageZulaessig k kenntnis stillstandTage aufforderung eintritt klage hemmungBehauptet

/-- Befund (§ 16 Abs 2): Zehn Jahre nach Eintritt des Auflösungsgrundes (und einer Verschiebung an einem freien Tag) ist die
    Verschuldensklage nie mehr zulässig, wie lange die Frist auch ruht, ob aufgefordert wurde und ob eine Hemmung behauptet ist. `hc`: Die zehn Jahre reichen nicht in
    das Frühjahr 2020. -/
theorem verschuldensklage_nach_zehn_jahren_nie (k : Fristkalender) (n : Datum) (s : Nat) (a : Option Datum) (e t : Datum) (b : Bool)
    (h2000 : 2000 ≤ (e.plusJahre 10).jahr) (hr : Datum.lt (e.plusJahre 10) t = true)
    (hs : (Regel.zivilrecht.ende k (e.plusJahre 10).toTag).spaet < t.toTag)
    (hc : EheG.Scheidung.zehnJahresEnden57 k e = (e.plusJahre 10, e.plusJahre 10)) :
    verschuldensklageRechtzeitig k n s a e t b = .nein :=
  EheG.Scheidung.verschuldensklage_nach_zehn_jahren_nie k n s a e t b h2000 hr hs hc

/-- Beispiele: Kenntnis am 12. Jänner 2027: Klage am Montag, 12. Juli, `ja`, am 13. `nein`. Kenntnis am 10. Jänner, Ende am Samstag,
    10. Juli: am Montag, 12. Juli, `ja`, am 13. `nein`, mit behaupteter Hemmung `offen`. Aufforderung am 1. Februar 2028: bis 1. August
    2028. Eintritt am 5. Mai 2017: am 5. Mai 2027 `ja`; die zehn Jahre reichen über das Frühjahr 2020, darum ist der 7. Mai `offen` und erst der 15. Juni `nein`, obwohl die Sechsmonatsfrist noch ruht. -/
theorem fristen_beispiele :
    verschuldensklageRechtzeitig (argKalender .offen) ⟨2027, 1, 12⟩ 0 none ⟨2027, 1, 1⟩ ⟨2027, 7, 12⟩ false = .ja ∧
    verschuldensklageRechtzeitig (argKalender .offen) ⟨2027, 1, 12⟩ 0 none ⟨2027, 1, 1⟩ ⟨2027, 7, 13⟩ false = .nein ∧
    verschuldensklageRechtzeitig (argKalender .offen) ⟨2027, 1, 10⟩ 0 none ⟨2027, 1, 1⟩ ⟨2027, 7, 12⟩ false = .ja ∧
    verschuldensklageRechtzeitig (argKalender .offen) ⟨2027, 1, 10⟩ 0 none ⟨2027, 1, 1⟩ ⟨2027, 7, 13⟩ false = .nein ∧
    verschuldensklageRechtzeitig (argKalender .offen) ⟨2027, 1, 10⟩ 0 none ⟨2027, 1, 1⟩ ⟨2027, 7, 13⟩ true = .offen ∧
    verschuldensklageRechtzeitig (argKalender .offen) ⟨2027, 1, 10⟩ 400 (some ⟨2028, 2, 1⟩) ⟨2027, 1, 1⟩ ⟨2028, 8, 1⟩ false = .ja ∧
    verschuldensklageRechtzeitig (argKalender .offen) ⟨2027, 1, 10⟩ 400 (some ⟨2028, 2, 1⟩) ⟨2027, 1, 1⟩ ⟨2028, 8, 2⟩ false = .nein ∧
    verschuldensklageRechtzeitig (argKalender .offen) ⟨2027, 1, 10⟩ 400 none ⟨2017, 5, 5⟩ ⟨2027, 5, 5⟩ false = .ja ∧
    verschuldensklageRechtzeitig (argKalender .offen) ⟨2027, 1, 10⟩ 400 none ⟨2017, 5, 5⟩ ⟨2027, 5, 7⟩ false = .offen ∧
    verschuldensklageRechtzeitig (argKalender .offen) ⟨2027, 1, 10⟩ 400 none ⟨2017, 5, 5⟩ ⟨2027, 6, 15⟩ false = .nein := by
  decide +kernel

/-! ## Schuldausspruch (§ 17) -/

/-- Der Schuldausspruch im Urteil nach § 17 EPG. -/
inductive Schuldausspruch where
  /-- Nur die beklagte Partei ist schuldig (Abs 1). -/
  | beklagteSchuldig
  /-- Beide Teile sind schuldig (Abs 2 Satz 1, Abs 3). -/
  | beideSchuldig
  /-- Beide schuldig, die Schuld der beklagten Partei überwiegt (Abs 2 Satz 2). -/
  | beklagteUeberwiegt
  /-- Beide schuldig, die Schuld der klagenden Partei überwiegt (Abs 2 Satz 2). -/
  | klagendeUeberwiegt
  deriving DecidableEq, Repr

/-- Gewicht der Schuld der beiden Teile (Wertung). -/
inductive Gewicht where
  /-- Kein erheblicher Unterschied. -/
  | gleich
  /-- Das Verschulden der beklagten Partei ist erheblich schwerer. -/
  | beklagteSchwerer
  /-- Das Verschulden der klagenden Partei ist erheblich schwerer. -/
  | klagendeSchwerer
  deriving DecidableEq, Repr

/-- § 17 Abs 3 EPG: Wird die Mitschuld der klagenden Partei ausgesprochen? Voraussetzung ist deren
    Verfehlung, derentwegen die beklagte Partei hätte klagen können (`klagendeVerfehlung`), und entweder eine
    Widerklage (Abs 2) oder ein Antrag der beklagten Partei (Abs 3); hatte sie das Recht bei Klageerhebung
    schon verloren (`rechtBeiKlageVerloren`), nur wenn es der Billigkeit entspricht (`billig`). -/
def mitschuld (klagendeVerfehlung widerklage antrag rechtBeiKlageVerloren billig : Bool) : Bool :=
  klagendeVerfehlung && (widerklage || (antrag && (!rechtBeiKlageVerloren || billig)))

/-- § 17 Abs 1 bis 3 EPG: Der Schuldausspruch bei Auflösung wegen Verschuldens der beklagten Partei. -/
def schuldausspruch (mitschuldAusgesprochen : Bool) (g : Gewicht) : Schuldausspruch :=
  if !mitschuldAusgesprochen then .beklagteSchuldig
  else match g with
    | .gleich => .beideSchuldig
    | .beklagteSchwerer => .beklagteUeberwiegt
    | .klagendeSchwerer => .klagendeUeberwiegt

/-- Befund: Ohne Verfehlung der klagenden Partei wird nie ihre Mitschuld ausgesprochen, auch nicht auf
    Antrag oder Widerklage (ausgewiesen: entfaltet `mitschuld`). -/
theorem ohne_verfehlung_keine_mitschuld (w a r b : Bool) : mitschuld false w a r b = false := by
  simp [mitschuld]

/-- Befund (§ 17 Abs 3 Satz 2): Hat die beklagte Partei ihr Klagerecht bei der Klageerhebung schon verloren,
    wird die Mitschuld auf bloßen Antrag nur ausgesprochen, wenn es der Billigkeit entspricht. -/
theorem verlorenes_recht_nur_bei_billigkeit :
    mitschuld true false true true false = false ∧ mitschuld true false true true true = true ∧
    mitschuld true false true false false = true := by
  decide

/-- Beispiele: jeder Ausgang kommt vor. -/
example :
    schuldausspruch (mitschuld false false false false false) .gleich = .beklagteSchuldig ∧
    schuldausspruch (mitschuld true true false false false) .gleich = .beideSchuldig ∧
    schuldausspruch (mitschuld true true false false false) .beklagteSchwerer = .beklagteUeberwiegt ∧
    schuldausspruch (mitschuld true false true false false) .klagendeSchwerer = .klagendeUeberwiegt := by
  decide

end AustrianLawLean.EPG.Aufloesung
