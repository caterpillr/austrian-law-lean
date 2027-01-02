import AustrianLawLean.VBG.Beendigung
import AustrianLawLean.BDG.Verwaltungsdienst
import AustrianLawLean.Grundlagen.Fristende

/-!
# Zeitlich begrenzte Funktionen, Einstufungsänderung und Angebot vor der Kündigung (§§ 68 bis 70 VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`):
§ 68 (`NOR40212521`), § 69 (`NOR40212522`), § 70 (`NOR12116835`).

Personenkreis: Vertragsbedienstete des Bundes der Schemata v und h. Beamtinnen und Beamte (§§ 141 ff BDG, `BDG.Verwaltungsdienst`), Landes- und Gemeindebedienstete fallen nicht darunter.

Zitate:
* **§ 68 Abs 1 Satz 1 VBG:** „Die Arbeitsplätze der Bewertungsgruppen v1/5 bis v1/7, ausgenommen die Fälle des § 4a Abs. 1, sind befristet für einen Zeitraum von jeweils fünf Jahren zu besetzen.“
* **§ 69 Abs 2 VBG:** „Bei einem Vertragsbediensteten, der das 50. Lebensjahr vollendet und bereits zehn Jahre in diesem Dienstverhältnis zugebracht hat, bedarf die Einstufung in eine niedrigere Bewertungsgruppe seiner Entlohnungsgruppe nicht des Einverständnisses des Vertragsbediensteten.“
* **§ 70 Abs 3 Satz 4 VBG:** „Nimmt der Vertragsbedienstete dieses Angebot nachweislich innerhalb einer Frist von zwei Wochen nach dessen nachweislicher Zustellung an, ist seine Kündigung unzulässig.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: Justiz, Rechtssätze zu §§ 68, 69 und 70 (2. Jänner 2027). Zu §§ 68 und 69 kein Treffer. Zu § 70 sind drei Rechtssätze verzeichnet:
* **OGH RS0129049 (9 ObA 66/13s u. a.):** »Gegen die Verfassungsmäßigkeit der in § 24 Abs 9 VBG festgelegten Resolutivbedingung, bei deren Eintritt das Dienstverhältnis des Vertragsbediensteten durch Zeitablauf endet, bestehen keine Bedenken.« Betrifft § 24 Abs 9, auf den § 70 Abs 3 Satz 3 für die Zustellung verweist; zum Angebot selbst sagt er nichts.
* RS0125344 und RS0125343 betreffen das NÖ LVBG und werden nicht verwendet.
VwGH und VfGH nicht abgefragt.

## Spannungen

### § 70 Abs 2 VBG: Monatserster „vorangehend“
**Art:** Wortlaut
**Wortlaut:** Maßgebend ist „der Monatserste, der der Wirksamkeit der Auflassung des Arbeitsplatzes wegen Vorliegens von Gründen nach § 32 Abs. 4 vorangeht.“
**Rechtsprechung:** keine gefunden.
**Modell:** Wirkt die Auflassung am Monatsersten, sagt der Text nicht, ob dieser oder der vorige Monatserste gemeint ist: offen.

## Annahmen

* Die Angebotsfrist ist eine Handlungsfrist des Vertragsbediensteten: Sie endet am nächsten Werktag, wenn der letzte Tag auf Samstag, Sonntag oder Feiertag fällt (§ 903 ABGB, Art 5 EuFrÜb), wie `Grundlagen.Fristende.Fristfunktion.zivilrecht`.
* Mit dem Tag der Zustellung beginnt die Frist (er zählt nicht mit); die Zustellungsregeln des § 24 Abs 9 sind Eingabe `zustellung`.

## Nicht modelliert

* Welcher Arbeitsplatz „frei oder frei werdend“ ist, die erforderliche Eignung und die Befristungsfolgen nach anderen Gesetzen sind Eingaben.

