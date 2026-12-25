import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Journalistengesetz: Veräußerung der Zeitungsunternehmung und Wechsel der politischen Richtung (§§ 8, 9, 11, 12 JournG)

Journalistengesetz (JournG), StGBl. Nr. 88/1920, Gesetzesnummer 10008068. Fassung: RIS, geltende Fassung am
13. Dezember 2026, CC BY 4.0. § 8 (`NOR40094082`, ab 1. 1. 2008), § 9 (`NOR12092361`), § 11 (`NOR12092363`), § 12 (`NOR40022550`,
ab 1. 1. 2002).

Zitate:
* **§ 8 Abs 1 JournG:** „Wird eine Zeitungsunternehmung veräußert, so kann der Erwerber innerhalb eines Monates nach der
  Veräußerung dem Redakteur gegenüber erklären, daß er in dessen Vertrag mit dem Veräußerer nicht eintritt.“
* **§ 8 Abs 2 JournG:** „Wird eine solche Erklärung innerhalb der Frist abgegeben, so kann der Redakteur außer dem für die
  Kündigungsfrist entfallenden Entgelt eine Entschädigung verlangen, die bei weniger als fünfjähriger Dauer des
  Vertragsverhältnisses ein volles Jahresentgelt, bei fünf- bis zehnjähriger Dauer das Einundeinhalbfache des Jahresentgeltes
  beträgt und sich mit je fünf weiteren Jahren der Vertragsdauer um ein halbes Jahresentgelt erhöht, wobei ein angefangenes
  Jahrfünft als voll gerechnet wird.“
* **§ 8 Abs 3 JournG:** „Tritt der Erwerber in den Vertrag ein oder hat er innerhalb der Frist den Eintritt nicht ausdrücklich
  abgelehnt, so kann er den Vertrag innerhalb eines Jahres nach der Veräußerung nicht kündigen.“
* **§ 8 Abs 5 JournG:** „Besteht nach § 14 des Betrieblichen Mitarbeiter- und Selbständigenvorsorgegesetzes – BMSVG, BGBl. I
  Nr. 100/ 2002, Anspruch auf Verfügung über eine Abfertigung aus dem nach Abs. 1 beendeten Vertrag, ist diese auf die nach Abs. 2
  gebührende Entschädigung anzurechnen.“
* **§ 9 JournG:** „Für die Zahlung der aus § 8 Abs. 2 sich ergebenden Ansprüche des Redakteurs haften der Erwerber und der
  Veräußerer zur ungeteilten Hand.“
* **§ 11 Abs 1 JournG:** „Wechselt eine Zeitungsunternehmung die von ihr bisher eingehaltene politische Richtung, so kann der
  Redakteur, dem die Fortsetzung seiner Tätigkeit ohne Änderung seiner Gesinnung nicht zugemutet werden kann, innerhalb eines
  Monates, nachdem er von dem Wechsel der politischen Richtung Kenntnis erlangt haben mußte, den Vertrag ohne Einhaltung einer
  Kündigungsfrist lösen.“
* **§ 11 Abs 2 JournG:** „Dem Redakteur stehen in diesem Falle gegen die Zeitungsunternehmung die im § 8 Abs. 2 bezeichneten
  Ansprüche zu.“
* **§ 12 Abs 1 JournG:** „Über die Frage, ob die Voraussetzungen für eine Auflösung im Sinne des § 11 Abs. 1 vorliegen,
  entscheidet ein fünfgliedriges Schiedsgericht, […]“
* **§ 12 Abs 3 JournG (Satz 2):** „Findet das Schiedsgericht, daß die Behauptung des Redakteurs über den Wechsel der politischen
  Richtung wider besseres Wissen erhoben wurde, so kann es eine Mutwillensstrafe bis zum Betrage von 485 Euro über ihn verhängen
  (§ 220 ZPO).“
* **§ 12 Abs 4 JournG:** „Das Gericht ist an die Entscheidung des Schiedsgerichtes gebunden.“

## Wie das Modell liest

* **Erklärungsfrist (§ 8 Abs 1) und Sperre (§ 8 Abs 3):** Die Frist „innerhalb eines Monates nach der Veräußerung“ rechnet das
  Modell mit `Datum.plusMonate` (Klemmregel: fehlt der Tag im Zielmonat, gilt der letzte Tag, wie § 902 Abs 2 ABGB, § 32 Abs 2 AVG);
  das JournG regelt die Berechnung selbst nicht (**Lesart**). **Fällt das rechnerische Ende auf einen Samstag, Sonntag oder Feiertag, rückt es auf den nächsten Werktag**
  (`Fristende.Regel.zivilrecht`: § 903 Satz 3 ABGB für ‚die Abgabe einer Erklärung‘ und Art 5 EuFrÜb, auch für den Samstag; so rechnen alle Module des Repositories; das JournG sagt dazu nichts,
  eine Entscheidung zum JournG fand sich nicht). Am Karfreitag ist das Ende offen (Notifikation, `Ende.offen`), die Rechtzeitigkeit dann `offen`
  (`erklaerung_grenze`, `erklaerung_karfreitag`). Eine Erklärung am Tag der Veräußerung selbst zählt als rechtzeitig
  (**Lesart**: „nach der Veräußerung“ wird nicht als „frühestens am Folgetag“ gelesen); zu einer Erklärung vor der Veräußerung sagt der Text nichts (`offen`). Eine verspätete Ablehnung ist keine
  Erklärung „innerhalb der Frist“; der Erwerber hat dann „innerhalb der Frist den Eintritt nicht ausdrücklich abgelehnt“ (Abs 3),
  die Kündigungssperre von einem Jahr trifft ihn (**Lesart** der Verknüpfung von Abs 1 und Abs 3 aus dem Wortlaut; Rechtsprechung dazu ist nicht gelesen, RS0063062 betrifft den
  Austritt nach § 25 KO und trägt diese Lesart nicht).
  Das Jahr der Sperre rechnet ebenso mit `plusJahre`; eine Kündigung am Jahrestag selbst ist noch gesperrt („innerhalb eines Jahres“,
  **Lesart**). Die Sperre wird nicht auf einen Werktag verschoben (Art 5 EuFrÜb betrifft Fristen, vor deren Ablauf eine Handlung vorzunehmen ist, nicht das Verbot einer Handlung; **Lesart**, offen).
