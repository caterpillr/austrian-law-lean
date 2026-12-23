import AustrianLawLean.AHG.Haftung
import AustrianLawLean.StEG.Anspruch
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Haftentschädigung nach dem StEG 2005: Verjährung, Aufforderung, Wiederaufnahme, Rückersatz (§§ 7, 8, 9, 11, 12 StEG)

Fassung: RIS, geltende Fassung am 13. Dezember 2026, CC BY 4.0. Strafrechtliches Entschädigungsgesetz 2005 (Gesetzesnummer 20003749):
§ 7 (`NOR40057730`), § 8 (`NOR40057731`), § 9 (`NOR40057732`), § 11 (`NOR40057734`), § 12 (`NOR40057735`). Keine kundgemachte künftige Fassung gefunden.

**Zeitschranke (§ 14 Abs 1):** Das Modell rechnet die Verjährung nur für einen Freiheitsentzug, der ab dem 1. Jänner 2005 begonnen hat (`StEG.Anspruch.regime`; diese Paragraphen hat das Budgetbegleitgesetz 2011 nicht geändert). Für früheren Beginn (auch für die Übergangsfälle des § 14 Abs 1 Z 1 und 2) gibt `klagefrist` `none`, ebenso wenn ein Datum vor dem 1. Jänner 2000 liegt.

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

## Verhältnis zum AHG-Modell (`AHG.Haftung`, § 6 Abs 1 AHG)

Beide Module rechnen mit derselben Funktion (`AHG.Haftung.rechnung`), das StEG mit der Festnahme an der Stelle der Entstehung des Schadens. Gleich sind: Hemmung und Mindestjahr, Aufforderung nach
Ablauf der drei Jahre, Tage der Hemmung vor der Kenntnis, Zugangstag, Ende der drei Monate am freien Tag, COVID-19-Gesetz, unmögliche Eingaben, Verschiebung am freien Tag, Antwort und Eindeutigkeit. Ohne Wiederaufnahme, bei einem Freiheitsentzug ab 2005 und wenn die drei Jahre
nicht nach den zehn Jahren enden (oder die Kenntnis nie eintrat), ist die Klagefrist dieselbe (`steg_gleich_ahg`). Ein Unterschied bleibt:

| Frage | AHG-Modell | hier | Grund |
|---|---|---|---|
| Drei Jahre enden nach den zehn Jahren | die zehn Jahre begrenzen (RS0130160) | `offen` | Zu § 8 Abs 1 Satz 2 StEG wurde keine Entscheidung gefunden. Die Sätze lauten fast gleich (‚erst nach zehn Jahren nach der Entstehung des Schadens‘ dort, „erst in zehn Jahren nach der Festnahme oder der Anhaltung“ hier); hier knüpft die Frist aber an die Festnahme und nicht an den Schaden an, und „erst“ kann auch als Verlängerung gelesen werden. |

Beispiel: Festnahme am 1. November 2025, Kenntnis am 1. Dezember 2033: Am 3. November 2035 ist der Anspruch nach dem AHG-Modell verjährt, nach diesem `offen` (`beispiel_ahg_und_steg`).

## Lesarten und Anwendungen (nicht im Wortlaut)

