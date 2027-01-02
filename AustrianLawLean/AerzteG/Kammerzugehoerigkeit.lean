import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.AerzteG.Erloeschen

/-!
# Ärztegesetz 1998: Ärztekammern in den Bundesländern, Mitgliedschaft, Kurien, Sektionen (§§ 66 bis 73)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Ärztegesetz 1998 (ÄrzteG 1998, Gesetzesnummer `10011138`):
§ 66 (`NOR40114444`), § 66a (`NOR40250636`), § 66b (`NOR40279714`), § 66c (`NOR40114466`), § 67 (`NOR40225256`), § 68 (`NOR40165465`), § 69 (`NOR12142707`),
§ 70 (`NOR40114446`), § 71 (`NOR40215273`), § 72 (`NOR40260700`), § 73 (`NOR40150145`).

Zitate:
* **§ 68 Abs 1 ÄrzteG** (Auszug): „Bezieher einer Alters- oder ständigen Invaliditätsversorgung aus dem Wohlfahrtsfonds sind ordentliche Kammerangehörige, wenn sie auf Grund regelmäßiger ärztlicher Tätigkeit fortlaufend Beiträge zum Wohlfahrtsfonds und die Kammerumlage entrichten.“
* **§ 68 Abs 4 ÄrzteG** (Auszug): „Eine Verlegung des Dienstortes gemäß Z 1 liegt nicht vor, wenn der Arzt auf Grund dienstrechtlicher Vorschriften, insbesondere auf Grund von Karenzierung und Dienstzuteilung, vorübergehend im Bereich einer anderen Ärztekammer oder im Ausland ärztlich tätig wird.“

## Rechtsprechung

RIS-Abfrage am 2. Jänner 2027 (`ris.py judikatur "ÄrzteG §N"`, Rechtssätze): Justiz: zu § 71 RS0005988 (1 Ob 627/88, Todesfallbeihilfe nach § 70 ÄrzteG 1984, alte Fassung); sonst kein Treffer. VwGH: § 68 50 Treffer, § 69 20, § 70 4, § 71 3, § 72 1; VfGH: § 68 6, § 69 0, § 70 2, § 72 1 (Rechtssätze zu § 68 gelesen).

* VwGH Ra 2023/11/0048 (2024-02-14): Anknüpfung an Berufssitz, Dienstort und Wohnsitz, nicht an den Ort der Tätigkeit (`Person.uebtImBereich`).
* VwGH Ra 2020/11/0189 (2021-10-12): Wer ausschließlich amtsärztlich tätig ist, auch kurativ als Polizeiarzt, ist nicht ordentlicher Angehöriger (`Person.nurAmtsaerztlich`); der Wortlaut des § 41 Abs 4 Satz 2 spricht für eine Anwendung des Gesetzes auf diese kurative Tätigkeit.
* VwGH Ra 2019/11/0009 (2021-04-27): Zugehörigkeit nach den jeweils im Zeitraum geltenden Vorschriften; das Modul rechnet die Fassung am 1. Jänner 2027.
* Die übrigen Treffer betreffen Beiträge und Umlagen (siehe `Kammerumlage`, `WohlfahrtsfondsBeitraege`).

## Spannungen

### Genau 3 000 Kammerangehörige

**Art:** Wortlaut. **Wortlaut:** § 72 Abs 1 verlangt Sektionen bei „mehr als 3 000“ Kammerangehörigen und erlaubt sie bei „weniger als 3 000“; § 75b Abs 2 macht bei „3000 und mehr“ die Sektionen zu Wahlkörpern. Bei genau 3 000 sagt § 72 nichts.
**Modell:** `sektionenPflicht` antwortet bei 3 000 offen; `wahlkoerperSindSektionen` nimmt den Wortlaut des § 75b.

### Wegzug nur eines Anknüpfungspunkts

**Art:** Wortlaut. **Wortlaut:** § 68 Abs 4 Z 1 lässt die Zugehörigkeit erlöschen, wenn Berufssitz, Dienstort „oder“ beim Wohnsitzarzt der Wohnsitz verlegt wird; nach Abs 1 Z 2 bleibt Mitglied, wer den Beruf im Bereich weiter ausübt.
**Modell:** Bleibt ein anderer Anknüpfungspunkt, antwortet `zugehoerigkeitErlischt` offen.

### Vertragsarzt ohne eigenen Berufssitz

**Art:** Wortlaut. **Wortlaut:** § 71 Abs 2 Z 1 lit. a und b weist ausschließlich Angestellte und Angestellte ohne Berufssitz den Angestellten zu, Abs 3 Z 2 und 3 Vertragsärzte „unabhängig davon, ob sie ihren Beruf auch im Rahmen eines Dienstverhältnisses ausüben“ den Niedergelassenen.
**Modell:** Trifft beides zu, antwortet `kurie` offen, bis der Vorstand entscheidet (Abs 6).

## Annahmen

* Zahnärzte, die am 31. Dezember 2005 auch als Ärzte eingetragen waren, bleiben ordentliche Angehörige (§ 220 Abs 1); sie sind wie andere Eingetragene einzugeben. Wer damals außerordentlicher Angehöriger war, bleibt es meist (§ 220 Abs 3 und 4).
* Die Meldefrist nach § 68 Abs 3 sind 28 Tage ab dem Erhalt; ob ein Ende am Wochenende auf den Werktag rückt, ist offen.
* Die zwölfte Stunde endet um 12 Uhr (720 Minuten). Fällt der siebente Tag vor der Wahlanordnung auf einen freien Tag, ist nach dem vorangehenden Werktag offen.
* Die Kurienzuordnung eines Zahnarztes ist nicht Gegenstand (ZÄKG).
* § 66b Abs 4 in der Fassung BGBl. I Nr. 65/2026 gilt ab dem Tag nach deren Kundmachung; das Modul rechnet die Fassung am 1. Jänner 2027.