* **Zeitraum:** Die Erklärungsfrist wird nur für Veräußerungen ab dem 1. Jänner 2008 geprüft (Geltungsbeginn der gelesenen
  Fassung des § 8, `NOR40094082`), die Austrittsfrist nur für eine Kenntnis ab dem 1. Jänner 2000 (vorher zählt das Modell die
  Tage nicht); sonst `offen` (`erklaerung_vor_fassung_offen`, `aufloesung_vor_2000_offen`).
* **Entschädigung (§ 8 Abs 2):** In halben Jahresentgelten (`halbeJahresentgelte`): weniger als fünf Jahre zwei halbe (= ein
  volles Jahresentgelt), fünf bis zehn Jahre drei halbe, danach je angefangene fünf Jahre ein halbes mehr. Die Vertragsdauer gibt der
  Aufrufer als vollendete Jahre und die Angabe, ob darüber hinaus noch ein Teil eines weiteren Jahres läuft (`Dauer`). „Fünf- bis
  zehnjährig“ umfasst genau zehn Jahre (**Lesart**: genau zehn Jahre bekommen noch das Einundeinhalbfache, ab zehn Jahren und einem Tag
  beginnt das erste weitere Jahrfünft und es ist das Zweifache; der Wortlaut nennt die Randzählung nicht).
  Beträge in Halbcent (`entschaedigungHalbcent`), damit das halbe Jahresentgelt keinen Bruchteil eines Cents verliert. Das
  „für die Kündigungsfrist entfallenden Entgelt“ kommt zusätzlich hinzu und ist nicht modelliert.
* **Anrechnung (Abs 5):** Die Abfertigung nach § 14 BMSVG wird abgezogen; mehr als null kann nicht verbleiben und weniger als
  null nicht (**Lesart**: „anzurechnen“ ergibt keinen Rückforderungsanspruch).
* **Richtungswechsel (§ 11, § 12):** Die Auflösung ohne Kündigungsfrist hat drei Voraussetzungen: Wechsel der politischen
  Richtung (Wertung), Unzumutbarkeit ohne Gesinnungsänderung (Wertung) und Erklärung binnen eines Monats ab Kenntnis (Tatsache aus
  Daten; das Ende rückt wie bei § 8 Abs 1 auf den nächsten Werktag, am Karfreitag ist es offen). Eine Erklärung **vor** dem Tag, an dem der Redakteur Kenntnis erlangt haben
  mußte, sagt der Text nicht (der Redakteur kann früher tatsächlich Kenntnis gehabt haben): Das Modell gibt dort `offen`, nicht `nein`. Über die ersten beiden entscheidet das Schiedsgericht (Abs 1), das Gericht ist daran gebunden (Abs 4); ein
  Schiedsspruch, der nicht `offen` ist, geht der Modellwertung vor (`aufloesung`). Dass die Frist nicht zu den Fragen des
  Schiedsgerichts gehört, ist eine **Lesart** („die Voraussetzungen für eine Auflösung im Sinne des § 11 Abs. 1“ könnte auch sie
  umfassen). Die Ansprüche des Abs 2 sind dieselben wie nach § 8 Abs 2 (`entschaedigungHalbcent`).

## Rechtsprechung

Abgefragt bei der Justiz: `ris.py judikatur "JournG §8"` (6 Treffer) und `"JournG §11"` (keine Treffer). Im Wortlaut gelesen:
* **RS0063062** (OGH 9 Ob 901/91, `ECLI:AT:OGH0002:1991:RS0063062`): »Tritt der Journalist aus dem vom Masseverwalter gekündigten
  Dienstverhältnis gemäß § 25 KO vorzeitig aus, ist damit der Möglichkeit der (nachträglichen) Erfüllung der fehlenden
  Anspruchsvoraussetzungen nach § 8 Abs 1 JournG endgültig der Boden entzogen, weil dann eine außerordentliche Aufkündigung durch
  den Erwerber nicht mehr möglich war.« Der Rechtssatz betrifft Konkurs und vorzeitigen Austritt; das Modell berührt ihn nur
  insofern, als es die Erklärung des Erwerbers nach Abs 1 als Voraussetzung des Entschädigungsanspruchs führt.
