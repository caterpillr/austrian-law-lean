import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.ZPO.UebergangRegel
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.EO.Zustaendigkeit5b
import AustrianLawLean.EO.Bewilligung7
import AustrianLawLean.EO.Vollstreckungsorgan24
import AustrianLawLean.EO.Vollzug16
import AustrianLawLean.EO.Mitwirkung27a
import AustrianLawLean.EO.Unterhaltsexekution
import AustrianLawLean.IO.Insolvenzgruende

/-!
# Offenkundige Zahlungsunfähigkeit (§ 49a EO)

Das Modul erfasst das Innehalten des Vollstreckungsorgans oder Verwalters bei offenkundiger Zahlungsunfähigkeit nach einem Ermittlungsvollzug (Abs 1), die Feststellung und Bekanntmachung durch das Exekutionsgericht, das Ruhen der Verfahren auf das bewegliche Vermögen und die Bewilligungssperre mit der Ausnahme für den Unterschiedsbetrag des § 291b Abs 3 (Abs 2), die Gründe der Fortsetzung mit der Dreimonatsfrist der Z 4 (Abs 3), die Dreijahresfrist im fortgesetzten Verfahren (Abs 4) und das Erlöschen des Pfandrechts (Abs 5). Die Zahlungsunfähigkeit rechnet `IO.Insolvenzgruende.zahlungsunfaehig`, den Unterschiedsbetrag `EO.Unterhaltsexekution.unterschiedsbetrag`, das Ruhen `Vollzug16.unter18`, das Vollstreckungsorgan `Mitwirkung27a.alsOrgan27a`, den offenen Fristrahmen `Bewilligung7.rahmen7`.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 49a (`NOR40233565`).

Zitate:
* **§ 49a EO:**
  * § 49a Abs 1: „Stellt sich in einem Exekutionsverfahren bei einem zur Ermittlung von Vermögen stattfindenden Vollzug durch das Vollstreckungsorgan oder einen Verwalter heraus, dass die verpflichtete Partei offenkundig zahlungsunfähig ist, so hat das Vollstreckungsorgan oder der Verwalter nach diesem Vollzug mit der Vollziehung der ihm aufgetragenen Exekutionshandlungen innezuhalten, soweit nicht Vermögensobjekte zugunsten des betreibenden Gläubigers verpfändet worden sind oder gesetzliche Pfandrechte bestehen.“
  * § 49a Abs 2 Satz 1: „Ist die verpflichtete Partei offenkundig zahlungsunfähig, so hat dies das Exekutionsgericht nach Einvernehmung der Parteien mit Beschluss festzustellen und nach Eintritt der Rechtskraft dieses Beschlusses die offenkundige Zahlungsunfähigkeit öffentlich bekanntzumachen.“
  * § 49a Abs 2 Satz 2: „Sämtliche Exekutionsverfahren des betreibenden Gläubigers auf das bewegliche Vermögen ruhen und werden nur auf Antrag des betreibenden Gläubigers fortgesetzt.“
  * § 49a Abs 2 Satz 3: „Ein auf das bewegliche Vermögen gerichteter Exekutionsantrag ist nur zu bewilligen, wenn Abs. 3 erfüllt ist oder soweit eine Unterhaltsexekution nach § 291b Abs. 1 auf den Unterschiedsbetrag nach § 291b Abs. 3 gerichtet ist.“
  * § 49a Abs 3 Satz 1: „Das Exekutionsverfahren ist auf Antrag des betreibenden Gläubigers fortzusetzen, wenn“
  * § 49a Abs 3 Z 1: „er bescheinigt, dass die Zahlungsunfähigkeit nicht mehr vorliegt, oder“
  * § 49a Abs 3 Z 2: „das Insolvenzgericht einen Antrag auf Eröffnung eines Insolvenzverfahrens mangels Zahlungsunfähigkeit oder mangels kostendeckenden Vermögens abgewiesen hat, oder“
  * § 49a Abs 3 Z 3: „ein über das Vermögen der verpflichteten Partei eröffnetes Insolvenzverfahren aufgehoben wurde oder“
  * § 49a Abs 3 Z 4: „nicht binnen drei Monaten über einen Antrag des betreibenden Gläubigers auf Eröffnung des Insolvenzverfahrens über das Vermögen der verpflichteten Partei entschieden wurde.“
  * § 49a Abs 4: „In einem fortgesetzten Verfahren sind Abs. 1 und 2 erst bei Vollzügen anzuwenden, die nach mehr als drei Jahre nach Bekanntmachung der offenkundigen Zahlungsunfähigkeit stattfinden.“
  * § 49a Abs 5 Satz 1: „Das bei einem zur Ermittlung von Vermögen stattfindenden Vollzug nach Abs. 1 begründete Pfandrecht erlischt,“
  * § 49a Abs 5 Z 1: „wenn das Verfahren nicht innerhalb von sechs Monaten nach rechtskräftiger Feststellung der offenkundigen Zahlungsunfähigkeit fortgesetzt wird und“
  * § 49a Abs 5 Z 2: „bei Eröffnung eines Insolvenzverfahrens über das Vermögen der verpflichteten Partei.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text: § 49a (1 Treffer, gelesen). VwGH/VfGH: nicht abgefragt. Rechtssatz im Wortlaut:
* § 49a, LG für ZRS Graz **RGZ0000100** (`ECLI:AT:LG00638:2024:RGZ0000100`, 4R64/24x; 2024-05-02; Gericht zweiter Instanz, nicht bindend): »1. Eine die offenkundige Zahlungsunfähigkeit der verpflichteten Partei aussprechende Entscheidung nach § 49a Abs 2 erster Satz EO ist eine solche über die Fortsetzung oder Aufschiebung der Exekution im Sinne des § 65 Abs 2 EO und daher ungeachtet der EUR 2.700,00 nicht übersteigenden betriebenen Forderung anfechtbar. 2. Nachdem die Exekutionsordnung eine Definition der „offenkundigen Zahlungsunfähigkeit“ nicht enthält, ist die Zahlungsunfähigkeit im Sinne der Bestimmung des § 66 IO und der dazu ergangenen Judikatur zu beurteilen. 3. Zahlungsunfähigkeit bedeutet demnach, dass die verpflichtete Partei mangels parater Zahlungsmittel nicht in der Lage ist, ihre fälligen Schulden zu bezahlen und sich die erforderlichen Zahlungsmittel voraussichtlich auch nicht alsbald beschaffen kann. Zahlungsunfähigkeit ist jedenfalls dann zu attestieren, wenn die verpflichtete Partei mehr als 5 % aller fälligen Schulden nicht begleichen kann oder – jedenfalls bei Unternehmern – nicht innerhalb einer Frist von drei Monaten die dafür erforderlichen Mittel beschaffen kann (3 Ob 99/10w [Pkt. VII. und VIII.]).« Einordnung: Punkt 2 und 3 gerechnet in `zahlungsunfaehig49a` (siehe Spannungen); Punkt 1 (Rekurs nach § 65 Abs 2) nicht modelliert; die Frist von drei Monaten bei Unternehmern ist Teil der Zahlungslage (Eingabe).

