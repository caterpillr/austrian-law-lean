import AustrianLawLean.AHG.Haftung
import AustrianLawLean.StEG.Anspruch
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Haftentschädigung nach dem StEG 2005: Verjährung, Aufforderung, Wiederaufnahme, Rückersatz (§§ 7, 8, 9, 11, 12 StEG)

Fassung: RIS, geltende Fassung am 13. Dezember 2026, CC BY 4.0. Strafrechtliches Entschädigungsgesetz 2005 (Gesetzesnummer 20003749):
§ 7 (`NOR40057730`), § 8 (`NOR40057731`), § 9 (`NOR40057732`), § 11 (`NOR40057734`), § 12 (`NOR40057735`). Keine kundgemachte künftige Fassung gefunden.

**Zeitschranke (§ 14 Abs 1):** Das Modell rechnet die Verjährung nur für einen Freiheitsentzug, der ab dem 1. Jänner 2005 begonnen hat (`StEG.Anspruch.regime`; diese Paragraphen hat das Budgetbegleitgesetz 2011 nicht geändert). Für früheren Beginn (auch für die Übergangsfälle des § 14 Abs 1 Z 1 und 2) gibt `klagefrist` `none`.

Zitate:
* **§ 7 Satz 1:** „Hat der Bund der geschädigten Person den Schaden ersetzt, so kann er von Personen, die als seine Organe gehandelt und den Schaden vorsätzlich oder grob fahrlässig verschuldet haben, Rückersatz begehren.“
* **§ 8 Abs 1:** „Ein Ersatzanspruch nach § 1 Abs. 1 verjährt in drei Jahren nach Ablauf des Tages, an dem der geschädigten Person die anspruchsbegründenden Voraussetzungen bekannt geworden sind, keinesfalls aber vor einem Jahr nach Rechtskraft der Entscheidung oder Verfügung, aus der der Ersatzanspruch abgeleitet wird. Sind der geschädigten Person diese Voraussetzungen nicht bekannt geworden oder ist der Schaden aus einer gerichtlich strafbaren Handlung entstanden, die nur vorsätzlich begangen werden kann und mit mehr als einjähriger Freiheitsstrafe bedroht ist, so verjährt ein solcher Ersatzanspruch erst in zehn Jahren nach der Festnahme oder der Anhaltung.“
* **§ 8 Abs 2:** „Die Verjährung wird durch eine Aufforderung gemäß § 9 für die dort bestimmte Frist oder, wenn die Aufforderung innerhalb dieser Frist beantwortet wird, bis zur Zustellung der Antwort an die geschädigte Person gehemmt. Gleiches gilt bei Wiederaufnahme eines Strafverfahrens zum Nachteil der geschädigten Person (§ 11) bis zur Rechtskraft der Entscheidung im wiederaufgenommenen Strafverfahren.“
* **§ 9 Abs 1:** „Die geschädigte Person soll den Bund, vertreten durch die Finanzprokuratur, zunächst schriftlich auffordern, ihr binnen drei Monaten eine Erklärung zukommen zu lassen, ob er den Ersatzanspruch anerkennt oder ganz oder zum Teil ablehnt.“
* **§ 9 Abs 2:** „Hat die geschädigte Person den Bund zur Anerkennung eines Anspruchs nicht oder nicht hinreichend deutlich aufgefordert oder die Klage vor Ablauf der Frist von drei Monaten erhoben oder den Anspruch erst im Lauf eines Rechtsstreits geltend gemacht, so steht dem Bund, soweit er den Ersatzanspruch anerkennt oder erfüllt, für die Dauer von drei Monaten ab Geltendmachung, längstens jedoch bis zum Schluss der mündlichen Streitverhandlung, Kostenersatz nach § 45 ZPO zu.“
* **§ 11 Abs 1 Satz 1 und 3:** „Wird ein Strafverfahren zum Nachteil der geschädigten Person wiederaufgenommen, so ist die Erklärung nach § 9 Abs. 1 oder die Zahlung einer anerkannten Entschädigung bis zur rechtskräftigen Beendigung des wiederaufgenommenen Strafverfahrens aufzuschieben.“ und „Vor Eintritt der Rechtskraft der Entscheidung im wiederaufgenommenen Strafverfahren kann der Entschädigungsanspruch nicht mit Klage geltend gemacht werden.“
* **§ 11 Abs 2:** „Nach Rechtskraft der Entscheidung im wiederaufgenommenen Strafverfahren sind die nach Abs. 1 aufgeschobenen Rechtshandlungen nachzuholen, das unterbrochene Gerichtsverfahren fortzusetzen oder bereits geleistete Entschädigungen zurückzufordern, sofern die geschädigte Person diese Beträge nicht gutgläubig verbraucht hat.“
* **§ 12 Abs 2:** „Die geschädigte Person kann einen Ersatzanspruch nach § 1 Abs. 1 gegen das Organ, das ihr den Schaden zufügte, im ordentlichen Rechtsweg nicht geltend machen.“

## Rechtsprechung

Abfrage `ris.py judikatur "StEG 2005 §8"` (Justiz, 2 Rechtssätze, im RIS gelesen); zu §§ 7, 9, 11 und 12 keine eigene Abfrage (Ergebnis der Abfrage zu § 8: RS0126070 nennt auch § 9 Abs 1).
* **OGH RS0126070** (ECLI:AT:OGH0002:2010:RS0126070): »§ 8 Abs 2 StEG 2005 regelt ebenso wie § 6 Abs 1 AHG eine Fortlaufhemmung. Diese wird durch die Antwort des Bundes auf das Aufforderungsschreiben (§ 9 Abs 1 StEG 2005) nur beendet, wenn die Antwort den Ersatzanspruch eindeutig (- ganz oder teilweise -) entweder anerkennt oder ablehnt. Ein ‚unpräjudizielles‘ Vergleichsanbot ist nicht ausreichend.« Ob eine Antwort eindeutig ist, ist im Modell eine Wertung (`Antwort.eindeutig`, Voreinstellung `offen`); eine nicht eindeutige Antwort wirkt wie keine (`nicht_eindeutig_wie_keine`).
* **OGH RS0126596** (ECLI:AT:OGH0002:2010:RS0126596): »Stellt der Europäische Gerichtshof für Menschenrechte (EGMR) die Konventionswidrigkeit einer Verurteilung zu einer Freiheitsstrafe durch ein österreichisches Gericht [...] fest, ist für die Verjährung des Entschädigungsanspruchs nach § 2 Abs 1 Z 3 StEG 2005 nicht auf die Kenntnis der Entscheidung des EGMR abzustellen. Der Anspruch verjährt in der Regel in 3 Jahren nach Ablauf des Tages, an dem der Geschädigte nach Wiederaufnahme oder Erneuerung des Verfahrens Kenntnis von der nachträglichen Einstellung des Verfahrens, von seinem Freispruch oder der Verhängung einer milderen Strafe oder vorbeugenden Maßnahme erhält [...]«. Das Modell nimmt `kenntnis` als gegebenes Datum; wann die »vollständige Kenntnis« eintritt, entscheidet der Aufrufer.

* **OGH 1 Ob 171/15a:** »Daher liegt erst mit Rechtskraft eines freisprechenden Erkenntnisses die Voraussetzung für einen Ersatzanspruch wegen ungerechtfertigter Haft nach § 2 Abs 1 Z 2 StEG 2005 vor, sodass (erst) mit diesem Zeitpunkt der Lauf der Verjährungsfrist nach § 8 Abs 1 Satz 1 StEG 2005 beginnt.« Bei ungerechtfertigter Haft trägt der Aufrufer als `kenntnis` also keinen Tag vor dieser Rechtskraft ein (geführt als Beisatz T1 zu RS0122965).

## Abweichungen vom AHG-Modell (`AHG.Haftung`, § 6 Abs 1 AHG)

