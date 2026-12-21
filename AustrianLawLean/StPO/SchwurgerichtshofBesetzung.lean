import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.SachlicheZustaendigkeit
import AustrianLawLean.StPO.SenatAbstimmung
import AustrianLawLean.StPO.VorbereitungHauptverhandlung
import AustrianLawLean.GSchG.Listen

/-!
# Geschworenengericht: Besetzung des Schwurgerichtshofs, Verweis auf das Schöffenverfahren, Abstimmung (§§ 297, 298, 299, 301, 302, 303 StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 297 (`NOR40093291`), § 298 (`NOR12030621`), § 299 (`NOR12030622`), § 301 (`NOR40093292`), § 302 (`NOR40093293`), § 303 (`NOR12036946`).

Das Modul rechnet, **wer als Vorsitzender des Schwurgerichtshofs und als dessen Ersatzmann vorgesehen ist** (§ 301 Abs 1: Reihenfolge des Eintritts der Ersatzrichter aus der Geschäftsverteilung, Mindestdauer der Tätigkeit von fünf Jahren als Sollvorschrift, Lesart ‚zusammengerechnet‘ oder ‚je Tätigkeit‘; Rechtsprechung zur Nichtigkeit), **wie die Ersatzleute zu laden sind** (§ 301 Abs 3 mit § 221 Abs 4, sinngemäß für Ersatzrichter und Ersatzgeschworene), **welche Vorschriften der Hauptverhandlung für den Schwurgerichtshof gelten** (§ 302 Abs 1: das 14. Hauptstück, soweit nichts anderes bestimmt ist; die Pflichten des Vorsitzenden zur Anleitung nach Abs 2; die Rechtsprechung zur freien Beweiswürdigung der Geschworenen, zum Beratungsprotokoll und zur Befugnis, ergänzende Angaben zu verlangen) und **wie bei gemeinsamer Entscheidung mit den Geschworenen abgestimmt wird** (§ 303: elf Stimmen nach den Regeln des Schöffengerichts, mit der Frage, ob das Vetorecht des Vorsitzenden mitgilt). Brücken: `StPO.SachlicheZustaendigkeit` (Besetzung nach § 32, Geschlechterregel), `StPO.SenatAbstimmung` (Mehrheit nach § 41), `StPO.VorbereitungHauptverhandlung` (Ersatzrichter nach § 221 Abs 4), `GSchG.Listen` (Größe der Geschworenenbank).

* **§ 297 StPO:**
  * § 297: „(Aufgehoben; BGBl. Nr. 423/1974, Art. I Z. 92)“
* **§ 298 StPO:**
  * § 298: „(Aufgehoben; BGBl. Nr. 423/1974, Art. I Z. 92)“
* **§ 299 StPO:**
  * § 299: „(Aufgehoben; BGBl. Nr. 423/1974, Art. I Z. 92)“
* **§ 301 StPO:**
  * § 301 Abs 1 Satz 1: „Die Mitglieder des Schwurgerichtshofes, die Ersatzrichter und die Reihenfolge ihres Eintrittes werden durch die Geschäftsverteilung bestimmt.“
  * § 301 Abs 1 Satz 2: „Als Vorsitzender und als dessen Ersatzmann sollen nur Richter bestimmt werden, die mindestens fünf Jahre als Richter bei einem Landesgericht in Strafsachen oder als Staatsanwälte tätig gewesen sind.“
  * § 301 Abs 2: „Die Bildung der Listen, denen die Geschworenen zu entnehmen sind, die Heranziehung der in diesen Listen verzeichneten Personen zum Dienst als Geschworene und die wegen Pflichtverletzungen der Geschworenen zulässigen Maßnahmen regelt ein besonderes Gesetz.“
  * § 301 Abs 3: „§ 221 Abs. 4 ist sinngemäß anzuwenden.“
* **§ 302 StPO:**
  * § 302 Abs 1 Satz 1: „Die Hauptverhandlung richtet sich, soweit in diesem Hauptstücke nichts anderes bestimmt ist, nach den Vorschriften des 14. Hauptstückes.“
  * § 302 Abs 1 Satz 2: „Was dort für das Schöffengericht und den Vorsitzenden bestimmt ist, gilt für den Schwurgerichtshof und dessen Vorsitzenden.“
  * § 302 Abs 2: „Der Vorsitzende des Schwurgerichtshofes ist insbesondere verpflichtet, den Geschworenen auch außer den Fällen, für die es im Gesetz ausdrücklich vorgeschrieben ist, die zur Ausübung ihres Amtes erforderlichen Anleitungen zu geben und sie nötigenfalls an ihre Pflichten zu erinnern.“
* **§ 303 StPO:**
  * § 303: „Soweit nach den folgenden Vorschriften der Schwurgerichtshof gemeinsam mit den Geschworenen zu entscheiden hat, richten sich Abstimmung und Beschlußfassung nach den für die Schöffengerichte geltenden Bestimmungen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer): § 297, § 298, § 299 und § 303: je 0 Treffer; § 301: 2 Treffer (beide gelesen); § 302: 6 Treffer (alle gelesen). Nicht abgefragt: VwGH und VfGH.