## Spannungen

### Begriff der Zahlungsunfähigkeit
**Art:** Gerichte

**Wortlaut:** § 49a Abs 1 EO: „Stellt sich in einem Exekutionsverfahren bei einem zur Ermittlung von Vermögen stattfindenden Vollzug durch das Vollstreckungsorgan oder einen Verwalter heraus, dass die verpflichtete Partei offenkundig zahlungsunfähig ist, so hat das Vollstreckungsorgan oder der Verwalter nach diesem Vollzug mit der Vollziehung der ihm aufgetragenen Exekutionshandlungen innezuhalten, soweit nicht Vermögensobjekte zugunsten des betreibenden Gläubigers verpfändet worden sind oder gesetzliche Pfandrechte bestehen.“ (`NOR40233565`)

**Rechtsprechung:** LG für ZRS Graz RGZ0000100, 4R64/24x, 2024-05-02 (Gericht zweiter Instanz): »Zahlungsunfähigkeit ist jedenfalls dann zu attestieren, wenn die verpflichtete Partei mehr als 5 % aller fälligen Schulden nicht begleichen kann«

**Modell:** Der Wortlaut definiert die Zahlungsunfähigkeit nicht. `zahlungsunfaehig49a` folgt dem Rechtssatz: § 66 IO nach `IO.Insolvenzgruende.zahlungsunfaehig` oder mehr als 5 % der fälligen Schulden unbeglichen. `zahlungsunfaehig49a_wie_66IO` zeigt, dass ohne Unbeglichenes genau das Modell des § 66 IO gilt, `zahlungsunfaehig49a_grenze` die Grenze bei 5 %, die das IO-Modell nicht kennt.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Beide Ziffern des Abs 5:** Satz 1 und die Ziffern sind mit ‚und‘ verbunden (‚nicht … fortgesetzt wird und‘ / ‚bei Eröffnung‘). Ob beide zusammen oder jede für sich das Erlöschen bewirken, sagt der Text nicht eindeutig; beide Lesarten (`Lesart49a`, `erloschen49a`). Die kumulative ist enger (`erloschen49a_kumulativ_staerker`).
* **Zählweise und freie Tage (Abs 3 Z 4, Abs 5 Z 1):** Ob der Tag gleicher Zahl noch zur Frist gehört und ob ein Ende an einem freien Tag verschoben wird, sagt der Text nicht: `offen` zwischen den Enden (`Bewilligung7.rahmen7`, `z4_49a_feiertag`, `erloschen49a_feiertag`).
* **Mehr als drei Jahre (Abs 4):** ‚nach mehr als drei Jahre nach Bekanntmachung‘: ohne Verschiebung, ab dem Tag nach dem Tag gleicher Zahl (`anwendbar49a`); ‚erst‘ ist notwendige Bedingung: davor ausgeschlossen, danach und ohne fortgesetztes Verfahren sagt Abs 4 nichts (‚nicht geregelt‘), Abs 1 und 2 gelten dann aus sich.
* **Ruhen (Abs 2 Satz 2):** Ab wann die Verfahren ruhen (Beschluss, Rechtskraft oder Bekanntmachung), sagt der Text nicht; das Modell nimmt die Feststellung als Eingabe (`ruht49a`).
* **Einvernehmung (Abs 2 Satz 1):** Vor der Einvernehmung der Parteien ist die Feststellung ‚nicht geregelt‘ (`feststellung49a`); die Folgen einer unterlassenen Einvernehmung sagt § 49a nicht.

## Befunde

* **Abgleich mit `IO.Insolvenzgruende` (`zahlungsunfaehig49a_wie_66IO`):** Für alle Zahlungslagen und fälligen Beträge gilt ohne Unbeglichenes die Zahlungsunfähigkeit nach § 66 IO; mit 50,01 von 1 000 Euro unbeglichen ist die Partei nach dem Rechtssatz zahlungsunfähig, nach dem IO-Modell nicht (`zahlungsunfaehig49a_grenze`).
* **Abweichung von § 18 Abs 3 (`fortsetzung49a_und_18`):** Ein nach § 18 Abs 2 ruhendes Verfahren ist nach sechs Monaten auf Antrag fortzusetzen (`Vollzug16.fortsetzung18`), ein nach § 49a ruhendes nur mit einem Grund des Abs 3.
* **Unterschiedsbetrag (`bewilligung49a_grenze`):** Monatlicher Richtsatz 1 250 Euro, eine unterhaltsberechtigte und betreibende Person, Berechnungsgrundlage 2 000 Euro: bis 609,35 Euro (`EO.Unterhaltsexekution.unterschiedsbetrag`) trotz Feststellung nicht gesperrt, 609,36 Euro ausgeschlossen.
* **Drei Jahre (`anwendbar49a_grenze`):** Bekanntmachung am 8. 12. 2023: Vollzug am 8. 12. 2026 ausgeschlossen, am 9. 12. 2026 schließt Abs 4 nicht mehr aus (Innehalten und Feststellung wieder Pflicht).
* **Feiertag (`z4_49a_feiertag`, `erloschen49a_feiertag`):** Drei Monate ab 8. 9. 2026 und sechs Monate ab 8. 6. 2026 enden am Feiertag 8. 12. 2026; am 9. 12. `offen`, ab 10. 12. abgelaufen.
* **Kumulativ enger (`erloschen49a_kumulativ_staerker`):** Für alle Eingaben: Erloschen nach der kumulativen Lesart heißt erloschen nach der Lesart, nach der jede Ziffer genügt.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht = `besteht`; ‚nur auf Antrag‘, ‚nur zu bewilligen, wenn‘ und ‚erst‘ = notwendige Bedingung (`ausgeschlossen`, wo sie fehlt); der Text schweigt = ‚nicht geregelt‘.
* Vollzug, Antrag, Einvernehmung, Rechtskraft, Bekanntmachung, Eröffnung, Abweisung, Aufhebung und Tage sind Tatsachen (Eingaben); offenkundige Zahlungsunfähigkeit und Bescheinigung sind Wertungen, die Zahlungslage nach § 66 IO wie in `IO.Insolvenzgruende`. Beträge in Cent, Tage als `KalenderTag`.