* **RS0063036** (OGH 9 Ob 901/91, `ECLI:AT:OGH0002:1991:RS0063036`): »Die Sanktionen des § 8 JournG richten sich gegen die
  Erklärungen des Erwerbers im Sinne des § 8 Abs 1 JournG, die als außerordentliche Kündigung des gesetzlich auf den Erwerber
  übergegangenen Dienstverhältnisses des Redakteurs anzusehen sind.« Der Satz geht über den Wortlaut hinaus (Einordnung der
  Erklärung als außerordentliche Kündigung); das Modell bildet diese Einordnung nicht ab.
* **RS0063055** (OGH 9 Ob 901/91, `ECLI:AT:OGH0002:1991:RS0063055`): Löst der Veräußerer vor dem Unternehmensübergang das
  Dienstverhältnis »lediglich in der Absicht« auf, den Redakteur um die Abfertigungsansprüche nach dem JournG zu bringen, sei er
  »nach § 1295 Abs 2 ABGB für jenen Schaden ersatzpflichtig«. Nicht modelliert (Schädigungsabsicht, Schadenersatz).
* **RS0028300** (OGH 4 Ob 21/68, `ECLI:AT:OGH0002:1968:RS0028300`): Der Anrechnungsgedanke des § 29 AngG (Ersparnis, anderweitiger
  Erwerb auf die nach Ablauf von drei Monaten fälligen Bezüge) gelte auch für Personen, die dem JournG unterliegen. Nicht modelliert.

## Befunde

* **Die Entschädigung steigt je fünf weitere Jahre um ein halbes Jahresentgelt** (`halbe_5_bis_10`, `halbe_unter_5`, `halbe_alle_fuenf`): Unter fünf
  Jahren ein Jahresentgelt, danach das 1,5-fache bis einschließlich genau zehn Jahre (**Lesart** der Randzählung), bei zehn Jahren und einem Tag das Zweifache (`halbe_grenzen`); ab zehn Jahren
  bewiesen ist ‚je fünf Jahre mehr genau ein halbes mehr‘ (`halbe_alle_fuenf`) und die Monotonie, nicht ein Satz ‚konstant zwischen den Grenzen‘.
* **Sie ist nie kleiner als ein Jahresentgelt und mit der Dauer nicht fallend** (`halbe_mindestens_zwei`, `halbe_monoton`,
  jeweils für alle Dauern).
* **Die Frist des Abs 1 endet nach einem Monat mit Klemmregel und Werktagsverschiebung** (`erklaerung_grenze`): Bei Veräußerung am 31. Jänner 2026 ist der
  28. Februar 2026 der rechnerische letzte Tag; er ist ein Samstag, die Frist endet am Montag, 2. März 2026, der 3. März ist nicht mehr rechtzeitig.
* **Eine verspätete Ablehnung ändert nichts an der Sperre** (`verspaetet_ist_sperre`, `folge_anspruch_gdw`): Wer nach dem Ende der
  Monatsfrist ablehnt, behält die Sperre von einem Jahr und der Redakteur hat keinen Anspruch nach Abs 2; hängt die Rechtzeitigkeit nur am Karfreitag, ist die Folge `offen`.
* **Die Abfertigung wird von der Entschädigung abgezogen, mehr als die Entschädigung bleibt nie übrig** (`anrechnung_nie_ueber`, `anrechnung_aufgebraucht`): Ist die Abfertigung höher, bleibt null (Lesart: kein Rückforderungsanspruch).
* **Ein Schiedsspruch geht dem Modell vor** (`schiedsspruch_bindet`): Ob der Richtungswechsel vorliegt, kann das Modell nicht
  entscheiden; ist der Schiedsspruch da, kehrt kein Modellwert ihn um.
* **Die Mutwillensstrafe hat bei 485 Euro eine scharfe Grenze** (`mutwille_grenze`).

## Nicht modelliert

* Die Rechte nach § 8 Abs 4: Das Recht zur Kündigung und beider Teile zur vorzeitigen Auflösung aus wichtigem Grund bleibt neben der
  Sperre bestehen; `kuendigungGesperrt` betrifft nur die ordentliche Kündigung durch den Erwerber.
* Das „für die Kündigungsfrist entfallenden Entgelt“ (§ 8 Abs 2) und die Berechnung des Jahresentgelts (Bestandteile, Sachbezüge).
* Die gesamtschuldnerische Haftung von Erwerber und Veräußerer (§ 9), die Rechte nach § 8 Abs 4, die Schädigungsabsicht des
  Veräußerers (RS0063055), die Anrechnung nach RS0028300, Konkurs (RS0063062, RS0063083 nur in `Kuendigung`).
* Zusammensetzung des Schiedsgerichts und Mutwillensstrafe (§ 12 Abs 1 bis 3): siehe `JournG.Arbeitsvertrag`; nicht die
  Mitgliedschaft des Obmanns in der Nationalversammlung und die ZPO-Verweisung; ob die Wertungen des § 11 vorliegen.
* Was „Veräußerung“ und „Zeitungsunternehmung“ im Einzelfall sind (RS0063021, siehe `Kuendigung`), und die Frage der Kenntnis
  des Redakteurs („Kenntnis erlangt haben mußte“): Das Datum der Kenntnis ist Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8, 9, 11, 12 JournG, OGH RS0063062, RS0063036 | `halbe_5_bis_10`, `halbe_alle_fuenf`, `folge_anspruch_gdw`, `schiedsspruch_bindet`