* **OGH RS0100333** (`ECLI:AT:OGH0002:1993:RS0100333`, 12Os84/93; 15Os139/00 (15Os140/00); 2001-01-25; zu § 301): »Ein Verstoß gegen die Heranziehung der Hauptgeschwornen und Ersatzgeschwornen nach den aufliegenden Dienstlisten bewirkt nur dann Nichtigkeit (Z 1), wenn dadurch eine zur Ausübung des Geschwornenamtes unfähige Person teilnimmt.« Der Rechtssatz stammt von 1993 (zuletzt 2001); die Nichtigkeitsgründe des § 345 Abs 1, auf die er mit ‚Z 1‘ verweist, sind nicht Gegenstand dieses Pakets und nicht geprüft. Gerechnet in `nichtigkeitWegenHeranziehung` (notwendige Bedingung: ‚nur dann‘, wenn dadurch eine unfähige Person teilnimmt; ob ‚unfähig‘ den Ausschluss nach § 2 GSchG meint, sagt der Rechtssatz nicht, die Wertung ist Eingabe).
* **OGH RS0100334** (`ECLI:AT:OGH0002:1976:RS0100334`, 11Os27/76; 1976-04-21; zu § 301): »Verstöße gegen die Sollvorschrift des § 301 Abs 1 letzter Satz StPO stehen nicht unter Nichtigkeitssanktion.« Gerechnet in `nichtigkeitWegenSollvorschrift301` (der Verstoß gegen die Sollvorschrift des Abs 1 Satz 2 steht nicht unter Nichtigkeitssanktion: ausgeschlossen).
* **OGH RS0098345** (`ECLI:AT:OGH0002:1995:RS0098345`, 13Os1/95; 1995-03-15; zu § 302): »Auch im geschworenengerichtlichen Verfahren gilt uneingeschränkt der Grundsatz der freien Beweiswürdigung (§§ 258 Abs 2; 302 Abs 1, 305 Abs 1, 325 Abs 1 StPO). Die Geschworenen sind berechtigt, in freier Überzeugung der Aussage eines Zeugen auf Grund des persönlichen Eindrucks nur in einzelnen Punkten (den Denkgesetzen und der allgemeinen menschlichen Erfahrung folgend) Glauben zu schenken, in anderen aber mangels subjektiv voller Gewißheit über Täterschaft und Schuld deren Glaubwürdigkeit in Zweifel zu ziehen und zu verneinen.« Gerechnet in `beschraenkungDerBeweiswuerdigung` (eine Beschränkung der freien Beweiswürdigung im Geschworenenverfahren ist ausgeschlossen) und `einzelneAussagepunkteGlaubhaft` (die Berechtigung, einer Aussage nur in einzelnen Punkten Glauben zu schenken, besteht).
* **OGH RS0099071** (`ECLI:AT:OGH0002:1993:RS0099071`, 13Os110/93; 1993-07-14; zu § 302): »Die Beratung betreffende Vorgänge sind nicht Gegenstand der Protokollierung im Hauptverhandlungsprotokoll (vgl §§ 302 Abs 1, 271 Abs 1 StPO). Vielmehr ist über die Beratung und Abstimmungen während und am Schlusse der Hauptverhandlung in den Fällen, wo sich das Gericht zur Beschlußfassung in das Beratungszimmer zurückgezogen hat, ein abgesondertes Protokoll zu führen (§§ 302 Abs 1, 272 StPO).« Gerechnet in `beratungImHauptverhandlungsprotokoll` (die Beratung betreffende Vorgänge sind nicht Gegenstand des Hauptverhandlungsprotokolls) und `abgesondertesBeratungsprotokoll` (bei Rückzug zur Beschlussfassung ist ein abgesondertes Protokoll zu führen; die Verweisung auf § 272 ist nicht gerechnet, siehe `StPO.ProtokollHauptverhandlungUrteil`).
* **OGH RS0100339** (`ECLI:AT:OGH0002:1988:RS0100339`, 14Os171/87; 1988-02-10; zu § 302): »Der Vorsitzende ist im Rahmen seiner Verpflichtung zur Prozeßleitung und Manuduktion (§ 302 Abs 2 StPO) befugt, die Geschwornen erforderlichenfalls auch zu ergänzenden Angaben über ihre Erwägungen zu verhalten, um insbesondere die Notwendigkeit einer Monitur abzuklären.« Gerechnet in `ergaenzendeAngabenVerlangbar` (Befugnis, wenn es erforderlich ist, die Notwendigkeit einer Monitur abzuklären; die Monitur selbst, § 332, steht nicht in diesem Paket).

Gelesen und nicht übernommen: RS0117255 (zu § 302 StGB, nicht StPO: Exekutivorgan der Sicherheitsbehörde; eine Verwechslung der Norm, kein Gegenstand dieses Moduls), RS0098406 (Wiedergabe einer Videoaufnahme der Tatrekonstruktion als Beweismittel; gehört zu § 302 StPO nur über den Verweis auf die Hauptverhandlung, siehe `StPO.AugenscheinTatrekonstruktion`) und RS0097551 (Vernehmung von Zeugen im Rechtshilfeweg im Ausland und Verlesung der Protokolle nach ‚§§ 302, 252 Abs 1 Z 1‘ in der Zählung von 1970; der Rechtssatz enthält keine Regel, nur den Sachverhalt, und gehört zu `StPO.VerlesungProtokolle`).

## Spannungen

### § 301 Abs 1 Satz 2: ‚mindestens fünf Jahre als Richter … oder als Staatsanwälte‘ (Wortlaut, zwei Lesarten)
**Art:** Wortlautfrage