## Mutationstest

`tools/mutiere.py` mit `-j 1` (ohne die Muster `musterLage49a` und `musterUnterhalt49a`): 88 Mutanten, 65 gültig, 53 getötet, 12 überlebt, 23 ungültig. Sechs Überlebende sind nach Ergänzung der Sätze getötet, alle Grenzen am selben Tag oder Betrag (`zahlungsunfaehig49a_grenze`, `anwendbar49a_grenze`, `z4_49a_feiertag`, `erloschen49a_feiertag` für `vor49a`, `z2_49a` und `erloschenNach49a`); Nachlauf (`-j 1 --def zahlungsunfaehig49a --def anwendbar49a --def z4_49a --def vor49a --def z2_49a --def erloschenNach49a`): 40 Mutanten, 27 gültig, 25 getötet, 2 überlebt, 13 ungültig.

Die übrigen 6 Überlebenden sind gleichwertig: vertauschte Argumente des Kleene-‚oder‘ (`bewilligung49a`, `gruende49a`), von `verknuepft49a` (‚und‘ und ‚oder‘ sind kommutativ) und von `Zustaendigkeit5b.beide5b` (`erloschen49a`); ‚<‘ statt ‚≤‘ zwischen Entscheidungs- oder Fortsetzungstag und Tag (`z4_49a`, `z1_49a`; bei Gleichheit rechnen beide Zweige denselben Tag).

Nachlauf nach dem Review (`-j 1 --def anwendbar49a --def innehalten49a --def feststellung49a`, Abs 4 nach den drei Jahren ‚nicht geregelt‘): 16 Mutanten, 12 gültig, 12 getötet, 0 überlebt, 4 ungültig.

## Nicht modelliert

Nicht abgebildet sind die Form der öffentlichen Bekanntmachung, der Rekurs gegen die Feststellung (RGZ0000100 Punkt 1, § 65 Abs 2), die übrigen Voraussetzungen der Bewilligung, gesetzliche Pfandrechte im Einzelnen (Eingabe) und die Verwertung.

Alle Stellen des § 49a sind in Definitionen oder Sätzen zugeordnet; es gibt keine `@nicht-modelliert`-Stelle.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 49a EO, LG für ZRS Graz RGZ0000100 | `zahlungsunfaehig49a_wie_66IO`, `zahlungsunfaehig49a_grenze`, `fortsetzung49a_und_18`, `bewilligung49a_grenze`, `erloschen49a_feiertag`, `erloschen49a_kumulativ_staerker`

namespace AustrianLawLean.EO.Zahlungsunfaehigkeit49a

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Vollstreckungsorgan24 (Bediensteter24)

/-! ## Zahlungsunfähigkeit (Rechtsprechung zu § 49a) -/

/-- **§ 49a Abs 1 und 2 mit LG für ZRS Graz RGZ0000100 (Lesart eines Gerichts zweiter Instanz):** Ist die verpflichtete Partei zahlungsunfähig? Die EO definiert den Begriff nicht; nach RGZ0000100 gilt § 66 IO (`IO.Insolvenzgruende.zahlungsunfaehig`), und Zahlungsunfähigkeit ist ‚jedenfalls‘ anzunehmen, wenn mehr als 5 % aller fälligen Schulden nicht beglichen werden können (Kreuzmultiplikation in Cent). Keine fälligen Schulden oder mehr unbeglichen als fällig: `none`. Ob sie ‚offenkundig‘ ist, bleibt eine eigene Wertung (`innehalten49a`, `feststellung49a`).
    * @key p49a/abs1 -/
def zahlungsunfaehig49a (l : IO.Insolvenzgruende.Zahlungslage) (unbeglichen faellig : Nat) : Option Wertung :=
  if faellig = 0 ∨ faellig < unbeglichen then none
  else some (Wertung.ofBool (IO.Insolvenzgruende.zahlungsunfaehig l || decide (5 * faellig < 100 * unbeglichen)))

/-! ## Innehalten des Vollstreckungsorgans (§ 49a Abs 1 und 4) -/

/-- **§ 49a Abs 4:** Sind Abs 1 und 2 auf einen Vollzug am Tag `vollzug` anzuwenden? In einem nach der Bekanntmachung (Tag `bekanntmachung`) fortgesetzten Verfahren ‚erst bei Vollzügen, die nach mehr als drei Jahre nach Bekanntmachung … stattfinden‘ (`Datum.plusJahre`, Tag gleicher Zahl noch nicht; keine Verschiebung, weil kein Fristende für eine Handlung): vorher `ausgeschlossen`. ‚erst‘ ist nur eine notwendige Bedingung: danach und ohne fortgesetztes Verfahren (`bekanntmachung` = `none`) sagt Abs 4 nichts (‚nicht geregelt‘); die Anwendung folgt dann aus Abs 1 und 2 selbst (`innehalten49a`, `feststellung49a` lesen nur den Ausschluss). Vollzug vor der Bekanntmachung: `none`.
    * @key p49a/abs4 -/
def anwendbar49a (bekanntmachung : Option KalenderTag) (vollzug : KalenderTag) : Option Ausgang :=
  match bekanntmachung with
  | none => some .nichtGeregelt
  | some b =>
    if vollzug.val.toTag < b.val.toTag then none
    else if (Datum.plusJahre b.val 3).toTag < vollzug.val.toTag then some .nichtGeregelt
    else some .ausgeschlossen

/-- Wer den Vollzug zur Ermittlung von Vermögen durchführt (§ 49a Abs 1). -/
inductive Vollziehender49a where
  /-- Eine Person als Vollstreckungsorgan (§ 24, `Vollstreckungsorgan24.vollstreckungsorgan24`). -/
  | organ (b : Bediensteter24) (besondererFall geeignet : Wertung)
  /-- Ein Verwalter (§ 20, `Vollzug16.Organ16.verwalter`). -/
  | verwalter
  /-- Das Gericht selbst. -/
  | gericht
  deriving DecidableEq, Repr

