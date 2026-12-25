import AustrianLawLean.NO.Verdachtsmeldung
import AustrianLawLean.RAO.Verschwiegenheit

/-!
# Notariatsordnung — Verschwiegenheit der Notarin und des Notars (§ 37 NO)

Wer beim Notariat ein Geschäft abschließt, soll sich darauf verlassen können, dass darüber geschwiegen wird. § 37 regelt die
Verschwiegenheit, ihre Grenzen beim Datenschutz und die Auskunftspflicht bei Geldwäschereiverdacht.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Notariatsordnung (NO, Gesetzesnummer `10001677`): § 37
(`NOR40263739`) (seit 1. Jänner 2025). Für frühere Tage antwortet das Modul nicht.

Zitate:
* **§ 37 Abs 1 NO:** „Soweit der Notar nicht nach diesem Gesetze Mittheilungen aus seinen Acten zu machen hat, ist er den Betheiligten zur Verschwiegenheit über die vor ihm stattgehabten Verhandlungen verpflichtet.“
* **§ 37 Abs 3 Satz 2 NO:** „Dieses Recht darf durch gerichtliche oder sonstige behördliche Maßnahmen, insbesondere durch Vernehmung von Hilfskräften des Notars oder dadurch, daß die Herausgabe von Schriftstücken, Bild-, Ton- oder Datenträgern aufgetragen wird oder diese beschlagnahmt werden, nicht umgangen werden; besondere Regelungen zur Abgrenzung dieses Verbots bleiben unberührt.“
* **§ 37 Abs 4 NO:** „Soweit dies das Recht des Notars auf Verschwiegenheit zur Sicherstellung des Schutzes der Partei oder der Rechte und Freiheiten anderer Personen oder der Durchsetzung zivilrechtlicher Ansprüche erfordert, kann sich die betroffene Person nicht auf die Rechte der Art. 12 bis 22 und Art. 34 der Verordnung (EU) 2016/679“ … „sowie des § 1 DSG berufen.“
* **§ 37 Abs 6 Satz 2 NO:** „Diese Verpflichtung besteht unabhängig davon, ob der Notar zuvor eine Verdachtsmeldung (§ 36c Abs. 1) erstattet hat; sie entfällt unter den in § 36c Abs. 1 dritter Satz genannten Voraussetzungen.“
* **§ 37 Abs 7 Satz 1 NO:** „Die gutgläubige Mitteilung an den Bundesminister für Inneres“ … „gemäß §§ 36b und 36c gilt nicht als Verletzung der Verschwiegenheitspflicht“ … „und zieht für den Notar keinerlei nachteilige Rechtsfolgen nach sich.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS Justiz, abgefragt am 25. Dezember 2026: ‚NO § 37‘ 6 Treffer (alle gelesen). Nicht abgefragt: VwGH, VfGH.

* **OGH RS0071144** (`ECLI:AT:OGH0002:1995:RS0071144`): »die Verschwiegenheitspflicht greift vielmehr schon dann ein, wenn dem Notar (Notariatskanditaten) derartige Informationen auch in Ausübung seiner Tätigkeit zugänglich geworden sind.« (Sinn der Eingabe ‚in einer Verhandlung vor dem Notar‘)
* **OGH RS0129077** (`ECLI:AT:OGH0002:2013:RS0129077`): »Bei der Ablegung des Zeugnisses über die nuncupatio ist der Notariatssubstitut nicht an die Verschwiegenheitspflicht gebunden.« (Sonderfall, nicht gerechnet)
* **OGH RS0071135** (`ECLI:AT:OGH0002:1995:RS0071135`): »Die Offenbarung der wahren Kaufpreishöhe und damit die Verletzung der Verschwiegenheitspflicht« ist durch Standesrichtlinien nicht gedeckt (nicht gerechnet)

## Spannungen

Keine Spannung zwischen Wortlaut und den gelesenen Rechtssätzen festgestellt.

**Wortlautfragen:**

* **Wem gegenüber?** Abs 1 verpflichtet ‚den Betheiligten‘ gegenüber zur Verschwiegenheit; ob Dritte daraus eigene Rechte haben, sagt
  der Satz nicht. Gerechnet wird nur, ob die Pflicht besteht.

