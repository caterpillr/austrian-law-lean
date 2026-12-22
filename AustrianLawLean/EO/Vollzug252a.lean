import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.ZPO.UebergangRegel
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Uhrzeit
import AustrianLawLean.EO.Zustaendigkeit5b
import AustrianLawLean.EO.Bewilligung7
import AustrianLawLean.EO.Fristart78
import AustrianLawLean.EO.Exekutionspaket19
import AustrianLawLean.EO.Vollzug16
import AustrianLawLean.EO.Vollzugsort25b
import AustrianLawLean.EO.Mitwirkung27a
import AustrianLawLean.EO.Vermoegensverzeichnis47
import AustrianLawLean.EO.Fahrnis249

/-!
# Vollzug der Fahrnisexekution: Vollzugszeit, weitere Versuche, Berichte, neuerlicher Vollzug (§§ 252a bis 252e EO)

Das Modul erfasst, wie das Vollstreckungsorgan die Fahrnisexekution vollzieht: die Rücksicht auf die Zeit, zu der der Verpflichtete am wahrscheinlichsten anzutreffen ist (§ 252a); zwei weitere Versuche, wenn der Vollzugsort nicht betreten werden kann (§ 252b); Vollzüge, solange sie erfolgversprechend sind (§ 252c); die Berichte an Gericht, Verpflichteten und Gläubiger und die Fristen für den Bericht über den Stand (§ 252d); die Sperre von sechs Monaten nach einem ergebnislosen Vollzugsversuch, ihre Wirkung in anderen Verfahren, die Übersendung des Vermögensverzeichnisses und die Begriffe ‚ergebnislos‘ und ‚erfolgversprechend‘ (§ 252e).

Für den Verwalter gelten die Bestimmungen über das Vollstreckungsorgan über `Fahrnis249.regel249b`; von gesetzlichen Fristen und Sperrfristen befreit ihn `Fahrnis249.fristen249b`. Schnittstelle für §§ 253 bis 263: `ergebnislos252e`, `erfolgversprechend252e`, `weitereVersuche252b`, `berichtsfrist252d`, `bericht252d`, `vollzug252e`.

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 252a (`NOR40041572`), § 252b (`NOR40234115`), § 252c (`NOR40041574`), § 252d (`NOR40233761`), § 252e (`NOR40233762`).

Zitate:
* **§ 252a EO:**
  * § 252a: „Bei Festlegung der Vollzugszeit hat das Vollstreckungsorgan insbesondere darauf Bedacht zu nehmen, wann der Verpflichtete am wahrscheinlichsten anzutreffen ist.“
* **§ 252b EO:**
  * § 252b: „Kann beim Vollzugsversuch der Vollzugsort nicht betreten werden und ist nicht auszuschließen, dass sich dort der Verpflichtete oder Vermögensteile, auf die Exekution geführt werden soll, befinden, so sind zwei weitere Versuche durchzuführen.“
* **§ 252c EO:**
  * § 252c: „Das Vollstreckungsorgan hat Vollzüge durchzuführen, solange sie erfolgversprechend sind, insbesondere Zahlung auch nur eines Teils der betriebenen Forderung zu erwarten ist.“
* **§ 252d EO:**
  * § 252d Abs 1 Satz 1: „Das Vollstreckungsorgan hat dem Gericht, dem Verpflichteten und dem betreibenden Gläubiger zu berichten, wenn“
  * § 252d Abs 1 Z 1: „die hereinzubringende Forderung vom Verpflichteten bezahlt wurde oder“
  * § 252d Abs 1 Z 2: „kein Vollzugsort erhoben werden konnte oder“
  * § 252d Abs 1 Z 3: „keine pfändbaren Gegenstände vorgefunden wurden und weitere Vollzugsversuche nicht erfolgversprechend sind oder“
  * § 252d Abs 1 Z 4: „das Verkaufsverfahren abgeschlossen ist oder“
  * § 252d Abs 1 Z 5: „das Gericht dies begehrt, etwa weil der Bericht für eine von ihm zu fällende Entscheidung wesentlich ist.“
  * § 252d Abs 2 Satz 1: „Das Vollstreckungsorgan hat auch spätestens vier Monate nach Erhalt des Vollzugsauftrags über den Stand des Verfahrens zu berichten.“
  * § 252d Abs 2 Satz 2: „Wurde dem betreibenden Gläubiger innerhalb dieser Frist der Vollzug der Pfändung mitgeteilt und dem Gericht das Pfändungsprotokoll vorgelegt, so ist erst nach sechs Monaten über den Stand des Verfahrens zu berichten.“
  * § 252d Abs 2 Satz 3: „Nach Ablauf von vier bzw. sechs Monaten ist monatlich zu berichten.“
* **§ 252e EO:**
  * § 252e Abs 1: „Vor Ablauf von sechs Monaten nach einem ergebnislosen Vollzugsversuch bei einer verpflichteten Partei, die kein Unternehmen betreibt, ist ein Antrag auf neuerlichen Vollzug nur zu bewilligen, wenn der betreibende Gläubiger glaubhaft macht, dass ein neuerlicher Vollzugsversuch erfolgversprechend ist.“
  * § 252e Abs 2 Satz 1: „Fand der ergebnislose Vollzugsversuch in einem anderen gegen eine verpflichtete Partei nach Abs. 1 geführten Exekutionsverfahren statt, so ist der Antrag auf Exekutionsbewilligung oder neuerlichen Vollzug zu bewilligen.“
  * § 252e Abs 2 Satz 2: „Die Exekution ist aber erst sechs Monate nach dem letzten ergebnislosen Vollzugsversuch zu vollziehen, wenn nicht ein früherer Vollzugsversuch erfolgversprechend ist.“
  * § 252e Abs 2 Satz 3: „Ist die Sperrfrist des § 49 für die neuerliche Abgabe eines Vermögensverzeichnisses noch nicht abgelaufen, so ist dem betreibenden Gläubiger eine Ausfertigung des zuletzt abgegebenen Vermögensverzeichnisses zu übersenden.“
  * § 252e Abs 2 Satz 4: „Der betreibende Gläubiger ist von der Nichtdurchführung des Vollzugsversuchs zu verständigen.“
  * § 252e Abs 3: „Ein Vollzugsversuch ist ergebnislos, wenn keine pfändbaren Gegenstände vorgefunden wurden und weitere Vollzugsversuche nicht erfolgversprechend sind.“
  * § 252e Abs 4 Satz 1: „Ein Vollzugsversuch ist insbesondere dann erfolgversprechend, wenn“
  * § 252e Abs 4 Z 1: „der betreibende Gläubiger einen neuen Vollzugsort bekanntgibt oder“
  * § 252e Abs 4 Z 2: „er glaubhaft macht, dass beim Verpflichteten zwischenzeitig pfändbare Gegenstände vorhanden sind, oder“
  * § 252e Abs 4 Z 3: „die Voraussetzungen zur Aufnahme eines Vermögensverzeichnisses nach § 47 vorliegen.“
