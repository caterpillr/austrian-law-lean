import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Arzneimittel: Vorläufige Beschlagnahme, Verfall und Verwertung (§§ 76b, 76c AMG)

Fassung: RIS, Arzneimittelgesetz (AMG, Gesetzesnummer `10010441`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 76b (`NOR40256848`), § 76c (`NOR40107486`).

Die Regeln gelten für die Aufsichtsorgane des Landeshauptmanns (§ 76a) und über § 78a auch für die Beschlagnahme durch das Bundesamt (`AMG.Gefahrenmassnahmen`).

Zitate:
* **§ 76b Abs 3:** „Im Fall einer Verwaltungsübertretung erlischt die vorläufige Beschlagnahme, wenn nicht binnen vier Wochen ein Beschlagnahmebescheid erlassen wird.“
* **§ 76b Abs 9:** Die Bezirksverwaltungsbehörde hat die Ware für verfallen zu erklären, „wenn davon eine ernstliche und erhebliche Gefährdung ausgeht und der Verfügungsberechtigte nicht gewährleistet, dass
  die Ware nach deren Freigabe nicht in Verkehr gebracht wird.“
* **§ 76c Abs 2:** „Die verfallene Ware ist auf Kosten des Beschuldigten oder der vom Verfall betroffenen Person zu vernichten, wenn eine nutzbringende Verwertung nicht möglich ist oder die Verwertung der
  Ware nicht erwarten lässt, dass der erzielbare Erlös die Verwertungskosten übersteigen wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 mit `ris.py judikatur "AMG §N"` und `"AMG 1983 §N"` (Justiz, VwGH, VfGH), nur Rechtssätze, keine Volltexte.

* VwGH 2012/10/0211 (ECLI:AT:VWGH:2014:2012100211.X01): Der Verfall nach § 76b Abs 9 ist eine Sicherungsmaßnahme ohne Strafcharakter.
* VwGH 2013/10/0103 (ECLI:AT:VWGH:2014:2013100103.Y05): Der Verfall setzt nach den Materialien zu BGBl. I Nr. 110/2012 mehr voraus als die Nichtentsprechung nach § 77, nämlich eine erhebliche Gefährdung und die fehlende
  Gewähr (damalige Fassung).

## Spannungen

Keine gefunden.

## Annahmen

* **Vier Wochen (§ 76b Abs 3):** Der 28. Tag nach der Beschlagnahme ist der letzte Tag. Bis dahin ist ein Bescheid rechtzeitig; fällt er auf einen freien Tag, ist offen, ob die Frist auf den nächsten Werktag
  rückt (es ist eine Höchstfrist der Behörde). Ein Bescheid nach `heute` zählt noch nicht.
* **Gerichtlich strafbare Handlung:** § 76b regelt dafür kein Erlöschen; ob und wann die Sicherstellung endet, richtet sich nach der StPO (offen).
* **Besondere Maßnahmen (§ 76b Abs 6):** Die Gefahr im Verzug erlässt nur die Anwesenheit eines Organs, nicht die vorherige Verständigung.

## Nicht modelliert

* @nicht-modelliert p76b/abs5/satz1: Belassen der Waren im Betrieb; Ausführung durch das Organ.
* @nicht-modelliert p76b/abs5/satz2: Verschluss und Kennzeichnung; Ausführung durch das Organ.
* @nicht-modelliert p76b/abs5/satz3: Belehrung über die strafrechtlichen Folgen; Ausführung durch das Organ.
* @nicht-modelliert p76b/abs6/satz1: Obhutspflicht des bisherigen Verfügungsberechtigten ohne Bedingung und ohne eigene Rechtsfolge.
* @nicht-modelliert p76b/abs8: sinngemäße Anwendung der §§ 87 und 106 StPO (Rechtsbehelfe); deren Voraussetzungen stehen in der StPO.
* @nicht-modelliert p76b/abs10/satz1: Kosten im Strafverfahren nach § 381 Abs 1 Z 3 StPO; Regel steht dort.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 76b, 76c AMG: vorläufige Beschlagnahme (Erlöschen nach vier Wochen ohne Bescheid), Verfügungsrecht, Verfall, Verwertung | `amg_beschlagnahme_vier_wochen`, `amg_verfall_nur_bei_fehlender_gewaehr`

namespace AustrianLawLean.AMG.Beschlagnahme

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open Grundlagen.Wertung.Wertung

/-- Wie der Verstoß voraussichtlich einzuordnen ist (§ 76b Abs 3). -/
inductive Delikt where
  | verwaltungsuebertretung
  | gerichtlichStrafbar
  deriving DecidableEq, Repr

/-- Stelle, an die sich Anzeige, Bericht oder das Verfügungsrecht richten. -/
inductive Stelle where
  /-- Die Behörde, der das Aufsichtsorgan angehört. -/
  | behoerdeDesOrgans
  /-- Bezirksverwaltungsbehörde. -/
  | bezirksverwaltungsbehoerde
  /-- Behörde, die den Beschlagnahmebescheid erlassen hat. -/
  | bescheidbehoerde
  | staatsanwaltschaft
  | gericht
  deriving DecidableEq, Repr

/-- § 76b Abs 1: Muss das Aufsichtsorgan vorläufig beschlagnahmen oder sicherstellen? `dopingVerdacht`: begründeter Verdacht auf Stoffe des Anti-Doping-Gesetzes; `gefahr`: Gefahr für Leben oder Gesundheit.
    * @key p76b/abs1 -/
def beschlagnahmePflicht (dopingVerdacht gefahr : Wertung) : Wertung := Wertung.oder dopingVerdacht gefahr

/-- § 76b Abs 2: Ist die Bescheinigung für den bisher Verfügungsberechtigten vollständig (Lagerort, Art und Menge)?
    * @key p76b/abs2 -/
def bescheinigungVollstaendig (lagerort art menge : Bool) : Bool := lagerort && art && menge

/-- § 76b Abs 3 Satz 1: An wen geht die Meldung?
    * @key p76b/abs3/satz1 -/
def meldungAn : Delikt → Stelle
  | .verwaltungsuebertretung => .bezirksverwaltungsbehoerde
  | .gerichtlichStrafbar => .staatsanwaltschaft

/-- § 76b Abs 3 Satz 2: Ist die vorläufige Beschlagnahme am Tag `heute` noch aufrecht? `bescheid`: Tag, an dem der Beschlagnahmebescheid erlassen wurde (zugestellt oder verkündet, nicht das Datum auf dem Papier). Ohne Bescheid binnen vier Wochen erlischt sie (bei Verwaltungsübertretungen).
    * @key p76b/abs3/satz2 -/
def beschlagnahmeAufrecht (d : Delikt) (beschlagnahme heute : Datum) (bescheid : Option Datum) : Wertung :=
  match d with
  | .gerichtlichStrafbar => .offen
  | .verwaltungsuebertretung =>
    if Datum.lt heute beschlagnahme then .offen
    else
      let ende := Datum.ofTag (beschlagnahme.toTag + 28)
      match bescheid with
      | some b => if Datum.lt b beschlagnahme then .offen else rechtzeitigMitOderOhneVerschiebung ende (if Datum.lt heute b then heute else b)
      | none => rechtzeitigMitOderOhneVerschiebung ende heute

/-- § 76b Abs 4: Wem steht das Verfügungsrecht über die Waren zu, solange sie beschlagnahmt oder sichergestellt sind (`beschlagnahmeAufrecht`)?
    * @key p76b/abs4/satz1
    * @key p76b/abs4/satz2 -/
def verfuegungsberechtigt (d : Delikt) (bescheidErlassen berichtBeiStA anklageEingebracht : Bool) : Stelle :=
  match d with
  | .verwaltungsuebertretung => if bescheidErlassen then .bescheidbehoerde else .behoerdeDesOrgans
  | .gerichtlichStrafbar => if anklageEingebracht then .gericht else if berichtBeiStA then .staatsanwaltschaft else .behoerdeDesOrgans

/-- § 76b Abs 6: Darf eine besondere Maßnahme zum Schutz der Waren so getroffen werden? Vorher ist die anordnende Stelle zu verständigen; außer bei Gefahr im Verzug nur in Anwesenheit eines Organs. Ist keine besondere Maßnahme nötig, sagt der
    Absatz dazu nichts.
    * @key p76b/abs6/satz2
    * @key p76b/abs6/satz3 -/
def besondereMassnahme (noetig vorherVerstaendigt gefahrImVerzug organAnwesend : Bool) : Wertung :=
  if !noetig then .offen else if vorherVerstaendigt && (organAnwesend || gefahrImVerzug) then .ja else .nein

/-- Wer einen Auftrag zur Probenentnahme während der Beschlagnahme gibt. -/
inductive Auftraggeber where
  | zustaendigeBehoerde
  | zustaendigeStaatsanwaltschaft
  | andererOderKeiner
  deriving DecidableEq, Repr

/-- § 76b Abs 7: Darf während der Sicherstellung oder Beschlagnahme eine Probe entnommen werden?
    * @key p76b/abs7 -/
def probeWaehrendBeschlagnahme : Auftraggeber → Bool
  | .zustaendigeBehoerde | .zustaendigeStaatsanwaltschaft => true
  | .andererOderKeiner => false

/-- § 76b Abs 9 und § 78 Abs 3: Muss die Ware als Sicherungsmaßnahme für verfallen erklärt werden? Nur bei ernstlicher und erheblicher Gefährdung und wenn nicht gewährleistet ist, dass sie nach Freigabe nicht in Verkehr kommt.
    * @key p76b/abs9
    * @key p78/abs3 -/
def verfallPflicht (gefaehrdung gewaehrNichtInVerkehr : Wertung) : Wertung := Wertung.und gefaehrdung (Wertung.nicht gewaehrNichtInVerkehr)

/-- § 76b Abs 10 Satz 2: Sind im Verwaltungsstrafverfahren die Untersuchungskosten dem Bestraften vorzuschreiben?
    * @key p76b/abs10/satz2 -/
def untersuchungskostenVorschreiben (d : Delikt) (bestraft : Bool) : Wertung :=
  match d with
  | .verwaltungsuebertretung => if bestraft then .ja else .offen
  | .gerichtlichStrafbar => .offen

/-- § 76c Abs 1: Ist vor der Verwertung die Anhörung des Beschuldigten und der betroffenen Person erfolgt? Beiden ist Gelegenheit zu geben.
    * @key p76c/abs1 -/
def verwertungDurfBeginnen (beschuldigterGehoert betroffenerGehoert : Bool) : Bool := beschuldigterGehoert && betroffenerGehoert

/-- Was mit verfallener Ware geschieht. -/
inductive Verwertung where
  | nutzbringend
  | vernichten
  /-- Nicht beurteilt. -/
  | offen
  deriving DecidableEq, Repr

/-- § 76c Abs 2 Satz 1 und 2: Nutzbringend verwerten; vernichten, wenn das nicht möglich ist oder der Erlös die Kosten nicht übersteigen wird.
    * @key p76c/abs2/satz1
    * @key p76c/abs2/satz2 -/
def verwertung (moeglich erloesUebersteigtKosten : Wertung) : Verwertung :=
  match Wertung.und moeglich erloesUebersteigtKosten with
  | .ja => .nutzbringend
  | .nein => .vernichten
  | .offen => .offen

/-- § 76c Abs 2 Satz 3: Darf der Beschuldigte oder der betroffene selbst vernichten? Ja auf eigene Kosten unter Aufsicht eines Aufsichtsorgans; andernfalls ist die Frage offen.
    * @key p76c/abs2/satz3 -/
def selbstVernichten (beschuldigterOderBetroffener unterAufsicht : Bool) : Wertung := if beschuldigterOderBetroffener && unterAufsicht then .ja else .offen

/-- § 76c Abs 3: Was vom Erlös an den Bund geht (in Cent).
    * @key p76c/abs3 -/
def erloesAnBundCent (erloes auslagen uneinbringlicheStrafkosten oeffentlicheLasten : Nat) : Nat := erloes - (auslagen + uneinbringlicheStrafkosten + oeffentlicheLasten)

/-- Vier Wochen: Ein Bescheid am 28. Tag wahrt die Beschlagnahme, ein späterer nicht; ohne Bescheid ist sie danach erloschen. Beschlagnahmt am 5. April 2027 (Montag), letzter Tag 3. Mai (Montag); beim 27. Februar (Samstag) fällt der letzte Tag auf einen Samstag. -/
theorem amg_beschlagnahme_vier_wochen :
    beschlagnahmeAufrecht .verwaltungsuebertretung ⟨2027, 4, 5⟩ ⟨2027, 5, 3⟩ none = .ja ∧
    beschlagnahmeAufrecht .verwaltungsuebertretung ⟨2027, 4, 5⟩ ⟨2027, 5, 4⟩ none = .nein ∧
    beschlagnahmeAufrecht .verwaltungsuebertretung ⟨2027, 2, 27⟩ ⟨2027, 3, 27⟩ none = .ja ∧
    beschlagnahmeAufrecht .verwaltungsuebertretung ⟨2027, 2, 27⟩ ⟨2027, 3, 29⟩ none = .offen ∧
    beschlagnahmeAufrecht .verwaltungsuebertretung ⟨2027, 2, 27⟩ ⟨2027, 3, 31⟩ none = .nein ∧
    beschlagnahmeAufrecht .verwaltungsuebertretung ⟨2027, 4, 1⟩ ⟨2027, 5, 3⟩ (some ⟨2027, 4, 29⟩) = .ja ∧
    beschlagnahmeAufrecht .verwaltungsuebertretung ⟨2027, 4, 1⟩ ⟨2027, 5, 3⟩ (some ⟨2027, 4, 30⟩) = .nein ∧
    beschlagnahmeAufrecht .verwaltungsuebertretung ⟨2027, 4, 1⟩ ⟨2027, 4, 10⟩ (some ⟨2027, 5, 20⟩) = .ja ∧
    beschlagnahmeAufrecht .verwaltungsuebertretung ⟨2027, 4, 1⟩ ⟨2027, 3, 31⟩ none = .offen ∧
    beschlagnahmeAufrecht .verwaltungsuebertretung ⟨2027, 4, 1⟩ ⟨2027, 4, 10⟩ (some ⟨2027, 3, 31⟩) = .offen ∧
    beschlagnahmeAufrecht .verwaltungsuebertretung ⟨2027, 4, 1⟩ ⟨2027, 4, 1⟩ none = .ja ∧
    beschlagnahmeAufrecht .verwaltungsuebertretung ⟨2027, 4, 1⟩ ⟨2027, 5, 3⟩ (some ⟨2027, 4, 1⟩) = .ja ∧
    beschlagnahmeAufrecht .gerichtlichStrafbar ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ none = .offen := by decide +kernel

/-- Verfall nur, wenn Gefährdung ausgeht und keine Gewähr besteht. -/
theorem amg_verfall_nur_bei_fehlender_gewaehr :
    verfallPflicht .ja .nein = .ja ∧ verfallPflicht .ja .ja = .nein ∧ verfallPflicht .nein .nein = .nein ∧ verfallPflicht .offen .nein = .offen ∧
    verfallPflicht .ja .offen = .offen := by decide

/-- Zuständigkeiten, Verfügungsrecht und kleinere Regeln. -/
theorem amg_beschlagnahme_zustaendigkeit :
    meldungAn .verwaltungsuebertretung = .bezirksverwaltungsbehoerde ∧ meldungAn .gerichtlichStrafbar = .staatsanwaltschaft ∧
    verfuegungsberechtigt .verwaltungsuebertretung false true true = .behoerdeDesOrgans ∧
    verfuegungsberechtigt .verwaltungsuebertretung true false false = .bescheidbehoerde ∧
    verfuegungsberechtigt .gerichtlichStrafbar true false false = .behoerdeDesOrgans ∧
    verfuegungsberechtigt .gerichtlichStrafbar false true false = .staatsanwaltschaft ∧
    verfuegungsberechtigt .gerichtlichStrafbar false true true = .gericht ∧
    beschlagnahmePflicht .ja .nein = .ja ∧ beschlagnahmePflicht .nein .ja = .ja ∧ beschlagnahmePflicht .nein .nein = .nein ∧
    beschlagnahmePflicht .offen .nein = .offen ∧ bescheinigungVollstaendig true true true = true ∧
    bescheinigungVollstaendig false true true = false ∧ bescheinigungVollstaendig true false true = false ∧
    bescheinigungVollstaendig true true false = false := by decide

/-- Besondere Maßnahmen, Proben, Kosten und Verwertung. -/
theorem amg_beschlagnahme_verwertung :
    besondereMassnahme true true false true = .ja ∧ besondereMassnahme true true true false = .ja ∧ besondereMassnahme true false true true = .nein ∧
    besondereMassnahme true true false false = .nein ∧ besondereMassnahme false true false true = .offen ∧
    probeWaehrendBeschlagnahme .zustaendigeBehoerde = true ∧ probeWaehrendBeschlagnahme .zustaendigeStaatsanwaltschaft = true ∧
    probeWaehrendBeschlagnahme .andererOderKeiner = false ∧
    untersuchungskostenVorschreiben .verwaltungsuebertretung true = .ja ∧ untersuchungskostenVorschreiben .verwaltungsuebertretung false = .offen ∧
    untersuchungskostenVorschreiben .gerichtlichStrafbar true = .offen ∧
    verwertungDurfBeginnen true true = true ∧ verwertungDurfBeginnen true false = false ∧ verwertungDurfBeginnen false true = false ∧
    verwertung .ja .ja = .nutzbringend ∧ verwertung .nein .ja = .vernichten ∧ verwertung .ja .nein = .vernichten ∧ verwertung .offen .ja = .offen ∧
    selbstVernichten true true = .ja ∧ selbstVernichten true false = .offen ∧ selbstVernichten false true = .offen ∧
    erloesAnBundCent 10000 1000 500 250 = 8250 ∧ erloesAnBundCent 100 1000 0 0 = 0 := by decide

end AustrianLawLean.AMG.Beschlagnahme