## Nicht modelliert

Aufgabenkataloge und Organisation.

* `@nicht-modelliert 10011138/p66/t1/satz1: Wirkungskreis, Aufgabenbeschreibung`
* `@nicht-modelliert 10011138/p66/z1-2: Aufgaben, Interessenvertretung und Standesaufsicht`
* `@nicht-modelliert 10011138/p66a/abs1/satz1: Aufgabenkatalog des eigenen Wirkungsbereichs, „insbesondere“`
* `@nicht-modelliert 10011138/p66a/abs1/z1-19: einzelne Kammeraufgaben ohne Rechtsfolge für den Arzt im Einzelfall`
* `@nicht-modelliert 10011138/p66a/abs2/satz1: Aufzählung der Verordnungen, „insbesondere“`
* `@nicht-modelliert 10011138/p66a/abs2/z1-9: Gegenstände der Kammerverordnungen`
* `@nicht-modelliert 10011138/p66b/abs1/satz1: Datenverarbeitung nach DSGVO und DSG`
* `@nicht-modelliert 10011138/p66b/abs1/z1-2: Datenarten`
* `@nicht-modelliert 10011138/p66b/abs1/s1: Ermächtigungsnorm, Rechtmäßigkeit nach DSGVO`
* `@nicht-modelliert 10011138/p66b/abs2/satz1: Übermittlungsbefugnisse der Kammer`
* `@nicht-modelliert 10011138/p66b/abs2/z1-2: Empfänger und Zweck der Übermittlung`
* `@nicht-modelliert 10011138/p66b/abs4/satz1: Befugnis zur Information per E-Mail ohne Voraussetzung`
* `@nicht-modelliert 10011138/p66c/t1: Begutachtungsrecht, Übermittlungspflicht der Gesetzgebung`
* `@nicht-modelliert 10011138/p67/t1/satz1: Amtshilfe der Behörden`
* `@nicht-modelliert 10011138/p67/t1/satz2: Amtshilfe der Kammern`
* `@nicht-modelliert 10011138/p70/abs4: Anspruch auf Leistungen nach Maßgabe der Satzung; Wohlfahrtsfonds in eigenen Modulen`
* `@nicht-modelliert 10011138/p72/abs1/s1/satz3: Erfassung in Fachgruppen, reine Gliederung`
* `@nicht-modelliert 10011138/p72/abs3/satz1: örtliche und fachliche Gliederung, Kann-Bestimmung`
* `@nicht-modelliert 10011138/p72/abs3/satz2: Bedachtnahme auf Bezirksgrenzen`
* `@nicht-modelliert 10011138/p72/abs4: Satzungsermächtigung`
* `@nicht-modelliert 10011138/p73/abs1/satz1: Aufzählung der Organe`
* `@nicht-modelliert 10011138/p73/abs1/z1-8: Organe, Zuständigkeiten in den jeweiligen Paragrafen`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 66 bis 73 ÄrzteG (Kammerzugehörigkeit, Pflichten und Rechte, Kurien, Sektionen) | `aerzteg_pensionist_bleibt_nur_mit_laufenden_beitraegen`, `aerzteg_karenz_kein_wegzug`, `aerzteg_kurie_ausschliesslich_angestellt`, `aerzteg_sektionen_bei_3000_offen`

set_option autoImplicit false

namespace AustrianLawLean.AerzteG.Kammerzugehoerigkeit

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristfunktion Ende argKalender rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Mitgliedschaft (§ 68) -/

/-- Merkmale einer Person für die Kammerzugehörigkeit. -/
structure Person where
  /-- Ist Ärztin oder Arzt. -/
  istArzt : Bool
  /-- In die Ärzteliste gemäß § 4 eingetragen. -/
  eingetragen4 : Bool
  /-- Gemäß § 34 eingetragen. -/
  eingetragen34 : Bool
  /-- Nach § 35 Abs 3 in Verbindung mit Abs 8 in der Fassung BGBl. I Nr. 46/2014 eingetragen (§ 235 Abs 10). -/
  eingetragen35Alt : Bool
  /-- Berufssitz, Dienstort oder (Wohnsitzarzt) Wohnsitz liegt im Bereich dieser Ärztekammer; auf den Ort der faktischen Tätigkeit kommt es nicht an (VwGH Ra 2023/11/0048). -/
  uebtImBereich : Bool
  /-- Bezieht eine Alters- oder ständige Invaliditätsversorgung aus dem Wohlfahrtsfonds. -/
  versorgungsbezug : Bool
  /-- Entrichtet auf Grund regelmäßiger ärztlicher Tätigkeit fortlaufend Fondsbeiträge und Kammerumlage. -/
  beitraegeAusTaetigkeit : Bool
  /-- Ist Amtsarzt. -/
  amtsarzt : Bool
  /-- Übt ausschließlich amtsärztlich aus (auch kurativ als Polizeiarzt für die Behörde, VwGH Ra 2020/11/0189). -/
  nurAmtsaerztlich : Bool
  /-- Hat den Hauptwohnsitz im Bereich dieser Ärztekammer. -/
  hauptwohnsitzImBereich : Bool
  deriving DecidableEq, Repr

/-- Eine gewöhnliche niedergelassene Ärztin ohne Versorgungsbezug. -/
def muster : Person :=
  { istArzt := true, eingetragen4 := true, eingetragen34 := false, eingetragen35Alt := false, uebtImBereich := true,
    versorgungsbezug := false, beitraegeAusTaetigkeit := false, amtsarzt := false, nurAmtsaerztlich := false, hauptwohnsitzImBereich := true }