| Frage | AHG-Modell | hier | Grund aus dem Wortlaut |
|---|---|---|---|
| Zehnjahresfrist | ersetzt drei Jahre und Mindestjahr | das spätere Ende | Die Sätze lauten fast gleich (‚erst nach zehn Jahren nach der Entstehung des Schadens‘ dort, „erst in zehn Jahren nach der Festnahme oder der Anhaltung“ hier); der Wortlaut trägt die Abweichung nicht. Hier liest das Modell „erst“ als Verlängerung, weil die Frist an die Festnahme und nicht an den Schaden anknüpft und sonst vor dem Mindestjahr enden könnte. |
| Hemmung und Mindestjahr | verlängert es immer | `offen` | „Die Verjährung wird … gehemmt“ (Abs 2) sagt nicht, ob auch „keinesfalls aber vor einem Jahr nach Rechtskraft“ (Abs 1) hinausgeschoben wird; der AHG-Text sagt es ebenso wenig. |
| Aufforderung zwischen den drei Jahren und dem Ende des Mindestjahrs | hemmt | `offen` | Derselbe Grund. |
| Tage der Aufforderungsfrist vor der Kenntnis | zählen | zählen nicht | Die Frist läuft erst „nach Ablauf des Tages“ der Kenntnis (Abs 1); was noch nicht läuft, wird nach dieser Lesart nicht verlängert. |
| Ende an einem freien Tag | keine Verschiebung (nicht modelliert) | Verschiebung | Der Wortlaut schweigt; die Verschiebung folgt der Rechtsprechung zu Verjährungsfristen (unten). |

Die Abweichungen sind Lesarten; welche zutrifft, ist nicht entschieden.

## Lesarten und Anwendungen (nicht im Wortlaut)

* **Beginn und Ende der Dreijahresfrist (Anwendung, die Jahresrechnung wie im AHG-Modell):** „in drei Jahren nach Ablauf des Tages“: Das rechnerische Ende ist der Tag, der drei Jahre nach dem Tag der Kenntnis dasselbe Datum trägt (`Grundlagen.Datum.plusJahre`). In anderen Punkten weicht das Modell vom AHG-Modell ab (nächster Abschnitt).
* **Ende auf einem freien Tag (Anwendung der Rechtsprechung zu Verjährungsfristen, nicht zum StEG ergangen):** Die Klage ist eine Handlung, die vor Fristablauf vorzunehmen ist. Für Verjährungsfristen steht Art 5 EuFrÜb (OGH 1 Ob 55/13i und 1 Ob 41/99g) neben der ausdehnenden Anwendung des § 903 Satz 3 ABGB durch den OGH (RS0017550; Nachweise im Kopf von `Grundlagen.Fristende`). Das Modell verschiebt deshalb das Ende, nach dem alle Tage der Hemmung eingerechnet sind; die Regel ist ein Parameter (`Regel.zivilrecht` in den Beispielen), die Feiertage und die offene Notifikation des Karfreitags kommen aus dem `Fristkalender`.
* **Zehnjahresfrist (Lesart):** Satz 2 sagt, der Anspruch verjähre dann „erst in zehn Jahren nach der Festnahme oder der Anhaltung“. Das Modell liest „erst“ als Verlängerung: Das Fristende ist das **spätere** von dem Ende nach Satz 1 (drei Jahre ab Kenntnis, mindestens ein Jahr nach Rechtskraft) und dem Ende zehn Jahre nach der Festnahme; die Zehnjahresfrist verkürzt also nie (`zehn_jahre_nie_kuerzer`). Der Wortlaut sagt nicht, ob Satz 2 das Mindestjahr nach Rechtskraft verdrängt; ein Rechtssatz dazu wurde nicht gefunden. Wer Satz 2 als eigene Frist anstelle von Satz 1 liest, kommt unter anderem dann auf ein früheres Ende, wenn die Rechtskraft mehr als neun Jahre oder die Kenntnis mehr als sieben Jahre nach der Festnahme eintritt (`beispiel_zehn_jahre_lesart`). Ist die Kenntnis nie eingetreten, setzt der Aufrufer `kenntnis` auf den Tag der Festnahme (die drei Jahre sind dann ohne Wirkung).
* **Beginn der Zehnjahresfrist (Lesart):** „nach der Festnahme oder der Anhaltung“ liest das Modell als Tag der Festnahme oder, bei einer Anhaltung ohne vorangegangene Festnahme, als deren Beginn; ob bei lang dauernder Anhaltung deren Ende maßgeblich sein könnte, sagt der Wortlaut nicht.
* **Hemmung nur vor Fristende (Anwendung):** Die Aufforderung wirkt nur, wenn sie spätestens am letzten Tag der (verschobenen) Frist ergeht, einschließlich der Verlängerung durch eine Wiederaufnahme zum Nachteil; eine abgelaufene Frist wird nicht wiederbelebt (OGH 1 Ob 8/02m zum AHG, als Analogie; der Wortlaut „gehemmt“ sagt es nicht).
* **Hemmung nur, soweit die Frist läuft (Lesart):** Tage der drei Monate, die vor der Kenntnis liegen, verlängern die Frist nicht (`aufforderung_vor_kenntnis`); wer die ganze Dauer anhängt, kommt auf ein späteres Ende.
* **Dauer der Hemmung (Anwendung):** „für die dort bestimmte Frist“ (drei Monate nach § 9 Abs 1) rechnet das Modell mit `AHG.Haftung.aufforderungsfristEnde` (Monatsfrist ab dem Tag der Aufforderung); bei einer eindeutigen Antwort innerhalb dieser Frist endet die Hemmung mit deren Zustellung.
* **Hemmung bei Wiederaufnahme (Anwendung):** Das Modell nimmt die Dauer als gegebene Zahl der Tage (`wiederaufnahmeTage`); der Aufrufer zählt nur Tage, die in die laufende Frist fallen (vor dem Ende der Dreijahresfrist; Tage, die erst in das Mindestjahr nach Rechtskraft fallen, bildet das Modell nicht ab). Wann die Hemmung beginnt, sagt § 8 Abs 2 Satz 2 nicht ausdrücklich.
* **Zusammentreffen beider Hemmungen (Anwendung):** Ein Tag ist nur einmal gehemmt: Der Aufrufer zählt in `wiederaufnahmeTage` nur Tage, die nicht schon in die Hemmung durch die Aufforderung fallen. Das Modell addiert beide.
* **Hemmung und Mindestjahr nach Rechtskraft (offene Lesart):** § 8 sagt nicht, ob die Hemmungstage auch das „keinesfalls aber vor einem Jahr nach Rechtskraft“ hinausschieben oder nur die Dreijahresfrist. Das Modell rechnet beides (`klagefrist`); dazwischen ist die Verjährung `offen` (`beispiel_mindestjahr_offen`).

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

* **„hinreichend deutlich“ (§ 9 Abs 2)** ist eine Wertung (`Aufforderung.hinreichendDeutlich`); ob überhaupt aufgefordert wurde, ist eine Tatsache (`Aufforderung.aufgefordert`). „soweit er den Ersatzanspruch anerkennt oder erfüllt“: Der Kostenersatz reicht nur so weit wie Anerkenntnis oder Erfüllung; das Modell sagt nur, ob es welchen gibt (`anerkanntOderErfuellt`). Feststehende Gründe schlagen offen: Hat die geschädigte Person vor Ablauf der drei Monate geklagt oder den Anspruch erst im Rechtsstreit geltend gemacht, steht der Kostenersatz bei Anerkenntnis fest, gleich was die Wertung ist (`klage_vor_frist_entscheidet`).
* **Eindeutigkeit der Antwort (§ 8 Abs 2, RS0126070)** ist eine Wertung; ist sie offen, liegt das Fristende zwischen dem mit und dem ohne Ende der Hemmung durch die Antwort (`klagefrist`).
* `KostenErgebnis` hat die Instanz `Verfeinerbar` (flach); `steg_kostenersatz_monoton` und `kostenersatz_exakt` sind bewiesen.