@nicht-modelliert 10008115/p69/abs6/satz2: Eine Versetzung ist unerheblich: das Ergebnis ist dasselbe; die Funktion hat dafür keine Eingabe
@nicht-modelliert 10008115/p68/abs2/satz4: Aufhebungsvermerk zu Abs 3
@nicht-modelliert 10008115/p69/abs3/satz2: Aufhebungsvermerk zu Abs 4
@nicht-modelliert 10008115/p70/abs3/satz5: Die Ausschreibung des angenommenen Arbeitsplatzes unterbleibt; Pflicht der Personalstelle ohne Rechtsfolge für die Bediensteten im Modell
@nicht-modelliert 10008115/p70/abs3/satz3: Die Zustellung richtet sich nach § 24 Abs 9; der Zustelltag ist Eingabe

Mutation: alle gültigen Mutanten getötet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 68, 69, 70 VBG (zeitlich begrenzte Funktionen, Einstufungsänderung, Angebot vor Kündigung), OGH RS0129049 | `vbg_befristung_v15`, `vbg_fuenfzig_zehn_ohne_zustimmung`, `vbg_angebot_annahme_sperrt_kuendigung`

namespace AustrianLawLean.VBG.VerwaltungFunktionen

open Grundlagen
open Grundlagen.Datum
open Grundlagen.Wertung (Wertung)

/-! ## Zeitlich begrenzte Funktionen (§ 68) -/

/-- Der Arbeitsplatz, an den § 68 eine Befristung knüpft. -/
inductive Platz where
  /-- Bewertungsgruppe v1/5 bis v1/7, kein Fall des § 4a Abs 1. -/
  | v157
  /-- § 4a Abs 1 Z 3 (Generalsekretariat o. Ä. nach Abs 1a Z 1). -/
  | z3
  /-- § 4a Abs 1 Z 4 (Abs 1a Z 2). -/
  | z4
  /-- § 4a Abs 1 Z 1 in v1/5 bis v1/7 (Abs 5 Z 1). -/
  | z1v157
  /-- § 4a Abs 1 Z 2 in v1/5 bis v1/7 (Abs 5 Z 2). -/
  | z2v157
  /-- Anderer Arbeitsplatz. -/
  | sonst
  deriving DecidableEq, Repr

/-- Wie der Arbeitsplatz befristet zu besetzen ist. -/
inductive Befristung where
  | fuenfJahre
  /-- Befristet, aber nicht auf fünf Jahre (Dienstbereich mit Versetzungen, Abs 4). -/
  | befristetOhneFuenfJahre
  | funktionsdauerMinisterin
  | funktionsdauerKanzlerin
  | funktionsdauerOrgan
  | gesetzgebungsperiode
  /-- § 68 ordnet nichts an. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 68 Abs 1, 1a, 4 und 5: Wie ist zu befristen? `versetzungsbereich`: Dienstbereich, in dem nach der Natur des Dienstes nach einiger Zeit versetzt wird.
    @key p68/abs1/satz1 @key p68/abs1a/satz1 @key p68/abs1a/z1 @key p68/abs1a/z2 @key p68/abs4/satz1 @key p68/abs5/satz1 @key p68/abs5/z1 @key p68/abs5/z2 @key p68/abs5/s1 -/
def befristung (p : Platz) (versetzungsbereich : Bool) : Befristung :=
  match p with
  | .v157 => if versetzungsbereich then .befristetOhneFuenfJahre else .fuenfJahre
  | .z3 => .funktionsdauerMinisterin
  | .z4 => .funktionsdauerKanzlerin
  | .z1v157 => .funktionsdauerOrgan
  | .z2v157 => .gesetzgebungsperiode
  | .sonst => .nichtGeregelt