/-- @key 10011138/p68/abs1/satz1, 10011138/p68/abs1/z1, 10011138/p68/abs1/z2, 10011138/p68/abs1/z3, 10011138/p68/abs1/s1, 10011138/p68/abs2
    § 68 Abs 1 und 2 (samt § 235 Abs 10): ordentlicher Kammerangehöriger. Wer ausschließlich amtsärztlich tätig ist, ist es nicht (§ 41 Abs 4; VwGH Ra 2020/11/0189). Der Versorgungsbezug schließt nur nach Abs 1 aus; bei § 34 nennt das Gesetz ihn nicht. -/
def ordentlich (p : Person) : Bool :=
  p.uebtImBereich && p.istArzt && !p.nurAmtsaerztlich &&
    (p.eingetragen34 || p.eingetragen35Alt ||
      (p.eingetragen4 && (!p.versorgungsbezug || p.beitraegeAusTaetigkeit)))

/-- @key 10011138/p68/abs5
    § 68 Abs 5: Wer die Erfordernisse der Abs 1 und 2 nicht erfüllt, sowie Amtsärzte können sich bei der Kammer des Hauptwohnsitzes freiwillig als außerordentliche Angehörige eintragen lassen. -/
def ausserordentlichEintragbar (p : Person) : Bool :=
  p.istArzt && (!ordentlich p || p.amtsarzt) && p.hauptwohnsitzImBereich

/-- @key 10011138/p68/abs3
    § 68 Abs 3: Meldung bei der Ärztekammer binnen vier Wochen nach Erhalt der Bestätigung über die Eintragung. Vor dem Erhalt offen, weil das Gesetz dazu schweigt. -/
def meldungRechtzeitig (erhalt meldung : Datum) : Wertung :=
  if Datum.lt meldung erhalt then .offen
  else rechtzeitigMitOderOhneVerschiebung (erhalt.plusTage 28) meldung

/-- Was verlegt wurde (§ 68 Abs 4 Z 1). -/
inductive Verlegung where
  /-- Berufssitz oder alle Berufssitze. -/
  | berufssitz
  /-- Dienstort oder alle Dienstorte; `voruebergehendDienstrechtlich`: Karenzierung, Dienstzuteilung und dergleichen. -/
  | dienstort (voruebergehendDienstrechtlich : Bool)
  /-- Wohnsitz; nur für Wohnsitzärzte (§ 47) ein Grund. -/
  | wohnsitz (wohnsitzarzt : Bool)
  deriving DecidableEq, Repr

/-- @key 10011138/p68/abs4/satz1, 10011138/p68/abs4/z1, 10011138/p68/abs4/s1
    § 68 Abs 4 Z 1: Erlöschen bei Verlegung in den Bereich einer anderen Kammer; keine Verlegung bei vorübergehender dienstrechtlicher Tätigkeit anderswo. -/
def zugehoerigkeitErlischt (v : Verlegung) (inAndereKammer andererAnknuepfungspunktBleibt : Bool) : Wertung :=
  if !inAndereKammer then .nein
  else match v with
    | .dienstort true => .nein
    | .wohnsitz false => .nein
    | _ => if andererAnknuepfungspunktBleibt then .offen else .ja

/-- @key 10011138/p68/abs4/z2
    § 68 Abs 4 Z 2: Erlöschen mit der Streichung aus der Ärzteliste nach § 59. Nach `Erloeschen.verfahren` wird bei einer befristeten Untersagung bis drei Monate nicht gestrichen. -/
def erlischtDurchStreichung (gestrichen : Bool) (g : Erloeschen.Grund) : Bool :=
  gestrichen && Erloeschen.verfahren g != .keineStreichung

/-! ## Pflichten und Rechte (§§ 69 und 70) -/

/-- @key 10011138/p69/abs1
    § 69 Abs 1: Beschlüsse im gesetzlichen Wirkungskreis sind von allen Kammerangehörigen zu befolgen. -/
def beschlussZuBefolgen (kammerangehoerig imWirkungskreis : Bool) : Bool := kammerangehoerig && imWirkungskreis

/-- @key 10011138/p69/abs2
    § 69 Abs 2: Ein ordentlich angehöriger Amtsarzt folgt Anordnungen und Weisungen der Kammer nur, soweit sie seinen amtsärztlichen Pflichten und Weisungen nicht widersprechen. Für außerordentliche Amtsärzte schweigt Abs 2 (offen). -/
def kammerweisungZuBefolgen (kammerangehoerig amtsarzt istOrdentlich widersprichtAmtspflicht imWirkungskreis : Bool) : Wertung :=
  if !beschlussZuBefolgen kammerangehoerig imWirkungskreis then .nein
  else if amtsarzt && widersprichtAmtspflicht then (if istOrdentlich then .nein else .offen)
  else .ja

/-- Was ein Kammerangehöriger verlangen kann (§ 70 Abs 3, 5, 6). -/
inductive Recht where
  /-- Vertretung der Interessen. -/
  | interessenwahrung
  /-- Ärzteausweis. -/
  | aerzteausweis
  /-- Einsicht in die Regelwerke der Österreichischen Ärztekammer oder Kopien gegen Kostenersatz. -/
  | einsichtOeaek
  deriving DecidableEq, Repr

/-- @key 10011138/p70/abs3, 10011138/p70/abs5, 10011138/p70/abs6
    § 70: Interessenwahrung und Ärzteausweis stehen jedem Kammerangehörigen zu, die Einsicht nur den ordentlichen. -/