## Befunde

* **Fristende am freien Tag, in den Beispielen (`grenze_samstag`, `grenze_feiertag`):** Das Modell rechnet die Klagefrist über `Grundlagen.Fristende` (Voreinstellung der Beispiele: `Regel.zivilrecht`); eine Klage am nächsten Werktag ist rechtzeitig. Die Verschiebung macht das Ende nie früher (`klagefrist_nie_frueher`).
* **Die Aufforderung verkürzt die Klagefrist nie (`steg_aufforderung_verlaengert`)**, und bis ein Jahr nach Rechtskraft gilt der Anspruch nicht als verjährt, mit oder ohne Hemmung und Zehnjahresfrist (`rechtskraft_haelt_unverjaehrt`).
* **Ob eine Antwort die Hemmung beendet, hängt an ihrer Eindeutigkeit (`antwort_offen_beispiel`, RS0126070):** Ist sie offen, ist zwischen den beiden Fristenden auch die Verjährung offen.
* **Ob die Hemmung auch das Mindestjahr nach Rechtskraft verlängert, bleibt offen (`beispiel_mindestjahr_offen`).**
* **Grenzen des Befunds:** Die Sätze gelten für die Rechenregeln des Modells (Lesarten und Anwendungen oben), nicht als Aussage über jeden Einzelfall.

## Nicht modelliert

* Die Dauer des Kostenersatzes („für die Dauer von drei Monaten ab Geltendmachung, längstens jedoch bis zum Schluss der mündlichen Streitverhandlung“), die Höhe nach § 45 ZPO, die Verfahrenshilfe (§ 9 Abs 1 Satz 2), die Verordnung nach § 9 Abs 3.
* Die Verweise des § 7 Satz 2 auf §§ 3, 4, 5 und 6 Abs 2 AHG (Schranken und Verjährung des Rückersatzes: `befugt` heißt nur Befugnis dem Grunde nach) und des § 12 Abs 1 auf §§ 9, 10, 13, 14 AHG (die Rückersatzverjährung steht im `AHG.Haftung`-Modell nach § 6 Abs 2 AHG), die Zuständigkeit (§ 9 AHG), die Pflicht zur Verständigung der Finanzprokuratur (§ 11 Abs 1 Satz 2, Abs 3), der Aufschub von Erklärung und Zahlung (§ 11 Abs 1 Satz 1) und die Unterbrechung eines anhängigen Rechtsstreits (Satz 4).
* Ob das Ende der drei Monate des § 9 Abs 1 selbst auf den nächsten Werktag rückt (es bestimmt nur die Dauer der Hemmung; gerechnet wie im `AHG.Haftung`-Modell).
* Was „Verjährung“ im Streit bedeutet (Einwendung), das Verhältnis zu den allgemeinen Hemmungsgründen des ABGB, Zinsen.
* § 12 Abs 2 (kein Anspruch gegen das Organ im ordentlichen Rechtsweg) und sein Verhältnis zum Amtshaftungsgesetz (§ 1 Abs 2 StEG); § 2 Abs 2 (das schädigende Organ haftet nicht).
* Ob nach der Rechtskraft des wiederaufgenommenen Verfahrens überhaupt zurückzufordern ist (Ausgang des Verfahrens, § 11 Abs 2): `rueckforderungVoraussetzungenErfuellt` prüft nur den Verbrauch in gutem Glauben und die Verfahrenslage.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7, 8, 9, 11, 12 StEG; OGH RS0126070, RS0126596 | `rechtskraft_haelt_unverjaehrt`, `steg_aufforderung_verlaengert`, `grenze_samstag`

namespace AustrianLawLean.StEG.Verfahren

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.AHG.Haftung (aufforderungsfristEnde)
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.ABGB.Schadenersatz (Verschuldensgrad)

/-! ## Verjährung (§ 8) -/

/-- Die Antwort des Bundes auf das Aufforderungsschreiben (§ 8 Abs 2 Satz 1). -/
structure Antwort where
  /-- Tag der Zustellung an die geschädigte Person. -/
  zugestellt : Tag
  /-- Erkennt die Antwort den Anspruch eindeutig an oder lehnt sie ihn eindeutig ab (RS0126070)? -/
  eindeutig : Wertung := .offen

/-- Eingaben zur Verjährung eines Ersatzanspruchs nach § 8 StEG. Alle Felder sind Pflichtfelder ohne Voreinstellung. -/
structure Verjaehrung where
  /-- Tag, an dem der geschädigten Person die anspruchsbegründenden Voraussetzungen bekannt geworden sind (Abs 1 Satz 1); sind sie nie bekannt geworden, der Tag der Festnahme (Lesart, ohne Wirkung neben der Zehnjahresfrist). -/
  kenntnis : Datum
  /-- Tag der Festnahme oder, ohne Festnahme, des Beginns der Anhaltung (Abs 1 Satz 2, Lesart zum Beginn). -/
  festnahme : Datum
  /-- Abs 1 Satz 2: Die Voraussetzungen sind der geschädigten Person nicht bekannt geworden oder der Schaden ist aus einer nur vorsätzlich begehbaren, mit mehr als einjähriger Freiheitsstrafe bedrohten Handlung entstanden. -/
  zehnJahre : Bool
  /-- Tag der Rechtskraft der Entscheidung oder Verfügung, aus der der Ersatzanspruch abgeleitet wird, falls es eine gibt (Abs 1 Satz 1). -/
  rechtskraft : Option Datum
  /-- Tag, an dem die schriftliche Aufforderung nach § 9 Abs 1 dem Bund zugegangen ist, falls sie erging (Abs 2 Satz 1; dass es auf den Zugang ankommt, ist eine Lesart). Eine Antwort liegt nicht vor diesem Tag. -/
  aufforderung : Option Datum
  /-- Die Antwort des Bundes, falls eine zugestellt wurde. -/
  antwort : Option Antwort
  /-- Abs 2 Satz 2: Zahl der Tage innerhalb der laufenden Frist, die nicht schon durch die Aufforderung gehemmt sind und in denen ein Strafverfahren zum Nachteil der geschädigten Person wiederaufgenommen war (bis zur Rechtskraft), sonst 0. -/
  wiederaufnahmeTage : Nat

/-- § 8 Abs 1: Rechnerisches Ende der Frist selbst ohne Hemmung: drei Jahre ab Kenntnis (Satz 1), mit `zehnJahre` nicht vor zehn Jahren nach der Festnahme (Satz 2, Lesart oben). -/
def fristGrund (v : Verjaehrung) : Nat :=
  if v.zehnJahre then max (plusJahre v.kenntnis 3).toTag (plusJahre v.festnahme 10).toTag else (plusJahre v.kenntnis 3).toTag

/-- § 8 Abs 1 Satz 1: „keinesfalls aber vor einem Jahr nach Rechtskraft“; ohne Rechtskraft 0. -/
def fristBoden (v : Verjaehrung) : Nat :=
  match v.rechtskraft with
  | some r => (plusJahre r 1).toTag
  | none => 0

/-- § 8 Abs 1: Rechnerisches Ende ohne Hemmung, das spätere von `fristGrund` und `fristBoden`. -/
def fristEndeOhneHemmung (v : Verjaehrung) : Nat :=
  max (fristGrund v) (fristBoden v)

/-- § 8 Abs 2 Satz 1: Tag, bis zu dem die Aufforderung vom Tag `a` hemmt: Ende der drei Monate, bei einer eindeutigen Antwort (`eindeutig`) ihre Zustellung, falls sie früher liegt. -/
def hemmungEnde (v : Verjaehrung) (a : Datum) (eindeutig : Bool) : Nat :=
  match v.antwort with
  | some w => if eindeutig then min w.zugestellt (aufforderungsfristEnde a) else aufforderungsfristEnde a
  | none => aufforderungsfristEnde a