/-- Befund: Auf v1/5 bis v1/7 wird für fünf Jahre besetzt, außer im Versetzungsbereich und in den Fällen des § 4a Abs 1. -/
theorem vbg_befristung_v15 :
    befristung .v157 false = .fuenfJahre ∧ befristung .v157 true = .befristetOhneFuenfJahre ∧ befristung .z3 false = .funktionsdauerMinisterin ∧
    befristung .z4 false = .funktionsdauerKanzlerin ∧ befristung .z1v157 false = .funktionsdauerOrgan ∧ befristung .z2v157 false = .gesetzgebungsperiode ∧
    befristung .sonst false = .nichtGeregelt := by decide

/-- § 68 Abs 1 Satz 2 und Abs 4 Satz 2: Sind befristete Weiterbestellungen bei v1/5 bis v1/7 zulässig? Ja, außer in Dienstbereichen mit Versetzungen; für andere Plätze sagt die Bestimmung nichts.
    @key p68/abs1/satz2 @key p68/abs4/satz2 -/
def weiterbestellungZulaessig (p : Platz) (versetzungsbereich : Bool) : Wertung :=
  match p with
  | .v157 => if versetzungsbereich then .nein else .ja
  | _ => .offen

example : weiterbestellungZulaessig .v157 false = .ja ∧ weiterbestellungZulaessig .v157 true = .nein ∧ weiterbestellungZulaessig .z3 false = .offen := by decide

/-- § 68 Abs 2 Satz 1: Ist ein Arbeitsplatz zuzuweisen? Wenn die befristete Funktion ohne Weiterbestellung endet oder die Person von einem Arbeitsplatz der Bewertungsgruppe v1/5, v1/6 oder v1/7 abberufen wird,
    sie im Dienstverhältnis bleibt und nicht schon ein anderer Arbeitsplatz dauernd oder nach Abs 1 zugewiesen ist.
    @key p68/abs2/satz1 -/
def zuweisungNoetig (endetOhneWeiterbestellung abberufenVonV157 verbleibt andererSchonZugewiesen : Bool) : Bool :=
  (endetOhneWeiterbestellung || abberufenVonV157) && verbleibt && !andererSchonZugewiesen

example : zuweisungNoetig true false true false = true ∧ zuweisungNoetig false true true false = true ∧ zuweisungNoetig false false true false = false ∧
    zuweisungNoetig true false false false = false ∧ zuweisungNoetig true false true true = false := by decide

/-- § 68 Abs 2 Satz 2 und § 69 Abs 9 Satz 3: Darf die frühere Bewertungsgruppe (vor der Betrauung) unterschritten werden? Unterschreiten braucht die schriftliche Zustimmung; ohne Unterschreitung sagt der Satz nichts.
    @key p68/abs2/satz2 @key p69/abs9/satz3 -/
def unterschreitungZulaessig (unterschritten schriftlicheZustimmung : Bool) : Wertung :=
  if !unterschritten then .offen else if schriftlicheZustimmung then .ja else .nein

example : unterschreitungZulaessig true true = .ja ∧ unterschreitungZulaessig true false = .nein ∧ unterschreitungZulaessig false false = .offen := by decide

/-- § 68 Abs 2 Satz 3: Wird die Person kraft Gesetzes auf die Planstelle der früheren Einstufung übergeleitet? Wenn zuzuweisen war und die Zuweisung unterblieben ist.
    @key p68/abs2/satz3 -/
def ueberleitungKraftGesetzes (zuweisungWarNoetig zugewiesen : Bool) : Bool := zuweisungWarNoetig && !zugewiesen

example : ueberleitungKraftGesetzes true false = true ∧ ueberleitungKraftGesetzes true true = false ∧ ueberleitungKraftGesetzes false false = false := by decide

/-- § 68 Abs 6: Bleibt die bisherige Einstufung bei Betrauung mit einem Arbeitsplatz des Abs 5, und gilt die Person als dienstzugeteilt, wenn sie im Personalstand einer anderen Dienststelle bleibt?
    @key p68/abs6/satz1 @key p68/abs6/satz2 -/
def beiAbsFuenf (arbeitsplatzNachAbs5 personalstandAndereDienststelle : Bool) : Wertung × Wertung :=
  if arbeitsplatzNachAbs5 then (.ja, if personalstandAndereDienststelle then .ja else .offen) else (.offen, .offen)