Der Text zählt zwei Tätigkeiten auf (Richter bei einem Landesgericht in Strafsachen, Staatsanwalt); er sagt nicht, ob die fünf Jahre in einer der beiden Tätigkeiten erreicht sein müssen oder ob beide zusammenzurechnen sind. Das Modell führt beide Lesarten als Eingabe (`Lesart301`); ohne Rechtssatz zur Frage.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Sollen nur … bestimmt werden‘ (§ 301 Abs 1 Satz 2):** ‚Nur‘ nennt eine notwendige Bedingung; eine Sollvorschrift ohne Rechtsfolge. Das Modell rechnet bei weniger als fünf Jahren ‚ausgeschlossen‘ im Sinn von ‚nach der Sollvorschrift nicht vorgesehen‘; die Rechtsprechung (RS0100334) nimmt dem Verstoß die Nichtigkeit. Sind die fünf Jahre erreicht, sagt der Satz nichts mehr (‚nicht geregelt‘).
* **‚Sinngemäß‘ (§ 301 Abs 3):** Für das Geschworenengericht treten Ersatzgeschworene an die Stelle der Ersatzschöffen (`ersatzpersonZuLaden`); für Ersatzschöffen sagt der Text im Geschworenenverfahren nichts. Die Geschlechterregel des § 32 Abs 2 wirkt über § 221 Abs 4 Satz 2 mit (Beispiel `bruecke_301_abs3`).
* **‚Soweit … gemeinsam mit den Geschworenen zu entscheiden hat‘ (§ 303):** Das Modell rechnet die Stimmenzahl (Richter und Geschworene, `entscheidungGemeinsam`) und die Mehrheit nach § 41 Abs 1 und Abs 2 Satz 2. Ob das Vetorecht des Vorsitzenden nach § 41 Abs 1 Satz 3 (nur des nach § 32 Abs 1 zuständigen Schöffengerichts) über den Verweis auch für den Schwurgerichtshof gilt, sagt der Text nicht; das Modell führt es als Wertung (`schuldfrageBejahtGemeinsam`, Eingabe ‚das Vetorecht des Vorsitzenden gilt nach dem Verweis‘), bei offener Wertung nur dann ein Ergebnis, wenn beide Lesarten übereinstimmen. Die Stimmen sind selbst Eingabe (eine Liste von elf Ja/Nein-Stimmen, der Vorsitzende zuerst): Das Modell zählt sie und ruft die Mehrheitsregel des Schöffengerichts (`StPO.SenatAbstimmung.schuldfrageBejaht`) auf, es setzt kein Ergebnis voraus; bei anderer Stimmenzahl als elf oder ohne Mehrheit für die Schuld sagt es nichts (‚nicht geregelt‘). Welche Fragen die Geschworenen allein beantworten, steht nicht in diesem Paket (§§ 330 ff).
* **‚Soweit in diesem Hauptstücke nichts anderes bestimmt ist‘ (§ 302 Abs 1 Satz 1):** Das ‚soweit‘ gilt je Teil der Hauptverhandlung; ob für den gerechneten Teil etwas anderes bestimmt ist, ist Eingabe (`hauptverhandlungNach14Hauptstueck`); ist es bestimmt, gilt Satz 1 für diesen Teil nicht (‚ausgeschlossen‘), sonst gilt das 14. Hauptstück.
* **‚Was dort für das Schöffengericht und den Vorsitzenden bestimmt ist‘ (§ 302 Abs 1 Satz 2):** Das Modell übernimmt die Vorschriften des 14. Hauptstücks für die beiden genannten Adressaten (`geltungFuerSchwurgerichtshof`); für andere Adressaten sagt der Text nichts (‚nicht geregelt‘). Ob der Vorbehalt „soweit in diesem Hauptstücke nichts anderes bestimmt ist“ aus Satz 1 auch für Satz 2 gilt, sagt der Text nicht (Satz 2 trägt ihn nicht ausdrücklich); das Modell führt es als Wertung (‚der Vorbehalt gilt auch für Satz 2‘): Ist für den Teil anderes bestimmt, entscheidet die Lesart (ja: ausgeschlossen, nein: besteht, offen: offen).

## Befunde

* **Bestimmung des Eintretenden (`eintretender_beispiele`):** Der Ersatzrichter, der als Nächster in der Reihenfolge der Geschäftsverteilung steht und noch nicht eingetreten ist, tritt ein.
* **Vorsitz (`vorsitzeignung_beispiele`):** Fünf Jahre sind 60 Monate; 59 Monate genügen nicht, 60 schon; bei der Lesart ‚zusammengerechnet‘ zählen beide Tätigkeiten zusammen, bei ‚je Tätigkeit‘ genügt eine allein.
* **Hauptstück 14 (`geltung_302_beispiele`):** Die Vorschriften für das Schöffengericht und dessen Vorsitzenden gelten für den Schwurgerichtshof und dessen Vorsitzenden, soweit das 15. Hauptstück nichts anderes bestimmt; bei anderer Bestimmung entscheidet die Lesart zum Vorbehalt in Satz 2.
* **Abstimmung (`abstimmung_303_beispiele`):** Elf Stimmen, keine Stimmengleichheit; sechs gegen fünf entscheiden. Acht Stimmen für die Schuld bei Gegenstimme des Vorsitzenden: mit Veto ‚ausgeschlossen‘, ohne Veto ‚besteht‘, bei offener Wertung ‚offen‘; zehn Stimmen oder keine gemeinsame Entscheidung: ‚nicht geregelt‘.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben (Voreinstellung nur ‚offen‘). Dienstzeiten stehen in Monaten (fünf Jahre sind 60 Monate). Die Meinungen bei der Abstimmung in `entscheidungGemeinsam` sind Zahlen, kleiner heißt günstiger für den Angeklagten (wie in `StPO.SenatAbstimmung`); in `schuldfrageBejahtGemeinsam` sind es Ja/Nein-Stimmen für die Schuld.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026, nach dem Fix): 49 Mutanten, 45 gültig, 44 getötet, 1 überlebt, 4 ungültig. Der Überlebende ersetzt in `schuldfrageBejahtGemeinsam` ‚<‘ durch ‚≤‘ im Mehrheitsvergleich ‚Stimmenzahl < 2 · Stimmen für die Schuld‘; da die Stimmenzahl auf elf festgelegt ist (ungerade), sind Gleichheit und Unterschied dort nie verschieden (gleichwertig). Die Sätze `bruecke_301_abs2` und `bruecke_301_abs3` haben keinen brechenden Mutanten des Werkzeugs: Sie sind Sätze über Funktionen anderer Module (`GSchG.Listen.laienrichter`, `StPO.SachlicheZustaendigkeit.Gerichtsbesetzung`, `StPO.VorbereitungHauptverhandlung.ersatzbesetzungBedachtErforderlich`) und keine Definition dieses Moduls. Definitionen ohne gültigen Mutanten: `ersatzpersonZuLaden`, `erinnerungAnPflichten`, `ergaenzendeAngabenVerlangbar` (Aufzählungen und `match`).

## Nicht modelliert

* @nicht-modelliert p297/t1: Aufgehobene Bestimmung (BGBl. Nr. 423/1974, Art. I Z. 92); der Normtext besteht nur aus dem Aufhebungsvermerk.
* @nicht-modelliert p298/t1: Aufgehobene Bestimmung (BGBl. Nr. 423/1974, Art. I Z. 92); der Normtext besteht nur aus dem Aufhebungsvermerk.
* @nicht-modelliert p299/t1: Aufgehobene Bestimmung (BGBl. Nr. 423/1974, Art. I Z. 92); der Normtext besteht nur aus dem Aufhebungsvermerk.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 297, 298, 299, 301, 302, 303 StPO, OGH RS0100333, RS0100334, RS0098345, RS0099071, RS0100339 | `eintretender_beispiele`, `vorsitzeignung_beispiele`, `bruecke_301_abs3`, `geltung_302_beispiele`, `abstimmung_303_beispiele`