def rechtZusteht (r : Recht) (kammerangehoerig istOrdentlich : Bool) : Bool :=
  kammerangehoerig && (match r with
    | .einsichtOeaek => istOrdentlich
    | _ => true)

/-- @key 10011138/p70/abs1, 10011138/p70/abs2
    § 70 Abs 1 und 2: Wählen und gewählt werden dürfen nur ordentliche Angehörige, nach Maßgabe des Gesetzes (§ 77). -/
def wahlrechtOhneWeiteres (p : Person) : Wertung := if ordentlich p then .offen else .nein

/-! ## Datenschutz (§ 66b Abs 3 und 4) -/

/-- @key 10011138/p66b/abs3
    § 66b Abs 3: Wer Daten nach Abs 2 empfängt, darf sie nicht weitergeben. -/
def weitergabeUntersagt (empfaengerNachAbs2 : Bool) : Wertung := if empfaengerNachAbs2 then .ja else .offen

/-- @key 10011138/p66b/abs4/satz2
    § 66b Abs 4: Massensendungen an Kammerangehörige zur Erfüllung gesetzlicher Aufgaben brauchen keine Einwilligung nach § 174 Abs 1 TKG 2021; sonst bleibt es beim allgemeinen Recht (offen). -/
def ohneEinwilligungZulaessig (anKammerangehoerige dientGesetzlichenAufgaben : Bool) : Wertung :=
  if anKammerangehoerige && dientGesetzlichenAufgaben then .ja else .offen

/-! ## Kurien (§ 71) -/

/-- Die zwei Kurien. -/
inductive Kurie where
  /-- Kurie der angestellten Ärzte. -/
  | angestellte
  /-- Kurie der niedergelassenen Ärzte. -/
  | niedergelassene
  deriving DecidableEq, Repr

/-- Das Ergebnis der Zuordnung. -/
inductive Zuordnung where
  /-- Eine Kurie. -/
  | kurie (k : Kurie)
  /-- Nicht entschieden; im Zweifel entscheidet der Vorstand (§ 71 Abs 6). -/
  | offen
  deriving DecidableEq, Repr

/-- Die Berufsausübung und die hinterlegten Erklärungen. -/
structure Taetigkeit where
  /-- Im Rahmen eines Dienstverhältnisses. -/
  angestellt : Bool
  /-- Freiberuflich (auch als Gruppenpraxisgesellschafter oder Wohnsitzarzt). -/
  freiberuflich : Bool
  /-- Freiberuflich mit Berufssitz. -/
  mitBerufssitz : Bool
  /-- Leitungsfunktion in einer Krankenanstalt. -/
  leitungsfunktion : Bool
  /-- Vertragsarzt der Österreichischen Gesundheitskasse. -/
  vertragOegk : Bool
  /-- Zahl der übrigen gesetzlichen Krankenversicherungsträger mit Vertrag. -/
  andereKvVertraege : Nat
  /-- Vertragsarzt einer Krankenfürsorgeeinrichtung. -/
  vertragKfa : Bool
  /-- Rechtzeitige Erklärung nach Abs 4 Satz 1 (zu den Niedergelassenen). -/
  erklaerungSatz1 : Bool
  /-- Rechtzeitige Erklärung nach Abs 4 Satz 2 (zu den Angestellten). -/
  erklaerungSatz2 : Bool
  /-- Rechtzeitige Erklärung nach Abs 4 Satz 3 (zu den Niedergelassenen). -/
  erklaerungSatz3 : Bool
  /-- Im Zweifel bereits ergangene Entscheidung des Vorstands. -/
  vorstandsentscheidung : Option Kurie
  deriving DecidableEq, Repr

/-- Ein ausschließlich Angestellter ohne Erklärungen. -/
def nurAngestellt : Taetigkeit :=
  { angestellt := true, freiberuflich := false, mitBerufssitz := false, leitungsfunktion := false, vertragOegk := false,
    andereKvVertraege := 0, vertragKfa := false, erklaerungSatz1 := false, erklaerungSatz2 := false, erklaerungSatz3 := false,
    vorstandsentscheidung := none }

/-- § 71 Abs 4 in der Fassung BGBl. I Nr. 25/2017 gilt ab 1. Juli 2018 (§ 238 Abs 5). -/
def kurienStichtag : Datum := ⟨2018, 7, 1⟩

/-- Die Zuordnung aus dem Wortlaut der Abs 2 bis 4, ohne Zweifelsentscheidung. -/
def kurieNachWortlaut (t : Taetigkeit) : Zuordnung :=
  if !t.angestellt && !t.freiberuflich then .offen
  else if t.angestellt && !(t.freiberuflich && t.mitBerufssitz) && !t.leitungsfunktion &&
      (t.vertragOegk || (t.andereKvVertraege ≥ 2 && !t.erklaerungSatz2)) then .offen
  else if !t.freiberuflich then .kurie .angestellte
  else if t.leitungsfunktion && t.angestellt then
    if t.erklaerungSatz1 && (t.vertragOegk || t.andereKvVertraege ≥ 1 || t.vertragKfa) then .kurie .niedergelassene
    else .kurie .angestellte
  else if !t.angestellt then .kurie .niedergelassene
  else if !t.mitBerufssitz then .kurie .angestellte
  else if t.vertragOegk then .kurie .niedergelassene
  else if t.andereKvVertraege ≥ 2 then
    if t.erklaerungSatz2 then .kurie .angestellte else .kurie .niedergelassene
  else if t.erklaerungSatz3 then .kurie .niedergelassene else .kurie .angestellte