example : beiAbsFuenf true true = (.ja, .ja) ∧ beiAbsFuenf true false = (.ja, .offen) ∧ beiAbsFuenf false true = (.offen, .offen) := by decide

/-- § 68 Abs 7 und § 69 Abs 9 Satz 1: Kann jederzeit ohne Angabe von Gründen abberufen werden? Für Arbeitsplätze nach § 68 Abs 1a oder 5 und für die Betrauung nach § 69 Abs 7 Z 1; sonst sagen die Sätze nichts.
    @key p68/abs7 @key p69/abs9/satz1 -/
def abberufungJederzeit (arbeitsplatzNachAbs1aOder5 betrauungNach69Abs7Z1 : Bool) : Wertung :=
  if arbeitsplatzNachAbs1aOder5 || betrauungNach69Abs7Z1 then .ja else .offen

example : abberufungJederzeit true false = .ja ∧ abberufungJederzeit false true = .ja ∧ abberufungJederzeit false false = .offen := by decide

/-! ## Einstufungsänderung bei Verwendungsänderung (§ 69) -/

/-- § 69 Abs 1: Ändert sich die Einstufung nach den Abs 2 bis 5? Nur außerhalb der Fälle des § 68 und des Abs 9, wenn die neue Verwendung nicht mehr der Entlohnungs- oder Bewertungsgruppe entspricht.
    @key p69/abs1/satz1 @key p69/abs1/z1 @key p69/abs1/z2 @key p69/abs1/s1 -/
def einstufungAendertSich (fallDesParagraf68OderAbs9 nichtMehrEntlohnungsgruppe nichtMehrBewertungsgruppe : Bool) : Wertung :=
  if fallDesParagraf68OderAbs9 then .offen else if nichtMehrEntlohnungsgruppe || nichtMehrBewertungsgruppe then .ja else .offen

example : einstufungAendertSich false true false = .ja ∧ einstufungAendertSich false false true = .ja ∧ einstufungAendertSich false false false = .offen ∧
    einstufungAendertSich true true true = .offen := by decide

/-- § 69 Abs 2, 3 und 5: Braucht die Einstufungsänderung das Einverständnis der oder des Vertragsbediensteten? `.ja`: ja. Eine niedrigere Entlohnungsgruppe braucht es immer.
    Die Fälle des § 68 und des Abs 9 (befristete Funktionen, Kabinett) haben eigene Regeln (`unterschreitungZulaessig`) und gehören nicht hierher. Eine
    niedrigere Bewertungsgruppe derselben Entlohnungsgruppe braucht es nicht im Dienstbereich mit Versetzungen und nicht, wenn das 50. Lebensjahr vollendet und zehn Jahre in diesem Dienstverhältnis
    zugebracht sind; sonst ja. Wird nicht unterschritten, sagt das Gesetz nichts (`offen`), außer im Versetzungsbereich, wo die neue Einstufung ohne Einverständnis gilt.
    @key p69/abs2/satz1 @key p69/abs2/satz2 @key p69/abs3/satz1 @key p69/abs5/satz1 @key p69/abs5/satz2 -/
def einverstaendnisNoetig (niedrigereEntlohnungsgruppe niedrigereBewertungsgruppe andereBewertungsgruppe fuenfzigVollendet zehnJahreImDienstverhaeltnis versetzungsbereich : Bool) : Wertung :=
  if niedrigereEntlohnungsgruppe then .ja
  else if versetzungsbereich && (andereBewertungsgruppe || niedrigereBewertungsgruppe) then .nein
  else if niedrigereBewertungsgruppe then (if fuenfzigVollendet && zehnJahreImDienstverhaeltnis then .nein else .ja)
  else .offen