* **Frühere Fassung:**
  * § 252d Abs 1 Satz 1 idF bis 30. 6. 2021 (`NOR40041575`, in Kraft ab 1. 1. 2004): „Das Vollstreckungsorgan hat dem Gericht und dem betreibenden Gläubiger zu berichten, wenn“
  * § 252e idF bis 30. 6. 2021 (`NOR40041576`, in Kraft ab 1. 1. 2004): „Ein Antrag auf Vollzug darf vor Ablauf von sechs Monaten nach einem ergebnislosen Vollzugsversuch nur dann gestellt werden, wenn glaubhaft gemacht wird, daß beim Verpflichteten zwischenzeitig pfändbare Gegenstände vorhanden sind, oder der Gläubiger einen neuen Vollzugsort bekanntgibt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026, Justiz, mit Text: § 252a (0 Treffer), § 252b (0 Treffer), § 252c (0 Treffer), § 252d (0 Treffer), § 252e (0 Treffer). 0 Treffer heißt nur, dass unter der Norm im RIS (Justiz) nichts verzeichnet ist. VwGH/VfGH: nicht abgefragt.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung festgestellt (zu §§ 252a bis 252e gibt es keinen Rechtssatz).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚zwei weitere Versuche‘ (§ 252b):** Das Modell zählt die Versuche, bei denen der Ort nicht betreten werden konnte: nach dem ersten und dem zweiten ist ein weiterer durchzuführen, nach dem dritten sagt § 252b nichts (`weitereVersuche252b`, wie § 48 Abs 1 Satz 3).
* **Empfänger des Berichts über den Stand (§ 252d Abs 2):** ‚auch … zu berichten‘ nennt keine Empfänger. Ob die drei des Abs 1 oder wie § 25d nur Gericht und Gläubiger gemeint sind, sagt der Text nicht; `berichtsfrist252d` rechnet nur die Frist.
* **‚innerhalb dieser Frist‘ (§ 252d Abs 2 Satz 2):** Endet die Frist von vier Monaten an einem freien Tag, bleibt für Mitteilung oder Vorlage am nächsten Werktag offen, ob sie in der Frist lagen; das Ende reicht dann von vier bis sechs Monaten (`berichtsfrist252d_feiertag`).
* **Welcher Tag ‚vor Ablauf von sechs Monaten‘ (§ 252e Abs 1):** Die Fassung bis 30. 6. 2021 stellte auf das Stellen des Antrags ab, die geltende sagt ‚ist … nur zu bewilligen‘. Lesart als Eingabe (`Lesart252e`, `bewilligung252e_beispiele`).
* **Ende der sechs Monate am freien Tag (§ 252e Abs 1 und Abs 2 Satz 2):** Ob verschoben wird, sagt der Text nicht. Die sechs Monate sind eine Sperre, bis zu ihrem Ende muss niemand handeln; das Modell rechnet einen bloßen Zeitablauf ohne Verschiebung (`sechsMonate252e`; Lesart, Gegenlesart § 126 Abs 2 ZPO, siehe `Fristart78`).
* **Wartezeit und Verwalter (§ 252e Abs 2 Satz 2, § 249b Abs 3):** Ob ‚erst sechs Monate nach‘ eine Sperrfrist ist, die der Verwalter nicht einzuhalten hat, sagt der Text nicht (`Fahrnis249.Sperre249`, `vollzug252e_beispiele`).
* **Fall des Satzes 3 (§ 252e Abs 2 Satz 3):** Der Satz nennt nur die laufende Sperrfrist des § 49, nicht den Fall des Abs 2 (Versuch in einem anderen Verfahren); seine Stellung im Abs 2 kann ihn darauf beschränken. Lesart als Eingabe (`Bezug252e`, `uebersendung252e_lesarten`).
* **‚zu bewilligen‘ (§ 252e Abs 2 Satz 1):** heißt nur, dass § 252e nicht entgegensteht; die übrigen Voraussetzungen der Bewilligung bleiben.

## Befunde

* **Pflicht neben Zulässigkeit (`bedacht252a_neben_30`):** Die Rücksicht auf die beste Vollzugszeit ist Pflicht, die Zulässigkeit der Zeit regelt § 30: am Sonntag, 13. 12. 2026, ohne Dringlichkeit ausgeschlossen.
* **§ 252b wie § 48 (`weitereVersuche252b_wie_48`):** Für alle Zahlen von Versuchen ab eins zählt § 252b wie § 48 Abs 1 Satz 3.
* **§ 252e Abs 3 mit § 20 Abs 2 (`ergebnislos252e_mit_20`):** Für alle Kapitale bis 10 000 Euro öffnet der ergebnislose Fahrnisvollzug das erweiterte Paket; ein Vollzug, der pfändbare Gegenstände fand, schließt es aus.
* **Berichte (`bericht252d_neben_25d`, `berichtsfrist252d_wie_25d`, `berichtsfrist252d_feiertag`, `ueberschreiten252d_beispiele`):** § 252d Abs 1 nennt den Verpflichteten als Empfänger, die Fassung bis 30. 6. 2021 und § 25d für Hindernisse nicht. Für alle Kalender und Tage ist der erste Bericht über den Stand ohne Mitteilung und Vorlage so fällig wie nach § 25d. Auftrag am 8. 8. 2026: Ende am Feiertag 8. 12. oder am 9. 12.; mit Mitteilung und Vorlage am 8. 2. 2027. Der Verwalter darf die Fristen überschreiten.
* **Sperre von sechs Monaten (`bewilligung252e_beispiele`, `vollzug252e_beispiele`):** Versuch am 8. 6. 2026: sechs Monate enden am Feiertag 8. 12. und rücken nicht. Antrag am 7. 12., entschieden am 10. 12.: die Lesarten weichen ab. Im anderen Verfahren ist zu bewilligen, aber erst nach den sechs Monaten zu vollziehen, außer ein früherer Versuch ist erfolgversprechend.
* **Übersendung (`uebersendung252e_neben_49`, `uebersendung252e_lesarten`):** Ob Satz 3 nur im Fall des Abs 2 gilt, ist Wortlautfrage (`Bezug252e`); die Lesarten weichen für alle Eingaben genau dann ab, wenn der Versuch nicht in einem anderen Verfahren stattfand und die Sperrfrist läuft (`offen`). § 252e Abs 2 Satz 3 verlangt nur die laufende Sperrfrist des § 49 (bis zum Jahrestag der Abgabe), § 49 Abs 2 (`Vermoegensverzeichnis47.uebersendung49`) zusätzlich die Voraussetzungen des § 47.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht = `besteht`; ‚nur …, wenn‘ und ‚erst …, wenn nicht‘ = notwendige Bedingung; ‚spätestens‘ = Überschreiten `ausgeschlossen`; das Schweigen des Textes = ‚nicht geregelt‘.
* Tage als `KalenderTag`, Monate über `Datum.plusMonate`. Betretbarkeit, Bezahlung, Vollzugsort, Abschluss des Verkaufs, Begehren des Gerichts, Mitteilung, Vorlage, Unternehmen, anderes Verfahren und Abgabe des Verzeichnisses sind Tatsachen; Anwesenheit, Erfolgsaussicht und Glaubhaftmachung sind Wertungen.
* Unmögliche Eingaben ergeben `none`: keine Versuche (`weitereVersuche252b`), Mitteilung oder Vorlage vor dem Erhalt (`berichtsfrist252d`), Antrag vor dem Versuch, Entscheidung vor dem Antrag, Tag vor dem Versuch oder vor der Abgabe (`bewilligungNach252e`, `vollzugNach252e`, `uebersendung252e`).