namespace AustrianLawLean.JournG.Veraeusserung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Regel argKalender)

/-! ## § 8 Abs 2: Entschädigung -/

/-- Dauer des Vertragsverhältnisses: `jahre` vollendete Jahre und `angebrochen`, ob darüber hinaus noch ein Teil eines
    weiteren Jahres läuft (genau zehn Jahre: `jahre = 10`, `angebrochen = false`). -/
structure Dauer where
  /-- Vollendete Jahre. -/
  jahre : Nat
  /-- Läuft über die vollendeten Jahre hinaus noch ein Teil eines weiteren Jahres? -/
  angebrochen : Bool
  deriving DecidableEq, Repr

/-- § 8 Abs 2: Entschädigung in halben Jahresentgelten. Weniger als fünf Jahre: zwei (ein volles Jahresentgelt); fünf bis
    zehn Jahre: drei (das Einundeinhalbfache); je weitere angefangene fünf Jahre ein halbes mehr. Die Zahl der weiteren
    Jahrfünfte nach zehn Jahren ist `(jahre + angebrochen + 4 - 10) / 5` (aufgerundet). -/
def halbeJahresentgelte (d : Dauer) : Nat :=
  if d.jahre < 5 then 2 else 3 + (d.jahre + (if d.angebrochen then 1 else 0) + 4 - 10) / 5

/-- § 8 Abs 2: Betrag der Entschädigung in Halbcent (halbe Cent), `jahresentgeltCent` in ganzen Cent. -/
def entschaedigungHalbcent (jahresentgeltCent : Nat) (d : Dauer) : Nat :=
  halbeJahresentgelte d * jahresentgeltCent

/-- Weniger als fünf Jahre: ein volles Jahresentgelt, auch nach der Grenze nicht mehr (für alle Dauern unter fünf Jahren). -/
theorem halbe_unter_5 (d : Dauer) (h : d.jahre < 5) : halbeJahresentgelte d = 2 := by
  unfold halbeJahresentgelte; simp [h]

/-- Fünf bis zehn Jahre (bis einschließlich genau zehn Jahre): das Einundeinhalbfache (für alle solchen Dauern). -/
theorem halbe_5_bis_10 (d : Dauer) (h5 : 5 ≤ d.jahre) (h10 : d.jahre < 10 ∨ (d.jahre = 10 ∧ d.angebrochen = false)) :
    halbeJahresentgelte d = 3 := by
  obtain ⟨j, a⟩ := d
  unfold halbeJahresentgelte
  cases a <;> simp at h10 h5 ⊢ <;> split <;> omega

/-- Je weitere fünf Jahre (ab zehn vollendeten Jahren) bringen genau ein halbes Jahresentgelt (für alle Dauern). -/
theorem halbe_alle_fuenf (d : Dauer) (h : 10 ≤ d.jahre) :
    halbeJahresentgelte ⟨d.jahre + 5, d.angebrochen⟩ = halbeJahresentgelte d + 1 := by
  obtain ⟨j, a⟩ := d
  unfold halbeJahresentgelte
  cases a <;> simp at h ⊢ <;> split <;> split <;> omega

/-- Nie weniger als ein volles Jahresentgelt (zwei halbe), für alle Dauern. -/
theorem halbe_mindestens_zwei (d : Dauer) : 2 ≤ halbeJahresentgelte d := by
  unfold halbeJahresentgelte; split <;> omega

/-- Die Entschädigung fällt mit der Vertragsdauer nicht: mehr vollendete Jahre, höchstens gleich viel (für alle Dauern;
    `angebrochen` darf dabei von `true` auf `false` wechseln). -/
theorem halbe_monoton (d d' : Dauer) (h : d.jahre < d'.jahre ∨ (d.jahre = d'.jahre ∧ (d.angebrochen = true → d'.angebrochen = true))) :
    halbeJahresentgelte d ≤ halbeJahresentgelte d' := by
  obtain ⟨j, a⟩ := d
  obtain ⟨j', a'⟩ := d'
  unfold halbeJahresentgelte
  cases a <;> cases a' <;> simp at h ⊢ <;> split <;> split <;> omega

/-- Grenzen beidseitig: 4 Jahre 11 Monate (vier vollendete Jahre, angebrochen) zwei halbe; genau 5 Jahre drei; genau 10 Jahre drei;
    10 Jahre und ein Tag vier; genau 15 Jahre vier; 15 Jahre und ein Tag fünf. -/
theorem halbe_grenzen :
    halbeJahresentgelte ⟨4, true⟩ = 2 ∧ halbeJahresentgelte ⟨5, false⟩ = 3 ∧ halbeJahresentgelte ⟨10, false⟩ = 3 ∧
    halbeJahresentgelte ⟨10, true⟩ = 4 ∧ halbeJahresentgelte ⟨15, false⟩ = 4 ∧ halbeJahresentgelte ⟨15, true⟩ = 5 := by decide

/-- Rechenbeispiel: Jahresentgelt 54 321,67 Euro (5 432 167 Cent), sieben Jahre: das Einundeinhalbfache sind 81 482,505 Euro, also
    3 mal 5 432 167 Halbcent = 16 296 501 Halbcent (ein halber Cent bleibt erhalten). -/
theorem entschaedigung_beispiel : entschaedigungHalbcent 5432167 ⟨7, false⟩ = 16296501 := by decide