/-- **§ 49a Abs 1 mit Abs 4:** Hat der Vollziehende nach diesem Vollzug mit den aufgetragenen Exekutionshandlungen innezuhalten? Bei einem zur Ermittlung von Vermögen stattfindenden Vollzug (Tatsache), wenn sich offenkundige Zahlungsunfähigkeit herausstellt (Wertung): Pflicht für das Vollstreckungsorgan (`Mitwirkung27a.alsOrgan27a`) und den Verwalter; das Gericht nennt Abs 1 nicht. ‚soweit nicht Vermögensobjekte zugunsten des betreibenden Gläubigers verpfändet worden sind oder gesetzliche Pfandrechte bestehen‘: für ein solches Objekt ‚nicht geregelt‘. Schließt Abs 4 die Anwendung aus (`anwendbar49a` gibt `ausgeschlossen`), `ausgeschlossen`; jeder andere Wert von `anwendbar` (nach Abs 4 ‚nicht geregelt‘) blockiert nicht.
    * @key p49a/abs1
    * @key p49a/abs4 -/
def innehalten49a (v : Vollziehender49a) (ermittlungsvollzug : Bool) (offenkundigZahlungsunfaehig : Wertung)
    (objektVerpfaendetOderGesetzlichesPfandrecht : Bool) (anwendbar : Ausgang) : Ausgang :=
  if anwendbar = .ausgeschlossen then .ausgeschlossen
  else if !ermittlungsvollzug || objektVerpfaendetOderGesetzlichesPfandrecht then .nichtGeregelt
  else
    let x := folgeWenn offenkundigZahlungsunfaehig
    match v with
    | .organ b f g => Mitwirkung27a.alsOrgan27a b f g x
    | .verwalter => x
    | .gericht => .nichtGeregelt

/-! ## Feststellung, Ruhen und Bewilligung (§ 49a Abs 2) -/

/-- **§ 49a Abs 2 Satz 1 mit Abs 4:** Hat das Exekutionsgericht die offenkundige Zahlungsunfähigkeit mit Beschluss festzustellen? ‚nach Einvernehmung der Parteien‘: ist sie noch nicht erfolgt (Tatsache), ist die Feststellung noch nicht fällig (‚nicht geregelt‘); danach Pflicht bei offenkundiger Zahlungsunfähigkeit (Wertung). Schließt Abs 4 die Anwendung aus (`anwendbar` = `ausgeschlossen`), `ausgeschlossen`; sonst blockiert `anwendbar` nicht.
    * @key p49a/abs2/satz1 -/
def feststellung49a (offenkundigZahlungsunfaehig : Wertung) (parteienEinvernommen : Bool) (anwendbar : Ausgang) : Ausgang :=
  if anwendbar = .ausgeschlossen then .ausgeschlossen
  else if parteienEinvernommen then folgeWenn offenkundigZahlungsunfaehig else .nichtGeregelt

/-- **§ 49a Abs 2 Satz 1:** Ist die offenkundige Zahlungsunfähigkeit am Tag `tag` öffentlich bekanntzumachen? Nach Eintritt der Rechtskraft des Feststellungsbeschlusses (Tag `rechtskraft`): Pflicht (`besteht`); vorher oder ohne Feststellung ‚nicht geregelt‘.
    * @key p49a/abs2/satz1 -/
def bekanntmachung49a (festgestellt : Bool) (rechtskraft : Option KalenderTag) (tag : KalenderTag) : Ausgang :=
  match festgestellt, rechtskraft with
  | true, some r => if r.val.toTag ≤ tag.val.toTag then .besteht else .nichtGeregelt
  | _, _ => .nichtGeregelt

/-- **§ 49a Abs 2 Satz 2:** Ruht das Exekutionsverfahren des betreibenden Gläubigers? Auf das bewegliche Vermögen (Tatsache) `besteht`, wenn die Feststellung vorliegt (Wertung; ab wann, ob mit dem Beschluss, der Rechtskraft oder der Bekanntmachung, sagt der Text nicht); andere Verfahren nennt Satz 2 nicht.
    * @key p49a/abs2/satz2 -/
def ruht49a (beweglich : Bool) (festgestellt : Wertung) : Ausgang :=
  if beweglich then folgeWenn festgestellt else .nichtGeregelt

/-- **§ 49a Abs 2 Satz 2 und Abs 3 Satz 1:** Ist das ruhende Verfahren fortzusetzen? Es wird ‚nur auf Antrag des betreibenden Gläubigers fortgesetzt‘ (notwendige Bedingung: ohne Antrag `ausgeschlossen`); auf Antrag ist es fortzusetzen, wenn ein Grund des Abs 3 vorliegt (`gruende49a`); sonst ‚nicht geregelt‘. Ruht es nicht (`ruht`), sagt § 49a nichts; offenes Ruhen `offen`.
    * @key p49a/abs2/satz2
    * @key p49a/abs3/satz1 -/
def fortsetzung49a (ruht : Ausgang) (antrag : Bool) (grund : Wertung) : Ausgang :=
  Vollzug16.unter18 (Vollzug16.alsWertung18 ruht) (if antrag then folgeWenn grund else .ausgeschlossen)

/-- Die Lage einer Unterhaltsexekution nach § 291b Abs 1 für den Unterschiedsbetrag nach § 291b Abs 3 (`Unterhaltsexekution.unterschiedsbetrag`). -/
structure Unterhalt49a where
  /-- Der Auszahlungszeitraum. -/
  zeitraum : Existenzminimum.Zeitraum
  /-- Der Richtsatz (Cent je Monat). -/
  richtsatz : Nat
  /-- Der Verpflichtete erhält Leistungen nach § 290b. -/
  leistungen290b : Bool
  /-- Alle Personen, denen der Verpflichtete gesetzlichen Unterhalt gewährt. -/
  unterhaltsberechtigte : Nat
  /-- Die davon, die Exekution wegen einer Forderung nach § 291b Abs 1 führen. -/
  betreibende : Nat
  /-- Die Berechnungsgrundlage (Cent). -/
  grundlage : Nat
  deriving DecidableEq, Repr

/-- **§ 49a Abs 2 Satz 3:** Darf ein auf das bewegliche Vermögen gerichteter Exekutionsantrag über den Betrag `begehrt` bewilligt werden, wenn die offenkundige Zahlungsunfähigkeit festgestellt ist (Tatsache)? ‚nur …, wenn Abs. 3 erfüllt ist oder soweit eine Unterhaltsexekution nach § 291b Abs. 1 auf den Unterschiedsbetrag nach § 291b Abs. 3 gerichtet ist‘: notwendige Bedingung (fehlt beides, `ausgeschlossen`; erfüllt, ‚nicht geregelt‘). Der Unterschiedsbetrag rechnet `Unterhaltsexekution.unterschiedsbetrag`; ‚soweit‘: bis zu ihm. Ohne Feststellung sagt Satz 3 nichts.
    * @key p49a/abs2/satz3 -/