* **Beginn und Ende der Dreijahresfrist (Anwendung):** „in drei Jahren nach Ablauf des Tages“: Das rechnerische Ende ist der Tag, der drei Jahre nach dem Tag der Kenntnis dasselbe Datum trägt (`Grundlagen.Datum.plusJahre`).
* **Ende auf einem freien Tag (Anwendung der Rechtsprechung zu Verjährungsfristen, nicht zum StEG ergangen):** Die Klage ist eine Handlung, die vor Fristablauf vorzunehmen ist. Für Verjährungsfristen steht Art 5 EuFrÜb (OGH 1 Ob 55/13i und 1 Ob 41/99g) neben der ausdehnenden Anwendung des § 903 Satz 3 ABGB durch den OGH (RS0017550; Nachweise im Kopf von `Grundlagen.Fristende`). Das Modell verschiebt deshalb das Ende, nach dem alle Tage der Hemmung eingerechnet sind; die Regel ist ein Parameter (`Regel.zivilrecht` in den Beispielen), die Feiertage und die offene Notifikation des Karfreitags kommen aus dem `Fristkalender`.
* **Zehnjahresfrist (offene Lesart):** Mit strafbarer Handlung endet die Frist frühestens zehn Jahre nach der Festnahme und spätestens am späteren der beiden Enden; ohne sie und mit Kenntnis frühestens am früheren der beiden (wie RS0130160 zum AHG) und spätestens am Ende der drei Jahre. Ist die Kenntnis nie eingetreten (`kenntnis := none`), gelten die zehn Jahre. Das Mindestjahr nach Rechtskraft steht auch neben den zehn Jahren (RS0050336, zum AHG).
* **Beginn der Zehnjahresfrist (Lesart):** „nach der Festnahme oder der Anhaltung“ liest das Modell als Tag der Festnahme oder, bei einer Anhaltung ohne vorangegangene Festnahme, als deren Beginn; ob bei lang dauernder Anhaltung deren Ende maßgeblich sein könnte, sagt der Wortlaut nicht.
* **Hemmung nur vor Fristende (Anwendung):** Die Aufforderung wirkt auf eine Frist nur, wenn sie spätestens an ihrem (verschobenen) letzten Tag ergeht, einschließlich der Verlängerung durch eine Wiederaufnahme zum Nachteil; eine abgelaufene Frist wird nicht wiederbelebt (OGH 1 Ob 8/02m zum AHG, als Analogie; der Wortlaut „gehemmt“ sagt es nicht).
* **Hemmung nur, soweit die Frist läuft (Anwendung):** Tage der drei Monate, die vor der Kenntnis liegen, verlängern die Frist nicht (1 Ob 87/23k zum AHG: »Eine Fortlaufhemmung hindert Beginn oder Weiterlauf der Frist.«). Eine Aufforderung ohne oder vor der Kenntnis ist eine unmögliche Eingabe (`aufforderung_vor_kenntnis`: `none`), ebenso eine Antwort ohne oder vor der Aufforderung.
* **Dauer der Hemmung (Anwendung):** „für die dort bestimmte Frist“ (drei Monate nach § 9 Abs 1) rechnet das Modell als Monatsfrist ab dem Tag der Aufforderung (`AHG.Haftung.hemmungEnde`); bei einer eindeutigen Antwort innerhalb dieser Frist endet die Hemmung mit deren Zustellung. Ob der Zugangstag zählt und ob die drei Monate an einem freien Tag erst am nächsten Werktag enden, ist offen; zwischen den Enden ist das Ergebnis `offen`.
* **COVID-19 (§ 2 1. COVID-19-JuBG, `NOR40221458`):** Die Zeit vom 22. März bis 30. April 2020 wird in die Frist zur Klage nicht eingerechnet (wie im `AHG.Haftung`-Modell; Tage, die auch durch die Aufforderung gehemmt sind, zählen einmal). Ob das auch für das Jahr nach Rechtskraft gilt, ist offen.
* **Hemmung bei Wiederaufnahme (Anwendung):** Das Modell nimmt die Dauer als gegebene Zahl der Tage (`wiederaufnahmeTage`); der Aufrufer zählt nur Tage, die in die laufende Frist fallen und nicht schon nach dem COVID-19-Gesetz gehemmt sind, (vor dem Ende der Dreijahresfrist; Tage, die erst in das Mindestjahr nach Rechtskraft fallen, bildet das Modell nicht ab). Wann die Hemmung beginnt, sagt § 8 Abs 2 Satz 2 nicht ausdrücklich.
* **Zusammentreffen beider Hemmungen (Anwendung):** Ein Tag ist nur einmal gehemmt: Der Aufrufer zählt in `wiederaufnahmeTage` nur Tage, die nicht schon in die Hemmung durch die Aufforderung fallen. Das Modell addiert beide.
* **Hemmung und Mindestjahr nach Rechtskraft:** Endet die Hemmung vor dem Ende des Mindestjahrs, verlängert sie es nicht (wie OGH 1 Ob 373/98d zum AHG, als Analogie). Reicht sie darüber hinaus, rechnet das Modell beides; dazwischen ist die Verjährung `offen` (`beispiel_aufforderung_im_mindestjahr`).

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

* **„hinreichend deutlich“ (§ 9 Abs 2)** ist eine Wertung (`Aufforderung.hinreichendDeutlich`); ob überhaupt aufgefordert wurde, ist eine Tatsache (`Aufforderung.aufgefordert`). „soweit er den Ersatzanspruch anerkennt oder erfüllt“: Der Kostenersatz reicht nur so weit wie Anerkenntnis oder Erfüllung; das Modell sagt nur, ob es welchen gibt (`anerkanntOderErfuellt`). Feststehende Gründe schlagen offen: Hat die geschädigte Person vor Ablauf der drei Monate geklagt oder den Anspruch erst im Rechtsstreit geltend gemacht, steht der Kostenersatz bei Anerkenntnis fest, gleich was die Wertung ist (`klage_vor_frist_entscheidet`).
* **Strafbare Handlung (§ 8 Abs 1 Satz 2)** ist eine Wertung (`Verjaehrung.strafbar`, ohne Voreinstellung).
* **Eindeutigkeit der Antwort (§ 8 Abs 2, RS0126070)** ist eine Wertung; ist sie offen, liegt das Fristende zwischen dem mit und dem ohne Ende der Hemmung durch die Antwort (`klagefrist`).
* `KostenErgebnis` hat die Instanz `Verfeinerbar` (flach); `steg_kostenersatz_monoton` und `kostenersatz_exakt` sind bewiesen.

## Befunde

* **Fristende am freien Tag, in den Beispielen (`grenze_samstag`, `grenze_feiertag`):** Das Modell rechnet die Klagefrist über `Grundlagen.Fristende` (Voreinstellung der Beispiele: `Regel.zivilrecht`); eine Klage am nächsten Werktag ist rechtzeitig. Die Verschiebung macht das Ende nie früher (`klagefrist_nie_frueher`).
* **Die Aufforderung verkürzt die Klagefrist nie (`steg_aufforderung_verlaengert`)**, und bis ein Jahr nach Rechtskraft gilt der Anspruch nicht als verjährt, mit oder ohne Hemmung und zehn Jahre (`rechtskraft_haelt_unverjaehrt`).
* **Ob eine Antwort die Hemmung beendet, hängt an ihrer Eindeutigkeit (`antwort_offen_beispiel`, RS0126070):** Ist sie offen, ist zwischen den beiden Fristenden auch die Verjährung offen.
* **Eine Hemmung, die vor dem Ende des Mindestjahrs endet, verlängert es nicht (`beispiel_mindestjahr_hemmung_davor`).**
* **Grenzen des Befunds:** Die Sätze gelten für die Rechenregeln des Modells (Lesarten und Anwendungen oben), nicht als Aussage über jeden Einzelfall.