/-- Befund: Wer 50 ist und zehn Jahre im Dienstverhältnis, muss einer niedrigeren Bewertungsgruppe nicht zustimmen, einer niedrigeren Entlohnungsgruppe schon. Beide Bedingungen sind nötig. -/
theorem vbg_fuenfzig_zehn_ohne_zustimmung :
    einverstaendnisNoetig false true true true true false = .nein ∧ einverstaendnisNoetig true true true true true false = .ja ∧
    einverstaendnisNoetig false true true false true false = .ja ∧ einverstaendnisNoetig false true true true false false = .ja := by decide

example : einverstaendnisNoetig false true true false false true = .nein ∧ einverstaendnisNoetig false false true false false true = .nein ∧
    einverstaendnisNoetig false false false false false false = .offen ∧
    einverstaendnisNoetig false false false false false true = .offen ∧ einverstaendnisNoetig true false true false false true = .ja := by decide

/-- § 69 Abs 2 Satz 1 („das 50. Lebensjahr vollendet“): am Tag `tag` vollendet, wenn der 50. Geburtstag erreicht ist (Vollendung mit Beginn des Geburtstags, Lesart nach § 21 ABGB).
    @key p69/abs2/satz1 -/
def fuenfzigVollendet (geboren tag : Datum) : Bool := le (plusJahre geboren 50) tag

example : fuenfzigVollendet ⟨1977, 5, 10⟩ ⟨2027, 5, 10⟩ = true ∧ fuenfzigVollendet ⟨1977, 5, 10⟩ ⟨2027, 5, 9⟩ = false := by decide

/-- § 69 Abs 6 Satz 1: Eine Einstufungsänderung nach den Abs 1 bis 5 oder 9 oder nach § 68 ändert unmittelbar die Entlohnung.
    @key p69/abs6/satz1 -/
def entlohnungAendertSichUnmittelbar (einstufungGeaendert : Bool) : Wertung := if einstufungGeaendert then .ja else .offen

example : entlohnungAendertSichUnmittelbar true = .ja ∧ entlohnungAendertSichUnmittelbar false = .offen := by decide

/-- § 69 Abs 7: Bleibt die bisherige Einstufung bei der Betrauung mit einem Arbeitsplatz für § 4a Abs 1 Z 1 oder als Leitung eines Büros einer Generalsekretärin oder eines Generalsekretärs? Ja, wenn der
    Arbeitsplatz nicht v1/5 bis v1/7 angehört (Z 1) und kein anderer Arbeitsplatz dauernd oder nach § 68 Abs 1 betraut ist (Z 2); sonst sagt Abs 7 nichts.
    @key p69/abs7/satz1 @key p69/abs7/z1 @key p69/abs7/z2 @key p69/abs7/s1 -/
def bleibtEinstufung (betrautKabinettOderBueroGs arbeitsplatzV157 andererArbeitsplatzDauerndOder68 : Bool) : Wertung :=
  if betrautKabinettOderBueroGs && !arbeitsplatzV157 && !andererArbeitsplatzDauerndOder68 then .ja else .offen

example : bleibtEinstufung true false false = .ja ∧ bleibtEinstufung true true false = .offen ∧ bleibtEinstufung true false true = .offen ∧
    bleibtEinstufung false false false = .offen := by decide

/-- § 69 Abs 7 Schlussteil: Gilt die Person als dienstzugeteilt, wenn sie bei der Betrauung im Personalstand einer anderen Dienststelle bleibt?
    @key p69/abs7/s1 -/
def dienstzugeteiltBeiBueroBetrauung (betrautNachZ1 verbleibtImPersonalstandAndererDienststelle : Bool) : Wertung :=
  if betrautNachZ1 && verbleibtImPersonalstandAndererDienststelle then .ja else .offen

example : dienstzugeteiltBeiBueroBetrauung true true = .ja ∧ dienstzugeteiltBeiBueroBetrauung true false = .offen := by decide