## Mutationstest

Werkzeug `tools/mutiere.py` mit `-j 1`, Verzeichnis `~/scratch/mut/eo/Vollzug252a`. Erster Lauf: 111 Mutanten, 82 gültig, 71 getötet, 11 überlebt, 29 ungültig. Vier Überlebende betrafen den Tag selbst (‚≤‘ statt ‚<‘ in `berichtsfrist252d`, `bewilligungNach252e`, `vollzugNach252e`, `uebersendung252e`); getötet mit Fällen am Tag des Erhalts, des Versuchs und der Abgabe. Zweiter, voller Lauf: 111 Mutanten, 82 gültig, 75 getötet, 7 überlebt, 29 ungültig. Die sieben Überlebenden sind gleichwertig: vertauschte Glieder des Kleene-‚und‘ und ‚oder‘ (`erfolgversprechend252c`, `ergebnislos252e`, `erfolgversprechend252e`, `anlass252d`, `berichtsfrist252d`) und vertauschte Lesarten in `Zustaendigkeit5b.beide5b` (`bewilligung252e`, `vollzug252e`).

Handmutanten (Kopien unter `~/scratch/eo/tmp-A13/hm/`) für die Definitionen ohne gültigen Werkzeug-Mutanten (`bedacht252a`, `vollzuege252c`, `bericht252d`, `verstaendigung252e`): 5 Mutanten, alle getötet; eine unveränderte Kopie übersetzt fehlerfrei. Der Satz ohne brechenden Werkzeug-Mutanten (`bedacht252a_neben_30`) betrifft `bedacht252a` (von Hand getötet) und `Mitwirkung27a.vollzugszeit30`. Nachlauf nach dem Review zu PR #1223 (Option `--def` für `uebersendungNach252e` und `uebersendung252e`, Verzeichnis `~/scratch/mut/eo/Vollzug252ar`): zwei Überlebende des ersten Nachlaufs (vertauschte Lesarten) getötet mit den Lesarten einzeln in `uebersendung252e_neben_49`; zweiter Nachlauf 21 Mutanten, 16 gültig, 15 getötet, 1 überlebt, 5 ungültig. Der Überlebende ist gleichwertig (negiertes ‚anderes Verfahren‘ in der Lesart des Wortlauts, die es nicht liest).

## Nicht modelliert

* @nicht-modelliert p252d/abs2/satz4: Anmerkung des RIS (Abs 3 aufgehoben durch BGBl. I Nr. 31/2003), kein Normtext.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 252a, 252b, 252c, 252d, 252e EO | `bedacht252a_neben_30`, `weitereVersuche252b_wie_48`, `ergebnislos252e_mit_20`, `bericht252d_neben_25d`, `berichtsfrist252d_wie_25d`, `berichtsfrist252d_feiertag`, `bewilligung252e_beispiele`, `vollzug252e_beispiele`, `uebersendung252e_neben_49`

namespace AustrianLawLean.EO.Vollzug252a

open AustrianLawLean.Grundlagen (Datum Uhrzeit)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (beide5b)
open AustrianLawLean.EO.Fahrnis249 (Vollzieher249b regel249b fristen249b Sperre249)

/-! ## Vollzugszeit, weitere Versuche, Dauer des Vollzugs (§§ 252a bis 252c) -/

/-- **§ 252a mit § 249b Abs 1:** Hat der, der vollzieht, bei der Festlegung der Vollzugszeit darauf Bedacht zu nehmen, wann der Verpflichtete am wahrscheinlichsten anzutreffen ist? Für das Vollstreckungsorgan `besteht` (‚insbesondere‘: ein Gesichtspunkt unter anderen); für den, der vollzieht, über `Fahrnis249.regel249b`. Ob die gewählte Zeit zulässig ist, sagt § 30 (`Mitwirkung27a.vollzugszeit30`), nicht § 252a.
    * @key p252a/t1 -/
def bedacht252a (v : Vollzieher249b) : Ausgang :=
  regel249b v .besteht

/-- **§ 252b mit § 249b Abs 1:** Ist ein weiterer Vollzugsversuch durchzuführen? Konnte der Vollzugsort beim Versuch nicht betreten werden (Tatsache) und ist nicht auszuschließen, dass sich der Verpflichtete oder Vermögen dort befindet (Wertung), sind ‚zwei weitere Versuche‘ durchzuführen: nach einem oder zwei solchen Versuchen `besteht`, danach sagt § 252b nichts. Konnte der Ort betreten werden, ebenso. Ohne Versuch (null Versuche): `none`.
    * @key p252b/t1 -/
def weitereVersuche252b (v : Vollzieher249b) (nichtBetretbar : Bool) (nichtAuszuschliessen : Wertung) (bisherigeVersuche : Nat) : Option Ausgang :=
  if bisherigeVersuche = 0 then none
  else if !nichtBetretbar then some .nichtGeregelt
  else if bisherigeVersuche ≤ 2 then some (regel249b v (folgeWenn nichtAuszuschliessen))
  else some .nichtGeregelt

/-- **§ 252c:** Sind Vollzüge erfolgversprechend? ‚insbesondere‘, wenn Zahlung auch nur eines Teils der betriebenen Forderung zu erwarten ist (Wertung); sonst nach den übrigen Umständen (Wertung).
    * @key p252c/t1 -/
def erfolgversprechend252c (teilzahlungZuErwarten sonstErfolgversprechend : Wertung) : Wertung :=
  Wertung.oder teilzahlungZuErwarten sonstErfolgversprechend

/-- **§ 252c mit § 249b Abs 1:** Hat der, der vollzieht, (weitere) Vollzüge durchzuführen? ‚solange sie erfolgversprechend sind‘ (`erfolgversprechend252c`): `besteht`; sonst sagt § 252c nichts. Für den, der vollzieht, über `Fahrnis249.regel249b`.
    * @key p252c/t1 -/
def vollzuege252c (v : Vollzieher249b) (erfolgversprechend : Wertung) : Ausgang :=
  regel249b v (folgeWenn erfolgversprechend)

/-! ## Ergebnislos und erfolgversprechend (§ 252e Abs 3 und 4) -/

/-- **§ 252e Abs 3:** Ist der Vollzugsversuch ergebnislos? Wenn keine pfändbaren Gegenstände vorgefunden wurden (Tatsache) und weitere Vollzugsversuche nicht erfolgversprechend sind (Wertung, etwa `erfolgversprechend252e`). Gleich lautet § 252d Abs 1 Z 3.
    * @key p252e/abs3 -/
def ergebnislos252e (keinePfaendbaren : Bool) (weitereErfolgversprechend : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool keinePfaendbaren) (Wertung.nicht weitereErfolgversprechend)

/-- **§ 252e Abs 4:** Ist ein Vollzugsversuch erfolgversprechend? ‚insbesondere‘, wenn der Gläubiger einen neuen Vollzugsort bekanntgibt (Tatsache, Z 1), glaubhaft macht, dass zwischenzeitig pfändbare Gegenstände vorhanden sind (Wertung, Z 2), oder die Voraussetzungen zur Aufnahme eines Vermögensverzeichnisses nach § 47 vorliegen (Ausgang, etwa `Vermoegensverzeichnis47.pflicht47`, über `Vollzug16.alsWertung18`; Z 3); sonst nach den übrigen Umständen (Wertung).
    * @key p252e/abs4/satz1
    * @key p252e/abs4/z1
    * @key p252e/abs4/z2
    * @key p252e/abs4/z3 -/