/-- § 8 Abs 2 Satz 1 (Anwendung und Lesart): Zahl der Tage, um die die Aufforderung die Frist verlängert. Sie wirkt nur, wenn sie spätestens am letzten Tag `letzter` der Frist ergeht,
    und nur mit den Tagen nach der Kenntnis. -/
def aufforderungHemmung (v : Verjaehrung) (letzter : Nat) (eindeutig : Bool) : Nat :=
  match v.aufforderung with
  | some a => if a.toTag ≤ letzter then hemmungEnde v a eindeutig - max a.toTag v.kenntnis.toTag else 0
  | none => 0

/-- § 8 Abs 1 und 2: Letzter Tag der Klage nach der Regel `r` im Kalender `k`, unter den Annahmen `kf` (der Karfreitag zählt als freier Tag), `eindeutig` (die Antwort ist eindeutig)
    und `mitgehemmt` (die Hemmungstage verlängern auch das Mindestjahr nach Rechtskraft). Zuerst werden die Hemmungen hinzugezählt, dann wird das Ende verschoben.
    Ohne Hemmung des Mindestjahrs wirkt eine Aufforderung nur, wenn sie bis zum (verschobenen) Ende der Dreijahresfrist ergeht: Eine abgelaufene Frist wird nicht wiederbelebt. -/
def endeUnter (v : Verjaehrung) (r : Regel) (k : Fristkalender) (kf eindeutig mitgehemmt : Bool) : Nat :=
  let grenze := r.verschiebe k kf (max (fristGrund v + v.wiederaufnahmeTage) (fristBoden v))
  let letzter := if mitgehemmt then grenze else r.verschiebe k kf (fristGrund v + v.wiederaufnahmeTage)
  let hemmung := v.wiederaufnahmeTage + aufforderungHemmung v letzter eindeutig
  r.verschiebe k kf (if mitgehemmt then fristEndeOhneHemmung v + hemmung else max (fristGrund v + hemmung) (fristBoden v))

/-- Die Wertung, ob die Antwort eindeutig ist; ohne Antwort `nein`. -/
def eindeutigkeit (v : Verjaehrung) : Wertung :=
  match v.antwort with
  | some w => w.eindeutig
  | none => .nein

/-- § 8: Die Klagefrist unter der Zeitschranke (§ 14 Abs 1), ohne Prüfung des Beginns: ihr letzter Tag, oder zwei mögliche, wenn eine offene Frage (Eindeutigkeit der Antwort, Hemmung des Mindestjahrs, Notifikation des Karfreitags) das Ergebnis ändert.
    Der frühere Tag rechnet mit beendeter Hemmung, soweit die Antwort eindeutig sein kann, und ohne Hemmung des Mindestjahrs, der spätere umgekehrt. -/
def klagefristRechnung (v : Verjaehrung) (r : Regel) (k : Fristkalender) : Ende :=
  Ende.aus (k.auswerten (fun kf => endeUnter v r k kf (decide (eindeutigkeit v ≠ .nein)) false)).frueh
    (k.auswerten (fun kf => endeUnter v r k kf (decide (eindeutigkeit v = .ja)) true)).spaet

/-- § 8 mit § 14 Abs 1: Die Klagefrist, `none` für einen Freiheitsentzug, der vor dem 1. Jänner 2005 begonnen hat (nicht modelliert). -/
def klagefrist (v : Verjaehrung) (r : Regel) (k : Fristkalender) : Option Ende :=
  if StEG.Anspruch.regime v.festnahme = .vorStEG2005 then none else some (klagefristRechnung v r k)

/-- § 8: Ist der Ersatzanspruch am Tag `klage` verjährt? `offen`, wenn der Tag zwischen den möglichen Fristenden liegt; `none` wie `klagefrist`. -/
def verjaehrt (v : Verjaehrung) (r : Regel) (k : Fristkalender) (klage : Tag) : Option Wertung :=
  (klagefrist v r k).map fun e => (e.rechtzeitig klage).nicht

/-- Die Verschiebung eines Fristendes ist monoton: Ein späteres rechnerisches Ende ergibt nie ein früheres. -/
theorem steg_verschiebe_mono (r : Regel) (k : Fristkalender) (kf : Bool) (a b : Nat) (h : a ≤ b) : r.verschiebe k kf a ≤ r.verschiebe k kf b :=
  verschiebeP_mono _ _ a b h

/-- **Satz (nie früher als gerechnet):** Die Klagefrist endet unter keiner Annahme vor dem rechnerischen Ende ohne Hemmung. -/
theorem klagefrist_nie_frueher (v : Verjaehrung) (r : Regel) (k : Fristkalender) (kf e m : Bool) :
    fristEndeOhneHemmung v ≤ endeUnter v r k kf e m := by
  unfold endeUnter
  refine Nat.le_trans ?_ (verschiebe_nie_frueher r k kf _)
  unfold fristEndeOhneHemmung
  split <;> omega

/-- **Satz (Aufforderung verkürzt nie):** Unter jeder Annahme ist die Klagefrist mit einer Aufforderung mindestens so lang wie ohne. -/
theorem steg_aufforderung_verlaengert (v : Verjaehrung) (a : Datum) (r : Regel) (k : Fristkalender) (kf e m : Bool) :
    endeUnter { v with aufforderung := none } r k kf e m ≤ endeUnter { v with aufforderung := some a } r k kf e m := by
  have hg : ∀ w, fristGrund { v with aufforderung := w } = fristGrund v := fun _ => rfl
  have hb : ∀ w, fristBoden { v with aufforderung := w } = fristBoden v := fun _ => rfl
  have hn : ∀ l, aufforderungHemmung { v with aufforderung := none } l e = 0 := fun _ => rfl
  unfold endeUnter fristEndeOhneHemmung
  apply steg_verschiebe_mono
  simp only [hg, hb, hn]
  split <;> omega

/-- **Satz (Wiederaufnahme verkürzt nie):** Mehr Tage der Wiederaufnahme ergeben nie ein früheres Fristende. -/
theorem wiederaufnahme_hemmt (v : Verjaehrung) (n : Nat) (r : Regel) (k : Fristkalender) (kf e m : Bool) :
    endeUnter v r k kf e m ≤ endeUnter { v with wiederaufnahmeTage := v.wiederaufnahmeTage + n } r k kf e m := by
  have hg : fristGrund { v with wiederaufnahmeTage := v.wiederaufnahmeTage + n } = fristGrund v := rfl
  have hb : fristBoden { v with wiederaufnahmeTage := v.wiederaufnahmeTage + n } = fristBoden v := rfl
  have hgr := steg_verschiebe_mono r k kf (max (fristGrund v + v.wiederaufnahmeTage) (fristBoden v))
    (max (fristGrund v + (v.wiederaufnahmeTage + n)) (fristBoden v)) (by omega)
  have hh : ∀ l l', l ≤ l' →
      aufforderungHemmung v l e ≤ aufforderungHemmung { v with wiederaufnahmeTage := v.wiederaufnahmeTage + n } l' e := by
    intro l l' h
    show _ ≤ aufforderungHemmung v l' e
    unfold aufforderungHemmung
    cases v.aufforderung with
    | none => exact Nat.le_refl _
    | some a =>
      dsimp only
      split
      · rename_i h1
        rw [ite_eq_left (Nat.le_trans h1 h)]
        exact Nat.le_refl _
      · exact Nat.zero_le _
  have hgr3 := steg_verschiebe_mono r k kf (fristGrund v + v.wiederaufnahmeTage) (fristGrund v + (v.wiederaufnahmeTage + n)) (by omega)
  unfold endeUnter fristEndeOhneHemmung
  apply steg_verschiebe_mono
  cases m
  · have h := hh _ _ hgr3
    simp only [hg, hb, Bool.false_eq_true, ite_false]
    omega
  · have h := hh _ _ hgr
    simp only [hg, hb, ite_true]
    omega