/-! ## § 8 Abs 1 und 3: Erklärung des Erwerbers und Kündigungssperre -/

/-- § 8 Abs 1: Ist die Erklärung des Erwerbers, nicht in den Vertrag einzutreten, rechtzeitig? Sie ist es, wenn sie am Tag der Veräußerung oder danach, aber nicht nach Ablauf eines Monats abgegeben wird
    (**Lesart** für Beginn und Zählung). Das rechnerische Ende (`plusMonate`, Klemmregel) rückt, wenn es auf einen Samstag, Sonntag oder Feiertag fällt, auf den nächsten Werktag
    (`Fristende.Regel.zivilrecht`: § 903 Satz 3 ABGB, Art 5 EuFrÜb); am Karfreitag ist das Ende offen (Wertung `karfreitag`), die Antwort dann `offen`. Zu einer
    Erklärung vor der Veräußerung sagt der Text nichts: `offen`. Ebenso `offen` für eine Veräußerung vor dem 1. Jänner 2008: § 8
    gilt in dieser Fassung erst ab dann, und die Tageszählung rechnet erst ab 2000. -/
def erklaerungRechtzeitig (karfreitag : Wertung) (veraeusserung erklaerung : Datum) : Wertung :=
  if Datum.lt veraeusserung ⟨2008, 1, 1⟩ then .offen
  else if Datum.le veraeusserung erklaerung then
    (Regel.zivilrecht.ende (argKalender karfreitag) (Datum.toTag (Datum.plusMonate veraeusserung 1))).rechtzeitig (Datum.toTag erklaerung)
  else .offen

/-- Grenze: Veräußerung am 31. 1. 2026: Das rechnerische Ende (Klemmregel) ist Samstag, der 28. 2. 2026; die Frist endet daher erst am Montag, 2. 3. 2026 (der 1. 3. ist ein Sonntag):
    am 28. 2., 1. 3. und 2. 3. rechtzeitig, am 3. 3. nicht mehr. Am Tag der Veräußerung selbst rechtzeitig, am Vortag offen. Fällt das Ende auf einen Werktag (Veräußerung am 15. 3. 2026, Ende Mittwoch,
    15. 4. 2026), gilt der Tag selbst: am 15. 4. rechtzeitig, am 16. 4. nicht. -/
theorem erklaerung_grenze :
    erklaerungRechtzeitig .offen ⟨2026, 1, 31⟩ ⟨2026, 2, 28⟩ = .ja ∧ erklaerungRechtzeitig .offen ⟨2026, 1, 31⟩ ⟨2026, 3, 1⟩ = .ja ∧
    erklaerungRechtzeitig .offen ⟨2026, 1, 31⟩ ⟨2026, 3, 2⟩ = .ja ∧ erklaerungRechtzeitig .offen ⟨2026, 1, 31⟩ ⟨2026, 3, 3⟩ = .nein ∧
    erklaerungRechtzeitig .offen ⟨2026, 1, 31⟩ ⟨2026, 1, 31⟩ = .ja ∧ erklaerungRechtzeitig .offen ⟨2026, 1, 31⟩ ⟨2026, 1, 30⟩ = .offen ∧
    erklaerungRechtzeitig .offen ⟨2026, 3, 15⟩ ⟨2026, 4, 15⟩ = .ja ∧ erklaerungRechtzeitig .offen ⟨2026, 3, 15⟩ ⟨2026, 4, 16⟩ = .nein := by
  decide +kernel

/-- Karfreitag als Ende: Veräußerung am 26. 2. 2027, rechnerisches Ende Freitag, 26. 3. 2027 (Karfreitag). Am Karfreitag selbst rechtzeitig; am Samstag, 27. 3., hängt es davon ab, ob der
    Karfreitag noch als notifizierter freier Tag gilt (`offen` bei offener Wertung, `ja` wenn er gilt: das Ende rückt auf Dienstag, 30. 3., `nein` wenn nicht); am 31. 3. verspätet. -/
theorem erklaerung_karfreitag :
    erklaerungRechtzeitig .offen ⟨2027, 2, 26⟩ ⟨2027, 3, 26⟩ = .ja ∧ erklaerungRechtzeitig .offen ⟨2027, 2, 26⟩ ⟨2027, 3, 27⟩ = .offen ∧
    erklaerungRechtzeitig .ja ⟨2027, 2, 26⟩ ⟨2027, 3, 27⟩ = .ja ∧ erklaerungRechtzeitig .nein ⟨2027, 2, 26⟩ ⟨2027, 3, 27⟩ = .nein ∧
    erklaerungRechtzeitig .offen ⟨2027, 2, 26⟩ ⟨2027, 3, 31⟩ = .nein := by
  decide +kernel

/-- Zeitraum: Eine Veräußerung am 31. 12. 2007 rechnet das Modell nicht (Fassung des § 8 ab 1. 1. 2008; auch 1995 nicht), am 1. 1. 2008
    schon: Der Monat endet am Freitag, 1. 2. 2008. -/