def bewilligung49a (festgestellt : Bool) (abs3 : Wertung) (unterhalt : Option Unterhalt49a) (begehrt : Nat) : Ausgang :=
  if !festgestellt then .nichtGeregelt
  else
    let gedeckt : Bool := match unterhalt with
      | none => false
      | some u => decide (begehrt ≤ Unterhaltsexekution.unterschiedsbetrag u.zeitraum u.richtsatz u.leistungen290b
          u.unterhaltsberechtigte u.betreibende u.grundlage)
    notwendigeBedingung (Wertung.oder abs3 (Wertung.ofBool gedeckt))

/-! ## Gründe der Fortsetzung (§ 49a Abs 3) -/

/-- Wie das Insolvenzgericht über einen Antrag auf Eröffnung entschieden hat (§ 49a Abs 3 Z 2). -/
inductive Abweisung49a where
  /-- Abgewiesen mangels Zahlungsunfähigkeit. -/
  | mangelsZahlungsunfaehigkeit
  /-- Abgewiesen mangels kostendeckenden Vermögens. -/
  | mangelsKostendeckendenVermoegens
  /-- Anders entschieden (eröffnet, aus anderen Gründen abgewiesen) oder kein Antrag. -/
  | anders
  deriving DecidableEq, Repr

/-- **§ 49a Abs 3 Z 4 (Ende der drei Monate, offener Rahmen):** drei Monate ab dem Antrag auf Eröffnung (`Datum.plusMonate`); ein Ende an einem freien Tag liegt zwischen keiner Verschiebung und § 126 Abs 2 ZPO (`Bewilligung7.rahmen7`).
    * @key p49a/abs3/z4 -/
def entscheidungsfristEnde49a (k : Fristkalender) (antrag : KalenderTag) : Ende :=
  Bewilligung7.rahmen7 .keine .zpo126 k (Datum.plusMonate antrag.val 3).toTag

/-- **§ 49a Abs 3 Z 4:** Wurde am Tag `tag` über den Antrag des betreibenden Gläubigers auf Eröffnung des Insolvenzverfahrens (Tag `antrag`) nicht binnen drei Monaten entschieden? Kein Antrag: `nein`. Entschieden an oder vor `tag`: ob die Entscheidung verspätet war (`entscheidungsfristEnde49a`); noch nicht entschieden: ob die Frist am Tag `tag` abgelaufen ist. Entscheidung vor dem Antrag: `none`.
    * @key p49a/abs3/z4 -/
def z4_49a (k : Fristkalender) (antrag entscheidung : Option KalenderTag) (tag : KalenderTag) : Option Wertung :=
  match antrag with
  | none => some .nein
  | some a =>
    let ende := entscheidungsfristEnde49a k a
    match entscheidung with
    | some e =>
      if e.val.toTag < a.val.toTag then none
      else if e.val.toTag ≤ tag.val.toTag then some (Wertung.nicht (ende.rechtzeitig e.val.toTag))
      else some (Wertung.nicht (ende.rechtzeitig tag.val.toTag))
    | none => some (Wertung.nicht (ende.rechtzeitig tag.val.toTag))

/-- **§ 49a Abs 3 Z 1 bis 4:** Liegt ein Grund der Fortsetzung vor? Z 1: der Gläubiger bescheinigt, dass die Zahlungsunfähigkeit nicht mehr vorliegt (Wertung); Z 2: Abweisung mangels Zahlungsunfähigkeit oder kostendeckenden Vermögens; Z 3: ein eröffnetes Insolvenzverfahren wurde aufgehoben (Tatsache); Z 4: keine Entscheidung binnen drei Monaten (`z4_49a`). Kleene-‚oder‘.
    * @key p49a/abs3/z1
    * @key p49a/abs3/z2
    * @key p49a/abs3/z3
    * @key p49a/abs3/z4 -/
def gruende49a (nichtMehrZahlungsunfaehigBescheinigt : Wertung) (abweisung : Abweisung49a) (insolvenzverfahrenAufgehoben : Bool)
    (z4 : Wertung) : Wertung :=
  Wertung.oder nichtMehrZahlungsunfaehigBescheinigt
    (Wertung.oder (Wertung.ofBool (abweisung != .anders)) (Wertung.oder (Wertung.ofBool insolvenzverfahrenAufgehoben) z4))

/-! ## Erlöschen des Pfandrechts (§ 49a Abs 5) -/

/-- Wie die beiden Ziffern des § 49a Abs 5 verbunden sind (Lesart, keine Voreinstellung). -/
inductive Lesart49a where
  /-- Jede Ziffer ist ein eigener Fall des Erlöschens (Aufzählung). -/
  | jedeZiffer
  /-- Beide Ziffern müssen zusammen vorliegen (‚und‘ wörtlich kumulativ). -/
  | kumulativ
  deriving DecidableEq, Repr

/-- **§ 49a Abs 5 Z 1 (Ende der sechs Monate, offener Rahmen):** sechs Monate ab der Rechtskraft der Feststellung (`Datum.plusMonate`); ein Ende an einem freien Tag liegt zwischen keiner Verschiebung und § 126 Abs 2 ZPO (`Bewilligung7.rahmen7`).
    * @key p49a/abs5/z1 -/
def fortsetzungsfristEnde49a (k : Fristkalender) (rechtskraft : KalenderTag) : Ende :=
  Bewilligung7.rahmen7 .keine .zpo126 k (Datum.plusMonate rechtskraft.val 6).toTag

/-- **§ 49a Abs 5 (Hilfe):** Liegt ein optionaler Tag vor der Rechtskraft der Feststellung? -/
def vor49a (rechtskraft : KalenderTag) : Option KalenderTag → Bool
  | some d => decide (d.val.toTag < rechtskraft.val.toTag)
  | none => false

/-- **§ 49a Abs 5 Z 1 am Tag `tag`:** nicht innerhalb der sechs Monate fortgesetzt (fortgesetzt an oder vor `tag`: ob verspätet; sonst, ob die Frist abgelaufen ist). -/
def z1_49a (k : Fristkalender) (rechtskraft : KalenderTag) (fortsetzung : Option KalenderTag) (tag : KalenderTag) : Wertung :=
  let ende := fortsetzungsfristEnde49a k rechtskraft
  match fortsetzung with
  | some f => if f.val.toTag ≤ tag.val.toTag then Wertung.nicht (ende.rechtzeitig f.val.toTag)
              else Wertung.nicht (ende.rechtzeitig tag.val.toTag)
  | none => Wertung.nicht (ende.rechtzeitig tag.val.toTag)