def erfolgversprechend252e (neuerVollzugsort : Bool) (glaubhaftVorhanden : Wertung) (verzeichnis47 : Ausgang) (sonst : Wertung) : Wertung :=
  Wertung.oder (Wertung.ofBool neuerVollzugsort)
    (Wertung.oder glaubhaftVorhanden (Wertung.oder (Vollzug16.alsWertung18 verzeichnis47) sonst))

/-! ## Berichte (§ 252d) -/

/-- **§ 252d Abs 1 Z 1 bis 5:** Liegt ein Anlass zum Bericht vor? Die Forderung ist bezahlt (Z 1), kein Vollzugsort konnte erhoben werden (Z 2), der Vollzug ist ergebnislos (Z 3, Wertung, wie `ergebnislos252e`), das Verkaufsverfahren ist abgeschlossen (Z 4), das Gericht begehrt den Bericht (Z 5); außer Z 3 Tatsachen.
    * @key p252d/abs1/z1
    * @key p252d/abs1/z2
    * @key p252d/abs1/z3
    * @key p252d/abs1/z4
    * @key p252d/abs1/z5 -/
def anlass252d (bezahlt keinVollzugsort : Bool) (ergebnislos : Wertung) (verkaufAbgeschlossen gerichtBegehrt : Bool) : Wertung :=
  Wertung.oder (Wertung.ofBool bezahlt)
    (Wertung.oder (Wertung.ofBool keinVollzugsort)
      (Wertung.oder ergebnislos (Wertung.oder (Wertung.ofBool verkaufAbgeschlossen) (Wertung.ofBool gerichtBegehrt))))

/-- Wem berichtet wird (§ 252d Abs 1 Satz 1). -/
inductive Empfaenger252d where
  /-- Das Gericht. -/
  | gericht
  /-- Der Verpflichtete. -/
  | verpflichteter
  /-- Der betreibende Gläubiger. -/
  | betreibenderGlaeubiger
  /-- Ein anderer. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 252d Abs 1 Satz 1 mit § 249b Abs 1:** Hat der, der vollzieht, dem Empfänger zu berichten? Bei einem Anlass (`anlass252d`) dem Gericht, dem Verpflichteten und dem betreibenden Gläubiger: `besteht`; einem anderen gegenüber sagt § 252d nichts. Für den, der vollzieht, über `Fahrnis249.regel249b`.
    * @key p252d/abs1/satz1 -/
def bericht252d (v : Vollzieher249b) (anlass : Wertung) (e : Empfaenger252d) : Ausgang :=
  match e with
  | .sonstiger => .nichtGeregelt
  | _ => regel249b v (folgeWenn anlass)

/-- **§ 252d Abs 2 Satz 1 bis 3:** Wann endet die Frist für den Bericht über den Stand des Verfahrens (der wievielte monatliche Bericht danach: null für den ersten)? ‚spätestens vier Monate nach Erhalt des Vollzugsauftrags‘ (`Datum.plusMonate`, Ende am freien Tag offen wie `Vollzugsort25b.berichtsfristEnde25d`). Wurden innerhalb dieser Frist dem Gläubiger der Vollzug der Pfändung mitgeteilt und dem Gericht das Protokoll vorgelegt (Tage), sechs Monate; ist offen, ob beides in der Frist geschah, reicht das Ende vom frühesten der vier bis zum spätesten der sechs Monate. Danach monatlich. Mitteilung oder Vorlage vor dem Erhalt: `none`.
    * @key p252d/abs2/satz1
    * @key p252d/abs2/satz2
    * @key p252d/abs2/satz3 -/
def berichtsfrist252d (k : Fristkalender) (erhalt : KalenderTag) (mitteilung vorlage : Option KalenderTag) (n : Nat) : Option Ende :=
  let vier := Bewilligung7.rahmen7 .keine .zpo126 k (Datum.plusMonate erhalt.val 4).toTag
  let nach (m : Nat) : Ende := Bewilligung7.rahmen7 .keine .zpo126 k (Datum.plusMonate erhalt.val (m + n)).toTag
  let vorErhalt (t : Option KalenderTag) : Bool := match t with
    | some d => decide (d.val.toTag < erhalt.val.toTag)
    | none => false
  let inFrist (t : Option KalenderTag) : Wertung := match t with
    | some d => vier.rechtzeitig d.val.toTag
    | none => .nein
  if vorErhalt mitteilung || vorErhalt vorlage then none
  else match Wertung.und (inFrist mitteilung) (inFrist vorlage) with
    | .ja => some (nach 6)
    | .nein => some (nach 4)
    | .offen => some (Ende.aus (nach 4).frueh (nach 6).spaet)

/-- **§ 252d Abs 2 mit § 249b Abs 3:** Darf der, der vollzieht, die Berichtsfristen überschreiten? Für eine Person nach § 24 Abs 1 nicht (‚spätestens‘: `ausgeschlossen`, über `Fahrnis249.regel249b`); der Verwalter ‚kann gesetzliche Fristen überschreiten‘ (`Fahrnis249.fristen249b`): `besteht`.
    * @key p252d/abs2/satz1 -/
def ueberschreiten252d (v : Vollzieher249b) : Ausgang :=
  match v with
  | .organ .. => regel249b v .ausgeschlossen
  | .verwalter _ => fristen249b .gesetzlich true

/-! ## Neuerlicher Vollzug nach ergebnislosem Versuch (§ 252e Abs 1 und 2) -/

/-- **§ 252e Abs 1 und Abs 2 Satz 2:** Ende der sechs Monate nach dem ergebnislosen Vollzugsversuch (`Datum.plusMonate`); eine Sperre, die an einem freien Tag nicht rückt (`Fristart78.Art78.zeitablauf`).
    * @key p252e/abs1 -/
def sechsMonate252e (k : Fristkalender) (versuch : KalenderTag) : Ende :=
  Fristart78.ende78 .zeitablauf k (Datum.plusMonate versuch.val 6).toTag

/-- Welcher Tag ‚vor Ablauf von sechs Monaten‘ liegen muss (§ 252e Abs 1). -/
inductive Lesart252e where
  /-- Der Tag des Antrags (so die Fassung bis 30. 6. 2021: ‚darf … nur dann gestellt werden‘). -/
  | antragstag
  /-- Der Tag der Entscheidung (‚ist … nur zu bewilligen‘). -/
  | entscheidungstag
  deriving DecidableEq, Repr

/-- Der letzte ergebnislose Vollzugsversuch: sein Tag und ob er in einem anderen Exekutionsverfahren gegen den Verpflichteten stattfand (Tatsachen, § 252e Abs 1 und Abs 2 Satz 1). -/
structure Versuch252e where
  /-- Der Tag des Versuchs. -/
  tag : KalenderTag
  /-- In einem anderen Exekutionsverfahren. -/
  anderesVerfahren : Bool
  deriving DecidableEq

