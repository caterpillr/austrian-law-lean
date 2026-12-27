import AustrianLawLean.ARGV.Ausnahmekatalog
import AustrianLawLean.ARG.SonntagsarbeitGruende10
import AustrianLawLean.ARG.StrafenUndUebergang27

/-!
# Die Grundregeln der ARG-Verordnung: was in der Wochenend- und Feiertagsruhe erlaubt ist (§§ 1 bis 3 ARG-VO)

Fassung: RIS, geltende Fassung am 27. Dezember 2026, Arbeitsruhegesetz-Verordnung (ARG-VO, Gesetzesnummer `10008556`):
§ 0 (`NOR11008707`), § 1 (`NOR40182332`, seit 28. Juni 2016), § 2 (`NOR12101119`), § 3 (`NOR12101120`). Die Anlage
(`NOR40272174`) und ihre Zeiten stehen in `ARGV.Zeitfenster` und in den Zeilen der drei übrigen Module.

Zitate:
* **§ 1 ARG-VO:**
  * § 1 Abs 1: „Während der Wochenend- und Feiertagsruhe dürfen Arbeitnehmer nur die in der Anlage angeführten Tätigkeiten während der jeweils angeführten Zeiträume ausüben.“
  * § 1 Abs 2: „Arbeiten, die im unmittelbaren Zusammenhang mit den zugelassenen Arbeiten stehen oder ohne die diese nicht durchführbar wären, sind zugelassen, soweit sie nicht vor oder nach der Wochenend- oder Feiertagsruhe vorgenommen werden können.“
  * § 1 Abs 3: „Versuche in Laboratorien (Prüfständen) und Forschungsvorhaben, die auf Grund ihrer Eigenart während der Wochenend- und Feiertagsruhe nicht unterbrochen werden können, dürfen fortgeführt werden.“
  * § 1 Abs 4: „Die Zahl der beschäftigten Arbeitnehmer ist auf das unbedingt notwendige Ausmaß zu beschränken.“
  * § 1 Abs 5: „Soweit in dieser Verordnung personenbezogene Bezeichnungen noch nicht geschlechtsneutral formuliert sind, gilt die gewählte Form für beide Geschlechter.“
* **§ 2 ARG-VO:** „Übertretungen dieser Verordnung werden gemäß § 27 ARG bestraft.“
* **§ 3 ARG-VO:** „Diese Verordnung tritt am 1. Juli 1984 in Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 27. Dezember 2026. Justiz, Norm ‚ARG-VO‘, ‚ARG-V‘, ‚ARGV‘: je 0 Treffer; Justiz, Suchworte
‚Arbeitsruhegesetz-Verordnung‘: 0 Rechtssätze, 15 Entscheidungstexte (nicht gelesen); Justiz, Norm ‚ARG §12‘: 5 Treffer;
Justiz, Suchworte ‚Ausnahmekatalog Wochenend- und Feiertagsruhe‘: 0, ‚Andenkenladen‘: 1. VwGH, Norm ‚ARG-VO‘, ‚ARG-V‘: je
0, Norm ‚ARGV 1984‘: 19; VwGH, Suchworte ‚Arbeitsruhegesetz-Verordnung‘: 1 Rechtssatz; VwGH, Suchworte ‚ARG-VO‘,
Entscheidungstexte: 17 (nur die Liste gesehen). VfGH, Entscheidungstexte: 2 (B435/93, B239/92); VfGH, Norm ‚ARGV‘: 0,
Norm ‚ArbeitsruheG-V‘: 1.

* **RS0051695** (`ECLI:AT:OGH0002:1987:RS0051695`): »Die in der Anlage enthaltene (teils taxative, teils demonstrative)
  Aufzählung der Ausnahmen von der Wochenendruhe und Feiertagsruhe (sogenannter Ausnahmekatalog), ist als Ausnahmerecht von
  Arbeitnehmerschutzbestimmungen einschränkend auszulegen.«
* **RS0051786** (`ECLI:AT:OGH0002:1987:RS0051786`): Abschnitt XIV der Anlage ist abschließend; die Liste in XIII Z 7 nur
  beispielsweise (Zitat in `ARGV.VerkehrUndDienste`).