theorem erklaerung_vor_fassung_offen :
    erklaerungRechtzeitig .offen ⟨2007, 12, 31⟩ ⟨2008, 1, 15⟩ = .offen ∧ erklaerungRechtzeitig .offen ⟨1995, 1, 1⟩ ⟨1996, 1, 15⟩ = .offen ∧
    erklaerungRechtzeitig .offen ⟨2008, 1, 1⟩ ⟨2008, 2, 1⟩ = .ja ∧ erklaerungRechtzeitig .offen ⟨2008, 1, 1⟩ ⟨2008, 2, 4⟩ = .nein := by
  decide +kernel

/-- Verhalten des Erwerbers nach der Veräußerung. -/
inductive Verhalten where
  /-- Der Erwerber tritt in den Vertrag ein. -/
  | tritt_ein
  /-- Der Erwerber erklärt am angegebenen Tag ausdrücklich, nicht einzutreten. -/
  | lehnt_ab (erklaerung : Datum)
  /-- Der Erwerber äußert sich nicht. -/
  | schweigt
  deriving DecidableEq, Repr

/-- Folge der Veräußerung für den Redakteur. -/
inductive Folge where
  /-- § 8 Abs 2: Anspruch auf Entschädigung (und das für die Kündigungsfrist entfallende Entgelt). -/
  | entschaedigungsanspruch
  /-- § 8 Abs 3: Der Erwerber kann den Vertrag bis zum angegebenen Tag (einschließlich) nicht kündigen. -/
  | kuendigungssperre (bisEinschliesslich : Datum)
  /-- Ob die Ablehnung rechtzeitig war, ist offen (Karfreitag als Fristende, oder Erklärung vor der Veräußerung): entweder der Entschädigungsanspruch, oder die Sperre bis zum angegebenen Tag (einschließlich). -/
  | offen (sperreFallsVerspaetetBis : Datum)
  deriving DecidableEq, Repr

/-- § 8 Abs 1 bis 3: Folge der Veräußerung am `veraeusserung` bei gegebenem Verhalten des Erwerbers. Nur die rechtzeitige
    ausdrückliche Ablehnung führt zum Entschädigungsanspruch; sonst gilt die Sperre von einem Jahr; ist die Rechtzeitigkeit offen, ist es die Folge `offen`. -/
def folge (karfreitag : Wertung) (veraeusserung : Datum) : Verhalten → Folge
  | .lehnt_ab e =>
      match erklaerungRechtzeitig karfreitag veraeusserung e with
      | .ja => .entschaedigungsanspruch
      | .nein => .kuendigungssperre (Datum.plusJahre veraeusserung 1)
      | .offen => .offen (Datum.plusJahre veraeusserung 1)
  | .tritt_ein => .kuendigungssperre (Datum.plusJahre veraeusserung 1)
  | .schweigt => .kuendigungssperre (Datum.plusJahre veraeusserung 1)

/-- § 8 Abs 3: Ist die Kündigung durch den Erwerber am `kuendigung` gesperrt? Gilt nur bei der Folge `kuendigungssperre` (bei der Folge `offen` ist es `offen`, wenn der Tag in der möglichen Sperre liegt). -/
def kuendigungGesperrt (karfreitag : Wertung) (veraeusserung kuendigung : Datum) (v : Verhalten) : Wertung :=
  match folge karfreitag veraeusserung v with
  | .entschaedigungsanspruch => .nein
  | .kuendigungssperre bis => Wertung.ofBool (Datum.le veraeusserung kuendigung && Datum.le kuendigung bis)
  | .offen bis => if Datum.le veraeusserung kuendigung && Datum.le kuendigung bis then .offen else .nein

/-- Nicht-Leerheit und Ausgänge: rechtzeitige Ablehnung gibt den Anspruch; verspätete Ablehnung, Eintritt und Schweigen die
    Sperre bis zum Jahrestag; hängt die Rechtzeitigkeit am Karfreitag, ist die Folge offen (Veräußerung am 26. 2. 2027, Ablehnung am Samstag, 27. 3. 2027). -/
theorem folge_ausgaenge :
    folge .offen ⟨2026, 3, 15⟩ (.lehnt_ab ⟨2026, 4, 15⟩) = .entschaedigungsanspruch ∧
    folge .offen ⟨2026, 3, 15⟩ (.lehnt_ab ⟨2026, 4, 16⟩) = .kuendigungssperre ⟨2027, 3, 15⟩ ∧
    folge .offen ⟨2026, 3, 15⟩ .tritt_ein = .kuendigungssperre ⟨2027, 3, 15⟩ ∧
    folge .offen ⟨2026, 3, 15⟩ .schweigt = .kuendigungssperre ⟨2027, 3, 15⟩ ∧
    folge .offen ⟨2027, 2, 26⟩ (.lehnt_ab ⟨2027, 3, 27⟩) = .offen ⟨2028, 2, 26⟩ ∧
    folge .offen ⟨2026, 3, 15⟩ (.lehnt_ab ⟨2026, 3, 14⟩) = .offen ⟨2027, 3, 15⟩ := by decide +kernel

/-- Die verspätete Ablehnung wirkt wie Schweigen (für alle Daten, an denen die Erklärung nicht rechtzeitig ist). -/
theorem verspaetet_ist_sperre (k : Wertung) (v e : Datum) (h : erklaerungRechtzeitig k v e = .nein) :
    folge k v (.lehnt_ab e) = folge k v .schweigt := by
  simp only [folge, h]