/-- @key 10011138/p71/abs1/satz1, 10011138/p71/abs1/z1, 10011138/p71/abs1/z2, 10011138/p71/abs2/satz1, 10011138/p71/abs2/z1/satz1, 10011138/p71/abs2/z1/lita, 10011138/p71/abs2/z1/litb, 10011138/p71/abs2/z1/litc, 10011138/p71/abs2/z2, 10011138/p71/abs2/z3, 10011138/p71/abs3/satz1, 10011138/p71/abs3/z1, 10011138/p71/abs3/z2, 10011138/p71/abs3/z3, 10011138/p71/abs3/z4, 10011138/p71/abs3/z5, 10011138/p71/abs4/satz1, 10011138/p71/abs4/satz2, 10011138/p71/abs4/satz3, 10011138/p71/abs6/satz1, 10011138/p71/abs6/satz2
    § 71: Kurienzuordnung nach jeder Fallgruppe. Jeder Angehörige hat genau eine Kurie (Abs 6); im Zweifel entscheidet der Vorstand. Vor dem 1. Juli 2018 offen. -/
def kurie (stichtag : Datum) (t : Taetigkeit) : Zuordnung :=
  if Datum.lt stichtag kurienStichtag then .offen
  else match kurieNachWortlaut t, t.vorstandsentscheidung with
    | .offen, some k => .kurie k
    | z, _ => z

/-- Der siebente Tag vor dem Tag der Wahlanordnung. -/
def siebenterTagVor (wahlanordnung : Datum) : Datum := Datum.ofTag (wahlanordnung.toTag - 7)

/-- @key 10011138/p71/abs4/satz1
    § 71 Abs 4: Erklärung bei der Eintragung in die Ärzteliste oder bis zum Ablauf der zwölften Stunde des siebenten Tages vor dem Tag der Wahlanordnung; `minute` ist die Uhrzeit in Minuten seit Mitternacht. -/
def erklaerungRechtzeitig (beiEintragung : Bool) (wahlanordnung hinterlegt : Datum) (minute : Nat) : Wertung :=
  if beiEintragung then .ja
  else
    let letzter := siebenterTagVor wahlanordnung
    match (Fristfunktion.rueckwaertsBehoerde.ende argKalender letzter.toTag) with
    | .am f =>
      if hinterlegt.toTag < f then .ja
      else if hinterlegt.toTag = f then Wertung.ofBool (minute ≤ 720)
      else .nein
    | .offen f s =>
      if hinterlegt.toTag < f || (hinterlegt.toTag = f && minute ≤ 720) then .ja
      else if hinterlegt.toTag < s || (hinterlegt.toTag = s && minute ≤ 720) then .offen
      else .nein

/-- @key 10011138/p71/abs5
    § 71 Abs 5: Bewirkt oder könnte eine Meldung nach § 29 eine Änderung der Kurie bewirken, gibt die Kammer die Zuordnung binnen vier Wochen schriftlich bekannt und weist auf die Erklärung hin. Ohne solche Wirkung besteht die Pflicht nicht. -/
def bekanntgabeRechtzeitig (aendertOderKoennte : Bool) (einlangen bekanntgabe : Datum) (hinweisAufErklaerung schriftlich : Bool) : Wertung :=
  if !aendertOderKoennte then .offen
  else if !(hinweisAufErklaerung && schriftlich) then .nein
  else if Datum.lt bekanntgabe einlangen then .offen
  else rechtzeitigMitOderOhneVerschiebung (einlangen.plusTage 28) bekanntgabe

/-! ## Sektionen (§ 72) -/

/-- @key 10011138/p72/abs1/satz1, 10011138/p72/abs1/z1, 10011138/p72/abs1/z2, 10011138/p72/abs1/s1/satz1, 10011138/p72/abs1/s1/satz2
    § 72 Abs 1: Sektionen müssen bei mehr als 3 000 gebildet werden und können bei weniger als 3 000 gebildet werden; bei genau 3 000 offen. Ausgabe: ob die Bildung Pflicht ist. -/
def sektionenPflicht (kammerangehoerige : Nat) : Wertung :=
  if kammerangehoerige > 3000 then .ja else if kammerangehoerige < 3000 then .nein else .offen

/-- Die Sektionen nach § 72 Abs 1. -/
inductive Sektion where
  /-- Selbständig berechtigte Angestellte. -/
  | selbstaendige
  /-- Turnusärzte. -/
  | turnus
  /-- Allgemeinmedizin, Allgemeinmedizin und Familienmedizin, approbierte Ärzte. -/
  | allgemein
  /-- Fachärzte anderer Sonderfächer. -/
  | fachaerzte
  deriving DecidableEq, Repr

/-- Die Berufsberechtigungen, nach denen sich die Sektion richtet (Stand der Ärzteliste zum Stichtag). -/
structure Eintragungen where
  /-- Zur selbständigen Berufsausübung berechtigt. -/
  selbstaendig : Bool
  /-- Als Turnusarzt eingetragen. -/
  turnus : Bool
  /-- Als Arzt für Allgemeinmedizin oder für Allgemeinmedizin und Familienmedizin eingetragen. -/
  allgemeinmedizin : Bool
  /-- Approbiert. -/
  approbiert : Bool
  /-- Als Facharzt eines anderen Sonderfachs eingetragen. -/
  facharzt : Bool
  /-- Die Sektion der letzten Eintragung. -/
  letzteEintragung : Sektion
  /-- Rechtzeitig schriftlich mitgeteilte eigene Wahl. -/
  eigeneWahl : Option Sektion
  deriving DecidableEq, Repr