/-- **Satz (Mitgehemmtes Mindestjahr verlängert):** Die Lesart, die auch das Mindestjahr hemmt, kommt nie auf ein früheres Ende. -/
theorem mitgehemmt_nie_frueher (v : Verjaehrung) (r : Regel) (k : Fristkalender) (kf e : Bool) :
    endeUnter v r k kf e false ≤ endeUnter v r k kf e true := by
  have hle := steg_verschiebe_mono r k kf (fristGrund v + v.wiederaufnahmeTage) (max (fristGrund v + v.wiederaufnahmeTage) (fristBoden v)) (Nat.le_max_left _ _)
  have hm : ∀ l l', l ≤ l' → aufforderungHemmung v l e ≤ aufforderungHemmung v l' e := by
    intro l l' h
    unfold aufforderungHemmung
    cases v.aufforderung with
    | none => exact Nat.le_refl _
    | some a =>
      dsimp only
      split
      · rename_i h1
        rw [ite_eq_left (Nat.le_trans h1 h)]
        exact Nat.le_refl _
      · exact Nat.zero_le _
  have h := hm _ _ hle
  unfold endeUnter fristEndeOhneHemmung
  apply steg_verschiebe_mono
  simp only [Bool.false_eq_true, ite_false, ite_true]
  omega

/-- **Satz (Ablaufhemmung durch Rechtskraft):** Bis ein Jahr nach der Rechtskraft ist der Anspruch nie verjährt (Abs 1 Satz 1 „keinesfalls aber vor“), gleich ob die Zehnjahresfrist gilt
    und ob es Hemmungen gibt. -/
theorem rechtskraft_haelt_unverjaehrt (v : Verjaehrung) (d : Datum) (klage : Nat) (r : Regel) (k : Fristkalender)
    (hr : v.rechtskraft = some d) (hk : klage ≤ (plusJahre d 1).toTag) (hz : StEG.Anspruch.regime v.festnahme ≠ .vorStEG2005) :
    verjaehrt v r k klage = some .nein := by
  have hf : ((plusJahre d 1).toTag : Nat) ≤ fristEndeOhneHemmung v := by
    unfold fristEndeOhneHemmung fristBoden
    simp only [hr]
    exact Nat.le_max_right _ _
  have h : ∀ kf e, klage ≤ endeUnter v r k kf e false := fun kf e =>
    Nat.le_trans hk (Nat.le_trans hf (klagefrist_nie_frueher v r k kf e false))
  have haus : ∀ a b : Nat, klage ≤ a → klage ≤ (Ende.aus a b).frueh := fun a b ha => by rw [aus_frueh]; exact ha
  have hfr : klage ≤ (klagefristRechnung v r k).frueh := by
    unfold klagefristRechnung
    apply haus
    unfold Fristkalender.auswerten
    cases k.karfreitagNotifiziert with
    | ja => exact h true _
    | nein => exact h false _
    | offen => exact haus _ _ (h false _)
  simp only [verjaehrt, klagefrist, hz, ite_false, Option.map_some]
  rw [rechtzeitig_ja_wenn_le_frueh _ _ hfr]
  rfl

/-- **Satz (Zehnjahresfrist verkürzt nie):** Gilt Satz 2 (`zehnJahre`), ist das rechnerische Fristende nie früher als ohne (Folge der gewählten Lesart). -/
theorem zehn_jahre_nie_kuerzer (v : Verjaehrung) :
    fristEndeOhneHemmung { v with zehnJahre := false } ≤ fristEndeOhneHemmung { v with zehnJahre := true } := by
  have hb : fristBoden { v with zehnJahre := false } = fristBoden { v with zehnJahre := true } := rfl
  unfold fristEndeOhneHemmung
  rw [hb]
  simp [fristGrund]
  omega

/-- **Satz (RS0126070, nie länger):** Ist die Antwort eindeutig, hemmt die Aufforderung nie länger als bei einer nicht eindeutigen. -/
theorem eindeutige_antwort_nie_laenger (v : Verjaehrung) (letzter : Nat) :
    aufforderungHemmung v letzter true ≤ aufforderungHemmung v letzter false := by
  unfold aufforderungHemmung hemmungEnde
  cases v.aufforderung with
  | none => simp
  | some a =>
    cases v.antwort with
    | none => simp
    | some w =>
      dsimp only
      split
      · simp; omega
      · exact Nat.le_refl _

/-- **Satz (RS0126070, nicht eindeutig; ausgewiesen: folgt aus der Definition):** Eine nicht eindeutige Antwort ergibt dieselbe Klagefrist wie keine Antwort. -/
theorem nicht_eindeutig_wie_keine (v : Verjaehrung) (z : Tag) (r : Regel) (k : Fristkalender) :
    klagefrist { v with antwort := some ⟨z, .nein⟩ } r k = klagefrist { v with antwort := none } r k := rfl

/-- Beispiel: Kenntnis am 10. Jänner 2026, keine Rechtskraft, keine Aufforderung. -/
def beispielVerjaehrung : Verjaehrung where
  kenntnis := ⟨2026, 1, 10⟩
  festnahme := ⟨2025, 11, 1⟩
  zehnJahre := false
  rechtskraft := none
  aufforderung := none
  antwort := none
  wiederaufnahmeTage := 0

/-- Kurzform für die Beispiele: verjährt nach der Voreinstellung des Zivilrechts im Kalender des ARG? -/
abbrev beispielVerjaehrt (v : Verjaehrung) (klage : Tag) : Option Wertung := verjaehrt v Regel.zivilrecht (argKalender .offen) klage

/-- **Satz (Grenze der Dreijahresfrist, beidseitig):** Am 10. Jänner 2029 (letzter Tag, ein Mittwoch) ist der Anspruch nicht verjährt, am 11. Jänner 2029 ja. -/
theorem grenze_drei_jahre :
    beispielVerjaehrt beispielVerjaehrung (tagNr 2029 1 10) = some .nein ∧ beispielVerjaehrt beispielVerjaehrung (tagNr 2029 1 11) = some .ja := by decide +kernel

/-- **Satz (Ablaufhemmung, Grenze):** Mit Rechtskraft am 15. März 2028 ist der Anspruch am 15. März 2029 nicht verjährt (obwohl drei Jahre ab Kenntnis am 10. Jänner 2029
    abgelaufen sind), am 16. März 2029 ja. -/
theorem grenze_rechtskraft :
    beispielVerjaehrt { beispielVerjaehrung with rechtskraft := some ⟨2028, 3, 15⟩ } (tagNr 2029 3 15) = some .nein ∧
    beispielVerjaehrt { beispielVerjaehrung with rechtskraft := some ⟨2028, 3, 15⟩ } (tagNr 2029 3 16) = some .ja := by decide +kernel

/-- **Satz (Ende am Samstag):** Kenntnis am 15. September 2026: Der 15. September 2029 ist ein Samstag; eine Klage am Montag, 17. September, ist rechtzeitig, am 18. September verjährt.
    Ohne Verschiebung (`Regel.keine`) wäre schon der 16. September zu spät. -/
theorem grenze_samstag :
    beispielVerjaehrt { beispielVerjaehrung with kenntnis := ⟨2026, 9, 15⟩ } (tagNr 2029 9 17) = some .nein ∧
    beispielVerjaehrt { beispielVerjaehrung with kenntnis := ⟨2026, 9, 15⟩ } (tagNr 2029 9 18) = some .ja ∧
    verjaehrt { beispielVerjaehrung with kenntnis := ⟨2026, 9, 15⟩ } .keine (argKalender .offen) (tagNr 2029 9 16) = some .ja := by decide +kernel