* **RS0051805** (`ECLI:AT:OGH0002:1987:RS0051805`): »"Betriebe des Freizeitbereiches" sind nicht alle Betriebe, die - im
  weiteren Sinn - Freizeitbedürfnisse der Letztverbraucher decken.«
* **RS0052485** (`ECLI:AT:OGH0002:1985:RS0052485`, zum Immobilientreuhänder nach XVI Z 7 lit c): »selbst eine erwiesene
  Gewerbeausübung des Immobilientreuhänders an Sonntagen und Feiertagen nur noch dann rechtswidrig ist, wenn sie an mehr
  als fünfzehn solcher Tage im Jahr vorgenommen würde.«
* VwGH 23. April 2021, Ra 2019/11/0164 (`ECLI:AT:VWGH:2021:RA2019110164.L01`, zu § 1 Abs 2): »Der Wortlaut dieser Bestimmung
  ist eindeutig und setzt voraus, dass die Arbeiten nicht vor oder nach der Wochenend- oder Feiertagsruhe vorgenommen werden
  können.«
* VwGH 27. August 2026, Ro 2025/13/0005 (`ECLI:AT:VWGH:2026:RO2025130005.J04`, zum Gastgewerbe): »so löst eine solche
  Beschäftigung aber einen Anspruch auf Wochenruhe (§ 4 Arbeitsruhegesetz; statt der Wochenendruhe nach § 3
  Arbeitsruhegesetz) aus.«
* VwGH 2. April 1990, 90/19/0049 (`ECLI:AT:VWGH:1990:1990190049.X01`): »Der Verleih von Videokassetten fällt nicht unter den
  Ausnahmetatbestand des Abschnittes 13 Z 7 der Anlage zur ARGV«.
* VwGH 16. Dezember 1993, 93/11/0234 (`ECLI:AT:VWGH:1993:1993110234.X01`): »Die Gefährdung dieses Gutes kann durch die
  Bezahlung von Arbeitslohn grundsätzlich nicht ausgeglichen werden.«
* VfGH 11. Oktober 1993, B239/92 (`ECLI:AT:VFGH:1993:B239.1992`): keine Bedenken gegen die damalige Beschränkung der
  Ausnahmen für den Handel auf den Einzelhandel.

## Spannungen

Keine.

## Befunde

* **Nur die Anlage (`ohne_grund_offen`):** Passt keine Zeile, sagt die Verordnung nur, dass SIE die Arbeit nicht erlaubt;
  das Gesetz oder ein Kollektivvertrag können es trotzdem tun.
* **Nebenarbeit mit Zeitschranke (`nebenarbeit_nicht_vorher`):** Auch unmittelbar zusammenhängende Arbeit ist nicht
  zugelassen, wenn sie vor oder nach der Ruhe möglich ist.
* **Zahl der Leute ist eine eigene Pflicht (`zahl_eigene_pflicht`):** Ob eine Tätigkeit zugelassen ist, hängt nicht von der
  Zahl der Beschäftigten ab.

## Annahmen

* § 1 Abs 2: ‚soweit sie nicht vor oder nach der Wochenend- oder Feiertagsruhe vorgenommen werden können‘ gehört zu beiden Fällen (Zusammenhang und
  Undurchführbarkeit): Der Beistrich vor ‚soweit‘ schließt den ganzen Satz ab, und eine Arbeit, die vorher erledigt werden
  kann, braucht in keinem der beiden Fälle die Ruhe.
* Die Verordnung gilt nur, wo das Arbeitsruhegesetz gilt; für Ausgenommene (§ 1 Abs 2 ARG) und Selbständige sagt sie nichts.

## Nicht modelliert

* @nicht-modelliert p1/abs5: Sprachliche Gleichbehandlung, keine Rechtsfolge.
* @nicht-modelliert p0/t1: § 0 ist der Titel mit der Liste der Kundmachungen; kein Regelungsinhalt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 3 ARG-VO, RS0051695, RS0051786, RS0051805, RS0052485, VwGH Ra 2019/11/0164, Ro 2025/13/0005 | `nebenarbeit_nicht_vorher`, `zahl_eigene_pflicht`, `ohne_grund_offen`, `verordnung_seit_1984`

