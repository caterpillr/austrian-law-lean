import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.UGB.HavereiSchadensberechnung
import AustrianLawLean.UGB.HavereiVerguetung
import AustrianLawLean.UGB.AllgemeineVorschriften

/-!
# Seeversicherung: Teilschaden und Reparaturunfähigkeit am Schiff (§§ 872 bis 874 UGB)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 872 (`NOR12022409`), § 873 (`NOR12022410`), § 874 (`NOR12022411`).

Weiter zitiert: § 479 (`NOR12022010`), § 530 (`NOR12022061`), § 709 (`NOR12022246`), § 710 (`NOR12022247`).

Fünftes Buch ‚Seehandel‘, Zehnter Abschnitt ‚Versicherung gegen die Gefahren der Seeschifffahrt‘, Fünfter Titel ‚Umfang des Schadens‘. Laut RIS in Kraft seit 1. März 1939; je eine gespeicherte Fassung. **Geltung:** formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w (§§ 474 bis 480; nach der RIS-Anmerkung zu § 662 gibt es keine österreichischen Häfen). Das VersVG ist auf die Seeversicherung nicht anzuwenden (§ 186 VersVG).

**Benützte Module.** §§ 709 und 710 (Taxe und Abzug ‚neu für alt‘) rechnet das Havereimodul, § 479 (Reparaturunfähigkeit, -unwürdigkeit) das Modul zu den Allgemeinen Vorschriften; § 877 Abs 2 sagt für Güter wörtlich dasselbe wie § 873 Abs 2 und ist mit denselben Funktionen gerechnet.

Zitate:
* **§ 872 UGB:**
  * § 872: „Bei einem teilweisen Schaden am Schiffe besteht der Schaden in dem nach den §§ 709, 710 zu ermittelnden Betrage der Ausbesserungskosten, soweit diese die Beschädigungen betreffen, welche dem Versicherer zur Last fallen.“
* **§ 873 UGB:**
  * § 873 Abs 1: „Ist die Reparaturunfähigkeit oder Reparaturunwürdigkeit des Schiffes (§ 479) auf dem im § 530 vorgeschriebenen Wege festgestellt, so ist der Versicherte dem Versicherer gegenüber befugt, das Schiff oder das Wrack zum öffentlichen Verkauf zu bringen; im Falle des Verkaufs besteht der Schaden in dem Unterschiede zwischen dem Reinerlös und dem Versicherungswerte.“
  * § 873 Abs 2: „Die übernommene Gefahr endet für den Versicherer erst mit dem Verkaufe des Schiffes oder des Wrackes; auch haftet der Versicherer für den Eingang des Kaufpreises.“
  * § 873 Abs 3: „Bei der zur Ermittlung der Reparaturunwürdigkeit erforderlichen Feststellung des Wertes des Schiffes im unbeschädigten Zustande bleibt dessen Versicherungswert, gleichviel ob er taxiert ist oder nicht, außer Betracht.“
* **§ 874 UGB:**
  * § 874 Abs 1: „Der Beginn der Ausbesserung schließt die Ausübung des im § 873 dem Versicherten eingeräumten Rechtes nicht aus, wenn erst später erhebliche Schäden entdeckt werden, die dem Versicherten ohne sein Verschulden unbekannt geblieben waren.“
  * § 874 Abs 2: „Macht der Versicherte von dem Rechte nachträglich Gebrauch, so muß der Versicherer die bereits aufgewendeten Ausbesserungskosten insoweit besonders vergüten, als durch die Ausbesserung bei dem Verkaufe des Schiffes ein höherer Erlös erzielt worden ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 (RIS, Justiz, Rechtssätze): ‚UGB §N‘ und ‚HGB §N‘ je für die §§ 850 bis 884: keine Treffer. Wortsuchen in Justiz, VwGH und VfGH, je in Rechtssätzen und Entscheidungstexten (Trefferzahlen Justiz, Rechtssätze und Entscheidungstexte): ‚Seeversicherung‘ 0 und 2, ‚Transportversicherung‘ 33 und 120, ‚Totalverlust‘ 9 und 159, ‚Abandon‘ 4 und 2, ‚Strandung‘ 0 und 6, ‚Verschollenheit‘ 6 und 32, ‚Teilschaden‘ 9 und 91, ‚Seeschiff UND Versicherer‘ 0 und 1; VwGH: ‚Totalverlust‘ 2 und 45, ‚Transportversicherung‘ 0 und 12, ‚Verschollenheit‘ 1 und 1, ‚Teilschaden‘ 0 und 1, sonst 0; VfGH: ‚Totalverlust‘ 0 und 4, ‚Transportversicherung‘ 0 und 2, ‚Verschollenheit‘ 1 und 4, sonst 0. Gelesen wurden nur die unten genannten Fundstellen, die übrigen Treffer nicht. Zu den §§ 850 bis 884 wurde darin keine Entscheidung gefunden.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 873 Abs 1 verweist für die Feststellung auf den Weg des § 530; das Modell nimmt die Feststellung als Eingabe.