/-- @key 10011138/p72/abs2/satz1, 10011138/p72/abs2/satz2, 10011138/p72/abs2/satz3, 10011138/p72/abs2/satz4, 10011138/p72/abs2/satz5
    § 72 Abs 2: genau eine Sektion. Bei doppelter Berechtigung die der letzten Eintragung, außer die Person bestimmt sie selbst. Approbierte, die auch Facharzt sind, nennt Satz 3 nicht; ob sie wählen dürfen, ist offen (`none`, im Zweifel entscheidet der Vorstand). Nur die eigene Wahl unter den offenstehenden Sektionen zählt. -/
def sektion (k : Kurie) (e : Eintragungen) : Option Sektion :=
  let (a, b, beide) : Sektion × Sektion × Bool :=
    match k with
    | .angestellte => (.selbstaendige, .turnus, e.selbstaendig && e.turnus)
    | .niedergelassene => (.allgemein, .fachaerzte, (e.allgemeinmedizin || e.approbiert) && e.facharzt)
  if beide then
    if k = .niedergelassene && !e.allgemeinmedizin then none
    else match e.eigeneWahl with
    | some w => if w = a || w = b then some w else none
    | none =>
      if e.letzteEintragung = a || e.letzteEintragung = b then some e.letzteEintragung else none
  else
    match k with
    | .angestellte => if e.turnus then some .turnus else if e.selbstaendig then some .selbstaendige else none
    | .niedergelassene => if e.allgemeinmedizin || e.approbiert then some .allgemein else if e.facharzt then some .fachaerzte else none

/-! ## Präsident und Vizepräsidenten (§ 73 Abs 2) -/

/-- @key 10011138/p73/abs2/satz1, 10011138/p73/abs2/satz2
    § 73 Abs 2: Die Kurienobmänner sind jedenfalls Vizepräsidenten. Ein zusätzlicher Vizepräsident ist nur, wenn die Satzung ihn vorsieht, und nur aus der anderen Kurie als der des Präsidenten wählbar. -/
def zusaetzlicherVizeWaehlbar (satzungSiehtVor : Bool) (kandidat praesident : Kurie) : Bool :=
  satzungSiehtVor && kandidat != praesident

/-- Vizepräsident ist, wer Kurienobmann ist; der zusätzliche ist gewählt. -/
def vizepraesident (kurienobmann zusaetzlichGewaehlt satzungSiehtVor : Bool) : Bool :=
  kurienobmann || (zusaetzlichGewaehlt && satzungSiehtVor)

/-! ## Sätze und Beispiele -/

/-- Wer eine Versorgung aus dem Fonds bezieht, bleibt nur mit laufender Tätigkeit und Beiträgen ordentlich. -/
theorem aerzteg_pensionist_bleibt_nur_mit_laufenden_beitraegen :
    ordentlich { muster with versorgungsbezug := true } = false ∧
    ordentlich { muster with versorgungsbezug := true, beitraegeAusTaetigkeit := true } = true ∧
    ordentlich muster = true := by decide

/-- Karenzierung oder Dienstzuteilung anderswo ist kein Wegzug; ein dauernder Wechsel des Dienstorts schon. -/
theorem aerzteg_karenz_kein_wegzug :
    zugehoerigkeitErlischt (.dienstort true) true false = .nein ∧
    zugehoerigkeitErlischt (.dienstort false) true false = .ja ∧
    zugehoerigkeitErlischt (.dienstort false) true true = .offen ∧
    zugehoerigkeitErlischt (.dienstort false) false false = .nein ∧
    zugehoerigkeitErlischt .berufssitz true false = .ja ∧
    zugehoerigkeitErlischt (.wohnsitz true) true false = .ja ∧
    zugehoerigkeitErlischt (.wohnsitz false) true false = .nein := by decide

/-- Wer nur angestellt ist, gehört zur Kurie der angestellten Ärzte. -/
theorem aerzteg_kurie_ausschliesslich_angestellt :
    kurie ⟨2027, 1, 1⟩ nurAngestellt = .kurie .angestellte ∧ kurie ⟨2018, 6, 30⟩ nurAngestellt = .offen ∧
    kurie ⟨2018, 7, 1⟩ nurAngestellt = .kurie .angestellte := by decide

/-- Genau 3 000 Angehörige: § 72 entscheidet nicht. -/
theorem aerzteg_sektionen_bei_3000_offen :
    sektionenPflicht 3000 = .offen ∧ sektionenPflicht 3001 = .ja ∧ sektionenPflicht 2999 = .nein := by decide

example : ordentlich { muster with eingetragen4 := false, eingetragen34 := true, versorgungsbezug := true } = true ∧
    ordentlich { muster with eingetragen4 := false, eingetragen35Alt := true } = true ∧
    ordentlich { muster with eingetragen4 := false } = false ∧ ordentlich { muster with uebtImBereich := false } = false ∧
    ordentlich { muster with istArzt := false } = false := by decide
example : ausserordentlichEintragbar muster = false ∧ ausserordentlichEintragbar { muster with amtsarzt := true } = true ∧
    ausserordentlichEintragbar { muster with uebtImBereich := false } = true ∧
    ausserordentlichEintragbar { muster with uebtImBereich := false, hauptwohnsitzImBereich := false } = false ∧
    ausserordentlichEintragbar { muster with uebtImBereich := false, istArzt := false } = false := by decide
-- Bestätigung Montag, 4. Jänner 2027: 28 Tage später ist Montag, 1. Februar 2027.
example : meldungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = .ja ∧ meldungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 2, 2⟩ = .nein ∧
    meldungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 3⟩ = .offen ∧ meldungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ = .ja := by decide +kernel