namespace AustrianLawLean.StPO.SchwurgerichtshofBesetzung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.SachlicheZustaendigkeit (Gerichtsbesetzung Hauptverfahrensgericht Straftatbestand geschlechterregelErfuellt)
open AustrianLawLean.StPO.SenatAbstimmung (entscheidung schuldfrageBejaht)
open AustrianLawLean.StPO.VorbereitungHauptverhandlung (ersatzrichterZuLaden ersatzbesetzungBedachtErforderlich)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 301: Besetzung und Ersatzleute -/

/-- § 301 Abs 1 Satz 1: Die Mitglieder des Schwurgerichtshofs, die Ersatzrichter und die Reihenfolge ihres Eintritts werden durch die Geschäftsverteilung bestimmt. Gerechnet wird, wer von den Ersatzrichtern als Nächster eintritt: der erste in der Reihenfolge der Geschäftsverteilung, der noch nicht eingetreten ist (Lesart: Die Verfügbarkeit des Ersatzrichters ist nicht Teil des Satzes und nicht gerechnet). Die Personen sind durch Zahlen bezeichnet; `none`, wenn niemand mehr eintreten kann.
    * @key p301/abs1/satz1 -/
def naechsterEintretender (reihenfolgeDerGeschaeftsverteilung schonEingetreten : List Nat) : Option Nat :=
  reihenfolgeDerGeschaeftsverteilung.find? (fun p => !decide (p ∈ schonEingetreten))

/-- Beispiele zu § 301 Abs 1 Satz 1: Es tritt der erste Nicht-Eingetretene der Reihenfolge ein; sind alle eingetreten, niemand. -/
theorem eintretender_beispiele :
    naechsterEintretender [3, 1, 2] [] = some 3 ∧ naechsterEintretender [3, 1, 2] [3] = some 1 ∧
    naechsterEintretender [3, 1, 2] [3, 1] = some 2 ∧ naechsterEintretender [3, 1, 2] [1] = some 3 ∧
    naechsterEintretender [3, 1, 2] [3, 1, 2] = none ∧ naechsterEintretender [] [] = none := by
  decide

/-- Die beiden Lesarten der Mindestdauer in § 301 Abs 1 Satz 2. -/
inductive Lesart301 where
  /-- Die Zeiten als Richter bei einem Landesgericht in Strafsachen und als Staatsanwalt werden zusammengerechnet. -/
  | zusammengerechnet
  /-- Die fünf Jahre müssen in einer der beiden Tätigkeiten allein erreicht sein. -/
  | jeTaetigkeit
  deriving DecidableEq, Repr

/-- § 301 Abs 1 Satz 2: Als Vorsitzender und als dessen Ersatzmann sollen nur Richter bestimmt werden, die mindestens fünf Jahre als Richter bei einem Landesgericht in Strafsachen oder als Staatsanwälte tätig gewesen sind. ‚Nur‘ nennt eine notwendige Bedingung (Sollvorschrift): Sind die 60 Monate nach der gewählten Lesart nicht erreicht, ist die Bestimmung nach der Sollvorschrift nicht vorgesehen (`ausgeschlossen`), sonst sagt der Satz nichts (`nichtGeregelt`). Eingaben: die Monate als Richter bei einem Landesgericht in Strafsachen und als Staatsanwalt.
    * @key p301/abs1/satz2 -/
def vorsitzEignung (l : Lesart301) (monateAlsRichterLandesgerichtStrafsachen monateAlsStaatsanwalt : Nat) : Ausgang :=
  vonWertungNotwendig (Wertung.ofBool
    (match l with
     | .zusammengerechnet => decide (60 ≤ monateAlsRichterLandesgerichtStrafsachen + monateAlsStaatsanwalt)
     | .jeTaetigkeit => decide (60 ≤ monateAlsRichterLandesgerichtStrafsachen) || decide (60 ≤ monateAlsStaatsanwalt)))

/-- Beispiele zu § 301 Abs 1 Satz 2 (Grenze beidseitig): 59 Monate genügen nicht, 60 schon; 30 plus 30 Monate genügen nur bei der Lesart ‚zusammengerechnet‘. -/
theorem vorsitzeignung_beispiele :
    vorsitzEignung .zusammengerechnet 59 0 = .ausgeschlossen ∧ vorsitzEignung .zusammengerechnet 60 0 = .nichtGeregelt ∧
    vorsitzEignung .zusammengerechnet 0 60 = .nichtGeregelt ∧ vorsitzEignung .zusammengerechnet 30 30 = .nichtGeregelt ∧
    vorsitzEignung .zusammengerechnet 30 29 = .ausgeschlossen ∧
    vorsitzEignung .jeTaetigkeit 30 30 = .ausgeschlossen ∧ vorsitzEignung .jeTaetigkeit 60 0 = .nichtGeregelt ∧
    vorsitzEignung .jeTaetigkeit 0 60 = .nichtGeregelt ∧ vorsitzEignung .jeTaetigkeit 59 59 = .ausgeschlossen := by
  decide

/-- Die Lesarten unterscheiden sich genau dann, wenn keine Tätigkeit allein 60 Monate erreicht, beide zusammen aber schon. -/
theorem lesarten_301_unterscheiden (r s : Nat) (h : r < 60) (h' : s < 60) (hs : 60 ≤ r + s) :
    vorsitzEignung .zusammengerechnet r s = .nichtGeregelt ∧ vorsitzEignung .jeTaetigkeit r s = .ausgeschlossen := by
  unfold vorsitzEignung vonWertungNotwendig Wertung.ofBool
  have h1 : (60 ≤ r + s) = True := by simp; omega
  have h2 : (60 ≤ r) = False := by simp; omega
  have h3 : (60 ≤ s) = False := by simp; omega
  simp [h1, h2, h3]

/-- Rechtsprechung (RS0100334) zu § 301 Abs 1 Satz 2: Verstöße gegen die Sollvorschrift stehen nicht unter Nichtigkeitssanktion (`ausgeschlossen`); ohne Verstoß sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 301. -/
def nichtigkeitWegenSollvorschrift301 (verstossGegenSollvorschrift : Bool) : Ausgang :=
  if verstossGegenSollvorschrift then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0100333) zu § 301: Ein Verstoß gegen die Heranziehung der Haupt- und Ersatzgeschworenen nach den aufliegenden Dienstlisten bewirkt nur dann Nichtigkeit, wenn dadurch eine zur Ausübung des Geschworenenamtes unfähige Person teilnimmt: Ohne Verstoß sagt der Rechtssatz nichts (`nichtGeregelt`); mit Verstoß ist die Nichtigkeit ausgeschlossen, wenn keine unfähige Person teilnimmt (notwendige Bedingung); nimmt eine unfähige Person teil, folgt daraus allein noch keine Nichtigkeit (`nichtGeregelt`, ‚nur dann‘); bei offener Wertung `offen`.
    * Rechtsprechung zu § 301. -/