/-- **§ 49a Abs 5 Z 2 am Tag `tag`:** Insolvenzverfahren an oder vor `tag` eröffnet. -/
def z2_49a (eroeffnung : Option KalenderTag) (tag : KalenderTag) : Wertung :=
  match eroeffnung with
  | some e => Wertung.ofBool (decide (e.val.toTag ≤ tag.val.toTag))
  | none => .nein

/-- **§ 49a Abs 5 (Verknüpfung der Ziffern je Lesart).** -/
def verknuepft49a : Lesart49a → Wertung → Wertung → Wertung
  | .jedeZiffer, a, b => Wertung.oder a b
  | .kumulativ, a, b => Wertung.und a b

/-- **§ 49a Abs 5 (eine Lesart):** Ist das bei einem Ermittlungsvollzug nach Abs 1 begründete Pfandrecht am Tag `tag` erloschen (`besteht`)? Z 1: das Verfahren wurde nicht innerhalb von sechs Monaten nach der Rechtskraft der Feststellung fortgesetzt (fortgesetzt an oder vor `tag`: ob verspätet; sonst, ob die Frist abgelaufen ist); Z 2: ein Insolvenzverfahren über das Vermögen der verpflichteten Partei ist eröffnet (an oder vor `tag`). Nach `Lesart49a.jedeZiffer` genügt eine Ziffer, nach `Lesart49a.kumulativ` braucht es beide. Sonst ‚nicht geregelt‘. Tag, Fortsetzung oder Eröffnung vor der Rechtskraft: `none`.
    * @key p49a/abs5/satz1
    * @key p49a/abs5/z1
    * @key p49a/abs5/z2 -/
def erloschenNach49a (l : Lesart49a) (k : Fristkalender) (rechtskraft : KalenderTag) (fortsetzung eroeffnung : Option KalenderTag)
    (tag : KalenderTag) : Option Ausgang :=
  if tag.val.toTag < rechtskraft.val.toTag ∨ vor49a rechtskraft fortsetzung ∨ vor49a rechtskraft eroeffnung then none
  else some (folgeWenn (verknuepft49a l (z1_49a k rechtskraft fortsetzung tag) (z2_49a eroeffnung tag)))

/-- **§ 49a Abs 5 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p49a/abs5 -/
def erloschen49a (k : Fristkalender) (rechtskraft : KalenderTag) (fortsetzung eroeffnung : Option KalenderTag) (tag : KalenderTag) :
    Option Ausgang :=
  match erloschenNach49a .jedeZiffer k rechtskraft fortsetzung eroeffnung tag,
      erloschenNach49a .kumulativ k rechtskraft fortsetzung eroeffnung tag with
  | some a, some b => some (beide5b a b)
  | _, _ => none

/-! ## Sätze -/

/-- Eine Zahlungslage ohne Zahlungseinstellung und ohne dauerhaft fehlende Mittel (§ 66 IO nicht erfüllt). -/
def musterLage49a : IO.Insolvenzgruende.Zahlungslage := ⟨false, false, false, false⟩

/-- **Grenze (RGZ0000100, 5 % der fälligen Schulden):** Fällig 1 000 Euro, nach § 66 IO nicht zahlungsunfähig: 50 Euro unbeglichen `nein`, 50,01 Euro `ja`; Zahlungseinstellung `ja`; keine fälligen Schulden oder mehr unbeglichen als fällig `none`. -/
theorem zahlungsunfaehig49a_grenze :
    zahlungsunfaehig49a musterLage49a 5000 100000 = some .nein ∧
    zahlungsunfaehig49a musterLage49a 5001 100000 = some .ja ∧
    zahlungsunfaehig49a { musterLage49a with zahlungenEingestellt := true } 0 100000 = some .ja ∧
    zahlungsunfaehig49a musterLage49a 0 0 = none ∧
    zahlungsunfaehig49a musterLage49a 100000 100000 = some .ja ∧
    zahlungsunfaehig49a musterLage49a 100001 100000 = none := by decide

/-- **Abgleich mit `IO.Insolvenzgruende` (§ 66 IO, für alle Zahlungslagen):** Ist alles Fällige beglichen, rechnet die Zahlungsunfähigkeit nach § 49a genau wie `IO.Insolvenzgruende.zahlungsunfaehig`; die 5-%-Regel des Rechtssatzes geht darüber hinaus (`zahlungsunfaehig49a_grenze`: 50,01 von 1 000 Euro unbeglichen ist nach RGZ0000100 zahlungsunfähig, nach dem Modell des § 66 IO nicht). -/
theorem zahlungsunfaehig49a_wie_66IO (l : IO.Insolvenzgruende.Zahlungslage) (f : Nat) (hf : 0 < f) :
    zahlungsunfaehig49a l 0 f = some (Wertung.ofBool (IO.Insolvenzgruende.zahlungsunfaehig l)) := by
  unfold zahlungsunfaehig49a
  have h1 : f ≠ 0 := by omega
  simp [h1]

/-- **Grenze (§ 49a Abs 4):** Bekanntmachung am 8. 12. 2023: Vollzug am 8. 12. 2026 (genau drei Jahre) noch nicht erfasst (`ausgeschlossen`), am 9. 12. 2026 schließt Abs 4 nicht mehr aus (‚nicht geregelt‘, ‚erst‘ ist nur notwendige Bedingung); ohne fortgesetztes Verfahren ebenso ‚nicht geregelt‘; Vollzug vor der Bekanntmachung `none`. Mit den Aufrufern: am 8. 12. 2026 kein Innehalten und keine Feststellung (`ausgeschlossen`), am 9. 12. 2026 Pflicht nach Abs 1 und Abs 2 Satz 1. -/
theorem anwendbar49a_grenze :
    anwendbar49a (some (kt 2023 12 8)) (kt 2026 12 8) = some .ausgeschlossen ∧
    anwendbar49a (some (kt 2023 12 8)) (kt 2026 12 9) = some .nichtGeregelt ∧
    anwendbar49a none (kt 2026 12 8) = some .nichtGeregelt ∧
    ((anwendbar49a (some (kt 2023 12 8)) (kt 2026 12 8)).map (innehalten49a .verwalter true .ja false)) = some .ausgeschlossen ∧
    ((anwendbar49a (some (kt 2023 12 8)) (kt 2026 12 9)).map (innehalten49a .verwalter true .ja false)) = some .besteht ∧
    ((anwendbar49a none (kt 2026 12 8)).map (innehalten49a .verwalter true .ja false)) = some .besteht ∧
    ((anwendbar49a (some (kt 2023 12 8)) (kt 2026 12 8)).map (feststellung49a .ja true)) = some .ausgeschlossen ∧
    ((anwendbar49a (some (kt 2023 12 8)) (kt 2026 12 9)).map (feststellung49a .ja true)) = some .besteht ∧
    anwendbar49a (some (kt 2023 12 8)) (kt 2023 12 8) = some .ausgeschlossen ∧
    anwendbar49a (some (kt 2023 12 8)) (kt 2023 12 7) = none := by decide +kernel