/-- **Satz (Zehnjahresfrist und Feiertag):** Mit `zehnJahre` endet die Frist rechnerisch am 1. November 2035 (Allerheiligen, Donnerstag): Sie rückt auf Freitag, den 2. November. -/
theorem grenze_feiertag :
    beispielVerjaehrt { beispielVerjaehrung with zehnJahre := true } (tagNr 2035 11 2) = some .nein ∧
    beispielVerjaehrt { beispielVerjaehrung with zehnJahre := true } (tagNr 2035 11 3) = some .ja := by decide +kernel

/-- **Beispiel (Lesart zu Satz 2, zwei Lagen):** Rechtskraft am 1. Dezember 2035 oder Kenntnis am 1. Dezember 2033: Das Modell kommt auf den 1. Dezember 2036;
    wer Satz 2 als eigene Frist anstelle von Satz 1 liest, käme auf den 1. November 2035. -/
theorem beispiel_zehn_jahre_lesart :
    fristEndeOhneHemmung { beispielVerjaehrung with zehnJahre := true, rechtskraft := some ⟨2035, 12, 1⟩ } = tagNr 2036 12 1 ∧
    fristEndeOhneHemmung { beispielVerjaehrung with zehnJahre := true, kenntnis := ⟨2033, 12, 1⟩ } = tagNr 2036 12 1 ∧
    (plusJahre beispielVerjaehrung.festnahme 10).toTag = tagNr 2035 11 1 := by decide +kernel

/-- **Satz (Wiederaufnahme und Aufforderung):** 100 Tage Wiederaufnahme verschieben das Ende auf den 20. April 2029 (Freitag); eine Aufforderung am 1. Februar 2029
    (nach dem 10. Jänner, aber vor dem 20. April) hemmt noch 89 Tage, bis 18. Juli 2029. -/
theorem beispiel_aufforderung_in_wiederaufnahme :
    beispielVerjaehrt { beispielVerjaehrung with wiederaufnahmeTage := 100, aufforderung := some ⟨2029, 2, 1⟩ } (tagNr 2029 7 18) = some .nein ∧
    beispielVerjaehrt { beispielVerjaehrung with wiederaufnahmeTage := 100, aufforderung := some ⟨2029, 2, 1⟩ } (tagNr 2029 7 19) = some .ja := by decide +kernel

/-- **Satz (Aufforderung und Antwort, beidseitig):** Aufforderung am 1. Dezember 2028 hemmt drei Monate (90 Tage): Ende am 10. April 2029 statt am 10. Jänner 2029.
    Eine eindeutige Antwort, die am 15. Dezember 2028 zugestellt wird, beendet die Hemmung nach 14 Tagen: Ende am 24. Jänner 2029. -/
theorem beispiel_aufforderung :
    beispielVerjaehrt { beispielVerjaehrung with aufforderung := some ⟨2028, 12, 1⟩ } (tagNr 2029 4 10) = some .nein ∧
    beispielVerjaehrt { beispielVerjaehrung with aufforderung := some ⟨2028, 12, 1⟩ } (tagNr 2029 4 11) = some .ja ∧
    beispielVerjaehrt { beispielVerjaehrung with aufforderung := some ⟨2028, 12, 1⟩, antwort := some ⟨tagNr 2028 12 15, .ja⟩ } (tagNr 2029 1 24) = some .nein ∧
    beispielVerjaehrt { beispielVerjaehrung with aufforderung := some ⟨2028, 12, 1⟩, antwort := some ⟨tagNr 2028 12 15, .ja⟩ } (tagNr 2029 1 25) = some .ja := by decide +kernel

/-- **Beispiel (offene Eindeutigkeit):** Dieselbe Antwort ohne Entscheidung, ob sie eindeutig ist: Bis 24. Jänner 2029 nicht verjährt, nach dem 10. April 2029 verjährt, dazwischen `offen`. -/
theorem antwort_offen_beispiel :
    let v := { beispielVerjaehrung with aufforderung := some ⟨2028, 12, 1⟩, antwort := some ⟨tagNr 2028 12 15, .offen⟩ }
    beispielVerjaehrt v (tagNr 2029 1 24) = some .nein ∧ beispielVerjaehrt v (tagNr 2029 1 25) = some .offen ∧
    beispielVerjaehrt v (tagNr 2029 4 10) = some .offen ∧ beispielVerjaehrt v (tagNr 2029 4 11) = some .ja := by decide +kernel

/-- **Beispiel (offene Lesart zum Mindestjahr):** Kenntnis 10. Jänner 2026, Aufforderung 1. Februar 2026 (89 Tage Hemmung), Rechtskraft 1. Dezember 2028. Ohne Hemmung des Mindestjahrs endet die Frist
    am Montag, 3. Dezember 2029 (der 1. ist ein Samstag); mit ihr am 28. Februar 2030. Dazwischen `offen`. -/
theorem beispiel_mindestjahr_offen :
    let v := { beispielVerjaehrung with rechtskraft := some ⟨2028, 12, 1⟩, aufforderung := some ⟨2026, 2, 1⟩ }
    beispielVerjaehrt v (tagNr 2029 12 3) = some .nein ∧ beispielVerjaehrt v (tagNr 2029 12 4) = some .offen ∧
    beispielVerjaehrt v (tagNr 2030 2 28) = some .offen ∧ beispielVerjaehrt v (tagNr 2030 3 1) = some .ja := by decide +kernel

/-- **Beispiel (Aufforderung erst im Mindestjahr):** Kenntnis 10. Jänner 2026, Rechtskraft 1. Februar 2028, Aufforderung 31. Jänner 2029, also nach Ablauf der drei Jahre. Das Mindestjahr endet am 1. Februar 2029.
    Nur in der Lesart mit gehemmtem Mindestjahr wirkt die Aufforderung: Am 2. Februar 2029 ist die Verjährung `offen`. -/
theorem beispiel_aufforderung_im_mindestjahr :
    let v := { beispielVerjaehrung with rechtskraft := some ⟨2028, 2, 1⟩, aufforderung := some ⟨2029, 1, 31⟩ }
    beispielVerjaehrt v (tagNr 2029 2 1) = some .nein ∧ beispielVerjaehrt v (tagNr 2029 2 2) = some .offen := by decide +kernel

/-- **Beispiel (Aufforderung am letzten Tag und danach):** Eine Aufforderung am 10. Jänner 2029 hemmt noch (Ende am 10. April 2029), eine am 11. Jänner nicht. -/
theorem beispiel_aufforderung_letzter_tag :
    beispielVerjaehrt { beispielVerjaehrung with aufforderung := some ⟨2029, 1, 10⟩ } (tagNr 2029 4 10) = some .nein ∧
    beispielVerjaehrt { beispielVerjaehrung with aufforderung := some ⟨2029, 1, 11⟩ } (tagNr 2029 1 11) = some .ja := by decide +kernel

/-- **Beispiel (Aufforderung vor der Kenntnis, Lesart):** Aufforderung am 1. Jänner 2026, Kenntnis am 10. Jänner 2026: Nur die 81 Tage nach der Kenntnis (bis 1. April 2026) verlängern die Frist,
    bis 2. April 2029, Ostermontag, also bis Dienstag, 3. April 2029. -/
theorem aufforderung_vor_kenntnis :
    beispielVerjaehrt { beispielVerjaehrung with aufforderung := some ⟨2026, 1, 1⟩ } (tagNr 2029 4 3) = some .nein ∧
    beispielVerjaehrt { beispielVerjaehrung with aufforderung := some ⟨2026, 1, 1⟩ } (tagNr 2029 4 4) = some .ja := by decide +kernel