def nichtigkeitWegenHeranziehung (verstossGegenDienstlisten : Bool) (unfaehigePersonNimmtTeil : Wertung) : Ausgang :=
  if verstossGegenDienstlisten then vonWertungNotwendig unfaehigePersonNimmtTeil else .nichtGeregelt

/-- Beispiele zu den Rechtssätzen zu § 301. -/
theorem rechtssaetze_301_beispiele :
    nichtigkeitWegenSollvorschrift301 true = .ausgeschlossen ∧ nichtigkeitWegenSollvorschrift301 false = .nichtGeregelt ∧
    nichtigkeitWegenHeranziehung false .nein = .nichtGeregelt ∧ nichtigkeitWegenHeranziehung true .nein = .ausgeschlossen ∧
    nichtigkeitWegenHeranziehung true .ja = .nichtGeregelt ∧ nichtigkeitWegenHeranziehung true .offen = .offen := by
  decide

/-- Wen § 301 Abs 3 sinngemäß betrifft: die Ersatzleute des Geschworenengerichts. -/
inductive Ersatzperson where
  | ersatzrichter
  | ersatzgeschworener
  | ersatzschoeffe
  deriving DecidableEq, Repr

/-- § 301 Abs 3 mit § 221 Abs 4 Satz 1 (sinngemäß): Ist zu erwarten, dass die Hauptverhandlung von längerer Dauer sein wird, sind für den Fall der Verhinderung die erforderlichen Ersatzleute zu laden. Im Geschworenengericht treten Ersatzrichter und Ersatzgeschworene an die Stelle von Ersatzrichtern und Ersatzschöffen (Pflicht, `besteht`, bei längerer Dauer; Brücke zu `StPO.VorbereitungHauptverhandlung.ersatzrichterZuLaden`); für Ersatzschöffen im Geschworenenverfahren und für andere Gerichte sagt der Satz nichts (`nichtGeregelt`).
    * @key p301/abs3 -/
def ersatzpersonZuLaden (g : Hauptverfahrensgericht) (p : Ersatzperson) (laengereDauerZuErwarten : Wertung) : Ausgang :=
  if g = .geschworenengericht then
    match p with
    | .ersatzrichter | .ersatzgeschworener => ersatzrichterZuLaden laengereDauerZuErwarten
    | .ersatzschoeffe => .nichtGeregelt
  else .nichtGeregelt

/-- § 301 Abs 3 mit § 221 Abs 4 Satz 2 (Brücke zu `StPO.VorbereitungHauptverhandlung.ersatzbesetzungBedachtErforderlich` und § 32 Abs 2): Bei langer Verhandlung und einer Bank, die nach dem Eintritt der Ersatzgeschworenen die Geschlechterregel verletzt (Vergewaltigung, § 201 StGB; sieben Männer und eine Frau, Angeklagter und Verletzter männlich), muss auf die Regel Bedacht genommen werden (`besteht`); bei erfüllter Regel oder kurzer Dauer ist nichts zu veranlassen (`nichtGeregelt`). Gerechnet in der vorhandenen Funktion, hier mit der Besetzung des Geschworenengerichts. -/
theorem bruecke_301_abs3 :
    ersatzbesetzungBedachtErforderlich .ja .geschworenengericht ⟨201, 0, none, none, none⟩ true false
      [true, true, true, true, true, true, true, false] [] = .besteht ∧
    ersatzbesetzungBedachtErforderlich .ja .geschworenengericht ⟨201, 0, none, none, none⟩ true false
      [true, true, false, false, true, false, true, false] [] = .nichtGeregelt ∧
    ersatzbesetzungBedachtErforderlich .nein .geschworenengericht ⟨201, 0, none, none, none⟩ true false
      [true, true, true, true, true, true, true, false] [] = .nichtGeregelt ∧
    ersatzpersonZuLaden .geschworenengericht .ersatzgeschworener .ja = .besteht ∧
    ersatzpersonZuLaden .geschworenengericht .ersatzrichter .ja = .besteht ∧
    ersatzpersonZuLaden .geschworenengericht .ersatzschoeffe .ja = .nichtGeregelt ∧
    ersatzpersonZuLaden .geschworenengericht .ersatzrichter .nein = .nichtGeregelt ∧
    ersatzpersonZuLaden .geschworenengericht .ersatzrichter .offen = .offen ∧
    ersatzpersonZuLaden .schoeffengericht .ersatzrichter .ja = .nichtGeregelt := by
  decide

/-- § 301 Abs 2 (Verweis auf das Geschworenen- und Schöffengesetz): Die Bildung der Listen, die Heranziehung der Personen zum Dienst als Geschworene und die Maßnahmen bei Pflichtverletzungen regelt ein besonderes Gesetz (`GSchG.Listen`, `GSchG.Berufung`). Brücke: Die Zahl der Geschworenen je Verhandlungstag in den Dienstlisten des GSchG stimmt mit der Geschworenenbank des § 32 Abs 1 überein (acht), und der Schwurgerichtshof hat drei Richter.
    * @key p301/abs2 -/
theorem bruecke_301_abs2 :
    AustrianLawLean.GSchG.Listen.laienrichter .geschworenengericht = Gerichtsbesetzung.laien .schwurgericht ∧
    AustrianLawLean.GSchG.Listen.laienrichter .schoeffengericht = Gerichtsbesetzung.laien .schoeffenEinRichter ∧
    Gerichtsbesetzung.richter .schwurgericht = 3 := by
  decide

/-! ## § 302: Hauptverhandlung, Anleitung der Geschworenen -/