/-- **§ 252e Abs 1 und Abs 2 Satz 1 (je Lesart):** Ist der Antrag (auf Exekutionsbewilligung oder neuerlichen Vollzug) zu bewilligen? Ohne ergebnislosen Versuch oder wenn der Verpflichtete ein Unternehmen betreibt (Tatsache), sagt § 252e nichts. Fand der Versuch in einem anderen Verfahren statt, ist zu bewilligen (Abs 2 Satz 1: `besteht`). Sonst ‚vor Ablauf von sechs Monaten … nur …, wenn der betreibende Gläubiger glaubhaft macht, dass ein neuerlicher Vollzugsversuch erfolgversprechend ist‘ (Wertung, notwendige Bedingung über `Mitwirkung27a.nurWenn27a`); der maßgebliche Tag je Lesart. Antrag vor dem Versuch oder Entscheidung vor dem Antrag: `none`.
    * @key p252e/abs1
    * @key p252e/abs2/satz1 -/
def bewilligungNach252e (l : Lesart252e) (k : Fristkalender) (unternehmen : Bool) (versuch : Option Versuch252e) (antrag entscheidung : KalenderTag)
    (glaubhaft : Wertung) : Option Ausgang :=
  match versuch with
  | none => some .nichtGeregelt
  | some v =>
    if antrag.val.toTag < v.tag.val.toTag || entscheidung.val.toTag < antrag.val.toTag then none
    else if unternehmen then some .nichtGeregelt
    else if v.anderesVerfahren then some .besteht
    else
      let t := match l with
        | .antragstag => antrag
        | .entscheidungstag => entscheidung
      some (Mitwirkung27a.nurWenn27a ((sechsMonate252e k v.tag).rechtzeitig t.val.toTag) glaubhaft)

/-- **§ 252e Abs 1 und Abs 2 Satz 1 (beide Lesarten):** Ist der Antrag zu bewilligen? Gleich, dann dieser Ausgang; sonst `offen`; `none` wie dort.
    * @key p252e/abs1 -/
def bewilligung252e (k : Fristkalender) (unternehmen : Bool) (versuch : Option Versuch252e) (antrag entscheidung : KalenderTag) (glaubhaft : Wertung) :
    Option Ausgang :=
  match bewilligungNach252e .antragstag k unternehmen versuch antrag entscheidung glaubhaft,
    bewilligungNach252e .entscheidungstag k unternehmen versuch antrag entscheidung glaubhaft with
  | some a, some b => some (beide5b a b)
  | _, _ => none

/-- **§ 252e Abs 2 Satz 2 mit § 249b (je Lesart der Sperrfrist):** Darf der, der vollzieht, an dem Tag vollziehen, wenn der letzte ergebnislose Versuch in einem anderen Verfahren stattfand? ‚erst sechs Monate nach dem letzten ergebnislosen Vollzugsversuch …, wenn nicht ein früherer Vollzugsversuch erfolgversprechend ist‘ (Wertung): bis zum Ende der sechs Monate notwendige Bedingung (`Mitwirkung27a.nurWenn27a`). Für eine Person nach § 24 Abs 1 und für den Verwalter, wenn die Wartezeit keine Sperrfrist ist, über `Fahrnis249.regel249b`; ist sie eine Sperrfrist, ist der Verwalter befreit (`Fahrnis249.fristen249b`). Versuch im selben Verfahren, ohne Versuch oder bei einem Unternehmen sagt Satz 2 nichts. Tag vor dem Versuch: `none`.
    * @key p252e/abs2/satz2 -/
def vollzugNach252e (l : Sperre249) (v : Vollzieher249b) (k : Fristkalender) (unternehmen : Bool) (versuch : Option Versuch252e) (tag : KalenderTag)
    (frueherErfolgversprechend : Wertung) : Option Ausgang :=
  match versuch with
  | none => some .nichtGeregelt
  | some w =>
    if tag.val.toTag < w.tag.val.toTag then none
    else if unternehmen || !w.anderesVerfahren then some .nichtGeregelt
    else
      let x := Mitwirkung27a.nurWenn27a ((sechsMonate252e k w.tag).rechtzeitig tag.val.toTag) frueherErfolgversprechend
      match v, l with
      | .verwalter _, .sperrfrist => some (if fristen249b .sperrfrist true = .besteht then .nichtGeregelt else regel249b v x)
      | _, _ => some (regel249b v x)

/-- **§ 252e Abs 2 Satz 2 (beide Lesarten der Sperrfrist):** Darf der, der vollzieht, an dem Tag vollziehen? Gleich, dann dieser Ausgang; sonst `offen`; `none` wie dort.
    * @key p252e/abs2/satz2 -/
def vollzug252e (v : Vollzieher249b) (k : Fristkalender) (unternehmen : Bool) (versuch : Option Versuch252e) (tag : KalenderTag)
    (frueherErfolgversprechend : Wertung) : Option Ausgang :=
  match vollzugNach252e .sperrfrist v k unternehmen versuch tag frueherErfolgversprechend,
    vollzugNach252e .keineSperrfrist v k unternehmen versuch tag frueherErfolgversprechend with
  | some a, some b => some (beide5b a b)
  | _, _ => none

/-- Für welche Fälle Satz 3 des § 252e Abs 2 gilt (Wortlautfrage, keine Voreinstellung). -/
inductive Bezug252e where
  /-- Nach dem Wortlaut des Satzes 3: immer, wenn die Sperrfrist des § 49 läuft; einen Fall nennt der Satz nicht. -/
  | wortlaut
  /-- Nach der Stellung im Abs 2: nur im Fall des Abs 2 (ergebnisloser Versuch in einem anderen Verfahren). -/
  | stellungAbs2
  deriving DecidableEq, Repr

/-- **§ 252e Abs 2 Satz 3 (je Lesart):** Ist dem betreibenden Gläubiger eine Ausfertigung des zuletzt abgegebenen Vermögensverzeichnisses zu übersenden? Wenn ein Verzeichnis abgegeben wurde (Tag) und die Sperrfrist des § 49 am Tag noch nicht abgelaufen ist (nicht mehr als ein Jahr seit der Abgabe, `Exekutionspaket19.mehrAlsEinJahr49`): `besteht`; in der Lesart `Bezug252e.stellungAbs2` nur, wenn der Versuch in einem anderen Verfahren stattfand (Tatsache). Sonst sagt Satz 3 nichts. Tag vor der Abgabe: `none`.
    * @key p252e/abs2/satz3 -/
def uebersendungNach252e (l : Bezug252e) (anderesVerfahren : Bool) (abgabe : Option KalenderTag) (tag : KalenderTag) : Option Ausgang :=
  match abgabe with
  | none => some .nichtGeregelt
  | some a =>
    if tag.val.toTag < a.val.toTag then none
    else if (l == .wortlaut || anderesVerfahren) && !Exekutionspaket19.mehrAlsEinJahr49 a tag then some .besteht
    else some .nichtGeregelt

/-- **§ 252e Abs 2 Satz 3 (beide Lesarten):** Ist das Verzeichnis zu übersenden? Stimmen die Lesarten des `Bezug252e` überein, deren Ergebnis; sonst `offen`.
    * @key p252e/abs2/satz3 -/
def uebersendung252e (anderesVerfahren : Bool) (abgabe : Option KalenderTag) (tag : KalenderTag) : Option Ausgang :=
  match uebersendungNach252e .wortlaut anderesVerfahren abgabe tag, uebersendungNach252e .stellungAbs2 anderesVerfahren abgabe tag with
  | some x, some y => some (if x = y then x else .offen)
  | _, _ => none