## Befunde

* **Die Datenschutzrechte fallen nur ‚soweit‘ weg (`datenschutz_nur_soweit_erforderlich`).** Nicht allgemein für alle Daten beim
  Notariat.
* **Die Auskunftspflicht entfällt wie die Meldepflicht (`auskunft_wie_meldepflicht`).** Bei Wissen aus Rechtsberatung oder Vertretung
  keine Auskunft, außer bei offenkundigem Missbrauch.

## Annahmen

* Ob eine Mitteilung nach diesem Gesetz zu machen ist, ob Daten ‚erforderlich‘ geschützt werden müssen, ob ein Verdacht zu klären ist
  ob eine Mitteilung gutgläubig war und ob sie eine nach §§ 36b und 36c ist, sind Eingaben.

## Nicht modelliert

* @nicht-modelliert 10001677/p37/abs2: Organisationspflicht gegenüber den Beschäftigten ohne eigenes Ergebnis.
* @nicht-modelliert 10001677/p37/abs3/satz1: Das Aussagerecht rechnet das Modul zur Verschwiegenheit der Berufsgesetze (`AustrianLawLean.RAO.Verschwiegenheit.aussagerecht`).
* @nicht-modelliert 10001677/p37/abs3/satz2: Das Umgehungsverbot rechnet dasselbe Modul (`AustrianLawLean.RAO.Verschwiegenheit.umgehung`); es wird hier nicht ein zweites Mal gerechnet.
* @nicht-modelliert 10001677/p37/abs5/satz3: Einordnung der Verarbeitung als öffentliches Interesse nach der DSGVO; die Folgen liegen im Datenschutzrecht.
* @nicht-modelliert 10001677/p37/abs6/satz3: Organisationspflicht über Systeme für die Auskunft.
* @nicht-modelliert 10001677/p37/abs7/satz4: Befassung der Notariatskammer (Verfahrensweg).
* @nicht-modelliert 10001677/p37/abs7/satz5: Vorbehalt anderer Rechtsschutzmöglichkeiten.
* @nicht-modelliert 10001677/p37/abs8: Organisationspflicht über interne Meldeverfahren mit Wertung der Angemessenheit.
* @nicht-modelliert 10001677/p37/abs9/satz1: Pflicht des Bundesministers, Informationen zugänglich zu machen.
* @nicht-modelliert 10001677/p37/abs9/satz2: Pflicht zur Rückmeldung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 37 NO, OGH RS0071144, RS0129077 | `datenschutz_nur_soweit_erforderlich`, `auskunft_wie_meldepflicht`, `mitteilung37_beispiele`

namespace AustrianLawLean.NO.Verschwiegenheit37

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.NO.Wirkungskreis (abFassung)
open AustrianLawLean.NO.Verdachtsmeldung (Verdachtslage36c Meldepflicht36c meldepflicht36c musterVerdacht36c)

/-- Beginn der gelesenen Fassung. -/
def ab : Datum := ⟨2025, 1, 1⟩

/-- § 37 Abs 1: Verschwiegenheit gegenüber den Beteiligten, soweit nicht nach der Notariatsordnung mitzuteilen ist; über
    anderes als die vor ihm stattgefundenen Verhandlungen sagt der Satz nichts.
    @key p37/abs1 -/
def verschwiegenheit37 (stichtag : Datum) (verhandlungVorDemNotar nachDiesemGesetzMitzuteilen : Bool) : Option Ausgang :=
  abFassung ab stichtag <|
    if !verhandlungVorDemNotar then .nichtGeregelt
    else if nachDiesemGesetzMitzuteilen then .nichtGeregelt else .besteht

/-- § 37 Abs 4: Kann sich die betroffene Person auf die Rechte nach Art 12 bis 22 und 34 DSGVO und § 1 DSG berufen? Ausgeschlossen,
    soweit die Verschwiegenheit es erfordert.
    @key p37/abs4 -/
def datenschutzrechte (stichtag : Datum) (verschwiegenheitErfordertEs : Wertung) : Option Ausgang :=
  abFassung ab stichtag <|
    match verschwiegenheitErfordertEs with
    | .ja => .ausgeschlossen
    | .nein => .nichtGeregelt
    | .offen => .offen