set_option autoImplicit false

namespace AustrianLawLean.ARGV

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.ARG.SonntagsarbeitGruende10 (Grund zusammenhaengendeArbeit beschaeftigungInRuhe)
open AustrianLawLean.ARG.ArbeitsruheGeltung1 (Ausnahme Kirche argGilt zahlGedeckt)
open AustrianLawLean.ARG.StrafenUndUebergang27 (strafrahmen27 Verstoss)

/-- § 1 Abs 2: Zusätzliche Arbeit zu einer zugelassenen Haupttätigkeit (`haupt`): unmittelbarer Zusammenhang oder ohne sie
    nicht durchführbar, und nicht vor oder nach der Ruhe möglich. `none`, wo schon für die Haupttätigkeit keine Antwort
    besteht.
    @key p1/abs2 -/
def nebenarbeit (haupt : Option Wertung) (unmittelbarerZusammenhang ohneNichtDurchfuehrbar vorOderNachMoeglich : Wertung) :
    Option Wertung :=
  haupt.map (fun h => .und h (zusammenhaengendeArbeit unmittelbarerZusammenhang ohneNichtDurchfuehrbar vorOderNachMoeglich))

/-- § 1 Abs 3: Dürfen Versuche und Forschungsvorhaben fortgeführt werden? @key p1/abs3 -/
def versuchFortfuehren (versuchOderForschung nachEigenartNichtUnterbrechbar : Wertung) : Wertung :=
  .und versuchOderForschung nachEigenartNichtUnterbrechbar

/-- § 1 Abs 4: Ist die Zahl der Beschäftigten auf das unbedingt Notwendige beschränkt? Eine eigene Pflicht des Arbeitgebers;
    sie macht die Tätigkeit selbst nicht unzulässig.
    @key p1/abs4 -/
def zahlPflicht (beschaeftigt notwendig : Nat) : Bool := zahlGedeckt beschaeftigt notwendig

/-- § 1 Abs 1 mit dem Geltungsbereich des ARG: Antwort der Verordnung für die Zeile `p`. Wo das ARG nicht gilt, `none`: Die
    Verordnung sagt dann nichts. Ist offen, ob es gilt, bleibt die Antwort offen.
    @key p1/abs1 -/
def antwortArgv (tag : Datum) (ausnahmen : List Ausnahme) (kirche : Kirche) (p : Posten) (faellt : Wertung)
    (erfuellt : Merkmal → Wertung) (mass : Option Nat) (m : Nat) (zahl : Option Nat) : Option Wertung :=
  match argGilt tag ausnahmen kirche with
  | .nein => none
  | .ja => zulaessig p faellt erfuellt mass tag m zahl
  | .offen => (zulaessig p faellt erfuellt mass tag m zahl).map (fun _ => .offen)

/-- § 1 Abs 1 neben den Gründen des ARG: Darf beschäftigt werden, wenn die Verordnung mit `vo` antwortet und die weiteren
    Gründe `andere` gelten? `weitereAusgeschlossen`: Auch Gesetz, Kollektivvertrag und Bewilligungen erlauben es nicht.
    @key p1/abs1 -/
def beschaeftigungNachVO (vo : Wertung) (andere : List Grund) (weitereAusgeschlossen : Bool) : Wertung :=
  beschaeftigungInRuhe (.zugelassen "ARG-VO" vo :: andere) weitereAusgeschlossen 0 0

/-- § 3: Gilt die Verordnung zeitlich? @key p3 -/
def verordnungInKraft (tag : Datum) : Bool := !Datum.lt tag ⟨1984, 7, 1⟩

/-- § 2 mit § 27 ARG: Der Strafrahmen für eine Beschäftigung in der Ruhe ohne Zulassung (`feiertag`: in der Feiertagsruhe
    nach § 7 statt in der Wochenendruhe nach § 3).
    @key p2 -/