## Nicht modelliert

* Die Dauer des Kostenersatzes („für die Dauer von drei Monaten ab Geltendmachung, längstens jedoch bis zum Schluss der mündlichen Streitverhandlung“), die Höhe nach § 45 ZPO, die Verfahrenshilfe (§ 9 Abs 1 Satz 2), die Verordnung nach § 9 Abs 3.
* Die Verweise des § 7 Satz 2 auf §§ 3, 4, 5 und 6 Abs 2 AHG (Schranken und Verjährung des Rückersatzes: `befugt` heißt nur Befugnis dem Grunde nach) und des § 12 Abs 1 auf §§ 9, 10, 13, 14 AHG (die Rückersatzverjährung steht im `AHG.Haftung`-Modell nach § 6 Abs 2 AHG), die Zuständigkeit (§ 9 AHG), die Pflicht zur Verständigung der Finanzprokuratur (§ 11 Abs 1 Satz 2, Abs 3), der Aufschub von Erklärung und Zahlung (§ 11 Abs 1 Satz 1) und die Unterbrechung eines anhängigen Rechtsstreits (Satz 4).
* Daten vor dem 1. Jänner 2000 und unmögliche Eingaben: `klagefrist` gibt `none` (die Tageszählung beginnt erst 2000).
* Was „Verjährung“ im Streit bedeutet (Einwendung), das Verhältnis zu den allgemeinen Hemmungsgründen des ABGB, Zinsen.
* § 12 Abs 2 (kein Anspruch gegen das Organ im ordentlichen Rechtsweg) und sein Verhältnis zum Amtshaftungsgesetz (§ 1 Abs 2 StEG); § 2 Abs 2 (das schädigende Organ haftet nicht).
* Ob nach der Rechtskraft des wiederaufgenommenen Verfahrens überhaupt zurückzufordern ist (Ausgang des Verfahrens, § 11 Abs 2): `rueckforderungVoraussetzungenErfuellt` prüft nur den Verbrauch in gutem Glauben und die Verfahrenslage.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7, 8, 9, 11, 12 StEG; OGH RS0126070, RS0126596, § 2 1. COVID-19-JuBG | `rechtskraft_haelt_unverjaehrt`, `steg_aufforderung_verlaengert`, `grenze_samstag`

namespace AustrianLawLean.StEG.Verfahren

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.AHG.Haftung (Antwort)
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.ABGB.Schadenersatz (Verschuldensgrad)

/-! ## Verjährung (§ 8) -/

/-- Eingaben zur Verjährung eines Ersatzanspruchs nach § 8 StEG. Alle Felder sind Pflichtfelder ohne Voreinstellung. -/
structure Verjaehrung where
  /-- Tag, an dem der geschädigten Person die anspruchsbegründenden Voraussetzungen bekannt geworden sind (Abs 1 Satz 1); `none`: nicht bekannt geworden (Satz 2). -/
  kenntnis : Option Datum
  /-- Tag der Festnahme oder, ohne Festnahme, des Beginns der Anhaltung (Abs 1 Satz 2, Lesart zum Beginn). -/
  festnahme : Datum
  /-- Abs 1 Satz 2: Ist der Schaden aus einer gerichtlich strafbaren Handlung entstanden, die nur vorsätzlich begangen werden kann und mit mehr als einjähriger Freiheitsstrafe bedroht ist? -/
  strafbar : Wertung
  /-- Tag der Rechtskraft der Entscheidung oder Verfügung, aus der der Ersatzanspruch abgeleitet wird, falls es eine gibt (Abs 1 Satz 1). -/
  rechtskraft : Option Datum
  /-- Tag, an dem die schriftliche Aufforderung nach § 9 Abs 1 dem Bund zugegangen ist, falls sie erging (Abs 2 Satz 1; dass es auf den Zugang ankommt, ist eine Lesart). Eine Antwort liegt nicht vor diesem Tag. -/
  aufforderung : Option Datum
  /-- Die Antwort des Bundes, falls eine zugestellt wurde (Eindeutigkeit nach RS0126070). -/
  antwort : Option Antwort
  /-- Abs 2 Satz 2: Zahl der Tage innerhalb der laufenden Frist, die nicht schon durch die Aufforderung gehemmt sind und in denen ein Strafverfahren zum Nachteil der geschädigten Person wiederaufgenommen war (bis zur Rechtskraft), sonst 0. Tage, die schon nach dem COVID-19-Gesetz gehemmt sind, zählt der Aufrufer nicht mit. -/
  wiederaufnahmeTage : Nat

/-- Die Eingaben als Eingaben des AHG-Modells, mit der Festnahme an der Stelle der Entstehung des Schadens. Beide Module rechnen die Fristen mit derselben Funktion (`AHG.Haftung.rechnung`). -/
def alsAhg (v : Verjaehrung) : AHG.Haftung.Verjaehrung :=
  { kenntnis := v.kenntnis, entstehung := v.festnahme, strafbar := v.strafbar, rechtskraft := v.rechtskraft,
    aufforderung := v.aufforderung, antwort := v.antwort }