-- Bestätigung 9. Jänner 2027: 28 Tage später ist Samstag, 6. Februar, bis Montag offen.
example : meldungRechtzeitig ⟨2027, 1, 9⟩ ⟨2027, 2, 6⟩ = .ja ∧ meldungRechtzeitig ⟨2027, 1, 9⟩ ⟨2027, 2, 8⟩ = .offen ∧
    meldungRechtzeitig ⟨2027, 1, 9⟩ ⟨2027, 2, 9⟩ = .nein := by decide +kernel
example : erlischtDurchStreichung true .verzicht = true ∧ erlischtDurchStreichung false .verzicht = false ∧
    erlischtDurchStreichung true (.befristeteUntersagung ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩) = false := by decide
example : beschlussZuBefolgen true true = true ∧ beschlussZuBefolgen true false = false ∧ beschlussZuBefolgen false true = false := by decide
example : kammerweisungZuBefolgen true true true true true = .nein ∧ kammerweisungZuBefolgen true true false true true = .offen ∧
    kammerweisungZuBefolgen true true true false true = .ja ∧ kammerweisungZuBefolgen true false true true true = .ja ∧
    kammerweisungZuBefolgen true false true false false = .nein := by decide
example : rechtZusteht .einsichtOeaek true false = false ∧ rechtZusteht .einsichtOeaek true true = true ∧
    rechtZusteht .aerzteausweis true false = true ∧ rechtZusteht .interessenwahrung false false = false := by decide
example : wahlrechtOhneWeiteres muster = .offen ∧ wahlrechtOhneWeiteres { muster with uebtImBereich := false } = .nein := by decide
example : weitergabeUntersagt true = .ja ∧ weitergabeUntersagt false = .offen ∧ ohneEinwilligungZulaessig true true = .ja ∧
    ohneEinwilligungZulaessig true false = .offen ∧ ohneEinwilligungZulaessig false true = .offen := by decide
-- Die Fallgruppen des § 71: Leitung, Vertragsärzte, sonst Freiberufliche mit Dienstverhältnis.
def gemischt : Taetigkeit := { nurAngestellt with freiberuflich := true, mitBerufssitz := true }
example : kurie ⟨2027, 1, 1⟩ gemischt = .kurie .angestellte ∧
    kurie ⟨2027, 1, 1⟩ { gemischt with erklaerungSatz3 := true } = .kurie .niedergelassene ∧
    kurie ⟨2027, 1, 1⟩ { gemischt with vertragOegk := true } = .kurie .niedergelassene ∧
    kurie ⟨2027, 1, 1⟩ { gemischt with andereKvVertraege := 2 } = .kurie .niedergelassene ∧
    kurie ⟨2027, 1, 1⟩ { gemischt with andereKvVertraege := 2, erklaerungSatz2 := true } = .kurie .angestellte ∧
    kurie ⟨2027, 1, 1⟩ { gemischt with andereKvVertraege := 1, erklaerungSatz2 := true } = .kurie .angestellte ∧
    kurie ⟨2027, 1, 1⟩ { gemischt with mitBerufssitz := false, erklaerungSatz3 := true } = .kurie .angestellte := by decide
example : kurie ⟨2027, 1, 1⟩ { gemischt with leitungsfunktion := true, vertragOegk := true } = .kurie .angestellte ∧
    kurie ⟨2027, 1, 1⟩ { gemischt with leitungsfunktion := true, vertragOegk := true, erklaerungSatz1 := true } = .kurie .niedergelassene ∧
    kurie ⟨2027, 1, 1⟩ { gemischt with leitungsfunktion := true, vertragKfa := true, erklaerungSatz1 := true } = .kurie .niedergelassene ∧
    kurie ⟨2027, 1, 1⟩ { gemischt with leitungsfunktion := true, andereKvVertraege := 1, erklaerungSatz1 := true } = .kurie .niedergelassene ∧
    kurie ⟨2027, 1, 1⟩ { gemischt with leitungsfunktion := true, erklaerungSatz1 := true } = .kurie .angestellte := by decide
example : kurie ⟨2027, 1, 1⟩ { nurAngestellt with angestellt := false, freiberuflich := true } = .kurie .niedergelassene ∧
    kurie ⟨2027, 1, 1⟩ { nurAngestellt with angestellt := false } = .offen ∧
    kurie ⟨2027, 1, 1⟩ { nurAngestellt with angestellt := false, vorstandsentscheidung := some .angestellte } = .kurie .angestellte ∧
    kurie ⟨2027, 1, 1⟩ { nurAngestellt with vertragOegk := true } = .offen ∧
    kurie ⟨2027, 1, 1⟩ { nurAngestellt with vorstandsentscheidung := some .niedergelassene } = .kurie .angestellte := by decide
-- Kassenvertrag trifft auf Dienstverhältnis ohne Berufssitz: Abs 2 und Abs 3 widersprechen einander.
def ohneSitz : Taetigkeit := { gemischt with mitBerufssitz := false }
example : kurie ⟨2027, 1, 1⟩ { ohneSitz with vertragOegk := true } = .offen ∧
    kurie ⟨2027, 1, 1⟩ { ohneSitz with andereKvVertraege := 2 } = .offen ∧
    kurie ⟨2027, 1, 1⟩ { ohneSitz with andereKvVertraege := 1 } = .kurie .angestellte ∧
    kurie ⟨2027, 1, 1⟩ { ohneSitz with andereKvVertraege := 2, erklaerungSatz2 := true } = .kurie .angestellte ∧
    kurie ⟨2027, 1, 1⟩ { ohneSitz with vertragOegk := true, leitungsfunktion := true } = .kurie .angestellte ∧
    kurie ⟨2027, 1, 1⟩ { nurAngestellt with andereKvVertraege := 2 } = .offen ∧
    kurie ⟨2027, 1, 1⟩ { nurAngestellt with vertragOegk := true, leitungsfunktion := true } = .kurie .angestellte ∧
    kurie ⟨2027, 1, 1⟩ { ohneSitz with angestellt := false, vertragOegk := true } = .kurie .niedergelassene ∧
    kurie ⟨2027, 1, 1⟩ { ohneSitz with vertragOegk := true, vorstandsentscheidung := some .niedergelassene } = .kurie .niedergelassene := by decide