/-- **§ 252e Abs 2 Satz 4:** Ist der betreibende Gläubiger von der Nichtdurchführung des Vollzugsversuchs zu verständigen? Wenn der Vollzug nach Satz 2 ausgeschlossen ist (`vollzug252e`): `besteht`; ist das offen, `offen`; sonst sagt Satz 4 nichts.
    * @key p252e/abs2/satz4 -/
def verstaendigung252e (vollzug : Ausgang) : Ausgang :=
  match vollzug with
  | .ausgeschlossen => .besteht
  | .offen => .offen
  | _ => .nichtGeregelt

/-! ## Sätze -/

/-- **§ 252a neben § 30:** Die Pflicht, auf die beste Zeit Bedacht zu nehmen, besteht für den Gerichtsvollzieher und den Verwalter immer; ob die Zeit zulässig ist, sagt § 30: am Sonntag, 13. Dezember 2026, ohne Dringlichkeit ausgeschlossen. -/
theorem bedacht252a_neben_30 :
    bedacht252a (.organ .gerichtsvollzieher .nein .nein) = .besteht ∧ bedacht252a (.verwalter .nein) = .besteht ∧
    bedacht252a (.organ .keinGerichtsbediensteter .nein .nein) = .nichtGeregelt ∧
    Mitwirkung27a.vollzugszeit30 (argKalender .offen) ⟨kt 2026 12 13, Uhrzeit.um 10 0⟩ .nein none = some .ausgeschlossen := by decide +kernel

/-- **§ 252b wie § 48 Abs 1 Satz 3 (für alle Zahlen von Versuchen ab eins):** Ist der Ort nicht betretbar und der Verpflichtete dort nicht auszuschließen, zählt § 252b die weiteren Versuche wie § 48 Abs 1 Satz 3 die Vorführung (`Vermoegensverzeichnis47.weitererVersuch48`). -/
theorem weitereVersuche252b_wie_48 (w g : Wertung) (n : Nat) (h : 0 < n) :
    weitereVersuche252b (.organ .gerichtsvollzieher w g) true .ja n = some (Vermoegensverzeichnis47.weitererVersuch48 n) := by
  have hn : n ≠ 0 := by omega
  by_cases h2 : n ≤ 2 <;> simp [weitereVersuche252b, Vermoegensverzeichnis47.weitererVersuch48, hn, h2, regel249b,
    Mitwirkung27a.alsOrgan27a, Vollstreckungsorgan24.vollstreckungsorgan24, folgeWenn]

/-- **§ 252b:** Grenzen: nach dem zweiten Versuch noch einer, nach dem dritten keiner; betretbarer Ort oder ausgeschlossene Anwesenheit: nichts; ohne Versuch `none`. -/
theorem weitereVersuche252b_beispiele :
    weitereVersuche252b (.verwalter .nein) true .ja 2 = some .besteht ∧
    weitereVersuche252b (.verwalter .nein) true .ja 3 = some .nichtGeregelt ∧
    weitereVersuche252b (.verwalter .nein) false .ja 1 = some .nichtGeregelt ∧
    weitereVersuche252b (.verwalter .nein) true .nein 1 = some .nichtGeregelt ∧
    weitereVersuche252b (.verwalter .nein) true .offen 1 = some .offen ∧
    weitereVersuche252b (.verwalter .nein) true .ja 0 = none := by decide

/-- **§ 252c und § 252e Abs 3 und 4:** Eine erwartete Teilzahlung macht Vollzüge erfolgversprechend; ein neuer Vollzugsort, glaubhaft gemachte Gegenstände oder die Voraussetzungen des § 47 machen einen Versuch erfolgversprechend, der Versuch ist dann nicht ergebnislos. -/
theorem erfolgversprechend252_beispiele :
    vollzuege252c (.organ .gerichtsvollzieher .nein .nein) (erfolgversprechend252c .ja .nein) = .besteht ∧
    vollzuege252c (.organ .gerichtsvollzieher .nein .nein) (erfolgversprechend252c .nein .ja) = .besteht ∧
    vollzuege252c (.organ .gerichtsvollzieher .nein .nein) (erfolgversprechend252c .nein .nein) = .nichtGeregelt ∧
    erfolgversprechend252e true .nein .nichtGeregelt .nein = .ja ∧
    erfolgversprechend252e false .ja .nichtGeregelt .nein = .ja ∧
    erfolgversprechend252e false .nein .besteht .nein = .ja ∧
    erfolgversprechend252e false .nein .offen .nein = .offen ∧
    erfolgversprechend252e false .nein .nichtGeregelt .ja = .ja ∧
    erfolgversprechend252e false .nein .nichtGeregelt .nein = .nein ∧
    ergebnislos252e true (erfolgversprechend252e false .nein .nichtGeregelt .nein) = .ja ∧
    ergebnislos252e true (erfolgversprechend252e true .nein .nichtGeregelt .nein) = .nein ∧
    ergebnislos252e false .nein = .nein := by decide

/-- **§ 252e Abs 3 mit § 20 Abs 2 (für alle Kapitale bis 10 000 Euro):** Ist der Fahrnisvollzug im Paket ergebnislos, steht § 20 Abs 2 dem erweiterten Paket nicht entgegen; fand der Vollzug pfändbare Gegenstände, schließt § 20 Abs 2 es aus (`Exekutionspaket19.bewilligung20`). -/
theorem ergebnislos252e_mit_20 (kapital : Nat) (h0 : 0 < kapital) (h : kapital ≤ 1000000) (w : Wertung) :
    Exekutionspaket19.bewilligung20 kapital (ergebnislos252e true .nein) = some .nichtGeregelt ∧
    Exekutionspaket19.bewilligung20 kapital (ergebnislos252e false w) = some .ausgeschlossen := by
  have hk : kapital ≠ 0 := by omega
  cases w <;> simp [Exekutionspaket19.bewilligung20, Exekutionspaket19.grenze20, hk, h, ergebnislos252e, Wertung.und, Wertung.nicht,
    Wertung.ofBool, notwendigeBedingung]

/-- **§ 252d Abs 1 neben § 25d:** Konnte kein Vollzugsort erhoben werden, ist auch dem Verpflichteten zu berichten; über Hindernisse nennt § 25d den Verpflichteten nicht (`Vollzugsort25b.berichtAn25d`). Ohne Anlass sagt § 252d nichts; der Verwalter berichtet wie das Organ. -/
theorem bericht252d_neben_25d :
    bericht252d (.organ .gerichtsvollzieher .nein .nein) (anlass252d false true .nein false false) .verpflichteter = .besteht ∧
    Vollzugsort25b.berichtAn25d .hindernisse .verpflichteter = .nichtGeregelt ∧
    bericht252d (.organ .gerichtsvollzieher .nein .nein) (anlass252d false false .nein false false) .gericht = .nichtGeregelt ∧
    bericht252d (.verwalter .nein) (anlass252d true false .nein false false) .betreibenderGlaeubiger = .besteht ∧
    bericht252d (.verwalter .nein) (anlass252d false false .ja false false) .gericht = .besteht ∧
    bericht252d (.verwalter .nein) (anlass252d false false .nein true false) .gericht = .besteht ∧
    bericht252d (.verwalter .nein) (anlass252d false false .nein false true) .gericht = .besteht ∧
    bericht252d (.verwalter .nein) (anlass252d false false .offen false false) .gericht = .offen ∧
    bericht252d (.verwalter .nein) (anlass252d true false .nein false false) .sonstiger = .nichtGeregelt := by decide