/-- **§ 49a Abs 1:** Ermittlungsvollzug durch den Gerichtsvollzieher oder den Verwalter, offenkundig zahlungsunfähig: innehalten; für verpfändete Objekte, bei einem anderen Vollzug, für das Gericht oder eine Person, die kein Gerichtsbediensteter ist: ‚nicht geregelt‘; offene Zahlungsunfähigkeit `offen`; innerhalb der drei Jahre des Abs 4 ausgeschlossen. -/
theorem innehalten49a_beispiele :
    innehalten49a (.organ .gerichtsvollzieher .nein .nein) true .ja false .nichtGeregelt = .besteht ∧
    innehalten49a .verwalter true .ja false .nichtGeregelt = .besteht ∧
    innehalten49a .verwalter true .ja true .nichtGeregelt = .nichtGeregelt ∧
    innehalten49a .verwalter false .ja false .nichtGeregelt = .nichtGeregelt ∧
    innehalten49a .gericht true .ja false .nichtGeregelt = .nichtGeregelt ∧
    innehalten49a (.organ .keinGerichtsbediensteter .ja .ja) true .ja false .nichtGeregelt = .nichtGeregelt ∧
    innehalten49a .verwalter true .offen false .nichtGeregelt = .offen ∧
    innehalten49a .verwalter true .nein false .nichtGeregelt = .nichtGeregelt ∧
    innehalten49a .verwalter true .ja false .ausgeschlossen = .ausgeschlossen := by decide

/-- **§ 49a Abs 2 Satz 1:** Nach Einvernehmung festzustellen; vorher ‚nicht geregelt‘; innerhalb der drei Jahre ausgeschlossen. Rechtskraft am 9. 12. 2026: Bekanntmachung ab diesem Tag, am 8. 12. noch nicht. -/
theorem feststellung49a_beispiele :
    feststellung49a .ja true .nichtGeregelt = .besteht ∧ feststellung49a .ja false .nichtGeregelt = .nichtGeregelt ∧
    feststellung49a .offen true .nichtGeregelt = .offen ∧ feststellung49a .ja true .ausgeschlossen = .ausgeschlossen ∧
    bekanntmachung49a true (some (kt 2026 12 9)) (kt 2026 12 9) = .besteht ∧
    bekanntmachung49a true (some (kt 2026 12 9)) (kt 2026 12 8) = .nichtGeregelt ∧
    bekanntmachung49a true none (kt 2026 12 9) = .nichtGeregelt ∧
    bekanntmachung49a false (some (kt 2026 12 9)) (kt 2026 12 9) = .nichtGeregelt := by decide

/-- **§ 49a Abs 2 Satz 2 und Abs 3:** Verfahren auf das bewegliche Vermögen ruht nach der Feststellung; ohne Antrag keine Fortsetzung (`ausgeschlossen`), mit Antrag und Grund fortzusetzen, ohne Grund ‚nicht geregelt‘; nicht ruhend ‚nicht geregelt‘. -/
theorem ruhen49a_beispiele :
    ruht49a true .ja = .besteht ∧ ruht49a false .ja = .nichtGeregelt ∧ ruht49a true .offen = .offen ∧
    fortsetzung49a .besteht false .ja = .ausgeschlossen ∧ fortsetzung49a .besteht true .ja = .besteht ∧
    fortsetzung49a .besteht true .nein = .nichtGeregelt ∧ fortsetzung49a .nichtGeregelt false .ja = .nichtGeregelt ∧
    fortsetzung49a .offen false .ja = .offen := by decide

/-- **Abweichung von `EO.Vollzug16` (§ 18 Abs 3):** Ein nach § 18 Abs 2 seit 15. 1. 2026 ruhendes Verfahren ist am 1. 8. 2026 nach Ablauf der sechs Monate auf Antrag fortzusetzen; das nach § 49a ruhende Verfahren ohne Grund des Abs 3 nicht (‚nicht geregelt‘), ohne Antrag gar nicht. -/
theorem fortsetzung49a_und_18 :
    Vollzug16.fortsetzung18 (argKalender .offen) .besteht .nein .nein (kt 2026 1 15) (kt 2026 8 1) = some .besteht ∧
    fortsetzung49a .besteht true .nein = .nichtGeregelt ∧ fortsetzung49a .besteht false .nein = .ausgeschlossen := by
  decide +kernel

/-- Eine Unterhaltsexekution mit Monatsbezug: Richtsatz 1 250 Euro, ein Unterhaltsberechtigter, der selbst betreibt, Berechnungsgrundlage 2 000 Euro (Unterschiedsbetrag 609,35 Euro, `bewilligung49a_grenze`). -/
def musterUnterhalt49a : Unterhalt49a := ⟨.monat, 125000, false, 1, 1, 200000⟩

/-- **Grenze (§ 49a Abs 2 Satz 3 mit § 291b Abs 3):** Nach der Feststellung ohne Grund des Abs 3 ausgeschlossen; mit Grund ‚nicht geregelt‘ (die übrigen Voraussetzungen der Bewilligung bleiben); Unterhaltsexekution bis zum Unterschiedsbetrag von 609,35 Euro ‚nicht geregelt‘, 609,36 Euro ausgeschlossen; ohne Feststellung ‚nicht geregelt‘; offener Grund `offen`. -/
theorem bewilligung49a_grenze :
    Unterhaltsexekution.unterschiedsbetrag .monat 125000 false 1 1 200000 = 60935 ∧
    bewilligung49a true .nein none 10000 = .ausgeschlossen ∧ bewilligung49a true .ja none 10000 = .nichtGeregelt ∧
    bewilligung49a true .nein (some musterUnterhalt49a) 60935 = .nichtGeregelt ∧
    bewilligung49a true .nein (some musterUnterhalt49a) 60936 = .ausgeschlossen ∧
    bewilligung49a true .offen none 10000 = .offen ∧
    bewilligung49a false .nein none 10000 = .nichtGeregelt := by decide