/-- Welche Informationen vor Beginn der Beziehung zu geben sind. -/
structure Informationen where
  /-- Die Angaben nach Art 13 und 14 DSGVO. -/
  dsgvo : Bool
  /-- Der Hinweis zu den Pflichten gegen Geldwäscherei, Terrorismusfinanzierung und Sanktionsumgehung. -/
  geldwaescheHinweis : Bool
  deriving DecidableEq, Repr

/-- § 37 Abs 5 Satz 1 und 2: vor Begründung einer Geschäftsbeziehung oder Durchführung einer Transaktion an eine neue Partei.
    @key p37/abs5/satz1, p37/abs5/satz2 -/
def informationen (stichtag : Datum) (neuePartei geschaeft36a : Bool) : Option Informationen :=
  abFassung ab stichtag <| ⟨neuePartei, neuePartei && geschaeft36a⟩

/-- § 37 Abs 6 Satz 1 und 2: Auskunft an die Geldwäschemeldestelle auf Anfrage, soweit zur Klärung eines Verdachts gegen die Partei
    erforderlich; sie entfällt unter den Voraussetzungen des § 36c Abs 1 dritter Satz und hängt nicht von einer früheren
    Verdachtsmeldung ab.
    @key p37/abs6/satz1, p37/abs6/satz2 -/
def auskunftspflicht (stichtag : Datum) (geschaeft36a angefragt : Bool) (zurKlaerungErforderlich : Wertung)
    (ausRechtsberatungOderVertretung : Bool) (offenkundigerMissbrauch : Wertung) : Option Wertung :=
  abFassung ab stichtag <|
    if !geschaeft36a || !angefragt then .nein
    else
      let entfaellt := meldepflicht36c stichtag
        { musterVerdacht36c with ausRechtsberatungOderVertretung := ausRechtsberatungOderVertretung,
                                 offenkundigerMissbrauch := offenkundigerMissbrauch }
      match entfaellt with
      | some .ausnahme => .nein
      | some .pflicht => zurKlaerungErforderlich
      | _ => .offen

/-- Wer mitteilt. -/
inductive Mitteilender where
  | notar
  | kandidatOderBeschaeftigte
  deriving DecidableEq, Repr

/-- § 37 Abs 7 Satz 1 und 2: Gilt eine Mitteilung nicht als Verletzung der Verschwiegenheit? Für den Notar: gutgläubig an die
    Geldwäschemeldestelle „gemäß §§ 36b und 36c“ (`gemaess36b36c`; etwa die Verdachtsmeldung, deren Pflicht
    `NO.Verdachtsmeldung.meldepflicht36c` rechnet). Für Kandidaten und Beschäftigte gilt „Entsprechendes“: gutgläubig ein Verdacht auf
    Geldwäscherei oder Terrorismusfinanzierung, intern oder an die Meldestelle. Sonst sagen die Sätze nichts.
    @key p37/abs7/satz1, p37/abs7/satz2 -/
def mitteilungErlaubt (stichtag : Datum) (w : Mitteilender)
    (gutglaeubig anMeldestelle intern verdachtGeldOderTerror gemaess36b36c : Bool) : Option Ausgang :=
  abFassung ab stichtag <|
    match w with
    | .notar => if gutglaeubig && anMeldestelle && gemaess36b36c then .besteht else .nichtGeregelt
    | .kandidatOderBeschaeftigte =>
      if gutglaeubig && verdachtGeldOderTerror && (anMeldestelle || intern) then .besteht else .nichtGeregelt

/-- § 37 Abs 7 Satz 3: Beschäftigte, die mitteilen, sind vor Nachteilen zu schützen.
    @key p37/abs7/satz3 -/
def schutz (stichtag : Datum) (w : Mitteilender) (hatVerdachtGemeldet : Bool) : Option Ausgang :=
  abFassung ab stichtag <|
    if w = .kandidatOderBeschaeftigte && hatVerdachtGemeldet then .besteht else .nichtGeregelt