/-- Wessen Vorschriften des 14. Hauptstücks übernommen werden (§ 302 Abs 1 Satz 2). -/
inductive Adressat14 where
  | schoeffengericht
  | vorsitzenderDesSchoeffengerichts
  /-- Ein anderer Adressat (der Satz nennt ihn nicht). -/
  | andere
  deriving DecidableEq, Repr

/-- § 302 Abs 1 Satz 1: Die Hauptverhandlung richtet sich, soweit in diesem Hauptstück nichts anderes bestimmt ist, nach den Vorschriften des 14. Hauptstücks. ‚Soweit‘ ist keine harte Grenze: Der Vorbehalt gilt je Vorschrift und je Teil einer Vorschrift, nicht für die Verweisung insgesamt; die Eingabe sagt, ob für den gefragten Teil der Vorschrift im 15. Hauptstück etwas anderes bestimmt ist. Ist nichts anderes bestimmt, gilt die Vorschrift (`besteht`); für den verdrängten Teil gilt sie nicht (`ausgeschlossen`), für die übrigen Teile derselben Vorschrift bleibt es bei `besteht`.
    * @key p302/abs1/satz1 -/
def hauptverhandlungNach14Hauptstueck (anderesFuerDiesenTeilBestimmt : Bool) : Ausgang :=
  if anderesFuerDiesenTeilBestimmt then .ausgeschlossen else .besteht

/-- § 302 Abs 1 Satz 2: Was im 14. Hauptstück für das Schöffengericht und den Vorsitzenden bestimmt ist, gilt für den Schwurgerichtshof und dessen Vorsitzenden. Der Vorbehalt ‚soweit in diesem Hauptstücke nichts anderes bestimmt ist‘ steht nur in Satz 1, nicht in Satz 2 (Wortlautfrage): Ob er auch für Satz 2 gilt (Satz 2 als Erläuterung des Satzes 1), ist die Lesart-Wertung ‚Vorbehalt gilt auch für Satz 2‘ (`nein`: Satz 2 gilt ohne Vorbehalt und übernimmt die Vorschrift auch dort, wo das 15. Hauptstück anderes bestimmt; `ja`: auch Satz 2 weicht der besonderen Regel; `offen`: dann ist die Frage `offen`, wo anderes bestimmt ist). Ist nichts anderes bestimmt, gilt die Vorschrift für das Schöffengericht und dessen Vorsitzenden (`besteht`) in jeder Lesart; für andere Adressaten sagt der Satz nichts (`nichtGeregelt`).
    * @key p302/abs1/satz2 -/
def geltungFuerSchwurgerichtshof (a : Adressat14) (anderesFuerDiesenTeilBestimmt : Bool) (vorbehaltGiltAuchFuerSatz2 : Wertung) : Ausgang :=
  match a with
  | .schoeffengericht | .vorsitzenderDesSchoeffengerichts =>
    if anderesFuerDiesenTeilBestimmt then
      (match vorbehaltGiltAuchFuerSatz2 with
        | .nein => .besteht
        | .ja => .ausgeschlossen
        | .offen => .offen)
    else .besteht
  | .andere => .nichtGeregelt

/-- Beispiele zu § 302 Abs 1: Ist nichts anderes bestimmt, gilt die Vorschrift des 14. Hauptstücks (Satz 1 und Satz 2 in jeder Lesart); wo eine besondere Regel vorgeht (zum Beispiel § 305 statt § 240a), gilt Satz 1 nicht für diesen Teil, Satz 2 hängt an der Lesart des Vorbehalts (`nein`: gilt dennoch, `ja`: gilt nicht, `offen`: offen); für andere Adressaten nichts. -/
theorem geltung_302_beispiele :
    hauptverhandlungNach14Hauptstueck false = .besteht ∧ hauptverhandlungNach14Hauptstueck true = .ausgeschlossen ∧
    geltungFuerSchwurgerichtshof .schoeffengericht false .ja = .besteht ∧ geltungFuerSchwurgerichtshof .vorsitzenderDesSchoeffengerichts false .nein = .besteht ∧
    geltungFuerSchwurgerichtshof .schoeffengericht false .offen = .besteht ∧
    geltungFuerSchwurgerichtshof .schoeffengericht true .ja = .ausgeschlossen ∧ geltungFuerSchwurgerichtshof .vorsitzenderDesSchoeffengerichts true .ja = .ausgeschlossen ∧
    geltungFuerSchwurgerichtshof .schoeffengericht true .nein = .besteht ∧ geltungFuerSchwurgerichtshof .schoeffengericht true .offen = .offen ∧
    geltungFuerSchwurgerichtshof .andere false .ja = .nichtGeregelt ∧ geltungFuerSchwurgerichtshof .andere true .nein = .nichtGeregelt := by
  decide

/-- § 302 Abs 2, erster Teil: Der Vorsitzende des Schwurgerichtshofs ist insbesondere verpflichtet, den Geschworenen auch außer den Fällen, für die es im Gesetz ausdrücklich vorgeschrieben ist, die zur Ausübung ihres Amtes erforderlichen Anleitungen zu geben. In den ausdrücklich vorgeschriebenen Fällen besteht die Pflicht aus der besonderen Vorschrift (`besteht`); außerhalb davon besteht sie, wenn die Anleitung zur Ausübung des Amtes erforderlich ist (hinreichende Bedingung; sonst `nichtGeregelt`).
    * @key p302/abs2 -/
def anleitungZuGeben (imGesetzAusdruecklichVorgeschrieben : Bool) (zurAusuebungDesAmtesErforderlich : Wertung) : Ausgang :=
  if imGesetzAusdruecklichVorgeschrieben then .besteht else vonWertungHinreichend zurAusuebungDesAmtesErforderlich

/-- § 302 Abs 2, zweiter Teil: Der Vorsitzende ist verpflichtet, die Geschworenen nötigenfalls an ihre Pflichten zu erinnern: Die Pflicht besteht (`besteht`), wenn es nötig ist (hinreichende Bedingung; sonst `nichtGeregelt`).
    * @key p302/abs2 -/
def erinnerungAnPflichten (noetig : Wertung) : Ausgang := vonWertungHinreichend noetig