/-- § 8: Die Klagefrist unter der Zeitschranke (§ 14 Abs 1), ohne Prüfung des Beginns: ihr letzter Tag, oder zwei mögliche, wenn eine offene Frage (strafbare Handlung, Eindeutigkeit der Antwort,
    Mindestjahr, Verhältnis der drei zu den zehn Jahren, Notifikation des Karfreitags) das Ergebnis ändert. -/
def klagefristRechnung (v : Verjaehrung) (r : Regel) (k : Fristkalender) : Ende :=
  AHG.Haftung.rechnung (alsAhg v) v.wiederaufnahmeTage true r k

/-- § 8 mit § 14 Abs 1: Die Klagefrist; `none` für einen Freiheitsentzug, der vor dem 1. Jänner 2005 begonnen hat (nicht modelliert), und wenn ein Datum vor dem Jahr 2000 liegt. -/
def klagefrist (v : Verjaehrung) (r : Regel) (k : Fristkalender) : Option Ende :=
  if StEG.Anspruch.regime v.festnahme = .vorStEG2005 then none
  else if AHG.Haftung.zaehlbar (alsAhg v) then some (klagefristRechnung v r k) else none

/-- § 8: Ist der Ersatzanspruch am Tag `klage` verjährt? `offen`, wenn der Tag zwischen den möglichen Fristenden liegt; `none` wie `klagefrist`. -/
def verjaehrt (v : Verjaehrung) (r : Regel) (k : Fristkalender) (klage : Tag) : Option Wertung :=
  (klagefrist v r k).map fun e => (e.rechtzeitig klage).nicht

/-- **Satz (Aufforderung verkürzt nie):** Unter jeder Annahme ist die Klagefrist mit einer Aufforderung mindestens so lang wie ohne. -/
theorem steg_aufforderung_verlaengert (v : Verjaehrung) (a : Datum) (r : Regel) (k : Fristkalender) (kf s e p m : Bool) :
    AHG.Haftung.endeUnter (alsAhg { v with aufforderung := none }) v.wiederaufnahmeTage r k kf s e p m
      ≤ AHG.Haftung.endeUnter (alsAhg { v with aufforderung := some a }) v.wiederaufnahmeTage r k kf s e p m :=
  AHG.Haftung.aufforderung_verlaengert (alsAhg v) a v.wiederaufnahmeTage r k kf s e p m

/-- **Satz (Wiederaufnahme verkürzt nie):** Mehr Tage der Wiederaufnahme ergeben nie ein früheres Fristende. -/
theorem wiederaufnahme_hemmt (v : Verjaehrung) (n : Nat) (r : Regel) (k : Fristkalender) (kf s e p g : Bool) :
    AHG.Haftung.endeUnter (alsAhg v) v.wiederaufnahmeTage r k kf s e p g ≤ AHG.Haftung.endeUnter (alsAhg v) (v.wiederaufnahmeTage + n) r k kf s e p g := by
  have hg : AHG.Haftung.grundEnde (alsAhg v) v.wiederaufnahmeTage r k kf s e p g ≤ AHG.Haftung.grundEnde (alsAhg v) (v.wiederaufnahmeTage + n) r k kf s e p g := by
    unfold AHG.Haftung.grundEnde
    have hz := AHG.Haftung.mitHemmung_mono (alsAhg v) r k kf e g (beginn := (alsAhg v).entstehung.toTag) (Nat.le_refl _)
      (show (plusJahre (alsAhg v).entstehung 10).toTag + v.wiederaufnahmeTage ≤ (plusJahre (alsAhg v).entstehung 10).toTag + (v.wiederaufnahmeTage + n) from
        Nat.add_le_add_left (Nat.le_add_right _ _) _)
    cases (alsAhg v).kenntnis with
    | none => exact hz
    | some d =>
      have hd := AHG.Haftung.mitHemmung_mono (alsAhg v) r k kf e g (beginn := d.toTag) (Nat.le_refl _)
        (show (plusJahre d 3).toTag + v.wiederaufnahmeTage ≤ (plusJahre d 3).toTag + (v.wiederaufnahmeTage + n) from
          Nat.add_le_add_left (Nat.le_add_right _ _) _)
      cases s <;> cases p <;> simp only [Bool.false_eq_true, ite_true, ite_false] <;> omega
  unfold AHG.Haftung.endeUnter
  apply verschiebeP_mono
  generalize (if g = true then AHG.Haftung.covidTage r k kf g (AHG.Haftung.mindestBeginn (alsAhg v)) (AHG.Haftung.mindestEnde (alsAhg v)) else 0) = c
  repeat' split
  all_goals omega

/-- **Satz (günstigere Zählung nie früher):** Die dem Geschädigten günstigere Zählung (Zugangstag, freies Ende der drei Monate, mitgehemmtes Mindestjahr) kommt nie auf ein früheres Ende. -/
theorem guenstig_nie_frueher (v : Verjaehrung) (r : Regel) (k : Fristkalender) (kf s e p : Bool) :
    AHG.Haftung.endeUnter (alsAhg v) v.wiederaufnahmeTage r k kf s e p false ≤ AHG.Haftung.endeUnter (alsAhg v) v.wiederaufnahmeTage r k kf s e p true := by
  have hg := AHG.Haftung.grundEnde_guenstig (alsAhg v) v.wiederaufnahmeTage r k kf s e p
  unfold AHG.Haftung.endeUnter
  apply verschiebeP_mono
  simp only [Bool.false_eq_true, ite_false, Nat.add_zero, Bool.false_and]
  generalize AHG.Haftung.covidTage r k kf true (AHG.Haftung.mindestBeginn (alsAhg v)) (AHG.Haftung.mindestEnde (alsAhg v)) = c
  repeat' split
  all_goals omega