/-- § 69 Abs 8: Ist die dauernde Betrauung mit dem Arbeitsplatz zulässig? In den ersten drei Jahren (36 Monate) gilt die Betrauung nicht als dauernd; danach zulässig, wenn die Person nicht mit einem anderen
    Arbeitsplatz dauernd oder nach § 68 Abs 1 betraut ist. Der Rechenkern ist der des § 141 Abs 8 BDG.
    @key p69/abs8/satz1 @key p69/abs8/satz2 -/
def dauerndeBetrauungZulaessig (monateSolcherVerwendung : Nat) (andererArbeitsplatzDauerndOder68 : Bool) : Bool :=
  BDG.Verwaltungsdienst.dauerndeBetrauungImKabinett monateSolcherVerwendung andererArbeitsplatzDauerndOder68

example : dauerndeBetrauungZulaessig 35 false = false ∧ dauerndeBetrauungZulaessig 36 false = true ∧ dauerndeBetrauungZulaessig 36 true = false := by decide

/-- § 69 Abs 9 Satz 2: Ist nach einer Abberufung ein anderer Arbeitsplatz zuzuweisen? Wenn die Person von Abs 7 Z 1 und 2 erfasst war und noch nicht dauernd betraut wurde.
    @key p69/abs9/satz2 -/
def zuweisungNachAbberufung (vonAbs7ErfasstUndAbberufen dauerndBetraut : Bool) : Bool := vonAbs7ErfasstUndAbberufen && !dauerndBetraut

example : zuweisungNachAbberufung true false = true ∧ zuweisungNachAbberufung true true = false ∧ zuweisungNachAbberufung false false = false := by decide

/-- § 69 Abs 9 Satz 4: Wird ohne anderen Arbeitsplatz kraft Gesetzes auf die Planstelle der früheren Einstufung übergeleitet?
    @key p69/abs9/satz4 -/
def ueberleitungNachAbberufung (zuweisungNoetig zugewiesen : Bool) : Bool := zuweisungNoetig && !zugewiesen

example : ueberleitungNachAbberufung true false = true ∧ ueberleitungNachAbberufung true true = false := by decide

/-! ## Angebot vor der Kündigung (§ 70) -/

/-- § 70 Abs 1: Muss vor der Kündigung ein Arbeitsplatz angeboten werden? Nur wenn nach § 32 Abs 4 gekündigt werden kann (`VBG.Beendigung.bedarfskuendigungMoeglich`), ein freier oder frei werdender
    Arbeitsplatz im Ressort besetzt werden soll, die Person die Ausbildung und Eignung hat und der Platz ihrer Entlohnungsgruppe entspricht.
    @key p70/abs1/satz1 @key p70/abs1/z1 @key p70/abs1/z2 -/
def angebotPflicht (kuendbarNachParagraf32Abs4 freierArbeitsplatzImRessort ausbildungUndEignung gleicheEntlohnungsgruppe : Bool) : Bool :=
  kuendbarNachParagraf32Abs4 && freierArbeitsplatzImRessort && ausbildungUndEignung && gleicheEntlohnungsgruppe

example : angebotPflicht true true true true = true ∧ angebotPflicht false true true true = false ∧ angebotPflicht true false true true = false ∧
    angebotPflicht true true false true = false ∧ angebotPflicht true true true false = false ∧
    angebotPflicht (VBG.Beendigung.bedarfskuendigungMoeglich false true false false) true true true = true ∧
    angebotPflicht (VBG.Beendigung.bedarfskuendigungMoeglich false true true false) true true true = false := by decide

/-- § 70 Abs 2: Maßgebender Monatserster für die Suche. `none`: die Auflassung wirkt selbst an einem Monatsersten, der Text sagt dann nicht, welcher gemeint ist.
    @key p70/abs2 -/
def massgebenderMonatserster (auflassungWirksam : Datum) : Option Datum :=
  if auflassungWirksam.tag = 1 then none else some ⟨auflassungWirksam.jahr, auflassungWirksam.monat, 1⟩