/-- **Befund (Verschwiegenheit):** Besteht für Verhandlungen vor dem Notar, soweit nicht nach dem Gesetz mitzuteilen; ab 2025. -/
theorem verschwiegenheit37_beispiele :
    verschwiegenheit37 ⟨2026, 12, 25⟩ true false = some .besteht ∧
    verschwiegenheit37 ⟨2026, 12, 25⟩ true true = some .nichtGeregelt ∧
    verschwiegenheit37 ⟨2026, 12, 25⟩ false false = some .nichtGeregelt ∧
    verschwiegenheit37 ⟨2024, 12, 31⟩ true false = none ∧ verschwiegenheit37 ⟨2025, 1, 1⟩ true false = some .besteht := by
  decide

/-- **Befund (Datenschutz):** Nur soweit erforderlich. -/
theorem datenschutz_nur_soweit_erforderlich :
    datenschutzrechte ⟨2026, 12, 25⟩ .ja = some .ausgeschlossen ∧
    datenschutzrechte ⟨2026, 12, 25⟩ .nein = some .nichtGeregelt ∧
    datenschutzrechte ⟨2026, 12, 25⟩ .offen = some .offen ∧
    informationen ⟨2026, 12, 25⟩ true true = some ⟨true, true⟩ ∧
    informationen ⟨2026, 12, 25⟩ true false = some ⟨true, false⟩ ∧
    informationen ⟨2026, 12, 25⟩ false true = some ⟨false, false⟩ := by
  decide

/-- **Befund (Auskunft):** Entfällt mit der Ausnahme der Verdachtsmeldung; bei offenkundigem Missbrauch nicht. -/
theorem auskunft_wie_meldepflicht :
    auskunftspflicht ⟨2026, 12, 25⟩ true true .ja false .nein = some .ja ∧
    auskunftspflicht ⟨2026, 12, 25⟩ true true .ja true .nein = some .nein ∧
    auskunftspflicht ⟨2026, 12, 25⟩ true true .ja true .ja = some .ja ∧
    auskunftspflicht ⟨2026, 12, 25⟩ true true .ja true .offen = some .offen ∧
    auskunftspflicht ⟨2026, 12, 25⟩ true true .nein false .nein = some .nein ∧
    auskunftspflicht ⟨2026, 12, 25⟩ false true .ja false .nein = some .nein ∧
    auskunftspflicht ⟨2026, 12, 25⟩ true false .ja false .nein = some .nein := by
  decide

/-- **Befund (Mitteilungen):** Gutgläubig an die Meldestelle, der Notar nur nach §§ 36b und 36c, Beschäftigte auch intern; Schutz für
    Beschäftigte. -/
theorem mitteilung37_beispiele :
    mitteilungErlaubt ⟨2026, 12, 25⟩ .notar true true false false true = some .besteht ∧
    mitteilungErlaubt ⟨2026, 12, 25⟩ .notar false true false true true = some .nichtGeregelt ∧
    mitteilungErlaubt ⟨2026, 12, 25⟩ .notar true false true true true = some .nichtGeregelt ∧
    mitteilungErlaubt ⟨2026, 12, 25⟩ .notar true true false false false = some .nichtGeregelt ∧
    mitteilungErlaubt ⟨2026, 12, 25⟩ .kandidatOderBeschaeftigte true false true true false = some .besteht ∧
    mitteilungErlaubt ⟨2026, 12, 25⟩ .kandidatOderBeschaeftigte true true false true false = some .besteht ∧
    mitteilungErlaubt ⟨2026, 12, 25⟩ .kandidatOderBeschaeftigte false false true true false = some .nichtGeregelt ∧
    mitteilungErlaubt ⟨2026, 12, 25⟩ .kandidatOderBeschaeftigte true false false true false = some .nichtGeregelt ∧
    mitteilungErlaubt ⟨2026, 12, 25⟩ .kandidatOderBeschaeftigte true false true false false = some .nichtGeregelt ∧
    schutz ⟨2026, 12, 25⟩ .kandidatOderBeschaeftigte true = some .besteht ∧
    schutz ⟨2026, 12, 25⟩ .notar true = some .nichtGeregelt ∧
    schutz ⟨2026, 12, 25⟩ .kandidatOderBeschaeftigte false = some .nichtGeregelt := by
  decide

end AustrianLawLean.NO.Verschwiegenheit37