/-- **§ 49a Abs 3 Z 4, Ende am Feiertag:** Antrag auf Eröffnung am 8. 9. 2026, die drei Monate enden am Feiertag 8. 12. 2026. Ohne Entscheidung am 8. 12. noch nicht ‚nicht binnen‘, am 9. 12. `offen`, am 10. 12. erfüllt. Entschieden am 7. 12.: nicht erfüllt; am 9. 12.: `offen`. Kein Antrag: `nein`; Entscheidung vor dem Antrag `none`. -/
theorem z4_49a_feiertag :
    entscheidungsfristEnde49a (argKalender .offen) (kt 2026 9 8) = .offen (tagNr 2026 12 8) (tagNr 2026 12 9) ∧
    z4_49a (argKalender .offen) (some (kt 2026 9 8)) none (kt 2026 12 8) = some .nein ∧
    z4_49a (argKalender .offen) (some (kt 2026 9 8)) none (kt 2026 12 9) = some .offen ∧
    z4_49a (argKalender .offen) (some (kt 2026 9 8)) none (kt 2026 12 10) = some .ja ∧
    z4_49a (argKalender .offen) (some (kt 2026 9 8)) (some (kt 2026 12 7)) (kt 2027 1 10) = some .nein ∧
    z4_49a (argKalender .offen) (some (kt 2026 9 8)) (some (kt 2026 12 9)) (kt 2027 1 10) = some .offen ∧
    z4_49a (argKalender .offen) (some (kt 2026 9 8)) (some (kt 2026 12 20)) (kt 2026 12 15) = some .ja ∧
    z4_49a (argKalender .offen) none none (kt 2027 1 10) = some .nein ∧
    z4_49a (argKalender .offen) (some (kt 2026 9 8)) (some (kt 2026 9 8)) (kt 2027 1 10) = some .nein ∧
    z4_49a (argKalender .offen) (some (kt 2026 9 8)) (some (kt 2026 9 7)) (kt 2027 1 10) = none := by decide +kernel

/-- **§ 49a Abs 3:** Jede Ziffer genügt für sich: bescheinigt nicht mehr zahlungsunfähig, Abweisung mangels Zahlungsunfähigkeit oder mangels kostendeckenden Vermögens, Aufhebung, keine Entscheidung binnen drei Monaten; keiner: `nein`; offene Bescheinigung `offen`. -/
theorem gruende49a_beispiele :
    gruende49a .ja .anders false .nein = .ja ∧ gruende49a .nein .mangelsZahlungsunfaehigkeit false .nein = .ja ∧
    gruende49a .nein .mangelsKostendeckendenVermoegens false .nein = .ja ∧ gruende49a .nein .anders true .nein = .ja ∧
    gruende49a .nein .anders false .ja = .ja ∧ gruende49a .nein .anders false .nein = .nein ∧
    gruende49a .offen .anders false .nein = .offen := by decide

/-- **§ 49a Abs 5, Ende am Feiertag:** Feststellung rechtskräftig am 8. 6. 2026, die sechs Monate enden am Feiertag 8. 12. 2026. Nicht fortgesetzt, kein Insolvenzverfahren: am 8. 12. nicht erloschen, am 9. 12. `offen`, am 10. 12. nach `Lesart49a.jedeZiffer` erloschen, nach `Lesart49a.kumulativ` nicht (zusammen `offen`). Insolvenzverfahren am 1. 7. 2026 eröffnet: am 1. 8. nach der ersten Lesart erloschen, nach der zweiten nicht; am 10. 12. nach beiden. Fortsetzung am 1. 10. 2026: Z 1 nie erfüllt. -/
theorem erloschen49a_feiertag :
    erloschen49a (argKalender .offen) (kt 2026 6 8) none none (kt 2026 12 8) = some .nichtGeregelt ∧
    erloschen49a (argKalender .offen) (kt 2026 6 8) none none (kt 2026 12 9) = some .offen ∧
    erloschenNach49a .jedeZiffer (argKalender .offen) (kt 2026 6 8) none none (kt 2026 12 10) = some .besteht ∧
    erloschenNach49a .kumulativ (argKalender .offen) (kt 2026 6 8) none none (kt 2026 12 10) = some .nichtGeregelt ∧
    erloschen49a (argKalender .offen) (kt 2026 6 8) none none (kt 2026 12 10) = some .offen ∧
    erloschen49a (argKalender .offen) (kt 2026 6 8) none (some (kt 2026 7 1)) (kt 2026 8 1) = some .offen ∧
    erloschenNach49a .jedeZiffer (argKalender .offen) (kt 2026 6 8) none (some (kt 2026 7 1)) (kt 2026 8 1) = some .besteht ∧
    erloschen49a (argKalender .offen) (kt 2026 6 8) none (some (kt 2026 7 1)) (kt 2026 12 10) = some .besteht ∧
    erloschen49a (argKalender .offen) (kt 2026 6 8) (some (kt 2026 10 1)) none (kt 2027 3 1) = some .nichtGeregelt ∧
    erloschen49a (argKalender .offen) (kt 2026 6 8) (some (kt 2026 10 1)) (some (kt 2026 12 1)) (kt 2027 3 1) = some .offen ∧
    erloschen49a (argKalender .offen) (kt 2026 6 8) none none (kt 2026 6 7) = none ∧
    erloschen49a (argKalender .offen) (kt 2026 6 8) none none (kt 2026 6 8) = some .nichtGeregelt ∧
    erloschen49a (argKalender .offen) (kt 2026 6 8) (some (kt 2026 6 8)) none (kt 2027 3 1) = some .nichtGeregelt ∧
    erloschenNach49a .jedeZiffer (argKalender .offen) (kt 2026 6 8) none (some (kt 2026 7 1)) (kt 2026 7 1) = some .besteht ∧
    erloschen49a (argKalender .offen) (kt 2026 6 8) (some (kt 2026 6 1)) none (kt 2026 7 7) = none := by decide +kernel

/-- **§ 49a Abs 5 (für alle Eingaben):** Ist das Pfandrecht nach der kumulativen Lesart erloschen, dann auch nach der Lesart, nach der jede Ziffer genügt. -/
theorem erloschen49a_kumulativ_staerker (k : Fristkalender) (r t : KalenderTag) (f e : Option KalenderTag)
    (h : erloschenNach49a .kumulativ k r f e t = some .besteht) : erloschenNach49a .jedeZiffer k r f e t = some .besteht := by
  have hw : ∀ a b : Wertung, folgeWenn (Wertung.und a b) = .besteht → folgeWenn (Wertung.oder a b) = .besteht := by
    intro a b; cases a <;> cases b <;> decide
  unfold erloschenNach49a at h ⊢
  split at h
  · exact absurd h (by simp)
  · rename_i hn
    simp only [hn, ite_false]
    simp only [Option.some.injEq, verknuepft49a] at h ⊢
    exact hw _ _ h

end AustrianLawLean.EO.Zahlungsunfaehigkeit49a
