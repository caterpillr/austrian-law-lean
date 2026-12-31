import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Gemeindebeamten-Kranken- und Unfallfürsorge: Fristen für Ansprüche und Antrag (§§ 13, 24, 47 Abs 2, 49 GKUFG 2026)

Fassung: RIS, Gesamtfassung des Gemeindebeamten-Kranken- und Unfallfürsorgegesetzes 2026 (Tirol, LGBl. Nr. 71/2026,
Gesetzesnummer `20001069`), Abruf für den 31. Dezember 2026; das Gesetz tritt am 1. Oktober 2026 in Kraft: § 13 (`LTI40055736`),
§ 24 (`LTI40055747`), § 47 (`LTI40055770`), § 49 (`LTI40055772`).

§ 13 Abs 1: „Ansprüche auf Ersatz der Kosten der Krankenbehandlung (§ 6) sind bei sonstigem Verlust spätestens innerhalb
von drei Jahren nach dem Beginn der Krankenbehandlung bei der Verwaltungskommission geltend zu machen.“

§ 24 Abs 1: „Ansprüche auf Leistungen nach § 36 sind bei sonstigem Verlust spätestens innerhalb von zwei Jahren nach dem
Beginn der Krankenbehandlung, wenn diese jedoch mehr als sechs Monate, aber nicht länger als ein Jahr dauert, innerhalb von
30 Monaten nach dem Beginn der Krankenbehandlung bei der Verwaltungskommission geltend zu machen.“

§ 24 Abs 4: „Ansprüche auf Leistungen nach § 46 sind bei sonstigem Verlust innerhalb von zwei Jahren nach dem Tod des
Schwerversehrten geltend zu machen.“

§ 24 Abs 6: „Eine Nachsicht von der Versäumnis der in den Abs. 1 bis 5 festgesetzten Fristen ist nur in den Fällen möglich,
in denen der Anspruchsberechtigte nachweist, dass ihm ohne sein Verschulden die Einhaltung der Frist nicht möglich war.“

§ 47 Abs 2: „Der früheren Ehefrau (dem früheren Ehemann) gebührt die Rente nur auf Antrag. Sie fällt, wenn der Antrag binnen
drei Monaten nach dem Tod des Beamten gestellt wird, mit dem auf den Sterbetag folgenden Monatsersten, in allen übrigen
Fällen mit dem der Antragstellung folgenden Monatsersten an. Wird der Antrag an einem Monatsersten gestellt, so fällt die
Rente an diesem Tag an.“ § 49: „§ 47 Abs. 2 gilt sinngemäß.“

## Rechtsprechung

Nicht abgefragt: Das Gesetz gilt seit 1. Oktober 2026.

## Spannungen

**Verweisfehler.** § 24 Abs 4 nennt ‚Leistungen nach § 46‘, also die Witwenrente, und knüpft an den Tod eines
Schwerversehrten an; gemeint ist offenbar die Witwenbeihilfe des § 51 (im Vorgängergesetz § 56). Das Modell wendet die
Zwei-Jahres-Frist vorsichtig auf beide an.

## Befunde

* **Verlust nach Fristablauf, mit Nachsicht (`verspaetet_ohne_nachsicht`):** Wer die Frist ohne Nachweis fehlenden
  Verschuldens versäumt, verliert den Anspruch.
* **Antrag nach drei Monaten kostet Monate (`antrag_spaet_spaeter`):** Die Rente beginnt dann erst mit dem Monatsersten nach
  dem Antrag.

## Annahmen

* Fristen in Monaten ab dem Ereignis, bei kürzerem Monat am Monatsende (Annahme). Ob ein freier Tag das Ende verschiebt,
  sagt das Gesetz nicht: zwischen dem rechnerischen und dem nächsten Werktag `offen`.

## Nicht modelliert

* Für Ereignisse vor dem 1. Oktober 2026 gibt es keine Übergangsregel: `offen`.
* @nicht-modelliert 20001069/p47/abs2/satz1: Rente nur auf Antrag; hier wird nur der Beginn gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13, 24, 47 Abs 2, 49 GKUFG 2026 (Fristen für Ansprüche) | `verspaetet_ohne_nachsicht`, `antrag_spaet_spaeter`

set_option autoImplicit false

namespace AustrianLawLean.TirGemKUFG.Fristen

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)