/-- **§ 252d Abs 2 wie § 25d (für alle Kalender und Tage):** Ohne Mitteilung und Vorlage ist der erste Bericht über den Stand so spät fällig wie nach § 25d (`Vollzugsort25b.berichtsfristEnde25d`). -/
theorem berichtsfrist252d_wie_25d (k : Fristkalender) (erhalt : KalenderTag) :
    berichtsfrist252d k erhalt none none 0 = some (Vollzugsort25b.berichtsfristEnde25d k erhalt) := by
  simp [berichtsfrist252d, Vollzugsort25b.berichtsfristEnde25d, Wertung.und]

/-- **§ 252d Abs 2 (Feiertag):** Auftrag erhalten am 8. August 2026: vier Monate enden am Feiertag 8. Dezember, mit § 126 Abs 2 ZPO am 9. Dezember. Mitteilung am 1. Oktober und Vorlage am 2. Oktober: sechs Monate (8. Februar 2027). Vorlage erst am 9. Dezember: ob in der Frist, ist offen, das Ende reicht vom 8. Dezember bis 8. Februar. Vorlage am 10. Dezember: vier Monate. Der nächste monatliche Bericht nach vier Monaten am 8. Jänner 2027. Mitteilung und Vorlage am Tag des Erhalts zählen, eine Mitteilung vor dem Erhalt ist unmöglich (`none`). -/
theorem berichtsfrist252d_feiertag :
    berichtsfrist252d (argKalender .offen) (kt 2026 8 8) none none 0 = some (.offen (kt 2026 12 8).val.toTag (kt 2026 12 9).val.toTag) ∧
    berichtsfrist252d (argKalender .offen) (kt 2026 8 8) (some (kt 2026 10 1)) (some (kt 2026 10 2)) 0 = some (.am (kt 2027 2 8).val.toTag) ∧
    berichtsfrist252d (argKalender .offen) (kt 2026 8 8) (some (kt 2026 10 1)) (some (kt 2026 12 9)) 0 =
      some (.offen (kt 2026 12 8).val.toTag (kt 2027 2 8).val.toTag) ∧
    berichtsfrist252d (argKalender .offen) (kt 2026 8 8) (some (kt 2026 10 1)) (some (kt 2026 12 10)) 0 =
      some (.offen (kt 2026 12 8).val.toTag (kt 2026 12 9).val.toTag) ∧
    berichtsfrist252d (argKalender .offen) (kt 2026 8 8) (some (kt 2026 10 1)) none 0 =
      some (.offen (kt 2026 12 8).val.toTag (kt 2026 12 9).val.toTag) ∧
    berichtsfrist252d (argKalender .offen) (kt 2026 8 8) none none 1 = some (.am (kt 2027 1 8).val.toTag) ∧
    berichtsfrist252d (argKalender .offen) (kt 2026 8 8) (some (kt 2026 8 8)) (some (kt 2026 8 8)) 0 = some (.am (kt 2027 2 8).val.toTag) ∧
    berichtsfrist252d (argKalender .offen) (kt 2026 8 8) (some (kt 2026 8 7)) none 0 = none := by decide +kernel

/-- **§ 252d Abs 2 mit § 249b Abs 3:** Der Gerichtsvollzieher darf die Berichtsfristen nicht überschreiten, der Verwalter schon. -/
theorem ueberschreiten252d_beispiele :
    ueberschreiten252d (.organ .gerichtsvollzieher .nein .nein) = .ausgeschlossen ∧ ueberschreiten252d (.verwalter .nein) = .besteht ∧
    ueberschreiten252d (.organ .keinGerichtsbediensteter .nein .nein) = .nichtGeregelt := by decide

/-- **§ 252e Abs 1 (Lesarten und Grenze):** Ergebnisloser Versuch am 8. Juni 2026; sechs Monate enden am Feiertag 8. Dezember und rücken nicht. Antrag am 7. Dezember ohne Glaubhaftmachung: nur nach dem Antragstag ausgeschlossen; entschieden am 10. Dezember nach dem Entscheidungstag nicht (zusammen `offen`). Antrag und Entscheidung am 7. Dezember: ausgeschlossen, mit Glaubhaftmachung nicht. Am 8. Dezember noch ausgeschlossen, ab 9. Dezember nicht mehr. Antrag am Tag des Versuchs: ausgeschlossen. Bei einem Unternehmen oder einem Versuch in einem anderen Verfahren sagt Abs 1 nichts oder ist zu bewilligen. -/
theorem bewilligung252e_beispiele :
    bewilligungNach252e .antragstag (argKalender .offen) false (some ⟨kt 2026 6 8, false⟩) (kt 2026 12 7) (kt 2026 12 10) .nein =
      some .ausgeschlossen ∧
    bewilligungNach252e .entscheidungstag (argKalender .offen) false (some ⟨kt 2026 6 8, false⟩) (kt 2026 12 7) (kt 2026 12 10) .nein =
      some .nichtGeregelt ∧
    bewilligung252e (argKalender .offen) false (some ⟨kt 2026 6 8, false⟩) (kt 2026 12 7) (kt 2026 12 10) .nein = some .offen ∧
    bewilligung252e (argKalender .offen) false (some ⟨kt 2026 6 8, false⟩) (kt 2026 12 7) (kt 2026 12 7) .nein = some .ausgeschlossen ∧
    bewilligung252e (argKalender .offen) false (some ⟨kt 2026 6 8, false⟩) (kt 2026 12 7) (kt 2026 12 7) .ja = some .nichtGeregelt ∧
    bewilligung252e (argKalender .offen) false (some ⟨kt 2026 6 8, false⟩) (kt 2026 12 8) (kt 2026 12 8) .nein = some .ausgeschlossen ∧
    bewilligung252e (argKalender .offen) false (some ⟨kt 2026 6 8, false⟩) (kt 2026 12 9) (kt 2026 12 9) .nein = some .nichtGeregelt ∧
    bewilligung252e (argKalender .offen) false (some ⟨kt 2026 6 8, false⟩) (kt 2026 12 10) (kt 2026 12 10) .nein = some .nichtGeregelt ∧
    bewilligung252e (argKalender .offen) true (some ⟨kt 2026 6 8, false⟩) (kt 2026 12 7) (kt 2026 12 7) .nein = some .nichtGeregelt ∧
    bewilligung252e (argKalender .offen) false (some ⟨kt 2026 6 8, true⟩) (kt 2026 12 7) (kt 2026 12 7) .nein = some .besteht ∧
    bewilligung252e (argKalender .offen) false none (kt 2026 12 7) (kt 2026 12 7) .nein = some .nichtGeregelt ∧
    bewilligung252e (argKalender .offen) false (some ⟨kt 2026 6 8, false⟩) (kt 2026 6 8) (kt 2026 6 8) .nein = some .ausgeschlossen ∧
    bewilligung252e (argKalender .offen) false (some ⟨kt 2026 6 8, false⟩) (kt 2026 6 7) (kt 2026 12 7) .nein = none ∧
    bewilligung252e (argKalender .offen) false (some ⟨kt 2026 6 8, false⟩) (kt 2026 12 7) (kt 2026 12 6) .nein = none := by
  decide +kernel