/-- Rechtsprechung (RS0100339) zu § 302 Abs 2: Der Vorsitzende ist im Rahmen seiner Verpflichtung zur Prozessleitung und Manuduktion befugt, die Geschworenen erforderlichenfalls auch zu ergänzenden Angaben über ihre Erwägungen zu verhalten, um insbesondere die Notwendigkeit einer Monitur abzuklären: Die Befugnis besteht (`besteht`), wenn es erforderlich ist, die Notwendigkeit einer Monitur abzuklären (hinreichende Bedingung; sonst `nichtGeregelt`).
    * Rechtsprechung zu § 302. -/
def ergaenzendeAngabenVerlangbar (zurAbklaerungDerNotwendigkeitEinerMoniturErforderlich : Wertung) : Ausgang :=
  vonWertungHinreichend zurAbklaerungDerNotwendigkeitEinerMoniturErforderlich

/-- Rechtsprechung (RS0098345) zu § 302 Abs 1, erster Teil: Auch im geschworenengerichtlichen Verfahren gilt uneingeschränkt der Grundsatz der freien Beweiswürdigung: Eine Beschränkung der freien Beweiswürdigung der Geschworenen ist ausgeschlossen; ohne Beschränkung sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 302. -/
def beschraenkungDerBeweiswuerdigung (beschraenkungsversuch : Bool) : Ausgang :=
  if beschraenkungsversuch then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0098345) zu § 302 Abs 1, zweiter Teil: Die Geschworenen sind berechtigt, in freier Überzeugung der Aussage eines Zeugen auf Grund des persönlichen Eindrucks nur in einzelnen Punkten Glauben zu schenken, in anderen aber mangels subjektiv voller Gewissheit über Täterschaft und Schuld deren Glaubwürdigkeit in Zweifel zu ziehen: Die Berechtigung besteht (`besteht`), wenn sie die Aussage in einzelnen Punkten glauben und in anderen bezweifeln (hinreichend); sonst `nichtGeregelt`.
    * Rechtsprechung zu § 302. -/
def einzelneAussagepunkteGlaubhaft (einzelnePunkteGeglaubt anderePunkteBezweifelt : Bool) : Ausgang :=
  if einzelnePunkteGeglaubt && anderePunkteBezweifelt then .besteht else .nichtGeregelt

/-- Rechtsprechung (RS0099071) zu § 302 Abs 1, erster Teil: Die Beratung betreffende Vorgänge sind nicht Gegenstand der Protokollierung im Hauptverhandlungsprotokoll: Betrifft ein Vorgang die Beratung, gehört er nicht in dieses Protokoll (`ausgeschlossen`); sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 302. -/
def beratungImHauptverhandlungsprotokoll (vorgangBetrifftDieBeratung : Bool) : Ausgang :=
  if vorgangBetrifftDieBeratung then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0099071) zu § 302 Abs 1, zweiter Teil: Über die Beratung und Abstimmungen während und am Schluss der Hauptverhandlung ist in den Fällen, wo sich das Gericht zur Beschlussfassung in das Beratungszimmer zurückgezogen hat, ein abgesondertes Protokoll zu führen: Die Pflicht besteht (`besteht`), wenn sich das Gericht zur Beschlussfassung in das Beratungszimmer zurückgezogen hat; sonst `nichtGeregelt`.
    * Rechtsprechung zu § 302. -/
def abgesondertesBeratungsprotokoll (gerichtZurBeschlussfassungInBeratungszimmerZurueckgezogen : Bool) : Ausgang :=
  if gerichtZurBeschlussfassungInBeratungszimmerZurueckgezogen then .besteht else .nichtGeregelt

/-- Beispiele zu den Rechtssätzen und zu Abs 2 des § 302. -/
theorem anleitung_302_beispiele :
    anleitungZuGeben true .nein = .besteht ∧ anleitungZuGeben false .ja = .besteht ∧ anleitungZuGeben false .nein = .nichtGeregelt ∧
    anleitungZuGeben false .offen = .offen ∧ erinnerungAnPflichten .ja = .besteht ∧ erinnerungAnPflichten .nein = .nichtGeregelt ∧
    erinnerungAnPflichten .offen = .offen ∧ ergaenzendeAngabenVerlangbar .ja = .besteht ∧ ergaenzendeAngabenVerlangbar .nein = .nichtGeregelt ∧
    beschraenkungDerBeweiswuerdigung true = .ausgeschlossen ∧ beschraenkungDerBeweiswuerdigung false = .nichtGeregelt ∧
    einzelneAussagepunkteGlaubhaft true true = .besteht ∧ einzelneAussagepunkteGlaubhaft true false = .nichtGeregelt ∧
    einzelneAussagepunkteGlaubhaft false true = .nichtGeregelt ∧
    beratungImHauptverhandlungsprotokoll true = .ausgeschlossen ∧ beratungImHauptverhandlungsprotokoll false = .nichtGeregelt ∧
    abgesondertesBeratungsprotokoll true = .besteht ∧ abgesondertesBeratungsprotokoll false = .nichtGeregelt := by
  decide

/-! ## § 303: Abstimmung bei gemeinsamer Entscheidung -/

/-- Die Zahl der abstimmenden Mitglieder bei gemeinsamer Entscheidung des Schwurgerichtshofs mit den Geschworenen: die Richter und die Geschworenen der Besetzung nach § 32 (Brücke zu `StPO.SachlicheZustaendigkeit.Gerichtsbesetzung`). -/
def stimmberechtigte (b : Gerichtsbesetzung) : Nat := b.richter + b.laien

/-- § 303: Soweit der Schwurgerichtshof gemeinsam mit den Geschworenen zu entscheiden hat, richten sich Abstimmung und Beschlussfassung nach den für die Schöffengerichte geltenden Bestimmungen: Bei gemeinsamer Entscheidung entscheidet die Mehrheit der Stimmen, bei Stimmengleichheit die für den Angeklagten günstigere Meinung, ohne Mehrheit die Zuzählung nach § 41 Abs 2 Satz 2 (Brücke zu `StPO.SenatAbstimmung.entscheidung`); die Zahl der Stimmen muss mit der Besetzung übereinstimmen (sonst keine Entscheidung, `none`). Entscheidet der Schwurgerichtshof nicht gemeinsam mit den Geschworenen, sagt § 303 nichts (`none`).
    * @key p303/t1 -/
def entscheidungGemeinsam (gemeinsamMitGeschworenenZuEntscheiden : Bool) (b : Gerichtsbesetzung) (stimmen : List Nat) : Option Nat :=
  if gemeinsamMitGeschworenenZuEntscheiden && decide (stimmen.length = stimmberechtigte b) then entscheidung stimmen else none