/-- Der Entschädigungsanspruch folgt genau dann, wenn die Ablehnung rechtzeitig ist (für alle Eingaben). -/
theorem folge_anspruch_gdw (k : Wertung) (v : Datum) (e : Datum) :
    (folge k v (.lehnt_ab e) = .entschaedigungsanspruch ↔ erklaerungRechtzeitig k v e = .ja) := by
  unfold folge
  cases h : erklaerungRechtzeitig k v e <;> simp [h]

/-- Grenzen der Sperre: Am Jahrestag (15. 3. 2027) noch gesperrt, am Tag danach nicht mehr; am Tag der Veräußerung gesperrt;
    nach rechtzeitiger Ablehnung keine Sperre. -/
theorem sperre_grenzen :
    kuendigungGesperrt .offen ⟨2026, 3, 15⟩ ⟨2027, 3, 15⟩ .tritt_ein = .ja ∧
    kuendigungGesperrt .offen ⟨2026, 3, 15⟩ ⟨2027, 3, 16⟩ .tritt_ein = .nein ∧
    kuendigungGesperrt .offen ⟨2026, 3, 15⟩ ⟨2026, 3, 15⟩ .schweigt = .ja ∧
    kuendigungGesperrt .offen ⟨2026, 3, 15⟩ ⟨2026, 6, 1⟩ (.lehnt_ab ⟨2026, 4, 1⟩) = .nein ∧
    kuendigungGesperrt .offen ⟨2027, 2, 26⟩ ⟨2027, 6, 1⟩ (.lehnt_ab ⟨2027, 3, 27⟩) = .offen := by decide +kernel

/-! ## § 8 Abs 5: Anrechnung der Abfertigung -/

/-- § 8 Abs 5: Rest der Entschädigung in Halbcent nach Anrechnung der Abfertigung (in ganzen Cent). Nie negativ (**Lesart**). -/
def nachAnrechnungHalbcent (entschaedigungHalbcent abfertigungCent : Nat) : Nat :=
  entschaedigungHalbcent - 2 * abfertigungCent

/-- Nach der Anrechnung bleibt nie mehr als vorher (für alle Beträge). -/
theorem anrechnung_nie_ueber (e a : Nat) : nachAnrechnungHalbcent e a ≤ e := by
  unfold nachAnrechnungHalbcent; omega

/-- Ist die Abfertigung mindestens so hoch wie die Entschädigung, bleibt nichts übrig (für alle Beträge). -/
theorem anrechnung_aufgebraucht (e a : Nat) (h : e ≤ 2 * a) : nachAnrechnungHalbcent e a = 0 := by
  unfold nachAnrechnungHalbcent; omega

/-- Beispiel: Entschädigung 16 296 501 Halbcent (siehe oben), Abfertigung 6 000 000 Cent: 4 296 501 Halbcent bleiben. -/
theorem anrechnung_beispiel : nachAnrechnungHalbcent 16296501 6000000 = 4296501 := by decide

/-! ## § 11 und § 12: Wechsel der politischen Richtung -/

/-- Rechtzeitigkeit der Lösungserklärung: bis einen Monat nach dem Tag der Kenntnis (`plusMonate`, Klemmregel, **Lesart**); das rechnerische Ende rückt, wenn es auf einen Samstag, Sonntag
    oder Feiertag fällt, auf den nächsten Werktag (`Fristende.Regel.zivilrecht`, wie bei § 8 Abs 1); am Karfreitag ist es offen. `kenntnis` ist der Tag, an dem der Redakteur Kenntnis erlangt haben mußte.
    Eine Erklärung **vor** diesem Tag ist weder rechtzeitig noch verspätet, der Text sagt dazu nichts (der Redakteur kann früher tatsächlich Kenntnis gehabt haben): `offen`.
    Bei Kenntnis vor dem 1. Jänner 2000 rechnet die Tageszählung nicht: `offen`. -/
def aufloesungRechtzeitig (karfreitag : Wertung) (kenntnis erklaerung : Datum) : Wertung :=
  if Datum.lt kenntnis ⟨2000, 1, 1⟩ then .offen
  else if Datum.le kenntnis erklaerung then
    (Regel.zivilrecht.ende (argKalender karfreitag) (Datum.toTag (Datum.plusMonate kenntnis 1))).rechtzeitig (Datum.toTag erklaerung)
  else .offen

/-- Der Schiedsspruch (§ 12 Abs 1) geht, wenn er entschieden ist, der Modellwertung vor (§ 12 Abs 4: bindend). -/
def massgeblich (schiedsspruch modell : Wertung) : Wertung :=
  match schiedsspruch with
  | .offen => modell
  | w => w

/-- § 11 Abs 1: Kann der Redakteur den Vertrag ohne Kündigungsfrist lösen? Voraussetzungen: Wechsel der politischen Richtung
    und Unzumutbarkeit (zusammen die Frage des Schiedsgerichts, `schiedsspruch`), und Erklärung binnen eines Monats ab
    Kenntnis. Ergebnis nach Kleene: eine verfehlte Frist ergibt `nein`, auch bei offener Wertung. -/
def aufloesung (karfreitag richtungWechsel unzumutbar schiedsspruch : Wertung) (kenntnis erklaerung : Datum) : Wertung :=
  Wertung.und (massgeblich schiedsspruch (Wertung.und richtungWechsel unzumutbar))
    (aufloesungRechtzeitig karfreitag kenntnis erklaerung)

