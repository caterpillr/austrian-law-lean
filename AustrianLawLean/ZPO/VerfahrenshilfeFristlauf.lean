import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.ZPO.Bevollmaechtigte34
import AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020

/-!
# Verfahrenshilfe und Fristlauf (§ 73 ZPO)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 73 (`NOR40030166`).

Zitate:
* **§ 73 ZPO:**
  * § 73 Abs 1: „Weder der Antrag auf Bewilligung der Verfahrenshilfe noch ein anderer nach diesem Titel zulässiger Antrag berechtigt die Parteien, die Einlassung in den Rechtsstreit oder die Fortsetzung der Verhandlung zu verweigern oder die Erstreckung von Fristen oder die Verlegung von Tagsatzungen zu begehren.“
  * § 73 Abs 2 Satz 1: „Hat die beklagte Partei vor Ablauf der Frist, innerhalb deren sie die Klage zu beantworten, den Einspruch gegen einen Zahlungsbefehl, die Einwendungen im Mandatsverfahren und im Bestandverfahren oder den Widerspruch gegen ein Versäumungsurteil einzubringen hätte, die Bewilligung der Verfahrenshilfe einschließlich der Beigebung eines Rechtsanwalts beantragt, so beginnt die Frist zur Einbringung der Klagebeantwortung, des Einspruchs gegen einen Zahlungsbefehl, der Einwendungen im Mandatsverfahren und im Bestandverfahren oder des Widerspruchs gegen ein Versäumungsurteil frühestens mit der Zustellung des Bescheides, mit dem der Rechtsanwalt bestellt wird, beziehungsweise mit dem Eintritt der Rechtskraft des Beschlusses, mit dem die Beigebung eines Rechtsanwalts versagt wird.“
  * § 73 Abs 2 Satz 2: „Der Bescheid über die Bestellung des Rechtsanwalts ist durch das Gericht zuzustellen.“
  * § 73 Abs 3: „Wird nach dem Eintritt der Rechtskraft des Beschlusses, mit dem die Beigebung eines Rechtsanwalts versagt wird, von derselben Partei neuerlich ein Antrag gestellt, ihr einen Rechtsanwalt kostenlos beizugeben, so bleibt hievon der weitere Ablauf der schon einmal nach dem Abs. 2 unterbrochenen Frist unberührt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 73 (46 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 73, OGH **RS0123515** (`ECLI:AT:OGH0002:2008:RS0123515`, 1Ob82/08b; 1Ob97/08h; 3Ob93/08k; 1Ob211/09z; 3Ob9/12p; 4Ob44/12t; 1Ob223/12v; 1Ob179/15b; 1Ob9/16d; 3Ob98/16g; 6Ob158/16b; 3Ob225/16h; 3Ob252/16d; 6Ob153/17v; 9Ob46/20k; 8Ob129/21k; 7Ob133/26y; 2026-09-17): »Eine Fristunterbrechung gemäß § 73 Abs 2 beziehungsweise § 464 Abs 3 ZPO tritt bei einem unzulässigen - anders als bei einem unberechtigten - Verfahrenshilfeantrag nicht ein. Dass die Frist wegen der Unzulässigkeit des Verfahrenshilfeantrags nicht unterbrochen wurde, ist im Rechtsmittelverfahren ohne Rücksicht darauf aufzugreifen, dass der Antrag (zu Unrecht) als zulässig behandelt wurde.« Ein unzulässiger Antrag unterbricht nicht (anders als ein unberechtigter); modelliert in `unterbrechungNachRechtsprechung` (Eingabe `zulaessig`, Wertung), siehe Spannungen.
* § 73, OGH **RS0122115** (`ECLI:AT:OGH0002:2007:RS0122115`, 2Ob41/07d (2Ob42/07a); 1Ob82/08b; 5Ob256/08w; 1Ob140/10k; 1Ob199/11p; 3Ob9/12p; 1Ob102/15d; 5Ob95/26w; 7Ob133/26y; 2026-09-17): »Wird nach einem erfolglosen Antrag auf Beigebung eines Rechtsanwaltes sofort wieder ein neuer (verbesserungsbedürftiger) Antrag gestellt, ohne den Eintritt geänderter Verhältnisse auch nur andeutungsweise darzutun, ist diesem die Unterbrechungswirkung abzusprechen, weil die Partei ansonsten in missbräuchlicher Art und Weise die theoretisch unbegrenzte Erstreckung einer Frist bewirken könnte.« Missbräuchlicher Folgeantrag ohne geänderte Verhältnisse: nicht eigens modelliert; `unterbrechungNachRechtsprechung` verneint die Unterbrechung für jeden weiteren Antrag derselben Frist (RS0130674), das umfasst diesen Fall.
* § 73, OGH **RS0111923** (`ECLI:AT:OGH0002:1999:RS0111923`, 6Ob311/98y; 5Ob105/99y; 9Ob153/00s; 1Ob235/01t; 5Ob10/04p; 8Ob91/03w; 2Ob49/05b; 3Ob137/06b; 7Ob126/07s; 4Ob2/09m; 7Ob56/09z; 5Ob206/11x; 1Ob22/19w; 3Ob4/20i; 3Ob73/25v; 7Ob138/25g; 5Ob212/24y; 3Ob195/25k; 2025-12-17): »Ein während der Rekursfrist in einem außerstreitigen Verfahren eingebrachter Verfahrenshilfeantrag auf Beigebung eines Rechtsanwalts unterbricht die Rekursfrist. Dies gilt auch dann, wenn ein schon zuvor im Verfahren erster Instanz gestellter Antrag erst nach der Sachentscheidung erster Instanz rechtskräftig abgewiesen wird. Die Rekursfrist gegen die Sachentscheidung beginnt erst mit der Abweisung auch des zweiten Verfahrenshilfeantrages zu laufen (kein Widerspruch in RZ 1987/9).« Rekursfrist im Außerstreitverfahren; das Modell rechnet keine Rechtsmittelfristen des Außerstreitverfahrens (nicht modelliert).
* § 73, OGH **RS0130674** (`ECLI:AT:OGH0002:2016:RS0130674`, 1Ob9/16d; 6Ob241/24w; 2025-01-17): »Nur der erste binnen einer Notfrist nach § 73 Abs 2 ZPO oder § 464 Abs 3 ZPO gestellte Verfahrenshilfeantrag unterbricht (einmalig) diese ursprüngliche Frist. Einer weiteren Fristunterbrechung derselben Frist durch einen neuerlichen Verfahrenshilfeantrag steht § 73 Abs 3 ZPO auch dann entgegen, wenn darin die Veränderung von für die Verfahrenshilfe bedeutsamen Umständen behauptet werden.« Modelliert: nur der erste Antrag unterbricht (Eingabe `frueherAntragDerselbenFrist`, `unterbrechungNachRechtsprechung`); der Rechtssatz stützt sich auf § 73 Abs 3.
* § 73, OGH **RS0134529** (`ECLI:AT:OGH0002:2023:RS0134529`, 3Ob169/23h; 2023-10-05): »Es erscheint jedenfalls dann, wenn eine Partei den von ihr gestellten Verfahrenshilfeantrag ausdrücklich mit Wirkung ex nunc zurückzieht und gleichzeitig jene Prozesshandlung setzt, deren Frist durch den Verfahrenshilfeantrag unterbrochen worden war, sachgerecht, dass die ursprünglich unterbrochene Notfrist (erst) mit Rücknahme des Antrags – weil ab diesem Zeitpunkt kein Grund mehr für eine Unterbrechung der Frist bestehen kann – neu zu laufen beginnt.« Rücknahme „ex nunc“ mit gleichzeitiger Prozesshandlung: nicht modelliert (Fristbeginn mit der Rücknahme).
* § 73, OGH **RS0036250** (`ECLI:AT:OGH0002:1990:RS0036250`, 7Ob515/90; 5Ob249/02g; 10Ob59/08m; 1Ob9/21m; 2021-01-28): »§ 73 Abs 2 ZPO zählt jene Fälle, in denen eine Frist durch den Antrag auf Bewilligung der Verfahrenshilfe einschließlich der Beigebung eines Rechtsanwaltes unterbrochen wird, keineswegs erschöpfend auf.« Die Aufzählung des Abs 2 ist nicht erschöpfend; das Modell zieht aus der Aufzählung keinen Umkehrschluss (`Frist.andere` ist `nichtGeregelt`).
* § 73, OGH **RS0124261** (`ECLI:AT:OGH0002:2008:RS0124261`, 10Ob59/08m; 2008-09-23): »Eine sinngemäße Anwendung des § 73 Abs 2 ZPO ist für alle denkbaren Wiedereinsetzungsfälle geboten.« Sinngemäße Anwendung bei Wiedereinsetzung: nicht modelliert.
* § 73, OGH **RS0123690** (`ECLI:AT:OGH0002:2008:RS0123690`, 1Ob97/08h; 2008-06-10): »Auch bei einer allenfalls missverständlichen Formulierung im Bestellungsbeschluss gilt die Bestellung eines Verfahrenshilfeanwalts grundsätzlich für das gesamte weitere Verfahren. Ein weiterer Verfahrenshilfeantrag führt zu keiner Fristunterbrechung, selbst wenn das Erstgericht die Verfahrenshilfe neuerlich bewilligt und ein anderer Verfahrenshelfer bestellt wird.« Modelliert in `weitererAntragNachBestellung` (Rechtsprechung); der Wortlaut des Abs 3 nennt nur den Antrag nach rechtskräftiger Versagung, siehe Spannungen.
* § 73, OLG **RW0000380** (`ECLI:AT:OLG0009:2007:RW0000380`, 16R70/07t; 2007-05-03): »Im Fall einer Umbestellung des Verfahrenshelfers wirkt die Zustellung des Umbestellungsbescheides durch die Rechtsanwaltskammer an den neu bestellten Verfahrenshelfer fristauslösend, eine Zustellung durch das Gericht ist nicht erforderlich. Ebensowenig ist eine neuerliche Zustellung der fristauslösenden Gerichtsentscheidung an den neu bestellten Verfahrenshelfer vorzunehmen.« Umbestellung des Verfahrenshelfers: nicht modelliert (Wortlautfrage).
* § 73, OLG **RW0000353** (`ECLI:AT:OLG0009:2006:RW0000353`, 8Rs96/06f; 2006-08-23): »Die Bestimmung des § 73 Abs 2 ZPO ist sinngemäß auch auf die Klagefrist des § 67 Abs 2 ASGG anzuwenden.« Klagefrist des § 67 Abs 2 ASGG: nicht modelliert.

## Spannungen

### Ein unzulässiger Verfahrenshilfeantrag unterbricht die Frist nicht
**Art:** Einschränkung

**Wortlaut:** § 73 Abs 2 Satz 1 ZPO: Hat die beklagte Partei vor Ablauf der Frist „die Bewilligung der Verfahrenshilfe einschließlich der Beigebung eines Rechtsanwalts beantragt, so beginnt die Frist […] frühestens mit der Zustellung des Bescheides, mit dem der Rechtsanwalt bestellt wird, beziehungsweise mit dem Eintritt der Rechtskraft des Beschlusses, mit dem die Beigebung eines Rechtsanwalts versagt wird.“ (`NOR40030166`)

**Rechtsprechung:** OGH RS0123515: »Eine Fristunterbrechung gemäß § 73 Abs 2 beziehungsweise § 464 Abs 3 ZPO tritt bei einem unzulässigen - anders als bei einem unberechtigten - Verfahrenshilfeantrag nicht ein.«

**Modell:** `fristbeginnWortlaut` unterscheidet nicht zwischen zulässigen und unzulässigen Anträgen; `unterbrechungNachRechtsprechung` verneint die Unterbrechung bei einem unzulässigen Antrag. Der Unterschied ist bewiesen (`unzulaessig_wortlaut_und_rechtsprechung`).

### Auch ein weiterer Antrag nach der Bestellung unterbricht nicht
**Art:** Ergänzung

**Wortlaut:** § 73 Abs 3 ZPO: „Wird nach dem Eintritt der Rechtskraft des Beschlusses, mit dem die Beigebung eines Rechtsanwalts versagt wird, von derselben Partei neuerlich ein Antrag gestellt, ihr einen Rechtsanwalt kostenlos beizugeben, so bleibt hievon der weitere Ablauf der schon einmal nach dem Abs. 2 unterbrochenen Frist unberührt.“ (`NOR40030166`)

**Rechtsprechung:** OGH RS0123690: »Auch bei einer allenfalls missverständlichen Formulierung im Bestellungsbeschluss gilt die Bestellung eines Verfahrenshilfeanwalts grundsätzlich für das gesamte weitere Verfahren. Ein weiterer Verfahrenshilfeantrag führt zu keiner Fristunterbrechung, selbst wenn das Erstgericht die Verfahrenshilfe neuerlich bewilligt und ein anderer Verfahrenshelfer bestellt wird.«

**Modell:** `neuerlicherAntrag` (Wortlaut) kennt nur den Antrag nach rechtskräftiger Versagung; ein Antrag nach der Bestellung ist dort `nichtGeregelt`. `weitererAntragNachBestellung` folgt der Rechtsprechung (`nach_bestellung_wortlaut_und_rechtsprechung`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 73 Abs 2 Satz 1 sagt „beginnt frühestens mit“. Das Modell lässt die Frist mit dem Ereignis beginnen (Neubeginn); ein späterer Beginn ist nicht ausgeschlossen, der Wortlaut nennt aber keinen. Abs 3 und die Rechtssätze sprechen von „Unterbrechung“; eine Lesart, nach der nur der Rest der Frist läuft, hat im Wortlaut keinen Beleg und ist nicht modelliert.
* § 73 Abs 2 Satz 2 spricht vom Bescheid über die „Bestellung“; für die Umbestellung des Verfahrenshelfers siehe RW0000380 (nicht modelliert). Eine Zustellung durch eine andere Stelle als das Gericht lässt der Wortlaut offen (`zustellungDesBescheids`: `nichtGeregelt`).
* § 73 Abs 1 nennt vier Begehren; für andere Begehren sagt er nichts (`berechtigtDerAntrag`: `nichtGeregelt`, kein Umkehrschluss).

## Befunde

* **Der Antrag berechtigt zu nichts (`berechtigt_beispiele`):** Weder Einlassung noch Fortsetzung der Verhandlung darf verweigert, noch dürfen Fristerstreckung oder Verlegung begehrt werden; für ein anderes Begehren oder einen Antrag außerhalb des Titels sagt § 73 Abs 1 nichts.
* **Fristbeginn (`fristbeginn_beispiele`, `fristbeginn_nie_vor_ereignis`):** Bei Antrag vor Ablauf der Frist beginnt sie frühestens mit der Zustellung des Bestellungsbescheids oder der Rechtskraft des Versagungsbeschlusses; solange nichts entschieden ist, steht der Beginn nicht fest. Das Fristende folgt § 126 Abs 2 (`Bevollmaechtigte34.tagesfristEnde`, `frist_ende_montag`, `frist_ende_sonntag`, `rechtzeitig_grenzen`).
* **Nur der erste Antrag unterbricht (`neuerlich_beispiele`, `frueherer_antrag_nicht_offen`):** Hat ein früherer Antrag die Frist unterbrochen, ist die Unterbrechung ausgeschlossen, auch wenn die Zulässigkeit offen ist (feststehend schlägt offen). Ob ein früherer Antrag, der nicht unterbrochen hat (etwa weil er unzulässig war), den Anspruch auf Unterbrechung verbraucht, ist offen: Die Lesart „erster gestellter Antrag“ und die Lesart „erster wirksamer Antrag“ gehen auseinander; das Modell gibt dann `Ausgang.offen`, außer die Unterbrechung ist ohnehin ausgeschlossen.
* **Monotonie:** `unterbrechungNachRechtsprechung_monoton`, `unterbrechungNachRechtsprechung_monoton_frueher` (Schnittstelle `Grundlagen.WertungSchnittstelle`).

**Annahmen:**
* Die Länge der Frist (Klagebeantwortung, Einspruch, Einwendungen, Widerspruch) ist Eingabe in Tagen; sie steht in anderen Vorschriften. Die Frist läuft ab dem Ereignis, der Ereignistag zählt nicht mit (wie `Auktorbenennung.erklaerungsfristEnde`).
* Das Ende der Frist rechnet `Bevollmaechtigte34.tagesfristEnde` (Paket 2, § 126 Abs 2 ZPO; `Regel.zpo126`, der Karfreitag-Parameter ist dort ohne Einfluss). Der Beginn nach § 85 Abs 2 Satz 3 („beginnt … mit“) steht als `Fristbeginn.mit` neben dem „frühestens“ des § 73 Abs 2 (`Fristbeginn.alsBeginnMit`).

## Mutationstest

`tools/mutiere.py`: 35 Mutanten, 26 gültig, 25 getötet, 1 überlebt, 9 ungültig. Sätze ohne brechenden Mutanten (3 von 15): `frist_ende_montag` und `frist_ende_sonntag` prüfen den Baustein `Bevollmaechtigte34.tagesfristEnde` aus Paket 2, den kein Mutant dieses Moduls verändert; `unterbrechungNachRechtsprechung_monoton_frueher` ist von Hand gebrochen (siehe unten). Definitionen ohne Killer: keine. Der Überlebende vertauscht in `rechtzeitig` die Argumente von `Bevollmaechtigte34.tagesfristEnde` (gleichwertig: die Argumente von `Bevollmaechtigte34.tagesfristEnde` gehen nur als Summe `ereignis + tage` ein (Addition kommutativ)). Von Hand mutiert und gebrochen: `fristbeginnWortlaut` (`t + 1` im Zweig `bestellt`) bricht `fristbeginn_beispiele` und `fristbeginn_nie_vor_ereignis`; `fristbeginnNachEntscheidung` (Antrag nicht geprüft) bricht `fristbeginn_beispiele`; `Fristbeginn.alsBeginnMit` (keine Umwandlung in `mit`) bricht `beginn_mit_beispiele`; `unterbrechungNachRechtsprechung` (Zweig „früherer Antrag unbekannt“ auf `besteht`) bricht `unterbrechung_beispiele`, `unterbrechungNachRechtsprechung_monoton` und `unterbrechungNachRechtsprechung_monoton_frueher`, und (früherer Antrag `ja` auf `offen`) bricht `frueherer_antrag_nicht_offen` und `unterbrechungNachRechtsprechung_monoton_frueher`.

## Nicht modelliert

* Die Folgen für Rechtsmittelfristen (RS0111923), die sinngemäße Anwendung bei Wiedereinsetzung (RS0124261) und auf andere Fristen (RS0036250, RW0000353), der Fristbeginn nach Rücknahme des Antrags (RS0134529) und die Umbestellung (RW0000380).
* Die Bewilligung der Verfahrenshilfe und die Beigabe des Rechtsanwalts selbst (siehe `Verfahrenshilfe`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 73 ZPO, OGH RS0123515, RS0123690 | `fristbeginn_nie_vor_ereignis`, `frist_ende_sonntag`, `unzulaessig_wortlaut_und_rechtsprechung`, `nach_bestellung_wortlaut_und_rechtsprechung`

namespace AustrianLawLean.ZPO.VerfahrenshilfeFristlauf

open AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020 (letzterTag)

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Der Antrag berechtigt nicht (§ 73 Abs 1) -/

/-- Was eine Partei im Anschluss an einen Verfahrenshilfeantrag begehren könnte. -/
inductive Begehren where
  /-- Die Einlassung in den Rechtsstreit verweigern. -/
  | einlassungVerweigern
  /-- Die Fortsetzung der Verhandlung verweigern. -/
  | verhandlungVerweigern
  /-- Die Erstreckung von Fristen begehren. -/
  | fristErstreckung
  /-- Die Verlegung von Tagsatzungen begehren. -/
  | tagsatzungVerlegung
  /-- Ein anderes Begehren, das § 73 Abs 1 nicht nennt. -/
  | anderes
  deriving DecidableEq, Repr

/-- Berechtigt der Antrag auf Verfahrenshilfe oder ein anderer nach diesem Titel zulässiger Antrag die Partei zu dem Begehren? Nein
    (`ausgeschlossen`) für die vier genannten Begehren; für ein anderes Begehren oder einen Antrag, der nicht nach diesem Titel zulässig ist,
    sagt § 73 Abs 1 nichts (`nichtGeregelt`).
    @key p73/abs1 -/
def berechtigtDerAntrag (nachDiesemTitelZulaessig : Bool) (b : Begehren) : Ausgang :=
  if !nachDiesemTitelZulaessig then .nichtGeregelt
  else match b with
    | .anderes => .nichtGeregelt
    | _ => .ausgeschlossen

theorem berechtigt_beispiele :
    berechtigtDerAntrag true .einlassungVerweigern = .ausgeschlossen ∧ berechtigtDerAntrag true .verhandlungVerweigern = .ausgeschlossen ∧
    berechtigtDerAntrag true .fristErstreckung = .ausgeschlossen ∧ berechtigtDerAntrag true .tagsatzungVerlegung = .ausgeschlossen ∧
    berechtigtDerAntrag true .anderes = .nichtGeregelt ∧ berechtigtDerAntrag false .fristErstreckung = .nichtGeregelt := by decide

/-! ## Fristbeginn bei Antrag auf Beigebung eines Rechtsanwalts (§ 73 Abs 2) -/

/-- Die Fristen, die § 73 Abs 2 Satz 1 nennt, und alle anderen. -/
inductive Frist where
  /-- Frist zur Klagebeantwortung. -/
  | klagebeantwortung
  /-- Frist zum Einspruch gegen einen Zahlungsbefehl. -/
  | einspruchZahlungsbefehl
  /-- Frist für die Einwendungen im Mandatsverfahren und im Bestandverfahren. -/
  | einwendungenMandatBestand
  /-- Frist zum Widerspruch gegen ein Versäumungsurteil. -/
  | widerspruchVersaeumungsurteil
  /-- Jede andere Frist (die Aufzählung ist nicht erschöpfend: OGH RS0036250). -/
  | andere
  deriving DecidableEq, Repr

/-- Was über den Antrag auf Beigebung eines Rechtsanwalts entschieden ist. -/
inductive Entscheidung where
  /-- Noch nicht entschieden. -/
  | ausstehend
  /-- Der Rechtsanwalt wurde bestellt; der Bescheid wurde am Tag zugestellt. -/
  | bestellt (bescheidZugestellt : Tag)
  /-- Die Beigebung wurde versagt; der Beschluss ist am Tag rechtskräftig geworden. -/
  | versagt (rechtskraft : Tag)
  deriving DecidableEq, Repr

/-- Der Beginn der Frist. -/
inductive Fristbeginn where
  /-- Die Frist beginnt frühestens an diesem Tag (mit dem Ereignis; Neubeginn; so § 73 Abs 2 Satz 1: „beginnt … frühestens“). -/
  | fruehestensAn (tag : Tag)
  /-- Die Frist beginnt mit diesem Tag (so § 85 Abs 2 Satz 3: „beginnt diese Frist mit“). -/
  | mit (tag : Tag)
  /-- Der Beginn hängt von der noch ausstehenden Entscheidung ab. -/
  | nochNichtBestimmt
  /-- § 73 Abs 2 regelt den Fall nicht (kein Umkehrschluss). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Der Beginn nach der Entscheidung über die Beigebung, unabhängig von der Art der Frist: ohne Antrag vor Fristablauf nicht geregelt, sonst frühestens
    mit der Zustellung des Bestellungsbescheides beziehungsweise der Rechtskraft des Versagungsbeschlusses; solange nichts entschieden ist, steht er nicht fest. -/
def fristbeginnNachEntscheidung (antragVorFristablauf : Bool) (e : Entscheidung) : Fristbeginn :=
  if !antragVorFristablauf then .nichtGeregelt
  else match e with
    | .ausstehend => .nochNichtBestimmt
    | .bestellt t => .fruehestensAn t
    | .versagt t => .fruehestensAn t

/-- Wann beginnt die Frist nach dem Wortlaut von § 73 Abs 2 Satz 1? Nur wenn die Partei den Antrag vor Ablauf der Frist gestellt hat und es
    sich um eine der genannten Fristen handelt: frühestens mit der Zustellung des Bestellungsbescheides beziehungsweise der Rechtskraft des
    Versagungsbeschlusses; solange nichts entschieden ist, steht der Beginn nicht fest. Eine andere Frist oder ein Antrag nach Ablauf der Frist
    ist nicht geregelt.
    @key p73/abs2/satz1 -/
def fristbeginnWortlaut (f : Frist) (antragVorFristablauf : Bool) (e : Entscheidung) : Fristbeginn :=
  if f = .andere then .nichtGeregelt else fristbeginnNachEntscheidung antragVorFristablauf e

/-- Wer stellt den Bestellungsbescheid zu? Das Gericht (§ 73 Abs 2 Satz 2); für eine andere Stelle sagt der Satz nichts (`nichtGeregelt`, kein
    Umkehrschluss).
    @key p73/abs2/satz2 -/
def zustellungDesBescheids (durchGericht : Bool) : Ausgang :=
  if durchGericht then .besteht else .nichtGeregelt

/-- Ist eine Handlung am Tag `eingang` noch rechtzeitig, wenn die Frist am Tag `ereignis` begann und `tage` Tage dauert? Das Ende rechnet der Baustein
    `Bevollmaechtigte34.tagesfristEnde` (Ereignis plus `tage` Tage, der Ereignistag zählt nicht mit; bei Ende an einem Samstag, Sonntag, Feiertag oder
    Karfreitag der nächste andere Tag, `Regel.zpo126`). Diese Prüfung verwenden auch die anderen Module dieses Pakets.
    War die Frist im Frühjahr 2020 unterbrochen, läuft sie ab 1. Mai 2020 neu (§ 1 Abs 1 1. COVID-19-JuBG; eine abweichende Anordnung des Gerichts nach Abs 2 ist nicht modelliert).
    * @key 20011087/p1/abs1
    @key p73/abs2/satz1 (Fristende) -/
def rechtzeitig (k : Fristkalender) (ereignis : Tag) (tage : Nat) (eingang : Tag) : Bool :=
  decide (eingang ≤ letzterTag (fun a => AustrianLawLean.ZPO.Bevollmaechtigte34.tagesfristEnde k a tage) ereignis)

/-- Die Frist beginnt nach § 85 Abs 2 Satz 3 mit dem Ereignis (nicht „frühestens“): aus `fruehestensAn` wird `mit`; die übrigen Ausgänge bleiben. -/
def Fristbeginn.alsBeginnMit : Fristbeginn → Fristbeginn
  | .fruehestensAn t => .mit t
  | b => b

theorem fristbeginn_beispiele :
    fristbeginnWortlaut .klagebeantwortung true (.bestellt (tagNr 2026 12 7)) = .fruehestensAn (tagNr 2026 12 7) ∧
    fristbeginnWortlaut .einspruchZahlungsbefehl true (.versagt (tagNr 2026 12 9)) = .fruehestensAn (tagNr 2026 12 9) ∧
    fristbeginnWortlaut .widerspruchVersaeumungsurteil true .ausstehend = .nochNichtBestimmt ∧
    fristbeginnWortlaut .einwendungenMandatBestand true .ausstehend = .nochNichtBestimmt ∧
    fristbeginnWortlaut .andere true (.bestellt (tagNr 2026 12 7)) = .nichtGeregelt ∧
    fristbeginnWortlaut .klagebeantwortung false (.bestellt (tagNr 2026 12 7)) = .nichtGeregelt := by decide

/-- Der Beginn liegt nie vor dem Ereignis (`frühestens`). -/
theorem fristbeginn_nie_vor_ereignis (f : Frist) (v : Bool) (e : Entscheidung) (t : Tag)
    (h : fristbeginnWortlaut f v e = .fruehestensAn t) :
    e = .bestellt t ∨ e = .versagt t := by
  unfold fristbeginnWortlaut at h
  split at h
  · cases h
  · unfold fristbeginnNachEntscheidung at h
    split at h
    · cases h
    · cases e <;> simp_all

theorem zustellung_bescheid_beispiele :
    zustellungDesBescheids true = .besteht ∧ zustellungDesBescheids false = .nichtGeregelt := by decide

/-- Beispiel: Bescheid am Montag, 7. 12. 2026 zugestellt, Frist 28 Tage: Ende Montag, 4. 1. 2027. -/
theorem frist_ende_montag :
    AustrianLawLean.ZPO.Bevollmaechtigte34.tagesfristEnde (argKalender .offen) (tagNr 2026 12 7) 28 = tagNr 2027 1 4 := by
  decide +kernel

/-- Beispiel: Rechtskraft am Sonntag, 6. 12. 2026: 28 Tage später ist Sonntag, 3. 1. 2027; das Ende rückt auf Montag, 4. 1. 2027. -/
theorem frist_ende_sonntag :
    AustrianLawLean.ZPO.Bevollmaechtigte34.tagesfristEnde (argKalender .offen) (tagNr 2026 12 6) 28 = tagNr 2027 1 4 := by
  decide +kernel

/-- Grenzfälle der Rechtzeitigkeit: am Fristende noch, einen Tag danach nicht mehr. -/
theorem rechtzeitig_grenzen :
    rechtzeitig (argKalender .offen) (tagNr 2026 12 7) 28 (tagNr 2027 1 4) = true ∧
    rechtzeitig (argKalender .offen) (tagNr 2026 12 7) 28 (tagNr 2027 1 5) = false := by
  decide +kernel

/-! ## Neuerlicher Antrag (§ 73 Abs 3) und die Rechtsprechung -/

/-- Berührt ein neuerlicher Antrag derselben Partei auf kostenlose Beigabe eines Rechtsanwalts nach Rechtskraft der Versagung den weiteren
    Ablauf der Frist? Nein (`ausgeschlossen`); fehlt eine der beiden Voraussetzungen (Rechtskraft der Versagung, derselbe Antragsteller), sagt
    Abs 3 nichts.
    @key p73/abs3 -/
def neuerlicherAntrag (nachRechtskraftVersagung derselbeAntragsteller : Bool) : Ausgang :=
  if nachRechtskraftVersagung && derselbeAntragsteller then .ausgeschlossen else .nichtGeregelt

/-- Ein weiterer Antrag nach der Bestellung des Verfahrenshelfers: Der Wortlaut des Abs 3 nennt ihn nicht (`nichtGeregelt`), die
    Rechtsprechung verneint die Unterbrechung (OGH RS0123690).
    @key p73/abs3 (Rechtsprechung) -/
def weitererAntragNachBestellung (nachBestellung : Bool) : Ausgang :=
  if nachBestellung then .ausgeschlossen else .nichtGeregelt

/-- Unterbricht ein Antrag die Frist nach der Rechtsprechung? Nur für die genannten Fristen und einen Antrag vor Ablauf der Frist; nur der
    erste Antrag derselben Frist (OGH RS0130674, § 73 Abs 3), ein unzulässiger unterbricht nicht (OGH RS0123515). Ob der Antrag zulässig
    ist, ist eine Wertung (Eingabe). Gab es einen früheren Antrag derselben Frist, der unterbrochen hat, ist die Unterbrechung ausgeschlossen. Hat
    der frühere Antrag nicht unterbrochen (etwa weil er unzulässig war) oder ist das offen, sagt keiner der Rechtssätze, ob „der erste“ der
    zuerst gestellte oder der erste wirksame Antrag ist: Nach der ersten Lesart ist die Unterbrechung ausgeschlossen, nach der zweiten gilt die
    Zulässigkeit des späteren Antrags; stimmen beide überein (ausgeschlossen), steht es fest, sonst `offen`.
    @key p73/abs2/satz1 (Rechtsprechung) -/
def unterbrechungNachRechtsprechung (f : Frist) (antragVorFristablauf frueherAntragGestellt : Bool)
    (frueherAntragHatUnterbrochen zulaessig : Wertung) : Ausgang :=
  if f = .andere || !antragVorFristablauf then .nichtGeregelt
  else
    let ohneFrueheren : Ausgang := match zulaessig with
      | .ja => .besteht
      | .nein => .ausgeschlossen
      | .offen => .offen
    if !frueherAntragGestellt then ohneFrueheren
    else match frueherAntragHatUnterbrochen with
      | .ja => .ausgeschlossen
      | _ => if ohneFrueheren = .ausgeschlossen then .ausgeschlossen else .offen

theorem neuerlich_beispiele :
    neuerlicherAntrag true true = .ausgeschlossen ∧ neuerlicherAntrag false true = .nichtGeregelt ∧
    neuerlicherAntrag true false = .nichtGeregelt ∧ neuerlicherAntrag false false = .nichtGeregelt := by decide

theorem unterbrechung_beispiele :
    unterbrechungNachRechtsprechung .klagebeantwortung true false .nein .ja = .besteht ∧
    unterbrechungNachRechtsprechung .klagebeantwortung true false .nein .nein = .ausgeschlossen ∧
    unterbrechungNachRechtsprechung .klagebeantwortung true false .nein .offen = .offen ∧
    unterbrechungNachRechtsprechung .klagebeantwortung true true .ja .ja = .ausgeschlossen ∧
    unterbrechungNachRechtsprechung .klagebeantwortung true true .nein .ja = .offen ∧
    unterbrechungNachRechtsprechung .klagebeantwortung true true .nein .nein = .ausgeschlossen ∧
    unterbrechungNachRechtsprechung .klagebeantwortung true true .offen .ja = .offen ∧
    unterbrechungNachRechtsprechung .andere true false .nein .ja = .nichtGeregelt ∧
    unterbrechungNachRechtsprechung .klagebeantwortung false false .nein .ja = .nichtGeregelt := by decide

/-- Feststehend schlägt offen: Gab es schon einen Antrag derselben Frist, der unterbrochen hat, ist die Unterbrechung ausgeschlossen, auch wenn die
    Zulässigkeit offen ist. -/
theorem frueherer_antrag_nicht_offen (f : Frist) (hf : f ≠ .andere) (z : Wertung) :
    unterbrechungNachRechtsprechung f true true .ja z = .ausgeschlossen := by
  cases f <;> simp_all [unterbrechungNachRechtsprechung]

/-- Beispiel zur Spannung: Bei einem unzulässigen Antrag unterbricht der Wortlaut (er unterscheidet nicht) und die Rechtsprechung nicht. -/
theorem unzulaessig_wortlaut_und_rechtsprechung :
    fristbeginnWortlaut .klagebeantwortung true (.bestellt (tagNr 2026 12 7)) = .fruehestensAn (tagNr 2026 12 7) ∧
    unterbrechungNachRechtsprechung .klagebeantwortung true false .nein .nein = .ausgeschlossen := by decide

/-- Beispiel zur Spannung: Nach der Bestellung sagt der Wortlaut des Abs 3 nichts, die Rechtsprechung verneint die Unterbrechung. -/
theorem nach_bestellung_wortlaut_und_rechtsprechung :
    neuerlicherAntrag false true = .nichtGeregelt ∧ weitererAntragNachBestellung true = .ausgeschlossen := by decide

theorem unterbrechungNachRechtsprechung_monoton (f : Frist) (a b : Bool) (u : Wertung) :
    Monoton (fun w : Wertung => unterbrechungNachRechtsprechung f a b u w) := by
  intro x y h
  cases f <;> cases a <;> cases b <;> cases u <;> cases x <;> cases y <;>
    simp_all [Verfeinerbar.Verfeinert, Wertung.Verfeinert, unterbrechungNachRechtsprechung]

theorem unterbrechungNachRechtsprechung_monoton_frueher (f : Frist) (a b : Bool) (z : Wertung) :
    Monoton (fun w : Wertung => unterbrechungNachRechtsprechung f a b w z) := by
  intro x y h
  cases f <;> cases a <;> cases b <;> cases z <;> cases x <;> cases y <;>
    simp_all [Verfeinerbar.Verfeinert, Wertung.Verfeinert, unterbrechungNachRechtsprechung]

theorem beginn_mit_beispiele :
    (Fristbeginn.fruehestensAn 5).alsBeginnMit = .mit 5 ∧ Fristbeginn.nochNichtBestimmt.alsBeginnMit = .nochNichtBestimmt ∧
    Fristbeginn.nichtGeregelt.alsBeginnMit = .nichtGeregelt := by decide

/-- **Frühjahr 2020:** 14 Tage ab 9. 3.: am 15. 5. rechtzeitig, am 16. 5. nicht. -/
theorem rechtzeitig_fruehjahr2020 :
    rechtzeitig (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (AustrianLawLean.AVG.Fristen.tagNr 2020 3 9) 14 (AustrianLawLean.AVG.Fristen.tagNr 2020 5 15) = true ∧
    rechtzeitig (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (AustrianLawLean.AVG.Fristen.tagNr 2020 3 9) 14 (AustrianLawLean.AVG.Fristen.tagNr 2020 5 16) = false := by decide +kernel

end AustrianLawLean.ZPO.VerfahrenshilfeFristlauf