/-- Beginn der Geltung (§ 82 Abs 1). -/
def inkrafttreten : Datum := ⟨2026, 10, 1⟩

/-- Die Ansprüche mit ihrer Frist. -/
inductive Anspruch
  /-- § 13 Abs 1: Krankenbehandlung, ab Beginn. -/
  | krankenbehandlung
  /-- § 13 Abs 2 bis 5: Anstaltspflege, Sonderleistungen, lange Behandlung, Entbindung, Maßnahmen, ab deren Ende. -/
  | kostenNachEnde
  /-- § 24 Abs 1: Heilbehandlung nach Dienstunfall, ab Beginn, Dauer höchstens sechs Monate. -/
  | unfallBehandlungKurz
  /-- § 24 Abs 1: Dauer mehr als sechs Monate, aber höchstens ein Jahr, ab Beginn. -/
  | unfallBehandlungMittel
  /-- § 24 Abs 2 und 3: Anstaltspflege und lange Behandlung nach Unfall, ab Ende (bzw. Teilabrechnung). -/
  | unfallNachEnde
  /-- § 24 Abs 4 (Wortlaut § 46, gemeint offenbar § 51) und Abs 5: Witwenbeihilfe und Bestattungskostenbeitrag, ab dem Tod. -/
  | nachTod
  deriving DecidableEq, Repr

/-- Frist in Monaten.
    @key 20001069/p13/abs1
    @key 20001069/p13/abs2
    @key 20001069/p13/abs3
    @key 20001069/p13/abs4
    @key 20001069/p13/abs5
    @key 20001069/p24/abs1
    @key 20001069/p24/abs2
    @key 20001069/p24/abs3
    @key 20001069/p24/abs4
    @key 20001069/p24/abs5 -/
def fristMonate : Anspruch → Nat
  | .krankenbehandlung => 36
  | .kostenNachEnde => 36
  | .unfallBehandlungKurz => 24
  | .unfallBehandlungMittel => 30
  | .unfallNachEnde => 24
  | .nachTod => 24

/-- Rechtzeitig geltend gemacht? `ereignis`: Beginn, Ende oder Todestag je nach Anspruch. Vor dem Inkrafttreten `offen`.
    Versäumt und `nachsicht` (fehlendes Verschulden nachgewiesen) nicht `nein`: `offen`, weil die Nachsicht nur möglich ist.
    @key 20001069/p13/abs6
    @key 20001069/p24/abs6 -/
def rechtzeitig (a : Anspruch) (ereignis geltendGemacht : Datum) (nachsicht : Wertung) : Wertung :=
  if ereignis.lt inkrafttreten then .offen
  else
    match Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung (ereignis.plusMonate (fristMonate a)) geltendGemacht,
      nachsicht with
    | .nein, .nein => .nein
    | .nein, _ => .offen
    | w, _ => w

/-- Der auf `d` folgende Monatserste. -/
def folgenderMonatserster (d : Datum) : Datum := Datum.plusMonate ⟨d.jahr, d.monat, 1⟩ 1

/-- Tag, mit dem die Rente nach § 47 Abs 2 (über § 49 auch für Eltern und Geschwister) anfällt. `none`, wenn der Antrag
    zwischen dem rechnerischen Ende der drei Monate und dem nächsten Werktag liegt, oder vor dem Todestag (unmöglich).
    @key 20001069/p47/abs2/satz2
    @key 20001069/p47/abs2/satz3
    @key 20001069/p49/t1/satz3
    @nicht-modelliert 20001069/p49/t1/satz1: Anspruch dem Grunde nach, Modul `Hinterbliebene`.
    @nicht-modelliert 20001069/p49/t1/satz2: Rangfolge, keine Frist.
    @nicht-modelliert 20001069/p47/abs1: Höhe der Hinterbliebenenrente, steht im Modul `Hinterbliebene`.
    @nicht-modelliert 20001069/p47/abs2/satz1: Anspruch dem Grunde nach.
    @nicht-modelliert 20001069/p47/abs3: Befristung, braucht Eingaben.
    @nicht-modelliert 20001069/p47/abs4: keine Frist.
    @nicht-modelliert 20001069/p47/abs5: keine Frist.
    @nicht-modelliert 20001069/p47/abs6: keine Frist.
    @nicht-modelliert 20001069/p47/abs7: keine Frist. -/