/-- **§ 252e Abs 2 Satz 2 und 4 mit § 249b:** Versuch in einem anderen Verfahren am 8. Juni 2026. Der Gerichtsvollzieher darf am 7. Dezember ohne erfolgversprechenden früheren Versuch nicht vollziehen (der Gläubiger ist zu verständigen), mit schon; am Feiertag 8. Dezember noch nicht, ab 9. Dezember darf er. Beim Verwalter hängt es davon ab, ob die Wartezeit eine Sperrfrist ist (`offen`). Am Tag des Versuchs selbst ausgeschlossen. Im selben Verfahren sagt Satz 2 nichts; Tag vor dem Versuch: `none`. -/
theorem vollzug252e_beispiele :
    vollzug252e (.organ .gerichtsvollzieher .nein .nein) (argKalender .offen) false (some ⟨kt 2026 6 8, true⟩) (kt 2026 12 7) .nein =
      some .ausgeschlossen ∧
    verstaendigung252e .ausgeschlossen = .besteht ∧ verstaendigung252e .offen = .offen ∧ verstaendigung252e .nichtGeregelt = .nichtGeregelt ∧
    vollzug252e (.organ .gerichtsvollzieher .nein .nein) (argKalender .offen) false (some ⟨kt 2026 6 8, true⟩) (kt 2026 12 7) .ja =
      some .nichtGeregelt ∧
    vollzug252e (.organ .gerichtsvollzieher .nein .nein) (argKalender .offen) false (some ⟨kt 2026 6 8, true⟩) (kt 2026 12 8) .nein =
      some .ausgeschlossen ∧
    vollzug252e (.organ .gerichtsvollzieher .nein .nein) (argKalender .offen) false (some ⟨kt 2026 6 8, true⟩) (kt 2026 12 9) .nein =
      some .nichtGeregelt ∧
    vollzug252e (.organ .gerichtsvollzieher .nein .nein) (argKalender .offen) false (some ⟨kt 2026 6 8, true⟩) (kt 2026 12 10) .nein =
      some .nichtGeregelt ∧
    vollzugNach252e .sperrfrist (.verwalter .nein) (argKalender .offen) false (some ⟨kt 2026 6 8, true⟩) (kt 2026 12 7) .nein =
      some .nichtGeregelt ∧
    vollzugNach252e .keineSperrfrist (.verwalter .nein) (argKalender .offen) false (some ⟨kt 2026 6 8, true⟩) (kt 2026 12 7) .nein =
      some .ausgeschlossen ∧
    vollzug252e (.verwalter .nein) (argKalender .offen) false (some ⟨kt 2026 6 8, true⟩) (kt 2026 12 7) .nein = some .offen ∧
    vollzug252e (.organ .gerichtsvollzieher .nein .nein) (argKalender .offen) false (some ⟨kt 2026 6 8, false⟩) (kt 2026 12 7) .nein =
      some .nichtGeregelt ∧
    vollzug252e (.organ .gerichtsvollzieher .nein .nein) (argKalender .offen) true (some ⟨kt 2026 6 8, true⟩) (kt 2026 12 7) .nein =
      some .nichtGeregelt ∧
    vollzug252e (.organ .gerichtsvollzieher .nein .nein) (argKalender .offen) false none (kt 2026 12 7) .nein = some .nichtGeregelt ∧
    vollzug252e (.organ .gerichtsvollzieher .nein .nein) (argKalender .offen) false (some ⟨kt 2026 6 8, true⟩) (kt 2026 6 8) .nein =
      some .ausgeschlossen ∧
    vollzug252e (.organ .gerichtsvollzieher .nein .nein) (argKalender .offen) false (some ⟨kt 2026 6 8, true⟩) (kt 2026 6 7) .nein =
      none := by decide +kernel

/-- **§ 252e Abs 2 Satz 3 neben § 49 Abs 2:** Verzeichnis abgegeben am 10. Dezember 2025: bis 10. Dezember 2026 ist es dem Gläubiger zu übersenden, ab 11. Dezember nicht mehr; am Tag der Abgabe selbst schon; war der Versuch nicht in einem anderen Verfahren, nach dem Wortlaut zu übersenden, nach der Stellung im Abs 2 nicht geregelt, zusammen `offen` (`Bezug252e`). § 49 Abs 2 verlangt zusätzlich die Voraussetzungen des § 47 (`Vermoegensverzeichnis47.uebersendung49`): ohne sie keine Übersendung, nach § 252e schon. -/
theorem uebersendung252e_neben_49 :
    uebersendung252e true (some (kt 2025 12 10)) (kt 2026 12 10) = some .besteht ∧
    uebersendung252e true (some (kt 2025 12 10)) (kt 2026 12 11) = some .nichtGeregelt ∧
    uebersendung252e false (some (kt 2025 12 10)) (kt 2026 12 10) = some .offen ∧
    uebersendungNach252e .wortlaut false (some (kt 2025 12 10)) (kt 2026 12 10) = some .besteht ∧
    uebersendungNach252e .stellungAbs2 false (some (kt 2025 12 10)) (kt 2026 12 10) = some .nichtGeregelt ∧
    uebersendung252e true none (kt 2026 12 10) = some .nichtGeregelt ∧
    uebersendung252e true (some (kt 2025 12 10)) (kt 2025 12 10) = some .besteht ∧
    uebersendung252e true (some (kt 2025 12 10)) (kt 2025 12 9) = none ∧
    Vermoegensverzeichnis47.uebersendung49 .nichtGeregelt .ausgeschlossen = .nichtGeregelt := by decide +kernel

/-- **§ 252e Abs 2 Satz 3 (für alle Eingaben):** Die Lesarten des `Bezug252e` weichen genau dann ab, wenn der Versuch nicht in einem anderen Verfahren stattfand und die Sperrfrist des § 49 läuft; im Fall des Abs 2 rechnen beide gleich, und `uebersendung252e` gibt dann deren Ergebnis. -/
theorem uebersendung252e_lesarten (av : Bool) (abgabe : Option KalenderTag) (tag : KalenderTag) :
    uebersendungNach252e .wortlaut true abgabe tag = uebersendungNach252e .stellungAbs2 true abgabe tag ∧
    uebersendung252e true abgabe tag = uebersendungNach252e .wortlaut true abgabe tag ∧
    (uebersendungNach252e .wortlaut av abgabe tag ≠ uebersendungNach252e .stellungAbs2 av abgabe tag ↔
      av = false ∧ ∃ a, abgabe = some a ∧ a.val.toTag ≤ tag.val.toTag ∧ Exekutionspaket19.mehrAlsEinJahr49 a tag = false) := by
  cases abgabe with
  | none => simp [uebersendungNach252e, uebersendung252e]
  | some a =>
    by_cases h : tag.val.toTag < a.val.toTag
    · simp [uebersendungNach252e, uebersendung252e, h]
      intro _ h2; omega
    · cases hm : Exekutionspaket19.mehrAlsEinJahr49 a tag <;> cases av <;>
        simp [uebersendungNach252e, uebersendung252e, h, hm] <;> omega

end AustrianLawLean.EO.Vollzug252a