def strafrahmenNachVO (tag : Datum) (feiertag wiederholung : Bool) : Option (Nat × Nat) :=
  strafrahmen27 tag (.abs1 (if feiertag then .p7 else .p3) none) wiederholung false

/-- **Satz (Nebenarbeit):** Kann die Arbeit vor oder nach der Ruhe erledigt werden, ist sie nicht zugelassen, auch wenn sie
    unmittelbar zusammenhängt und ohne sie nichts geht; fehlt beides, auch nicht. -/
theorem nebenarbeit_nicht_vorher :
    (nebenarbeit (some .ja) .ja .ja .ja, nebenarbeit (some .ja) .ja .nein .nein, nebenarbeit (some .ja) .nein .ja .nein,
     nebenarbeit (some .ja) .nein .nein .nein, nebenarbeit (some .nein) .ja .ja .nein, nebenarbeit none .ja .ja .nein)
      = (some .nein, some .ja, some .ja, some .nein, some .nein, none) := by decide

/-- **Satz (Versuche):** Beides muss vorliegen. -/
theorem versuch_beides :
    (versuchFortfuehren .ja .ja, versuchFortfuehren .ja .nein, versuchFortfuehren .nein .ja, versuchFortfuehren .ja .offen)
      = (.ja, .nein, .nein, .offen) := by decide

/-- **Satz (Zahl der Leute):** Die Pflicht ist an der Grenze erfüllt und darüber verletzt; die Zulässigkeit der Tätigkeit
    nach der Anlage rechnet ohne sie. -/
theorem zahl_eigene_pflicht :
    (zahlPflicht 3 3, zahlPflicht 4 3) = (true, false) := by decide

/-- **Satz (kein Verbot aus der Verordnung allein):** Antwortet die Verordnung `nein` und ist sonst nichts ausgeschlossen,
    bleibt die Frage offen; erst wenn alles andere ausgeschlossen ist, lautet sie `nein`. Antwortet die Verordnung `ja`,
    reicht das. -/
theorem ohne_grund_offen :
    (beschaeftigungNachVO .nein [] false, beschaeftigungNachVO .nein [] true, beschaeftigungNachVO .ja [] true,
     beschaeftigungNachVO .nein [.z3Brandschutz] true) = (.offen, .nein, .ja, .ja) := by decide

/-- **Satz (Geltung und Inkrafttreten):** Die Verordnung gilt seit dem 1. Juli 1984; wo das ARG für die Person nicht gilt
    (hier: Jugendliche), antwortet das Modell nicht. -/
theorem verordnung_seit_1984 :
    verordnungInKraft ⟨1984, 6, 30⟩ = false ∧ verordnungInKraft ⟨1984, 7, 1⟩ = true
      ∧ antwortArgv ⟨2027, 1, 3⟩ [.z6Kjbg] .keine gastgewerbe .ja (fun _ => .ja) none 600 none = none
      ∧ antwortArgv ⟨2027, 1, 3⟩ [] .keine gastgewerbe .ja (fun _ => .ja) none 600 none = some .ja := by decide

/-- **Satz (Strafrahmen):** Erstmals 72 bis 2.180 Euro, im Wiederholungsfall 145 bis 2.180 Euro; vor dem 18. Februar 2016
    keine Antwort. -/
theorem strafe_nach_arg :
    (strafrahmenNachVO ⟨2027, 1, 3⟩ false false, strafrahmenNachVO ⟨2027, 1, 1⟩ true true,
     strafrahmenNachVO ⟨2016, 1, 1⟩ false false) = (some (7200, 218000), some (14500, 218000), none) := by decide

/-- **Satz (offene Geltung):** Ist offen, ob das ARG gilt (hier: Lehrkraft an einer Anstalt, deren Eigenschaft offen ist),
    bleibt die Antwort offen. -/
theorem geltung_offen :
    antwortArgv ⟨2027, 1, 3⟩ [.z4 .offen .ja] .keine gastgewerbe .ja (fun _ => .ja) none 600 none
      = some .offen := by decide +kernel

end AustrianLawLean.ARGV