example : massgebenderMonatserster ⟨2027, 5, 17⟩ = some ⟨2027, 5, 1⟩ ∧ massgebenderMonatserster ⟨2027, 5, 1⟩ = none := by decide

/-- Die Lage nach der Prüfung der Arbeitsplätze und dem Angebot. -/
inductive Kuendigungslage where
  /-- Kein Arbeitsplatz verfügbar: sofort zulässig. -/
  | sofortZulaessig
  /-- Fristgerecht angenommen: unzulässig. -/
  | unzulaessig
  /-- Nicht angenommen: die Kündigung ist in Aussicht genommen. -/
  | inAussichtGenommen
  /-- Die Frist läuft noch, oder der Fall ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 70 Abs 3: Die Lage am Tag `heute`. `zustellung` ist die nachweisliche Zustellung der Verständigung, `annahme` die nachweisliche Annahme. Die Frist von zwei Wochen ist eine Handlungsfrist (Zivilrecht).
    @key p70/abs3/satz1 @key p70/abs3/satz2 @key p70/abs3/satz4 -/
def kuendigungslage (arbeitsplatzVerfuegbar : Bool) (zustellung : Datum) (annahme : Option Datum) (heute : Datum) : Kuendigungslage :=
  if !arbeitsplatzVerfuegbar then .sofortZulaessig
  else
    let ende := Fristende.Fristfunktion.zivilrecht.ende (Fristende.argKalender .offen) (plusTage zustellung 14).toTag
    match annahme with
    | some a =>
      if lt a zustellung then .offen
      else match ende.rechtzeitig a.toTag with
        | .ja => .unzulaessig
        | .nein => .inAussichtGenommen
        | .offen => .offen
    | none => match ende.rechtzeitig heute.toTag with
      | .nein => .inAussichtGenommen
      | _ => .offen

/-- Befund: Wer das Angebot bis zum letzten Tag annimmt, kann nicht gekündigt werden; ohne Arbeitsplatz ist sofort zu kündigen erlaubt. -/
theorem vbg_angebot_annahme_sperrt_kuendigung :
    kuendigungslage true ⟨2027, 3, 1⟩ (some ⟨2027, 3, 15⟩) ⟨2027, 3, 20⟩ = .unzulaessig ∧
    kuendigungslage true ⟨2027, 3, 1⟩ (some ⟨2027, 3, 16⟩) ⟨2027, 3, 20⟩ = .inAussichtGenommen ∧
    kuendigungslage false ⟨2027, 3, 1⟩ none ⟨2027, 3, 2⟩ = .sofortZulaessig := by decide +kernel

example : kuendigungslage true ⟨2027, 3, 1⟩ none ⟨2027, 3, 15⟩ = .offen ∧ kuendigungslage true ⟨2027, 3, 1⟩ none ⟨2027, 3, 16⟩ = .inAussichtGenommen ∧
    kuendigungslage true ⟨2027, 3, 1⟩ (some ⟨2027, 2, 28⟩) ⟨2027, 3, 20⟩ = .offen ∧
    kuendigungslage true ⟨2027, 3, 6⟩ (some ⟨2027, 3, 22⟩) ⟨2027, 3, 25⟩ = .unzulaessig ∧
    kuendigungslage true ⟨2027, 3, 6⟩ (some ⟨2027, 3, 23⟩) ⟨2027, 3, 25⟩ = .inAussichtGenommen := by decide +kernel

/-- Fällt das Ende auf den Karfreitag (26. März 2027), bleibt bei einer Annahme danach offen, ob die Frist gewahrt ist. -/
example : kuendigungslage true ⟨2027, 3, 12⟩ (some ⟨2027, 3, 29⟩) ⟨2027, 4, 5⟩ = .offen ∧
    kuendigungslage true ⟨2027, 3, 12⟩ (some ⟨2027, 3, 26⟩) ⟨2027, 4, 5⟩ = .unzulaessig := by decide +kernel

end AustrianLawLean.VBG.VerwaltungFunktionen