* § 874 Abs 1 sagt nur, wann der Beginn der Ausbesserung nicht ausschließt; was sonst gilt, sagt er nicht.
* § 873 Abs 2 spricht vom Verkauf, nicht vom Zeitpunkt am Tag; am Verkaufstag bleibt es offen.

## Befunde

* **Befund:** Beim Teilschaden am Schiff zählen die Ausbesserungskosten, soweit die Schäden den Versicherer treffen, mit Abzug ‚neu für alt‘ (`schaden_872`).
* **Befund:** Ist das Schiff als nicht reparierbar oder nicht reparaturwürdig festgestellt, darf der Versicherte es öffentlich verkaufen; der Schaden ist dann Versicherungswert weniger Erlös, und der Versicherer haftet auch dafür, dass der Kaufpreis eingeht (`verkauf_873`).
* **Befund:** Wer schon zu reparieren begonnen hat, kann noch verkaufen, wenn erst später erhebliche Schäden entdeckt werden, die ihm ohne sein Verschulden unbekannt geblieben waren; die Reparaturkosten ersetzt der Versicherer nur, soweit sie den Erlös erhöht haben (`nachtraeglich_874`).

## Nicht modelliert

* Ob eine Beschädigung dem Versicherer zur Last fällt, ist Eingabe (siehe `SeeversicherungGefahren`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 872 bis 874 UGB (Seeversicherung: Ausbesserungskosten, Verkauf bei Reparaturunfähigkeit) | `schaden_872`, `verkauf_873`, `nachtraeglich_874`

namespace AustrianLawLean.UGB.SeeversicherungTeilschadenSchiff

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.HavereiSchadensberechnung (Position709 massgebendCent)
open AustrianLawLean.UGB.HavereiVerguetung (Stueck710 verguetung710)

/-! ## Ausbesserungskosten (§ 872) -/

/-- Ein Schadensposten am Schiff: Stück, Taxe und Kosten (§ 709), Erlös alter Stücke, Zeitpunkte für ‚neu für alt‘ (§ 710) und ob der Schaden dem Versicherer zur Last fällt. -/
structure Posten872 where
  stueck : Stueck710
  position : Position709
  erloesAlteStueckeCent : Nat
  schiffZuWasserSeit : Datum
  teilInGebrauchSeit : Datum
  faelltDemVersichererZurLast : Wertung

/-- Der Schaden eines Postens (Spanne unten, oben): die Ausbesserungskosten nach §§ 709, 710, soweit er dem Versicherer zur Last fällt. ‚none‘: der Betrag nach § 709 ist nicht bekannt. -/
def postenSchaden872 (waehrendDerReise : Bool) (schadenstag : Datum) (p : Posten872) : Option (Nat × Nat) :=
  let betrag := (massgebendCent waehrendDerReise p.position).map fun k =>
    verguetung710 p.stueck k p.erloesAlteStueckeCent p.schiffZuWasserSeit p.teilInGebrauchSeit schadenstag
  match p.faelltDemVersichererZurLast with
  | .nein => some (0, 0)
  | .ja => betrag
  | .offen => betrag.map fun b => (0, b.2)

/-- § 872: Bei teilweisem Schaden am Schiff ist der Schaden der Betrag der Ausbesserungskosten nach den §§ 709, 710 (mit dem Abzug ‚neu für alt‘), soweit sie Beschädigungen betreffen, die dem Versicherer zur Last fallen. ‚none‘: ein solcher Betrag ist unbekannt.

@key 10001702/p872/t1 -/
def schaden872 (waehrendDerReise : Bool) (schadenstag : Datum) (posten : List Posten872) : Option (Nat × Nat) :=
  posten.foldl (fun acc p =>
    match acc, postenSchaden872 waehrendDerReise schadenstag p with
    | some (a, b), some (c, d) => some (a + c, b + d)
    | _, _ => none) (some (0, 0))

/-! ## Reparaturunfähigkeit und -unwürdigkeit (§§ 873, 874) -/

/-- § 873 Abs 1 erster Halbsatz: Ist die Reparaturunfähigkeit oder -unwürdigkeit (§ 479) auf dem Weg des § 530 (Gericht mit Sachverständigen) festgestellt, darf der Versicherte Schiff oder Wrack öffentlich verkaufen.

@key 10001702/p873/abs1 -/
def verkaufsrecht873 (unfaehigkeitFestgestellt unwuerdigkeitFestgestellt : Wertung) : Wertung :=
  Wertung.oder unfaehigkeitFestgestellt unwuerdigkeitFestgestellt

/-- § 873 Abs 1 zweiter Halbsatz: Im Fall des Verkaufs ist der Schaden der Versicherungswert weniger den Reinerlös, nie negativ. Gemeint ist der Verkauf nach dem ersten Halbsatz: mit Verkaufsrecht (`verkaufsrecht873`, Feststellung auf dem Weg des § 530) und öffentlich. ‚none‘: eine dieser Voraussetzungen fehlt oder ist offen; dann gilt diese Rechnung nicht.

@key 10001702/p873/abs1 -/
def schaden873 (verkaufsrecht oeffentlich verkauft : Wertung) (reinerloesCent versicherungswertCent : Nat) : Option Nat :=
  if Wertung.und verkaufsrecht (Wertung.und oeffentlich verkauft) = .ja
  then some (versicherungswertCent - reinerloesCent) else none

/-- § 873 Abs 2 erster Halbsatz (ebenso § 877 Abs 2 für Güter): Die Gefahr endet erst mit dem Verkauf; am Tag des Verkaufs ohne Uhrzeit offen. ‚ja‘: die Gefahr läuft noch. `verkaufsfall`: Es liegt der Fall des § 873 (festgestellt, Verkauf nach diesem Recht betrieben) oder des § 877 (Verkauf der Güter infolge eines Unfalls) vor. Sonst ‚offen‘: Dann richtet sich das Ende der Gefahr nach anderen Vorschriften (§§ 823 ff), nicht nach diesem Absatz.

@key 10001702/p873/abs2
@key 10001702/p877/abs2 -/
def gefahrLaeuft873 (verkaufsfall : Wertung) (verkauf : Option Datum) (tag : Datum) : Wertung :=
  if verkaufsfall = .ja then
    match verkauf with
    | none => .ja
    | some v => if Datum.lt tag v then .ja else if Datum.lt v tag then .nein else .offen
  else .offen

/-- § 873 Abs 2 zweiter Halbsatz (ebenso § 877 Abs 2): Der Versicherer haftet für den Eingang des Kaufpreises: was davon nicht eingeht.

@key 10001702/p873/abs2
@key 10001702/p877/abs2 -/
def ausfallKaufpreis873Cent (kaufpreisCent eingegangenCent : Nat) : Nat := kaufpreisCent - eingegangenCent

/-- § 873 Abs 3: Für die Feststellung der Reparaturunwürdigkeit zählt der Wert des unbeschädigten Schiffs ohne Rücksicht auf den Versicherungswert; gerechnet wird § 479 Z 2.

@key 10001702/p873/abs3 -/
def unwuerdig873 (seeuntuechtig : Bool) (kostenOhneAbzugCent : Nat) (waehrendEinerReise : Bool)
    (wertBeiAntrittCent wertVorherCent wertGehoerigCent : Nat) (_versicherungswertCent : Nat) : Wertung :=
  AustrianLawLean.UGB.AllgemeineVorschriften.reparaturunwuerdig seeuntuechtig kostenOhneAbzugCent waehrendEinerReise
    wertBeiAntrittCent wertVorherCent wertGehoerigCent

/-- § 874 Abs 1: Der Beginn der Ausbesserung schließt das Recht nach § 873 nicht aus, wenn erst später erhebliche Schäden entdeckt werden, die ohne Verschulden unbekannt waren. ‚nein‘: nicht ausgeschlossen; ‚offen‘: sonst sagt der Absatz nichts.

@key 10001702/p874/abs1 -/
def ausgeschlossenDurchBeginn874 (spaeterEntdeckt erheblich vorherUnbekannt ohneVerschulden : Wertung) : Wertung :=
  if Wertung.und spaeterEntdeckt (Wertung.und erheblich (Wertung.und vorherUnbekannt ohneVerschulden)) = .ja
  then .nein else .offen

/-- § 874 Abs 2: Macht der Versicherte das Recht nachträglich geltend, vergütet der Versicherer die aufgewendeten Ausbesserungskosten besonders, aber nur soweit die Ausbesserung beim Verkauf einen höheren Erlös gebracht hat. ‚none‘: nicht nachträglich ausgeübt.

@key 10001702/p874/abs2 -/
def sondervergutung874 (nachtraeglichAusgeuebt : Wertung) (aufgewendetCent mehrerloesCent : Nat) : Option Nat :=
  if nachtraeglichAusgeuebt = .ja then some (min aufgewendetCent mehrerloesCent) else none

/-! ## Sätze -/

/-- Muster: ein Teil, Taxe 900, älter als ein Jahr, dem Versicherer zur Last. -/
def musterPosten : Posten872 :=
  ⟨.teil, ⟨.veranschlagt 90000, none⟩, 0, ⟨2020, 1, 1⟩, ⟨2020, 1, 1⟩, .ja⟩

/-- **Befund (§ 872):** Mit dem Abzug ‚neu für alt‘ ein Drittel weniger; fremde Schäden zählen nicht; Summe über die Posten. -/
theorem schaden_872 :
    schaden872 false ⟨2026, 3, 1⟩ [musterPosten] = some (60000, 60000) ∧
      schaden872 false ⟨2026, 3, 1⟩ [musterPosten, { musterPosten with faelltDemVersichererZurLast := .nein }] = some (60000, 60000) ∧
      schaden872 false ⟨2026, 3, 1⟩ [musterPosten, { musterPosten with faelltDemVersichererZurLast := .offen }] = some (60000, 120000) ∧
      schaden872 false ⟨2026, 3, 1⟩ [musterPosten, musterPosten] = some (120000, 120000) ∧
      schaden872 false ⟨2026, 3, 1⟩ [{ musterPosten with position := ⟨.unbekannt, none⟩ }] = none ∧
      schaden872 false ⟨2026, 3, 1⟩ [] = some (0, 0) := by decide

/-- **Befund (§ 873 Abs 1, 2):** Nur festgestellt darf verkauft werden; Schaden ist Wert weniger Reinerlös; Gefahr bis zum Verkauf; Kaufpreisausfall. -/
theorem verkauf_873 :
    verkaufsrecht873 .ja .nein = .ja ∧ verkaufsrecht873 .nein .ja = .ja ∧ verkaufsrecht873 .nein .nein = .nein ∧
      verkaufsrecht873 .offen .nein = .offen ∧ schaden873 .ja .ja .ja 3000 10000 = some 7000 ∧
      schaden873 .ja .ja .ja 12000 10000 = some 0 ∧ schaden873 .ja .ja .nein 3000 10000 = none ∧
      schaden873 .nein .ja .ja 3000 10000 = none ∧ schaden873 .ja .nein .ja 3000 10000 = none ∧
      schaden873 .offen .ja .ja 3000 10000 = none ∧ gefahrLaeuft873 .ja none ⟨2026, 3, 1⟩ = .ja ∧
      gefahrLaeuft873 .nein none ⟨2026, 3, 1⟩ = .offen ∧ gefahrLaeuft873 .offen none ⟨2026, 3, 1⟩ = .offen ∧
      gefahrLaeuft873 .nein (some ⟨2026, 3, 2⟩) ⟨2026, 3, 1⟩ = .offen ∧
      gefahrLaeuft873 .ja (some ⟨2026, 3, 2⟩) ⟨2026, 3, 1⟩ = .ja ∧ gefahrLaeuft873 .ja (some ⟨2026, 3, 1⟩) ⟨2026, 3, 1⟩ = .offen ∧
      gefahrLaeuft873 .ja (some ⟨2026, 2, 28⟩) ⟨2026, 3, 1⟩ = .nein ∧ ausfallKaufpreis873Cent 3000 2000 = 1000 := by decide

/-- **Befund (§ 873 Abs 1):** Der Schaden ist nie höher als der Versicherungswert. -/
theorem schaden_873_deckel (a b v : Wertung) (r w s : Nat) (h : schaden873 a b v r w = some s) : s ≤ w := by
  unfold schaden873 at h
  split at h
  · cases h; omega
  · exact absurd h (by simp)

/-- **Befund (§ 873 Abs 3):** Der Versicherungswert ändert das Ergebnis nicht. -/
theorem versicherungswert_unerheblich_873 (s w : Bool) (k a b c v1 v2 : Nat) :
    unwuerdig873 s k w a b c v1 = unwuerdig873 s k w a b c v2 := rfl

theorem unwuerdig_873 : unwuerdig873 true 80000 true 100000 0 0 1 = .ja ∧ unwuerdig873 true 75000 true 100000 0 0 1 = .offen := by
  decide

/-- **Befund (§ 874):** Nachträglich nur bei später entdeckten erheblichen unverschuldet unbekannten Schäden; die alten Kosten nur bis zum Mehrerlös. -/
theorem nachtraeglich_874 :
    ausgeschlossenDurchBeginn874 .ja .ja .ja .ja = .nein ∧ ausgeschlossenDurchBeginn874 .nein .ja .ja .ja = .offen ∧
      ausgeschlossenDurchBeginn874 .ja .nein .ja .ja = .offen ∧ ausgeschlossenDurchBeginn874 .ja .ja .nein .ja = .offen ∧
      ausgeschlossenDurchBeginn874 .ja .ja .ja .nein = .offen ∧ sondervergutung874 .ja 5000 3000 = some 3000 ∧
      sondervergutung874 .ja 2000 3000 = some 2000 ∧ sondervergutung874 .nein 5000 3000 = none := by decide

end AustrianLawLean.UGB.SeeversicherungTeilschadenSchiff