-- Wahlanordnung Montag, 15. März 2027: der siebente Tag davor ist Montag, 8. März.
example : erklaerungRechtzeitig false ⟨2027, 3, 15⟩ ⟨2027, 3, 8⟩ 720 = .ja ∧
    erklaerungRechtzeitig false ⟨2027, 3, 15⟩ ⟨2027, 3, 8⟩ 721 = .nein ∧
    erklaerungRechtzeitig false ⟨2027, 3, 15⟩ ⟨2027, 3, 7⟩ 1000 = .ja ∧
    erklaerungRechtzeitig false ⟨2027, 3, 15⟩ ⟨2027, 3, 9⟩ 0 = .nein ∧
    erklaerungRechtzeitig true ⟨2027, 3, 15⟩ ⟨2027, 3, 20⟩ 1000 = .ja := by decide +kernel
-- Wahlanordnung Samstag, 13. März 2027: der siebente Tag davor ist Samstag, 6. März; davor Freitag, 5. März.
example : erklaerungRechtzeitig false ⟨2027, 3, 13⟩ ⟨2027, 3, 5⟩ 720 = .ja := by decide +kernel
example : erklaerungRechtzeitig false ⟨2027, 3, 13⟩ ⟨2027, 3, 5⟩ 721 = .offen := by decide +kernel
example : erklaerungRechtzeitig false ⟨2027, 3, 13⟩ ⟨2027, 3, 6⟩ 720 = .offen := by decide +kernel
example : erklaerungRechtzeitig false ⟨2027, 3, 13⟩ ⟨2027, 3, 6⟩ 721 = .nein := by decide +kernel
example : bekanntgabeRechtzeitig true ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ true true = .ja ∧
    bekanntgabeRechtzeitig true ⟨2027, 1, 4⟩ ⟨2027, 2, 2⟩ true true = .nein ∧
    bekanntgabeRechtzeitig true ⟨2027, 1, 4⟩ ⟨2027, 1, 5⟩ false true = .nein ∧
    bekanntgabeRechtzeitig true ⟨2027, 1, 4⟩ ⟨2027, 1, 5⟩ true false = .nein ∧
    bekanntgabeRechtzeitig true ⟨2027, 1, 4⟩ ⟨2027, 1, 3⟩ true true = .offen ∧
    bekanntgabeRechtzeitig false ⟨2027, 1, 4⟩ ⟨2027, 1, 5⟩ true true = .offen := by decide +kernel
def beide : Eintragungen :=
  { selbstaendig := true, turnus := true, allgemeinmedizin := true, approbiert := false, facharzt := true,
    letzteEintragung := .turnus, eigeneWahl := none }
example : sektion .angestellte beide = some .turnus ∧ sektion .angestellte { beide with eigeneWahl := some .selbstaendige } = some .selbstaendige ∧
    sektion .angestellte { beide with eigeneWahl := some .fachaerzte } = none ∧
    sektion .angestellte { beide with turnus := false } = some .selbstaendige ∧
    sektion .angestellte { beide with selbstaendig := false } = some .turnus ∧
    sektion .angestellte { beide with selbstaendig := false, turnus := false } = none := by decide
example : sektion .niedergelassene { beide with letzteEintragung := .fachaerzte } = some .fachaerzte ∧
    sektion .niedergelassene { beide with letzteEintragung := .fachaerzte, eigeneWahl := some .allgemein } = some .allgemein ∧
    sektion .niedergelassene { beide with letzteEintragung := .turnus } = none ∧
    sektion .niedergelassene { beide with allgemeinmedizin := false, approbiert := true } = none ∧
    sektion .niedergelassene { beide with allgemeinmedizin := false, approbiert := true, eigeneWahl := some .allgemein } = none ∧
    sektion .niedergelassene { beide with facharzt := false } = some .allgemein ∧
    sektion .niedergelassene { beide with allgemeinmedizin := false } = some .fachaerzte ∧
    sektion .niedergelassene { beide with allgemeinmedizin := false, facharzt := false } = none := by decide
example : zusaetzlicherVizeWaehlbar true .angestellte .niedergelassene = true ∧
    zusaetzlicherVizeWaehlbar true .angestellte .angestellte = false ∧ zusaetzlicherVizeWaehlbar false .angestellte .niedergelassene = false ∧
    vizepraesident true false false = true ∧ vizepraesident false true true = true ∧ vizepraesident false true false = false ∧
    vizepraesident false false true = false := by decide
example : ordentlich { muster with amtsarzt := true, nurAmtsaerztlich := true } = false ∧ ordentlich { muster with amtsarzt := true } = true ∧
    ausserordentlichEintragbar { muster with amtsarzt := true, nurAmtsaerztlich := true } = true := by decide

-- Grenzfälle
example : kurie ⟨2027, 1, 1⟩ { nurAngestellt with freiberuflich := true, erklaerungSatz3 := true } = .kurie .angestellte ∧
    kurie ⟨2027, 1, 1⟩ { gemischt with andereKvVertraege := 1 } = .kurie .angestellte := by decide +kernel
example : bekanntgabeRechtzeitig true ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ true true = .ja := by decide +kernel
example : sektion .angestellte { beide with allgemeinmedizin := false } = some .turnus := by decide

end AustrianLawLean.AerzteG.Kammerzugehoerigkeit