/-- Ein entschiedener Schiedsspruch bindet: Unabhängig von den Modellwertungen kommt der Schiedsspruch heraus, solange die
    Frist gewahrt ist (für alle Wertungen). -/
theorem schiedsspruch_bindet (kf rw uz : Wertung) (s : Wertung) (hs : s ≠ .offen) (k e : Datum)
    (hf : aufloesungRechtzeitig kf k e = .ja) : aufloesung kf rw uz s k e = s := by
  cases s <;> simp_all [aufloesung, massgeblich, Wertung.und]

/-- Die Frist entscheidet gegen eine offene Wertung: Wer nach einem Monat erklärt, hat `nein`, nicht `offen`. -/
theorem aufloesung_verspaetet_nein :
    aufloesung .offen .offen .offen .offen ⟨2026, 5, 10⟩ ⟨2026, 6, 11⟩ = .nein := by decide +kernel

/-- Grenzen: Kenntnis am 10. 5. 2026: Der 10. 6. (Mittwoch) ist der letzte Tag, der 11. 6. nicht mehr; Erklärung am Tag der Kenntnis
    rechtzeitig, am Vortag `offen` (der Text sagt zu einer früheren Erklärung nichts). Fällt das rechnerische Ende auf einen Samstag (Kenntnis am 5. 11. 2026, rechnerisch Samstag, 5. 12. 2026),
    endet die Frist am Montag, 7. 12. 2026, und am 8. 12. nicht mehr; am Karfreitag (Kenntnis 26. 2. 2027, Ende Karfreitag, 26. 3. 2027) ist der Samstag danach `offen`. -/
theorem aufloesung_grenze :
    aufloesungRechtzeitig .offen ⟨2026, 5, 10⟩ ⟨2026, 6, 10⟩ = .ja ∧ aufloesungRechtzeitig .offen ⟨2026, 5, 10⟩ ⟨2026, 6, 11⟩ = .nein ∧
    aufloesungRechtzeitig .offen ⟨2026, 5, 10⟩ ⟨2026, 5, 10⟩ = .ja ∧ aufloesungRechtzeitig .offen ⟨2026, 5, 10⟩ ⟨2026, 5, 9⟩ = .offen ∧
    aufloesungRechtzeitig .offen ⟨2026, 11, 5⟩ ⟨2026, 12, 5⟩ = .ja ∧ aufloesungRechtzeitig .offen ⟨2026, 11, 5⟩ ⟨2026, 12, 7⟩ = .ja ∧
    aufloesungRechtzeitig .offen ⟨2026, 11, 5⟩ ⟨2026, 12, 8⟩ = .nein ∧
    aufloesungRechtzeitig .offen ⟨2027, 2, 26⟩ ⟨2027, 3, 26⟩ = .ja ∧ aufloesungRechtzeitig .offen ⟨2027, 2, 26⟩ ⟨2027, 3, 27⟩ = .offen := by
  decide +kernel

/-- Zeitraum der Lösungserklärung: bei Kenntnis am 31. 12. 1999 keine Rechnung, ab dem 1. 1. 2000 schon (Ende Dienstag, 1. 2. 2000). -/
theorem aufloesung_vor_2000_offen :
    aufloesungRechtzeitig .offen ⟨1999, 12, 31⟩ ⟨2000, 1, 3⟩ = .offen ∧
    aufloesungRechtzeitig .offen ⟨2000, 1, 1⟩ ⟨2000, 2, 1⟩ = .ja ∧ aufloesungRechtzeitig .offen ⟨2000, 1, 1⟩ ⟨2000, 2, 2⟩ = .nein := by
  decide +kernel

/-- Ausgänge: bei entschiedenen Wertungen und gewahrter Frist `ja`, bei einer verneinten Wertung `nein`, bei offener `offen`. -/
theorem aufloesung_ausgaenge :
    aufloesung .offen .ja .ja .offen ⟨2026, 5, 10⟩ ⟨2026, 5, 20⟩ = .ja ∧
    aufloesung .offen .ja .nein .offen ⟨2026, 5, 10⟩ ⟨2026, 5, 20⟩ = .nein ∧
    aufloesung .offen .ja .offen .offen ⟨2026, 5, 10⟩ ⟨2026, 5, 20⟩ = .offen := by decide +kernel

/-- § 12 Abs 3 Satz 2: Darf das Schiedsgericht gegen den Redakteur eine Mutwillensstrafe in Höhe von `betragCent` Cent
    verhängen? Voraussetzung: Behauptung wider besseres Wissen erhoben (Wertung); Höchstbetrag 485 Euro. -/
def mutwillensstrafe (widerBesseresWissen : Wertung) (betragCent : Nat) : Wertung :=
  Wertung.und widerBesseresWissen (Wertung.ofBool (decide (betragCent ≤ 48500)))

/-- Grenze: 485,00 Euro sind noch zulässig, 485,01 Euro nicht mehr (auch wenn die Behauptung feststehend wider besseres Wissen
    erhoben wurde); ohne Feststellung bleibt es `offen`. -/
theorem mutwille_grenze :
    mutwillensstrafe .ja 48500 = .ja ∧ mutwillensstrafe .ja 48501 = .nein ∧ mutwillensstrafe .offen 48500 = .offen ∧
    mutwillensstrafe .nein 100 = .nein := by decide

end AustrianLawLean.JournG.Veraeusserung