/-- **Satz (Ablaufhemmung durch Rechtskraft):** Bis ein Jahr nach der Rechtskraft ist der Anspruch nie verjährt (Abs 1 Satz 1 „keinesfalls aber vor“), gleich ob die zehn Jahre
    abgelaufen sind und ob es Hemmungen gibt. -/
theorem rechtskraft_haelt_unverjaehrt (v : Verjaehrung) (d : Datum) (klage : Nat) (r : Regel) (k : Fristkalender)
    (hr : v.rechtskraft = some d) (hk : klage ≤ (plusJahre d 1).toTag) (hz : StEG.Anspruch.regime v.festnahme ≠ .vorStEG2005)
    (h0 : AHG.Haftung.zaehlbar (alsAhg v) = true) :
    verjaehrt v r k klage = some .nein := by
  have hm : AHG.Haftung.mindestEnde (alsAhg v) = (plusJahre d 1).toTag := by simp [AHG.Haftung.mindestEnde, alsAhg, hr]
  have h : ∀ kf s e, klage ≤ AHG.Haftung.endeUnter (alsAhg v) v.wiederaufnahmeTage r k kf s e false false := fun kf s e =>
    Nat.le_trans hk (hm ▸ AHG.Haftung.mindestEnde_le_endeUnter (alsAhg v) v.wiederaufnahmeTage r k kf s e false false)
  have haus : ∀ a b : Nat, klage ≤ a → klage ≤ (Ende.aus a b).frueh := fun a b ha => by rw [aus_frueh]; exact ha
  have hfr : klage ≤ (klagefristRechnung v r k).frueh := by
    unfold klagefristRechnung AHG.Haftung.rechnung
    apply haus
    unfold Fristkalender.auswerten
    cases k.karfreitagNotifiziert with
    | ja => exact h true _ _
    | nein => exact h false _ _
    | offen => exact haus _ _ (h false _ _)
  simp only [verjaehrt, klagefrist, hz, h0, ite_true, ite_false, Option.map_some]
  rw [rechtzeitig_ja_wenn_le_frueh _ _ hfr]
  rfl

/-- **Satz (strafbare Handlung verkürzt nie):** Unter gleichen übrigen Annahmen endet die Frist mit der strafbaren Handlung nie früher. -/
theorem zehn_jahre_nie_kuerzer (v : Verjaehrung) (r : Regel) (k : Fristkalender) (kf e p m : Bool) :
    AHG.Haftung.endeUnter (alsAhg v) v.wiederaufnahmeTage r k kf false e p m ≤ AHG.Haftung.endeUnter (alsAhg v) v.wiederaufnahmeTage r k kf true e p m :=
  AHG.Haftung.strafbar_nie_kuerzer (alsAhg v) v.wiederaufnahmeTage r k kf e p m

/-- **Satz (RS0126070, nie länger):** Ist die Antwort eindeutig, hemmt die Aufforderung nie länger als bei einer nicht eindeutigen. -/
theorem eindeutige_antwort_nie_laenger (r : Regel) (k : Fristkalender) (kf g : Bool) (a : Datum) (w : Option Antwort) :
    AHG.Haftung.hemmungEnde r k kf true g a w ≤ AHG.Haftung.hemmungEnde r k kf false g a w := by
  unfold AHG.Haftung.hemmungEnde
  dsimp only
  cases w <;> simp <;> omega

/-- **Satz (RS0126070, nicht eindeutig; ausgewiesen: folgt aus der Definition):** Eine nicht eindeutige Antwort auf eine Aufforderung ergibt dieselbe Klagefrist wie keine Antwort. -/
theorem nicht_eindeutig_wie_keine (v : Verjaehrung) (a : Datum) (z : Tag) (r : Regel) (k : Fristkalender) (h : v.aufforderung = some a) (ha : a.toTag ≤ z) :
    klagefrist { v with antwort := some ⟨z, .nein⟩ } r k = klagefrist { v with antwort := none } r k := by
  have hz : AHG.Haftung.zaehlbar (alsAhg { v with antwort := some ⟨z, .nein⟩ }) = AHG.Haftung.zaehlbar (alsAhg { v with antwort := none }) := by
    simp [AHG.Haftung.zaehlbar, AHG.Haftung.moeglich, alsAhg, h, ha]
  unfold klagefrist
  rw [hz]
  rfl

/-- **Satz (Verhältnis zu § 6 AHG):** Ohne Wiederaufnahme, mit Freiheitsentzug ab 2005 und wenn die Kenntnis nie eintrat oder ab der Festnahme und so früh eintrat, dass die drei Jahre nicht
    nach den zehn Jahren enden, rechnet § 8 StEG dieselbe Klagefrist wie § 6 AHG mit der Festnahme als Entstehung des Schadens. Wo die drei Jahre nach den zehn enden, gehen beide
    auseinander (`beispiel_ahg_und_steg`). -/