/-- § 303 mit § 41 Abs 1 Satz 3 (Wortlautfrage): Bejahung der Schuldfrage bei gemeinsamer Entscheidung, gerechnet an den Stimmen der Besetzung des Schwurgerichtshofs (drei Richter und acht Geschworene, Brücke zu `stimmberechtigte`). Die Stimmen stehen als Liste, der Vorsitzende zuerst, `true` heißt Stimme für die Bejahung der Schuld; die Mehrheit (mehr als die Hälfte) und die Stimme des Vorsitzenden folgen daraus. Stimmt die Zahl der Stimmen nicht mit der Besetzung überein (`stimmberechtigte`) oder entscheidet der Schwurgerichtshof nicht gemeinsam mit den Geschworenen (welche Fragen das sind, steht in §§ 330 ff und nicht in diesem Paket), sagt § 303 nichts (`nichtGeregelt`). Gilt das Vetorecht des Vorsitzenden des Schöffengerichts nach § 32 Abs 1 über den Verweis auch für den Schwurgerichtshof (Lesart `ja`), rechnet die Funktion mit der Besetzung ‚ein Richter und zwei Schöffen‘ (`StPO.SenatAbstimmung.schuldfrageBejaht`: gegen die Stimme des Vorsitzenden nicht bejaht); gilt es nicht (`nein`), genügt die Mehrheit wie im Geschworenengericht; bei offener Wertung nur dann ein Ergebnis, wenn beide Lesarten übereinstimmen, sonst `offen`.
    * @key p303/t1 -/
def schuldfrageBejahtGemeinsam (gemeinsamMitGeschworenenZuEntscheiden : Bool) (vetoDesVorsitzendenGiltNachVerweis : Wertung) (stimmenFuerSchuldVorsitzenderZuerst : List Bool) : Ausgang :=
  if !gemeinsamMitGeschworenenZuEntscheiden || stimmenFuerSchuldVorsitzenderZuerst.length ≠ stimmberechtigte .schwurgericht then .nichtGeregelt
  else
    let mehrheit := decide (stimmenFuerSchuldVorsitzenderZuerst.length < 2 * (stimmenFuerSchuldVorsitzenderZuerst.filter id).length)
    let vorsitzender := stimmenFuerSchuldVorsitzenderZuerst.head? == some true
    let mitVeto := schuldfrageBejaht .schoeffenEinRichter mehrheit vorsitzender
    let ohneVeto := schuldfrageBejaht .schwurgericht mehrheit vorsitzender
    match vetoDesVorsitzendenGiltNachVerweis with
    | .ja => mitVeto
    | .nein => ohneVeto
    | .offen => if mitVeto = ohneVeto then mitVeto else .offen

/-- Beispiele zu § 303: Elf Stimmen, sechs gegen fünf entscheiden für die nachteiligere Meinung, fünf gegen sechs für die günstigere; eine falsche Stimmenzahl oder keine gemeinsame Entscheidung gibt keine Entscheidung. Schuldfrage an den elf Stimmen: Mit Mehrheit und Vorsitzendem dafür besteht die Bejahung in jeder Lesart; stimmt der Vorsitzende gegen die Mehrheit (acht für die Schuld, er dagegen), unterscheiden sich die Lesarten (mit Veto ausgeschlossen, ohne Veto besteht); bei offener Lesart `offen`; ohne Mehrheit sagt der Satz nichts; zehn statt elf Stimmen oder keine gemeinsame Entscheidung geben `nichtGeregelt`. -/
theorem abstimmung_303_beispiele :
    stimmberechtigte .schwurgericht = 11 ∧
    entscheidungGemeinsam true .schwurgericht (List.replicate 6 2 ++ List.replicate 5 1) = some 2 ∧
    entscheidungGemeinsam true .schwurgericht (List.replicate 5 2 ++ List.replicate 6 1) = some 1 ∧
    entscheidungGemeinsam true .schwurgericht (List.replicate 5 2 ++ List.replicate 5 1) = none ∧
    entscheidungGemeinsam false .schwurgericht (List.replicate 6 2 ++ List.replicate 5 1) = none ∧
    entscheidungGemeinsam true .schwurgericht (List.replicate 4 3 ++ List.replicate 4 2 ++ List.replicate 3 1) = some 2 ∧
    schuldfrageBejahtGemeinsam true .ja (true :: List.replicate 7 true ++ List.replicate 3 false) = .besteht ∧
    schuldfrageBejahtGemeinsam true .nein (true :: List.replicate 7 true ++ List.replicate 3 false) = .besteht ∧
    schuldfrageBejahtGemeinsam true .ja (false :: List.replicate 8 true ++ List.replicate 2 false) = .ausgeschlossen ∧
    schuldfrageBejahtGemeinsam true .nein (false :: List.replicate 8 true ++ List.replicate 2 false) = .besteht ∧
    schuldfrageBejahtGemeinsam true .offen (false :: List.replicate 8 true ++ List.replicate 2 false) = .offen ∧
    schuldfrageBejahtGemeinsam true .offen (true :: List.replicate 7 true ++ List.replicate 3 false) = .besteht ∧
    schuldfrageBejahtGemeinsam true .offen (true :: List.replicate 4 true ++ List.replicate 6 false) = .nichtGeregelt ∧
    schuldfrageBejahtGemeinsam true .nein (List.replicate 10 true) = .nichtGeregelt ∧
    schuldfrageBejahtGemeinsam false .nein (List.replicate 11 true) = .nichtGeregelt := by
  decide

/-- Bei elf Stimmen ist keine Stimmengleichheit zwischen zwei Meinungen möglich: Für jede Verteilung von elf Stimmen auf zwei Meinungen entscheidet die Meinung mit mindestens sechs Stimmen (gerechnet für alle Verteilungen). -/
theorem elf_stimmen_keine_gleichheit :
    ∀ n ∈ List.range 12,
      entscheidungGemeinsam true .schwurgericht (List.replicate n 2 ++ List.replicate (11 - n) 1) = if 6 ≤ n then some 2 else some 1 := by
  decide

end AustrianLawLean.StPO.SchwurgerichtshofBesetzung