/-- **Satz (Wiederaufnahme, Grenze):** 100 Tage Wiederaufnahme verschieben das Fristende vom 10. Jänner 2029 auf den 20. April 2029. -/
theorem beispiel_wiederaufnahme :
    beispielVerjaehrt { beispielVerjaehrung with wiederaufnahmeTage := 100 } (tagNr 2029 4 20) = some .nein ∧
    beispielVerjaehrt { beispielVerjaehrung with wiederaufnahmeTage := 100 } (tagNr 2029 4 21) = some .ja := by decide +kernel

/-- **Beispiel (letzter Tag der Dreijahresfrist am freien Tag, Aufforderung an diesem Tag):** Kenntnis am 15. September 2026, rechnerisches Ende am Samstag, 15. September 2029, verschoben auf
    Montag, 17. September. Eine Aufforderung an diesem Montag hemmt noch (Ende nach drei Monaten), eine am Dienstag nicht. -/
theorem beispiel_aufforderung_verschobener_letzter_tag :
    let v := { beispielVerjaehrung with kenntnis := ⟨2026, 9, 15⟩ }
    beispielVerjaehrt { v with aufforderung := some ⟨2029, 9, 17⟩ } (tagNr 2029 12 17) = some .nein ∧
    beispielVerjaehrt { v with aufforderung := some ⟨2029, 9, 17⟩ } (tagNr 2029 12 18) = some .ja ∧
    beispielVerjaehrt { v with aufforderung := some ⟨2029, 9, 18⟩ } (tagNr 2029 9 18) = some .ja := by decide +kernel

/-- **Beispiel (Antwort nach Ablauf der drei Monate):** Eine eindeutige Antwort, die erst am 1. Juni 2029 zugestellt wird, verlängert die Hemmung nicht: Ende wie ohne Antwort am 10. April 2029. -/
theorem beispiel_antwort_nach_drei_monaten :
    let v := { beispielVerjaehrung with aufforderung := some ⟨2028, 12, 1⟩, antwort := some ⟨tagNr 2029 6 1, .ja⟩ }
    beispielVerjaehrt v (tagNr 2029 4 10) = some .nein ∧ beispielVerjaehrt v (tagNr 2029 4 11) = some .ja := by decide +kernel

/-- **Beispiel (§ 14 Abs 1, beide Seiten):** Festnahme am 31. Dezember 2004: keine Antwort; am 1. Jänner 2005 schon. -/
theorem beispiel_verjaehrung_uebergang :
    klagefrist { beispielVerjaehrung with festnahme := ⟨2004, 12, 31⟩ } Regel.zivilrecht (argKalender .offen) = none ∧
    beispielVerjaehrt { beispielVerjaehrung with festnahme := ⟨2004, 12, 31⟩ } (tagNr 2029 1 10) = none ∧
    beispielVerjaehrt { beispielVerjaehrung with festnahme := ⟨2005, 1, 1⟩ } (tagNr 2029 1 10) = some .nein := by decide +kernel

/-! ## Aufforderung und Kostenersatz (§ 9 Abs 2) -/

/-- Eingaben zum Kostenersatz des Bundes nach § 9 Abs 2. -/
structure Aufforderung where
  /-- Die geschädigte Person hat den Bund zur Anerkennung des Anspruchs aufgefordert. -/
  aufgefordert : Bool
  /-- Die Aufforderung war „hinreichend deutlich“ (Wertung; ohne Aufforderung ohne Wirkung). -/
  hinreichendDeutlich : Wertung := .offen
  /-- Die Klage wurde vor Ablauf der Frist von drei Monaten erhoben. -/
  klageVorFrist : Bool
  /-- Der Anspruch wurde erst im Lauf eines Rechtsstreits geltend gemacht. -/
  erstImStreit : Bool
  /-- Der Bund erkennt den Ersatzanspruch (ganz oder teilweise) an oder erfüllt ihn. -/
  anerkanntOderErfuellt : Bool

/-- Ergebnis zum Kostenersatz. `offen` ist weder Kostenersatz noch kein Kostenersatz. -/
inductive KostenErgebnis where
  /-- Dem Bund steht, soweit er anerkennt oder erfüllt, Kostenersatz nach § 45 ZPO zu (Dauer und Höhe nicht modelliert). -/
  | kostenersatz
  /-- Kein Kostenersatz nach § 9 Abs 2. -/
  | keinKostenersatz
  /-- Nicht entschieden: „hinreichend deutlich“ ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 9 Abs 2: Kostenersatz steht dem Bund zu, soweit er anerkennt oder erfüllt und die Aufforderung fehlte oder nicht hinreichend deutlich war, die Klage vor Fristablauf
    erhoben wurde oder der Anspruch erst im Rechtsstreit geltend gemacht wurde. Feststehende Gründe schlagen die offene Wertung. -/
def kostenersatz (a : Aufforderung) : KostenErgebnis :=
  if !a.anerkanntOderErfuellt then .keinKostenersatz
  else if !a.aufgefordert || a.klageVorFrist || a.erstImStreit then .kostenersatz
  else match a.hinreichendDeutlich with
    | .ja => .keinKostenersatz
    | .nein => .kostenersatz
    | .offen => .offen

/-- **Satz (feststehend schlägt offen):** Hat die geschädigte Person vor Ablauf der drei Monate geklagt und erkennt der Bund an, steht der Kostenersatz fest, gleich was die Wertung ist. (Ausgewiesen: folgt aus der Definition.) -/
theorem klage_vor_frist_entscheidet (a : Aufforderung) (h1 : a.klageVorFrist = true) (h2 : a.anerkanntOderErfuellt = true) :
    kostenersatz a = .kostenersatz := by
  simp [kostenersatz, h1, h2]

/-- **Satz (kein Kostenersatz ohne Anerkenntnis):** Erkennt der Bund nicht an und erfüllt er nicht, gibt es keinen Kostenersatz, gleich was sonst feststeht. (Ausgewiesen: folgt aus der Definition.) -/
theorem kein_kostenersatz_ohne_anerkenntnis (a : Aufforderung) (h : a.anerkanntOderErfuellt = false) :
    kostenersatz a = .keinKostenersatz := by
  simp [kostenersatz, h]

/-- **Satz (offen genau bei offener Wertung):** Das Ergebnis ist genau dann `offen`, wenn der Bund anerkennt, aufgefordert wurde, weder zu früh geklagt noch erst im Streit geltend gemacht wurde
    und die Wertung offen ist. -/
theorem kostenersatz_offen_gdw (a : Aufforderung) :
    kostenersatz a = .offen ↔
      (a.anerkanntOderErfuellt = true ∧ a.aufgefordert = true ∧ a.klageVorFrist = false ∧ a.erstImStreit = false ∧ a.hinreichendDeutlich = .offen) := by
  unfold kostenersatz
  cases a.anerkanntOderErfuellt <;> cases a.aufgefordert <;> cases a.klageVorFrist <;> cases a.erstImStreit <;> cases a.hinreichendDeutlich <;> simp

instance : Verfeinerbar KostenErgebnis := Verfeinerbar.flach KostenErgebnis.offen