theorem steg_gleich_ahg (v : Verjaehrung) (r : Regel) (k : Fristkalender) (h0 : v.wiederaufnahmeTage = 0)
    (hz : StEG.Anspruch.regime v.festnahme ≠ .vorStEG2005)
    (hf : AHG.Haftung.fassungsbereinigt (alsAhg v) = alsAhg v)
    (hk : ∀ d, v.kenntnis = some d → v.festnahme.toTag ≤ d.toTag ∧ (plusJahre d 3).toTag ≤ (plusJahre v.festnahme 10).toTag) :
    klagefrist v r k = AHG.Haftung.klagefrist (alsAhg v) r k := by
  have hg : ∀ kf s e g, AHG.Haftung.grundEnde (alsAhg v) 0 r k kf s e true g = AHG.Haftung.grundEnde (alsAhg v) 0 r k kf s e false g := by
    intro kf s e g
    unfold AHG.Haftung.grundEnde
    cases hd : v.kenntnis with
    | none => simp [alsAhg, hd]
    | some d =>
      obtain ⟨hb, he⟩ := hk d hd
      have h := AHG.Haftung.mitHemmung_mono (alsAhg v) r k kf e g (beginn := d.toTag) (beginn' := v.festnahme.toTag)
        (ende := (plusJahre d 3).toTag + 0) (ende' := (plusJahre v.festnahme 10).toTag + 0) hb (by omega)
      have hkn : (alsAhg v).kenntnis = some d := hd
      have hen : (alsAhg v).entstehung = v.festnahme := rfl
      simp only [hkn, hen]
      cases s <;> simp only [Bool.false_eq_true, ite_true, ite_false] <;> omega
  have hu : ∀ kf s e g, AHG.Haftung.endeUnter (alsAhg v) 0 r k kf s e true g = AHG.Haftung.endeUnter (alsAhg v) 0 r k kf s e false g := by
    intro kf s e g
    unfold AHG.Haftung.endeUnter
    rw [hg]
  have hr : klagefristRechnung v r k = AHG.Haftung.rechnung (alsAhg v) 0 false r k := by
    unfold klagefristRechnung AHG.Haftung.rechnung
    rw [h0]
    simp only [hu]
  unfold klagefrist AHG.Haftung.klagefrist
  rw [ite_eq_right hz, hr, hf]

/-- Beispiel: Kenntnis am 10. Jänner 2026, keine Rechtskraft, keine Aufforderung. -/
def beispielVerjaehrung : Verjaehrung where
  kenntnis := some ⟨2026, 1, 10⟩
  festnahme := ⟨2025, 11, 1⟩
  strafbar := .nein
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
    beispielVerjaehrt { beispielVerjaehrung with kenntnis := some ⟨2026, 9, 15⟩ } (tagNr 2029 9 17) = some .nein ∧
    beispielVerjaehrt { beispielVerjaehrung with kenntnis := some ⟨2026, 9, 15⟩ } (tagNr 2029 9 18) = some .ja ∧
    verjaehrt { beispielVerjaehrung with kenntnis := some ⟨2026, 9, 15⟩ } .keine (argKalender .offen) (tagNr 2029 9 16) = some .ja := by decide +kernel

/-- **Satz (Zehnjahresfrist und Feiertag):** Mit strafbarer Handlung endet die Frist rechnerisch am 1. November 2035 (Allerheiligen, Donnerstag): Sie rückt auf Freitag, den 2. November. -/
theorem grenze_feiertag :
    beispielVerjaehrt { beispielVerjaehrung with strafbar := .ja } (tagNr 2035 11 2) = some .nein ∧
    beispielVerjaehrt { beispielVerjaehrung with strafbar := .ja } (tagNr 2035 11 3) = some .ja := by decide +kernel

/-- **Beispiel (späte Kenntnis, offene Lesart zu Satz 2):** Kenntnis am 1. Dezember 2033, drei Jahre enden nach den zehn: Bis 2. November 2035 nicht verjährt, ab 2. Dezember 2036 verjährt,
    dazwischen `offen`. -/
theorem beispiel_zehn_jahre_lesart :
    let v := { beispielVerjaehrung with kenntnis := some ⟨2033, 12, 1⟩ }
    beispielVerjaehrt v (tagNr 2035 11 2) = some .nein ∧ beispielVerjaehrt v (tagNr 2035 11 3) = some .offen ∧
    beispielVerjaehrt v (tagNr 2036 12 1) = some .offen ∧ beispielVerjaehrt v (tagNr 2036 12 2) = some .ja := by decide +kernel

/-- **Beispiel (AHG und StEG):** Dieselbe Lage nach § 6 AHG: Die zehn Jahre gelten (RS0130160), ab dem 3. November 2035 ist der Anspruch verjährt; nach § 8 StEG ist es `offen`. -/
theorem beispiel_ahg_und_steg :
    let v := { beispielVerjaehrung with kenntnis := some ⟨2033, 12, 1⟩ }
    AHG.Haftung.verjaehrt (alsAhg v) Regel.zivilrecht (argKalender .offen) (tagNr 2035 11 3) = some .ja ∧
    beispielVerjaehrt v (tagNr 2035 11 3) = some .offen := by decide +kernel

/-- **Satz (vor dem Jahr 2000 keine Frist):** Rechtskraft am 31. Dezember 1999: keine Antwort; am 1. Jänner 2000 schon. -/
theorem beispiel_verjaehrung_vor_2000 :
    beispielVerjaehrt { beispielVerjaehrung with rechtskraft := some ⟨1999, 12, 31⟩ } (tagNr 2029 1 1) = none ∧
    beispielVerjaehrt { beispielVerjaehrung with rechtskraft := some ⟨2000, 1, 1⟩ } (tagNr 2029 1 1) = some .nein := by decide +kernel

/-- **Satz (Wiederaufnahme und Aufforderung):** 100 Tage Wiederaufnahme verschieben das Ende auf den 20. April 2029 (Freitag); eine Aufforderung am 1. Februar 2029
    (nach dem 10. Jänner, aber vor dem 20. April) hemmt noch 89 oder, mit dem Tag des Zugangs und dem Werktag nach dem 1. Mai, 91 Tage: bis 18. oder 20. Juli 2029. -/
theorem beispiel_aufforderung_in_wiederaufnahme :
    beispielVerjaehrt { beispielVerjaehrung with wiederaufnahmeTage := 100, aufforderung := some ⟨2029, 2, 1⟩ } (tagNr 2029 7 18) = some .nein ∧
    beispielVerjaehrt { beispielVerjaehrung with wiederaufnahmeTage := 100, aufforderung := some ⟨2029, 2, 1⟩ } (tagNr 2029 7 19) = some .offen ∧
    beispielVerjaehrt { beispielVerjaehrung with wiederaufnahmeTage := 100, aufforderung := some ⟨2029, 2, 1⟩ } (tagNr 2029 7 21) = some .ja := by decide +kernel

/-- **Satz (Aufforderung und Antwort, beidseitig):** Aufforderung am 1. Dezember 2028 hemmt drei Monate, 90 Tage oder mit dem Tag des Zugangs 91: Ende am 10. oder 11. April 2029 statt am 10. Jänner 2029.
    Eine eindeutige Antwort, die am 15. Dezember 2028 zugestellt wird, beendet die Hemmung nach 14 oder 15 Tagen: Ende am 24. oder 25. Jänner 2029. -/
theorem beispiel_aufforderung :
    beispielVerjaehrt { beispielVerjaehrung with aufforderung := some ⟨2028, 12, 1⟩ } (tagNr 2029 4 10) = some .nein ∧
    beispielVerjaehrt { beispielVerjaehrung with aufforderung := some ⟨2028, 12, 1⟩ } (tagNr 2029 4 11) = some .offen ∧
    beispielVerjaehrt { beispielVerjaehrung with aufforderung := some ⟨2028, 12, 1⟩ } (tagNr 2029 4 12) = some .ja ∧
    beispielVerjaehrt { beispielVerjaehrung with aufforderung := some ⟨2028, 12, 1⟩, antwort := some ⟨tagNr 2028 12 15, .ja⟩ } (tagNr 2029 1 24) = some .nein ∧
    beispielVerjaehrt { beispielVerjaehrung with aufforderung := some ⟨2028, 12, 1⟩, antwort := some ⟨tagNr 2028 12 15, .ja⟩ } (tagNr 2029 1 25) = some .offen ∧
    beispielVerjaehrt { beispielVerjaehrung with aufforderung := some ⟨2028, 12, 1⟩, antwort := some ⟨tagNr 2028 12 15, .ja⟩ } (tagNr 2029 1 26) = some .ja := by decide +kernel

/-- **Beispiel (offene Eindeutigkeit):** Dieselbe Antwort ohne Entscheidung, ob sie eindeutig ist: Bis 24. Jänner 2029 nicht verjährt, nach dem 11. April 2029 verjährt, dazwischen `offen`. -/
theorem antwort_offen_beispiel :
    let v := { beispielVerjaehrung with aufforderung := some ⟨2028, 12, 1⟩, antwort := some ⟨tagNr 2028 12 15, .offen⟩ }
    beispielVerjaehrt v (tagNr 2029 1 24) = some .nein ∧ beispielVerjaehrt v (tagNr 2029 1 25) = some .offen ∧
    beispielVerjaehrt v (tagNr 2029 4 11) = some .offen ∧ beispielVerjaehrt v (tagNr 2029 4 12) = some .ja := by decide +kernel

/-- **Beispiel (Hemmung vor dem Mindestjahr):** Kenntnis 10. Jänner 2026, Aufforderung 1. Februar 2026, Rechtskraft 1. Dezember 2028: Die Hemmung endet lange vor dem Mindestjahr und verlängert es
    nicht (wie 1 Ob 373/98d zum AHG): Ende am Montag, 3. Dezember 2029. -/
theorem beispiel_mindestjahr_hemmung_davor :
    let v := { beispielVerjaehrung with rechtskraft := some ⟨2028, 12, 1⟩, aufforderung := some ⟨2026, 2, 1⟩ }
    beispielVerjaehrt v (tagNr 2029 12 3) = some .nein ∧ beispielVerjaehrt v (tagNr 2029 12 4) = some .ja := by decide +kernel

/-- **Beispiel (Aufforderung erst im Mindestjahr, offen):** Kenntnis 10. Jänner 2026, Rechtskraft 1. Februar 2028, Aufforderung 31. Jänner 2029, also nach Ablauf der drei Jahre. Die Hemmung
    reicht über das Ende des Mindestjahrs hinaus: Bis 1. Februar 2029 nicht verjährt, bis 2. Mai 2029 `offen`, danach verjährt. -/
theorem beispiel_aufforderung_im_mindestjahr :
    let v := { beispielVerjaehrung with rechtskraft := some ⟨2028, 2, 1⟩, aufforderung := some ⟨2029, 1, 31⟩ }
    beispielVerjaehrt v (tagNr 2029 2 1) = some .nein ∧ beispielVerjaehrt v (tagNr 2029 2 2) = some .offen ∧
    beispielVerjaehrt v (tagNr 2029 5 2) = some .offen ∧ beispielVerjaehrt v (tagNr 2029 5 3) = some .ja := by decide +kernel

/-- **Beispiel (Aufforderung am letzten Tag und danach):** Eine Aufforderung am 10. Jänner 2029 hemmt noch (Ende am 10. oder 11. April 2029), eine am 11. Jänner nicht. -/
theorem beispiel_aufforderung_letzter_tag :
    beispielVerjaehrt { beispielVerjaehrung with aufforderung := some ⟨2029, 1, 10⟩ } (tagNr 2029 4 10) = some .nein ∧
    beispielVerjaehrt { beispielVerjaehrung with aufforderung := some ⟨2029, 1, 11⟩ } (tagNr 2029 1 11) = some .ja := by decide +kernel

/-- **Beispiel (Aufforderung vor der Kenntnis):** Wer die Voraussetzungen noch nicht kennt, kann nicht auffordern: Für eine Aufforderung am 1. Jänner 2026 bei Kenntnis am 10. Jänner 2026 gibt
    es keine Antwort, am 10. Jänner schon. -/
theorem aufforderung_vor_kenntnis :
    beispielVerjaehrt { beispielVerjaehrung with aufforderung := some ⟨2026, 1, 1⟩ } (tagNr 2029 4 3) = none ∧
    beispielVerjaehrt { beispielVerjaehrung with aufforderung := some ⟨2026, 1, 10⟩ } (tagNr 2029 4 3) = some .nein := by decide +kernel

/-- **Satz (Wiederaufnahme, Grenze):** 100 Tage Wiederaufnahme verschieben das Fristende vom 10. Jänner 2029 auf den 20. April 2029. -/
theorem beispiel_wiederaufnahme :
    beispielVerjaehrt { beispielVerjaehrung with wiederaufnahmeTage := 100 } (tagNr 2029 4 20) = some .nein ∧
    beispielVerjaehrt { beispielVerjaehrung with wiederaufnahmeTage := 100 } (tagNr 2029 4 21) = some .ja := by decide +kernel

/-- **Beispiel (letzter Tag der Dreijahresfrist am freien Tag, Aufforderung an diesem Tag):** Kenntnis am 15. September 2026, rechnerisches Ende am Samstag, 15. September 2029, verschoben auf
    Montag, 17. September. Eine Aufforderung an diesem Montag hemmt noch (Ende nach drei Monaten), eine am Dienstag nicht. -/
theorem beispiel_aufforderung_verschobener_letzter_tag :
    let v := { beispielVerjaehrung with kenntnis := some ⟨2026, 9, 15⟩ }
    beispielVerjaehrt { v with aufforderung := some ⟨2029, 9, 17⟩ } (tagNr 2029 12 17) = some .nein ∧
    beispielVerjaehrt { v with aufforderung := some ⟨2029, 9, 17⟩ } (tagNr 2029 12 18) = some .ja ∧
    beispielVerjaehrt { v with aufforderung := some ⟨2029, 9, 18⟩ } (tagNr 2029 9 18) = some .ja := by decide +kernel

/-- **Beispiel (Antwort nach Ablauf der drei Monate):** Eine eindeutige Antwort, die erst am 1. Juni 2029 zugestellt wird, verlängert die Hemmung nicht: Ende wie ohne Antwort am 10. oder 11. April 2029. -/
theorem beispiel_antwort_nach_drei_monaten :
    let v := { beispielVerjaehrung with aufforderung := some ⟨2028, 12, 1⟩, antwort := some ⟨tagNr 2029 6 1, .ja⟩ }
    beispielVerjaehrt v (tagNr 2029 4 10) = some .nein ∧ beispielVerjaehrt v (tagNr 2029 4 11) = some .offen ∧ beispielVerjaehrt v (tagNr 2029 4 12) = some .ja := by decide +kernel

/-- **Beispiel (§ 14 Abs 1, beide Seiten):** Festnahme am 31. Dezember 2004: keine Antwort; am 1. Jänner 2005 schon. -/
theorem beispiel_verjaehrung_uebergang :
    klagefrist { beispielVerjaehrung with festnahme := ⟨2004, 12, 31⟩ } Regel.zivilrecht (argKalender .offen) = none ∧
    beispielVerjaehrt { beispielVerjaehrung with festnahme := ⟨2004, 12, 31⟩ } (tagNr 2029 1 10) = none ∧
    beispielVerjaehrt { beispielVerjaehrung with festnahme := ⟨2005, 1, 1⟩ } (tagNr 2029 1 10) = some .offen := by decide +kernel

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
    AHG.Haftung.eindeutigkeit (alsAhg beispielVerjaehrung) = .nein := by
  decide

end AustrianLawLean.StEG.Verfahren