def anfallTag (tod antrag : Datum) : Option Datum :=
  if antrag.lt tod then none
  else
    match Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung (tod.plusMonate 3) antrag with
    | .ja => some (folgenderMonatserster tod)
    | .offen => none
    | .nein => some (if antrag.tag = 1 then antrag else folgenderMonatserster antrag)

/-! ## Sätze -/

/-- Versäumt ohne Nachsichtsgrund: `nein`; mit ungeklärtem oder nachgewiesenem Grund `offen`; vor dem 1. Oktober 2026 `offen`. -/
theorem verspaetet_ohne_nachsicht :
    rechtzeitig .nachTod ⟨2026, 10, 1⟩ ⟨2028, 10, 3⟩ .nein = .nein ∧
    rechtzeitig .nachTod ⟨2026, 10, 1⟩ ⟨2028, 10, 3⟩ .ja = .offen ∧
    rechtzeitig .nachTod ⟨2026, 10, 1⟩ ⟨2028, 10, 3⟩ .offen = .offen ∧
    rechtzeitig .nachTod ⟨2026, 9, 30⟩ ⟨2026, 10, 5⟩ .nein = .offen := by decide +kernel

/-- Die Fristen: 36, 24 und 30 Monate, am letzten Tag rechtzeitig. Fällt der rechnerische Tag auf einen Samstag
    (1. September 2029), ist der Montag danach offen. -/
theorem fristen_grenzen :
    rechtzeitig .krankenbehandlung ⟨2027, 3, 1⟩ ⟨2030, 3, 1⟩ .nein = .ja ∧
    rechtzeitig .krankenbehandlung ⟨2027, 3, 1⟩ ⟨2030, 3, 2⟩ .nein = .nein ∧
    rechtzeitig .kostenNachEnde ⟨2027, 3, 1⟩ ⟨2030, 3, 1⟩ .nein = .ja ∧
    rechtzeitig .unfallBehandlungKurz ⟨2027, 3, 1⟩ ⟨2029, 3, 1⟩ .nein = .ja ∧
    rechtzeitig .unfallBehandlungKurz ⟨2027, 3, 1⟩ ⟨2029, 3, 2⟩ .nein = .nein ∧
    rechtzeitig .unfallNachEnde ⟨2027, 3, 1⟩ ⟨2029, 3, 1⟩ .nein = .ja ∧
    rechtzeitig .unfallBehandlungMittel ⟨2027, 3, 1⟩ ⟨2029, 9, 3⟩ .nein = .offen ∧
    rechtzeitig .unfallBehandlungMittel ⟨2027, 3, 1⟩ ⟨2029, 9, 4⟩ .nein = .nein := by decide +kernel

/-- Der Antrag binnen drei Monaten wirkt auf den Monatsersten nach dem Tod zurück; danach erst ab dem Monatsersten nach dem
    Antrag, außer er wird an einem Monatsersten gestellt. -/
theorem antrag_spaet_spaeter :
    anfallTag ⟨2027, 1, 15⟩ ⟨2027, 4, 15⟩ = some ⟨2027, 2, 1⟩ ∧
    anfallTag ⟨2027, 1, 15⟩ ⟨2027, 4, 16⟩ = some ⟨2027, 5, 1⟩ ∧
    anfallTag ⟨2027, 1, 15⟩ ⟨2027, 6, 1⟩ = some ⟨2027, 6, 1⟩ ∧
    anfallTag ⟨2027, 1, 15⟩ ⟨2027, 1, 14⟩ = none := by decide +kernel

/-- Nach der jeweiligen Frist ist es zu spät: ein Tag nach 36 bzw. 24 Monaten; am letzten Tag der 24 Monate noch rechtzeitig. -/
theorem fristen_letzter_tag :
    rechtzeitig .kostenNachEnde ⟨2027, 3, 1⟩ ⟨2030, 3, 2⟩ .nein = .nein ∧
    rechtzeitig .unfallNachEnde ⟨2027, 3, 1⟩ ⟨2029, 3, 2⟩ .nein = .nein ∧
    rechtzeitig .nachTod ⟨2027, 3, 1⟩ ⟨2029, 3, 1⟩ .nein = .ja := by decide +kernel

end AustrianLawLean.TirGemKUFG.Fristen