/-- **Satz (Monotonie, Schnittstelle):** Entscheidet man die Wertung „hinreichend deutlich“, verfeinert sich das Ergebnis. -/
theorem steg_kostenersatz_monoton (a : Aufforderung) :
    Monoton (fun w : Wertung => kostenersatz { a with hinreichendDeutlich := w }) := by
  intro w w' h
  have hh : w = Wertung.offen ∨ w = w' := h
  show kostenersatz { a with hinreichendDeutlich := w } = .offen ∨
    kostenersatz { a with hinreichendDeutlich := w } = kostenersatz { a with hinreichendDeutlich := w' }
  rcases hh with rfl | rfl
  · cases h1 : a.anerkanntOderErfuellt <;> cases h0 : a.aufgefordert <;> cases h2 : a.klageVorFrist <;> cases h3 : a.erstImStreit <;>
      simp [kostenersatz]
  · exact Or.inr rfl

/-- **Satz (Exaktheit, Schnittstelle):** Ist das Ergebnis nicht entschieden, führen `ja` und `nein` zu verschiedenen entschiedenen Ergebnissen. -/
theorem kostenersatz_exakt (a : Aufforderung) :
    Exakt (fun w : Wertung => kostenersatz { a with hinreichendDeutlich := w }) := by
  intro w hne
  have h0 : kostenersatz { a with hinreichendDeutlich := w } = .offen := by
    simpa [Verfeinerbar.Entschieden, Verfeinerbar.flach] using hne
  obtain ⟨h1, h2, h3, h4, h5⟩ := (kostenersatz_offen_gdw { a with hinreichendDeutlich := w }).1 h0
  dsimp only at h1 h2 h3 h4 h5
  subst h5
  refine ⟨.ja, .nein, Or.inl rfl, Or.inl rfl, ?_, ?_, ?_⟩ <;>
    simp [Verfeinerbar.Entschieden, Verfeinerbar.Verfeinert, kostenersatz, h1, h2, h3, h4]

/-- **Beispiel (alle Ausgänge):** Deutliche Aufforderung und Klage nach der Frist: kein Kostenersatz; undeutliche oder fehlende Aufforderung: Kostenersatz; zu frühe Klage oder erst im Streit:
    Kostenersatz, auch bei offener Wertung; offene Wertung ohne feststehenden Grund: offen; ohne Anerkenntnis: keiner. -/
theorem beispiel_kostenersatz :
    kostenersatz ⟨true, .ja, false, false, true⟩ = .keinKostenersatz ∧
    kostenersatz ⟨true, .nein, false, false, true⟩ = .kostenersatz ∧
    kostenersatz ⟨false, .offen, false, false, true⟩ = .kostenersatz ∧
    kostenersatz ⟨true, .offen, true, false, true⟩ = .kostenersatz ∧
    kostenersatz ⟨true, .offen, false, true, true⟩ = .kostenersatz ∧
    kostenersatz ⟨true, .offen, false, false, true⟩ = .offen ∧
    kostenersatz ⟨true, .nein, true, true, false⟩ = .keinKostenersatz := by decide

/-! ## Wiederaufnahme zum Nachteil (§ 11) -/

/-- § 11 Abs 1 Satz 3: Steht die laufende Wiederaufnahme zum Nachteil der Klage **nicht** entgegen? `false`: Die Klage kann noch nicht erhoben werden. `true` sagt nichts über andere Hindernisse. -/
def klageNichtDurchWiederaufnahmeGesperrt (wiederaufgenommenZumNachteil rechtskraeftigBeendet : Bool) : Bool :=
  !wiederaufgenommenZumNachteil || rechtskraeftigBeendet

/-- **Satz (Klage erst nach Rechtskraft; ausgewiesen: folgt aus der Definition):** Wird das Strafverfahren zum Nachteil wiederaufgenommen und ist es nicht rechtskräftig beendet, steht § 11 Abs 1 Satz 3 der Klage entgegen. -/
theorem klage_erst_nach_rechtskraft :
    klageNichtDurchWiederaufnahmeGesperrt true false = false ∧ klageNichtDurchWiederaufnahmeGesperrt true true = true ∧
    klageNichtDurchWiederaufnahmeGesperrt false false = true := by decide

/-- Die Verfahrenslage zur Rückforderung nach § 11 Abs 2. -/
structure Rueckforderung where
  /-- Ein Strafverfahren wurde zum Nachteil der geschädigten Person wiederaufgenommen. -/
  wiederaufgenommenZumNachteil : Bool
  /-- Die Entscheidung im wiederaufgenommenen Verfahren ist rechtskräftig. -/
  rechtskraeftigBeendet : Bool
  /-- Eine Entschädigung wurde bereits geleistet. -/
  bereitsGeleistet : Bool
  /-- Die geschädigte Person hat die Beträge gutgläubig verbraucht. -/
  gutglaeubigVerbraucht : Bool

/-- § 11 Abs 2 (Teil): Liegen die hier geprüften notwendigen Voraussetzungen der Rückforderung vor? Ob der Ausgang des wiederaufgenommenen Verfahrens die Rückforderung trägt, ist nicht modelliert;
    `true` heißt nicht, dass zurückzufordern ist. -/
def rueckforderungVoraussetzungenErfuellt (l : Rueckforderung) : Bool :=
  l.wiederaufgenommenZumNachteil && l.rechtskraeftigBeendet && l.bereitsGeleistet && !l.gutglaeubigVerbraucht

/-- **Satz (Rückforderung, § 11 Abs 2, Grenzen):** Jede der vier Voraussetzungen ist notwendig. -/
theorem steg_rueckforderung_grenzen :
    rueckforderungVoraussetzungenErfuellt ⟨true, true, true, false⟩ = true ∧ rueckforderungVoraussetzungenErfuellt ⟨true, true, true, true⟩ = false ∧
    rueckforderungVoraussetzungenErfuellt ⟨true, true, false, false⟩ = false ∧ rueckforderungVoraussetzungenErfuellt ⟨true, false, true, false⟩ = false ∧
    rueckforderungVoraussetzungenErfuellt ⟨false, true, true, false⟩ = false := by decide

/-! ## Rückersatz (§ 7) -/

/-- Die Lage nach § 7 Satz 1. -/
structure RueckersatzLage where
  /-- „Hat der Bund der geschädigten Person den Schaden ersetzt“. -/
  ersetzt : Bool
  /-- Die Person hat „als seine Organe gehandelt“. -/
  alsOrganGehandelt : Bool
  /-- Grad des Verschuldens am Schaden. -/
  verschulden : Verschuldensgrad

/-- Ergebnis zum Rückersatz. -/
inductive RueckersatzErgebnis where
  /-- Der Bund „kann“ Rückersatz begehren (§ 7 Satz 1; Höhe und Verjährung nach den in Satz 2 genannten Bestimmungen des AHG, nicht modelliert; auch die Schranken des AHG sind nicht geprüft). -/
  | befugt
  /-- § 7 Satz 1 gibt keine Befugnis; ob sie sich anderswo ergibt, sagt das Modell nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 7 Satz 1: Rückersatz von Organen, die den ersetzten Schaden vorsätzlich oder grob fahrlässig verschuldet haben. -/
def rueckersatz (l : RueckersatzLage) : RueckersatzErgebnis :=
  match l.ersetzt && l.alsOrganGehandelt, l.verschulden with
  | true, .vorsatz => .befugt
  | true, .grob => .befugt
  | _, _ => .nichtGeregelt

/-- **Satz (Befugnis nach § 7 Satz 1 genau bei Ersatz, Organhandeln und grobem Verschulden):** (Ausgewiesen: folgt aus der Definition.) -/
theorem rueckersatz_befugt_gdw (l : RueckersatzLage) :
    rueckersatz l = .befugt ↔ (l.ersetzt = true ∧ l.alsOrganGehandelt = true ∧ (l.verschulden = .vorsatz ∨ l.verschulden = .grob)) := by
  obtain ⟨a, b, g⟩ := l
  cases a <;> cases b <;> cases g <;> simp [rueckersatz]

/-- **Beispiel (Rückersatz):** Grobe Fahrlässigkeit nach Ersatz: befugt; leichte Fahrlässigkeit oder noch kein Ersatz: nicht geregelt. -/
theorem beispiel_rueckersatz :
    rueckersatz ⟨true, true, .grob⟩ = .befugt ∧ rueckersatz ⟨true, true, .leicht⟩ = .nichtGeregelt ∧
    rueckersatz ⟨false, true, .vorsatz⟩ = .nichtGeregelt := by decide

/-- Ohne Antwort gibt es keine eindeutige Antwort. -/
theorem eindeutigkeit_ohne_antwort :
    eindeutigkeit beispielVerjaehrung = .nein := by
  decide

end AustrianLawLean.StEG.Verfahren
